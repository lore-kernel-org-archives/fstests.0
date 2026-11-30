Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031293;
	b=fw2mFM5cX+I+ujmVlBqXsy/Fp77ZhTtviObd8oMUZZGc4fcE51yB4+vPIPviLBplmQqg
	 +oRu7FWdsuMYdDs/HxyL7p7w4R+hJH7UUsW8pAegOqStyRl/DXugMqlowAmvjSaoi4E/J
	 rs/CjWAAQ4UbaXU/xsvMImTPBo+ZzclScjL5f0MuQ6Z3R37cJfZjsUqab+aSPuEEkhnl6
	 npB75cZscRvGMDGJFqdCawbkrJzlRDJfL5RkyVPyqr/bhdHiiEIM4ErI4Wxr56Debks/v
	 OkxkMBQE7i+OSUL6r+zvaog5eGDDQWL5OG5ITxcWmH0mWVZ8rz+o+WNmhYuQVwDFWuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031293;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l/yyjRaNoAzfgeX8ZTZDJL8aCZB8WAmfruH7r1TvBII=;
	b=jNIqElk1v7t072oQWjVxKzHJPULQ1bA3kYBA43m6KnFUogaF4tqIdVyJbpKRuq6ZZE46
	 ve/7LkfKZQLIXV9vBXmvZjIL4/wXSmozKVzazzHuhibg+9/kwRpBsXPmopK0MNog98990
	 KMlQfbClCUfCh33CyG2Ahv6yLlfMIWU6HPT8Ln3jvQTIvUmtE/X5RF3pjI0+97oAVT8Fz
	 ECD+3JB0NccKRBXrrZmo4pkFvsQw5hgYSPiJg5/B+6FGfCrhCKu1Rf64ua7qT+qRvQkb3
	 +b8jocaLmA6g6DA4WfUiYjCbEEJjlv0uWJHSqk6xrXH/Eeeo/xoHRyPT7r0bIav+aMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHP7CnWF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 939D3606A33B;
	Mon, 30 Nov 2026 09:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHP7CnWF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796031292;
	b=uoF5H1IYY5dc28+YzHJr/ef4dtTh3CRJrFatyo5k3L+A1hEL06SftvGq6kJxvn0TQI7J
	 gPpD6sePSlzDiHNm6vKehXnh5nD9jCAdpHorTVdJimIPYoC7YMsPyqaKgscuiHg/gHZyX
	 5UBqhKxA+slOcxRANw/7WcnHyyJ3Oq1FYXKWgCrmQfisH3mWqDF5XQe64/W6hzGd0JGTn
	 aVJ7vGVDJXVqK6HQ8m4rnKc7K9iz4ZwvhMrm7jWy+MBdNLNYAiB55dzJVHlQG/iAqUWfe
	 GdciDmQu5RCdv3xy2VspKE2he453QA3Q8HdWUTqHK3vLII4a4yuQghUXhM2wINsoApQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796031292;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l/yyjRaNoAzfgeX8ZTZDJL8aCZB8WAmfruH7r1TvBII=;
	b=vNDcN3kntT3sg86p+uSoKJmVE4Y+mXqihX/Q3qOsf89j+udFiphnOS1etj9YzmGJQ1Cv
	 xdrzh3oKCYk+GLrpdq5d2tHuThbmhXLjVx9EF8G3cwgWaEFEjTRqMJx5yr7YccN3roRRO
	 DuRfDtt5Q+DP/lfS+ZRIlIOBrKeC+fzY5uM1mqNDsnffYgtp2Q2ca3HLvc9T7JUWTHQE7
	 B3m1IoXoWa0ymMTvJICN+djKSO1rnuqmxI6Ky4e76Ns7mkvKvE3/4ERMlZj1iaYNOsTvF
	 S0nj07//5Wmk1a6hVTmGHO6epb1epGa5K6SNs4Ehkv556DWnReVenZH4ntQa7i8VnQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 622601F00898;
	Mon, 30 Nov 2026 09:34:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796031292;
	bh=l/yyjRaNoAzfgeX8ZTZDJL8aCZB8WAmfruH7r1TvBII=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oHP7CnWFMHk47NAZ4ptik2DuBRfFlJzInFOnhPUDhMo6jxMcufqM95/Knwgxm4AgM
	 kww43Whvw4WneFxCTlQ43HbX12Fn4r0rWqPzLcauPFazR7TDQQuSAyaA3MT5M5bclO
	 0I+dhkqJJ7dIYxk7Q2AxBiDkkElIwV6O2jSYFPc7TijXjvt4AnqzhEiotkA20XSPwJ
	 g+MJ+KrvSXE2oVxQMw3nicdM10M67PMQPveHuAFlW98egPDmHZNlfxh4gbYu5Tgmab
	 0hK1VEbXPV4g2D+q18rFIzsTsUknMLLHBWmqb84xlt0uVdbCrPkShJhmMi5nPZjguT
	 C5TJUXdM08qSQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E97554E797;
	Mon, 30 Nov 2026 09:34:45 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 30 Nov 2026 10:34:45 +0100
