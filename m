Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798677584;
	b=PZowodtcaMIQi0afFkLss5VrIXF7hkLd6yv06fWC75QGvF6fSGnTkO2+Oqz4avHAFqYT
	 ToTxGubSXdWWoF+yzOYNjU0UrUcqmTfOY6ZntYkAY1FbS4LNhYVRup7ymFIyvLp1eTfim
	 OK4z7qZTVgqwTaOdcDYU+MtntcvBawUr3MXVT4DLX0cIOQ6NEY0Od6sor/S2hVjcVE1a7
	 lKVaOIEBqhikgpdwwYU/8SeFB6tsH4wvMJrEihcgHA1WqdkVGTdNzQc5aQqxW+8wttwnp
	 +z5Lf7zLeZWrNzfttVlZgkE+j4JuG1rVUll3usjPF40ZXwJCBGeKMucn605EK/NuIgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798677584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Miyou0C7cC0VZpziZjlx1EPxKjRoUOC1Kj+yYx3tnWk=;
	b=zQ5BObmpVdPns6wHyD9NrjbWNM10hg1UDeijowdUjPfGmPr09XFVsSzTlRK4M7nT+9BT
	 J3DZlVcCqsBFIaM2uTDhejiblsm8+Rf61Emi+EMGUuMlOXtZOhoe0ZZgwjetnTuw/Stf9
	 TWSHVvl1FB/DVHVyqRbVwzNTbh+OzQWYQ/U+zu+aUrXFZQiJYPUrfS9p3ROH6nRREswgc
	 hV0+pCUGZNwveN0O6s4zd6u5M57Xl49/ZEbBWP/qArVf+gBGnFF6KPlajsIVngoNxDQhd
	 7/elX1eCIGfEu9RqUTCl2C5+yRKZUhsvFu9P40sAleAifQep6vDWO1rmGEElwg5cFzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cbT728MR;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E5C2606A31F
	for <fstests@vger.kernel.org>; Thu, 31 Dec 2026 00:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E5C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cbT728MR
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so3672392f8f.2
        for <fstests@vger.kernel.org>; Wed, 30 Dec 2026 16:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798677583; x=1799282383; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Miyou0C7cC0VZpziZjlx1EPxKjRoUOC1Kj+yYx3tnWk=;
        b=cbT728MRHUGdpOq7KkVKjE86owI5wchxX8q9HLEmO0/Ll8321efdqxIMCVcxG/QrGK
         VYAk92izbWFr5tw7FK+y3kWVcEV4m3g9aF2fscvZ0EKPPpnZ8sSLTggOp8m1MXEH5QP6
         4UY3/ONBkG47zY0B7h+GX+AiKIdr/1qEQZYtfi2eZoRCNxE88FMJc+LhZgOAnYpN5mbJ
         K+Ko6s7PwZhn+v5SnbQuSSqiJchaY42dUvx52cVrD+g9psIOICGLt59D3DW25eFtgloy
         vJDN7RYGX/ivpHIiN+yFPfaJK1sOODQ4KtqR39VtE6+6WRUgmxU3kcAv1/Ghxqprqk2p
         Oxsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798677583; x=1799282383;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Miyou0C7cC0VZpziZjlx1EPxKjRoUOC1Kj+yYx3tnWk=;
        b=EWBOQxcSUqkisPN/ku0KTgMHJRurokHaQ9uGdkEI/uiM8RM1suQdhW1eeITPKcqIOB
         2Mm6jFhN/09f5p+HPhlYXXIeq+2EKBiVjLK8ZffN9MWxugwjDWMiB6hvXK6G+BWsT2Im
         LsLBQSK5ZfOjO73Ptu7n3TKBUy8OIKuyaNAVqMr/fj8E5yYk5dQqlDkADoqt+x/riRgn
         4cFMrd+fniyD0qGrjF8DS1bOu+qH6aGeTWf3lDd5bO5JpHhKaBiaOE4YPXs6osIjOzi7
         9s+X+cj7ldfxWKgWaBJ5bd7PkLoo0jGSEoawAt+PPYQhUJQnoKgeHRl/a6vU9LSBQ/Vm
         S+gw==
X-Gm-Message-State: AB4q+uEEzIl1mYf/mfuo7AwRVJMfJIOFtaicyjbO883V/rLbwKe3mHWe
	3Cs9X1ujYzVsf+ctZOMEv6pPHneKpKuIwgyQ1eSZC8yqzHQsc4ylj2rH
