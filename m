Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796127524;
	b=gmmuUCnYCuQmLVET0BzS4kJphS+eY0Z+Ux1LMhy4emhJyygbQlxmgS+TJSCRIeOEACGI
	 JthPSTGMs7uWvAwOztSqoKYXhqcfm8liXdkbOB4+ILr75ScSI74bbI7ZRkbnBXoTVK0N9
	 jXwLifbq2Yg5GaEiZRjJaAWorJcKJwJrQBz2lnqF3LMdAR8kHfANXmo2K5F6riULQC3/9
	 XsgI+7iC1iRqIjBJ6BuwABa5YXAbj2F6Q143hL8pphG63qZoqR8qlguaWAVAf/7jxjVLh
	 tnH1Az1zDqGSX8hmuW2KXSyupyHyFpFt4K5M1rPd6lDCAI9wM9/bLONglaGd1+xpjBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127524;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PiG+Ooi6fGCD4Epi2z+3aQhMHwC2mjqSk0fXkyy3/B4=;
	b=3C9WXFmOyN6IF1dg0MAQtEMOePksrne6yX+xNcMLHBQHN360C05bJXjvyKfFgzcR1Ww9
	 FiSnurut1brJH8Hsn8IvVCaj1n+eNinUKXoAylA+W3OeArMV9PyBybSR3q+TO/SmGR9UD
	 f8os3b+9ZY5ihdV7Al4KXnTtKD8IIc7577rQT59K9MrPaNevYoNvq62KfmGBD1Lo8pwNE
	 PNGLBYXUvQEqMB0ICRp/FUXw3CNTlVrG6WDIJwD9Di8Sov2qQwJ+pcfGEGwxY7iQhfCSW
	 YG2hIRZqF25auz9ANVQDHVRmf8N6u95V2PulUZc2eY0B0/yasPdKQ8FfirZxLFp4IAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRsY8djC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D2A606A31A;
	Tue,  1 Dec 2026 12:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRsY8djC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796127523;
	b=llUhZwwrDNNU3WGOIok8Dau4/jYO+V8kcJUn3cncs1mUYqHe8SeOyXQIwNqCIO9VNUIj
	 38G2wkcNCsh1QQZhODq0WMrCxO/YOvGxZ9g8CwolruXcVx9z62G4WBS1ZJvjx95KvQtR1
	 4997lY2arMC37SjSqpeh1df9uFOVRZnO3wW6K0fb95mQcnOd39AToiuOfKznoh8vQ+b/R
	 imzAVo2MSaTja1vOUfjUaBEkBQw1rUcxgberPrnXifsgE4KnLuLYVEkqvyKx6dt/XzVFZ
	 yA7CSzuDQbi/xqXarZJFROrZ+r1koapt0/a/JhAkdL0xylA4MCWj5W9ZYbUIDA2QXOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796127523;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PiG+Ooi6fGCD4Epi2z+3aQhMHwC2mjqSk0fXkyy3/B4=;
	b=WQKXM2Y/B5DhYYiQ5SQkj1Gisw3Ji9mXOtUkofJCrgVlpg2NiKDCONkTZvCfbD37MzN9
	 +cl3Cef0tywodBdrd6emCxZIvD5zD/Zy/MvbVfLca/ISBGqwJZ3rxa9wgzaal80rbtOij
	 vSE6vOx8nCZK/I9vOMFPmsMrnsoVpYIs8JA5QrrY/JcRpUcVUvnxOtfEKA+YuUbGtkN0d
	 Gcw8Qp9kYaRC6f8oiZLtc8BK5O7r0wKmIziAIgmKPL4VmQMq53ptmt6yi3p8nr1mG+vzF
	 +V7rwQ4ktdLVxYYKyeIhMFWgadEJqppwavgUut94TUeigX/lZPzaU8vXEjbcgMCOBZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC8D81F0089B;
	Tue,  1 Dec 2026 12:18:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127523;
	bh=PiG+Ooi6fGCD4Epi2z+3aQhMHwC2mjqSk0fXkyy3/B4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dRsY8djChYqPgwYbLBO5NVx50rrK0NpCySjwjWeXThfiuD8uTtR/ZS6qEqkAUrXbH
	 iMm8Z0WkRV264Dr4V5fM5QDIZXAe8pXbF1RpJ8r+VfY2j6MojMtzVFjD9g4Rq9EpSa
	 GQyxyWfaYIHlC70dyEyCJJpsTYe16wTml+8APftojzV1tzfeAQzAy1EyP/HTO8opGS
	 eCS/XZ9lZGj9oZi0768XtNJ9UJyyNKQ3W23SX66g5uTfBwJf2gvbM34crsUuTkSYte
	 8j0P0s42rzOBOMbWJ7KZZbs+Xe+LyHqigKrLnt8bbxmTsTH3wREKGHIjhYOmUJ5Fv9
	 Y/WbMVC9Le4mg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B03B4EDA7;
	Tue,  1 Dec 2026 12:18:33 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 01 Dec 2026 13:18:33 +0100
Subject: [PATCH v4 2/4] generic: check the size after a buffered write runs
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
Message-Id: <20261201-ntfs-reproducers-v4-2-a4ba02e7444b@proton.me>
References: <20261201-ntfs-reproducers-v4-0-a4ba02e7444b@proton.me>
In-Reply-To: <20261201-ntfs-reproducers-v4-0-a4ba02e7444b@proton.me>
To: fstests@vger.kernel.org, Zorro Lang <zlang@kernel.org>
Cc: ntfs@lists.linux.dev, Namjae Jeon <linkinjeon@kernel.org>, 
 Hyunchul Lee <hyc.lee@gmail.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5011;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=jaNKLkdhIFRLX3+SPsnBGLwH4YU1MTZiUtphfiiJWQc=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmy+3eKbj0+5sv4U76PsYhfpv+9TKpXztjStfTeTQfqad
 dhc7Yt9HaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZiIgC0jw+THClfbd84UE2K4
 5vLkwL9lqyx//LU7xNdg3dn00fPHD3uG/342u8xYo3vEWeNOrZ8u1f45OWRbssoNZtmkzxIaIpr
 qnAA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

When a buffered write runs out of space part way through, it returns a
short count and must leave the file size at the end of the bytes it
wrote. ntfs raised the size to the end of the whole request before
copying and kept it after the copy stopped early, so the file grew by
zeroes that were never written. Zhan Xusheng's "ntfs: trim the sizes
after a short write", now in ntfs-next, fixes this.

Add a test that fills a small filesystem, frees a little space, and
issues one larger buffered write. Unlike generic/275, which only checks
that some data was written, it checks the file size before and after a
remount and compares the file contents.

The write starts inside the existing data rather than at EOF. XFS and
ext4 reserve space for a whole new range at once, so a write starting
at EOF fails without writing anything instead of returning a short
count. If the write still fails with ENOSPC before storing any bytes,
the test checks that the file is unchanged and reports notrun.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 tests/generic/816     | 92 +++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/generic/816.out |  2 ++
 2 files changed, 94 insertions(+)

diff --git a/tests/generic/816 b/tests/generic/816
new file mode 100755
index 00000000..624b5373
--- /dev/null
+++ b/tests/generic/816
@@ -0,0 +1,92 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Ernest Borowski.  All Rights Reserved.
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
+_fill_fs $((64 * 1024 * 1024)) "$SCRATCH_MNT/fill" "$blksz" 0 \
+	>> "$seqres.full" 2>&1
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


