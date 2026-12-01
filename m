Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796127525;
	b=azwiX7OAGHw3UluCEfZ/ZD9RmMZy29UFjl9c/LmH1tzfNEIQYeb5mG8Uoz3Ur7NEF4Lq
	 X8BWziV3aDza/rQMzL6TONCZU3CDuYgaDudJMyb2fxnYfBUNXn04j7Qsv2f1nMBTkqaSx
	 isV83eo08ZUY6g8SqqhnkkBEoQIMSGL5l3fumHE1uZRj1cdqL7xmHrdgGiTkp9KW1rZUF
	 3ZnME9+MypANoJebAswu3lkOk3jvhO7UCuk0UKFFjoY9cf1p8vBOpN+gr9lpfitsZrS3K
	 +T1TGbv0TjEls0C3wEk/OowZmbKYsTqOzA81MIQpmhGN3QxULYj8sPCepj7WI2IYaVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127525;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qOvShfZbKXzb2pJKxOxb3tgD6/+oWTLOh2qIovoWnHQ=;
	b=COqIEfr5rltbG13n8q0HZg0f0kULPf1a1gcuN0pAltKFVa7TyGH8Fxg648j6N4wa0pRP
	 7p3hAFV8v4Hng8EObTIFlTf2PRthcjx73VP6ruE9AiJ5EFswuGcoTQR1Pk9jT0JwBWU1z
	 RRDwbZPaKUqwiLFa6sEsA7LYxeDVItxNUrQ+O2cYa0HuZKrGL6S4MM0iUT5HDfsuzitNK
	 ari0tAP9fGXUk+OzOetEpDnf4gp/OhryJFXFR87Gx//U0DDIAeKU2boJONxBxvDmZIsjq
	 NL+cm+tVOarsDLz5goLbm5vXv0OnDc1xr9HWgNW8++5Wyvza4cdx1xeLFbV7h5rB+VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvsgfcY9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DED606A329;
	Tue,  1 Dec 2026 12:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvsgfcY9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796127525;
	b=vOQZkxrhLdNgFf4F4DPtDDs2gCv6flyqMF8AjXZpRQIOhgK2sczRG6j+Qo0R/Fp5/zhy
	 Ykpj3spvo1eAc6ou0DC2FsHraoKvSvZLrQz03wa3H4jwFVd7q7Sn5PuR4SMogTr3PoPrM
	 Qz927+O9IyAqQiowBl/qqTpCHxfyOY+ENxkEN+6BQ/khMvLZElhxuT0MXN/C8oH1FSRIh
	 7Rdy9rYrjubX4bCkSbKTAHDqU1/+CS4GcZLQ1syNWdScrqGeVi3SUZmfcffDIMj2kGWQv
	 XS3kY/7TNyVO2fmFq6COkxOq1IdliZXazXDs/vkhEKOko+T2fdTMu19F8TF6eXUvtyA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796127525;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qOvShfZbKXzb2pJKxOxb3tgD6/+oWTLOh2qIovoWnHQ=;
	b=zlyd+jQzaHDq/RlbvQILMFontakuEkiAuEy4HwJZCP3JkaRdlhHUesAmpg7lm9g6tl9a
	 QmNW8AWNTQx4mpY/rkKegAfdXxZbhVZOtPZNFaSOSdq/fX37cb28CzSgIDjmJ1teCzXSa
	 9tud514zlyRMmgRca0ZB83Y+LspRyZvdErrrwTfsveQDNDLEC0daIZVI08RdRxmW3XEJb
	 Od6j3JGUoL1G6vjsou4xsFlM6w0OzRFdQN0PICTy4RMwXGKdYVaDSLpgQcenzuFWLCLBa
	 3MkbKn4iiTU0QMtwiN3RCXim5zr7BdYtP1H8E+Bw+TqwvWsnnpJ7h78OX2QsZsLuXIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AAFB51F0089A;
	Tue,  1 Dec 2026 12:18:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127525;
	bh=qOvShfZbKXzb2pJKxOxb3tgD6/+oWTLOh2qIovoWnHQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gvsgfcY9uQ7umANxTR3QM9TdmJYeLHW+VHP7t2dOnk5XCLYMyBNehVVinjsXvFY1G
	 NyVDuPdiRoMV/UwDM8iY19c9K4ereJeJ8nGp1R3nS1SDFeLTps0s65ieDHjZNfdeWG
	 +hQ0WL+Vp99CeQQVQGXe2ceS/Frq3qDorranu402BqQVrVSjhTVC2Ru59FWby0MQlh
	 JlMDsuh+z3vK/JNJomsoKClpje35CWZ1Xubh8mbEqkGssq0uL+zA1DAfp9c4tQnffC
	 zIK+wWAxA582CUt1vOeokV5ycQam4f7OEgXwWgB4YHvicyWPqNv5VZUOjJPkTVt/KD
	 NqJN6UKFXB5CQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 382A34ED93;
	Tue,  1 Dec 2026 12:18:33 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 01 Dec 2026 13:18:32 +0100
