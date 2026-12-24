Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113283;
	b=uL0BeqqBDcnhLn43oEc6wECZ05pnIvX2MKkR9aECgrKBWELN3mS2MQ58lCT/ziSXSS8E
	 sGRjbuwxCfYLkLcbzIfQW/qkG/VJit1eIGzTdj1rpkslOtXlSE6SU/UXDBIq7CpD3Jogl
	 VxDT9QdknU1H8W7c5u7Ae9SRpQJK2Sztg/dtD6yCyGCM02CbMhWvFnM6ZeJmfA1gW6lJ1
	 a4MmV90gcexiRSTIaooIszrlfCyXDMmAWgcW4hNam79rq2Se57KuH26m8aH+v2iX/IZFZ
	 rZi5sFawgs8/BReAsq/6ZY0Sz9D7wGNTxkiLWlX9X6VM94EmuMBD0nwcjzMXHO25ycw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pPn8K/Fa+pZSWPdwtL6plJ4uw3rwX0lc6JxggVKTGDs=;
	b=iFQ6154bRzkoctf2/5BduXxYcU+ugLbi1T/RPfxhIFepPR/aFPZ+iBezZka2vvOGLja4
	 zHVxl/FB+hwWUGc+NJBQp0NHYuK3UJB/krNJ5xnECLOFBLTABKqPezN1GUPa9ecUaoWrq
	 9Pp4GL7a1Ub1x5lbCh+pOHJECehFK50T2XP5PMpPwiya8ceGNAFLvtakuA7YTktnlibOh
	 oG8mJC4RAgnmoqkQvXcbIfD/xrwiuwkdjaSXLD/OVCKBRkxrhOWI3AFhVmcsEv/f5wkLI
	 iEC7Kshp7qgbItwV6s1B6R8LupnQCydtp40no/5NSYAxK8CJcY5Rrkbk57R1Cj6x7fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vjmQJjiD;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79900606A32A
	for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 11:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79900606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vjmQJjiD
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f14dee8137so509305f8f.0
        for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 03:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113282; x=1798718082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pPn8K/Fa+pZSWPdwtL6plJ4uw3rwX0lc6JxggVKTGDs=;
        b=vjmQJjiDwERx3hPk7QFrIjuktdsRLOcyubcOJLIPUs7B9rWdkuLzIBJJ0ncrVcreX9
         RFkMccSmUWOtiYLZWCtEca8glIwHqvBAH9Ee4pW7O1yI1GddacFs5SqPoMpKMRg9gXmE
         4ek8GvSbDp2AJoOFEoRDceR5xVEPIpAthcZrt6jeh8KFlwrWcOvDLi98wYPpcGqg+ovj
         1cBBQSTIWotU3cu7y5H0rDyJMlPnUaA3Q3yB0zBbwR4tO8eYfSaSULOZQDIma1DIjKtW
         v5WnRsk6EvvxdGM2KUBrO0l+ODZDqKXrQZj5J1lBPYvE4Cbd2UiHsoFZtIQms5Cm6YK8
         6eFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113282; x=1798718082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pPn8K/Fa+pZSWPdwtL6plJ4uw3rwX0lc6JxggVKTGDs=;
        b=rl9P/jSEZeO90h09LNnH6riVcRm5YlXNO8L4tGENDhQMcNW/lVZjlngnzMYegCQ6Mm
         1bmn/gYjkrhCP7eb0+2TvyIktRbfJLjzyhuSJOKVr4PEpsCuIgLIu/zswRScl0diFFx9
         Snk0bycPwCuXtfBxidF6nUeDyVFlHT1I/Flk9tXlyO4OYjruZCQ+qsiWP1Jfsj/xQhNA
         o96edn8D/hN83d4ZBgXdcAkqqFVqo921uXjeNASPy7p9qxm3Qx8aru66O9Wf//btbNJn
         X7QflpNyQn1mpoVxQsG3bJdj/jevK+SYhzxeM6/5eFLIByi4GdxToApgiyPA7O3laqM5
         k/Tg==
X-Gm-Message-State: AB4q+uHHNPGBzbpQdjKR/cVIBZPMCy5dHERhAK6KK0A6O0fuRqtCDKnm
	xETn29Exb67WYnm/zAaUJnvEtfazbJ7g/OG8dPkjPyn9OwEAglMdWjHpk/i7J33Q
