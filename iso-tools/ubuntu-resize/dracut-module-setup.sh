#!/bin/bash
#
# ubuntu-isopart dracut モジュール
#
# Ubuntu 26.04 のように initramfs 生成が dracut の環境でも
# /iso パーティション作成予約 (pre-mount での縮小・作成) が動くようにする。
# initramfs-tools 環境とは別方式で、reserve.sh が生成方式を自動判定して設置する。

check() {
	return 0
}

depends() {
	echo lvm
	return 0
}

install() {
	inst_hook pre-mount 00 "$moddir/ubuntu-isopart-wrapper.sh"
	inst_simple "$moddir/ubuntu-isopart-premount.sh" /lib/dracut/ubuntu-isopart-premount.sh
	for b in resize2fs sfdisk mke2fs mkfs.ext4 dumpe2fs e2fsck blkid partprobe findfs blockdev basename dirname head tail cut sort tee sync awk mknod; do
		inst_multiple "$b" 2>/dev/null || true
	done
	if command -v lvm >/dev/null 2>&1; then
		inst_multiple lvm 2>/dev/null || true
	fi
	if [ -f /etc/lvm/lvm.conf ]; then
		inst_simple /etc/lvm/lvm.conf
	fi
	if [ -f /etc/mke2fs.conf ]; then
		inst_simple /etc/mke2fs.conf
	fi
}
