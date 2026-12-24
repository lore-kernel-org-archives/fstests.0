Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119037;
	b=kuPUNy65MXJW2D1upVMmbHXCixW+BGffzX2LpA/nqenY3Wz0D/oOvjKvnbpodVUdazwG
	 Y7nPZQ/6Ravtnh4nC8GOJNDETJRdiiCU7zxlv4DCQj9JqNEwje00qkkPmQ4EaCXZU9c5F
	 rPpISfPtYgOXC0f8Hww6gdOdlOOLShOV0CmxyL/Ak5+8q704O+j1le27S2K7UlSc1uk8L
	 BVmzW6xWVgRjvzXPOAgwmf6HXUaw2nfkxROWqHmk8n8FtKHlynT9C8AOZysXcBLO+WlW+
	 2I37/ZER5oqJiS4Jle1wurDLgxwDkbpeTNc7EAQeG8VRWx9I3q911zUgQ9nq+6xBXqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=1dTB2MsnDawOQCrfWiOBD2wEow6mc+d9tV9e7idG51g=;
	b=x8nalyo2hm/729qjJYGEFONHbO+MH2ZR8NOpFeYNyxVf90So5TkZ4FoXlRalyIYC0lqV
	 PgH1wEFywpfsSVvU1S8EsJx/cogtF1ny5ils5/eEYrllD0lhrKH5pxX/WpH4L8uIzNg0Z
	 ISTWGitCJe/M890sNlL0R1yXnYWZsYxZUe92bz3fLVPiybC8FMmtBCJzmDa2Ip+6YUozp
	 nC06hnnNaaoKK00ljOHpFfc7MOGIBzVgk9Ad20J+u2mXXG5/OgQU5xepHOCS9t6OxAdjy
	 vg5h3rDRzr8tek8uOL7GPeBRuA7KVoFTaE/9uG7Tthq/FJbF7lYUnmTYGdNie4G5S3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JfgrGhka;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA9F606A31F
	for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 13:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA9F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JfgrGhka
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so4123132a12.2
        for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 05:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119035; x=1798723835; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1dTB2MsnDawOQCrfWiOBD2wEow6mc+d9tV9e7idG51g=;
        b=JfgrGhkax/UV/2rmwS7yu6nFoPgzfAo/RpYmx1Q/mFk+Q+QJoKc2n2y0oo/gIygnMA
         cRR4RXIkze42eDZq5ddC1URiX99Od2iBzRdOrzuMIpPm1+fAV02JgyWlu3LexdmnwmEP
         AgkwUxPdW61FGPqj0ctYjJwJgN6CNpCFJoclG0FYyy8bXnQJxkDr3zQfm07tCq0S6gkJ
         iLTrSNivEmZhh8rBJmEP4XdZdK5kn2Qw0ZMzRmcn+jqnschdjulJWGHtKQdjhdlEU9IO
         lEWa1ls+3KcgrUfMRadkK8Wm6IMDRJj0zLGffZuzebqQXdOTbycFwPVz3IKNY5WQoZRm
         Amdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119035; x=1798723835;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1dTB2MsnDawOQCrfWiOBD2wEow6mc+d9tV9e7idG51g=;
        b=RE2qVATX6cdw2pbD0Aq0frey3y3mwAqjtquKf8vzagbSMcp8ZdE9KxDNdFl6bcpuln
         uDoabdh9fB9fe5ZXLjr4YY8duYtO8f5P/UkXyLeDqwKlDJ6pXfXBFwm9TeCfm1BP8Psz
         jsAqGoMvna5ZbNqgrlboww1DEeur2gP6lu3y2gQy7hbdk3YGbjt7MRyWRdugT6ch5ug0
         WAlCqewFHWMd7pQjtDnQ124Z6ttzth/kwmcq1+PXipqPFwS40w2LTmWlSWCQP7MsCqtf
         pmyGUpMqpZ88hgQHQIpnyQwXBoLQnEBSRNYqlk/7mIpQ4FzZaUEEjt5wacQaBlEc8xbF
         OnEQ==
X-Gm-Message-State: AB4q+uHKRG3FLNJEF1q/o1miMunITiHRmJqUv6mDfN1UpQFB5RLxe7eD
	oAkWQWCiLSMy1JbJxDaX2T6Iw1bacasCOykimzkGsI+BkbvA6MThbDyQmaW5yKNJJLE=
