Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186552;
	b=eYmUQSWVz2UV+Irj5b7vfugUcJtAXC2tiZMwh0JegJLbI7YYT6tCOQ8XKpozhwjl27SF
	 1JFlj9ObWrvu1nYH5jhRW5BOZKKHQqLH9fAkafMLPylM6tHCj1yAoLgQudmG425McbaME
	 63ZJyndwn2cXNCw+FLmNyqXWCZakJu2HCjKyo6JUZBXSV3cPhYLdfS3irZXp/bkEmv6Dn
	 Zea+NvDtQnKSCLwcymaNnvpL+Sf7BBk7NVh9GNWmLYR+1VHTlN+0nnOUQGnbIuUjBW1Zw
	 8hX+CukbiL3l+EsgqWg2d+T/RNNll22osls/cF3csfczyLk9ZA7OxzeqRPGqShDw9IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hLLl8SciicSfN9HV9vhwRfEuSrrMB4ia4kkCPbNoRSk=;
	b=kabnmA9V00htO9a0J721MpQYOyV3wl5+/r+spChUaXxtXnwkU3dYAm++BX1W7JvO1lDA
	 iDW+CRC45DKDYyqrWFMh2jNFaHOOO0bCqyk7r6LeiW+e5n0wCIwRe0zfTaZwCfNfRLLjH
	 vtOv9ygyUnHWRcWP1O4pB7jfpGl5p0YPnk9G2qcqnPggsTL4sxPQAoCClNzX4UT+MAgCv
	 YiA/wVAbyDt81HoSzGODYPgQUpX1+rDPADnzWWf0HngM7n/54sGvhSuc0S+3wxaYjurcN
	 aq38pKmPMDiEU6g6Mlu2oKxQRMwwh+VfgAF/lofIAiAPT07dWJIWkR+OI8iuKCSL26g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0nrfnZiI;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAE8606A327
	for <fstests@vger.kernel.org>; Fri, 25 Dec 2026 08:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECAE8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0nrfnZiI
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so21167655e9.2
        for <fstests@vger.kernel.org>; Fri, 25 Dec 2026 00:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798186550; x=1798791350; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hLLl8SciicSfN9HV9vhwRfEuSrrMB4ia4kkCPbNoRSk=;
        b=0nrfnZiI3WSav2TYAJa6XjoDXLZ2qrve7pnhivl7E8QI+yhvHxtPoUnTs8VV5a73Tf
         kwCcrZs9NUZz2d61MlxS3hcKVVl0W54wZo2Ai0pFPx6BwAaQjSvJ2PQMoxOYs4/B1LgB
         VItDxd2U01px0aDpVIjIZbXn2QMJVAhFE6MHvN8xqbFDTSdc/vXQcphqYv4Z167uobJl
         UFZ2y/QEsu0vSYxN+KmcQJcwKOYI/U0EP6Kbf389ntEABO2IGZF+NXduebxlJIMdC4rk
         FwyqSaANxIkZq5VdLxhqdnJaV7p+zagZwKZNyQIR7ZdgJXL5ggeAkdc/GlCtNRFarcVa
         p10w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186550; x=1798791350;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hLLl8SciicSfN9HV9vhwRfEuSrrMB4ia4kkCPbNoRSk=;
        b=qhIrEOimwm1PjkzqxenjAezIk0CRmjaxoFraAOOJDDBkfeepZv+tX+hF+3mhIBSUJm
         6vM/3wmKp1goEqnKpE3CpumEFDqCqPZjY+dNbCyb1TSJlH+Z/ZbFiWslMvoCFXfmD9UM
         r8GYbbnTimcKo2UamvwSLnE+B5CL9kaRmfjYmflFmcSqPfyptqrjMtUgLNRDKSx/bMUV
         JBtAUt+Z/LyXJecIIC1a4A5ojBoGJpS7J/xgCrxudRM8Ov1f52EZVQRfkbxe+ABuv487
         POn9FU6OiATXfhYgber/pKFTksharUb48KF7JzogXsoRclizWra8YjMFUzizy5tyVmS2
         vxqw==
X-Gm-Message-State: AB4q+uG3f+HDu4erkTGj7Jo0CfxaaFEVPr0bZEICPT8vrwQs7X/OFaMh
	wVQGIL8isTf59nXpK+39Yi4zyvo66jcCd9XyEgJwVu9iqKmhBHSt2b3GEEU6B4i3
