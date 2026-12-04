#!/usr/bin/env python3
"""
extract_fw.py  -  download a firmware file and keep extracting everything inside it
(zip / 7z / rar / tar / MStar .bin / Android sparse img / ext4 / squashfs / cramfs),
until no archive is left. Result goes into out/<name>/ with a MANIFEST.txt.

Usage:  python3 extract_fw.py <url> <name>
Needs (installed by the workflow): p7zip-full, squashfs-tools, simg2img,
and tools/mstar-bin-tool (github.com/dipcore/mstar-bin-tool).
"""
import os, sys, shutil, subprocess, struct, tarfile, urllib.request, urllib.parse, json

MAX_DEPTH = 8
BIG = 95 * 1024 * 1024        # GitHub blocks files over 100 MB
PART = 90 * 1024 * 1024       # size of each split part
BIG_DIR = "big"               # big files are moved here (not committed), see big/LINKS.txt
MSTAR_TOOL = os.environ.get("MSTAR_TOOL", "tools/mstar-bin-tool/unpack.py")
WORK = "work"


def run(cmd):
    r = subprocess.run(cmd, capture_output=True, text=True)
    return r.returncode == 0, (r.stdout + r.stderr)[-400:]


def download(url, dest_dir):
    os.makedirs(dest_dir, exist_ok=True)
    name = os.path.basename(urllib.parse.urlparse(url).path) or "firmware.bin"
    dest = os.path.join(dest_dir, name)
    req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
    with urllib.request.urlopen(req) as r, open(dest, "wb") as f:
        total = r.headers.get("Content-Length")
        print(f"downloading {name} ({int(total)/1e6:.1f} MB)" if total else f"downloading {name}")
        shutil.copyfileobj(r, f, 1 << 20)
    print("saved:", dest, os.path.getsize(dest), "bytes")
    return dest


def kind(path, depth=1):
    if os.path.basename(path).startswith("~header"):
        return None                              # MStar tool leftovers, not real data
    try:
        with open(path, "rb") as f:
            head = f.read(16384)
            f.seek(1080)
            ext = f.read(2)
    except OSError:
        return None
    if head[:4] == b"PK\x03\x04": return "7z"      # zip / apk / jar / apex (7z handles it safely)
    if head[:6] == b"7z\xbc\xaf\x27\x1c": return "7z"
    if head[:4] == b"Rar!": return "7z"
    if head[:2] == b"\x1f\x8b" or head[:3] == b"BZh" or head[:6] == b"\xfd7zXZ\x00": return "tar_or_7z"
    if head[257:262] == b"ustar": return "tar_or_7z"
    if len(head) >= 4 and struct.unpack("<I", head[:4])[0] == 0xED26FF3A: return "sparse"
    if head[:4] == b"\x89LZO": return "lzop"       # lzop-compressed image (system1.lzo etc.)
    if head[:4] == b"hsqs": return "squashfs"
    if head[:4] == b"\x45\x3d\xcd\x28": return "7z"  # cramfs
    if ext == b"\x53\xef": return "7z"               # ext2/3/4
    if depth == 0 and (b"filepartload" in head or b"mstar" in head.lower()[:4096]): return "mstar"  # only the downloaded top-level file
    return None


SKIP_PARTS = {"userdata", "cache"}          # huge and normally empty, not worth the space
PRUNE_EXT = (".odex", ".vdex", ".oat", ".art", ".mp3", ".ogg", ".wav", ".mp4", ".webm", ".mkv", ".flac")


def _slice(src, off, size, dst_path):
    src.seek(off)
    left = size
    with open(dst_path, "wb") as d:
        while left > 0:
            b = src.read(min(left, 1 << 20))
            if not b:
                break
            d.write(b)
            left -= len(b)


