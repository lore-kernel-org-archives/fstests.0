Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798398702;
	b=2KLKUyVHAg45+kGWIU9d7M4PPkaVfhHq46ytkw2kvEwHs3iCcFm7a6KUnoPGm4bjdt+G
	 o2DgPTVyAnZt/lh2Y5V0uRXqznQnfQ0PKgTS10E/Cdw93Qv55t/ceN1z/TCXQu+7grXvR
	 IwbzIq5Km2LypkVZpxrhwGKNMxk9IEMw/Bda324bGSU9h0YJCcXvewyR8pMQWLMsRrdXJ
	 W5FvxpGwn6Lf5i30RjgQFVWTh5BBaz8TFwYY6mo4YHYKH3xSQbbwG4ogZ5TgBN1LZjW//
	 6C8uC3cJPuudVwNC6UBGaBQFp/p0yM/XeGhrtn8dtlgreb5aGVNgIteiNcXPbQ8XQaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798398702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=z6hanHhXKvgzB2JwdkmTtXHbuOdIspV7GwaxyFnBOfA=;
	b=ANRwmHCFexEea/smki31yilahTIOyIQPbdTc9YxBKAkJv03BFTU7LFJmqpuLIi1KmzVu
	 AHLXGMg2iNSgTxsjvHwU51o2H3FWc5d0xpVm3eav4R2j6Nd52taRVOOfQif1j1PyP6ADH
	 BOYoFL/8h493KK0RPsuW4uOADMz4Ik44sUaPN1TjQ9rvwr5K0wJ7+H+FlHt/JLwfb8gi3
	 ++rCAXsIjLuaG1qFIpe3+YePUlZebpPzvhSp5dcJF0NSzMUhFBItYrZWSPbPVMdr3tsuv
	 aVo97yoYarflxaySyg5e5rrMDDSV7ysG8zQN/gws9rby5nsm3Z+NFT9Xpl8Ce1/XCOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCVV5Oix;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11E2606A325
	for <fstests@vger.kernel.org>; Sun, 27 Dec 2026 19:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E11E2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCVV5Oix
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso46092845e9.1
        for <fstests@vger.kernel.org>; Sun, 27 Dec 2026 11:11:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798398700; x=1799003500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z6hanHhXKvgzB2JwdkmTtXHbuOdIspV7GwaxyFnBOfA=;
        b=wCVV5OixJoqXhk87TEe75eI/KZIxQHA/QB1I44XmG8W+DWzUVE/VUDkPAVRxy3jx8t
         7Mu5pSVCy3YoUSD1UCrldgoo1DF83wzuF0x9RCLteQI2lN23T8/m36Hd/FAOge6S4aOi
         JQzvZ/SM3l/BlguNH6ABK2ztBhDA9+IMCoa2tDH+L5LBglYvGkcV7KkPFNCymE7Xr7v0
         ScEbqyQTERmiRiT0VIv4Z1DwmX9QAsd6QIpqF1GOTs23VNU+2novzL2B62LKu1OFhmbp
         BmzmpVXU1GSAg26C1lipp1gcgnIvLGHaAIOiMtclsbaOM7N8qE6+j4ABkthEFAKgRH4R
         kOUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798398700; x=1799003500;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z6hanHhXKvgzB2JwdkmTtXHbuOdIspV7GwaxyFnBOfA=;
        b=pPw5aswh22ioHReiY3NT+J/5VnE8APVGqTzoebrS8qih3RkJHAzq5c6WQ0KZrujYKW
         pRVExF31135VvHyPAhorjGaN57MBDXVgcBdSb3SWzucx0tFmwWBhc73WgE4D6Iq2u+k4
         XQuaJ32TkkltpXFiHbojj9tN7a8I0FIT8nawPc/JGlSRKARmrtmOO7yYP5PwtEKIkTgf
         wMdBe9oRLx01dLoTzthJA68/YU/4Pxm5R6bRTKBi4ZBN4UfGIrhqVFnDSXomdJI94qvB
         BPOgdshNQG0SR+PggGoDJ2iLqZntO4NmEhyZQFWnsQGPMlk+ijuW4sQNee+IUbqY/hJQ
         7TkA==
X-Gm-Message-State: AB4q+uF1Fdv+N/DyEtD7LsZUmsomAg/F+ax7px/eSMTZzu5+XUDWW+Zb
	fXT+Ni0NiTG8isWqHrOSEwYx666K9B6V2+vY9qk23gO13cB6XZmplsk+EvR6zNQ9
