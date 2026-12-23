#!/usr/bin/env bash
# Run in a disposable window with VK_LAYER_KHRONOS_validation enabled.
# VK_INSTANCE_LAYERS=VK_LAYER_KHRONOS_validation rio -e bash misc/scripts/test-vulkan-image-lifetime.sh
# Expect a red block on the left and blue on the right. No in-use descriptor
# pool errors should appear during replacement, deletion or window teardown.
set -eu
printf '\033[2J'
for ((frame = 0; frame < 120; frame++)); do
    if ((frame % 2 == 0)); then
        printf '\033_Ga=d,d=I,i=41,q=2;\033\134\033_Ga=d,d=I,i=42,q=2;\033\134'
    fi
    printf '\033[2;2H\033_Ga=T,f=24,s=1,v=1,c=4,r=2,i=41,z=-1,C=1,q=2;/wAA\033\134'
    printf '\033[2;8H\033_Ga=T,f=24,s=1,v=1,c=4,r=2,i=42,z=1,C=1,q=2;AAD/\033\134'
    sleep 0.03
done
sleep 1