def carve_mstar(path, target):
    """MStar tool saves every 'unlzo.cont' chunk under the same name, so only one chunk survives.
    Read the install script (filepartload / mmc unlzo / mmc write.p lines) ourselves, cut every
    chunk out of the .bin, lzop-decompress it and join the chunks into <partition>.img."""
    sp = os.path.join(target, "~header_script")
    if os.path.exists(sp):
        raw = open(sp, "rb").read()
    else:
        with open(path, "rb") as f:
            raw = f.read(0x4000)
    lines = [l.strip() for l in raw.decode("latin1").replace("\x00", "\n").splitlines()]
    last, made = None, []
    chunk, dec = os.path.join(WORK, "chunk.lzo"), os.path.join(WORK, "chunk.raw")
    with open(path, "rb") as src:
        for l in lines:
            p = l.split()
            if len(p) < 2:
                continue
            if p[0] == "filepartload" and len(p) >= 5:
                try:
                    last = (int(p[3], 16), int(p[4], 16))
                except ValueError:
                    last = None
                continue
            if p[0] != "mmc" or not last:
                continue
            if p[1] in ("unlzo", "unlzo.cont") and len(p) >= 5:
                part = p[4]
                if part in SKIP_PARTS:
                    continue
                _slice(src, last[0], last[1], chunk)
                ok, log = run(["lzop", "-d", "-f", "-o", dec, chunk])
                if not ok or not os.path.exists(dec):
                    print("  lzop failed for", part, log.strip().replace("\n", " ")[:200])
                    continue
                with open(dec, "rb") as r, open(os.path.join(target, part + ".img"),
                                                 "wb" if p[1] == "unlzo" else "ab") as w:
                    shutil.copyfileobj(r, w, 1 << 20)
                os.remove(dec)
                if part not in made:
                    made.append(part)
            elif p[1] == "write.p" and len(p) >= 4 and p[3] not in ("boot", "recovery") and p[3] not in SKIP_PARTS:
                _slice(src, last[0], last[1], os.path.join(target, p[3] + ".img"))
                made.append(p[3])
    for f in (chunk, dec):
        if os.path.exists(f):
            os.remove(f)
    if made:
        print("  carved partitions:", ", ".join(made))
        for fn in os.listdir(target):                 # the tool's single leftover chunk is useless
            if fn.lower().endswith(".lzo"):
                os.remove(os.path.join(target, fn))
    return bool(made)


def extract(path, target, k):
    os.makedirs(target, exist_ok=True)
    if k == "mstar":
        ok, log = run([sys.executable, MSTAR_TOOL, path, target + "/"])
        os.makedirs(WORK, exist_ok=True)
        if carve_mstar(path, target):
            ok = True
    elif k == "sparse":
        raw = os.path.join(WORK, os.path.basename(path) + ".raw")
        ok, log = run(["simg2img", path, raw])
        if ok:
            process(raw, os.path.dirname(target), 1, keep_src=True, forced_name=os.path.basename(path))
            if os.path.exists(raw): os.remove(raw)
            return True
    elif k == "lzop":
        raw = os.path.join(WORK, os.path.basename(path) + ".raw")
        ok, log = run(["lzop", "-d", "-f", "-o", raw, path])
        if ok:
            if kind(raw) is None:
                # unknown content inside: keep the decompressed file itself
                nm = os.path.basename(path)
                nm = nm[:-4] if nm.lower().endswith(".lzo") else nm + ".dec"
                shutil.move(raw, os.path.join(target, nm))
            else:
                process(raw, os.path.dirname(target), 1, keep_src=True, forced_name=os.path.basename(path))
                if os.path.exists(raw): os.remove(raw)
            return True
    elif k == "squashfs":
        ok, log = run(["unsquashfs", "-f", "-d", target, path])
        if not ok:
            ok, log = run(["7z", "x", "-y", "-o" + target, path])
    elif k == "tar_or_7z":
        try:
            with tarfile.open(path) as t:
                t.extractall(target, filter="data")
            ok, log = True, ""
        except Exception:
            ok, log = run(["7z", "x", "-y", "-o" + target, path])
    else:
        ok, log = run(["7z", "x", "-y", "-o" + target, path])
    has_files = os.path.isdir(target) and any(os.scandir(target))
    if not has_files:
        print("  extract gave nothing:", log.strip().replace("\n", " ")[:200])
    return has_files


