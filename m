Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798357465;
	b=TUmXT0v3PLcXfrXm/CJuHA5Lwzfp0NZcr1FoVRbuRiP3+WApNEm/qfPDEqS1sdXtdb4e
	 UTqki2P/6o9ci7jTdpwRf/jeGCH/Y5woZUcFD6RSJGnDg82kdeqVdXoGgIvkFdqQvhjom
	 S/4R7gHAG1SZ34+G4gD1gGp4ttwxsu+255Ca5nkJ00Bf0Qh0i4sXQH9ljV+yzF7Ow+fwj
	 0R/7omhJaLvOHsxbicsUI5veKmXtn5PsF7G/T3gakjNFSvz+shAFL308T96qRy3qhckyA
	 4S42ptu2+kQ8wIu+jElmiBOEoH8kvUY6VMr9WnSy8rs81UQCElgYzIOHPo2TwKUiLfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798357465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1YC15haE55Kv40j3uUMwgH4Qp/d3lSxU5vkQZ7aMHHU=;
	b=i53YXpvynUv6tLzW75PDNeRwaWXQwRgruBq6AtZ17Zsq8ybHtkfcv7snWlQPSDvg/Z7K
	 hjRfUjefeOeAdrwKzyEobPqD5jJ1Uhf0PtGIO7MUYrA8ddaujMSGMARUlIME8odSlRFMl
	 I3Ypd8cKwjeDC4CycA/4L/1+TsvANfg03pHNZtFq5RnbwYuZVZiJAQyQdgLFz/R9jnUwm
	 DSreLUIfc54cVj5i6uACTd21Jt/aQe95Vzna17fMhK8sSwmANKuIV0ZWZsuOxgq/2Q2f8
	 m8is1/UVZhTr5vYhQZckUFv6EJMxzed1vs3rAReihSyqUx6ojleYTEVWbDgB2bmaqUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cx4i/lvW";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6565606A31F
	for <fstests@vger.kernel.org>; Sun, 27 Dec 2026 07:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6565606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cx4i/lvW
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efdb556955so2328289f8f.3
        for <fstests@vger.kernel.org>; Sat, 26 Dec 2026 23:44:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798357463; x=1798962263; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1YC15haE55Kv40j3uUMwgH4Qp/d3lSxU5vkQZ7aMHHU=;
        b=cx4i/lvWjc16f3PgBFieo+nd9yTZVlzHk64tpPTHKA+4uMDLjNk5YdCsmYVjoHXioY
         OidgMlpvScRlRh+lEcEbpWb3PRsVkFFd2LHvHQZ5xXTzLSKp21nLKhhBB9WRKx2jM9lQ
         I7ky58Bmpa2e3/Wn9rttZXeluOaDxOGQCzPHNRocq2RQ7qge3TEdhUMUzhveWLiNQXXS
         2LsfAiEJn22l8E8hr+hG3KSV7H8BSLMSJ3a0Hc7kB/admNRsYegqTu+hU2puIc3VJhyh
         ymEPh5/QOvcFv5qevA77emBFJ8fGVVpG0Ybnf0LThHScvSXlU0/429+ZyfkMd+J14i8V
         dMFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798357463; x=1798962263;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1YC15haE55Kv40j3uUMwgH4Qp/d3lSxU5vkQZ7aMHHU=;
        b=JlEngnaELVESmuTtTKYXIHmOCMgdgxn8LojkCk4gL2YrdULoCu8a6cmG9Xnmfp7xCD
         A5OOEUYQMvMpXbIPSsr2f9zzUkBV1avycGIvvmO1DhGwuHRVbMkgWo3JWYHMnlg78MaS
         MVbZ/VbRl2GZkf8fhMLrX3A092KpBWeF0pI18J5GrOzMl1zrrbpfz75RonQen7GDdfqK
         PLnAs50P2XGm747SwpQrFSi9kHiGJcFIsBWY8xo1LLOcMm8GcBwX/YxgBi3bh1T75cbT
         R2n6kxATAo34UbxHPGqwCsFwROL/h2tVa0w5WoR4LZJn2Qr9FYQ2GjppW/AZB7om8bky
         eWfw==
