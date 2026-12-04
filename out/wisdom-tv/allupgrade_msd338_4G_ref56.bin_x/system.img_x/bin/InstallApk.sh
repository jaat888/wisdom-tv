#!/system/bin/sh

	echo "[APK_Install]begin to check if need to install APK..." > /dev/console
	xlog=$(getprop persist.sys.xlog 0)
	if [ $xlog -eq 1 ] ; then
		echo "[<==============start logcat==============>" > /dev/console
		logcat -v threadtime -r8192 -n4 -f /data/log.txt &     #add for start log when power on 
	fi
    system_app_count=`ls -l /system/media/user_system_apks/*.apk | busybox wc -l`
	data_app_count=`ls -l /data/media/user_data_apks/*.apk | busybox wc -l`
	echo $system_app_count  > /dev/console
	system_app_installed=$(getprop persist.sys.system_installed 0)

	echo $system_app_installed  > /dev/console

    if [ $data_app_count -ne 0 ] ; then
		for filename in /data/media/user_data_apks/*.apk 
		do
			echo $filename  > /dev/console
			echo "[APK_Install]install data APK..." > /dev/console
			pm install -r $filename
			rm -f $filename
		done
    fi

	if [ $system_app_installed -ne $system_app_count ] ; then
		mount -o rw,remount /system
	    system_app_installed=0
		for filename in /system/media/user_system_apks/*.apk 
		do
			echo $filename  > /dev/console
			echo "[APK_Install]install system APK..." > /dev/console
			pm install -r $filename
			let system_app_installed+=1
			setprop persist.sys.system_installed $system_app_installed
		done
		mount -o ro,remount /system
    fi
    echo "[APK_Install]endif install APK..." > /dev/console
    sync