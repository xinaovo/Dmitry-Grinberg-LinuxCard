#!/bin/bash
dd if=/dev/zero of=disk bs=1M seek=2047 count=1
dd if=install_mbr.bin of=disk bs=512 count=1 conv=notrunc 2>/dev/null
dd if=mbrboot/loader.bin of=disk bs=446 count=1 conv=notrunc 2>/dev/null
dd if=loader/loader.bin of=disk bs=512 seek=1 count=31 conv=notrunc 2>/dev/null
sudo losetup -o 16384 --sizelimit 16777216 /dev/loop0 disk
sudo mkfs.vfat /dev/loop0
sudo mount /dev/loop0 /mnt/1
sudo rm -f /mnt/1/vm*
sudo cp ref/ultrix/re/vmunix_installer /mnt/1/vmunix
sudo umount /mnt/1
sudo losetup -d /dev/loop0
sync
echo done
