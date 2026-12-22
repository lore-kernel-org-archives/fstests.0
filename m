Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935092;
	b=4dw/GpKvOtUmksKpRPF0fUciI0S5M7bXFdTfQfBsA7e5DLnmIhK9DqJdSrwSFnbX0m4r
	 IE5MBGz3wZcAIzBxAoFkm0bFqJ3Fk6vVtFRAWRe7C5AVhgPDyv7LrbPveyFJPwkcJVMhs
	 5rhnn2yFpHNvXohPprEBdgSRtq+79gJchoWNIgH0c2MTHTJyF6Emw8xjrzSrGJYOfHN4H
	 YCVedq99o3wvuT/kWJAi7dgK5yyq0Gbz0YCfch4V8ZRAcwmd5yUnfgsgVPRZSMCN8G+ck
	 gKuMbu+nXUIIpjhvdFLUs5q/lqO5mKYOadbX6eOQ1hGsI8+izOt0Bbb3EMfjIhXl7Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cYlhbMhdSWpYlEpMbqHjfr5bQxuQiprBR2aafsl5bO0=;
	b=MUcykVdvTYh+xcyMRiTbYOkzJan/aPfTKVl5ISVmLmLmwZSYJj10SjOZT27I3VSj63qx
	 fYiU8/gG90xKyR7x3jwoPV/A6gVAzA7RBCkgQNfdg3zxnttI2YzMn5U6v2oJjLseGl9HX
	 w6zJN9qXm2mFyLg/taPTCekzb4ykZzLjHSVvwByzlXoEgoQTi1AIS6ZrFK36fqV1ArZEk
	 X30vd/LyRvrk9up4Ts63NsuruoPf8qOrKWdvQT40fRc7DwthI2aZQM1EGHq0OLV8MhvuJ
	 LeT5QiCNiBpuYlko5AGY9k7ZqBiNk+ANUN2hCFPNaCotEruJHKRTX/xqna0I9botHsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=C9gVg52r;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0850606A33A
	for <fstests@vger.kernel.org>; Tue, 22 Dec 2026 10:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0850606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=C9gVg52r
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so6602455e9.1
        for <fstests@vger.kernel.org>; Tue, 22 Dec 2026 02:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797935090; x=1798539890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cYlhbMhdSWpYlEpMbqHjfr5bQxuQiprBR2aafsl5bO0=;
        b=C9gVg52rCy8KZPbqQUWFPT85Gkzm+0s+ZoIrNqlEEq3/fbykJ/ZSc4ZQXXUu9zKDgl
         AfW43LTvkG1iGV15+cHOZ2nXLfw6wSTUY/NcHyCPlgTs2t6JFG65WgeUuimUNhGz4ncP
         TKBZyUDD19xAeCFt5VKNfvsuKXPYHYd4dd2pwEqZTmyOxZXtuAU4hivyndviuma5Xm9A
         3U3Tk7xOSIOpa+MfxVD4/czyufT7QL5f7zxYdAt95ZXkENjBF/qzm8diO3DK6jn94azW
         /yYsblJh4AFFN18h406hcMqwDF4WjkFunLjM29gMTG8XIHRs8h6xkXx4dTAepotWqst4
         0dmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935090; x=1798539890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cYlhbMhdSWpYlEpMbqHjfr5bQxuQiprBR2aafsl5bO0=;
        b=zWSQBt3eLp0mcSneAq2bCmg9FUCFOCg0OKSl1WAeXAsNWmn8ffN1RuyWFuuzCROzZD
         NPiI1sZAR9Dk6448jzZXKi/ulWVoO+UXOMzS3Vd0k5gtQuVhZktkB8IUQV4MVrNeWDFf
         rUUqhH9qZu/iZ0ZzeoFqMsQ3OohoC7RRPjIPpnUI/C+uVPlgAtYc4ZfEUkTb5PVgL7XJ
         ub0BEcPMs7mZnrcgJYVFOop+JHYXm1FdEbxLg+hZY0gTm8/2XvBbIX22HNFwPqj/bteS
         sRDo8KJZCGstzp15Cv5HqymV8z6n3/EHtLjcxaxjKKXSGxsLkhOtD0BY57Qhf4B/EBjX
         tafQ==
X-Forwarded-Encrypted: i=1; AL+hErH6kw3FnQRzyOsVQOZ39czJZ08Uq7rmBZ05uD0vreP9aII+kPGxKzv1+GoBbkeHn/k6HClFQHQO@vger.kernel.org
X-Gm-Message-State: AB4q+uFYqvtWJEqSgBcY5DI8AUjO8PjL8FeArPmcVfArAszX04uzcMN9
	dEpbxpGeq0moQiuStuaKV6gpT1uvsC6jGWUJp14eY7VjkRM5qNAJHa8KvWWXAPMHF+U=
X-Gm-Gg: AZFdTZd44knQHqwZ86HihMF0cO2EX8yN+xC4aGPINfzsSmGA/GSv5YazRccUoC9aGEq
	0QIFVhQoh7zWk1vjicvWwhgCouelidqk1Hi+g45Y1S3KW/1N44MI0Ys8wgo/M4PD7vOAqW7ltEw
	JprfbwTnR+4GJs/FztZ41NN1jZZN/Twg9eb09dbR/ZkJok66ACUcjpz04/H/OT7nyX76rpTyAET
	Yky33JvQn+pSZkAMBAiDla6lNxv/NkO+r11Umc1HgKzqC+75NOBbJqb29BuUzymhXE6GaX45Hnu
	VFkVsPQ2y+uOplgi/1rOIJ0sUSr6OaIhwZN+vOx6uy8bb7B7uewgcKmCnOkOH8LUwBthHaurOKa
	sJX2MsOmQ8TtoBkUQlUx+5tH8N1SjnApOmukp4cLotW6I4BcW0a0HfjoediJvAzc4+tlcXrumbR
	SE8PykhZCb5Bah1MFwM+QiDQx6g6nwUMrqdBitSzAykietkDuScIvSJ4bqrr3dXaTDWimCDgrSD
	/VpFLSGFvhjWv8LVqH5oA5FT7fODnsMvb7mvV9EDlmjS/QBz+64Np5sP81pMqpYIRwoKgexXGmu
	NoeRMDpVQJhrizCcLO0IzGvGUv68zEuhTwX3znJ3qZCJM9K07g==