Subject: [PATCH v3 1/4] common: add support for the ntfs driver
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
Message-Id: <20261130-ntfs-reproducers-v3-1-11c111ad6b18@proton.me>
References: <20261130-ntfs-reproducers-v3-0-11c111ad6b18@proton.me>
In-Reply-To: <20261130-ntfs-reproducers-v3-0-11c111ad6b18@proton.me>
To: fstests@vger.kernel.org, Zorro Lang <zlang@kernel.org>
Cc: ntfs@lists.linux.dev, Namjae Jeon <linkinjeon@kernel.org>, 
 Hyunchul Lee <hyc.lee@gmail.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6512;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=MJz6GzzNu7kJgl3xFFMYdkc8Vrd5P1SVTCqSmUXtdoA=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmxeZxPhI3OevYpV6VSZvfJC1/LlazuqmQ7tYZn2dmHYJ
 9ZVvU4TOkpZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjCRyB8M/+MKJRUCn6k+z5c7
 w/9FLnp/CMM0v4CzzubJq/YKORrt+MvwPzxvk9ASgylT7a7G1k5KztFJlTyR9qPy0I8K61k/3iU
 EcgAA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

Volumes for the ntfs driver (fs/ntfs) are made and checked with mkfs.ntfs
and fsck.ntfs from ntfsprogs-plus, but FSTYP=ntfs only gets the generic
fallbacks today. mkfs.ntfs zeroes the whole device unless it is given
--quick and refuses a device that is not a partition unless it is given
--force, _scratch_mkfs_sized and _scratch_mkfs_blocksized skip every test
that calls them, and the tests that require metadata journaling run
although the driver only checks and empties $LogFile at mount and never
logs a change. Call mkfs.ntfs directly with --quick and --force and filter
its warnings about the device geometry, pass the size to mkfs.ntfs in
sectors of the size -s gives, or else of the device's, and the block size
as the cluster size unless MKFS_OPTIONS sets one (mkfs.ntfs refuses a
second -c), check that mkfs.ntfs and fsck.ntfs are installed, and list ntfs
among the filesystems without metadata journaling.
Pass -i in _mount() when FSTYP, or the base filesystem under overlayfs,
is ntfs, so that every mount and remount uses the kernel driver and never
a mount.ntfs helper, whatever the mount options are.
The check keeps the generic "fsck -t ntfs -n" path, which runs ntfsck.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 common/config |  9 +++++++++
 common/rc     | 52 +++++++++++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 58 insertions(+), 3 deletions(-)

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
index 750a8d83..891ca779 100644
--- a/common/rc
+++ b/common/rc
@@ -310,10 +310,16 @@ _has_dmesg_since_option()
 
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
+		echo "\"$MOUNT_PROG ${opts[*]} $*\" failed at $(date)" >> "$seqres.mountfail?"
 		if _has_dmesg_since_option; then
 			dmesg --since '30s ago' >> "$seqres.mountfail?"
 		else
@@ -904,6 +910,10 @@ _test_mkfs()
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
@@ -953,6 +963,10 @@ _try_mkfs_dev()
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
@@ -1069,6 +1083,15 @@ _scratch_mkfs()
 		mkfs_cmd="$MKFS_BCACHEFS_PROG"
 		mkfs_filter="cat"
 		;;
+	ntfs)
+		# --quick skips zeroing the whole device, --force formats a
+		# device that is not a partition; drop the warnings about that
+		# and about the boot geometry of such a device
+		mkfs_cmd="$MKFS_NTFS_PROG --quick --force"
+		mkfs_filter="grep -v -e \"is entire device\" -e \"forced anyway\""
+		mkfs_filter+=" -e \"could not be obtained automatically\""
+		mkfs_filter+=" -e \"boot from\""
+		;;
 	*)
 		mkfs_cmd="yes | $MKFS_PROG -t $FSTYP --"
 		mkfs_filter="cat"
@@ -1313,6 +1336,9 @@ _try_scratch_mkfs_sized()
 		# If no block size is given by local.confg or parameter, blocksize_opt is empty.
 		# Let MKFS_BCACHEFS_PROG decide block size on its own.
 		;;
+	ntfs)
+		def_blksz=$(echo "$MKFS_OPTIONS" | sed -rn 's/(.* )?(-c|--cluster-size)[ =]?([0-9]+).*/\3/p')
+		;;
 	esac
 
 	[ -n "$def_blksz" ] && blocksize=$def_blksz
@@ -1425,6 +1451,19 @@ _try_scratch_mkfs_sized()
 	bcachefs)
 		$MKFS_BCACHEFS_PROG $MKFS_OPTIONS --fs_size=$fssize $blocksize_opt "$@" $SCRATCH_DEV
 		;;
+	ntfs)
+		# mkfs.ntfs refuses a second -c, and takes the size after the
+		# device, in sectors of the size -s gives or else of the device's
+		local cluster_opt=(-c "$blocksize")
+		local sector_size
+
+		sector_size=$(echo "$MKFS_OPTIONS" | sed -rn 's/(.* )?(-s|--sector-size)[ =]?([0-9]+).*/\3/p')
+		[ -n "$sector_size" ] || sector_size=$(blockdev --getss "$SCRATCH_DEV")
+		[ -n "$def_blksz" ] && cluster_opt=()
+		# shellcheck disable=SC2086 # MKFS_OPTIONS holds several options
+		$MKFS_NTFS_PROG --quick --force $MKFS_OPTIONS "${cluster_opt[@]}" "$@" \
+			"$SCRATCH_DEV" $((fssize / sector_size))
+		;;
 	*)
 		_notrun "Filesystem $FSTYP not supported in _scratch_mkfs_sized"
 		;;
@@ -1517,6 +1556,13 @@ _scratch_mkfs_blocksized()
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
@@ -4386,7 +4432,7 @@ _has_metadata_journaling()
 	fi
 
 	case "$FSTYP" in
-	ext2|vfat|msdos|udf|exfat|tmpfs|hfs|hfsplus)
+	ext2|vfat|msdos|udf|exfat|ntfs|tmpfs|hfs|hfsplus)
 		echo "$FSTYP does not support metadata journaling"
 		return 1
 		;;

-- 
2.56.1


