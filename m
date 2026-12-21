Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880963;
	b=y6eh1Ow9wVdj+DeY8NlMmL/WENvY7BCDzUV0yQs1R7Jhr0XygbxuZGiRC6ZoDMxbwSan
	 Zlt7y08iQcamWJleUIWYy2MddkkUOqsRYO05QmvxDPGGKXizS0ZchGX5BeXv+F6Fnhe2D
	 zS4g7u8kW0gielPXgReK6lXYELMJnyQD/zhImkJO+tItWHr7QzQcNK3Jy/vs/ki0rFLff
	 3ZG5VncZwRM9StvRdPQ3OSaLNXNdvL6pvGwwP04qGZFZSsLklT90Qbh125rbdhSeRHaB4
	 qHB1K7LJeotciMNYZvtAN4rgrbmGj6e0Q3qnRmTO/f1Im0kb/2ZotX16vtH7qqAIdAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7wVY4ljGy+XLaywPmr/Jkkr7SQTWJM9NElPhYkGQdOM=;
	b=tBNTyFD270kEm7I/FyiN+veOO8FL8Y9IXXePfGKz55R81hlgAHbLYOQYu+GaAQczgs1k
	 rnoK+pTrRZ5ynbZ1M9eXi1g7sVAg+wRDWEoCMooelaCWvrxBkNfUuWLiy6Aw3vzmyjr30
	 RQMrp9KPp8k8p+T9Icn46eh2KRHJ8/md5hmQjpI+rZDYz7qF8XntofWlT38etbIAZ8TpW
	 f8Wy561QOC1GGa1MEXEQ8G7eAVBgnlpF32OPnFXV7yDhGx5XjuEZXuPIzoRfMvJ7DQ62h
	 9kSLrIEmDqZGnRC3vLYt2sV/P24gpTV/ProCOidQrhIe2Et1lGfYv2OYtrrHpT59XQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BKCNQXbk;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE84606A31A
	for <fstests@vger.kernel.org>; Mon, 21 Dec 2026 19:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE84606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BKCNQXbk
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso1096712f8f.0
        for <fstests@vger.kernel.org>; Mon, 21 Dec 2026 11:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797880961; x=1798485761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7wVY4ljGy+XLaywPmr/Jkkr7SQTWJM9NElPhYkGQdOM=;
        b=BKCNQXbkq+bbw3hSqU/DpB75DqbW/it+yuKs0QdHk3s9FpAZJ4e8sV0bdHAXZ1vXqz
         OHxTmzbU9h8O6NcJokYstFKG6PcUnNKywvgeYcoJUFQWdIYMiiaEr+viCaeTG987ffkq
         5ApnLidvCfuQxy6Pbn1Q0RgIOSTAFD4RVEEtrA7+5TJrDGnoA401pGbPVlkXH+AqhkcI
         nZdlM+0gQ2rOf0svQIYsmeegD5MVv5yyiduCHolQH2cZXMyDPAsCmj+n5JfpZ4kCfq0U
         yoX0wI5U6nzd2N2jmHdsYqbyoNqkerm/8qhWR23LkfTkjdhKx+bm2f5bMma/MhcyGEBv
         7WEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797880961; x=1798485761;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wVY4ljGy+XLaywPmr/Jkkr7SQTWJM9NElPhYkGQdOM=;
        b=AdPp6pjWOzrbuC+n8dI70eMzUDImFpL2EVtrMY5PhrpAq+bjbs+q2PX9Z6UJAieBnG
         trt2JXkNelecjEVcP6wDsP5iEeQ4B/a+yEzgUAoyW41Jd1/N/J12aO+hcmjO8gPXMJ3z
         jBvtOCh8ICNy3A+Jda7SJblNcdWbLfpWgZmJcmz9vIUpiJ8bmuTntxnAe4TA2KYr4rkM
         m9rxyxdMfzjv6jbygiRvx9RVpkwbE4HN/dvuxLhB9AYRd2OSWN4fL57eGxPTBXo43oxz
         mWVxyXRRH/KUbcevmGWwtOc/sVhJA8TsLrDILRlHn8CByiMrtUZdrMMfIc7TzKlrNkqE
         JOuQ==
X-Gm-Message-State: AB4q+uFXeK16hadCZZUUMa+mNkZhq/Q5nR4qb4NuSGwEA/4E8u6eql0x
	j5suSDXe9ySeS1jjfEwy+xx5/Ruju+KmyYvAejW1eueKWFfSAO+tCNBu2R+D1u7tMoBIax9Jx1t
	sA4gHrUI=
