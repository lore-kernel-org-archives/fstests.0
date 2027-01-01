Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798803669;
	b=mZdvQe5O8divP8VUb3yZHjUeDOV43Su1hsRBnmDr4CJE1xYXJDraT1DinoAvzp1H9+Ca
	 0NHpXZ0XJ28K7vjpPCE8wy9L0wPr2v1IxD0EYUgSUaNcMBZt5r2jueIm2xq0UkLuHECMA
	 d5QrfYa5k2S7tbBs9UL7DW3KYC+zNgA6EYTeBFw7uUdW8zQAZ+xwfj9WFN5W4Hrr9Vzcx
	 Gl22s5oXiuOli805qPVx6UlBe3YUprf66jGfXlwqjAChtM/ataKF4RM2Wi+No+4HBTA0X
	 dFEzCIWug+fgYCyHWsr05nNjYU3wVUGFMuN3F+0KeFZO5YZ0ocZGT6OATEYEbGNDCdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798803669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=o+lJ5dXK/7mbdQK/rEIdZn/IgticAPzp3KRjd6Yy0kk=;
	b=bIiU7HuYeuKE8+rClRizXlDdF33pcuqlfQ6j77dAkbiyAkn/ncmbe3d6I/sMeN7sLWoA
	 eqzy32LUgKU+gNTtqWUZsYTQoM59xciTlGpiXfTXpJq/gujP625Xe5jgBt/HdGOnM5sLs
	 b/08u1ojIrTDYIFw/YQsHPrhNernJWxbg0h2G5ZBMT29sRZw8TETMuAo3pPECgpxE8EtR
	 W1kpcZqgC7bMf0V1reGDAdHp+sC4BcB43E/XktlyN5kN+mByVhXvcwnP9Z+LjqPnBZ15q
	 uHp3f7WU3In1CW7ePu9TaM9jpRuX/3qISnIHLXOzL5L3He615VCFKe1NW/1DzjSfEAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGCxZbQr;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE34606A31F
	for <fstests@vger.kernel.org>; Fri,  1 Jan 2027 11:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBE34606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGCxZbQr
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso62053145e9.3
        for <fstests@vger.kernel.org>; Fri, 01 Jan 2027 03:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798803667; x=1799408467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o+lJ5dXK/7mbdQK/rEIdZn/IgticAPzp3KRjd6Yy0kk=;
        b=MGCxZbQrkUUlzTUMGoRut5e2fyglHpPEkH+BWrLrAvN2N+KcoaDmcaphnfPw+blSwh
         w5wYLXbwgrm51loVKPOj6swIP4Wnf3kkzt5fGqA2NqsOLJ0UyY8Vg5BarxXYffAv80vU
         b5vHnwkSITOT8wZacG5Bqinl/NejxaWuUT9XPSjRiWJGbIC5e2XGCM0UFfOirLs7Q+Ah
         RlmLFNlujaxkDS9L9X8oCspvW6o72dLNgAETMahBAEbWUFfcUicqYmE7pwW4bpgtyhg+
         Mv3Z2z6fhlpMYFSOtVRDqokqhxBew654Vyqlr+ccSwQ8b+efwwrJtO8Gr2PDQETLV14c
         Ek4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798803667; x=1799408467;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o+lJ5dXK/7mbdQK/rEIdZn/IgticAPzp3KRjd6Yy0kk=;
        b=ia+vwbfWEO8+sTOiwP8UbKJ+b5V+4f5p3scATUnes1qpdmykpSIaIE5MU2CgGF4q+R
         ObVPaTzNi5EbykFfIBfFyt9jv9wGwlv6tuycQglBCanH1Qp8wD4bpgRzOCfVb+c06r85
         4aMTPhoWIUVdgA2P96C+xwPCxLc0/90SOWGZw3eJZbKlnAaasmIYLr393w5MV/4AeiFo
         zO1GVIQlhaIrCmZd1Wl0KHSg4TSO5D7aZKEzG+lx1vL9pg0m8yrrgXF1nTBHUaNvSIfj
         HIDZzIi9P7anJuWdstI9zPYBK71ARuWLOuszPoB7PXuJozqQ6tz2wjk5Vs65LCzPD/E1
         CSrA==
