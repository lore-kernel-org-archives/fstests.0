Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031301;
	b=2JdSpRdgBms6MMQBU2X7rCL0R2d+frt2A1uDhK63Zj/z4K5BOF1Vt/n/BxvF3Pv5MjzR
	 9AXpqDSsdkgJh1O4AG7Jg8tMecxnEfk8Ky2Jy5g6sArx3MfQWcaPF2SUIPSM11Tr2J+jc
	 oDv5DoL4LtcdlScdDjgrqeUaP87bgOHpn2RaxuEZBeQus1yEeVBkpzxzkPZifcnqog6TQ
	 dbDzxc6THCQWKthlp33Yobsj6WBmAa1NPFZwe/L2GAXUIkene+cOE8ohAPOpt7eVCeeSn
	 9Bd3ThaXxxp/6pl28u/gs2hgCd5HfiwwUOHvjsvGZ+SnlfO5KfBJBK8OyR91kvmCXlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031301;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0vM2XXhAenfaz08XijK0fEG2bl848W5S8aco4xPM3Qw=;
	b=MZu/iLuecBkyqCnXVCIibM5hdA4Wcp9s+8ucWfivry5ySeclFRwiN/9iVrJJg9rg635H
	 XDy7orJxZzQntjNJDg7zbn6qrhd6U1Tfj6elH//aJnKyN/U5I8Zh2VcdXT/dRtcsxEVSH
	 kXOFPV1WfxjK7SsKDQh+Q9N+GO28mFaAbF+N3vZQdxT851zsFBLJDvufwKy/voZwPlDtm
	 M1GlQ11rWHdKB05kvULry3pg+LVRA3CZJwCdXYr/IItQhhNCMYL5KyGYQxuuCZCca2MFy
	 TJhekDGspZTqR/h021pFzJs1QHaAOsuYVSf1JIeps1ZlwusZf6Vez9n4NZxWYkDhbcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFY72zao;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E1D606A68F;
	Mon, 30 Nov 2026 09:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFY72zao
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796031300;
	b=nQ4+u8Q21Y9iNKgJam2WSj+2PHCuTe0Exs8w/YAUs5WwQCbSM0WoQMbfE/TUnuqpsOaS
	 GePLYokq4aymazyPDr2MdJDha6Ax98QAaugaNVVEBJHQ7LHVDYLBqwlK+bVEQaHznJMLS
	 /pUJx4tYi7WXGPpPjPv3RvmejvDa8PN8iMSdD9y1nypmfg/gBpvF/zVCDzU7m20Q32ZtZ
	 Ifs9dS9oxSseQxm+/X0+rgTUgiw3fsMskn15zv1XRx9pSiOh1MDkV8FjmfR00MIYglxCA
	 uxX3CeU5aln0v0TJvxOIAB42GJDkm/ZHaQqrr5Cg4UiFT+VeBU4QVZrbmqtDnl1Mh1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796031300;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0vM2XXhAenfaz08XijK0fEG2bl848W5S8aco4xPM3Qw=;
	b=AJglAb2NpZIXeNqD9ACht5K9TiyeQWoQWhevmHt/1g5SgT6BDk/ofU4eEh6A+lUxWysh
	 WgRRGezmSL/VFG3pzImfWOEk3zt6cDQKZOeyS6eDdyL0IPmWcMcvLl752R3bO3v/lNzaQ
	 a+lasCsQHpPCD1qnQ6ANnPyZaYDr1zXwJhd3qyNCzEqvwEDHcI2yB64p+MC+0QOWN/g4P
	 KVYsf+jCdNz4K540zjqt8jNeQJwOu2U0npULGI2OWvSDoh5Apq0A1V7Jfg524qSqEz+o2
	 11MXB2MZHis80xAcPcy4YK7iKgcKTIQ92xvGWYDrWXrPSU9YszByH2Q8bzyc9Y7K/5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C776E1F0089B;
	Mon, 30 Nov 2026 09:34:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796031300;
	bh=0vM2XXhAenfaz08XijK0fEG2bl848W5S8aco4xPM3Qw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kFY72zaob7hC2oQ9/DqdT7wdUmVpqwSabfYN01KZ4ryZ/VeFI+qclVnAuqAnPqSq4
	 V0mF/3xpajKy5B1cZ4PAm0PIj/vwqtKufXoyWDvYP+89IqDifmOd0fVF8X76GNT8tM
	 BvIcJwpubqBt5UscEQ8h8cUQUWZeC6x6saJSjYsDo3D0uR/y/+cc2k0jskXM6K7fB1
	 AbSpmDI08iH/s3QHeVnvSCGCKAIOMSz1+DQhs14YtSeWIDyOBC9FRqFo5eWh0ASCnz
	 U0gQdvfXFJlObSLJUmWYbjwej5QnA3cly0QbRK3mIehw4wfTAJJgyYMTFNF6Vyqane
	 cegq/84IWBuSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5AB534E7A0;
	Mon, 30 Nov 2026 09:34:46 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 30 Nov 2026 10:34:48 +0100
