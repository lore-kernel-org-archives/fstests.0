Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119034;
	b=yhMgTTTS0ZOSYGWGqQBJJ1dqisETnz6NRruBu2ZHxuHT0zs4AkoIoEb9zeM8GvuCK/XX
	 MwYDjldLAZQLWNpNCe+tsCcarcV1C5CLBuy2+5V1RphRZxH06ctH2LsSNCooMpA96T7pe
	 HiPaQ4COcexOorVkLMdrEtMfEeGi8PNNCh0v7rJRz8TPJqa5GGCB63jxxS8UpP41Btn0r
	 41kiHkbV5ecPNgxcnimC0b9FyzT4OXk/wtwF5O5CDo6/VvNfu3sL9J4D50aXgrMac753/
	 8xSa6VNAIdjALvXIz2vS9/9XBjj7bZixnmum2I/K88m0t3a12GM+7uoJL9BYgtDFrhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Wyn55OmSGVSwFeVWkjamvx1Wf500bo/f8bI18JsX3qY=;
	b=3yNG7GTQXA41MIPfSJ2JF5vS3JS1cry34/G/eWhfYQG+XZQAWbID66xt6QGH6omEPF8B
	 QJVzvlVGPGyGPudXjwrAvBWsVaPMlpjkYB5ZhHI4hrpuHyG3/UXcQMyjBDzW8/P2lSZ+o
	 kr6nvxLkrmezj1zZukNC+j049zZggSbKAO3AG0K93EzwErCvyeimc2+Q8pz/g+s0fnmU2
	 V2BwCin6Q8ZLPgIzMwyu2mYjLirVsLBwQvPOiqloCTScUJAjPJp+8FmmW2w9hNMyhxUfG
	 530hBhvGZX7jH/8K+QWXC//Ejy9NjYdw0e6LiN0blxcprLogqTpvx1mfuuL/8aN0nSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Bl/JQl8I";
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DDD606A31F
	for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 13:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4DDD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bl/JQl8I
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6d30bdc64cdso3165763a12.2
        for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 05:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119032; x=1798723832; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Wyn55OmSGVSwFeVWkjamvx1Wf500bo/f8bI18JsX3qY=;
        b=Bl/JQl8InIOzM1smQJIFmPj9QIeZTRdJc0ejTowj/E/CVwWckW3KBf5tN0Y/epGo2R
         xrC0wfxYoI2WIkI6OutonbokuIQlrVC9OzCCBlKbdkg83iE7ZiK7dOcREZoZ6J50e0cI
         tovAn8iPeL+fbcOvP/dl2zWkYno9vpw51HgjLVyIWg/TkmyWrWWAr5F+v6vnPQBxW4nF
         xhf4Jw9sgpLWsJjHOVgRIDVv5TWDs5nMz5BXwVFyHt8+Ruh7nm7l8EXjwOGEcIAj9Epw
         OfZupfKa/01rzn1KzhhOLeh7i4ddxgmjrwIlNPlKW0vL7Xy51nLKwyCjuz0qm+EwX7jM
         Pb/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119032; x=1798723832;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wyn55OmSGVSwFeVWkjamvx1Wf500bo/f8bI18JsX3qY=;
        b=QwIB+M8aRG4ERRv4CtmJWqgFBG+RRfiHzcWwInc2EpRzqX1UJjF8jnRkt3mHLWW+Ff
         +jVmJgR5VoB96mXjLRfkkis+zcYPC+BdqTed749WtKhsdmof1F7l+4Y6uv0San3anmUc
         NAk/S44UV4TRoZGj7G11FFuaSbRLcSvQMXrdwuWejPsMha+SovohLNJYn0pTtQ3IdpeK
         agrKdz1edud7x2R4zqJpScBCWGjuVmDpcsF8krZ22NpkMGCP8mvbuIYXdr8Uz8B1b5HV
         4WAfYAzmky2WIqbek5uFiVC+JK/PrDy1qX+2nd4PFklFhHNMyAQaUC+uF141+UUzHsV9
         ciTA==
X-Gm-Message-State: AB4q+uGbEwuZ2bfAgOItUb5OZoj5mpKh/Jm8lliGZukPqTejh2ew1KOI
	cDUaKq14wcwTytmqE5ie3NWG6LGe3QvTehnrq7C3yOqtBS2iOyV7HAe55DZ9AHtqXbk=
X-Gm-Gg: AZFdTZcmdA9ZVLFk7RkIka+I3HuU2AQdH66jtalwGe1bsve75ygDfz6N0tLjMJMLhgn
	exuWMglDUVzFxJOAtis4B/FDOsFnpbXKW7m/BQ8vebakvZpBDw8WMRC0dFV05x7lo1i5nkipGsU
	GTm32RYzXUurJzWUtzQIQXjjveH3kexAFsSBbfHBu37WjqvSzPK4lUeVMxvAbFLUIH5jJhvWUBv
	JpxDEqUN+KorX260yGSAm+Uek0/ZgL8l86c3JAFMzi0lO9cNDXhlvjSfzN7y1mnrVT60/91p+Tj
	avJxUEFkjw3VZyagRN93seAUsv0VwqDGedZbXOz03L+MgcjgGgBrS361Qf5IaBUd7gD9/2hdXVG
	wGuCPPOJFKaX8G+epmCkTifWNFk6R02Ur3dHbeyP3uqYtqJb3Cfky1dyFBxgHcxB3vZUR+EoBij
	6AofzH/7bCDeVLhZmyNqlK8Wty/pRp0gPL6KZ9bjkhGYHhFKEW7A/sjRTi91fNQugWE7qNSltYG
	Uzds8SoAoxVk1Dmcu3qKqbRoyGRL/SJwrGed1AiYqrjponcrOr3YjlCJV3MHj4k/4DPifBi5nLN
	B4U0yRr0qJpcocECYrCShaJa7mXRN+2APjBblcnE8m4JCORnIW6yldjra3g=