def process(path, outdir, depth, keep_src=False, forced_name=None):
    if depth > MAX_DEPTH:
        return
    k = kind(path, depth)
    if not k:
        return
    base = forced_name or os.path.basename(path)
    target = os.path.join(outdir, base + "_x")
    print("  " * depth + f"[{k}] {base}")
    if extract(path, target, k):
        keep_ext = path.lower().endswith((".apk", ".jar", ".apex", ".aar"))
        if not keep_src and not keep_ext and os.path.abspath(path).startswith(os.path.abspath(outdir)):
            os.remove(path)  # source image no longer needed once its contents are out
        for root, _, files in os.walk(target):
            for fn in files:
                p = os.path.join(root, fn)
                if os.path.islink(p) or not os.path.isfile(p):
                    continue
                process(p, root, depth + 1)



# ---------------- up-4ever style hosts (best effort, untested) ----------------
import re, time, http.cookiejar, urllib.error

UP4_HOSTS = ("up-4ever.org", "up-4ever.net", "upload-4ever.com")


def _opener():
    cj = http.cookiejar.CookieJar()
    op = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(cj))
    op.addheaders = [("User-Agent", "Mozilla/5.0 (Linux; Android 10) Chrome/120 Mobile Safari/537.36")]
    return op


def _fields(html_text):
    """hidden/input fields of the first form that has op=download*"""
    out = {}
    for m in re.finditer(r'<input[^>]+>', html_text, re.I):
        tag = m.group(0)
        n = re.search(r'name=["\']([^"\']+)', tag)
        v = re.search(r'value=["\']([^"\']*)', tag)
        if n:
            out[n.group(1)] = v.group(1) if v else ""
    return out


def resolve_up4ever(url):
    """XFileSharing flow: GET page -> POST op=download1 -> wait -> POST op=download2 -> direct link.
    Returns direct URL or None. Captcha / ads can break this."""
    op = _opener()
    try:
        page = op.open(url, timeout=60).read().decode("utf8", "ignore")
        f = _fields(page)
        if not f.get("id"):
            print("  up4: no form on page")
            return None
        f.update({"op": "download2" if "download2" in page and "download1" not in page else "download1",
                  "method_free": f.get("method_free", "Free Download")})
        data = urllib.parse.urlencode(f).encode()
        page = op.open(urllib.request.Request(url, data=data), timeout=60).read().decode("utf8", "ignore")
        m = re.search(r'id=["\']countdown[^>]*>\s*(\d+)', page) or re.search(r'class=["\']seconds[^>]*>\s*(\d+)', page)
        time.sleep(min(int(m.group(1)) if m else 5, 60) + 1)
        f2 = _fields(page)
        if "captcha" in page.lower() or "g-recaptcha" in page.lower():
            print("  up4: captcha page, cannot continue")
            return None
        f2["op"] = "download2"
        data = urllib.parse.urlencode(f2).encode()
        page = op.open(urllib.request.Request(url, data=data), timeout=60).read().decode("utf8", "ignore")
        m = re.search(r'href=["\'](https?://[^"\']+\.(?:rar|zip|7z|bin|part\d+)[^"\']*)', page, re.I) \
            or re.search(r'href=["\'](https?://[^"\']+/d/[^"\']+)', page, re.I)
        return m.group(1) if m else None
    except Exception as e:
        print("  up4 error:", e)
        return None


def download_many(urls_file, dest_dir):
    """urls_file: one URL per line. up-4ever links are resolved first. Returns list of local files."""
    os.makedirs(dest_dir, exist_ok=True)
    got = []
    for line in open(urls_file):
        u = line.strip()
        if not u or u.startswith("#"):
            continue
        real = resolve_up4ever(u) if any(h in u for h in UP4_HOSTS) else u
        if not real:
            print("FAILED to resolve:", u)
            continue
        try:
            got.append(download(real, dest_dir))
        except Exception as e:
            print("FAILED download:", real, e)
    return got


def join_parts(files, dest_dir):
    """.part1 .part2 ... (split rar) -> let 7z open part1 directly; returns first part path"""
    parts = sorted(f for f in files if re.search(r"\.part0*1(\.rar)?$", f, re.I))
    return parts[0] if parts else (files[0] if files else None)


