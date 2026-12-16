Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418490;
	b=zTF81p71n58n1kOl0iiDoTSNcsv79WkxO0hSJCo3rObooJ5EyI4WfagH+7QqNQR3AbNp
	 Mppx3hSEr2IYLDBNF3c3qKMkDJb2xL34mrUaT6eSxhXdp+ObwTePSslIsMY9WUPGdjZTN
	 ZMGvHxknaWI5NZoUTxPtBZIufE0emrVtCg7PoSauulQVexQZwXf+/uLjf06VKPJCq9GhA
	 pfRnL7AMq3+DbnAYevXMDUSvWmbl4r6iEkuWTFo+fbXIiVaCK7vc0uZG7CCGe9XtajhKT
	 hGF2aIPXV2Kawtp7gsCACBV2V7QNUZLeqsAzFK3mkHXc0tF3K7RpWf3NM7OsgR53Edg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I36iAQbdTu2EEgoHHNnoOGOMD6BHnhXupK6Cnxr14QI=;
	b=31N2xhTYEfMNahubwxAqgGsGb/fsvBinrNJjVxI0V04NsKfokbzHHkjK8hiN/etFvSiT
	 KVsziL8+epXkLM2qLE20llnf+se+ZrgIjNC97JqJyMbYe/dNgl+zMmhLW7QbPID4n8ae+
	 FnTk9tcfhWm8ArKo+Q02vq5b6qSAtIpbOJj1M+WUK5aIPu2ycYKYjRMTWwHw3Cnnyu+vf
	 c5RPWr/ARZON9TTap/gftfyUkIVtK1IkFTcRADiPLXSiK1ESiLPXbKcXpy0Goe2BL2mgH
	 l2Ag5R3HvHjUBM2Odm6xlh6ygxGmrN6E5j64/NhlZ07XICIlgrN1I1pJqMMw57SFXyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bSi4zITi;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82553606A69E
	for <fstests@vger.kernel.org>; Wed, 16 Dec 2026 10:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82553606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bSi4zITi
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso839601b3a.3
        for <fstests@vger.kernel.org>; Wed, 16 Dec 2026 02:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418488; x=1798023288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I36iAQbdTu2EEgoHHNnoOGOMD6BHnhXupK6Cnxr14QI=;
        b=bSi4zITi7NWkiQedWca12tNdeaDXRjn3Ttq52Z1OiwoUPXkIon4w2YlgPCZbmEtuLD
         Vj4R9ZxgIazHUW/3Te4iMpuYHI8BUMXXsYVd5VGgJlUX+O4oHC+f4D95UuvPRtPgcRAo
         SQAy8LYBHHslC7rP/xn11xeYFLUD6fcIlLnaw8NZzOcsTlGCe3ArD9j0upIJSHSBDrLa
         iI3guwPQXNVHM8TCMTpfOQfD1rRiEHgs2xQYzA0pB2eLrIVPWmCp//rOx2xUAk4euVsf
         cxS/HIZbsCdaxze/xOsYtzRUa/Rxr+GGtW0wmoZfhyhnY6ye3jLJZVRs2CXvlPnmp+CW
         7OCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418488; x=1798023288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I36iAQbdTu2EEgoHHNnoOGOMD6BHnhXupK6Cnxr14QI=;
        b=ko56uCnV7SnSSrd6682FdbNZYqmocpkBy3usoX06jwvEMVxPSOWiTspNY5OqjlDNBj
         T6j68/Qgireo4yrrB6UxcTOA8CywP+nxYC1ykzGHYfD8JHvJozRMZGMSm3njG2vHS8E8
         TQF/A0IQR9BlZTC5yaBKvApOE2g7OzFVSA8deXor1ldWbBn9mKeYY0g/8sbrlJNxlFbU
         HAovTDa59BsftPPPtRwEz7vEiulm5q9ozVR3YzNnUKNoTgAg/E772DyVukfYHd8fkg63
         N/sTpCJhC8MGDjSpurD5VQDSiyF9EPsMZRDuCTn6mUlatT6VcnTp3kM/8i44Qj8spfG/
         il0g==
