Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798357466;
	b=AkEgXHmUGfbHMKkdBqrttveU88rCbF4nnc9uPKVywXiqdrFN09lBQ7NWby4jLVmNpjVn
	 kA2uYB893/3Hih5DQtdbNJDBsiUfPiKtqa69iTLa6a6sJj2E3y+5ToXzqDH/89PoKteSW
	 74jlsjsmryvtlLK6qOtAXqR1BehyFy0gCxuwiKRfrgewlLaYeqmBGiwsWb5vs2e0oBrar
	 PJDauGebelcjBkKKgHvD59blQgfH+TnVKJw2luE0YNfDIzZP4kVIl/+JFNfQjys/YY9aX
	 ZSqD2WS0MlHd3eUVVyEQMzPKKi5pkpjhEl7f/oQRY04bkmb3WiRvCvLKxWpQ4pWpUCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798357466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8zBQSlkOQJa2g0/EdFhdYhHP8ZyHbCTX6EgvFGACuF8=;
	b=JhJotu1AS8RjpbxcDGbieEaC1OqUg+apaVT2G3ppQ/WXU3W6hUDh95G+h81EsIw6vs3D
	 fSmPTSLaym7cwCc2fUx4r7xdM/5NNJ77+M/423Qu4/X2yICdjIKDzUyeLbba+6gIrnU7r
	 yabZquPPSVe8zbdBsRkFos5b1V1+gdd+P8h/wNwmINCK+voPBdac77ds3cP5C/KkuymiD
	 OpzrxpNhnCHdejElebEEpinVKOflKV5zKlRHjtg2fgaX2a7EkmCCsPYU73CZetKNYmxT4
	 jsGC6OrdOic81BjQpvdCugFexh68nHvs84FY//q380D5843IjFXqNDoPTcq4mmUpnSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7rFu1Cu;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16543606A329
	for <fstests@vger.kernel.org>; Sun, 27 Dec 2026 07:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16543606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7rFu1Cu
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso3297914f8f.0
        for <fstests@vger.kernel.org>; Sat, 26 Dec 2026 23:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798357464; x=1798962264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8zBQSlkOQJa2g0/EdFhdYhHP8ZyHbCTX6EgvFGACuF8=;
        b=B7rFu1CuY1kI8BaqMY1AiqzQYmzRv7iGzz4uWw5g6AdBsUd+ypnxfzxRcvEOt1bCqA
         eFRg6UNvMB+TW3+GU+Dvrmp9TCZPdKjHbHQazMERMu5PaRUnoLWP7irUeUtjsEcniiKt
         3m7upOhaxvxRGcsvlHC59J4ltOOL3k0GSePRGPR7boJslqciYZnANpyniUeqfxjzUt8Z
         AyAuzcCCLwv0Hg9GHwTyDu2WCjurM4tfAv9Tz/MWCH76D79hxbkTk9NHAiRjooWDwvQR
         TXHNtJIlmZ3fTeJJRyouQLIpxpMdUHZUs91xGAMrLV9PPnxwLIrMncYrIO92zXLf7hd1
         ahuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798357464; x=1798962264;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8zBQSlkOQJa2g0/EdFhdYhHP8ZyHbCTX6EgvFGACuF8=;
        b=rlDyBAj7v0oSHm2jaE3qdjrCaqezJNrTQ4Bwh71TODVH24SYqWv+iMPstoH2ZagPmv
         D5gGrMChU9W+Yz28gNM42XjZwnTawbhpWnEkYI6N660HI3wBwmSTaBwRpEfwUywNWysb
         ZFsltnZHKeR1MynixplqviXWm9IGme+wJ1SpBPccWKQAZw5RhUu5w4Jq2abATwf1/CcG
         IR1YY8/wSUlXct3un+KZXRhw7eUnV8WUnxMjjkDLokHC+SOV3Kdx7o+ZtSFLoilmDA3k
         KtAEzqUejIIvpLjO5dNIxR/enuT3HA6qHDipFayP4P7ab0fZ065IEwpxZmMCNpY4r8sW
         AsBA==
X-Gm-Message-State: AB4q+uF4FRHvyZd0oDOImrvzPH5xYz9ToKZdIYTUzkfaj9JfPR0DjbLH
	kKdGaQzJEohiNrWsIxdoLe/9iY3B18rxzTjGQxgp+NXhL08Y688Xuiui0xJ/rAOq
