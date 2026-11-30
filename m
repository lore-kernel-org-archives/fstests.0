Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031301;
	b=ibXifyKUq1cdpSJhfYydtec9zObaVl5i/Wn1FsHTNbjdJNCDqTygA4tbArN4gck3rjs3
	 byMmNJ+FEPfFh/+chKDXOFATVe4FcMyVOINm/RyFZyKvm8xK003/jckx+AMX2Gziy40lt
	 shWOMCS2czR05oNsEOGibCst9TcP8HNg1ncraZTDUJ4xhOsur5oYFXkl3XYhuAmvR/hPG
	 s+2aRgi4yAG+9z6yK4Vgyhx2DjLgFcJHBIeVl/4Iisl/pdyKgixALr1uK2CVQaaovk3LK
	 3i3nkY/tST0WdFCjitwm29jqQjt31hSymtRP/TEQZ5NWpMy6HxY6onB6YaqfQapZsTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031301;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=U8EXRdeCztvp4JKtb9+GTlSzq0jnE3W9dLwmj/EWal0=;
	b=XdYsc5g5V+IV3chyX5hPydwyuPvxgPmA5DUsLn26SJ5AeSjRP4IqLPGsC9rnSJgh95cH
	 VamVEFVM67LhYYhQ5u8Z+lkWIUNmTCF1ZedmS/+w5jzjtrpWIU4kVuuDGzWD5UCFXiFEh
	 kmHExgkuaQ0+TaRV4jp5psqRELo8Gqc8+0go0ttGQh3AIEcSMR+XduD9UxPIBPNJ3FAVW
	 lst7BwW0Q56niBsCFP3KxHzOlGA6HHIcRmkVkrMkeGuiX9PiWtz9R81hay6PW2m/NbsYl
	 NXN3lYFnozCgaQ7cUeGnd/LbGkintW+HWZFLGrYjhOHOk1Ga0n0ff5L2tYwbRn/Aeiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+y6stLD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A36E606A68D;
	Mon, 30 Nov 2026 09:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+y6stLD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796031300;
	b=E3Liqm2G5VtQrbXDx3J3nMEvQcBnAIU1yvSwZAv7Nzr0ddxfzkuE6BVaLZK15a3cOD4h
	 sGYkYVVZTBk1KTmma2Q0o8Cprcq24D2PFtY28vfeM32oC3IVp+B5zWNLEiJfjC7AAJ6aM
	 7dHl7oMq/oUQIs6Ag4yL5WM7gRNUpNUyDS65bFvHxXhIOqAGASa8bSKU2DkHfXahpUskJ
	 3+PBtkpDx39Hp8gYiMAA6Qq2zft7HAubYoTC7vOcmh/H97+kV3tu223OgVxWzCNSp05Yg
	 IiJP3ZCdw7svV4Uw9JDuU/zi5gKD2HDeY23ISnQHJml4PqPGKwb1/YtEICyYSVDxSrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796031300;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=U8EXRdeCztvp4JKtb9+GTlSzq0jnE3W9dLwmj/EWal0=;
	b=OZBzhBzi1dGiCUc8jEoOH5RKcJk5IC3Z1NMeIIKdmjZ21CyxgbHohMby3rUeGm9tN5jy
	 SiEaIWfvev/eDUrOMdDx4DWtBu/MjQKLi7Gya5hrRlLY9jsvQGgDz+XhE/mNurcQ+zrny
	 7jor6cmsCq/g1lpYB0OypaSRUQnZ3U83D3WzOQFQsOH9diisernv9VkLomyfwnsTA0saE
	 SVjl6IUzwWGEgRZoHAfHkX8BCyqnlMmRStxIjsxXi/ZTjnl5F8sH5hyTXD7l3NdQId9iC
	 Zd3NNG2N1w/FGLclSJDdwqyhpWezKEYesWY/HypGAWt3EKiYJ7s+YtPQ/66m+vUb7MQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 839811F00899;
	Mon, 30 Nov 2026 09:34:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796031300;
	bh=U8EXRdeCztvp4JKtb9+GTlSzq0jnE3W9dLwmj/EWal0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=B+y6stLDkWMBEv/ryq9UCCeFi/oQeTrSTAUWAxdm/vrFbkntQtunWP3jYHdRTE3v8
	 OOwcqjAvqtyeu/jbe1PhVzUxWf5WMTX4A2xjWmI2LzMVIMjUs2Du/VAaXS9Z0q4bh+
	 L5YfMoK1O2p9YvfRBaPgfipHHfUNJjD9tXG2aAqQmBXFjlCPVNep1OPwyYK2Adai/g
	 LT/o5dJzjfGkf3ruALC3wUfR1rUnCH8zXvT6pp8q9fJvQu4vHXy0Zs2Mgdi35wEWNU
	 oK5QFd7f/Cvj8v5Qf+q8ilOf+H/RPjXSAD4Lm9IBHVmFf0pMrdcMl5hXU7XI1BLE/1
	 LgqKSln09vZ8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 16DDE4E798;
	Mon, 30 Nov 2026 09:34:46 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 30 Nov 2026 10:34:46 +0100
