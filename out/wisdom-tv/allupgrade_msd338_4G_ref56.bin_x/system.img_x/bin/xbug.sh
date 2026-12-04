#!/system/bin/sh

usbMounted=$(cat /proc/mounts | busybox egrep "sd[a|b]" | busybox head -n 1)

if [ -z "$usbMounted" ]; then
	echo "please insert usbdisk!!"
	exit
fi

arry=($usbMounted)
mountPath=${arry[1]}

if [ "$#" -gt 0 ];then
	suffix=$1
else
	suffix=bug
fi
bugPath=$mountPath/$suffix
tempPath=/data/bug_temp/$suffix

echo "make bug report in: $bugPath"

#clear old bug folder
rm -rf $bugPath
rm -rf $tempPath
mkdir $bugPath
mkdir -p $tempPath

#now here we go
dmesg > $bugPath/dmesg
cat /proc/msp/* > $bugPath/msp_procs
cp /data/log.txt* $bugPath


if [ -e /proc/msp/vpss00 ]; then
	echo "has vpss00"
	echo saveyuv src > /proc/msp/vpss00
	sync
	cp /mnt/vpss_*.yuv $bugPath
else
	echo "no vpss00"
fi

if [ -e /proc/msp/vicap0 ]; then
	echo "has vicap0"
	echo  saveframe 1 > /proc/msp/vicap0
	sync
	cp /mnt/vicap_*.yuv $bugPath
else
	echo "no vicap0"
fi

screencap -p $bugPath/screencap.png

dumpsys mount > $tempPath/dumpsys_mount.txt
cp $tempPath/dumpsys_mount.txt $bugPath

dumpsys activity > $tempPath/dumpsys_activity.txt
cp $tempPath/dumpsys_activity.txt $bugPath

dumpsys SurfaceFlinger > $tempPath/dumpsys_surfaceflinger.txt
cp $tempPath/dumpsys_surfaceflinger.txt $bugPath

getprop > $tempPath/property.txt
cp $tempPath/property.txt $bugPath

sync

rm -rf $tempPath

echo "done!"