X-Gm-Message-State: AB4q+uGbtSVCnoNuxu4tTA+0O+HwIOwoyxD9LhpEXoDPy2awbxvokFbi
	aN+Xo1oSPapqIDUE14ihT1bsAE95ZB5AoFkJrS24P/Y/P+/PzSVZ0hiuqF87J7WO
X-Gm-Gg: AZFdTZf6mtVa6CWTrEQXbG3Cmp6+4VzKkQT01RE/1YPUyqsug31RkxHUFcr92IX+3Qa
	P9XvkqJVH2ut989yhwRyn0UzG8aAXX2mcV3lwWI8sxzTpU+LDC5S1uZ7Yk/7RUeUAjS4al5lh5j
	iTxY+b+l7tFcHKE9sCiCkghS24Vdryw1xIwt9Hr/C7nbcN7PH9raNiNDKC4QyhGV7++PyrSnGyJ
	9+F1uWFZNP5rqV3SBpMmNcfeGMMKaUvxv9RtEY58SS12GPDdtrltf9x4FMA+iZbTc3F9YSFrGE8
	VY3yfBu12cg9DYxqoVHKoN6iGUZYIGcw4uSYa4iHPh5/NHzlFWi7+C825s5++eBP/Cpk7uandx9
	moyIZcVW+uxfFTnClJ2hIJ9QPQbz9vVhCsT/ArxVQz9VMXoMn7nXkD4uYprtKAZu/rLGnf2Gl84
	u54Hq+2qYPsCkMEqEHrcC5Ob5Xu0e2LBsbRPD4mNm3c3DzDhAKwr70TkhphQ634uhMsYJGnL2vR
	5C1/B3johJeyPvmoeePHWfEpI2ZBfoxmEWMwHCRe6eqm4l4YVt3ZRtFs9u4bLv8rAnl5A543bHD
	frBW2RuMYB+n05aAvw6a64tXygMNF1oLDikyCYUDfSPXNxjTlwkJjwgd2nlIH/SCSCXvKM80x9p
	2/A6GHy31qXGSpvcO3CL5LqB2djjVwgHxPXLAQWmEBw==
X-Received: by 2002:a05:600c:524d:b0:4bd:83e3:2db4 with SMTP id 5b1f17b1804b1-4bdcf8cbf4bmr281226825e9.18.1798357463115;
        Sat, 26 Dec 2026 23:44:23 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db03:7f00:7b7f:4296:1316:98c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm494478505e9.7.2026.12.26.23.44.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:44:22 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests v2] btrfs: test resuming an interrupted device replace
Date: Sun, 27 Dec 2026 08:44:21 +0100
Message-ID: <20261227074421.246094-1-caberliner@gmail.com>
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

Interrupt a slow device replace with a remount to read-only while it copies
a data chunk, and let the next mount resume it. Then read the data back from
the new device only.

On an unfixed kernel the resumed replace skips the rest of that chunk. This
is fixed by the following kernel patch:

  btrfs: dev-replace: only advance the cursor after a complete chunk

Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
Changes in v2:
- Unmount the scratch filesystem before the spare device is put back, and in
  _cleanup() (found by Sashiko)

v1: https://lore.kernel.org/linux-btrfs/20261223080000.362001-1-caberliner@gmail.com/

 tests/btrfs/362     | 106 ++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/362.out |   2 +
 2 files changed, 108 insertions(+)
 create mode 100755 tests/btrfs/362
 create mode 100644 tests/btrfs/362.out