Subject: [PATCH v4 1/4] common: add support for the ntfs driver
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-ntfs-reproducers-v4-1-a4ba02e7444b@proton.me>
References: <20261201-ntfs-reproducers-v4-0-a4ba02e7444b@proton.me>
In-Reply-To: <20261201-ntfs-reproducers-v4-0-a4ba02e7444b@proton.me>
To: fstests@vger.kernel.org, Zorro Lang <zlang@kernel.org>
Cc: ntfs@lists.linux.dev, Namjae Jeon <linkinjeon@kernel.org>, 
 Hyunchul Lee <hyc.lee@gmail.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6263;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=KaRo9fM5KR4mcZ+6EUvnaOA9Zgw1V+Tl/qu0+Ok62SI=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmy+3eJtyk+ntl5udzAML8toPBN/rv6PYf+X40xvrnL8b
 t9tz/a3o5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABPJrmX4H8Opc8zl3e8zW6Zt
 m7V40uxJwtaTTnz8sz/A6aFQKLfI4T8MfwUW6NoniTQHBjxQdL34cNenuVZvP8eJnD0g+kxTS2H
 SMR4A
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

Add fstests support for the kernel ntfs driver (fs/ntfs), using
mkfs.ntfs and fsck.ntfs from ntfsprogs-plus. Check that both tools
exist when the filesystem is set up, wire up NTFS_MOUNT_OPTIONS, and
keep the generic "fsck -t ntfs -n" check path.

Call mkfs.ntfs with --quick to skip zeroing the whole device and with
--force to format a device that is not a partition, and filter its
warnings about such a device in _scratch_mkfs. Implement
_try_scratch_mkfs_sized and _scratch_mkfs_blocksized, passing the size
in sectors and never passing a second -c, which mkfs.ntfs rejects.

List ntfs as lacking metadata journaling. The driver only checks and
empties $LogFile at mount and never logs a change.

Pass -i in _mount() when FSTYP or OVL_BASE_FSTYP is ntfs. This keeps
every mount and remount on the kernel driver instead of handing off to
a mount.ntfs helper if one is installed.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 common/config |  9 +++++++++
 common/rc     | 58 +++++++++++++++++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 64 insertions(+), 3 deletions(-)

diff --git a/common/config b/common/config
index 69e5d833..8d5c7178 100644
--- a/common/config
+++ b/common/config
@@ -335,6 +335,8 @@ export MKFS_AFS_PROG="false"
 export MKFS_CIFS_PROG="false"
 export MKFS_OVERLAY_PROG="false"
 export MKFS_REISER4_PROG=$(type -P mkfs.reiser4)
+# shellcheck disable=SC2155 # written like the other _PROG lines
+export MKFS_NTFS_PROG=$(type -P mkfs.ntfs)
 export E2FSCK_PROG=$(type -P e2fsck)
 export TUNE2FS_PROG=$(type -P tune2fs)
 export FSCK_OVERLAY_PROG=$(type -P fsck.overlay)
@@ -409,6 +411,9 @@ _common_mount_opts()
 	ubifs)
 		echo $UBIFS_MOUNT_OPTIONS
 		;;
+	ntfs)
+		echo "$NTFS_MOUNT_OPTIONS"
+		;;
 	*)
 		;;
 	esac
@@ -550,6 +555,10 @@ _source_specific_fs()
 		;;
 	pvfs2)
 		;;
+	ntfs)
+		[ "$MKFS_NTFS_PROG" = "" ] && _fatal "mkfs.ntfs not found"
+		type -P fsck.ntfs >/dev/null || _fatal "fsck.ntfs not found"
+		;;
 	ubifs)
 		[ "$UBIUPDATEVOL_PROG" = "" ] && _fatal "ubiupdatevol not found"
 		. ./common/ubifs
diff --git a/common/rc b/common/rc
index 750a8d83..2e5272e1 100644
--- a/common/rc
+++ b/common/rc
@@ -310,10 +310,17 @@ _has_dmesg_since_option()
 
 _mount()
 {
-	$MOUNT_PROG "$@"
+	local opts=()
+
+	# mount(8) hands an ntfs mount to a mount.ntfs helper when one is
+	# installed; -i keeps every mount and remount on the kernel driver,
+	# including the base filesystem under overlayfs
+	[ "$FSTYP" = "ntfs" ] || [ "$OVL_BASE_FSTYP" = "ntfs" ] && opts=(-i)
+	$MOUNT_PROG "${opts[@]}" "$@"
 	ret=$?
 	if [ "$ret" -ne 0 ]; then
-		echo "\"$MOUNT_PROG $*\" failed at $(date)" >> "$seqres.mountfail?"
+		echo "\"$MOUNT_PROG ${opts[*]} $*\" failed at $(date)" \
+			>> "$seqres.mountfail?"
 		if _has_dmesg_since_option; then
 			dmesg --since '30s ago' >> "$seqres.mountfail?"
 		else
@@ -904,6 +911,10 @@ _test_mkfs()
     btrfs)
         $MKFS_BTRFS_PROG $MKFS_OPTIONS $* $TEST_DEV > /dev/null
 	;;
