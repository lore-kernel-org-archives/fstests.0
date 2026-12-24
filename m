Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119041;
	b=xPUTKIxgQhexvaQDJDkqvx5+Jb4VvIz1rhQagzeEBt17CF2d0kB4T+U00NFF6xyH2NXA
	 qSLzVe24T2AfalAcwKQERBEUb8gOjhPzLk2ebvhk7EGk3PX73USfvjiDSuUje1AKpk+z3
	 k79vAb7UTzkfwoZikrZjGDtxbj6/tLEVeACoz4qSJAzdA3/mmaCQ5UIQP0HpBIk51bjz7
	 oBDxJCdFLo6963cVNPvGVIaV9L0CsUjziwNRM+BsvfSkjjPkLgNuN+hyFRHUVCgDb6vgL
	 5ih6yPJASxI/ZJ/bywpp4P2+l/c//Ffz5XFHpZvCxhI+PumA+CuSDJ5KsV4JsJMioYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=6h2igF7iShdSIhyzjeJWcgbTAsPa6FMcK44Lp1KvPlc=;
	b=Kp0GWFj2hGwtn+wYPyhvkd7eI7r+7TTmtrba1uKqm3TI4nI5rmrP+TCQw1d5nJA0stOn
	 axEQdafBgxQlLDYq6GnDISLuyZWrDYId0G0WoC8OkVBT7R9+we4gIiC3uvx0S2RUb9zql
	 4IkVsMTJCq56TSQYouPaqHX10W82jP7+SKjJHz/eSJ0gTulT/12bhPUers92dkLN9htdQ
	 yliL4oyhjsABsyFWM8IOtsW1Ml183mDnQNPZ2qBROF4kI98Z1Xc/p2XKevlTm4NFFvBJ0
	 uNQjrxg63DHWsoRaLVV1RycIpjA67bpEAlIVpsYiT89JkG9T7YwtX/MIF2SrX8kKIPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EhVAqXhf;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7300D606A31F
	for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 13:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7300D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EhVAqXhf
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso3235538a12.1
        for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 05:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119039; x=1798723839; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6h2igF7iShdSIhyzjeJWcgbTAsPa6FMcK44Lp1KvPlc=;
        b=EhVAqXhfvMotgi7Lb2j4TGtPYaJfr/Xgt0BL25Y20EK5p/OQEQyql71mI8kYH2jbD+
         sQlBCJQcjXk4ZLYBRBRUXGXD0IAOBuT0yJU8if2Kq6b9ejycmoxXQ97y9cTiB/IRNKQ6
         5cXLXGE2yfXbVuPChCZIqoDBEBfPEsDSRBzNoNbB6VsbhgNbmlPqho2pfLx1qsVCsZBc
         U8Z02qkArZlakNOr1JdeRrHJCZfDlyAq+S8lmFnFFdRYZAjmgphL3SXPS+p3N2bT7W8K
         zcdbJ16AG8aSM9Hz+jp84Kt785iiRnupgSRx19jdTkfF9ZGVs37WACQJpucomI7xlcnh
         bpmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119039; x=1798723839;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6h2igF7iShdSIhyzjeJWcgbTAsPa6FMcK44Lp1KvPlc=;
        b=IIew06CKelCJrQwIqDrKuKNK5GDxG7Bkj8FH/C3GyQ3gn+8RLWCygTC+zbFbEeoatx
         wy+NNm2htkIeOcvx++StC2qF/Rehft1SCy9Kbps2vvsWCxwxeQyB46qoshOf5x45ypCJ
         LJElaX7OcPqjhWG1PqlrcWjpLdrNSNaHSSyCiWQ1SRDQcFWOl6My6dmJCiBlf8rlT5BM
         7R5jWLXI8IE1brIlelKH99sbl1QzuBYQ06d5XkyQRMknpfTkDNsOV3Cy7EvKISGknel+
         pKI/IhHcjCHEz3WS8K6eBBZ9UICVeWTeqMeea/3o//T/ncGCpvSB4KEv+eSQSRyBw7wW
         rWDQ==
X-Gm-Message-State: AB4q+uGGHx/xkuGys8IyHiFOd5TnoEB9trVW3gCJoJGVVdNMWpi/Bm8j
	T7KjTJq9thUuDXjtUmzVVIXniKkMrOvSRW/xTZLaRLDW4CCR3kMOIuIyoagNDeXkgZg=
