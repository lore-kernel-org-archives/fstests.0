Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798505472;
	b=4sRr6iM2gKLxCLU3bk+G50uIIUs5z6NzGUGcVoD7jnxRmsIXurwwTatPM4zlJ3FbvrOD
	 XY0YgIVqPH3+t2h7sI03boR/5TWFwxgKROujevCdNricqcYE+AEpZdyW51QthG0CpdILW
	 nxlx1wI3vvhZZNeOLqI/nTfq1T9PhOQKZjXWJ9N/dLn4JAC5iwdkOt3pI07t55uAan8SI
	 4Vmi42UQCMr9Pymx8p+v5EGZXzj1A0C1cL2YDYkO4aG/coLlrJ5bYE+xArhonuYKgdMGr
	 sGosNEy3YLELWSrBH5m+HndeYBXMVoiCAxiA81kgxNmdbHNf2oEFc5YXM/lS29zYi7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7LX4whJ7SDLArnVXUwonL4SGvv94oK7uH5FJL5hB7NI=;
	b=DjOmUvrVPysDgyYwOKZMY+Ncp76Qufh9pnv1J2WvK4aCt4bppiKBydFl+OzLc00+Plhm
	 +o5eR56oVIl1ObhTvYdZrvDLko0VpYHUTGU+Jro6bNSOp+/JJuQhFD3OhBCfb6NzH5het
	 nhXRS+049KrGQ2vbBxu8DP0pTMPFWVVsOBve3AFtkkhouaVzxjPoEmufuPLUl1jUkavWW
	 zmdGjVaypRdqbpI6yqvf/8IwuTLn5z5wA/HHUHrGVYjWfm5KP4L2zq3jFkZ7yLBDa0FbV
	 GlFIM5LRwjBpTOaqYiPmqfdx0H/1G+nCo7Kt3rzgcRT5DeUEG2pGltP5pbpIiQkqQuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fCMa7Vf1;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440F6606A31F
	for <fstests@vger.kernel.org>; Tue, 29 Dec 2026 00:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 440F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fCMa7Vf1
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so38221965e9.3
        for <fstests@vger.kernel.org>; Mon, 28 Dec 2026 16:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798505471; x=1799110271; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7LX4whJ7SDLArnVXUwonL4SGvv94oK7uH5FJL5hB7NI=;
        b=fCMa7Vf1/TliH30ZPksqOroXz0rH9hpmPBP30G+GqGwyPkYWnt08A0dyXiZ1cuJvhH
         fo6vYstSPDWTNxaeNHCYz5XjSBPqaissr9r07LpLjx1mxKsm22w963nwvGJxvhMnuHYb
         urYLhJLmog3WYfVi+3GVgm0iI8TLQ8xvO13ULdyffB72MvBJZwXK0Is7x8p72PYyTOPr
         2pBZQuC1XXq79hUOpWTZe8bMRTAPW4TDrgMxFB/HzA3SArtiShD+CrzAl3hvm8WcfEiK
         4WA5bIAqjPofeSEbdcGe9YQbGjcvO5s+byrIrYl1cTX6Ixg0J2Qnph6HrPLx4r4MfSaC
         G1JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798505471; x=1799110271;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7LX4whJ7SDLArnVXUwonL4SGvv94oK7uH5FJL5hB7NI=;
        b=SDF+LnlC66pWz7QXQ3k8wyHWxCNJZO1Xt0bA1iz5jfWaOwa071XnKpz6DdGEvWDgyz
         RSrSRGL4zR2aMFn3FRgHDRIQ5yEhVIZU5Oi5dF0muzppjk9wAx2WN/fsWY1Bsrd88krk
         xCnlrFv6rDFwOk9nttas4NB5DnSRbs20oYCAm5y0U7kzCGxX8BrVFAwTo8iPNh6AToGA
         zOC2ZEhVGy4W3bh0n4zSvOL71Hu+HekiYGTHJ/OI4VSTRDwcoIJCv95QJ7d+zRr6zCdB
         gZHF6wdwhKKBqzYlYgNhWPoGcXBLnz45DD8FN9aIKhyIdgS4CMihU8Am9fq4qPFkL/R0
         ssLg==
X-Gm-Message-State: AB4q+uHaS6VD5/vMwCHICZsN1cwrnCjBjd6ImcbBoIIwywS2iWs5dOrk
	ZSOqFKvIJar4xA+cTYvxUXLYi783SpqLy9BMppAPOEJYyB0Bb2BRQ75r
