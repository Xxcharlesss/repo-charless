================================        
01 - Getting Ready for bootstrap        
================================        

1.Introduction

this document describes the preparation of a linux hole environment for bootstrap and source-build installation

Linux Hole uses the existing Void Linux build system rather than implamenting a separate package manager
or compilation framework

2.Build Environment 

The build environment should run:

-x86_64 architecture       
-glibc (musl not suported yet)      
-uefi or bios boot         

a Working internet connection is required to retrive source archives, repositorys meta data and build
dependencis. You can connect to wifi bu running:

nmtui

3.Required Packages 

Linux Hole build environment uses: linux-hole-build-base metapackage.

it provides required tools for bootsraping and building packages from source.

Installation:

sudo xbps-install -Suy linux-hole-build-base        

Package is distributed through public linux hole binary repository

4.Partitioning the disk 
you nedd to partition the disk to 4 partitions the best tool for this is cfdisk.
make one 128m partition for boot, make swap partition, then make 2 partitions the same size for /mnt and 
/mnt/build

5.Making file systems 
now you need to make file systems for your partitions:

mkfs.vfat /dev/sda1 && mkdir -p /mnt/boot/efi        
mkswap /dev/sda2 && swapon /dev/sda2         
mkfs.ext4 /dev/sda3 && mount /dev/sda3 /mnt        
mkdir -p /mnt/build        
mkfs.xfs /dev/sda4 && mount /dev/sda4 /mnt/build        
mount /dev/sda1 /mnt/boot/efi        
chown -R anon:anon /mnt/build        

6.Obtaining void-packages:

su anon        
cd /mnt/build        
git clone https://github.com/void-linux/void-packages.git        
cd void-packages        

7.Next step

After preparing the environment, the nest stage is the initial bootstrap and verification of the 
source-buildm toolchain.

Continue with:

02-bootstrap

