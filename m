Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855050;
	b=rm3plQV0uhbYrRReRig9t2h1S0hm4zutzvxh51vmtP10g5SZuIuueFamOLdq70k/OB05
	 IDirxnLYPbjyW6Rn33RCBj487X5gWpH01bW82b+PBOTCR1uhWcNQ9BI49SU/XYoPqc6w5
	 3Vk1XaBEppbsVT8rMb8cVK8iNDlokTdYL8CWFziPci+RQNPDvsjMP1seq5zrUuExH9a0d
	 dqVsv/ODEnHBAJt+ispmkTFJ5JIwfj5sMclkZIuovkrHx2Eg8C4J1X9TqIROwJXTRxSok
	 Hdib5wJCbMx+CKKc04J8OGX5xV9vuZ3S+QTYFFNPhoyK9pSb9WgwUaf/tQPO3fhPsIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nQmLrO72HuTq6GAzQT4I/9BZJp5/3H6yfptEx4/bKPA=;
	b=wcRJaOdXybeiuRkKlK7wuSlEwv+rHxXKoZaUyI3KNNd/GRKlJ3yULR5/6ymlttJSFS+L
	 b/4Vnxaf4++IWGlDCeHKj54la/l26+C4/Kg9weTnMDNTTtJsuBXafEO/Q8QYD3pPssxYY
	 8tnqiwweq6RHYYnalTD0UuPXbz4eSQfcA9+SNNT0fdlqb+ehk9cDLZ59tV4Q9dxPBa+76
	 TLVlJL5AjVxUlGdZ8ERPCrGzndUOehBqUFZONUd26SAdqj83h8QEFeKDD8DKBLEhUneBP
	 10cY8JXeK8jECwqy4tDS0PT0xiT0xQaZStNoSrTqxu23hupXJnLi4p14/GcDsRleXEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1PMqlh2;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EAE606A31A
	for <fstests@vger.kernel.org>; Mon, 21 Dec 2026 12:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6EAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1PMqlh2
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso2479888f8f.2
        for <fstests@vger.kernel.org>; Mon, 21 Dec 2026 04:10:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797855048; x=1798459848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nQmLrO72HuTq6GAzQT4I/9BZJp5/3H6yfptEx4/bKPA=;
        b=P1PMqlh2RuTj7riJywub+GG4n8rg6xt1OAZpgfSWxcrY43bXlBd5usFNSfvTnMJr69
         dYIdUoA3U38SfZ6MfhcqYoz/XWcoasqI3+NcdV59yeM60LLcgrkXDnAer3vNtotIjQmZ
         JVW3J3n0ooz2TnoUTe/y+g8+crq0KLAi0cYPqLjtOjyKej3TsU0Q+uEJ7cAQcrk89/5m
         OJn/uhINHV7qwhT0oLZBIy6oFuKcgYVnigSyqoXwhZfcJlBHQ4R/1lGxmvMT30SQM2iz
         zTVOVMEXtw57JnUhhHIZZ5k7QxTbsDDEoWhEowY4onTW2D/Mp4m0VUk7hZEXfLHKb0wA
         cLhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855048; x=1798459848;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nQmLrO72HuTq6GAzQT4I/9BZJp5/3H6yfptEx4/bKPA=;
        b=ff1j4XL3rQuBIQM32nSIeJnVDFPKAq91GqEx4XjRI7xipUe3E8ctWcu4rRxbiiClzq
         bo1SxhPV5AnrMCUxuMK8EYiZ4QZWOanpNAHGv2sJ/u4b07tEMasf15il7GpFJ0mcaEq6
         LqrDZ7dUC/V9WWxsYAxeEktSG0nIWh/z3J2TKGRv3pJ5C/dW3VTXp4/bAmmkUsNzQzWu
         6vuzNtRqVeFB7fAIcr8NLJsxcGzCC0p/Vq2lhnlxsMYl0QImmt+TomlIYKdJGt8ePuKf
         kxYjrDwPZWvpENyKTonT1ZdkDuySF2mIPet3+JdRNPXe7H/CLCAcvyPJAViVqT94/fYo
         L7IQ==
X-Gm-Message-State: AB4q+uEc1oihee8qqkZa3Rsfq17GKDTWkqevOWPs9DNAx3foih4vOgjE
	lpG4d8rH/HOGNnSGMysKEtiNa4Xu1e8Jz9+3Yo68+uOEzHMvROovemmWj53eCw==
