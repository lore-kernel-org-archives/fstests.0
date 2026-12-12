Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061895;
	b=udV4V8dxZ6wMMVnBx7+yUehAT3rWQIp8MLCyxTb0YZLgbORFrydQfC4RfFlkXIDjGF8C
	 2LiI+KmpRKjYWYD/wj4omcwAs/FZIEIlGePWdKb+UvGscO4ydPOY5zF75NYHJmKUi2CEz
	 LFlRT27YZNwBK0fXSMJ8Q75kQWZIo6DjGI1caoClLAgaTuQtLpDbHzi4bZqefwQteNVQJ
	 JTMfAPw4TZn2pg6aH26Kjvmq49hsWP3kZShLvIuEwoErKB1gIBVjYLxyJAem3+LgTAJ59
	 clyJ9feb4gsjvFPQ8cCFlFhJiKu6jFy455ldxVk1qtPWopNyVmRDrRV0tdmnJEeMPLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fP3gNyfU4Kr5hnIE0j9MNIAPPI3oqaGUelVcQzT/h/I=;
	b=tfz/2tCNgZh4nNlxu6YRQp8qYZfWRwF6wDFvlFMZDBOV1mQEpLKJzg2TaIjkqpst4jm5
	 YhrEuZpUUcODSGV0+msDPJltYJ/iHikHvudvx5eCkG++Xh8DLCtWg5bxABHM5bspUr/qm
	 I2AFvJeWCbljY+SIoYYWfmeTn+RVphCWs/p6R/KDGzqP5Hvb8qT3RSrbBIpSG8LUc9F1y
	 CU/mvabe3zXTmaLktmtA5YjPGPzDjhCeTO25gtGpEYPy3EgE0HPRp77KOYVln99Qd7ODR
	 MHGst3vBZRc/p2AVc3y8LotZqVZs3xJtBrmrnDPoE2mFbSAFEypqUgCjLO3CKEu3cIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztFsfBEq;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D0D606A31A
	for <fstests@vger.kernel.org>; Sat, 12 Dec 2026 07:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08D0D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztFsfBEq
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f47a86637fso8743345ad.1
        for <fstests@vger.kernel.org>; Fri, 11 Dec 2026 23:51:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797061894; x=1797666694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fP3gNyfU4Kr5hnIE0j9MNIAPPI3oqaGUelVcQzT/h/I=;
        b=ztFsfBEq1X3pK07kM00t/O7sZ+uZWLvaHphSYYnrUaGRCQeOT/WUj+XCzpRJxt2B93
         dAaBiEPhxSlL3akhRuCZ4leLBOyEbXlyqz2k1sWFlOTx+zmQPfDceV5JdM5YhkgHa95b
         eB6jeHo5tpO1CDfNYXX059F076/ZubfepKcMt9ADccLkLeAC+BrqLBcdzmLR1cK32nu3
         mH0yswwI72wBO1h0RXwri7BdcuGnLiCCTecZLjLle/eGGSXaZ3zb24KgsblCdyZbUeur
         Cd5LPV/09gtDexlYca1lvi7T2ya6aLZo1tR9C8fjBtQ9W82EtoKMkc/Z/9+bfpg7UwV/
         HuPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797061894; x=1797666694;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fP3gNyfU4Kr5hnIE0j9MNIAPPI3oqaGUelVcQzT/h/I=;
        b=tKGi/BI1SaYgmXKb2SCtuWayzU+DDkGDRVtZLav0OTDjJrywBecrcqXxmEC0+6M4Bp
         hevoNwIhrPevx9/HBrvg0g//Y75HQwoIgztVl62P5h76hP1GG+RnUfmex9liaEBGGX9b
         rb+DrUK/KgXfDhcTS/pfMJS5EW38jZ/fgFyuPOMPjUlhbEJjwFaY8LeihCoLeRccE5T5
         WFQx/LlBMdQnX8S7fAqe7C2BjQOtGaE6NNSOgX15gV6qMXe+fn6lZFHsDuSyPKE+YMfE
         LZbUH8ztuxe+zJ/86rm/lOxUypsx1HSWOWC960rFjjz6OESvWdnWh+Ob+Lo1WT86FUy3
         pKug==
X-Forwarded-Encrypted: i=1; AL+hErG7dZV1Xlg6+aJR15C8bRjvM6X6JijwZEXrC7FuO+RgohZLKUf4zTPX7oZbkRkIaQnDp5LKBnJt@vger.kernel.org
X-Gm-Message-State: APuU4Z9VVk7a7mDfFgw16hrpmXreVMUrdp0jyZptvfPBi/d/0McQrrvQ
	3UJtnPceOgAyMeNYLntVna0rrJGBPGwuxVr6t/giZWrWVXg1lLZgmyxMFiRU0Or9
X-Gm-Gg: AZFdTZctZ2bnWxLikvTg1P4UkOhpFmOSAmF+w6fYU4Ws0xbyh/Cbu7LM6RL8Cwh0oJA
	zQQd0aJR5M4Ihy0kqUxWQgFFVlShRoHe8KMgDqaIa3qCSnk8jwOPKAs33TYFOPNpRvoABkJDegd
	I1ZnSJ2Tnsk+yLJ9nz+QjcmiPyXpT9uFpnvutCQBL86Xx2lZ/lg8HCbOtUZk40xVeCUHwwfvfY2
	tmEnGoxRaJj1MfxanOnS9aEARKDUSD6jD5rOAHuaM6n6zd93Fh+YelD73tt4tLqCTM0gX0XF3GR
	PheH5muNbuN60Z6uNapB2kE0FuK5M/dthdgd/lA3Z0m0v3SIIsYZtWQVSVlBwl7eI9UcGV2CVI5
	MSrajVynWpC6lmINTr0z6STjD3VmQecGeTCJ8ZKDMwGxcRp7f4OD7LiOypwcRRol7ySG6mmLpw+
	b77C7OfKu1Vtdi+RE/VelVtchhm3vMljuqk6Q6sz+p4Lofr7yMN3MY6aT5xmRVHJxFGOyAGSF8T
	B/vA9bPMyKfKV67EXhnHAreIO4Svl1YPSH7+XJR84cAK2MK1EyOLFleyQOoze6T1CNFduyy0DCM
	43gyUD3Haouqodnx1RN8nOWZCn7+nu4fLoguZJYJuffbI8LD