X-Gm-Gg: AZFdTZdnogxGZIIsWWU0Erj2HfDWpxO2nFK2TM8LEaVYndGpHKR4BPOqcMPCLsQFH7B
	iblXwzzSGln2MLkVWuNLx81IKa3W88WTaC/Fe05sb84BFuqfyo9gKuVHEOPzhhvF7KQu/vOmGGp
	KXFSmpY1yVif9RDJQu4eFM3cBR7P86Ki3zTBVcp+mJWE5Mzd4vVo1xWVI3biJkyrII9uY5rhpFH
	Pc+LsKSqL/yuWl73mD/1zla8Y6DyECTfnlIsw4VXGN6P8Iacznd6axRD6QoLlXTXFW8sxHHcUUh
	DdVec0cnKdkrGbbROfBCe8IzKw/nW5S7ngs1VnUjI5Wl2JdkMvnocpZVukwPROvxo0uMev7LJk9
	B5KmUNDM26mjIGZF9e1nFC8oWs4EIuL2UCdjK3fsSXp3SzpTaAUeLAGWSar5lc5Jw4xNJCQVRL3
	7/VEFlFXBLeEdxtUXYHIu9GYT7JIx1rJti1z3R5mbCkTyMpDExcGRrp43OcxaVU6P+YpAf/8q8t
	57//wO2rwW4Y8unLqjaFTWC4kKfzxF4cWE/IpAFsysV1RgNHL5m3UewxO6UT5Y1Gp+FSrOiqcUO
	uKR92SaCSWCdh36+Scmp6hpTBDFWinr2sjEiPi4pvzHQ4CiDaNteeDS8fR/HqVEllycYK9mS3Fs
	Bgw1iA4hf1+NWOxvVSy1JHtGWxL8urJMk2x2lQNc4gE3pLTQSAGl/1huTQfTVLt0=
X-Received: by 2002:a05:6000:41de:b0:4a8:a1fe:ea94 with SMTP id ffacd0b85a97d-4effb7b554dmr17408752f8f.3.1798113281835;
        Thu, 24 Dec 2026 03:54:41 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm34255250f8f.21.2026.12.24.03.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:54:41 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Torstein Eide <torsteine+linux@gmail.com>
Subject: [PATCH fstests 2/2] btrfs: test small writes to a RAID5 during a replace
Date: Thu, 24 Dec 2026 12:54:38 +0100
Message-ID: <20261224115438.876450-3-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224115438.876450-1-caberliner@gmail.com>
References: <20261224115438.876450-1-caberliner@gmail.com>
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

Replace a device of a RAID5 with a speed limit, and write small files in the
meantime. Then read all files with each device missing once.

The files go to a chunk that was already copied, next to free space that
still has old content on the replaced device. The parity covers this old
content, but an unfixed kernel only writes the new data to the new device. So
the parity does not match it, and files are lost when another device is
missing.

This is fixed by the following kernel patch:

  btrfs: raid56: write all data sectors to the dev-replace target

Link: https://lore.kernel.org/linux-btrfs/20261223-btrfs-raid56-replace-parity-v2-1-d994f401eff9@gmail.com/
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 tests/btrfs/372     | 117 ++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/372.out |   2 +
 2 files changed, 119 insertions(+)
 create mode 100755 tests/btrfs/372
 create mode 100644 tests/btrfs/372.out