X-Gm-Gg: AZFdTZe98VGf6uHAvdO1ywk4oadLtPZYAY8h9OIeIMRv2FPUG1dAACv4GTpv+asjxvN
	tvfruuj1NYc3NlVDWii5leLsH+LlX7+r+I9eT+PUmgzEKOaI9cd4KE6jWKkf59I4Lw48xbyfEgi
	YkhQF8ccILMxErmHZotYtNtngfY6tY4wnBstvYiN1pibPFfDVPhYk8Tz2BxY+Ob6mOWb8lLyZiy
	o2Ss5N3QrYRuo/D0ItzBpv/xHk4hKC8GNFezUk77eeKMlorNsQhxYpGEQ/BTBcF1/cKcnA2lbIB
	qtBnuLNoG+RSTapRhtGAu06ZmUmPvYjj4PrDfWE27NNaHRQLkMErqCrur0Kl95UQqnDluWS+ej4
	RGN+FYnyfeDfPUbJRDrwi35e9D5RoSvN6CWCwMl+wJ5lAmxRKvrsCLAax3ioj2dcn+gGqtt33bL
	BTSNYpDY/B7o4ggVVJyiKidCBfeQFyUQvLej7ty+zkfmZmgRzYi+NuMW8zsFZKwgmdPqDogknke
	qCkjKMP+kt8+BRlWSwA6aUKUKvGSxkGJZN/RUs2jqhXRNMe5GQwfpvP/sBZcNvjHPxAVeyBx1Lz
	04MNJSqeDksuYkgqGzUkAhk4DiLOizb/3z6fVKqzevgtwA==
X-Received: by 2002:a05:6000:1789:b0:4ef:a68a:49fb with SMTP id ffacd0b85a97d-4effe8b8cc1mr44306591f8f.36.1798677582595;
        Wed, 30 Dec 2026 16:39:42 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm75033712f8f.44.2026.12.30.16.39.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:39:42 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Zorro Lang <zlang@kernel.org>
Cc: fstests@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v2] generic: test changing inode attrs on verity-enabled files
Date: Thu, 31 Dec 2026 01:39:25 +0100
Message-ID: <20261231003925.910827-1-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Changing attributes like nodump with chattr or equivalent APIs should
work also on files that have verity enabled.

Test this as it currently works on ext4 and f2fs but not on btrfs.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
The btrfs fix will be in a separate patch, please renumber the test as
needed as this is the numbering from my other file_attr[1] tests.

Thanks,
koraynilay

v2 changes[2]:
- add _require_chattr d
- add _filter_scratch before grep to avoid problems if $SCRATCH_MNT has
  "Verity" or "No_Dump"

[1]: https://github.com/koraynilay/xfstests/commits/patches-in-queue/
[2]: https://lore.kernel.org/fstests/20261230191002.GE2498@sol/

 tests/generic/839     | 48 +++++++++++++++++++++++++++++++++++++++++++
 tests/generic/839.out |  9 ++++++++
 2 files changed, 57 insertions(+)
 create mode 100755 tests/generic/839
 create mode 100644 tests/generic/839.out

diff --git a/tests/generic/839 b/tests/generic/839
new file mode 100755
index 00000000..b47c9721
--- /dev/null
+++ b/tests/generic/839
@@ -0,0 +1,48 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 koraynilay.  All Rights Reserved.
+#
+# FS QA Test 839
+#
+# Test that nodump can be toggled on an fs-verity file without failing or
+# losing verity.
+#
+. ./common/preamble
+_begin_fstest auto quick ioctl verity
+
+_cleanup()
+{
+	cd /
+	_restore_fsverity_signatures
+	rm -f $tmp.*
+}
+
+. ./common/filter
+. ./common/verity
+
+_require_scratch_verity
+_require_command "$LSATTR_PROG" lsattr
+_require_command "$CHATTR_PROG" chattr
+_require_chattr d
+_require_xfs_io_command "chattr" "d"
+_require_file_attr
+_disable_fsverity_signatures
+
+_scratch_mkfs_verity >>$seqres.full 2>&1
+_scratch_mount
+
+file=$SCRATCH_MNT/verity_file
+_fsv_create_enable_file $file
+
+$CHATTR_PROG +d $file
+$LSATTR_PROG -l $file | _filter_scratch | grep -oE 'No_Dump|Verity'
+$CHATTR_PROG -d $file
+$LSATTR_PROG -l $file | _filter_scratch | grep -oE 'No_Dump|Verity'
+$XFS_IO_PROG -F -r -c "chattr +d" $file
+$LSATTR_PROG -l $file | _filter_scratch | grep -oE 'No_Dump|Verity'
+$XFS_IO_PROG -F -r -c "chattr -d" $file
+$LSATTR_PROG -l $file | _filter_scratch | grep -oE 'No_Dump|Verity'
+$here/src/file_attr --set --set-nodump $SCRATCH_MNT ./verity_file
+$LSATTR_PROG -l $file | _filter_scratch | grep -oE 'No_Dump|Verity'
+
+_exit 0
diff --git a/tests/generic/839.out b/tests/generic/839.out
new file mode 100644
index 00000000..6355785f
--- /dev/null
+++ b/tests/generic/839.out
@@ -0,0 +1,9 @@
+QA output created by 839
+No_Dump
+Verity
+Verity
+No_Dump
+Verity
+Verity
+No_Dump
+Verity
-- 
2.56.1