X-Gm-Gg: AZFdTZcuHPpeBjL9uM2id4+aoZNpRHo12F2X7cXQ4KgUs3a8u5HKejfJMPAcXFSh62O
	Hh7LlwZurbUMHo3yY7vME0y1vgzn2DjVszYAE3c2lGa9sbTBc/sy0JK2abvBUmE0eVvq9DhfEzm
	Bdwn1vAQej3SN7f7qVz5ntsLvXxi3vPhxXtwneqRbjLxisc1sr3Eq8gf/xD/YkaRvKYJZ5PkpBC
	dJcAjtziFeoGaCghr2Xzi9vZHR+Wdr/SG8Ys+iWfGaIL2spqzV8VwraxTccI/5bKGfxPZirfIbk
	xcgU3pTH1O8odgMSMWiyIWa3Bn0JDx6jZRsyqyuJh/nhUacBJXMrMcAror7Q+7+tURnsgdOnAl9
	0AKLONU16rFvjDq1oiT6R88jCYi625jRhZJ/vL+Ii1kcZC+RipkBZms7m4ddNXWGGkJz/PR4r+E
	mpiICQDnTlKXo8KSqInM7iC6f0wLhLQdyzk65uXhv1rH0kOpS5oLaXTrvQB/PNJgNVgI6FuaUFn
	J2n842cSXYlNc27ro0RB1bjZ8rqAo5XwxO94egPvwqroZHAPyDKnWL6FGr2U92AfdbS8Dvt9zh2
	P3IZmOeO5HBdj6SCj0yLtrMT8vVlwujZCVsrX174RV0fTYZw1S3hhbSYdePz8Z2av1HUaSI2NVc
	mPXIBb62oGbbrflZ59NX0BaRkMHAtRg7Qm9RZ875pEw==
X-Received: by 2002:a05:600c:8b85:b0:4bf:320e:f87 with SMTP id 5b1f17b1804b1-4bf320e1018mr42070395e9.11.1798357464409;
        Sat, 26 Dec 2026 23:44:24 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db03:7f00:7b7f:4296:1316:98c7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm20769258f8f.5.2026.12.26.23.44.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:44:24 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests v2] btrfs: test a device replace that is started during a scrub
Date: Sun, 27 Dec 2026 08:44:23 +0100
Message-ID: <20261227074423.246121-1-caberliner@gmail.com>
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

Start a slow scrub of one device and then a slow replace of the other one.
After the scrub is done, interrupt the replace with a remount to read-only,
and let the next mount resume it. Then read the data back from the new device
only.

On an unfixed kernel the scrub changes the progress of the replace, so the
resumed replace skips data and metadata that was never copied, and the new
device can't even be mounted alone. This is fixed by the following kernel
patch:

  btrfs: scrub: only update the replace cursor for a replace

The test also needs the following patch, as the interrupted replace could
skip the rest of a chunk without it:

  btrfs: dev-replace: only advance the cursor after a complete chunk

Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
Changes in v2:
- Unmount the scratch filesystem before the spare device is put back, and in
  _cleanup() (found by Sashiko)

v1: https://lore.kernel.org/linux-btrfs/20261223200800.1494604-1-caberliner@gmail.com/

 tests/btrfs/368     | 138 ++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/368.out |   2 +
 2 files changed, 140 insertions(+)
 create mode 100755 tests/btrfs/368
 create mode 100644 tests/btrfs/368.out

