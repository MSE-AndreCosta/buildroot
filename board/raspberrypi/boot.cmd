setenv bootmenu_delay -1
setenv ipaddr 192.168.0.2
setenv serverip 192.168.0.1
setenv netmask 255.255.255.0
setenv consoleargs 'console=ttyAMA0,115200'
setenv load_kernel_fat 'fatload mmc 0:1 ${kernel_addr_r} Image'
setenv load_kernel_tftp 'tftp ${kernel_addr_r} Image'
setenv boot_linux 'setenv bootargs ${consoleargs} ${rootargs}; booti ${kernel_addr_r} - ${fdt_addr}'
# Allow overriding bootmenu_delay by setting bootmenu_timeout
setenv menu 'bootmenu ${bootmenu_timeout}'
setenv bootmenu_0 'Boot Linux (SD Card)=setenv rootargs root=/dev/mmcblk0p2 rootwait; run load_kernel_fat; run boot_linux'
setenv bootmenu_1 'Boot Linux (Network)=setenv rootargs root=/dev/nfs rw nfsroot=192.168.0.1:/,v4 ip=192.168.0.2:::::eth0 rootwait; run load_kernel_tftp; run boot_linux'
setenv bootmenu_2 'U-Boot version=version; pause; run menu'
setenv bootmenu_3 'Board information=bdinfo; pause; run menu'
setenv bootmenu_4 'Ping Host=ping 192.168.0.1; pause; run menu'
setenv bootmenu_5 'Reset=reset'
run menu
