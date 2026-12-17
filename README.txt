this is a quick guide without details, erros and debugs how to build and install void linux only from source

First thing lets discribe what actualy is void from scratch. 
void from scratch is a unoficial branch of void linux which is build only from source code 
by src-packages.

1 boot into iso 
2 log as root
3 partiotion the disk and make file systems 
	mkfs.ext4 /dev/sda2
	mkfs.xfs /dev/sda3
	mkfs.fat -F 32 /dev/sda1 
4 make & mount file systems 
	mkdir -p /mnt/boot && mount /dev/sda1 /mnt/boot
	mount /dev/sda2 /mnt
	mkdir -p /mnt/build && mount /dev/sda3 /mnt/build 

5 ass root 
	chown -R anon:anon /mnt/build

6 su anon && cd /mnt/build
  xbps-install git curl

7 mkdir -p repo source bootstrap packages logs cache

8 cd source 
  git clone https://github.com/void-linux/void-packages.git 

9 xbps-install -y zlib-devel gmp-devel mpfr-devel bsdtar gcc-ada base-devel util-linux tar coreutils vim 

10 ./xbps-src -j() bootstrap 
	if some packages are installed but xbps-src bootstrap is showing there are not build them 
	using ./xbps-src -j() pkg () this should work
after sucsefull bootstrap your gonna get a message cant install base chroot.
that means step 0  of bulding your environment is complete. 
then your gonna run 

11 ./xbps-src -j() binary-bootstrap
binary-bootstarp after bootstrap builds your base chroot environment thats stage 1 

12 ./xbps-src -j() -N binary-bootstrap 
another binary bootsrap builds your final environment 

13 ./xbps-src -j() -N base-system 
this builds your base system that you can install in /mnt directory