diff --git a/tests/btrfs/368 b/tests/btrfs/368
new file mode 100755
index 00000000..321d5019
--- /dev/null
+++ b/tests/btrfs/368
@@ -0,0 +1,138 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 368
+#
+# Test that a scrub of one device that is already running when the replace of
+# another device starts doesn't change the progress of the replace. Interrupt
+# the replace after that scrub, resume it at the next mount, and verify the
+# result by reading the data from the new device only.
+#
+. ./common/preamble
+_begin_fstest auto quick raid remount replace scrub volume
+
+_cleanup()
+{
+	cd /
+	if [ -n "$scrub_pid$replace_pid" ]; then
+		echo 0 > $devinfo/1/scrub_speed_max
+		echo 0 > $devinfo/2/scrub_speed_max
+		# Both do nothing if there is nothing to cancel.
+		$BTRFS_UTIL_PROG replace cancel $SCRATCH_MNT &> /dev/null
+		$BTRFS_UTIL_PROG scrub cancel $SCRATCH_MNT &> /dev/null
+		wait $scrub_pid $replace_pid &> /dev/null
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
+# No RAID1 for data without the raid-stripe-tree feature on zoned devices.
+_require_non_zoned_device "$SCRATCH_DEV"
+_require_btrfs_command inspect-internal dump-tree
+_require_btrfs_command scrub start --limit
+_require_command "$WIPEFS_PROG" wipefs
+
+# The status of a running scrub needs the progress file.
+if [ -e /var/lib/btrfs ]; then
+	test -w /var/lib/btrfs || _notrun "/var/lib/btrfs is not writable"
+else
+	test -w /var/lib || _notrun "/var/lib/btrfs cannot be created"
+fi
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: scrub: only update the replace cursor for a replace"
+# Without this one the resumed replace could skip the rest of a chunk.
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: dev-replace: only advance the cursor after a complete chunk"
+
+_scratch_dev_pool_get 2
+_spare_dev_get
+dev1=$(echo $SCRATCH_DEV_POOL | $AWK_PROG '{ print $1 }')
+dev2=$(echo $SCRATCH_DEV_POOL | $AWK_PROG '{ print $2 }')
+
+_scratch_pool_mkfs "-m raid1 -d raid1" >> $seqres.full 2>&1 || _fail "mkfs failed"
+_scratch_mount
+
+devinfo=/sys/fs/btrfs/$(_btrfs_get_fsid $SCRATCH_MNT)/devinfo
+[ -f $devinfo/1/scrub_speed_max ] || _notrun "kernel can not limit the speed of a scrub"
+
+$XFS_IO_PROG -f -c "pwrite -i /dev/urandom -b 1M 0 200M" $SCRATCH_MNT/data >> $seqres.full
+sync
+md5sum $SCRATCH_MNT/data > $tmp.md5
+
+# A scrub can't be started while a replace is running, so start it first. Both
+# need 20 seconds for the data with this limit.
+echo 10M > $devinfo/2/scrub_speed_max
+# Older btrfs-progs restore the previous limit too early, so set it here, too.
+echo 10M > $devinfo/1/scrub_speed_max
+$BTRFS_UTIL_PROG scrub start -B --limit 10M $dev1 >> $seqres.full 2>&1 &
+scrub_pid=$!
+while kill -0 $scrub_pid 2> /dev/null; do
+	$BTRFS_UTIL_PROG scrub status $dev1 2>&1 | grep -q "running" && break
+	sleep 0.1
+done
+# No trim of the new device, as the scrub could be done before that.
+$BTRFS_UTIL_PROG replace start -B -K -f 2 $SPARE_DEV $SCRATCH_MNT >> $seqres.full 2>&1 &
+replace_pid=$!
+# Wait until it started or gave up, it reaches the data soon after that.
+while kill -0 $replace_pid 2> /dev/null; do
+	$BTRFS_UTIL_PROG replace status -1 $SCRATCH_MNT | grep -q "% done" && break
+	sleep 0.1
+done
+sleep 2
+if ! kill -0 $scrub_pid 2> /dev/null; then
+	wait $scrub_pid || _fail "scrub failed"
+	_notrun "scrub finished before the replace started"
+fi
+if ! kill -0 $replace_pid 2> /dev/null; then
+	wait $replace_pid || _fail "replace failed"
+	_notrun "replace finished before the interruption"
+fi
+
+# Let the scrub finish while the replace is still copying the data, and write
+# the replace item.
+echo 0 > $devinfo/1/scrub_speed_max
+wait $scrub_pid || _fail "scrub failed"
+unset scrub_pid
+$BTRFS_UTIL_PROG filesystem sync $SCRATCH_MNT
+$BTRFS_UTIL_PROG replace status -1 $SCRATCH_MNT >> $seqres.full
+
+# This stops the replace.
+_scratch_remount ro || _fail "remount failed"
+wait $replace_pid
+unset replace_pid
+$BTRFS_UTIL_PROG replace status -1 $SCRATCH_MNT > $tmp.status
+cat $tmp.status >> $seqres.full
+grep -q "finished" $tmp.status && _notrun "replace finished before the interruption"
+# The limit survives the unmount and would slow down the resumed replace.
+echo 0 > $devinfo/2/scrub_speed_max
+_scratch_unmount
+$BTRFS_UTIL_PROG inspect-internal dump-tree -t dev $dev1 | \
+	grep -A 5 "DEV_REPLACE" >> $seqres.full
+
+# The mount resumes the replace, the status command waits until it is done.
+_scratch_mount
+$BTRFS_UTIL_PROG replace status $SCRATCH_MNT >> $seqres.full
+$BTRFS_UTIL_PROG replace status -1 $SCRATCH_MNT | grep -q "finished" || \
+	_fail "resumed replace did not finish"
+_scratch_unmount
+
+# Read the data from the new device.
+$WIPEFS_PROG -a $dev1 $dev2 >> $seqres.full 2>&1 || _fail "wipefs failed"
+_mount -o degraded $SPARE_DEV $SCRATCH_MNT >> $seqres.full 2>&1 || \
+	_fail "can not mount the new device alone"
+md5sum -c --quiet $tmp.md5
+
+_scratch_unmount
+_spare_dev_put
+_scratch_dev_pool_put
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/368.out b/tests/btrfs/368.out
new file mode 100644
index 00000000..57f74658
--- /dev/null
+++ b/tests/btrfs/368.out
@@ -0,0 +1,2 @@
+QA output created by 368
+Silence is golden

base-commit: 71641219a506ac62bfa231592394265ca812670e
prerequisite-patch-id: 8d60badfa5cf6c40b0460760c14f3c61c410b354
-- 
2.98.0