def catbox_upload(path):
    """upload to catbox.moe with curl, return link or None"""
    try:
        r = subprocess.run(["curl", "-s", "-m", "900", "-F", "reqtype=fileupload",
                            "-F", "fileToUpload=@" + path, "https://catbox.moe/user/api.php"],
                           capture_output=True, text=True)
        link = r.stdout.strip()
        return link if link.startswith("http") else None
    except Exception:
        return None


def handle_big(out):
    """files > BIG: upload to catbox, write link list, split into parts, remove original from out/"""
    big_root = os.path.join(out, "_big")
    links = []
    for root, _, files in os.walk(out):
        if root.startswith(big_root):
            continue
        for fn in files:
            p = os.path.join(root, fn)
            if not os.path.isfile(p) or os.path.islink(p) or os.path.getsize(p) <= BIG:
                continue
            rel = os.path.relpath(p, out)
            size = os.path.getsize(p)
            print("big file:", rel, size)
            link = catbox_upload(p)
            links.append(f"{size:>12}  {rel}  ->  {link or 'UPLOAD FAILED'}")
            if link:
                os.remove(p)
                open(p + ".TOO_BIG.txt", "w").write(f"{rel}\nsize: {size}\nlink: {link}\n")
            else:
                n = 0
                with open(p, "rb") as src:
                    while True:
                        chunk = src.read(PART)
                        if not chunk:
                            break
                        with open(f"{p}.part{n:03d}", "wb") as dst:
                            dst.write(chunk)
                        n += 1
                os.remove(p)
                open(p + ".SPLIT.txt", "w").write(f"{rel}\nsize: {size}\nparts: {n}\njoin: cat {fn}.part* > {fn}\n")
                links[-1] += f"  (split into {n} parts)"
    if links:
        with open(os.path.join(out, "BIG_FILES.txt"), "w") as f:
            f.write("\n".join(links) + "\n")
    shutil.rmtree(big_root, ignore_errors=True)


def prune(out):
    """drop files that are big and useless for reading the firmware (odex, media...)"""
    gone = []
    for root, _, files in os.walk(out):
        for fn in files:
            p = os.path.join(root, fn)
            if fn.lower().endswith(PRUNE_EXT) and os.path.isfile(p) and not os.path.islink(p):
                gone.append(os.path.relpath(p, out))
                os.remove(p)
    if gone:
        with open(os.path.join(out, "PRUNED.txt"), "w") as f:
            f.write("removed to keep the repo small (%d files):\n" % len(gone) + "\n".join(sorted(gone)) + "\n")
        print("pruned:", len(gone))


def write_manifest(out):
    lines = []
    for root, _, files in os.walk(out):
        for fn in sorted(files):
            p = os.path.join(root, fn)
            if os.path.isfile(p) and not os.path.islink(p) and fn != "MANIFEST.txt":
                lines.append(f"{os.path.getsize(p):>12}  {os.path.relpath(p, out)}")
    with open(os.path.join(out, "MANIFEST.txt"), "w") as f:
        f.write("\n".join(sorted(lines, key=lambda s: s.split(None, 1)[1])) + "\n")
    print("files:", len(lines))


if __name__ == "__main__":
    if len(sys.argv) < 3:
        sys.exit("usage: extract_fw.py <url> <name>")
    url, name = sys.argv[1], sys.argv[2]
    out = os.path.join("out", name)
    shutil.rmtree(out, ignore_errors=True)
    os.makedirs(out)
    if url.startswith("http"):
        src = download(url, WORK)
    else:                                  # a text file with many part links
        files = download_many(url, WORK)
        src = join_parts(files, WORK)
        if not src:
            sys.exit("nothing downloaded")
        # split rar parts must be named *.partN.rar for 7z to chain them
        for fpath in files:
            if re.search(r"\.part\d+$", fpath, re.I) and not fpath.lower().endswith(".rar"):
                os.rename(fpath, fpath + ".rar")
        src = re.sub(r"(\.part0*1)$", r"\1.rar", src, flags=re.I)
    process(src, out, 0, keep_src=True)
    prune(out)
    handle_big(out)
    write_manifest(out)