X-Gm-Gg: AZFdTZf9KQ96Mvz3TTaLVzeo8wvSAdtF1Yj+LTNj5ZtHZ1plIdkkkmJ4H/2KdZH3yic
	e5AAhyoMs7VG/ubmXtEVvLjSJp29J7ZUW6eGk7BqH6NLZadITEemaUCM5Z/Nyk/CXXUhRiRmP6W
	opit2KzdO90rBOKSRY24wfvSTaFUjAbr0rMvpOp+7vERnMrQe+dyyEbDRHlnVUebLa8qubwU1+6
	CPVTj4Q9eoAUSS2Tqi/CbQH+g9f3usLTohRr49zYDdU4QHQw2i6eLUjlvv3afArJUEK56nR/MpO
	sRlB4wfmPG1/GtDw/okbFeTLkrM0fkpRlaYZwIXYD5r8TKfYqbRY8tT4AQwnAjHHXCeFzt4L8gP
	Dhx344JNaGOEM2UZ3AvUpt84VAjGPZoW+hf1VFNLPfQwvsRnedOGtY67Npr28yVMlfr9VTi2WPn
	XkHyJeEuIMuoLnRQWSS8rWtVTEcfPCz+Md2Qa4QFUX185Lw9CNZC6qLsCEBpSZwiLzruUwRQVPu
	Ka6kVoVMjZXOKQVP4+qiZV1wC05J2nvpRz8PphtoY6k65jOBEHo1XWgud9RZUgQZpsHUqz2LeNj
	HcRcoZm//MVHtLPYavk10urugr8X9J2PuOjUx99shd2vcyUWbDt0jZjgdXA=
X-Received: by 2002:a05:6402:c542:b0:6d6:cab7:7bc4 with SMTP id 4fb4d7f45d1cf-6d6cab7865bmr368398a12.27.1798119038794;
        Thu, 24 Dec 2026 05:30:38 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:2307:de8e:a814:88ab])
        by smtp.googlemail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm3497069a12.32.2026.12.24.05.30.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:30:37 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Thu, 24 Dec 2026 14:30:22 +0100
Subject: [PATCH 4/6] btrfs: test writes during replace -r with preallocated
 sectors
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-btrfs-raid56-replace-tests-v1-4-297c2ded347d@gmail.com>
References: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
In-Reply-To: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Christoph Berliner <caberliner@gmail.com>, 
 Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798119022; l=5972;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=P++6m/ockoiGkAIX3hf0C5b0NOj2gF1ss1+0H1ZVxps=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QI7YHVHq08LvorpLtbu77lmclIHmX6AEzXMLxb9Mm8xr3OBsz7FjZ+U6Bv7w7PcPYg3zPYFmyVM
 V2YvJwdrpNg4=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

Test writes to a preallocated nocow file during "btrfs replace start -r" on
RAID5 and RAID6, when the old device has old content in the preallocated
sectors. The replace rebuilds them from P/Q, so the new device can get
other content than the old device, from which the writes calculate P/Q.
Also test this with a canceled replace.

This currently fails and is fixed by the following kernel patch:

  btrfs: raid56: write all data sectors to the dev-replace target

Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 tests/btrfs/375     | 147 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/375.out |   2 +
 2 files changed, 149 insertions(+)

