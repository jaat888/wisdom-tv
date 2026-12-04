#!/system/bin/sh

system_app_count=`ls -l /system/media/apks/*.apk | busybox wc -l`
echo $system_app_count  > /dev/console
system_app_installed=$(getprop persist.sys.userapks 0)

if [ $system_app_installed -ne $system_app_count ] ; then
    system_app_installed=0
    for filename in /system/media/apks/*.apk 
    do
        echo $filename  > /dev/console
        echo "[userInstall]install preinstall APK: " $filename > /dev/console
        pm install -r $filename
        let system_app_installed+=1
        setprop persist.sys.userapks $system_app_installed
    done
fi
sync