X-Gm-Gg: AZFdTZfPdkQx8oZoazVO+z5rXF4OAT37tm5EoNy8EYw89BDT5whVV1XJwH+xUyIbVGd
	bnYKA8WTklOeanA2EGO07/dwlu4BOW/p5eMHw+r6SRSIjDsIyZ8vTlerfNf2vbT3fAKX7ogXvNP
	29k0G7dVBA1rvx8DfmSjXUwQYLafLfKxDeJGlifKGdM4DiHJm+wETlDqJK05UGhFUEe+6jACYEb
	YuQnKyftYwN2olv7mELjORaLbJZGM9S8M1R9t+SctgCv5yyOjNZqFHE4pRQ1KnPA698DHFMv46b
	IyZNbp0xY0ski42cx5YvRWYzugpnWSiUZJY18EvqX1R0tgl1BmTNuR+WtVz35Vh7ql9dvmv6FFr
	2XYJul0F5jvholQa9L6tyjpYKopHgjD9Wh4UOc1V59TOc5zDmK5B9yrz0rrFNkUzsUgDHKVFBZj
	2rQmVmk9jiKvY/G32CVIyM9QYsv1CnUvTEC6myyi1Z/xOiHQrZLINZkmudbYdUsYTRL02j23Psg
	7MwPNeN84vsyO7XLpH1hkT33hWaw/fWBmDKzkR1iBcYFGKUMeLEzx/DyDrBjQZ2DCLdyOFIF4tA
	iD/i3o9mNIo6yK1NrXRoP2/tSSwERo28o68sRmR2BPhkkg==
X-Received: by 2002:a05:600c:a00e:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bdcf8b222bmr369041095e9.24.1798505470494;
        Mon, 28 Dec 2026 16:51:10 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm762326615e9.7.2026.12.28.16.51.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:51:10 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Zorro Lang <zlang@kernel.org>
Cc: fstests@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH] generic: test changing inode attrs on verity-enabled files
Date: Tue, 29 Dec 2026 01:51:00 +0100
Message-ID: <20261229005100.2783023-1-koray.fra@gmail.com>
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

Changing attributes like nodump with chattr or equivalent APIs should
work also on files that have verity enabled.

Test this as it currently works on ext4 and f2fs but not on btrfs.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
The btrfs fix will be in a separate patch, please renumber the test as
needed as this is the numbering from my other file_attr[1] tests.

Thanks,
koraynilay

[1]: https://github.com/koraynilay/xfstests/commits/patches-in-queue/


 tests/generic/839     | 46 +++++++++++++++++++++++++++++++++++++++++++
 tests/generic/839.out |  9 +++++++++
 2 files changed, 55 insertions(+)
 create mode 100755 tests/generic/839
 create mode 100644 tests/generic/839.out

diff --git a/tests/generic/839 b/tests/generic/839
new file mode 100755
index 00000000..f9b54206
--- /dev/null
+++ b/tests/generic/839
@@ -0,0 +1,46 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 koraynilay.  All Rights Reserved.
+#
+# FS QA Test 839
+#
+# Test that nodump can be toggled on an fs-verity file without failing or
+# losing verity.
+#
+. ./common/preamble
+_begin_fstest auto quick ioctl verity
+
+_cleanup()
+{
+	cd /
+	_restore_fsverity_signatures
+	rm -f $tmp.*
+}
+
+. ./common/verity
+
+_require_scratch_verity
+_require_command "$LSATTR_PROG" lsattr
+_require_command "$CHATTR_PROG" chattr
+_require_xfs_io_command "chattr" "d"
+_require_file_attr
+_disable_fsverity_signatures
+
+_scratch_mkfs_verity >>$seqres.full 2>&1
+_scratch_mount
+
+file=$SCRATCH_MNT/verity_file
+_fsv_create_enable_file $file
+
+$CHATTR_PROG +d $file
+$LSATTR_PROG -l $file | grep -oE 'No_Dump|Verity'
+$CHATTR_PROG -d $file
+$LSATTR_PROG -l $file | grep -oE 'No_Dump|Verity'
+$XFS_IO_PROG -F -r -c "chattr +d" $file
+$LSATTR_PROG -l $file | grep -oE 'No_Dump|Verity'
+$XFS_IO_PROG -F -r -c "chattr -d" $file
+$LSATTR_PROG -l $file | grep -oE 'No_Dump|Verity'
+$here/src/file_attr --set --set-nodump $SCRATCH_MNT ./verity_file
+$LSATTR_PROG -l $file | grep -oE 'No_Dump|Verity'
+
+_exit 0
diff --git a/tests/generic/839.out b/tests/generic/839.out
new file mode 100644
index 00000000..6355785f
--- /dev/null
+++ b/tests/generic/839.out
@@ -0,0 +1,9 @@
+QA output created by 839
+No_Dump
+Verity
+Verity
+No_Dump
+Verity
+Verity
+No_Dump
+Verity
-- 
2.56.1

