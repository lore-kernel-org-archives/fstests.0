Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056483;
	b=hzI/Ac/3XPzdVA005z2Rg9JBh6C6igT0yZTkVun1PyJ+qaXjSRAOZ+FGE2qBdS/cma/W
	 vKQWQXTvlJJHQD/kF2WFAaSC0305K+ifxVHNLH4n2072HS7BJrp8V7B6sRzVljL6OERG7
	 Zw6iHzt5Z4ZdWZXFo3kZvpWLeGsjD1WzNDC8Bez9upXGGswAToNaxKgrd4KZ4XjJU1E2f
	 1uh1NJ/9cW53+rkSwrYMIyoLJ0Gzb/rUCDowaZyqb7JBgrpI5P2EaQFlwtLCFh+pW3K//
	 ujc9uQSipU0gV4fseIu1MDuVWXXNMc2zvqOCYuy5FbazH402LLYwYbJ0lctw2kCI00g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=843WNnv4ZBRU009nyg1cdIVSi8aBF/V9sV7yC7q3nXE=;
	b=ly/wNHis5lHtUwBkae6aiu4VWO5YxbZyfIAGFCOcY0gi/gBRN7cY0IoAdpwv/qcstgs8
	 DgZcmoNFdQ6IaT7YD4swFKWbVoIB0w2K9mPFF9L1Av+fsiSVORHESnLXYFAsim56gvUCI
	 mahLGAGHCRfXADpW7haNlx+HIWU0nB8pvM/DxsiFyiIPYORkq8de9Q0rHa9FFkTJZndcg
	 EC/z17SCG8EWodkDUgJ3+5hm2HnbvPDXwskPg3C4CfnoYKGeYUikDPAs8LeRHIfBP2sZ3
	 QPs7RvVGbhsTzJq1IWvyqNtI0/ZZxxKLKlOvbKmadbDNAG7zsYg89rMBLNKAiPeTNdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTf4aQh6;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1957A606A33A
	for <fstests@vger.kernel.org>; Wed, 23 Dec 2026 20:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1957A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTf4aQh6
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ec860521d9so1796437f8f.3
        for <fstests@vger.kernel.org>; Wed, 23 Dec 2026 12:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798056481; x=1798661281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=843WNnv4ZBRU009nyg1cdIVSi8aBF/V9sV7yC7q3nXE=;
        b=fTf4aQh6NDofR+VaniAsaoopWUzPcA7pcCJqEtxLTDHv+rh2LPclXdOyFkC9kYgZxw
         1txT7X5sf8dx0utOPzP9rCNt2OMSiljPI67UI7cmFKQGlUOOUNoluBu8HiBz15KBusfo
         PuFguUD0fsqmBDK0mngqN6zJADREFwrAStw5V+tInqc3Xmcb3CdH9kWo+iVTq8lRSSwa
         +5FwxlW+TvmLVPC/sjXLX/3JDuvQX3CiZzfMZRHbRltqCoqjS+oDNk+t8JBDzaA4xvFd
         Ky/oIPvisn13V06n++vNjsgVWFrZmA130TRMFxNb+GgbGGMZcPDN+sXAoM0e7IkjLM68
         5mBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056481; x=1798661281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=843WNnv4ZBRU009nyg1cdIVSi8aBF/V9sV7yC7q3nXE=;
        b=fZcfHBXhrDFKw2D/ChE3UHIOdcPxrLNMMaUP4ThLuqdNlIDDVgzJdKQoGKoSg/xQ+2
         GJ0JoLnSCUr+FILX5Miv8QIh99JeFvOZnL6BVGrGCPBp+TzKs5hs+rlcvk+Ezqr5d/GU
         pUJUNwbMzdSxPVkjsMhlDnqinUcgzJ91GQWnY2L/eR8Xp918pZQwUtTjsUwnEp/J5Z42
         XAcRFB2cv1wBxQM/JKDHoVxXa5TWcItt8PGEcW6UcUUDxaK5VHseOW61p15uC1snG1VD
         cgvPhQOVTaT0GPSbQGuoHSMxpq/zG6iPbvawPqIkqZgI4WPkC0jkjKFmVIYQHMXdpciV
         PTNA==
X-Gm-Message-State: AB4q+uEbzsREQLgnT4t9RMJDOQ1dKWL24mchwUtaW8a6PBMCfAyHQ34a
	VO8ZPUOlpuMnAq3CTmZpc+UzI7yTRYQC9QuzxE9nsD8DFrlNwJmO8EWnmxrhM51j
X-Gm-Gg: AZFdTZcm1VQFpM7/+scNGmgr2pINMmIP3u3HTvf97seOT+1XEiugxKcgT3A4vmfDjjq
	O5K0Tbht5LPwzPBu9YmdKjs3/jFZLijccrPYsgvsHKqxeLIELfFR8jMKj8XYdZvF4mamvtkz2nz
	KfMjSSqy6naSipHoO5RNPaqkKZqdj0UFI7nec0T36O+/oqNBEFfSU8ttrfxhOhRlhJBPmT6gtvh
	WIsXMSXFcwNZBveq/H0nMmb04CHlx6bxA7hNWt7q+tRIf0vX9JYvy1QEm9sJnybcgMOuqpFPgh+
	POjkxxA2TIcZN8vE+lOhHdRA5bEJbGzgcibZI0MgU+z2aTOdwXRcQ685I5FIPXW9sMihSoWpnaI
	l73xhZ+FeeoJlKhDguZKvjMHnztdh8g9St9VmO/BaA5EPKaA1x4bVbImLVkNgwz+Ily5pJm9V+b
	oeXII10tvCp/TMrNmZZALJOxvL02q5ZIFqMXEhKJUlt5ps2qcnrL1UmIXrwLUNVF62Fs48sAjGN
	ZDptRo1ed1YIHtmJOIzFQHDD2yNwFYS8qiB8l5lRWMEyoxMHDu5hJ9TSMQAEmVkQCwHWPkwcDzy
	wWEW2PnuES2MrUuSwNTryagAMXbbSCxwto/PF5GLt7NZ49socTD1ZPdFndfszjGN7LuWwnJZpBb
	uVZaF5Rkc3INMaWRdw5p1UVQAeDLdBo91GwBOMecxXw==
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bdcf8c5864mr111394425e9.33.1798056481326;
        Wed, 23 Dec 2026 12:08:01 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db0c:3a00:19ea:adf5:4104:6806])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm398631225e9.0.2026.12.23.12.08.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:08:01 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests] btrfs: test a device replace that is started during a scrub
Date: Wed, 23 Dec 2026 21:08:00 +0100
Message-ID: <20261223200800.1494604-1-caberliner@gmail.com>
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
 tests/btrfs/368     | 136 ++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/368.out |   2 +
 2 files changed, 138 insertions(+)
 create mode 100755 tests/btrfs/368
 create mode 100644 tests/btrfs/368.out

diff --git a/tests/btrfs/368 b/tests/btrfs/368
new file mode 100755
index 00000000..b8f12458
--- /dev/null
+++ b/tests/btrfs/368
@@ -0,0 +1,136 @@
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
-- 
2.98.0