X-Received: by 2002:a17:902:f54b:b0:2f0:2361:6da1 with SMTP id d9443c01a7336-2f49f27ead8mr8896525ad.0.1797061894079;
        Fri, 11 Dec 2026 23:51:34 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4ade415absm640085ad.36.2026.12.11.23.51.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 23:51:33 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: zlang@kernel.org
Cc: Ding Feng <dingf3ng@gmail.com>,
	fstests@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	hch@lst.de
Subject: [PATCH v3] generic: punch a hole past EOF over preallocated blocks
Date: Sat, 12 Dec 2026 15:51:11 +0800
Message-ID: <20261212075112.90119-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Blocks that fallocate(FALLOC_FL_KEEP_SIZE) allocates past EOF should be
freed by a later FALLOC_FL_PUNCH_HOLE over them; fallocate(2) says whole
blocks in the range are removed. XFS and tmpfs do so. ext4 returns
early for a hole that starts at or past i_size and leaves them allocated.

Write one block, preallocate 16 blocks with KEEP_SIZE, punch the 15
blocks past EOF, and check with fiemap that no extent is left there, and
that the size and the data below EOF are unchanged.

Signed-off-by: Ding Feng <dingf3ng@gmail.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Zorro Lang <zlang@kernel.org>
---
v3, at Zorro Lang's suggestion:
- Use _md5_checksum before and after the punch. Read the size once
  and print both checksums if the data changed.
- Use _exit 0.

v2, from the Sashiko review [1]:
- Look for extents past EOF with fiemap instead of reading st_blocks,
  which also counts xattr and extent tree blocks.
- Size the write, the preallocation and the punch in file blocks, and
  skip the test when falloc -k allocates nothing past EOF.
- Remove the test file on exit.
- Renumbered to 811: 810 is "generic: test that insert range respects
  RLIMIT_FSIZE".

On v7.4-rc5 under x86_64 QEMU, v3 fails on ext4 (an unwritten extent
remains past EOF) and passes with v2 of "ext4: punch hole beyond i_size".
It passes on XFS with and without the fix.

v2: https://lore.kernel.org/all/20261203115229.50163-1-dingf3ng@gmail.com/
v1: https://lore.kernel.org/all/20261203091452.74081-1-dingf3ng@gmail.com/
[1] https://lore.kernel.org/all/sashiko-outbox-247464@kernel.org/

 tests/generic/811     | 54 +++++++++++++++++++++++++++++++++++++++++++
 tests/generic/811.out |  2 ++
 2 files changed, 56 insertions(+)
 create mode 100755 tests/generic/811
 create mode 100644 tests/generic/811.out

diff --git a/tests/generic/811 b/tests/generic/811
new file mode 100755
index 00000000..86736358
--- /dev/null
+++ b/tests/generic/811
@@ -0,0 +1,54 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Ding Feng.  All Rights Reserved.
+#
+# FS QA Test No. 811
+#
+# Punch a hole past EOF over blocks preallocated with FALLOC_FL_KEEP_SIZE
+# and check that the blocks are freed while the size and the data below
+# EOF stay unchanged.
+#
+. ./common/preamble
+_begin_fstest auto quick punch prealloc
+
+# Override the default cleanup function.
+_cleanup()
+{
+	cd /
+	rm -f $tmp.* $file
+}
+
+_fixed_by_fs_commit ext4 xxxxxxxxxxxx \
+	"ext4: punch hole beyond i_size"
+
+_require_test
+_require_xfs_io_command "falloc" "-k"
+_require_xfs_io_command "fpunch"
+_require_xfs_io_command "fiemap" "ranged"
+
+file=$TEST_DIR/$seq.file
+bs=$(_get_file_block_size $TEST_DIR)
+
+# Print the extents of $file in [$bs, 16 * $bs), holes left out.
+extents_past_eof()
+{
+	$XFS_IO_PROG -c "fiemap $bs $((15 * bs))" $file | tail -n +2 | grep -v hole
+}
+
+rm -f $file
+$XFS_IO_PROG -f -c "pwrite -S 0x61 0 $bs" -c "falloc -k 0 $((16 * bs))" \
+	-c fsync $file >> $seqres.full
+[ -n "$(extents_past_eof)" ] || _notrun "falloc -k allocated nothing past EOF"
+before=$(_md5_checksum $file)
+
+$XFS_IO_PROG -c "fpunch $bs $((15 * bs))" -c fsync $file >> $seqres.full
+extents_past_eof
+
+after=$(_md5_checksum $file)
+fsize=$(stat -c %s $file)
+
+[ "$fsize" -eq "$bs" ] || echo "size changed to $fsize"
+[ "$after" = "$before" ] || echo "data below EOF changed: $before -> $after"
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/generic/811.out b/tests/generic/811.out
new file mode 100644
index 00000000..cf30f69b
--- /dev/null
+++ b/tests/generic/811.out
@@ -0,0 +1,2 @@
+QA output created by 811
+Silence is golden
-- 
2.56.1

