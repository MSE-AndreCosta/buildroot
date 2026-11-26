setenv bootmenu_timeout -1
setenv ipaddr 192.168.0.2
setenv serverip 192.168.0.1
setenv netmask 255.255.255.0
setenv fit_addr_r 0x10000000
setenv consoleargs 'console=ttyAMA0,115200'
setenv load_kernel_fat 'fatload mmc 0:1 ${kernel_addr_r} Image'
setenv load_kernel_tftp 'tftp ${kernel_addr_r} Image'
setenv load_kernel_fit 'fatload mmc 0:1 ${fit_addr_r} kernel.itb'
setenv boot_linux 'setenv bootargs ${consoleargs} ${rootargs}; booti ${kernel_addr_r} - ${fdt_addr}'
setenv boot_linux_fit 'setenv bootargs ${consoleargs} ${rootargs}; bootm ${fit_addr_r} - ${fdt_addr}'
setenv load_initrd 'fatload mmc 0:1 ${ramdisk_addr_r} uInitrd'
setenv boot_linux_initrd 'setenv bootargs ${consoleargs}; booti ${kernel_addr_r} ${ramdisk_addr_r} ${fdt_addr}'

setenv menu 'bootmenu ${bootmenu_timeout}'
setenv bootmenu_0 'Boot Linux (SD Card)=setenv rootargs root=/dev/mmcblk0p2 rootwait; run load_kernel_fat; run boot_linux'
setenv bootmenu_1 'Boot Linux (Network)=setenv rootargs root=/dev/nfs rw nfsroot=192.168.0.1:/,v4 ip=192.168.0.2:::::eth0 rootwait; run load_kernel_tftp; run boot_linux'
setenv bootmenu_2 'Boot Linux (FIT)=setenv rootargs root=/dev/mmcblk0p2 rootwait; run load_kernel_fit; run boot_linux_fit'
setenv bootmenu_3 'Boot Linux (initramfs)=run load_kernel_fat; run load_initrd; run boot_linux_initrd'
setenv bootmenu_4 'U-Boot version=version; pause; run menu'
setenv bootmenu_5 'Board information=bdinfo; pause; run menu'
setenv bootmenu_6 'Ping Host=ping 192.168.0.1; pause; run menu'
setenv bootmenu_7 'Reset=reset'
setenv bootdelay 3
setenv bootcmd 'run menu'
saveenv
