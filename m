Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016971;
	b=BrTSP8vlGpHdVPBexNfiV0uCrRrXzGz2UUPNXPe/8tnEOrsrzTbeQhEbIy+3Eogc416M
	 fOS4bppHJy2n6x0TSpEhhro6j7e/Adm3OYrvaY8Y3lB03BB22z019NdFvekX0yG6R9QDQ
	 Fn/raMEVSO682QX/ld9NEbLUoLeaeqkVv2eOZkIOV6Hmf0Li29P9IHuX++u8V96Rc/LQH
	 HzzBlHKy6z6UWPy7xYvW2Wd21uQjvlqs45mFJwEyXd7YiI2v6q75Mhmfg2YA9RxkxJ8Fd
	 4xCM+nnf5VqxeramrmbHiOc3ph8bNZ+J6i29YanSVfB69AeCDjvrPTG+hci4Za+8UPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=W415vJ54yYDmsctJ3jiptqxq22THRZMhUB+INzQ0JAc=;
	b=m4M+g5fETn6gDnYQd/JqyRzNJv6zvDnRTOPuiIGv7g7orRalzUhOSkonOdHQuL8+c1DS
	 KgBhfmSPKAFnJayWF0qD4crlwzxQhIFGM8u8G17rCVfKgjLw4xEYOSDavEC6SBx7y4lyA
	 eWcjTKgKOz3xAQRyf9KIKPUEgwn8vKWrI6yLFKprNs/WTCS+UCH+GqhF+8yHD5z+0Oj+V
	 unvwg0aIWSHkB27m3q+zFAyEvbmxIdAp3VHjTpNvxWqA5wjtPNu+8xEfjh2XLUP6eCwH8
	 bdF2BF1zch17UWE7Mi0VCQl1cjpq+mUabEUXxhipfqMajurYuuc/a9lwvmxUCdqIdDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G/TbhEo6";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB399606A31A
	for <fstests@vger.kernel.org>; Wed, 23 Dec 2026 09:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB399606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G/TbhEo6
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso13581255e9.3
        for <fstests@vger.kernel.org>; Wed, 23 Dec 2026 01:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798016969; x=1798621769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W415vJ54yYDmsctJ3jiptqxq22THRZMhUB+INzQ0JAc=;
        b=G/TbhEo6hAi4lZc6OrXMGDIn+GwZZFU/jqOzyGBmo5eM3FeYd2N7jXe1dDneZNfOD8
         wNmizVtVvWIIWLrm6iw5MqaUctQC3OC5Xd7BuxqgtqaCXBU23czEEgJnuEesNdtWxZ2P
         /GMidXcguwCIwNGQDlAShWhBM+jBd2mp1pwJedseIQ3//4JqOvtjDMrFLcNc4qRYSpt/
         3GcMN3bG4wFmSFkookOT4hU70+5W6fD5gvT/BzIxLg0envOchs8NkvNzrb5DC73Naww5
         qTdXfkFtgH12/gtsO87xH9mrtd/VMt6ErLqEpCyYg7PMZs5k+oB7zlZR/0Yixi/D+KwA
         IZCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016969; x=1798621769;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W415vJ54yYDmsctJ3jiptqxq22THRZMhUB+INzQ0JAc=;
        b=wYaPD8eJsuFo0o7JhupoeEaT+D7gDqDbyn63mikkeMbeJgnSrmMCDDamsRUwHlTts4
         +hWdCtPN7FX1i69PItd9VaAq3NeSX/MM7LuvrAC8QAGnd53DgMsudhzGsGKorboejXp5
         qlIdS8FIn3RqMYj00dsxvSBqsGc+tktnuPYKGReUwKgudyCz9be5h7lsCdD3N3xwUf1V
         tsbqwawvL9beigAvKx+TB32JbutXyXNQphnsov7BNqQWexSsE4u+S8ed0c3fbqjIaFq9
         ZkpumYn396l++G+JTScEBBaoHXyRNxYZ9SJxAnO2eXpcuQ8ocNs9gOR8pdHIGbiNhzYg
         FCFg==
X-Gm-Message-State: AB4q+uGgWS6N7AO7E4MNPJoPZdEI1rKiCHVj1Yc8qVuerxQT9ZJPQ767
	Pqdkg4qnpDtMrvbH4KNB8zObMne/dCoyXxdpWx4sRXajHy+68QKEjqLj2gODGfYs
X-Gm-Gg: AZFdTZcrkCz3T1Do8vYwjwAkq+DAmnVrzV1/4WL2588O+C3unxk4uCXp3pIVTfZjra5
	d1wc1VU46t6/8msBwJvhjxZd+7VZFoKk9HKL61nlYHZvHTZ6elsEWJD+imbg3SgiEGFEk2N1MoY
	ObJiEYJRU1LL9HxLlrLApYUBjn29ct7zkpYpAoHf1XWEK4EbXOGyU0gEp5bug3jEjudqXXFOWzh
	JFb0YFZFi+8OVB//MR77/kOZk+rOy10XJiXPSeR0Yx876tzg7Nkg7D3RhU5YTfz+ZJfXWEtnr53
	pcLtFXdia/ID+L8VMJM0+CFMWp4CgHPrHXKERFMzU49umq9oqaO4YpqGzU80bumbZBJW0wzL3T3
	3RCS7OlrNfzVJFJi6X+h5H2m2ie0P2sVWYQQL/Ex1Sk2dF3rDV/+uCrjAVKDYubRRbjMMSC8MxN
	QNOpCdIs3DA7vgtXvIXNmS6lc3QQHK0Wr7kEcyIhGbpo78UhL+MTzilc3SiLW5fY34OlO8dMAk5
	ZddYxbNKW9vp/shicVSf3FHzc04CQ0zmxEOqUllhKinrLdWnaxO6I4rM/GfmWG2awHMdoN3xbp8
	T1Zm2JsdpepaiOhsUfY1hkUWzzFnCfWtgzbOL2O/zp1546pAQP36szBLvTGzSfwxRrkPqr1peMR
	k+tQWxzDGVBzXunPWgs+d7ntzx35/TqJTlafc7D7isg==
