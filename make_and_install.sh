#!/bin/bash

make modules -j$(nproc)
sudo make modules_install -j$(nproc)

sudo modprobe -r nvidia_drm nvidia_modeset nvidia_uvm nvidia

sudo modprobe nvidia nvidia_uvm nvidia_drm nvidia_modeset
