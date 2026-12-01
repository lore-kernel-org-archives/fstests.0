Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796127525;
	b=DblE1hrNZGdnTJvWB6htj+lKMCZzoL58cLQcWKu7ou3QmGIlzCCndhQMMuiW9NHgQdxF
	 Qbq885HbmT6DFgUaNMYWjEGs6HN/NZnDYtBjTf1TVfriEKWeYnXK/uCBIowIRB9X4cat/
	 NXAFe1mzHzsSjKBnLZxUNVQ5eu58h6rHOxO3X1sS8wkXXtPlLCNy/vBTeU0r1QZsHcJ0M
	 nfnPKNek76ljZ9Qe0ybbpzwyI55tQy3Kp/Xx9Z26XvUmVDjAhQ9XsnqyYkYTN8V1irqzC
	 VwY6jvbcAnMlSLjwISAA+75XxKdDdl4OX2ZUb4Trw+qhZxPb35eHXsk7bLGW7bcWa5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127525;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SacyqnUYl8py8fetlyvM/lSVfOohRuT8MNrKCGjMHhg=;
	b=H+3fgJnHrQidRvCmwhChz6uEZBbZ2WB/9SXUQboRPr2mK9E9peSKnvnxdDRKgyDRLGYk
	 YjHaNqmLT5iUp2ci1vjPfjqVzGdkACxNtVCjXGTx7lv2PS2LAd+RXcLkt1zKXvR6m/WN1
	 YA6/Cdp784C/h68+SL8Lj3mLwh6mjV3OQ5nsUV7Cr007drWLhx6S3Fbks0N4uA8qJEkKa
	 KyoMx4fDN+Qk0o63y91WIESIHVojVytPMVTUrb6F3BmxolEjekA/As+BjGLzAefWDPaz2
	 pY70UouJwBBvl4B4x5VkYjuTj2qolcGmKlIxJQSIEWKF19KvVa8eQ+DIAEPs+2t7BxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBl6rJwR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C46EB606A32A;
	Tue,  1 Dec 2026 12:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBl6rJwR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796127525;
	b=MNEA1nuzGTJ8D2ygLId9tvb478G6ipds4OY0KKRuo+NqRJxOvURhBWxXmnCG3em0b3OL
	 ZyDMdvOnIqX99dN4u5Y0Mu+7b1boXGbGMj/+LOi/RiBHxsBBNZdaA3E1EDnzpG38oYoum
	 WFM3WAClB9qV0oKA3XVppREcZiBkQLnNeVaO+k/0mCa7wze3W8EXblD6RYGiPJZCxwOF+
	 bM7CuaUX/ncEj7gqf2ypC7hy24ohPkc4GrCGzoYdWzg4QdF7Rc9/cdIhPacr/DhM2Mr/m
	 pJCML01m/kQjtAA0Eo0BheGd/GJBZBnULakZrHEMf/wculLpaYr8GxJRnc6558lCo/w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796127525;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SacyqnUYl8py8fetlyvM/lSVfOohRuT8MNrKCGjMHhg=;
	b=zg2ZEDgbs+1cd7mc29b/0/mSWLL4tSsEneH+DEapNza8f+hkJ3glt/xAFD3kqQU6F9VJ
	 zJ1yr/knT0/7CcSlTczDX09fGyP5UZ+Qv4QNySKf5yzAH+5q36cA0whD1sPFp7dZ62hdf
	 ElXk9cB+zbPFN8okjFwXseQXGO0sGg3EQnwMnducttfpB1x9+0yU8YCWVfyUhZuKpEieT
	 2gV1QcpY3MYUimDyTv4W2MIdAKTEuR7m9GyMH4XQ0fjaoA2nwjC+u7u+kvcEdt6Y8utn+
	 Ia/qWSoFNVEYIo+lTKjYd/6oX2FAO/ndgEpi3TIXgOYSX1kRCJQQvnliUsjKj/2WEUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 26FC91F0089F;
	Tue,  1 Dec 2026 12:18:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127525;
	bh=SacyqnUYl8py8fetlyvM/lSVfOohRuT8MNrKCGjMHhg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eBl6rJwR6MOTn4NiSgUjqXGmI19p8eJb+jwL2C43e31ttLTnVRk+mSpldvXOnx+8F
	 jnEoNIg9aFHrEYbBILjtazr/HLNnDBCE8INH6oOHHYnbTG+t/TGKArm5MyPbxpXb+q
	 ftWiWxVhD/mOsS/saY0Og1AFRUbQTWnI3GoMCsiSigmAkgkz4+gxVIQffZxz+JsoMJ
	 x4TiQaeXgWxllvW9YWlgfTKb+Qa6lrMJu+u5fnjH5ES1duqRh6xK+mwL3XribbnHkC
	 6Z7vpzDrLLHUU+0AT7GWVDJ24tsyxYHeyRSqyD6flT4G7P2graG7naBJEza4azoYFb
	 jmfxhO0i8ZYjg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A89C54EDAF;
	Tue,  1 Dec 2026 12:18:33 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 01 Dec 2026 13:18:35 +0100