diff --git a/tests/btrfs/375 b/tests/btrfs/375
new file mode 100755
index 000000000000..26fb0869d26a
--- /dev/null
+++ b/tests/btrfs/375
@@ -0,0 +1,147 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Torstein Eide.  All Rights Reserved.
+#
+# FS QA Test 375
+#
+# Test sub-stripe writes behind the copy position of "btrfs replace start -r" on
+# RAID5/6, next to preallocated sectors that were never written. The device can
+# hold old content in these sectors that P/Q do not match. The replace rebuilds
+# them from P/Q, so the new device gets other content. A later write calculates
+# P/Q from the content of the old device, so it must also send this content to
+# the new device. If not, the write is lost when another device fails later.
+#
+# Also cancel the replace after the writes: P/Q must match the old device then.
+#
+. ./common/preamble
+_begin_fstest auto replace raid volume prealloc
+
+_cleanup()
+{
+	cd /
+	if [ -n "$replace_pid" ]; then
+		$BTRFS_UTIL_PROG replace cancel $SCRATCH_MNT &> /dev/null
+		wait
+	fi
+	_scratch_unmount &> /dev/null
+	_dmsetup_remove $delay_name
+	rm -r -f $tmp.*
+	_btrfs_rescan_devices
+}
+
+. ./common/filter
+
+_require_xfs_io_command "falloc"
+_require_dm_target delay
+_require_chattr C
+_require_btrfs_command inspect-internal dump-tree
+_require_scratch_dev_pool 5
+_require_scratch_dev_pool_equal_size
+# checked after each workload
+_require_scratch_size_nocheck $((2 * 1024 * 1024))	# kB
+_require_command "$FILEFRAG_PROG" filefrag
+_require_btrfs_raid_type raid5
+_require_btrfs_raid_type raid6
+_require_btrfs_fs_feature raid1c34
+_require_btrfs_forget_or_module_loadable
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: raid56: write all data sectors to the dev-replace target"
+
+delay_name=delay-spare.$seq
+delay_dev=/dev/mapper/$delay_name
+dev_size=$((2 * 1024 * 1024 * 1024))
+
+# The offset between the logical address and the file position of each extent.
+extent_pos()
+{
+	$FILEFRAG_PROG -v -b4096 $1 | _filter_filefrag | \
+		$AWK_PROG -F '#' '{ printf "%.0f\n", $1 - $3 }' | sort -u
+}
+
+# $1: data profile, $2: metadata profile, $3: number of devices,
+# $4: "cancel" or "", $5...: sets of devids to lose
+workload()
+{
+	local data=$1 meta=$2 ndevs=$3 cancel=$4
+	local what="$data${cancel:+, $cancel}"
+	local file=$SCRATCH_MNT/prealloc
+	local i pos src physical
+
+	shift 4
+	_scratch_dev_pool_get $ndevs
+	_spare_dev_get
+	src=${SCRATCH_DEV_NAME[1]}
+
+	# The device was in use before: mkfs -K keeps its old content.
+	$XFS_IO_PROG -d -c "pwrite -q -i /dev/urandom -b 4M 0 512M" $src || \
+		_fail "write to $src failed"
+	_scratch_pool_mkfs -K -b $dev_size -d $data -m $meta \
+		>> $seqres.full 2>&1 || _fail "mkfs failed"
+	_scratch_mount
+
+	touch $file
+	$CHATTR_PROG +C $file
+	$XFS_IO_PROG -c "falloc 0 32M" $file
+	# The data to copy goes to the second data chunk.
+	physical=$(_btrfs_fill_first_data_chunk)
+	[ -n "$physical" ] || _fail "no second data chunk"
+	$XFS_IO_PROG -f -c "pwrite -q -i /dev/urandom -b 1M 0 96M" \
+		$SCRATCH_MNT/fill || _fail "write failed"
+	rm $SCRATCH_MNT/pad*
+	_scratch_sync
+	pos=$(extent_pos $file)
+
+	# scrub_speed_max does not slow down "replace -r".
+	_dmsetup_create $delay_name --table \
+		"0 $(blockdev --getsz $SPARE_DEV) delay $SPARE_DEV 0 0 $SPARE_DEV 0 40" || \
+		_fail "dmsetup failed"
+	$BTRFS_UTIL_PROG replace start -B -f -r 2 $delay_dev $SCRATCH_MNT \
+		>> $seqres.full 2>&1 &
+	replace_pid=$!
+	if ! _btrfs_wait_replace_offset $replace_pid $physical $dev_size; then
+		wait $replace_pid || _fail "replace failed"
+		_notrun "replace finished before the writes"
+	fi
+
+	# The first data chunk is copied. Write one block in every second data
+	# stripe.
+	for ((i = 0; i < 256; i++)); do
+		echo "pwrite -q -i /dev/urandom $((i * 128 + 8))K 4K"
+	done | $XFS_IO_PROG $file || _fail "write failed"
+	$XFS_IO_PROG -c fsync $file || _fail "fsync failed"
+	$BTRFS_UTIL_PROG replace status -1 $SCRATCH_MNT > $tmp.status
+	cat $tmp.status >> $seqres.full
+	if ! grep -q "% done" $tmp.status; then
+		wait $replace_pid || _fail "replace failed"
+		_notrun "replace finished before the writes"
+	fi
+	[ "$(extent_pos $file)" == "$pos" ] || _notrun "the writes were not in place"
+
+	if [ -n "$cancel" ]; then
+		$BTRFS_UTIL_PROG replace cancel $SCRATCH_MNT >> $seqres.full 2>&1 || \
+			_fail "cancel failed"
+		wait $replace_pid
+	else
+		wait $replace_pid || _fail "replace failed"
+	fi
+	replace_pid=
+
+	md5sum $file > $tmp.md5
+	_scratch_unmount
+	_dmsetup_remove $delay_name
+	_btrfs_rescan_devices
+	_scratch_mount
+	_btrfs_check_files_degraded $tmp.md5 "$what" "$@"
+	_check_scratch_fs
+	_spare_dev_put
+	_scratch_dev_pool_put
+}
+
+for cancel in "" cancel; do
+	workload raid5 raid1 3 "$cancel" "1" "2" "3"
+	workload raid6 raid1c3 4 "$cancel" "1 2" "1 3" "1 4" "2 3" "2 4" "3 4"
+done
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/375.out b/tests/btrfs/375.out
new file mode 100644
index 000000000000..86aae4c4a4b5
--- /dev/null
+++ b/tests/btrfs/375.out
@@ -0,0 +1,2 @@
+QA output created by 375
+Silence is golden

-- 
2.53.0

