#!/system/bin/sh

bt_apk_pid=$(getprop bluetooth.bluetooth_apk_pid)
echo $bt_apk_pid
kill $bt_apk_pid