X-Gm-Gg: AZFdTZcpqr0YqH7k2CGYJQhdktVXBZrm4wcDMqZRNM6NCEoBnZrn1SJf7z2Q2kiCg5Q
	gvuz9/kbXPPntJ/3SQApfNmeJ4zZfuVVrDmMdKIyUZ7V/kdJPTOXo76X0JQKbR4Dj0eQokgwOD/
	CrkKvSQCQMUURkpBYuasLDd5z29qPMQ7gbe6oL0IDV6Xq3rawZxgJxa1rBLbx9H2VCb8sH4yBBG
	/TJCh1GdLxf6IeDhpYuVVuHb3wf2eUNYU1Id+f6MJP5cFiBNfAXnpyBwCI45bw77/NQSuzjdEAD
	jJRfpn9tHwjbhzxoKtf4EtKPijFcTCqBJw6qf5yihjzmszE2Ae1lgSAbk41tM1xHdNpheZdwDeZ
	xOSiF0G617cXQ3yYVFnsBf2uIMP5KeNWOrBx3g10jGrNxAxTBSS/X1AoE+JymEB1HtKSDPPp/F6
	bHbJF2yqULxFiWZilsykJ0Sb1PKHQ+kx2yaJfAgcTn7JRr5WB68ItMRwaJ8mBv45ZfMJXvl13CP
	QUFWctHCoSKx77DdqNmjJFevaq29uj4kSc38+rTGR9+9sWk8nyzJ0EpSygegR647udJ+lT5Q8hr
	NH+QV/pxXvhG7NZG4cJ9e5ubMhgOMdLc5gI/kf1bWRhMqBfs0EYv4MP5koU=
X-Received: by 2002:a05:6402:5106:b0:6b7:8ace:4be0 with SMTP id 4fb4d7f45d1cf-6d2fed37720mr4909948a12.15.1798119035276;
        Thu, 24 Dec 2026 05:30:35 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:2307:de8e:a814:88ab])
        by smtp.googlemail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm3497069a12.32.2026.12.24.05.30.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:30:33 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Thu, 24 Dec 2026 14:30:21 +0100
Subject: [PATCH 3/6] btrfs: test writes to RAID6 during a device replace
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
Message-Id: <20261224-btrfs-raid56-replace-tests-v1-3-297c2ded347d@gmail.com>
References: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
In-Reply-To: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Christoph Berliner <caberliner@gmail.com>, 
 Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798119022; l=4851;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=G3rDRxfS1gpsTHOfQR0UP9jqxpWXBNv3Lp99z2cyYCI=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QB7DoHV5w66g768NCzed9LGz9DvnYrKmnar3jC9WunqQ+kmLNKXNNC7h3zpxYiO1UEpBg30+jMe
 z9FPvHCDKawk=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

Test that files written during a device replace of RAID6 can be read with
any two other devices missing. The files are written behind the copy
position and fill only a part of each full stripe, so P/Q also cover
sectors that the replace skipped.

This currently fails and is fixed by the following kernel patch:

  btrfs: raid56: write all data sectors to the dev-replace target

Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 tests/btrfs/374     | 111 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/374.out |   2 +
 2 files changed, 113 insertions(+)

