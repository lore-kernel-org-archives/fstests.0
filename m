Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021199;
	b=aQ2V1knYrdXTFnvbWnmt9rR7fBod4tmeHyA+FSUhFfBh9V9PGC5xr3a/zpl/QvcLIGDJ
	 k/ki4zNDLf1ZCwxw9AXH9Ap16MO77+gViEQ5z60cD04BVboPgqO15WVjaqSgIsuEsd0oi
	 tNRU3booCoKeAL/rcV5l159wCYK8Qa1TbF4vv8Kt2qP2hMSHlu3AbCtevdo9+BDwNkirC
	 LJjxzwCBAFOJFYF3mY0PHjz8OXsVMYDjeS7PmrfIJgc1VIaVKkWTSe3Lgeka8oyGvjUAs
	 8ODw6Yfbk/zESRxc/vtYilQyYKCSflV1YO6eUIDX/tizbdP58o2DeHGbCfhvzYv/eSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=m4IiHZudwJOhoWu9Pzq7NF3wq3yKjiXxlC546bWaFH0=;
	b=lSIMWojxQSojV1MuAKyzjwbOVntasoa2raMs2bjYaQzrtNgKZepHQM3ZaPzxNlvp8hdf
	 4cbtqBNYxcp7sEDXOOdh24PFKi2ScmSS0mM0M/N81lWMu8yQkep6meGVVIZEWN7knFOoS
	 juegX+PxaCFVuhJqonBJtimjJRgHTtb6mizfGniOS/tnTe9VOvAcD44XR90Pdinf8YDD4
	 /YxO4Mr7d36z/TfuIhjV9s/ami9EqREfWcVPjNs1tOXcvOo4B4S6wcKbaZNyODHq5L4Id
	 R50pFAMmQ1dSJMK1tL0Sn6MZ66Du0Q9Zb1PvRPnR3OTAjKAOsWGH+Waw1JJSXtRchiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VutEAEDB;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA87606A31A
	for <fstests@vger.kernel.org>; Wed, 23 Dec 2026 10:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FA87606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VutEAEDB
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so16184245e9.1
        for <fstests@vger.kernel.org>; Wed, 23 Dec 2026 02:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021197; x=1798625997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m4IiHZudwJOhoWu9Pzq7NF3wq3yKjiXxlC546bWaFH0=;
        b=VutEAEDBS0mZxDR00/ja9CHlE8njAfQpQFTmJ6nIna0wBD/bnmG5aOFh3MPPiBlL4Q
         33/bxMkJ8RQTfwVbSKc/mnCy5jysuOm2hr/AXvOSLD6liMsvfygoafyt3txW9wWD6jyZ
         d0FI8MRNDIJ98NdvmeUivYjZDvw9tt2dZ5qzcTc6LH+NrR1/a7xf9+QTVFEaQypqfO41
         7ws+f4tQpiueFvRXjsAGg/ihmi8+uAsKnXrTegXzbbFPWyh5k/fJBUJcSHm5DIVN0nbo
         QINbd9O8HBChS3u8cX6pxLmckHkPQ9mv6lGI5AS56kYtOuLLrv3k/I5JE23PIuWZrXaS
         XRiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021197; x=1798625997;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m4IiHZudwJOhoWu9Pzq7NF3wq3yKjiXxlC546bWaFH0=;
        b=FzRTq8nUP1ehtP34mvXJKdremd36rZPe/9OqJh10MvRLFR+Y73em6RQ98rH1Fbjjw5
         xJqGterfsWdOYI37UWGLmanbTCMCYECOI4yI99r6LH+zDC2X7smzITH43gQDnm5QZM3F
         SBLr6zTFJD3Md/6w3mLu6dipWndDMrHCBe5thDOEr8mgcuA/WB8i5a+4n/Iaa+vgL4UF
         i23C0djYfSsSqzf67la1CzrQjSp1aKW7YL0G8TrEdhUx4CZpqU8z/svTOx20pNVcxNj4
         8PbNDJEKD7tmN0RtguR6tzFUWQRpBZvRYAAwnRx0zuazFCkUrvKysbwcG20DrUfjjMN4
         j92A==
X-Gm-Message-State: AB4q+uGI7pvygymX9OgWyUL+uDJ9PLvjcmdcapLmVEtjOOGDdJxLi0n8
	lTJfCJt4ORGztRzNaigxaMlST2jni4B1KjkThCjdeiXdwqBrienGNdY6Uo3YrOd5
