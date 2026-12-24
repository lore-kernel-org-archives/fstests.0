Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113281;
	b=gKsFvqWK79d/eXoX2gCzheNS00uR4Ye+/rbhkCGqZGCH9storIgfq0wc4gCh2YqrJDUK
	 aFgvTogBcy55vJvVWK9akiPsd9tI2tx13fAyAMBrsY+6/4cOdYaK4HYyREDFNhrgvnn0u
	 TZvcdSXcAawfMDBk1zFUqwi7U8+hSNI8lOrQjMWBU8nCM9fpR1ShYfN2k6yOwrACXxJTn
	 kQ85z7XpNZ5cbtGGjUfIvNLNq4JZZt+Xa6nPuAYZp8X2jJbuD6u5eayViHG5oXF9a1Sz3
	 fVc66DLTJlRWnXMK8/ZsAXMeWKk+U9xWxy5ZWRhSZxSI2Yb3VH58QLyovK8rjdL8WoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qXEuSuHqgzi4aTcCIfXRleF6Cts8DcJEx6Nwy25Ksco=;
	b=hYpIspF5YM+BsZEjJCOgEC0StPeaeR3bqj/ezQRg5t3L9w2e4IUdidoq+9ggVu/jTexg
	 kDhNKaaS7WOpah7pRtGYw3rWh2+Tir98QlwXzxAk17dSjHdKMtOy3bnC8jea47MJHZ//o
	 GBpbo4li2eIxckUhQX3yIteeOgPKdnNEKuyl5qR3uzCm+kZcUEj/I9m40wLt3Dq66sUmo
	 iFEYm8t+9oYx08MjLEUtcY53kpuOpm7Bx3ODh5Y23du90D5W21SgHuKJnH3dsQn6dUuCr
	 rPDsUJMZW/50lETlmryd15kTd5Dz1lcq5h3m27tgOOp7TN4PZV5qd1eSC0LVZjFdYUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WiJmOawL;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629B7606A327
	for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 11:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 629B7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WiJmOawL
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so20421315e9.2
        for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 03:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113279; x=1798718079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qXEuSuHqgzi4aTcCIfXRleF6Cts8DcJEx6Nwy25Ksco=;
        b=WiJmOawLPjKmoW4qCeL5yk4Q5hJf9VGdV2e9nCvV1PMhAK48yPOsXV3EL+/3Jd1Jva
         XmnvEb6CgHKRqtw2vCQOXtS6ot09isSF9W1BSeRSsTzEhxXuFknR2MutNvn3bAYgHqZg
         TKcHxF6m5DuaJD+w5tO4GHSZ0alv6UZqZyC7VyOaP2wn4M9dsk4OH8BaDkiUpdWB9aSd
         KUpHOJ4voQoaAgsx9r3uj29dkEPDshIpXC7P8D5/cVscnIIGbKThf+20QvrQMigeeTc2
         soxULU28WVpJQ2ilLNGKtacgr3+pzPo1gzcpzkewREQngY/qVsMsIJcYtFOojRhvbg93
         9mMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113279; x=1798718079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qXEuSuHqgzi4aTcCIfXRleF6Cts8DcJEx6Nwy25Ksco=;
        b=T7DXtBnnlB9923vOWQlXy1Rtp5v21yc28Wn7cWkrHLT/eqRHj/eJv9LNg7FBIFv0GU
         CzDF78uh4+4iwERhVfXLRWrRe3Y9I2PmmiKVuu4SRqipxhk+AiS8E7UlOUq1+YyeoxLJ
         MTMgHKFlrzG9umfQIFaDAyLJmJRr6EDx9+GubqX2JTTwzjebB4SSTeAEXh0rZOhXMiuI
         I8f/llt1IRrFOayIZwyY2Ip9r7+2MIC11cGK0hf6qviy8cnAevWU2l3NzVcw9dLHSn2E
         mlERMZwvI1Kt+5yPCtsN4fpoJcp/D20MiS/allwboli3AcwGy2XGnyCuy2dVkVAwfSjD
         hp5Q==
X-Gm-Message-State: AB4q+uGvF36nEVGgnhMM32yCJsck90EqSqJ59x9l+KOrSAicrweB4vfI
	WHvR18W476LRYdtSRPrxNo4OWTnvgCu4ZvcP1u6NzcjHF5LPN5PhQo0wrY3L+E+t
X-Gm-Gg: AZFdTZeVU/ftXROxzOmOHhBdJK62EFfFwhoHMM8/FBHBVJJCgyTppAicOlRoIj4MRvx
	1lhHXafD3Rvt3igxcMHgWBnUlJjQ6xEGbGI2IE/wzGy9iHHA9P6JWzpjNdAH5dlBZEePwZ05Hx3
	7e7amtKzTpSKNTThms+t/9MFkw1ejyJ7hx7xed3I2S/R23LAfu3rLnCjWB46Coo31qocmLxI3iX
	ic7AOIn7g7LzNnlI9/uMQUGqvgUmxmprF7AkFk1SEutovY9+Au/1qF3C6UE9QSw8n1UcZ1L2TQJ
	Rdc1l52lyidJYlFlRFmer4OZeqmaP0Oqqt4pQSoH+1HzAY1PdjSL7rwKX5Z0t9chkk25XWAfbnA
	gUMpWTtc2PmYCW6U2frO6zzJU6jqG31nIFF+oe7Y0LFtS7iX9EGOAcxqawbVwkjNHk3Ldm6Hqq5
	SZ5CTyaV3GfNja3AqOBGuUYF0yAXLFMP0E4R8XqWyRQEqzmFtTsQjuTt5MIBhtWtGuu64aBkwFO
	qFhcwiwSB3VK4puYDunq3COnYQuMyg5nzzkkkXiLFmNfYdWKK9Jki7EVjw0YMFaSuCvWLqQOd7s
	2q3do2wTsici894kuIWQkyGRkzGhkVFiA7Z1hlEnZGlUCkRG3VYGaxdyGs4TYbV61qGsz3Tom7T
	W1KJD5leJsVdR1Pe1h48SfVqCER0jCbRr4avM1GxrCA==
