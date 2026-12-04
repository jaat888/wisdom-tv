#!/system/bin/sh
	has_copied=$(getprop persist.sys.has_copied 0)
	echo "Copy wallpapers check:" > /dev/console
	echo $has_copied  > /dev/console

	if [ $has_copied -ne 1 ] ; then
		echo "[Copy wallpapers begin ..." > /dev/console
		mount -o rw,remount /system
		mkdir /mnt/sdcard/Show
		cp -rf /system/media/wallpapers/* /mnt/sdcard/Show/
		sync
		setprop persist.sys.has_copied 1
		echo "[Copy wallpapers finish.]" > /dev/console
	else
		echo "[ Wallpapers has copied]" > /dev/console
    fi