X-Received: by 2002:a05:600c:46c8:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdcf8b8a63mr90737445e9.26.1798016968950;
        Wed, 23 Dec 2026 01:09:28 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db0c:3a00:19ea:adf5:4104:6806])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm249824805e9.0.2026.12.23.01.09.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:09:28 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests] btrfs: test replacing two missing devices of a RAID6
Date: Wed, 23 Dec 2026 10:09:27 +0100
Message-ID: <20261223090000.365001-1-caberliner@gmail.com>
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

Remove two devices of a RAID6 with NODATASUM data, replace them one after
the other and verify the data.

On an unfixed kernel the first replace also writes the content of the other
missing device to the target. This is fixed by the following kernel patch:

  btrfs: scrub: do not mix up missing devices during replace

Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 tests/btrfs/365     | 92 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/365.out |  2 +
 2 files changed, 94 insertions(+)
 create mode 100755 tests/btrfs/365
 create mode 100644 tests/btrfs/365.out

diff --git a/tests/btrfs/365 b/tests/btrfs/365
new file mode 100755
index 00000000..201edb45
--- /dev/null
+++ b/tests/btrfs/365
@@ -0,0 +1,92 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 365
+#
+# Test replacing two missing devices of a RAID6 one after the other. Make sure
+# that the content of one missing device is not written to the replacement of
+# the other one. Use NODATASUM data, as data with checksums would be repaired
+# when it is read.
+#
+# With CONFIG_BTRFS_ASSERT a kernel without the fix crashes.
+#
+. ./common/preamble
+_begin_fstest auto quick replace raid volume
+
+. ./common/filter
+
+_require_scratch_nocheck	# checked after each order
+_require_scratch_dev_pool 6
+_require_scratch_dev_pool_equal_size
+_require_btrfs_raid_type raid6
+_require_fs_sysfs_feature_attr raid1c34
+_require_btrfs_command inspect-internal dump-tree
+_require_command "$WIPEFS_PROG" wipefs
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: scrub: do not mix up missing devices during replace"
+
+devs=( $SCRATCH_DEV_POOL )
+_scratch_dev_pool_get 4
+
+# The two devices can only be mixed up in a chunk that has the same physical
+# offset on both of them. Check the chunk that contains the logical address $1.
+check_data_chunk()
+{
+	$BTRFS_UTIL_PROG inspect-internal dump-tree -t chunk $SCRATCH_DEV | \
+		tee -a $seqres.full | $AWK_PROG -v logical=$1 '
+		/CHUNK_ITEM/	{
+			start = $0
+			sub(/.*CHUNK_ITEM /, "", start)
+			use = (start + 0 <= logical + 0)
+			if (use)
+				split("", off)
+		}
+		use && $1 == "stripe" && $3 == "devid" { off[$4] = $6 }
+		END		{ exit !(off[2] != "" && off[2] == off[3]) }'
+}
+
+# $1, $2: devids of the missing devices, in the order they are replaced
+workload()
+{
+	local logical
+
+	echo "=== Replace devid $1, then devid $2 ===" >> $seqres.full
+	_scratch_pool_mkfs -d raid6 -m raid1c3 >> $seqres.full 2>&1 || \
+		_fail "mkfs failed"
+	_scratch_mount -o nodatasum
+	$XFS_IO_PROG -f -c "pwrite -i /dev/urandom -b 1M 0 64M" \
+		$SCRATCH_MNT/data >> $seqres.full
+	sync
+	md5sum $SCRATCH_MNT/data > $tmp.md5
+	logical=$(_btrfs_get_first_logical $SCRATCH_MNT/data)
+	_scratch_unmount
+
+	check_data_chunk $logical || \
+		_notrun "no data chunk with the same offset on both devices"
+
+	$WIPEFS_PROG -a ${devs[1]} ${devs[2]} >> $seqres.full 2>&1 || \
+		_fail "wipefs failed"
+	_scratch_mount -o degraded,nodatasum
+
+	$BTRFS_UTIL_PROG replace start -B -f $1 ${devs[4]} $SCRATCH_MNT \
+		>> $seqres.full 2>&1 || _fail "replace of devid $1 failed"
+	$BTRFS_UTIL_PROG replace start -B -f $2 ${devs[5]} $SCRATCH_MNT \
+		>> $seqres.full 2>&1 || _fail "replace of devid $2 failed"
+
+	echo 3 > /proc/sys/vm/drop_caches
+	md5sum -c --quiet $tmp.md5 || _fail "wrong data after replacing devid $1 and $2"
+	_scratch_unmount
+	_check_scratch_fs
+}
+
+# Only one of these orders hits the problem, it depends on the order of the
+# stripes in the chunk.
+workload 2 3
+workload 3 2
+
+_scratch_dev_pool_put
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/365.out b/tests/btrfs/365.out
new file mode 100644
index 00000000..70cc2c64
--- /dev/null
+++ b/tests/btrfs/365.out
@@ -0,0 +1,2 @@
+QA output created by 365
+Silence is golden
-- 
2.98.0

