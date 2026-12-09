#!/system/bin/sh
#
# Reformat /metadata (kpan) after Format Data.
# On sanders, /data is unencrypted (no keydirectory= flag), so stock TWRP's
# Format_Data() does not wipe /metadata automatically.
#

META_DEV="/dev/block/bootdevice/by-name/kpan"

if [ -b "$META_DEV" ]; then
    umount /metadata 2>/dev/null || true
    if [ -x /system/bin/mke2fs ]; then
        /system/bin/mke2fs -F -t ext4 -b 4096 -I 512 "$META_DEV"
        if [ -x /system/bin/e2fsdroid ] && [ -f /file_contexts ]; then
            /system/bin/e2fsdroid -e -S /file_contexts -a /metadata "$META_DEV"
        fi
    fi
fi
