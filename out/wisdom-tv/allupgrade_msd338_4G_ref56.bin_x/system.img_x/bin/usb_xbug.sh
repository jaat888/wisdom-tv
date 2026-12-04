#!/system/bin/sh

usbpath="/mnt/usb"
for path in $usbpath/*
do
    echo $path > /dev/console
    if [ -d $path/bug ]
    then
		echo "source xbug.sh">/dev/console
        source xbug.sh 
    fi
done
sync