X-Received: by 2002:a05:600c:3111:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bdcf8c1317mr149428425e9.35.1798113278772;
        Thu, 24 Dec 2026 03:54:38 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm118344025e9.4.2026.12.24.03.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:54:38 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests v2 2/2] btrfs: test degraded RAID5 read with a bad block on another device
Date: Thu, 24 Dec 2026 12:54:36 +0100
Message-ID: <20261224115436.876387-3-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224115436.876387-1-caberliner@gmail.com>
References: <20261224115436.876387-1-caberliner@gmail.com>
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

Remove the device with the first 64K of a file, and make one block of the
parity unreadable. Then read these 64K block by block with direct IO.

Only the block that needs the unreadable one can not be rebuilt. But on an
unfixed kernel all blocks of the data stripe fail with -EIO, as the rebuild
always reads the full stripe, and one bad sector fails the whole 64K read
from that device. This is fixed by the following kernel patch:

  btrfs: raid56: only rebuild the vertical stripes covered by the read

Link: https://lore.kernel.org/linux-btrfs/20261224100735.564359-3-caberliner@gmail.com/
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 tests/btrfs/370     | 83 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/370.out |  2 ++
 2 files changed, 85 insertions(+)
 create mode 100755 tests/btrfs/370
 create mode 100644 tests/btrfs/370.out

diff --git a/tests/btrfs/370 b/tests/btrfs/370
new file mode 100755
index 00000000..06a634a4
--- /dev/null
+++ b/tests/btrfs/370
@@ -0,0 +1,83 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 370
+#
+# Read from a RAID5 with a missing device, and with one unreadable block on
+# another device. Only the block that needs the unreadable one for the rebuild
+# can fail, all others in the same data stripe have to be readable.
+#
+. ./common/preamble
+_begin_fstest auto quick raid read_repair
+
+_cleanup()
+{
+	cd /
+	_cleanup_dust
+	rm -r -f $tmp.*
+}
+
+. ./common/filter
+. ./common/dmdust
+
+_require_scratch_dev_pool 3
+_require_btrfs_raid_type raid5
+_require_dm_target dust
+_require_odirect
+# The test needs the blocks next to each other on disk.
+_require_no_compress
+_require_command "$BTRFS_MAP_LOGICAL_PROG" btrfs-map-logical
+_require_btrfs_forget_or_module_loadable
+_require_command "$WIPEFS_PROG" wipefs
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: raid56: only rebuild the vertical stripes covered by the read"
+
+_scratch_dev_pool_get 3
+_scratch_pool_mkfs -d raid5 -m raid1 >> $seqres.full 2>&1 || _fail "mkfs failed"
+_scratch_mount $(_btrfs_no_v1_cache_opt)
+
+blksz=$(_get_block_size $SCRATCH_MNT)
+stripe_len=65536
+[ $blksz -lt $stripe_len ] || _notrun "needs more than one block per stripe"
+
+# Write one full stripe with different data in each block. Only the first data
+# stripe is read later.
+seq 1 30000 | head -c 128k > $tmp.data
+$XFS_IO_PROG -f -d -c "pwrite -i $tmp.data -b 128k 0 128k" \
+	$SCRATCH_MNT/foobar >> $seqres.full
+sync
+logical=$(_btrfs_get_first_logical $SCRATCH_MNT/foobar)
+
+# Mirror 1 is the data, mirror 2 is the parity.
+data_dev=$(_btrfs_get_device_path $logical 1)
+parity_dev=$(_btrfs_get_device_path $logical 2)
+physical=$(_btrfs_get_physical $logical 2)
+_scratch_unmount
+
+# Remove the data, and make the second block of the parity unreadable.
+$WIPEFS_PROG -a $data_dev >> $seqres.full 2>&1
+SCRATCH_DEV=$parity_dev _init_dust
+$DMSETUP_PROG message $DUST_NAME 0 addbadblock $(((physical + blksz) / 512))
+$DMSETUP_PROG message $DUST_NAME 0 enable
+_btrfs_forget_or_module_reload
+_btrfs_rescan_devices
+_mount_dust -o degraded,ro || _fail "mount failed"
+
+# Direct IO, to read each block on its own.
+for ((off = 0; off < stripe_len; off += blksz)); do
+	$XFS_IO_PROG -c "pread -q -v $off $blksz" $tmp.data > $tmp.expected
+	$XFS_IO_PROG -r -d -c "pread -q -v -b $blksz $off $blksz" \
+		$SCRATCH_MNT/foobar > $tmp.read 2>> $seqres.full
+	if [ ! -s $tmp.read ]; then
+		echo "cannot read block $((off / blksz))"
+	elif ! cmp -s $tmp.expected $tmp.read; then
+		echo "wrong data in block $((off / blksz))"
+	fi
+done
+
+_unmount_dust
+_scratch_dev_pool_put
+
+_exit 0
diff --git a/tests/btrfs/370.out b/tests/btrfs/370.out
new file mode 100644
index 00000000..a7a1593e
--- /dev/null
+++ b/tests/btrfs/370.out
@@ -0,0 +1,2 @@
+QA output created by 370
+cannot read block 1
-- 
2.98.0

