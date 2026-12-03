Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295220;
	b=Y+7ZEQL4xfZSkXSXe81MTNpS62SQf/T41igHLZ3NCxnnpg7UHbTCl7otpnj/xse3YIMo
	 JboGTp2AZdJzo+vqSP3+l4Tk0QrWmL6BsoLiH2up9qi6eLJXNAYvlwCAzZQDPxlTA5P36
	 YwjWlvY17sdrWG2YNBcQKO371ixFO9RTAG1sxlzaHe4BIppNkSrQR54AUiPLUL/z9jJZO
	 7XsHchDTbSQUurOaSaiaZjqsfvhJgKpMV8sPuFVCZHGJiSnkOulm53cPL7hWtC1KwnPBI
	 4YSctUgYPFkh/3ROkM4/XUS//D0MCiTPA1Hox9FpS+JrZCZS6p2z1utB4jXFjWvH3dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CxKm6zqn1UcYkZGA2K9y+SmgYidjRSCGlCftjccqFAc=;
	b=Vx6R9Jzk7szW6J4XOHgVUb0WqTokpekgOsEUcfUuPnVvDL8wLiZ6VEaSNY9duMXVT0Ix
	 zkf3p24yI/5bjx+kzs29agjSL8IOTZ2e5khHzcvx6ScrstpT92h8kZejC2wLQ3RykQji7
	 1vLfGj1q0REX+8ButlnHgBgXLz2NYGAZpXZR6zhV/dXcIHCePKOFhyhPHAG+YmBwE4XDb
	 bn9C7NP5hmLHp80fCJ0ORqfV1AE+zJUxhRKw3OgJk9oSt8JQRIxuyYO5D3gzRn0de+K6Z
	 mayrh2Vmcje24E1h6wAy64V8oXdJEnlXnoIQtnVR0352kfoWspQ4UWi3fR/QNei6BYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a+N0/QBg";
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB68606A32C
	for <fstests@vger.kernel.org>; Thu,  3 Dec 2026 10:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB68606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+N0/QBg
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so8984599a91.0
        for <fstests@vger.kernel.org>; Thu, 03 Dec 2026 02:53:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796295220; x=1796900020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CxKm6zqn1UcYkZGA2K9y+SmgYidjRSCGlCftjccqFAc=;
        b=a+N0/QBg2JX7qwqWQW+flGtwKC7/JtD2QuxYReQwOpxSxW49z4KrUH8kw/a0swNDED
         HG8B6DtC44KFtTTLNYLFliLHwPLknje6Q40l2l/2Ot5Kmo1OpP3Z3eyOdLw2oaZ/6I1s
         uYTxcOVX/Dga/EIvaizl/lzZt38VJFwbeDIdZl381Aum1YuHtK6jT45aLBwoq/M5/hqD
         BCihoYpG4ynqWjDkUKq6Cae1oejMl89b0N/v+X2jHeSwwkxj0cZjWUr2dJTsuG8B0Gel
         gZU5Ny2vMnNs009qABKzOk/adeNjs9YyPdJg510RcWDzdgtWOsn0g7DpOF1q+PV3UfIy
         OQvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295220; x=1796900020;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CxKm6zqn1UcYkZGA2K9y+SmgYidjRSCGlCftjccqFAc=;
        b=XlJEk/pMnTEB6oIvIwKwEnl8bFONKHX5uLTWxW/kGmF7B2nbf8c1wlvvui7GujWZ2j
         FC10M1zL2JzOS4wtw6rquDa3vyWDBVNDRDHHgxERtv5yG4kK7D4bQ9mUXErFcYK2M57s
         kH6bLzYsVNwNb303uWAYSwB7A3LTKg458pimWojGzeAlzZmcjrlomBfVXM61axGl4nis
         ahmL04/fSYtPlPmSG9gIXi+p+v67GVsacI+7wDCVVUjAkkRWUEVF+nwg8DuR37k9ThfG
         prqHFpISHvTnFvM+TXjQQ6j9iuUCij0pkZuhP4F7YUHOXmhuEBbVso3Fx/MS0KEET5MI
         rGzA==
X-Gm-Message-State: APuU4Z/FTXmZqUCFh5shVGrITS7l9dHj/cnvKVJgZoeTXAyU885UNcaa
	CupANyTDuxM8aYoCDnR/3QtBSJAhdpNle79fhwpt0wxijtiT0gdjsO/EcpUyqQ==