Subject: [PATCH v3 4/4] generic: test a short copy into a hole of reused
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
Message-Id: <20261130-ntfs-reproducers-v3-4-11c111ad6b18@proton.me>
References: <20261130-ntfs-reproducers-v3-0-11c111ad6b18@proton.me>
In-Reply-To: <20261130-ntfs-reproducers-v3-0-11c111ad6b18@proton.me>
To: fstests@vger.kernel.org, Zorro Lang <zlang@kernel.org>
Cc: ntfs@lists.linux.dev, Namjae Jeon <linkinjeon@kernel.org>, 
 Hyunchul Lee <hyc.lee@gmail.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7282;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=wryLUm3S9tl1unKJ8PI3zI1F2HaepzbEHo5IIBNXv1I=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmxeZ5NDzvYFPT37Oh5c5i5cuULyfcNnvgWt3Kl+je1eT
 2VvLNjYUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIls8WT4X+UYy7K/v+m2Rnpw
 WoF41adDPXUcQffvpE1+/KOKdRfjREaGye6fuKY/TLl0X39ZtFH5yRfaos7nV1/3DFBwU/Pz/hz
 ODQA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

When a buffered write into a hole stops part way through a block because
its source buffer runs into an unreadable page, only the bytes copied
are dirty. A filesystem that allocates in units larger than the blocks
it tracks as dirty, as ntfs does, has to zero the rest of the
allocation, or reads return what the reused clusters held before. On
ntfs the rest of the cluster read back the old file contents after an
fsync and a remount, with 4 KiB and with 64 KiB clusters; the fix is
"ntfs: zero the rest of a new cluster after a short buffered write" from
the ntfs delayed allocation series, not merged yet. Fill a 512 MiB
filesystem with data, so that the blocks the hole gets held data before,
free the blocks of a filled file by truncating it to zero and back,
write its last byte, write two and a half blocks into the hole from a
buffer whose readable part ends in the first, second or third block, and
compare the file with the expected contents after a remount. The write
has to return a count between one and the readable length. Each fill
pass has to run out of space and fail in no other way, and each sync has
to succeed, or some blocks may never have held data. The test does not
run when the scratch filesystem is mounted with online discard, which
may zero the freed blocks; it reads the options in effect, as some
filesystems turn discard on by default.

Link: https://lore.kernel.org/all/20261124-b4-ntfs-delalloc-fixes-v2-0-f394c800ec03@proton.me/
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 tests/generic/818     | 114 ++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/generic/818.out |   2 +
 2 files changed, 116 insertions(+)

diff --git a/tests/generic/818 b/tests/generic/818
new file mode 100755
index 00000000..6211c901
--- /dev/null
+++ b/tests/generic/818
@@ -0,0 +1,114 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Ernest Borowski <ernest.borowski.git@proton.me>.  All Rights Reserved.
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
+
+	out=$($XFS_IO_PROG -f -c "pwrite -S 0xcd -b $1 0 512m" "$2" 2>&1)
+	echo "$out" >> "$seqres.full"
+	# A write that runs out of space part way comes back short, and xfs_io
+	# then stops without an error message; a write with no space left
+	# fails with ENOSPC, and so may creating the file after a full pass.
+	# shellcheck disable=SC2016 # $2 is the awk field, not a shell variable
+	if ! echo "$out" | grep -q -E "^(pwrite|$2): No space left on device\$" &&
+	   ! echo "$out" | $AWK_PROG '/^wrote [0-9]+\/[0-9]+ bytes/ {
+			split($2, n, "/"); if (n[1] + 0 < n[2] + 0) short = 1 }
+			END { exit !short }'; then
+		_fail "writes of $1 bytes to $2 did not run out of space"
+	fi
+	if echo "$out" | grep -E "^(pwrite|$2): " | grep -q -v 'No space left on device'; then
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
+	written=$("$here/src/pwrite-short-copy" "$file" "$off" "$len" "$copy") || \
+		_fail "pwrite-short-copy failed"
+	echo "copy $copy: write of $len bytes at $off returned $written" >> "$seqres.full"
+	# The first $copy bytes of the buffer are readable, so the write must
+	# store some of them and stop at the first unreadable byte.
+	if [ "$written" -le 0 ] || [ "$written" -gt "$copy" ]; then
+		echo "copy $copy: write of $len bytes at $off returned $written"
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


