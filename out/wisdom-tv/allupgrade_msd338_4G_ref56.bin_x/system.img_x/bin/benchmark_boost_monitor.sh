#!/system/bin/sh

while [ `getprop mstar.dvfs.calibration.scaling` == "benchmark" ]
do
    # 0x5566 is a magic number which means that we want to extend the expiration timer
    echo 0x5566 > /proc/CPU_calibrating
    sleep 60
done