X-Gm-Gg: AZFdTZd4NE7GtPzWGdkA1l6mU2x5BHgdO6QismhqNStzBUHj/Tozqb1hgHUnppqnRHk
	/trWhRssTBDymNggzMmEbVbZjG4y4iqy/SCuD5XDvkrNqFJdxl5FmYXqwgb5RMkfqebIjEzKzhV
	KY+VKhQ62ToMRO1dHcYMq4RYlcbONjf94L1K1AK4Vc3667A+giWQ95xviz0J8AWclAux3QaLWp1
	dn38T8VBsB/VCaAgnkWnaGCUaKwgTfnwjlhDaLivKKGLWCfynqhGPJADKXwHxWkYXdpSrtFkMis
	iovXqgKpb8uL7VFel3FD2NdJXFI/LaMnVQGh2yTOoVvPpoGs5FK6tKA8sk1NQ18olFyQobJ4tSx
	PpR/35C/c+IZhDAlUo2bkZsZVsX+KZhJ2YxyQ8eY9uuXUKYsJXPvqvAHHkkVJeRpdlbEPPLJr0V
	ydGFPqvU7ZcYbS4pKuXG96pImdgVo0wHV4gBwZGH8DdQspGgORJEd3nJ0HVxl1mtQrOardKMX/X
	5tjzALX7c0UDz4XB1/tpXoq2ITndMcbqPb1KyyXl+hk+x1cAREc8sZyiEF6xz5WrnsdzlK4WutC
	ZtaHNpUfdOh9ca4zV6WomKLgsSMdq5z+QiypO8TgIon5zbd7lBx0vl5thUDUle+zkBl2rPsGMXt
	0hwBijDfw9qLfVk8D/QkpatUgSF6N3IbA8t1sXJFeqQ==
X-Received: by 2002:a05:600c:4998:b0:4bd:9983:35ca with SMTP id 5b1f17b1804b1-4bdccf5603amr87236215e9.8.1798021196730;
        Wed, 23 Dec 2026 02:19:56 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db0c:3a00:19ea:adf5:4104:6806])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm31063289f8f.56.2026.12.23.02.19.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:19:56 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests v2] btrfs: test replacing two missing devices of a RAID6
Date: Wed, 23 Dec 2026 11:19:55 +0100
Message-ID: <20261223110000.365003-1-caberliner@gmail.com>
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
Changelog:
v2:
- Replace the awk script by a simple grep like in btrfs/237, and compare all
  data chunks

v1: https://lore.kernel.org/fstests/20261223090000.365001-1-caberliner@gmail.com/

 tests/btrfs/365     | 86 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/365.out |  2 ++
 2 files changed, 88 insertions(+)
 create mode 100755 tests/btrfs/365
 create mode 100644 tests/btrfs/365.out

diff --git a/tests/btrfs/365 b/tests/btrfs/365
new file mode 100755
index 00000000..c5912891
--- /dev/null
+++ b/tests/btrfs/365
@@ -0,0 +1,86 @@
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
+# Print the physical offsets of all data chunks on devid $1.
+get_data_physical()
+{
+	$BTRFS_UTIL_PROG inspect-internal dump-tree -t chunk $SCRATCH_DEV | \
+		grep -A 10 "type DATA|RAID6" | \
+		grep -Eo "devid $1 offset [[:digit:]]+" | cut -d ' ' -f 4
+}
+
+# $1, $2: devids of the missing devices, in the order they are replaced
+workload()
+{
+	local physical
+
+	echo "=== Replace devid $1, then devid $2 ===" >> $seqres.full
+	_scratch_pool_mkfs -d raid6 -m raid1c3 >> $seqres.full 2>&1 || \
+		_fail "mkfs failed"
+	_scratch_mount -o nodatasum
+	$XFS_IO_PROG -f -c "pwrite -i /dev/urandom -b 1M 0 64M" \
+		$SCRATCH_MNT/data >> $seqres.full
+	sync
+	md5sum $SCRATCH_MNT/data > $tmp.md5
+	_scratch_unmount
+
+	# The two devices can only be mixed up if the data chunk has the same
+	# physical offset on both of them.
+	physical=$(get_data_physical 2)
+	[ -n "$physical" ] || _fail "no data chunk found"
+	[ "$physical" == "$(get_data_physical 3)" ] || \
+		_notrun "data chunk has different offsets on devid 2 and 3"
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