Subject: [PATCH v4 4/4] generic: test a short copy into a hole of reused
 blocks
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
Message-Id: <20261201-ntfs-reproducers-v4-4-a4ba02e7444b@proton.me>
References: <20261201-ntfs-reproducers-v4-0-a4ba02e7444b@proton.me>
In-Reply-To: <20261201-ntfs-reproducers-v4-0-a4ba02e7444b@proton.me>
To: fstests@vger.kernel.org, Zorro Lang <zlang@kernel.org>
Cc: ntfs@lists.linux.dev, Namjae Jeon <linkinjeon@kernel.org>, 
 Hyunchul Lee <hyc.lee@gmail.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7163;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=R8yx0UyndnmP0J2J54Q0ypoHztrgWY9WFHiPZO1hGyE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmy+3RLLvu9lWcJaseuIQNW+A1efKep0CJ1NdzJvPnq61
 451/qqCjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAExkqQLDP9U/EUIMTPlVl4u/
 Xi4/tNwrw1jU+WKIVMe76U2tB8ul0hn+hxyR/cpnab2yJ/YUz/8dPDNEzD7rvvkiKnvO8OPpn0U
 5XAA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

When a buffered write into a hole stops part way through a block
because the source buffer hits an unreadable page, only the copied
bytes are dirty. A filesystem that allocates in units larger than the
blocks it tracks as dirty must zero the rest of the allocation, or the
reused blocks expose old data.

On ntfs the rest of the cluster read back old file contents after an
fsync and a remount, with 4 KiB and with 64 KiB clusters. The fix is
"ntfs: zero the rest of a new cluster after a short buffered write"
from the ntfs delayed allocation series, still under review.

Add a test that fills a 512 MiB filesystem with data, frees the blocks
of a file by truncating it to zero and back, and writes two and a half
blocks into the hole from a buffer whose readable part ends in the
first, second or third block. After an fsync and a remount it compares
the file with the expected data and zeroes.

A fill pass that does not run out of space or fails in another way,
or a sync that fails, fails the test, as some blocks may then never
have held data. The test does not run when online discard is on, as
discard may zero the freed blocks. It reads the options the filesystem
is mounted with, as some filesystems turn discard on by default.

Link: https://lore.kernel.org/all/20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me/
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 tests/generic/818     | 117 ++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/generic/818.out |   2 +
 2 files changed, 119 insertions(+)

