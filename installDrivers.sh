#!/bin/bash
sudo sed -i 's/main/main non-free contrib/g' /etc/apt/sources.list
sudo apt update
sudo apt install linux-headers-$(uname -r) build-essential dkms nvidia-detect
nvidia-detect
sudo apt install nvidia-driver nvidia-kernel-dkms
sudo reboot