X-Gm-Message-State: AB4q+uESxPWTtIx7hlWeKzhM/PzHPHs9JMB9t2Be3crktaTfmSFUhR31
	46BxvLyuXLSBL4Tp2JpHgpzApgDaBbT75kzLb7Uk1q7Lltm2frOHh0AceCaYKtjJXgY5yk0/BRQ
	2thcCUIgUyQ==
X-Gm-Gg: AZFdTZcMg7U19GMUA4+l0CdD6UfrkZqFSkQ940kuZe8pVKa/OZs2cl4ejSlC8EiPMvb
	2NBlg3tVSWCgQscqzzxRNIhomfE21c7zwfFJk734neYZOeGZmOHw5YYV6P9KX8gCx505gFNih80
	k2ssYYcvrjzOBEjixKtS28T4pjOaKnNovGu/W6ZaSJNqE5I7TZlcxE9chrlu2tSXej+xssdLa+g
	Np0kinnaZxX7AnQDiPS390vee+b3t/wMinvTMOvIC1JeWYMXXjCQXBLxyi18+ECOe9/5jfJ7q8t
	OxdXhY4ngipm3Wi5Q32+tixb05xqqLN4k+fx4wzzEPsMU02FNQh4hKt4obTEL4soyFWfIP8HPUs
	SoKAc3egYIX6vaN6fJQVT5zhligZEDRalMBvwO88vd7IKaqWps+BskDH6eW8akX+/H5EuK9+wpE
	ZUuvT/ISW5xe9g+qdHATvyIsttHw4MOEuJF+XGVjOoVd1fTLrjLCOSO49njinq/2xri+OmPam2R
	yTnynq8bhEdecofmNNEBSs18DPs48tFU+HCb7Xr9H2u7pj08pEe/w7LjVDEZR0XFyCJa8ZpXB5t
	yChur1en3LLcHWAS2mYdbzPHiH/+VClN1j0p3zZ13wQOaNNcHENNXdZdExaQ6zZ+iFgd7v+H8dX
	06k/Eod4y3VrCG1c=
X-Received: by 2002:a05:6a00:4309:b0:8e2:75e1:47a0 with SMTP id d2e1a72fcca58-8f08d1eaddamr1388182b3a.40.1797418487805;
        Wed, 16 Dec 2026 02:54:47 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm4761873b3a.53.2026.12.16.02.54.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:54:47 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: fstests@vger.kernel.org
Cc: Zorro Lang <zlang@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	David Howells <dhowells@redhat.com>
Subject: [PATCH 2/2] generic: test statx() project ID reporting
Date: Wed, 16 Dec 2026 03:52:37 -0700
Message-ID: <20261216105434.1376465-3-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105434.1376465-1-adilger@dilger.ca>
References: <20261216105434.1376465-1-adilger@dilger.ca>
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

Check that statx() returns the project ID with STATX_PROJID and the
PROJINHERIT flag as STATX_ATTR_PROJINHERIT, that new files and
directories inherit them, that the full 32-bit range works, and that
the value matches FS_IOC_FSGETXATTR before and after a remount.

The test is skipped if the kernel or filesystem does not return
STATX_PROJID.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 tests/generic/812     | 104 ++++++++++++++++++++++++++++++++++++++++++
 tests/generic/812.out |   2 +
 2 files changed, 106 insertions(+)
 create mode 100755 tests/generic/812
 create mode 100644 tests/generic/812.out

