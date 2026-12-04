#!/system/bin/sh
echo "Bigin to clear coredump"  > /dev/console
rm -rf /data/coredump
sync
exit