diff --git a/tests/btrfs/372 b/tests/btrfs/372
new file mode 100755
index 00000000..96c699a6
--- /dev/null
+++ b/tests/btrfs/372
@@ -0,0 +1,117 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 372
+#
+# Write small files to a RAID5 while a device is replaced. The parity of a
+# partly written stripe also covers the old content of the free space next to
+# it, so the new device needs that content too. If it is missing there, files
+# are lost when another device is missing later.
+#
+. ./common/preamble
+_begin_fstest auto raid replace
+
+_cleanup()
+{
+	cd /
+	if [ -n "$replace_pid" ]; then
+		$BTRFS_UTIL_PROG replace cancel $SCRATCH_MNT > /dev/null 2>&1
+		wait
+	fi
+	_btrfs_rescan_devices
+	rm -r -f $tmp.*
+}
+
+. ./common/filter
+
+_require_scratch_dev_pool 4
+_require_scratch_dev_pool_equal_size
+_require_scratch_size $((2 * 1024 * 1024))
+_require_btrfs_raid_type raid5
+_require_btrfs_forget_or_module_loadable
+_require_command "$FILEFRAG_PROG" filefrag
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: raid56: write all data sectors to the dev-replace target"
+
+_scratch_dev_pool_get 3
+_spare_dev_get
+
+# Use a small size to get small chunks. The one that is copied is read-only, so
+# the files go to one that was already copied.
+_scratch_pool_mkfs -b 2G -d raid5 -m raid1 >> $seqres.full 2>&1 || \
+	_fail "mkfs failed"
+_scratch_mount
+
+speed_max=/sys/fs/btrfs/$(_btrfs_get_fsid $SCRATCH_MNT)/devinfo/2/scrub_speed_max
+[ -f $speed_max ] || _notrun "No sysfs interface for scrub speed throttle"
+
+# Fill the first data chunk of about 400M and most of the second one. Then free
+# all of the first one. With a big file left there, btrfs would not use it for
+# small ones.
+for ((i = 0; i < 50; i++)); do
+	head -c 20M /dev/urandom > $SCRATCH_MNT/big$i
+	sync
+done
+rm $SCRATCH_MNT/big? $SCRATCH_MNT/big1?
+sync
+
+# Slow down the replace, and wait until the first data chunk is done. The second
+# one starts at about 23% of the device.
+echo 10M > $speed_max
+$BTRFS_UTIL_PROG replace start -B -f 2 $SPARE_DEV $SCRATCH_MNT \
+	>> $seqres.full 2>&1 &
+replace_pid=$!
+while kill -0 $replace_pid 2>/dev/null &&
+      ! $BTRFS_UTIL_PROG replace status -1 $SCRATCH_MNT | grep -q "^[2-9][0-9]\."
+do
+	sleep 0.5
+done
+
+# One full stripe and one block for each file.
+for ((i = 0; i < 100; i++)); do
+	head -c 132k /dev/urandom > $SCRATCH_MNT/file$i
+	[ $((i % 10)) -eq 9 ] && sync && sleep 0.1
+done
+
+$BTRFS_UTIL_PROG replace status -1 $SCRATCH_MNT > $tmp.status
+cat $tmp.status >> $seqres.full
+if ! grep -q "% done" $tmp.status; then
+	wait $replace_pid || _fail "replace failed"
+	_notrun "replace finished before the writes"
+fi
+
+# In a new chunk the free space has no old content, and there is nothing to test.
+file_logical=$(_btrfs_get_first_logical $SCRATCH_MNT/file99 | head -n 1)
+big_logical=$(_btrfs_get_first_logical $SCRATCH_MNT/big20 | head -n 1)
+[ $file_logical -lt $big_logical ] || \
+	_notrun "the files are not in the first data chunk"
+
+echo 0 > $speed_max
+wait $replace_pid || _fail "replace failed"
+unset replace_pid
+
+(cd $SCRATCH_MNT; md5sum file*) > $tmp.md5
+_scratch_unmount
+# Or udev can scan the devices again after the forget below.
+$UDEV_SETTLE_PROG >/dev/null 2>&1
+
+# Read all files with each device missing once.
+devs=(${SCRATCH_DEV_POOL})
+devs[1]=$SPARE_DEV
+for i in 0 1 2; do
+	_btrfs_forget_or_module_reload
+	_mount -o ro,degraded,device=${devs[(i + 1) % 3]} \
+		${devs[(i + 2) % 3]} $SCRATCH_MNT || _fail "mount failed"
+	echo "devid $((i + 1)) missing:" >> $seqres.full
+	(cd $SCRATCH_MNT; md5sum -c --quiet $tmp.md5) >> $seqres.full 2>&1 || \
+		echo "files lost with devid $((i + 1)) missing"
+	_scratch_unmount
+done
+
+_spare_dev_put
+_scratch_dev_pool_put
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/372.out b/tests/btrfs/372.out
new file mode 100644
index 00000000..0d2e1483
--- /dev/null
+++ b/tests/btrfs/372.out
@@ -0,0 +1,2 @@
+QA output created by 372
+Silence is golden
-- 
2.98.0