X-Gm-Message-State: AB4q+uG2FsnOnQDsEjFHKCmfs+WzJvVfHClWBFsUbwwnwqhZ5/QZzMKU
	R7YgxhtyobPQNKRKjsofWqHjw8erm0QiJucSEnF5v+4wdrZegrQvGENsSNrZ0r8d
X-Gm-Gg: AZFdTZcA7BDouEWb7UywEQyBcn823ThPHlKlOxcACc6ZIc4CjWG+5z26hYmRKUD+cC6
	KqVL8oB8kAi5OXntATWGMjpWRQDYIpc2YG33EgPogsbsI89I6dVbgy+sY6OiWhuTANx9Oy/koYG
	fVBtwG0KeQ1xDSN+tH/gbpneanUUve731HiqNP/ulr3VPnUdzChJppr0KDKukf4Ekms6WE4VXNe
	Pnqfc9LLyPfFBrnPbxpuHutVG46g9rl9L27nFAtw8lhDPd9gHLenKaKp7xo0VKBZVgFSA76iJIw
	NbUhyePymLgmuJC4SSz6WTudMt/+Surhkxss5mcUh+U6yj6C3vDXyWYnE1dmOXz950KGIOQrNaq
	WZ5PK0tH9O4TnF8XYwBuGaM8OeExsoX25qwvODQNeOxA73TSt2CPzgTNHRJELFdo/ARMmeCVs1C
	8c/q0H3qoOC4NkBujSf0B1GN76ee9mdAu4wT+axcVW28X24Dsx0Au/xxai2tm7Jh0e91FNDfl+R
	mews6z1rgC57ldCAeOW7mBKU7hIf31P4ffDpcn1dY/8tBHZFnG3ABRCwCAP8XCpnyDDwL/h31M4
	Q3QicuUGnDAARcsQA4UpGM/shGTodxJuSlE=
X-Received: by 2002:a05:600c:310e:b0:4bc:3ac7:ad24 with SMTP id 5b1f17b1804b1-4bdcf8cc5f5mr530320155e9.19.1798803667260;
        Fri, 01 Jan 2027 03:41:07 -0800 (PST)