+    ntfs)
+	# shellcheck disable=SC2048,SC2086 # one word may hold several options
+	$MKFS_NTFS_PROG --quick --force $MKFS_OPTIONS $* "$TEST_DEV" > /dev/null
+	;;
     ext2|ext3|ext4)
 	$MKFS_PROG -t $FSTYP -- -F $MKFS_OPTIONS $* $TEST_DEV
 	;;
@@ -953,6 +964,10 @@ _try_mkfs_dev()
     btrfs)
         $MKFS_BTRFS_PROG $MKFS_OPTIONS $*
 	;;
+    ntfs)
+	# shellcheck disable=SC2048,SC2086 # one word may hold several options
+	$MKFS_NTFS_PROG --quick --force $MKFS_OPTIONS $*
+	;;
     ext2|ext3|ext4)
 	$MKFS_PROG -t $FSTYP -- -F $MKFS_OPTIONS $*
 	;;
@@ -1069,6 +1084,16 @@ _scratch_mkfs()
 		mkfs_cmd="$MKFS_BCACHEFS_PROG"
 		mkfs_filter="cat"
 		;;
+	ntfs)
+		# --quick skips zeroing the whole device, --force formats a
+		# device that is not a partition; drop the warnings about that
+		# and about the boot geometry of such a device
+		mkfs_cmd="$MKFS_NTFS_PROG --quick --force"
+		mkfs_filter="grep -v -e \"is entire device\""
+		mkfs_filter+=" -e \"forced anyway\""
+		mkfs_filter+=" -e \"could not be obtained automatically\""
+		mkfs_filter+=" -e \"boot from\""
+		;;
 	*)
 		mkfs_cmd="yes | $MKFS_PROG -t $FSTYP --"
 		mkfs_filter="cat"
@@ -1313,6 +1338,10 @@ _try_scratch_mkfs_sized()
 		# If no block size is given by local.confg or parameter, blocksize_opt is empty.
 		# Let MKFS_BCACHEFS_PROG decide block size on its own.
 		;;
+	ntfs)
+		def_blksz=$(echo "$MKFS_OPTIONS" | sed -rn \
+			's/(.* )?(-c|--cluster-size)[ =]?([0-9]+).*/\3/p')
+		;;
 	esac
 
 	[ -n "$def_blksz" ] && blocksize=$def_blksz
@@ -1425,6 +1454,22 @@ _try_scratch_mkfs_sized()
 	bcachefs)
 		$MKFS_BCACHEFS_PROG $MKFS_OPTIONS --fs_size=$fssize $blocksize_opt "$@" $SCRATCH_DEV
 		;;
+	ntfs)
+		# mkfs.ntfs refuses a second -c, and takes the size after the
+		# device, in sectors of the -s size or else of the device's
+		local cluster_opt=(-c "$blocksize")
+		local sector_size
+
+		sector_size=$(echo "$MKFS_OPTIONS" | sed -rn \
+			's/(.* )?(-s|--sector-size)[ =]?([0-9]+).*/\3/p')
+		[ -n "$sector_size" ] || \
+			sector_size=$(blockdev --getss "$SCRATCH_DEV")
+		[ -n "$def_blksz" ] && cluster_opt=()
+		# shellcheck disable=SC2086 # MKFS_OPTIONS holds several options
+		$MKFS_NTFS_PROG --quick --force $MKFS_OPTIONS \
+			"${cluster_opt[@]}" "$@" "$SCRATCH_DEV" \
+			$((fssize / sector_size))
+		;;
 	*)
 		_notrun "Filesystem $FSTYP not supported in _scratch_mkfs_sized"
 		;;
@@ -1517,6 +1562,13 @@ _scratch_mkfs_blocksized()
 	udf)
 		_scratch_mkfs -b $blocksize
 		;;
+	ntfs)
+		# mkfs.ntfs refuses a second -c, so the size asked for here
+		# replaces one in MKFS_OPTIONS
+		MKFS_OPTIONS=$(echo "$MKFS_OPTIONS" | \
+			sed -E 's/(^| )(-c|--cluster-size)[ =]?[0-9]+//') \
+			_scratch_mkfs -c "$blocksize"
+		;;
 	*)
 		_notrun "Filesystem $FSTYP not supported in _scratch_mkfs_blocksized"
 		;;
@@ -4386,7 +4438,7 @@ _has_metadata_journaling()
 	fi
 
 	case "$FSTYP" in
-	ext2|vfat|msdos|udf|exfat|tmpfs|hfs|hfsplus)
+	ext2|vfat|msdos|udf|exfat|ntfs|tmpfs|hfs|hfsplus)
 		echo "$FSTYP does not support metadata journaling"
 		return 1
 		;;

-- 
2.56.1