Subject: [PATCH v3 2/4] generic: check the size after a buffered write runs
 out of space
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
Message-Id: <20261130-ntfs-reproducers-v3-2-11c111ad6b18@proton.me>
References: <20261130-ntfs-reproducers-v3-0-11c111ad6b18@proton.me>
In-Reply-To: <20261130-ntfs-reproducers-v3-0-11c111ad6b18@proton.me>
To: fstests@vger.kernel.org, Zorro Lang <zlang@kernel.org>
Cc: ntfs@lists.linux.dev, Namjae Jeon <linkinjeon@kernel.org>, 
 Hyunchul Lee <hyc.lee@gmail.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5183;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=D3Vjr1aLZvAKSfrMDu9MJ90Bh17oeUeCol0mr40Ip5Y=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmxeZxO/dUarz9gtMJ/c2ZX0UevEjq8nN+tfa3+TXxuz0
 fnV2VPNHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZjIvgpGhkNT112auNOFb9fW
 nfOOJR0x0ykSmN8h2bVr/8eZXhdL3iUzMjQ0HX//rbmjjEnXLblvU+12xUd+rzo2KzL+7e2p25d
 9mQkA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A buffered write that runs out of free space part way returns a short
count, and the file size has to end at the last byte it wrote. ntfs raises
the size to the end of the whole request before it copies anything and
keeps it after the copy stops early, so the file grows by a tail of zeroes
that the caller never wrote; "ntfs: trim the sizes after a short write" by
Zhan Xusheng, under review on the ntfs list, fixes that. Fill a 512 MiB
filesystem, free 256 KiB or more again, write eight times as much to a file
in one write(2) that starts 64 KiB or one block before the end of the file,
and check the size before and after a remount and the contents of the file.
XFS and ext4 reserve space for all of a new range at once, so a write that
started at the end of the file failed there with nothing written; this one
stores the part over the old data and comes up short. A write error other
than ENOSPC fails the test, and a
write that fails with ENOSPC before storing anything is checked the same
way but then reported as not run. generic/275 also runs a filesystem out of
space with writes, but only checks that some data was written.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 tests/generic/816     | 91 +++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/generic/816.out |  2 ++
 2 files changed, 93 insertions(+)