X-Received: by 2002:a05:600c:8b17:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bdcf88fadamr26955325e9.4.1797935089991;
        Tue, 22 Dec 2026 02:24:49 -0800 (PST)
Received: from localhost ([176.114.240.8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm207650795e9.8.2026.12.22.02.24.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:24:49 -0800 (PST)
From: Avinesh Kumar <avinesh.kumar@suse.com>
To: hch@lst.de
Cc: avinesh.kumar@suse.com,
	djwong@kernel.org,
	fstests@vger.kernel.org,
	zlang@kernel.org
Subject: [PATCH v2] generic/804: look up the last sector instead of calculating it
Date: Tue, 22 Dec 2026 11:24:49 +0100
Message-ID: <20261222102449.259737-1-avinesh.kumar@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222081005.GA11708@lst.de>
References: <20261222081005.GA11708@lst.de>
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

From: Avinesh Kumar <avinesh.kumar@suse.com>

The test corrupts either the first or the last sector of a 128 block
file and expects the following read to fail with EILSEQ. For the last
sector it took the start of the first extent and added the file size,
which is only correct if the file is a single physically contiguous
extent.

That is not guaranteed. On ext4 with 1k blocks, which is what mkfs
picks for the 256M scsi_debug device, mballoc can split the file into
several extents, and a later extent can sit at a lower disk address than
an earlier one:

    # xfs_io -f -d -c "pwrite 0 128k" -c fsync -c fiemap /mnt/t
        0: [0..31]: 18434..18465
        1: [32..255]: 17954..18177

The computed sector (18434 + 255) is then outside the file, so the read
never touches the corrupted sector and succeeds, and the test fails:

    generic/804 - output mismatch (see results//generic/804.out.bad)
        --- tests/generic/804.out
        +++ results//generic/804.out.bad
        @@ -6,16 +6,21 @@
         Testing DIF type 1 bit errors (2) in last sector
        -pread: Invalid or incomplete multibyte or wide character
        +read 131072/131072 bytes at offset 0
        +128 KiB, 32 ops; 0.0018 sec (67.641 MiB/sec and 17316.0173 ops/sec)
        ...

XFS splits the file as well (4k blocks, 512k file):

    0: [0..23]: 104..127
    1: [24..1023]: 192..1191

but there the computed sector (104 + 1023 = 1127) still lies inside the
file, 64 sectors short of the last one (1191). The read fails as
expected, so the test passes while corrupting a sector short of the
last one.

Look up the sector of the first and of the last block with
_get_file_extent_sector instead of deriving the latter from the former.
Also log the extent list to $seqres.full to make such layouts visible,
fail on a hole result (the old -z check could never trigger) and drop
the unset $test_name from the _fail message.

Fixes: cde58dc40cd1 ("generic: test corruption detection using T10 protection information")
Signed-off-by: Avinesh Kumar <avinesh.kumar@suse.com>
---
 tests/generic/804 | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/tests/generic/804 b/tests/generic/804
index a98e6568..f699d034 100755
--- a/tests/generic/804
+++ b/tests/generic/804
@@ -80,10 +80,24 @@ test_dif()
 		-c fsync \
 		$testfile >> $seqres.full 2>&1
 
-	local phys_sector=$(_get_file_extent_sector $testfile 0)
-	if [ -z "$phys_sector" ]; then
-		_fail "$test_name: failed to get physical block offset via fiemap"
+	$XFS_IO_PROG -c fiemap $testfile >> $seqres.full
+
+	# The file can be split into extents that are neither contiguous nor in
+	# disk order, so look up the block to corrupt directly instead of
+	# deriving it from the first extent. FIEMAP maps whole blocks, so for
+	# the last sector look up the last block and add the remaining sectors.
+	local offset=0
+	local sector_adjust=0
+	if [ "$last" -eq 1 ]; then
+		offset=$((127 * blksz))
+		sector_adjust=$((blksz / 512 - 1))
+	fi
+
+	local phys_sector=$(_get_file_extent_sector $testfile $offset)
+	if [ "$phys_sector" = "hole" ]; then
+		_fail "failed to get physical block offset via fiemap"
 	fi
+	phys_sector=$((phys_sector + sector_adjust))
 
 	local dev=$(_short_dev $SCSI_DEBUG_DEV)
 	local debugfs_dir=$(ls /sys/block/$dev/device/scsi_device/)
@@ -93,11 +107,6 @@ test_dif()
 		_notrun "scsi_debug corruption injection not supported"
 	fi
 
-	if [ "$last" -eq 1 ]; then
-		echo "adding to $phys_sector" >> $seqres.full
-		phys_sector=$((phys_sector + (128 * blksz / 512) - 1))
-	fi
-
 	echo "lba=$phys_sector,num=1,bit_errors=$bit_errors,reftag_adjust=$reftag_adjust" \
 		 > $debugfs_file
 
-- 
2.56.1