diff --git a/tests/btrfs/362 b/tests/btrfs/362
new file mode 100755
index 00000000..0f38d4bb
--- /dev/null
+++ b/tests/btrfs/362
@@ -0,0 +1,106 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 362
+#
+# Test that a device replace that got interrupted by a read-only remount in the
+# middle of a chunk copies all the data after it is resumed at the next mount.
+# Verify that by reading the data from the new device only.
+#
+. ./common/preamble
+_begin_fstest auto quick raid remount replace volume
+
+_cleanup()
+{
+	cd /
+	if [ -n "$replace_pid" ]; then
+		echo 0 > $speed_max
+		# Without a running replace the cancel does nothing.
+		kill $replace_pid &> /dev/null
+		$BTRFS_UTIL_PROG replace cancel $SCRATCH_MNT &> /dev/null
+		wait $replace_pid &> /dev/null
+	fi
+	_scratch_unmount &> /dev/null
+	rm -r -f $tmp.*
+}
+
+. ./common/filter
+
+_require_scratch_dev_pool 3
+_require_scratch_dev_pool_equal_size
+# No check of the scratch device, its superblock is wiped in the end.
+_require_scratch_size_nocheck $((4 * 1024 * 1024))
+_require_non_zoned_device "$SCRATCH_DEV"	# no falloc on zoned devices
+_require_xfs_io_command "falloc"
+_require_btrfs_command inspect-internal dump-tree
+_require_command "$WIPEFS_PROG" wipefs
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: dev-replace: only advance the cursor after a complete chunk"
+
+_scratch_dev_pool_get 2
+_spare_dev_get
+dev1=$(echo $SCRATCH_DEV_POOL | $AWK_PROG '{ print $1 }')
+dev2=$(echo $SCRATCH_DEV_POOL | $AWK_PROG '{ print $2 }')
+
+_scratch_pool_mkfs "-m raid1 -d raid1" >> $seqres.full 2>&1 || _fail "mkfs failed"
+# With async discard unused block groups are not deleted by the remount.
+_scratch_mount -o nodiscard
+
+speed_max=/sys/fs/btrfs/$(_btrfs_get_fsid $SCRATCH_MNT)/devinfo/2/scrub_speed_max
+[ -f $speed_max ] || _notrun "kernel can not limit the speed of a replace"
+
+$XFS_IO_PROG -f -c "pwrite -i /dev/urandom -b 1M 0 200M" $SCRATCH_MNT/data >> $seqres.full
+sync
+# More than two data chunks, so that at least one contains nothing else.
+$XFS_IO_PROG -f -c "falloc 0 2500M" $SCRATCH_MNT/prealloc
+sync
+md5sum $SCRATCH_MNT/data > $tmp.md5
+
+# The copy of the data needs 20 seconds, interrupt it after 3 seconds.
+echo 10M > $speed_max
+$BTRFS_UTIL_PROG replace start -B -f 2 $SPARE_DEV $SCRATCH_MNT >> $seqres.full 2>&1 &
+replace_pid=$!
+# It may trim the new device first, wait until it really copies or gave up.
+while kill -0 $replace_pid 2> /dev/null; do
+	$BTRFS_UTIL_PROG replace status -1 $SCRATCH_MNT | grep -q "% done" && break
+	sleep 0.1
+done
+sleep 3
+kill -0 $replace_pid 2> /dev/null || _fail "replace did not start"
+
+# Leave unused block groups behind. The remount deletes them, stops the replace
+# and then commits the transaction, which also writes the replace item.
+rm $SCRATCH_MNT/prealloc
+_scratch_remount ro,nodiscard || _fail "remount failed"
+wait $replace_pid
+unset replace_pid
+# The limit survives the unmount and would slow down the resumed replace.
+echo 0 > $speed_max
+_scratch_unmount
+
+$BTRFS_UTIL_PROG inspect-internal dump-tree -t dev $dev1 | \
+	grep -A 5 "DEV_REPLACE" > $tmp.item
+cat $tmp.item >> $seqres.full
+grep -q "state SUSPENDED" $tmp.item || \
+	_notrun "the interrupted replace was not written to the replace item"
+
+# The mount resumes the replace, the status command waits until it is done.
+_scratch_mount
+$BTRFS_UTIL_PROG replace status $SCRATCH_MNT >> $seqres.full
+$BTRFS_UTIL_PROG replace status -1 $SCRATCH_MNT | grep -q "finished" || \
+	_fail "resumed replace did not finish"
+_scratch_unmount
+
+# Read the data from the new device.
+$WIPEFS_PROG -a $dev1 $dev2 >> $seqres.full 2>&1
+_mount -o degraded $SPARE_DEV $SCRATCH_MNT
+md5sum -c --quiet $tmp.md5
+
+_scratch_unmount
+_spare_dev_put
+_scratch_dev_pool_put
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/362.out b/tests/btrfs/362.out
new file mode 100644
index 00000000..0ff40905
--- /dev/null
+++ b/tests/btrfs/362.out
@@ -0,0 +1,2 @@
+QA output created by 362
+Silence is golden

base-commit: 71641219a506ac62bfa231592394265ca812670e
-- 
2.98.0