diff --git a/tests/generic/812 b/tests/generic/812
new file mode 100755
index 0000000000..9eba8c8a9a
--- /dev/null
+++ b/tests/generic/812
@@ -0,0 +1,104 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Andreas Dilger.  All Rights Reserved.
+#
+# FS QA Test No. 812
+#
+# Check that statx() returns the project ID (STATX_PROJID) and the
+# project inherit flag (STATX_ATTR_PROJINHERIT), that new files inherit
+# them from the parent directory, and that the project ID is the same as
+# the one returned by FS_IOC_FSGETXATTR, including after a remount.
+#
+. ./common/preamble
+_begin_fstest auto quick quota
+
+. ./common/quota
+
+_require_scratch
+_require_statx
+_require_test_program "stat_test"
+_require_xfs_io_command "chproj"
+_require_xfs_io_command "lsproj"
+
+STATX_ALL=0xfff
+STATX_PROJID=0x40000
+statx_mask=$((STATX_ALL | STATX_PROJID))
+
+_scratch_mkfs >> $seqres.full 2>&1
+_scratch_enable_pquota
+_scratch_mount
+
+# The new root directory has the default project ID 0.  This fails if the
+# kernel or the filesystem does not return STATX_PROJID.
+$here/src/stat_test -m $statx_mask $SCRATCH_MNT stx_projid=0 \
+	>> $seqres.full 2>&1 ||
+	_notrun "statx() does not return STATX_PROJID on $FSTYP"
+
+# Check the statx() fields of a file, and that stx_projid matches the
+# project ID returned by FS_IOC_FSGETXATTR.
+check_projid()
+{
+	local file=$1
+	local projid=$2
+	local inherit=$3
+	local fsx
+
+	$here/src/stat_test -m $statx_mask $file stx_projid=$projid \
+		attr=${inherit}projinherit || echo "$file: stat_test failed"
+
+	# xfs_io would open the target of a symlink
+	[ -L $file ] && return
+
+	fsx=$($XFS_IO_PROG -r -c "lsproj" $file)
+	[ "$fsx" = "projid = $projid" ] ||
+		echo "$file: lsproj '$fsx' != statx projid $projid"
+}
+
+check_all()
+{
+	check_projid $SCRATCH_MNT 0 -
+	check_projid $SCRATCH_MNT/dir 42 +
+	check_projid $SCRATCH_MNT/dir/file 42 -
+	check_projid $SCRATCH_MNT/dir/subdir 42 +
+	check_projid $SCRATCH_MNT/dir/subdir/file 42 -
+	check_projid $SCRATCH_MNT/dir/symlink 42 -
+	check_projid $SCRATCH_MNT/dir/other 7 -
+	check_projid $SCRATCH_MNT/dir/big 4000000000 -
+	check_projid $SCRATCH_MNT/noinherit 42 -
+	check_projid $SCRATCH_MNT/noinherit/file 0 -
+}
+
+mkdir $SCRATCH_MNT/dir
+$XFS_IO_PROG -c "chproj 42" -c "chattr +P" $SCRATCH_MNT/dir
+
+# New files and directories inherit the project ID, and directories also
+# inherit the PROJINHERIT flag.
+touch $SCRATCH_MNT/dir/file
+mkdir $SCRATCH_MNT/dir/subdir
+touch $SCRATCH_MNT/dir/subdir/file
+ln -s file $SCRATCH_MNT/dir/symlink
+
+# The project ID of a file can be changed, and uses all 32 bits.
+touch $SCRATCH_MNT/dir/other $SCRATCH_MNT/dir/big
+$XFS_IO_PROG -c "chproj 7" $SCRATCH_MNT/dir/other
+$XFS_IO_PROG -c "chproj 4000000000" $SCRATCH_MNT/dir/big
+
+# Without PROJINHERIT, new files get the default project ID.
+mkdir $SCRATCH_MNT/noinherit
+$XFS_IO_PROG -c "chproj 42" $SCRATCH_MNT/noinherit
+touch $SCRATCH_MNT/noinherit/file
+
+echo "check before remount" >> $seqres.full
+check_all
+
+echo "check after remount" >> $seqres.full
+_scratch_cycle_mount
+check_all
+
+# Clearing PROJINHERIT is reported, and the project ID is kept.
+$XFS_IO_PROG -c "chattr -P" $SCRATCH_MNT/dir
+check_projid $SCRATCH_MNT/dir 42 -
+
+echo "Silence is golden"
+status=0
+exit
diff --git a/tests/generic/812.out b/tests/generic/812.out
new file mode 100644
index 0000000000..d8dbb15dc7
--- /dev/null
+++ b/tests/generic/812.out
@@ -0,0 +1,2 @@
+QA output created by 812
+Silence is golden
-- 
2.43.0