diff --git a/tests/generic/818 b/tests/generic/818
new file mode 100755
index 00000000..e894b778
--- /dev/null
+++ b/tests/generic/818
@@ -0,0 +1,117 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Ernest Borowski.  All Rights Reserved.
+#
+# FS QA Test No. 818
+#
+# A buffered write into a hole whose copy from user space stops part way
+# through a block, because the source buffer runs into an unreadable page,
+# must leave everything it did not write reading as zeroes once the data is on
+# the disk.  The blocks the hole gets may have held data before, so a block
+# that is allocated but only partly written would expose that old data.
+#
+# Fill a small filesystem with data, so that every block the hole can get held
+# data before.  Then fill a file and fsync it, truncate it to zero and back to
+# its size so that its old blocks are free again, write its last byte, and
+# write two and a half blocks at a block boundary from a buffer with only part
+# of it readable.  After an fsync and a remount the file must hold the bytes
+# the write returned and zeroes around them.
+#
+. ./common/preamble
+_begin_fstest auto quick rw
+
+_fixed_by_fs_commit ntfs xxxxxxxxxxxx \
+	"ntfs: zero the rest of a new cluster after a short buffered write"
+
+_require_scratch
+# Compressed data would not fill the filesystem.
+_require_no_compress
+_require_test_program "pwrite-short-copy"
+
+_scratch_mkfs_sized $((512 * 1024 * 1024)) >> "$seqres.full" 2>&1
+_scratch_mount
+
+# Online discard can make freed blocks read back as zeroes, which hides the
+# missing zeroing.  Some filesystems turn it on by default, so look at the
+# options the filesystem is mounted with, not at MOUNT_OPTIONS.
+if findmnt -rn -o OPTIONS "$SCRATCH_MNT" | tr ',' '\n' | \
+		grep -E -q '^discard(=|$)'; then
+	_notrun "online discard is enabled on the scratch filesystem"
+fi
+
+blksz=$(_get_file_block_size "$SCRATCH_MNT")
+size=$((32 * blksz))
+off=$((8 * blksz))
+len=$((2 * blksz + blksz / 2))
+file=$SCRATCH_MNT/file
+
+# Write file $2 with writes of $1 bytes until the filesystem is full.  A pass
+# that fails in another way, or that does not fill the filesystem, would leave
+# blocks that never held data, and the test would then prove nothing.
+fill_pass()
+{
+	local out
+	local enospc="^(pwrite|$2): No space left on device\$"
+
+	out=$($XFS_IO_PROG -f -c "pwrite -S 0xcd -b $1 0 512m" "$2" 2>&1)
+	echo "$out" >> "$seqres.full"
+	# A write that runs out of space part way comes back short, and xfs_io
+	# then stops without an error message; a write with no space left
+	# fails with ENOSPC, and so may creating the file after a full pass.
+	# shellcheck disable=SC2016 # $2 is the awk field, not a shell variable
+	if ! echo "$out" | grep -q -E "$enospc" &&
+	   ! echo "$out" | $AWK_PROG '/^wrote [0-9]+\/[0-9]+ bytes/ {
+			split($2, n, "/"); if (n[1] + 0 < n[2] + 0) short = 1 }
+			END { exit !short }'; then
+		_fail "writes of $1 bytes to $2 did not run out of space"
+	fi
+	if echo "$out" | grep -E "^(pwrite|$2): " | \
+			grep -q -v 'No space left on device'; then
+		_fail "writes of $1 bytes to $2 failed, see $seqres.full"
+	fi
+	_scratch_sync || _fail "syncfs after writes of $1 bytes failed"
+}
+
+# Write until ENOSPC, in large and then in single blocks, so that the only free
+# space left is what the file and the spare file free again.  _fill_fs is not
+# used, as it may preallocate, which writes no data.  The syncs let delayed
+# allocation give back what it reserved, so that the next pass writes it.
+$XFS_IO_PROG -f -c "pwrite -q -S 0xab 0 $size" -c fsync "$file"
+$XFS_IO_PROG -f -c "pwrite -q -S 0x33 0 $((2 * size))" -c fsync \
+	"$SCRATCH_MNT/spare"
+fill_pass 1m "$SCRATCH_MNT/fill1"
+fill_pass "$blksz" "$SCRATCH_MNT/fill2"
+rm -f "$SCRATCH_MNT/spare"
+_scratch_sync || _fail "syncfs after removing the spare file failed"
+$DF_PROG "$SCRATCH_MNT" >> "$seqres.full"
+
+# _scratch_cycle_mount sets $ret, so the write's result is kept in $written.
+# Short copies that end in the first, second and third block of the write.
+for copy in $((blksz / 4)) $((blksz + blksz / 4)) $((2 * blksz + blksz / 8)); do
+	$XFS_IO_PROG -f -c "pwrite -q -S 0xab 0 $size" -c fsync \
+		-c "truncate 0" -c "truncate $size" \
+		-c "pwrite -q -S 0x01 $((size - 1)) 1" "$file"
+	written=$("$here/src/pwrite-short-copy" "$file" "$off" "$len" \
+		"$copy") || _fail "pwrite-short-copy failed"
+	msg="copy $copy: write of $len bytes at $off returned $written"
+	echo "$msg" >> "$seqres.full"
+	# The first $copy bytes of the buffer are readable, so the write must
+	# store some of them and stop at the first unreadable byte.
+	if [ "$written" -le 0 ] || [ "$written" -gt "$copy" ]; then
+		echo "$msg"
+		continue
+	fi
+	$XFS_IO_PROG -c fsync "$file"
+	# shellcheck disable=SC2119 # the mount options argument is optional
+	_scratch_cycle_mount
+
+	rm -f "$tmp.expected"
+	$XFS_IO_PROG -f -c "truncate $size" \
+		-c "pwrite -q -S 0x01 $((size - 1)) 1" \
+		-c "pwrite -q -S 0x5c $off $written" "$tmp.expected"
+	cmp -s "$file" "$tmp.expected" || \
+		echo "copy $copy: file contents differ after a short copy"
+done
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/generic/818.out b/tests/generic/818.out
new file mode 100644
index 00000000..cb099786
--- /dev/null
+++ b/tests/generic/818.out
@@ -0,0 +1,2 @@
+QA output created by 818
+Silence is golden

-- 
2.56.1