X-Received: by 2002:a05:6402:4441:b0:6d2:95aa:b99 with SMTP id 4fb4d7f45d1cf-6d2fa0cd1f9mr4972029a12.0.1798119032041;
        Thu, 24 Dec 2026 05:30:32 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:2307:de8e:a814:88ab])
        by smtp.googlemail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm3497069a12.32.2026.12.24.05.30.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:30:30 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Thu, 24 Dec 2026 14:30:20 +0100
Subject: [PATCH 2/6] btrfs: test RAID6 P/Q after a device replace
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
Message-Id: <20261224-btrfs-raid56-replace-tests-v1-2-297c2ded347d@gmail.com>
References: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
In-Reply-To: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Christoph Berliner <caberliner@gmail.com>, 
 Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798119022; l=3559;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=fy284jaAIZ0PgiXiHuy1ixhNi8rm5tAYE9LLfPp521E=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QLs13500pHA5THIz4o8JvMQ7fBRr5q6hVl7u+1OtzCblOtU4UQ/XxR+KZnPaVOU5RS05Wb7ri04
 3BSDjHri8+gI=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

Test that all files can be read with any two other devices missing after a
device replace of RAID6, when some full stripes have sectors without an
extent. P/Q still cover the old content of these sectors, so the replace
must copy them too. Test with and without a remount after the conversion to
RAID6.

This currently fails and is fixed by the following kernel patches:

  btrfs: fix full stripe length of the first new raid56 block group
  btrfs: scrub: copy free sectors of raid56 data stripes on dev-replace

Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 tests/btrfs/373     | 84 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/373.out |  2 ++
 2 files changed, 86 insertions(+)

diff --git a/tests/btrfs/373 b/tests/btrfs/373
new file mode 100755
index 000000000000..a996494929bd
--- /dev/null
+++ b/tests/btrfs/373
@@ -0,0 +1,84 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Torstein Eide.  All Rights Reserved.
+#
+# FS QA Test 373
+#
+# Test that P/Q match the new device after a device replace of RAID6, also for
+# sectors that have no extent. P/Q still cover the old content of such sectors.
+# If the replace does not copy them, other files are lost when two other devices
+# fail later.
+#
+# The first RAID5/6 block group of a filesystem can have a wrong full stripe
+# length until the next mount, so test with and without a remount after the
+# conversion.
+#
+. ./common/preamble
+_begin_fstest auto replace balance raid volume
+
+_cleanup()
+{
+	cd /
+	rm -r -f $tmp.*
+	_btrfs_rescan_devices
+}
+
+. ./common/filter
+
+_require_scratch_nocheck	# checked after each workload
+_require_scratch_dev_pool 5
+_require_scratch_dev_pool_equal_size
+_require_btrfs_raid_type raid6
+_require_btrfs_fs_feature raid1c34
+_require_btrfs_forget_or_module_loadable
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: fix full stripe length of the first new raid56 block group"
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: scrub: copy free sectors of raid56 data stripes on dev-replace"
+
+# $1: "remount" or ""
+workload()
+{
+	local remount=$1
+	local what="converted${remount:+, $remount}"
+	local i
+
+	_scratch_pool_mkfs -d raid1 -m raid1c3 >> $seqres.full 2>&1 || \
+		_fail "mkfs failed"
+	_scratch_mount
+
+	# Each file fills one data stripe of 64K after the conversion.
+	for ((i = 0; i < 300; i++)); do
+		$XFS_IO_PROG -f -c "pwrite -q -i /dev/urandom 0 64K" \
+			$SCRATCH_MNT/file$i || _fail "write failed"
+	done
+	_scratch_sync
+	$BTRFS_UTIL_PROG balance start -dconvert=raid6 $SCRATCH_MNT \
+		>> $seqres.full 2>&1 || _fail "conversion failed"
+	[ -z "$remount" ] || _scratch_cycle_mount
+
+	# Free one of the two data stripes of each full stripe.
+	for ((i = 0; i < 300; i += 2)); do
+		rm $SCRATCH_MNT/file$i
+	done
+	_scratch_sync
+	md5sum $SCRATCH_MNT/file* > $tmp.md5
+
+	$BTRFS_UTIL_PROG replace start -B -f 2 $SPARE_DEV $SCRATCH_MNT \
+		>> $seqres.full 2>&1 || _fail "replace failed"
+	_btrfs_check_files_degraded $tmp.md5 "$what" "1 3" "1 4" "3 4"
+	_check_scratch_fs
+}
+
+_scratch_dev_pool_get 4
+_spare_dev_get
+
+workload
+workload remount
+
+_spare_dev_put
+_scratch_dev_pool_put
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/373.out b/tests/btrfs/373.out
new file mode 100644
index 000000000000..0384bb4cc251
--- /dev/null
+++ b/tests/btrfs/373.out
@@ -0,0 +1,2 @@
+QA output created by 373
+Silence is golden

-- 
2.53.0