Received: from LENOVO.zte.com.cn ([178.135.16.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm60496586f8f.32.2027.01.01.03.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:41:06 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: fstests@vger.kernel.org
Cc: Zorro Lang <zlang@kernel.org>,
	linux-f2fs-devel@lists.sourceforge.net
Subject: [PATCH] generic: test fsync after shrinking and extending a large file
Date: Fri,  1 Jan 2027 13:40:59 +0200
Message-ID: <20270101114059.455147-1-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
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

generic/101 tests that the range which a truncate cut off reads back as
zeros after "truncate down, truncate up, fsync, power failure".  Its
files are 125K and 253K large.  f2fs addresses the first blocks of a
file (873 with the default options) from the inode block, so these
files have no other node block, and the test does not see that f2fs
roll-forward recovery brings back the node blocks that a truncate
removed, with the old data they point to.

Add the same test with 64M files.  Also test a file that is only shrunk
before the power failure and extended after it.

On f2fs this fails without the kernel patch "f2fs: write a checkpoint
in fsync after a node block is removed" and passes with it:

    File foo content after log replay:
    0000000 aa aa aa aa aa aa aa aa aa aa aa aa aa aa aa aa
    *
    0065536 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
    *
   +3575808 aa aa aa aa aa aa aa aa aa aa aa aa aa aa aa aa
   +*
    67108864

It passes on ext4, xfs and btrfs.

An AI coding assistant (Claude) was used to write this test.

Signed-off-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
---
The kernel patch is on linux-f2fs-devel ("f2fs: write a checkpoint in
fsync after a node block is removed").  I will send the commit id for
_fixed_by_kernel_commit when it is merged.

816 is the next free number in my tree, please renumber as needed.

Tested on f69035c81d74 with 4K blocks: f2fs fails without the kernel
patch and passes with it; ext4, xfs and btrfs pass.  It takes 3 to 8
seconds in my virtual machine where generic/101 takes 4 to 7, and 45 to
60 in a slower one where generic/101 takes 25.

 tests/generic/816     | 74 +++++++++++++++++++++++++++++++++++++++++++
 tests/generic/816.out | 19 +++++++++++
 2 files changed, 93 insertions(+)
 create mode 100755 tests/generic/816
 create mode 100644 tests/generic/816.out

diff --git a/tests/generic/816 b/tests/generic/816
new file mode 100755
index 0000000..980cde1
--- /dev/null
+++ b/tests/generic/816
@@ -0,0 +1,74 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2027 Karim Al Houssam al Jobeily.  All Rights Reserved.
+#
+# FS QA Test No. 816
+#
+# Test that if we shrink a large file, extend it again and fsync it, the range
+# that was cut off reads back as zeros after a power failure.  Also test that a
+# large file which was shrunk and fsynced does not get its old data back when
+# it is extended after the power failure.
+#
+# This is the scenario of generic/101 with files that are large enough for
+# their blocks to be mapped through more than one level of metadata blocks.
+# f2fs replayed the removal of single block addresses, but not the removal of
+# whole node blocks, so the old data came back.
+#
+. ./common/preamble
+_begin_fstest auto quick metadata log shutdown
+
+. ./common/filter
+
+_require_scratch
+_require_scratch_shutdown
+_require_metadata_journaling $SCRATCH_DEV
+
+[ "$FSTYP" = "f2fs" ] && _fixed_by_kernel_commit xxxxxxxxxxxx \
+	"f2fs: write a checkpoint in fsync after a node block is removed"
+
+_scratch_mkfs >> $seqres.full 2>&1
+_scratch_mount
+
+size=$((64 * 1024 * 1024))
+
+# Create our test files and make sure everything is durably persisted.
+for f in foo bar baz; do
+	$XFS_IO_PROG -f -c "pwrite -S 0xaa -b 1M 0 $size" \
+		$SCRATCH_MNT/$f >> $seqres.full
+done
+_scratch_sync
+
+# Shrink foo and extend it to the size it had before.  We expect the first 64Kb
+# to have the value 0xaa and all the rest to have the value 0x00.
+$XFS_IO_PROG -c "truncate 64K" \
+	     -c "truncate $size" \
+	     -c "fsync" \
+	     $SCRATCH_MNT/foo
+
+# Shrink bar to 0 and write its last 64Kb.  We expect all bytes before them to
+# have the value 0x00.
+$XFS_IO_PROG -c "truncate 0" \
+	     -c "pwrite -S 0xbb $((size - 65536)) 64K" \
+	     -c "fsync" \
+	     $SCRATCH_MNT/bar >> $seqres.full
+
+# Only shrink baz.  It is extended after the power failure.
+$XFS_IO_PROG -c "truncate 64K" \
+	     -c "fsync" \
+	     $SCRATCH_MNT/baz
+
+_scratch_shutdown
+_scratch_cycle_mount
+
+$XFS_IO_PROG -c "truncate $size" $SCRATCH_MNT/baz
+
+echo "File foo content after log replay:"
+od -A d -t x1 $SCRATCH_MNT/foo
+
+echo "File bar content after log replay:"
+od -A d -t x1 $SCRATCH_MNT/bar
+
+echo "File baz content after log replay and extension:"
+od -A d -t x1 $SCRATCH_MNT/baz
+
+_exit 0
diff --git a/tests/generic/816.out b/tests/generic/816.out
new file mode 100644
index 0000000..fd13c29
--- /dev/null
+++ b/tests/generic/816.out
@@ -0,0 +1,19 @@
+QA output created by 816
+File foo content after log replay:
+0000000 aa aa aa aa aa aa aa aa aa aa aa aa aa aa aa aa
+*
+0065536 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
+*
+67108864
+File bar content after log replay:
+0000000 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
+*
+67043328 bb bb bb bb bb bb bb bb bb bb bb bb bb bb bb bb
+*
+67108864
+File baz content after log replay and extension:
+0000000 aa aa aa aa aa aa aa aa aa aa aa aa aa aa aa aa
+*
+0065536 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
+*
+67108864
-- 
2.43.0

