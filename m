Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370292;
	b=E2SaicRbA2T/Y389f9Qe+oHN8ctVxoA8+cN9do1v4P+hRhME7mFE9BVYT5NRCh8OrJin
	 aWzj+vOxA1Fy04hDJHO1HgfBht0gdg8kzWZmapng9yn9Rnmo7s/UBY9djlEvqgKld7D8F
	 vcDe8qQXO+pWWSwwe7kOssywtM2luy2AjvcSj8Gl0tNjdZS/XnTPh3auebwu61dEpU278
	 cR69DAEJnR4qnZPg64eHMmy3jJbxW8+HmhNt50Aq6PZ4ko4HIPYiWh0LFEiVOf+VXnXM+
	 PYcWXIjS0Iclr1JFGcRiLaM+Rj5FJYUMg2eYgwuIU/7VXIfWKHHAua4bXTDG9dEVvKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iQOlByltzxHZTk1wOHgJLyCNvvtssfZD09vrT3D+ubo=;
	b=Puv1HkLJKSvVVabNp8LTqViyavYO16vGBu9m258pqB+zj2SnU6t9pYTY4+EMk16wJtVm
	 jPW6tNyArzO/sMGBQgUglYV3A2XireKQ/As4aEOihcp1RDVj0CRkPTBQtO94Nt+gPsF2U
	 hP+AATmqZxJYBu36rftQ0ImS6K2PQ6s+e9Nww40SVIrmVAjIwInwNPZod/iobul/kCplu
	 DlVQCtyhMGsXIWyp2IXbuiQf9ptesMmFfGyS8sLeCtsg94ghhgSGcPe7THekFMUe2CIBS
	 qrpdxuFe2YfG2zr22pl7zrhOs+UmC2qSwfMsH1eUrS64yrefRSd1kNLAQ4HZtNkWdKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HjxCCBiI;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98113606A327
	for <fstests@vger.kernel.org>; Sun, 27 Dec 2026 11:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98113606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HjxCCBiI
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f1579078b9so1384221f8f.1
        for <fstests@vger.kernel.org>; Sun, 27 Dec 2026 03:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370290; x=1798975090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQOlByltzxHZTk1wOHgJLyCNvvtssfZD09vrT3D+ubo=;
        b=HjxCCBiIfMaHmdCC+MSQn0be2TApS7fqX4jCJgQ9gC3Dpj+QBhB5B4uFLEGrHivj8X
         DUUxb/JFcP2GmO2Nj18CxWntyzZ620aHIWTRl/IV54m5nb4TsrmNd87OyslosoNhg2K1
         IBGgX+L2p+NExitznuHT0wZ9IS8zWyDQO/X0OKjAFe9eYzlXV86ao58QA1TTLQ+N3JMR
         OCn8M74kOqsgaHYx0t5K+GMpnhDQRB9434r3KhPI5ewVy34Dn8asNJgnAA7YDkSob0Ni
         49UEaDHDxFCVflMdG6RcxUjs0Ap/RGHSzd0zzTjI2zteHlzNH/j6Gy49MKYE1HxGMU8X
         OfGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370290; x=1798975090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQOlByltzxHZTk1wOHgJLyCNvvtssfZD09vrT3D+ubo=;
        b=EfD+nZCun+498z5aIr9SAN8s+99V/4YB2/n14kDZ6hU/nrOZWq1t74lH9nzCctxiSq
         i/pdRZ2v5E1wvACQ3kkw/GjxrAnW/PDkCLFJC5MlxOXCysOYZ3QoiFyCI9y4en6cjb7+
         mPdRGwTEIbdjN1HPTQROr7pyy8bIJOnimIBJWgGjVIXlLLJzt6DrGtUyt1Hbylusco1Q
         XXRg9fg4eai2fvtnc4Nf2g6eSBOq2iMalUB8PUJH3xvgC8KN9dA+CLEAA8mayBMEw8Fo
         ARY3SQ8mjUlZEZPaa8HJHGV7RHajen/xuptW+Nwp/lhZZzeB6EbzhmpFMdya29GrOCUF
         ENWA==
X-Gm-Message-State: AB4q+uHwMkyS2bGGprYHEOXrA8uUIrP28uSxOwKYn9SAzVZLOhKNIomw
	wvlHhS4c/mEuSB5aB13EuP9UAA/Ggb7/iw+hVj2uKg8Hy1Z7X7T5GvGb1QqYVUyY
X-Gm-Gg: AZFdTZeuzfVUftU9lC9mO0PdObdtx741i7mqUGa5KM5Q72FtUtBwHBV69iTXO+Uz6m9
	t17g+7+drtX3csed0FQ0u2xl1RpM5TPPvaRk7gtCZtonqa3qOQtw4GuF3eff7rEaq4oFWuX80ta
	ojEmk9mmGQf+vfensTwITEn1qCrVjFKDfNdoD84q604A0li9/gpQYNb4+YUO5BVCcvEWVPgrnwL
	bpzyk/JiezsMG/MvCLU1n4HXBXdIKoW9c4su/jv/un2hhlgbzVszz7Sc9UXbkwVcahqdrGN3Ip1
	MzzdXlPRBvnJgNKufDQxbmLMROMaaJfBW10sm2RH4hCMVdJzekLTuLZ4iCPy27zf3SQJzUdajDC
	ipqiGNcwdussZq/nH9tYJJ55jRHzg/UhqCWlbZE2TrxDlsaO/hAkvmdTffrF3GuQqKX6rxT7V7+
	gp0KTg5vWBaN9CtiTVKlEDp4BOnC8SLVadPkptrdev/eQvmPZg6FgX5QSeWVe7cqJRlojawk3xb
	5v66ZZXS/a8XluxEcxPxilsmd3NNaXA8UW++SNo/2xVJewv4SQTOGLBogqfGooyzKKbYIwg/jib
	yNBrAHlc9ko3KA/QYzSSZkJaCvtwIlCF9xUiKtmnZihbGg6Zao4t0ToHxOqTluCTTQdMwCGzlm+
	6Ogt/qHUuPsUqZTj9w56fzor1oftd3KoUoX2ZofakGw==