diff --git a/tests/btrfs/374 b/tests/btrfs/374
new file mode 100755
index 000000000000..558bdeafdeaf
--- /dev/null
+++ b/tests/btrfs/374
@@ -0,0 +1,111 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Torstein Eide.  All Rights Reserved.
+#
+# FS QA Test 374
+#
+# Test sub-stripe writes behind the copy position of a RAID6 device replace.
+# P/Q are calculated from all data sectors of the full stripe, also from those
+# that were not written and that the replace skipped, because the full stripe
+# had no extent. If the new device does not get their content, P/Q do not match
+# it, and the new files are lost when two other devices fail later.
+#
+. ./common/preamble
+_begin_fstest auto replace raid volume
+
+_cleanup()
+{
+	cd /
+	if [ -n "$replace_pid" ]; then
+		$BTRFS_UTIL_PROG replace cancel $SCRATCH_MNT &> /dev/null
+		wait
+	fi
+	rm -r -f $tmp.*
+	_btrfs_rescan_devices
+}
+
+. ./common/filter
+
+_require_xfs_io_command "falloc"
+_require_scratch_dev_pool 5
+_require_scratch_dev_pool_equal_size
+# checked at the end
+_require_scratch_size_nocheck $((2 * 1024 * 1024))	# kB
+_require_btrfs_command inspect-internal dump-tree
+_require_command "$FILEFRAG_PROG" filefrag
+_require_btrfs_raid_type raid6
+_require_btrfs_fs_feature raid1c34
+_require_btrfs_forget_or_module_loadable
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: raid56: write all data sectors to the dev-replace target"
+
+dev_size=$((2 * 1024 * 1024 * 1024))
+
+_scratch_dev_pool_get 4
+_spare_dev_get
+
+# A fixed size, so that the size of the chunks does not depend on the devices.
+_scratch_pool_mkfs -b $dev_size -d raid6 -m raid1c3 >> $seqres.full 2>&1 || \
+	_fail "mkfs failed"
+_scratch_mount
+speed=/sys/fs/btrfs/$(_btrfs_get_fsid $SCRATCH_MNT)/devinfo/2/scrub_speed_max
+[ -w $speed ] || _notrun "no scrub_speed_max in sysfs"
+
+# Full stripes without an extent, but with old content.
+for ((i = 0; i < 128; i++)); do
+	$XFS_IO_PROG -f -c "pwrite -q -i /dev/urandom -b 1M 0 8M" \
+		$SCRATCH_MNT/old$i || _fail "write failed"
+done
+_scratch_sync
+for ((i = 0; i < 128; i++)); do
+	[ $((i % 4)) -eq 3 ] || rm $SCRATCH_MNT/old$i
+done
+_scratch_sync
+read -r physical len logical < <(_btrfs_get_raid56_data_chunks 2 | sed -n 2p)
+[ -n "$logical" ] || _fail "no second data chunk"
+
+# About 128M to copy, so the replace takes about 12 seconds.
+echo 10M > $speed
+$BTRFS_UTIL_PROG replace start -B -f 2 $SPARE_DEV $SCRATCH_MNT \
+	>> $seqres.full 2>&1 &
+replace_pid=$!
+if ! _btrfs_wait_replace_offset $replace_pid $physical $dev_size; then
+	wait $replace_pid || _fail "replace failed"
+	_notrun "replace finished before the writes"
+fi
+
+# The first data chunk is copied. Write every second 64K of preallocated files,
+# so that the other half of a full stripe keeps its old content.
+nr=0
+while kill -0 $replace_pid 2> /dev/null; do
+	$XFS_IO_PROG -f -c "falloc 0 1M" $SCRATCH_MNT/new$nr || \
+		_fail "falloc failed"
+	for ((off = 0; off < 1024; off += 128)); do
+		echo "pwrite -q -i /dev/urandom ${off}K 64K"
+	done | $XFS_IO_PROG $SCRATCH_MNT/new$nr || _fail "write failed"
+	$XFS_IO_PROG -c fsync $SCRATCH_MNT/new$nr || _fail "fsync failed"
+	nr=$((nr + 1))
+	sleep 0.05
+done
+wait $replace_pid || _fail "replace failed"
+replace_pid=
+
+# Only files in the first data chunk are behind the copy position for sure.
+behind=0
+for ((i = 0; i < nr; i++)); do
+	pos=$(_btrfs_get_first_logical $SCRATCH_MNT/new$i | head -n 1)
+	[ $pos -lt $logical ] && behind=$((behind + 1))
+done
+echo "$nr files written, $behind in the first data chunk" >> $seqres.full
+[ $behind -ge 10 ] || _notrun "only $behind files behind the copy position"
+
+md5sum $SCRATCH_MNT/* > $tmp.md5 || _fail "read error after the replace"
+_btrfs_check_files_degraded $tmp.md5 raid6 "1 3" "1 4" "3 4"
+_check_scratch_fs
+
+_spare_dev_put
+_scratch_dev_pool_put
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/374.out b/tests/btrfs/374.out
new file mode 100644
index 000000000000..cba61c08b469
--- /dev/null
+++ b/tests/btrfs/374.out
@@ -0,0 +1,2 @@
+QA output created by 374
+Silence is golden

-- 
2.53.0

