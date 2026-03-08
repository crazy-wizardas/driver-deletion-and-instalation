#!/bin/bash
mount -o remount,rw /
apt purge '*nvidia*' -y
apt purge '*cuda*' -y
rm -rf /etc/X11/xorg.conf
rm -rf /etc/modprobe.d/nvidia*
rm -rf /usr/local/cuda*
apt autoremove --purge -y
apt autoclean
apt install xserver-xorg-video-nouveau -y
update-initramfs -u

echo "done rebooting now"

sleep 3

reboot