X-Received: by 2002:a05:6000:2b94:b0:4f1:4b09:4334 with SMTP id ffacd0b85a97d-4f14b0944fbmr13037008f8f.20.1798370289680;
        Sun, 27 Dec 2026 03:18:09 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db03:7f00:7b7f:4296:1316:98c7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f169a5492csm2372062f8f.0.2026.12.27.03.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:18:09 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests v2] btrfs: test the available space after a missing device was replaced
Date: Sun, 27 Dec 2026 12:18:08 +0100
Message-ID: <20261227111808.527814-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Replace a missing device of a RAID1, and then a second device without
unmounting. On an unfixed kernel the second replace fails with -ENOSPC, as
the space of the first new device is not taken into account.

Also fill the filesystem before the missing device is replaced, and check
that new data can be written after it.

Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
Changes in v2, all requested by Qu:
- Only get two devices for mkfs, and use _scratch_pool_mkfs() so that
  MKFS_OPTIONS are not ignored
- Wipe the missing device and wait for udev, without forget and scan

v1: https://lore.kernel.org/linux-btrfs/20261227074115.245350-1-caberliner@gmail.com/

 tests/btrfs/405     | 73 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/405.out |  2 ++
 2 files changed, 75 insertions(+)
 create mode 100755 tests/btrfs/405
 create mode 100644 tests/btrfs/405.out

diff --git a/tests/btrfs/405 b/tests/btrfs/405
new file mode 100755
index 00000000..22b4a463
--- /dev/null
+++ b/tests/btrfs/405
@@ -0,0 +1,73 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 405
+#
+# Replace a missing device of a RAID1, and then replace another device without
+# unmounting. The second replace must be able to use the unallocated space of
+# the first new device. The same goes for new data, if the filesystem was full
+# before the missing device was replaced.
+#
+. ./common/preamble
+_begin_fstest auto quick raid replace volume enospc
+
+. ./common/filter
+
+_require_scratch_dev_pool 4
+_require_scratch_dev_pool_equal_size
+_require_scratch_size $((3 * 1024 * 1024))
+_require_non_zoned_device "$SCRATCH_DEV"	# the test needs a size of 300M
+_require_command "$WIPEFS_PROG" wipefs
+_require_xfs_io_command "falloc"
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: update available space after replacing a missing device"
+
+# mkfs only uses the first two devices, the others are added later.
+devs=( $SCRATCH_DEV_POOL )
+_scratch_dev_pool_get 2
+
+# Create a RAID1, lose its third device and replace it.
+# The system chunk is on the first two devices. The first one stays small, so
+# there is not much space for RAID1 chunks while the third one is missing.
+# $1: "fill" to use all of that space before the replace
+replace_missing()
+{
+	_scratch_pool_mkfs -b 300M -d raid1 -m raid1 >> $seqres.full 2>&1 || \
+		_fail "mkfs failed"
+	_scratch_mount
+	_btrfs filesystem resize 2:max $SCRATCH_MNT
+	_btrfs device add -f ${devs[2]} $SCRATCH_MNT
+	_scratch_unmount
+
+	$WIPEFS_PROG -a ${devs[2]} >> $seqres.full
+	$UDEV_SETTLE_PROG >> $seqres.full 2>&1
+	_scratch_mount -o degraded
+
+	if [ "$1" == "fill" ]; then
+		for ((i = 0; i < 100; i++)); do
+			$XFS_IO_PROG -f -c "falloc 0 8M" $SCRATCH_MNT/old$i \
+				>> $seqres.full 2>&1 || break
+		done
+		[ $i -lt 100 ] || _fail "the filesystem is not full"
+	fi
+
+	_btrfs replace start -B -f 3 ${devs[2]} $SCRATCH_MNT
+	$BTRFS_UTIL_PROG filesystem usage -T $SCRATCH_MNT >> $seqres.full
+}
+
+replace_missing
+$BTRFS_UTIL_PROG replace start -B -f 2 ${devs[3]} $SCRATCH_MNT \
+	>> $seqres.full 2>&1 || echo "second replace failed"
+_scratch_unmount
+_check_scratch_fs
+
+replace_missing fill
+$XFS_IO_PROG -f -c "falloc 0 100M" $SCRATCH_MNT/new >> $seqres.full 2>&1 || \
+	echo "no space after the replace"
+_scratch_unmount
+_scratch_dev_pool_put
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/405.out b/tests/btrfs/405.out
new file mode 100644
index 00000000..bae761d2
--- /dev/null
+++ b/tests/btrfs/405.out
@@ -0,0 +1,2 @@
+QA output created by 405
+Silence is golden
-- 
2.98.0