X-Gm-Gg: AZFdTZce8NXZ+Kg953yaZ4RoG1SjS/igu8I30F3aNgLH4CysOiyQFJitkUzOaGnYpUQ
	OLxQBf9F4QcraB7WU9RWULPfw8kTzOJm+sm2YmBJKpXZ4VxPsDP3PQrpDs0Ui/YvMsXXG1MaZsp
	v3e8ZNPvSKEJmxqv/yNm4mYV5kegO/406VYh56PkoaWoFw1ouSWnhGxAWXz9tB8ukMOkgy4/300
	urWzNPZc1zgK14i/ghqw8ODm79wpARjML0mH5LdGy4yqhnVlFeUvo+0kQQAuhTSxzCORYejs5cb
	hP2XvNWW1TKBm+ulzm0V1CGf9rqMMxKY9Z03ockHFtcfXs+ZCoYpRKQIhmBJqp/lVGLpdT0TYHz
	2RadJEyfbZzPrgP2E34j7OMALnUOnLAWko7d+jgvfWbmWAuk/TiA6lT36nA8VglOk/3bpvHEHdM
	WaIBesj11nbDqCXYL06accYCzq2D9uY5HxnjcG1As2NulW+SpeC2/1XwpbNrQ7lgvreqVc1ctUF
	lzoiLqcowCTys+XMNoCdeQJpQSPZK3aRwqEmn9rJr/Z02z05Kb3RXelIxReHPS/XVyksoynyROu
	RH/LHEss4Wonwt37pKsnmnBRDOj23aAbrH21HMH9uTyx8Zq7ymGPtmq5dup3Bq0l1jwo0bbp5dE
	ZwdsLhVdUzAsfPp00+c9eyUZTJiqmK6e09h3tUNKFXgZw9pgsXUOq0qx8g3ry/w4=
X-Received: by 2002:a05:600c:8b71:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdcf8dca05mr275868885e9.31.1798398700346;
        Sun, 27 Dec 2026 11:11:40 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db03:7f00:7b7f:4296:1316:98c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm639019785e9.3.2026.12.27.11.11.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 11:11:40 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>
Subject: [PATCH fstests] btrfs: test free space tree rebuild with cached bitmap state
Date: Sun, 27 Dec 2026 20:11:39 +0100
Message-ID: <20261227191139.1745209-1-caberliner@gmail.com>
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

Fragment the free space until the free space tree uses bitmaps. Then remount
the filesystem read-only, and back to read-write with clear_cache, so that
the free space tree is rebuilt. Make sure that the remount does not fail.

An unpatched kernel still treats the block groups as if they use bitmaps. It
crashes with an assertion failure if CONFIG_BTRFS_ASSERT is enabled.
Otherwise the remount fails.

This is a regression test for the kernel patch "btrfs: reset cached bitmap
state when rebuilding the free space tree".

Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 tests/btrfs/411     | 43 +++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/411.out |  2 ++
 2 files changed, 45 insertions(+)
 create mode 100755 tests/btrfs/411
 create mode 100644 tests/btrfs/411.out

diff --git a/tests/btrfs/411 b/tests/btrfs/411
new file mode 100755
index 00000000..923804fe
--- /dev/null
+++ b/tests/btrfs/411
@@ -0,0 +1,43 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 411
+#
+# Rebuild the free space tree on a remount when a block group used bitmaps
+# before. The rebuild must not use the cached bitmap state of the block group.
+# An unpatched kernel can crash.
+#
+. ./common/preamble
+_begin_fstest auto quick remount
+
+. ./common/filter
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: reset cached bitmap state when rebuilding the free space tree"
+
+_require_scratch
+_require_btrfs_free_space_tree
+_require_btrfs_command inspect-internal dump-tree
+
+_scratch_mkfs >> $seqres.full 2>&1 || _fail "mkfs failed"
+_scratch_mount -o max_inline=0,space_cache=v2
+
+# Delete every other file, so that the free space tree switches to bitmaps.
+blksz=$(_get_block_size $SCRATCH_MNT)
+for ((i = 0; i < 4000; i++)); do
+	head -c $blksz /dev/zero > $SCRATCH_MNT/$i
+done
+sync
+rm -f $SCRATCH_MNT/*[02468]
+sync
+
+$BTRFS_UTIL_PROG inspect-internal dump-tree -t free-space $SCRATCH_DEV | \
+	grep -q FREE_SPACE_BITMAP || _notrun "no free space bitmaps were created"
+
+_scratch_remount ro,space_cache=v2
+_scratch_remount rw,clear_cache,space_cache=v2 >> $seqres.full 2>&1 || \
+	echo "remount with clear_cache failed"
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/411.out b/tests/btrfs/411.out
new file mode 100644
index 00000000..d122f5f6
--- /dev/null
+++ b/tests/btrfs/411.out
@@ -0,0 +1,2 @@
+QA output created by 411
+Silence is golden
-- 
2.98.0

