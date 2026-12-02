%define device pipa
%define kernel_arch arm64
%define device_target_cpu aarch64

%define extra_config sfos-pipa_defconfig
%define defconfig %{extra_config}
%define source_directory linux
%define apply_patches 1

%define build_modules 1
%define build_Image 1
%define kernel_image Image.gz

%define ramdisk_directory ramdisk

%define deviceinfo_dtb qcom/sm8250-xiaomi-pipa-csot.dtb
%define devicetrees qcom/sm8250-xiaomi-pipa-csot.dtb qcom/sm8250-xiaomi-pipa-tianma.dtb
%define deviceinfo_append_dtb true
%define deviceinfo_kernel_cmdline console=tty0
%define deviceinfo_flash_pagesize 4096
%define deviceinfo_flash_offset_base 0x00000000
%define deviceinfo_flash_offset_kernel 0x00008000
%define deviceinfo_flash_offset_ramdisk 0x01000000
%define deviceinfo_flash_offset_second 0x00000000
%define deviceinfo_flash_offset_tags 0x00000100
%define deviceinfo_bootimg_header_version 0
%define deviceinfo_bootimg_os_version 0
%define deviceinfo_bootimg_os_patch_level 0

Version:        7.2.4
Release:        1

Provides:       droid-hal-pipa-kernel
Provides:       droid-hal-pipa-kernel-modules

BuildRequires:  git

%include kernel-adaptation-simplified/kernel-adaptation-simplified.inc