X-Gm-Gg: AZFdTZc5pDg/kx451mSf/mnMd0radOPf6mvhfeE3qlE3wymefhVdbDt0NzcSuD1uQVE
	Wnma9V3dS1eDpG7r326zO+//6LEo5h9hliMSAy1KVn+rqWksQCGBr+HyRQCZ1DzrL2jC8XPteTx
	3RQH/8CmEnAfrhAh/2TmiTM00NAu3OhhqDuonND/Z18A3Ucz8fmXsCcli7cw40M3bdCNBxZi0Dm
	NzAp1ArT/WI+KqL7/GgyMrXnsivkP3vQfiIOJ7A2w0oG0Q53ggYgWN49ZoyCnCQbrInF5tlSnFZ
	GJUGwQ4qAumeOIrwFRWdjMVKfCQsoPNx6CZFU/rutvR+DIaTt2V1GK9ezHpe7oDGFfTtLkTsFLc
	NyLJbTc7NCu2oFIUgZIGY+whUbjlijl6D10XDktJAYj33jmnd1rZSFvGvXbMBvRCgJq1MdCW3UC
	Rxxt5SCpzuwsx29Fwg84cGwAqxKchxRJHPa7BBdr9KOeQITcwa1PPMUuQBBDgYeiA3FI2gLJfX0
	oma807dyVKTIQ9iYAh4WySMTvLbJX29MR+KkRICwGV8V94bWIzrOWex8ITkKQ+YpMKazFBe4tEU
	HEMgy13adJjunJ/1QrQ3nFFnnwknND/Bxt6Y5h12N0H6vWoTkYuFmzkrdW71lh3JdBHvuImtPr8
	m9Kn++njvDh8Hq6LDb4wIgI61rQgdpC85+w==
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr52410165e9.10.1797855048066;
        Mon, 21 Dec 2026 04:10:48 -0800 (PST)
Received: from arch-btw.tailf950c7.ts.net ([2001:861:6694:f720:d072:fc40:ecbf:7b2d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm172449535e9.1.2026.12.21.04.10.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:10:47 -0800 (PST)
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-xfs@vger.kernel.org,
	"Darrick J . Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@infradead.org>
Subject: [PATCH] xfs/633: check that rdump restores xattr values
Date: Mon, 21 Dec 2026 13:10:43 +0100
Message-ID: <20261221121043.219794-1-moha.bekh.pro@gmail.com>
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

xfs/633 rdumps ATTR.FMT_EXTENTS_REMOTE3K and ATTR.FMT_EXTENTS_REMOTE4K,
whose xattr values live in remote value blocks, but it only compares
stat output and file data.  It therefore did not notice that xfs_db
rdump restored every remote xattr value as zeroes.

Record the user, trusted and security xattrs of the populated
filesystem and compare them with what rdump restored.  ACLs and
security.selinux are left out because they depend on the destination
filesystem, and special files are skipped because rdump does not copy
their xattrs.

Without the xfsprogs fix below, the two remote values come back as
NUL bytes and the test fails; with it, the test passes.

Link: https://lore.kernel.org/linux-xfs/20261218140217.1182904-1-moha.bekh.pro@gmail.com/
Signed-off-by: Mohamed Bekheira <moha.bekh.pro@gmail.com>
---
 tests/xfs/633 | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/tests/xfs/633 b/tests/xfs/633
index a389b51..ece80a7 100755
--- a/tests/xfs/633
+++ b/tests/xfs/633
@@ -23,12 +23,14 @@ _register_cleanup "_cleanup" BUS
 . ./common/filter
 . ./common/populate
 . ./common/fuzzy
+. ./common/attr
 
 _require_xfs_db_command "rdump"
 _require_test
 _require_scratch
 _require_scrub
 _require_populate_commands
+_require_attrs user trusted security
 
 make_md5()
 {
@@ -91,6 +93,24 @@ cmp_stat_dir()
 	diff -u $tmp.stat.dir.$1 $tmp.stat.dir.$2
 }
 
+make_xattrs()
+{
+	# Dump every user, trusted and security xattr value in hex.  ACLs are
+	# left out because rdump may not be able to restore them on the target
+	# filesystem, and security.selinux labels depend on the destination.
+	# rdump does not copy xattrs of special files, so only look at regular
+	# files and directories.
+	(cd $1 ; find . \( -type f -o -type d \) -print0 | sort -z |
+		xargs -0 $GETFATTR_PROG -h -d -e hex \
+			-m '^(user|trusted|security)\.' 2>/dev/null |
+		grep -v '^security\.selinux=') > $tmp.xattr.$2
+}
+
+cmp_xattrs()
+{
+	diff -u $tmp.xattr.$1 $tmp.xattr.$2
+}
+
 FILES=(
 	"/S_IFDIR.FMT_INLINE"
 	"/S_IFBLK"
@@ -119,6 +139,7 @@ make_stat $SCRATCH_MNT before
 make_md5 $SCRATCH_MNT before
 make_stat_files $SCRATCH_MNT before
 make_stat_dir $SCRATCH_MNT/$DIR before
+make_xattrs $SCRATCH_MNT before
 _scratch_unmount
 
 echo "Recover filesystem"
@@ -136,6 +157,8 @@ echo "Check file contents"
 make_stat $dumpdir1 after
 cmp_stat before after
 cmp_md5 $dumpdir1 before
+make_xattrs $dumpdir1 after
+cmp_xattrs before after
 
 echo "Check selected files contents"
 make_stat_files $dumpdir2 after
-- 
2.56.1

