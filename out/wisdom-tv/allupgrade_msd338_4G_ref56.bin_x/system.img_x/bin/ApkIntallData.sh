#!/system/bin/sh
usbpath="/mnt/usb"


for path in $usbpath/*
do
    echo "[ApkInstallData]start =======" > /dev/console
    echo $path > /dev/console
done

	 
#calculate the apk count
count_system=`ls -l $path/apkinstall/system/*.apk | busybox wc -l`
count_data=`ls -l $path/apkinstall/data/*.apk | busybox wc -l`
count=$(($count_system+$count_data))
echo "[ApkInstallData]we have total "$count" apks" > /dev/console

install=0
if [ $count -ne 0 ] ; then
am broadcast -a  android.app.action.cvt_install_apk --es ApkName "start" --ei Count $count -f 0x10000000
fi

if [ $count -eq 0 ] ; then
	echo "[ApkInstallData]end copy APK... because count =0" > /dev/console
	exit
fi

setprop persist.sys.system_installed 0
#copy system apk to  /system/media/user_system_apks

if [ $count_system -ne 0 ] ; then
	mount -o rw,remount /system
	mkdir /system/media/user_system_apks
	chmod 777 /system/media/user_system_apks
	for filename in $usbpath/*/apkinstall/system/*.apk 
	do
		echo $filename  > /dev/console
		cp $filename /system/media/user_system_apks/
		echo "[ApkInstallData]copy system APK..." > /dev/console
		let install+=1
		am broadcast -a  android.app.action.cvt_install_apk --es ApkName ${filename#*apkinstall/} --ei Count $install -f 0x10000000
	done
fi


#copy data apk to  /data/media/user_data_apks

if [ $count_data -ne 0 ] ; then
	mkdir /data/media/user_data_apks
	chmod 777 /data/media/user_data_apks
	for filename in $usbpath/*/apkinstall/data/*.apk 
	do
		echo $filename  > /dev/console
		cp $filename /data/media/user_data_apks/
		echo "[ApkInstallData]copy data APK..." > /dev/console
		let install+=1
		am broadcast -a  android.app.action.cvt_install_apk --es ApkName ${filename#*apkinstall/} --ei Count $install -f 0x10000000
	done
fi
chmod 777 /system/media/user_system_apks/*.apk
chmod 777 /data/media/user_data_apks/*.apk

if [ $count_system -ne 0 ] ; then
	mount -o ro,remount /system
fi

sync
am broadcast -a  android.app.action.cvt_install_apk --es ApkName "finish" --ei Count $count -f 0x10000000
echo "[ApkInstallData]end copy APK..." > /dev/console
