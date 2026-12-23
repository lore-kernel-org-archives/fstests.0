Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013876;
	b=qNerZYueWVmYsUBscjrul9uCOYUB16UbIxNQDXzgOJmyR7wkgySrpgct3rhCv6Jk9UyR
	 kKES41eM/NOWqostzaAK/RoxTlkLMxe1ljYNnIjS8+XED6PwKOYZRMKp1XbAiKOl8VF1y
	 hZC+G5zT6B/71hdKkFQyvk+f7vRwavINW3zMePOCK4ebpird4aLRHqK2fCPGkbDpc1tw+
	 Uh0JPbrO8nlIYX9pGG38b/HzN/bnQolWI6yAjGK/zK315tAJmcS/Irg+MmwofF0VyyH1J
	 T/2E1c+tDSRlEOuQ2kK5vxTlOdROxD44b5DZgUCEAurlWep0S3vvfilP1Qq4ovwm6SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=x6Gx4ws5VjfRaL1xQhMhAFwWNw+ZbUCOFBiQKIeb55w=;
	b=uvdGgEhY3GB2LIgbIG0hg1v9158pGGAXIFNHW6N14rlnQlxZIKZ6+MS5TBs2K6of2eV9
	 ax5H27QXlwvm+rk1hDM6Kl/3vjPh81Q0ovHbo4jxylVPYAGkVdb2FOwtO9iYcLfHMf5HT
	 s3IOxD6CpGyb0UL+STeF2r6umdXQLMghVjp6N7up8rGGvLchTy/MksokM4XpAaiuH/Ivk
	 9Smio4/jT4mkqDUtcIA53LIve6TFXUJJ10zC4djqItWMRflFLNYHM/nBGINp2pBIhK7h4
	 XeFzw+Cz2XfwvFu/BwFwlX61IdulPeoY9ln8vI/lmJTs3aF15u94hQs7FGMqihuvfnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EglmxW6J;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6079606A31A
	for <fstests@vger.kernel.org>; Wed, 23 Dec 2026 08:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6079606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EglmxW6J
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1079315f8f.1
        for <fstests@vger.kernel.org>; Wed, 23 Dec 2026 00:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013874; x=1798618674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x6Gx4ws5VjfRaL1xQhMhAFwWNw+ZbUCOFBiQKIeb55w=;
        b=EglmxW6JBm4lOX2IW3DRkpeonQHGAN6PdkSnTBdmn8e6SC7lo8WZNqjJ4hyqGQlwQp
         We3ElL6b1d0WRxGTIUT4GcP45bnP7ca/mqFt0OtMw32frt31LhrcYKWAkmU4P23i/P5m
         3axXL6Gx971rO1FmADaJrUE0CVLxz5wGXVUNCCgHUKQ+N3sJ/LgKndu77YoHb2hFur3w
         lFfw/Bn8m2Qix0DPhSHWYCc6U0cqv0faamnACYyQtKymu+H2xnsbrIOZRSVgr1vkRMPh
         pDjanyw92AKEF8myCCLW0YpUeiSvlaMKVegz60WjVzyC4mMcnM09q5cCZ0942kM6cTpC
         HAlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013874; x=1798618674;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6Gx4ws5VjfRaL1xQhMhAFwWNw+ZbUCOFBiQKIeb55w=;
        b=t4pSyvQJF/a/pfVmHeQUCqVnvnAmaVAuh1k8145j2eQ2qhf5iwGsBnuVboWu+IorEH
         GM2VWoyWIMm8CN3HnEpDHQFULaEKlEYSoMoVYxavyJrXZjuSbYjTFRrhtpv75aHPzVio
         YDzkZF9bUlzK+7JW5LglMUDZU0HVIWku7dhhUUlRy+bV0793HYRNdXWJr25NtavxBaDj
         m46ImiSP1iUmGNItKSPntrDbyaSPHQdwV5lDeVnG9UHk9KgZlv4D4yD2JuinDSQJLZmy
         vG8/4/uZTtuTR3D2UeXgvipZQgEhz5FPpS2z/Q1NP8j1Yj9UtA4jSi/9ftbA2ZW2REG1
         hvVQ==
X-Gm-Message-State: AB4q+uF0dVDsO6dLGJPVEZD0EvC8BGrKhaMAfM6EOtgDXGiTmxvBTnBY
	AeawqX80OEROo4lsACcHZE5EaKckSz4O82HWi74qhbTSSX9l3vxLZman+RqRGv3G
X-Gm-Gg: AZFdTZcN9LMgGUGKAapIMoWVTPOFm/F76NYOrD7sS/vA8sCgAK7iH1dMJKL1ozaUBTd
	poHwS9SdOz2iwlEfO8xSHagmZgWXeZ3wWo6DApa0vHqrOT+bowFyTu+O832V5Y5G0/rj0DOsMG/
	JcSjxX3LPhoozPhi5gfxwZ8vzUXV4JDcdLSG/k2h8xM+n3KXD9vMbcg4N8vs2qLBbTqfq93Rdrs
	9ot9c394Wrj2IjDwRY7HEciZCle0xgjKbEc++PKPhPlOdhDNFbr43u5gS/ICKL42N4PxOpvQkCo
	nIhitRoWnBTgI6o0IkZGLSwmsXg/f/OFHCuogA6isbAC6UJ9QwhDuURJOlcnP7Zl1UznmvtGnM2
	rHt8sTWhCPopdfKfC71j5CKHAO9AI07JZBLqQZ1Ba6Uvfz0TlF1AoJprgTHOuSTUbsQfTfInOWZ
	fkaEiJ5tFv7zryzxRSdfQFEzJ0a7r+Aj4X49lklWThc1Y73qjeS0qCms/czfc6UNsbjvZbl3Fcj
	S4p2357jauedArLq7qjZq3Uif/Ionx5fzOPa/9sTsIJdA/+BsZ8HzNoX06GdiC0O6JxGvz8J802
	mvz0lH1biQnCy/KMuKclVnmNNJesii6h2YSHlsTX9P6P9PM+sEEZNnQfjgZf6rHHrT72fqNxmcg
	lORe8Btuw61qZz2MUkCHMTGBdFKaULA+HD2NHKINM2JY=
X-Received: by 2002:a05:6000:1ac5:b0:4ef:f627:8c5b with SMTP id ffacd0b85a97d-4f00dfeb135mr9860872f8f.22.1798013874009;
        Wed, 23 Dec 2026 00:17:54 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db0c:3a00:19ea:adf5:4104:6806])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm9710939f8f.41.2026.12.23.00.17.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:17:53 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests] btrfs: test resuming an interrupted device replace
Date: Wed, 23 Dec 2026 09:17:52 +0100
Message-ID: <20261223080000.362001-1-caberliner@gmail.com>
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
 tests/btrfs/362     | 104 ++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/362.out |   2 +
 2 files changed, 106 insertions(+)
 create mode 100755 tests/btrfs/362
 create mode 100644 tests/btrfs/362.out

diff --git a/tests/btrfs/362 b/tests/btrfs/362
new file mode 100755
index 00000000..26e3fa99
--- /dev/null
+++ b/tests/btrfs/362
@@ -0,0 +1,104 @@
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
-- 
2.98.0