X-Gm-Gg: AZFdTZcnvRVq6UPL0jZp2Hb34kUzFv6FST0NP9VMGkcGD998Nzaazo3f630qjT7wl5u
	9fSu+RjgTHj0M3gAhumlzYL9OYZlmv4Up1P7UQxcVdyC/kNkQeMnlUxEVSIzFWJtHKO3bt+uDdQ
	Z+0OJY6crXIBYxOo7fHDkvQBb32fXnAnBz4QFFCLhB1XOtvxjzcz/4wDLvfO7u7UW2Wp8CxfiAx
	WoYj+KgmSQzTCEtOhu48+UWfSXweQY3awnCIQazNBWdeOeyTTwhrVQ5aTG24cjJhk1n9aCdqKSY
	H9zE45ePdLk1Y9boF75oabMs4nQIsocSbsmUrRwc8LeQ/KO9UN/1CmGoWdWyfHVWBBF+/nAK16Y
	28cXkdOtb+G7K8PKzGP6G1nWGWO0IbNnG1BgI/Ztec8Zhb4DWox7WzzNcK7qjvj9SNH8o70yoWi
	ZJ385Qbdc9vue3iIfw8O3ZXdazfI0f1sLixc6DOi9PvXhvYfW1Wtx6cz3AfNEmm6fHa536dNRdJ
	uJix05nf1H/azerLY2qdyrZVAOLPEj8hn2Dk7MxwSVnKTSpPldHSIuKI0DTEeqTof3vyhjgs23M
	/CmLJa6yVpebxkktjmZ3LJOLtF519155zA3lQAxP1v69vMoyTDeP7Q3ENcSn8QWhvpQkfYP238u
	rFEjqgFv+F52FeSOPufT8SuzglW9LLrbH7YQHMDBbYg==
X-Received: by 2002:a05:600c:4e89:b0:4bd:b7cf:b1cb with SMTP id 5b1f17b1804b1-4bdcf8cc990mr193048265e9.20.1798186550290;
        Fri, 25 Dec 2026 00:15:50 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db27:1200:9ca3:21a8:6f8d:2bec])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm43941527f8f.20.2026.12.25.00.15.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 00:15:49 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Zygo Blaxell <ce3g8jdj@umail.furryterror.org>,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests] btrfs: test mount with clear_cache and a slow free space tree rebuild
Date: Fri, 25 Dec 2026 09:15:48 +0100
Message-ID: <20261225081548.329879-1-caberliner@gmail.com>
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

Mount a filesystem with many extents in several block groups with
clear_cache and commit=1. Use dm-delay to make each read slow, so that there
is a transaction commit in the middle of the free space tree rebuild. Then
check the filesystem.

On an unfixed kernel this commit does not run the delayed refs. The mount
fails with a transaction abort, and btrfs check finds errors in the extent
tree.

This is a regression since kernel commit 882af9f13e83 ("btrfs: handle free
space tree rebuild in multiple transactions"), found by Zygo Blaxell.

It is fixed by a revert of that commit, which is sent separately.

Link: https://lore.kernel.org/linux-btrfs/axPTpBvTjVRtBXoP@hungrycats.org/
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 tests/btrfs/381     | 60 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/381.out |  2 ++
 2 files changed, 62 insertions(+)
 create mode 100755 tests/btrfs/381
 create mode 100644 tests/btrfs/381.out

diff --git a/tests/btrfs/381 b/tests/btrfs/381
new file mode 100755
index 00000000..6f3c5246
--- /dev/null
+++ b/tests/btrfs/381
@@ -0,0 +1,60 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 381
+#
+# Mount with clear_cache when the rebuild of the free space tree takes longer
+# than the commit interval. A transaction commit in the middle of the rebuild
+# must not lose any updates of the extent tree.
+#
+. ./common/preamble
+_begin_fstest auto mount
+
+. ./common/filter
+. ./common/dmdelay
+
+_cleanup()
+{
+	cd /
+	_cleanup_delay
+	rm -r -f $tmp.*
+}
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	'Revert "btrfs: handle free space tree rebuild in multiple transactions"'
+
+_require_scratch
+_require_dm_target delay
+_require_xfs_io_command "falloc"
+_require_btrfs_free_space_tree
+_require_btrfs_support_sectorsize 4096
+_require_non_zoned_device "$SCRATCH_DEV"
+_require_scratch_size $((2 * 1024 * 1024))
+
+# Use a small size to get small chunks, and fill several of them with a lot of
+# extents. The extent items of each block group are then in different leaves.
+# The time of the rebuild depends on the number of leaves, so fix the nodesize.
+_scratch_mkfs -b 2G -s 4k -n 16k >> $seqres.full 2>&1 || _fail "mkfs failed"
+_scratch_mount -o space_cache=v2
+for ((i = 0; i < 5000; i++)); do
+	echo "falloc $((i * 128))k 128k"
+done > $tmp.cmds
+$XFS_IO_PROG -f $SCRATCH_MNT/foobar < $tmp.cmds >> $seqres.full 2>&1 || \
+	_fail "falloc failed"
+_scratch_unmount
+
+# Delay each read by 300ms, so that the rebuild takes several seconds.
+_init_delay
+DELAY_TABLE_RDELAY=${DELAY_TABLE/% 0/ 300 $SCRATCH_DEV 0 0}
+_load_delay_table $DELAY_READ
+_mount -t $FSTYP $(_common_dev_mount_options -o clear_cache,space_cache=v2,commit=1) \
+	$DELAY_DEV $SCRATCH_MNT \
+	>> $seqres.full 2>&1 || echo "mount failed"
+_load_delay_table $DELAY_NONE
+_cleanup_delay
+
+_check_scratch_fs
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/381.out b/tests/btrfs/381.out
new file mode 100644
index 00000000..117bd97a
--- /dev/null
+++ b/tests/btrfs/381.out
@@ -0,0 +1,2 @@
+QA output created by 381
+Silence is golden
-- 
2.98.0

