#!/system/bin/sh

# This file added by mstar joseph.wu, used to drop_caches when
# bootanimation finished. It should not be used to other
# projects.

echo 3 > /proc/sys/vm/drop_caches