X-Gm-Gg: AZFdTZc2xMe6iXFcuyJE860Ifa41SNlsaE4BnU3uvIFaGd5EUuocSuGhddpO03C7eGP
	QJOkMryfo+epsTYSqO9qJ222vGwhewruEzZmVOUQJCZHAyUI5OeK5MeVmUhHvOSPWfSOpcmtPMP
	GIgP7+xM/AzqWFxyTH40Vy3tiTHn6+iVImFqyw4GS/vowH+ncxqaZjukAmGdJkfV52Klwh/xmls
	bRIWXbcCLwaQclXTPeD1ohsGXuSf2leO7SZgTqLJG0KjP50PLejrISmp+Sk4UcejIKHTCvYy4+q
	for0ai/5BPxw/v789eTJYmW9zFnSPqIdnF/OTmQ8a9voeblHefLC7ve+3FPNFOlWunTfX04OqLC
	O+z5JYNMBXzclx40Tdsk0ohN5ZtuTGTBKM/+nxOMuLkJom06aF/QBx7xDGdqnx8Vzy0+O1SQE00
	vKkHlyvTwZkh+6cmNAtfiUPosH+kpNNZIQLV2qcfqqyKe1gTtI3ggySoDfBL94IeL5sA7g0r/It
	tGa+iNsuFvk6npNIpG1ATFEFIb4a5tVrAnsH4LxzpKnyAUYXJLGC3DqOiijKpkd+unCPIhnN8yb
	072w63mJHcuVugqMQorErjx66CGmQiYyI4Knodg=
X-Received: by 2002:a17:90b:3891:b0:3b4:127a:2bc2 with SMTP id 98e67ed59e1d1-3b41c8d9bfamr42943711a91.14.1796295219545;
        Thu, 03 Dec 2026 02:53:39 -0800 (PST)
Received: from localhost.localdomain ([64.118.140.61])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c784e74esm3862724a91.6.2026.12.03.02.53.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 02:53:39 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org,
	hch@infradead.org,
	jack@suse.cz,
	dennylin0707@gmail.com,
	linux-ext4@vger.kernel.org
Subject: [PATCH] generic: test that insert range respects RLIMIT_FSIZE
Date: Thu,  3 Dec 2026 18:53:30 +0800
Message-ID: <20261203105330.65937-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.55.0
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

FALLOC_FL_INSERT_RANGE grows a file by the length of the range, so it
must fail with EFBIG once the new size would exceed RLIMIT_FSIZE, as
truncate and extending fallocate do (generic/394, generic/228). XFS
refuses such an insert; ext4 checks only s_maxbytes and grows the file
past the limit.

Start from a 2-block file: inserting one block under a 2-block limit
must fail and leave the size unchanged, and the same insert under a
3-block limit must succeed.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
Tested on v7.4-rc5, x86_64 under QEMU:

  ext4  fails: the insert under the 2-block limit succeeds, size 3
  ext4 with "ext4: check RLIMIT_FSIZE in insert range" [1]  passes
  xfs   passes, with and without that patch

[1] https://lore.kernel.org/all/20261116185810.82581-1-dennylin0707@gmail.com/

 tests/generic/810     | 46 +++++++++++++++++++++++++++++++++++++++++++
 tests/generic/810.out |  6 ++++++
 2 files changed, 52 insertions(+)
 create mode 100755 tests/generic/810
 create mode 100644 tests/generic/810.out

diff --git a/tests/generic/810 b/tests/generic/810
new file mode 100755
index 00000000..25f5ece4
--- /dev/null
+++ b/tests/generic/810
@@ -0,0 +1,46 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Ding Feng.  All Rights Reserved.
+#
+# FS QA Test No. 810
+#
+# Check that FALLOC_FL_INSERT_RANGE respects RLIMIT_FSIZE: an insert range
+# grows the file by its length, so it must fail with EFBIG when the new size
+# exceeds the limit, and leave the file size unchanged.
+#
+. ./common/preamble
+_begin_fstest auto quick insert prealloc
+
+_fixed_by_fs_commit ext4 xxxxxxxxxxxx \
+	"ext4: check RLIMIT_FSIZE in insert range"
+
+_require_test
+_require_xfs_io_command "finsert"
+
+file=$TEST_DIR/$seq.file
+
+# Insert range works in whole file blocks, and ulimit -f in 1 KiB units.
+unit=$(_get_file_block_size $TEST_DIR)
+[ $unit -lt 4096 ] && unit=4096
+
+# Run "finsert 0 $unit" on $file under an FSIZE limit of $1 units.  SIGXFSZ is
+# ignored so that the call fails with EFBIG instead of killing xfs_io.
+insert_under_limit()
+{
+	bash -c "ulimit -f $(($1 * unit / 1024)); trap '' SIGXFSZ; \
+		$XFS_IO_PROG -c 'finsert 0 $unit' $file"
+	echo "size: $(($(stat -c %s $file) / unit)) units"
+}
+
+rm -f $file
+$XFS_IO_PROG -f -c "pwrite -S 0x61 0 $((2 * unit))" $file >> $seqres.full
+
+echo "Insert one unit into a 2-unit file under a 2-unit limit. This should fail."
+insert_under_limit 2
+
+echo "Insert one unit into a 2-unit file under a 3-unit limit. This should succeed."
+insert_under_limit 3
+
+# success, all done
+status=0
+exit
diff --git a/tests/generic/810.out b/tests/generic/810.out
new file mode 100644
index 00000000..7542704d
--- /dev/null
+++ b/tests/generic/810.out
@@ -0,0 +1,6 @@
+QA output created by 810
+Insert one unit into a 2-unit file under a 2-unit limit. This should fail.
+fallocate: File too large
+size: 2 units
+Insert one unit into a 2-unit file under a 3-unit limit. This should succeed.
+size: 3 units
-- 
2.55.0