diff --git a/tests/generic/816 b/tests/generic/816
new file mode 100755
index 00000000..625a8429
--- /dev/null
+++ b/tests/generic/816
@@ -0,0 +1,91 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Ernest Borowski <ernest.borowski.git@proton.me>.  All Rights Reserved.
+#
+# FS QA Test No. 816
+#
+# A buffered write that runs out of space part way must leave the file size
+# at the end of the bytes it wrote.  Fill a small filesystem, free a little
+# space again, and write more than that to a file in one write(2) that starts
+# a little before the end of the file and goes past it.  Check that the size
+# ends at the end of the old data or of the bytes the write returned,
+# whichever is further, before and after a remount, and that the file holds
+# the old data with the bytes written over it.
+#
+. ./common/preamble
+_begin_fstest auto quick rw enospc
+
+. ./common/populate
+
+_fixed_by_fs_commit ntfs xxxxxxxxxxxx \
+	"ntfs: trim the sizes after a short write"
+
+_require_scratch
+_require_no_compress
+
+_scratch_mkfs_sized $((512 * 1024 * 1024)) >> "$seqres.full" 2>&1
+_scratch_mount
+
+blksz=$(_get_file_block_size "$SCRATCH_MNT")
+unit=$((blksz > 65536 ? blksz : 65536))
+old=$((4 * unit))
+len=$((32 * unit))
+# The write starts inside the old data: a filesystem that reserves space for
+# all of a new range at once, as XFS does, then still stores the part over
+# allocated blocks and comes up short instead of failing with nothing written.
+pos=$((old - unit))
+file=$SCRATCH_MNT/file
+
+$XFS_IO_PROG -f -c "pwrite -q -S 0x11 0 $old" -c fsync "$file"
+$XFS_IO_PROG -f -c "pwrite -q -S 0x33 0 $old" -c fsync "$SCRATCH_MNT/spare"
+_fill_fs $((64 * 1024 * 1024)) "$SCRATCH_MNT/fill" "$blksz" 0 >> "$seqres.full" 2>&1
+rm -f "$SCRATCH_MNT/spare"
+_scratch_sync
+$DF_PROG "$SCRATCH_MNT" >> "$seqres.full"
+
+# One write(2) of $len bytes at $pos.  xfs_io prints the count
+# the write returned, or the error when the write failed.  ENOSPC before the
+# first byte is checked like a short write of zero bytes, any other error
+# fails the test.
+$XFS_IO_PROG -c "pwrite -S 0x22 -b $len $pos $len" "$file" > "$tmp.write" 2>&1
+cat "$tmp.write" >> "$seqres.full"
+written=$(sed -n -e 's/^wrote \([0-9]*\)\/.*/\1/p' "$tmp.write")
+if [ -z "$written" ]; then
+	grep -q "No space left on device" "$tmp.write" || \
+		_fail "write failed: $(cat "$tmp.write")"
+	written=0
+fi
+[ "$written" -lt "$len" ] || _notrun "could not run the filesystem out of space"
+
+end=$((pos + written > old ? pos + written : old))
+errors=0
+check_size()
+{
+	local size
+
+	size=$(_get_filesize "$file")
+	[ "$size" -eq "$end" ] && return
+	echo "$1: size $size after writing $written bytes at $pos"
+	errors=$((errors + 1))
+}
+
+check_size "after the write"
+# shellcheck disable=SC2119 # the mount options argument is optional
+_scratch_cycle_mount
+check_size "after remount"
+
+$XFS_IO_PROG -f -c "pwrite -q -S 0x11 0 $old" "$tmp.expected"
+[ "$written" -gt 0 ] && \
+	$XFS_IO_PROG -c "pwrite -q -S 0x22 $pos $written" "$tmp.expected"
+if ! cmp -s "$file" "$tmp.expected"; then
+	echo "file contents differ"
+	errors=$((errors + 1))
+fi
+
+# A write that failed before storing anything must not change the file either,
+# but it did not test a short write.
+[ "$written" -eq 0 ] && [ "$errors" -eq 0 ] && \
+	_notrun "the write failed with ENOSPC before storing anything"
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/generic/816.out b/tests/generic/816.out
new file mode 100644
index 00000000..a9d8f943
--- /dev/null
+++ b/tests/generic/816.out
@@ -0,0 +1,2 @@
+QA output created by 816
+Silence is golden

-- 
2.56.1