X-Gm-Gg: AZFdTZda00GU6FmZDPTZi4MeCWQuqbTdVj96SuVtsrPx0YOm1riG2xlkj86ZCGy5wPb
	HV2YpxHB0GKRQKLcFHzbaydb329tWPTLZ4wW4WxiB9vG+2hzcmvw1z4BHnw4e3cBNmtoDUt9V9K
	30WPcIgciokjJiptk0/HYEi9YIQPG568ZbU1q46rlWXe7M/RwIs6dwPlByKsY4dGrIyrDuIlP1R
	vQNWdiySyMitSIeXLpFSiRi9svN4lkaANvQ8ARyP60kQpiZikcV+WKw9HPLc07Tu2uhz/o1pl1/
	IT3XKz/Wd5lJ5MU51vds3mgaRWGivESJ9DoyiavhFQmt14sEH7bYAPK/s2HZlAomi3k991bDqIJ
	IPIB0jS0D20CMZl3EHBkUESePAZkkyclchChM8vwnFsi6JPFXbeBqrw0MolpY/PxYrljz1vdxCR
	UFPAfn6oSsZR839onYbiD0+NMkNgxujbxRo+mN2a6OCFkA/3s/fXvJDJ6FAt5HutY1OU0CiUt8Y
	LonLKVje8K321WMe/25vm+sUqVKxd62QqfOp3i1LtPLbHC31WABi9WOcuJCGXa/cE3FBN/bgOVm
	X5gWbrTOgG66jZl294hgX67h+cky25dHPDTkPwcsX9SI7lUf5Q==
X-Received: by 2002:a05:6000:4549:b0:4ef:e174:88e2 with SMTP id ffacd0b85a97d-4efe1748b43mr3771520f8f.23.1797880961091;
        Mon, 21 Dec 2026 11:22:41 -0800 (PST)
Received: from localhost ([176.114.240.8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9af26cfsm874813f8f.14.2026.12.21.11.22.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:22:40 -0800 (PST)
From: Avinesh Kumar <avinesh.kumar@suse.com>
To: fstests@vger.kernel.org
Cc: hch@lst.de,
	zlang@kernel.org,
	djwong@kernel.org
Subject: [PATCH] generic/804: find the last sector from the last extent
Date: Mon, 21 Dec 2026 20:22:40 +0100
Message-ID: <20261221192240.197618-1-avinesh.kumar@suse.com>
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

XFS splits the file as well, but there the computed sector still lies
inside the file, so the test passes while corrupting a sector short of
the last one.

XFS splits the file as well (4k blocks, 512k file):

    0: [0..23]: 104..127
    1: [24..1023]: 192..1191

but there the computed sector (104 + 1023 = 1127) still lies inside the
file, 64 sectors short of the last one (1191).  The read fails as
expected, so the test passes while corrupting a sector short of the
last one.

FIEMAP reports extents in logical order, so take the start of the first
extent for the first sector and the end of the last extent for the last
sector instead of calculating it. Also log the extent list to
$seqres.full to make such layouts visible, and drop the unset $test_name
from the _fail message.

Fixes: cde58dc40cd1 ("generic: test corruption detection using T10 protection information")
Signed-off-by: Avinesh Kumar <avinesh.kumar@suse.com>
---
 tests/generic/804 | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/tests/generic/804 b/tests/generic/804
index a98e6568..d3cf0585 100755
--- a/tests/generic/804
+++ b/tests/generic/804
@@ -80,9 +80,21 @@ test_dif()
 		-c fsync \
 		$testfile >> $seqres.full 2>&1
 
-	local phys_sector=$(_get_file_extent_sector $testfile 0)
+	# Extents are listed in logical order and need not be physically
+	# contiguous or physically ordered (e.g. ext4 mballoc), so the last
+	# sector can't be derived from the first extent.  Use the start of the
+	# first extent or the end of the last extent instead.
+	local fiemap=$($XFS_IO_PROG -c fiemap $testfile | tee -a $seqres.full | \
+		       _filter_xfs_io_fiemap)
+
+	local phys_sector
+	if [ "$last" -eq 1 ]; then
+		phys_sector=$(echo "$fiemap" | tail -n1 | $AWK_PROG '{print $4}')
+	else
+		phys_sector=$(echo "$fiemap" | head -n1 | $AWK_PROG '{print $3}')
+	fi
 	if [ -z "$phys_sector" ]; then
-		_fail "$test_name: failed to get physical block offset via fiemap"
+		_fail "failed to get physical block offset via fiemap"
 	fi
 
 	local dev=$(_short_dev $SCSI_DEBUG_DEV)
@@ -93,11 +105,6 @@ test_dif()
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

