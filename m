Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798357279;
	b=a+a18PVQtvoSZQkhIg96JCoUdBLz5kTrqPl+/27oYMEu7EaAvs6yDwq42Mk+0IDaUbBL
	 nrgMrCWguwVeo7rfaB8/uj6QmgCeJFnRERzOhBjzLJRFjd2sDfDMimdxW7SzwXJCGXDIm
	 eI/h6GZF5T1aFhi6dvT4bxl3p8ZuGE4a1A+iUJaFfH0Gh47eJ8jefPZreWX2d9/vsi6X6
	 g6NsxkHVJBQHqr/LOl8mQ/9Bo0uGtXsR4PPD2ecK7cEsOd92RECCRYpG1hD4epkPh/nbe
	 ShspPwqd0k3ptv6jZg+Qld3imD1LoDcVMhzJlKtFcVZTE+Z/MQKoiw0RzizqhB+PXCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798357279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dUpV2sNNHbAzaez/QoO3XNCFga5iwrl2Odw+VANNjLA=;
	b=OyQNMu/gH2brxHclDSbzmm/PHZn7Y4AsgeVNOHDICzcV1nqF3bO5Kwv3BE9NuPSz0TPi
	 7B5On8LZj3RP8dfk37WChx/l9Mfh/DLB9bhsxSO+jwqlXZ8tmwvZcrVP9m5fti0w/iwT9
	 BTwIXkSDOaQRcmWwRmpVqzqW929+pVZMgF6NMNdSM/Faz/kjMtXuxEXtDomgyOv/yCoLH
	 FQg4Rqtya44xqVbXwQ9gfwtVLAbsyFovAn2YvFp7eRsDtf1+5XLqEaRy1NaMFjCsx3LBj
	 fWg5fzXmopIWgtBzoTVMo/gEpgjYrIwfaoSRRPrbkR4pSzlXMcvt7ng3mzyk7Khb9rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PdFQPn2/";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3428606A31A
	for <fstests@vger.kernel.org>; Sun, 27 Dec 2026 07:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3428606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdFQPn2/
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso28025395e9.3
        for <fstests@vger.kernel.org>; Sat, 26 Dec 2026 23:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798357277; x=1798962077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dUpV2sNNHbAzaez/QoO3XNCFga5iwrl2Odw+VANNjLA=;
        b=PdFQPn2/S9VlPJbSTRj5QKUxgD639TkmtcSGhILJFEo0hx5uD6E4s2tJRlbN4tDE7M
         IWDMfqaY695oAsAWHr4IL2Xvo9Fojy1jgxrL18lYzbf7dMD8qj2D67GKyGMombW2vkyf
         WCWTkeKd8aotqDlX/mQCszx9WHDLI5lrmEKb9H/4Ko9YsZG7R+Nz65wD1RZ6olkUtEW7
         sujtqDFNg24wGZYnb6zWq0w6gEsKgtnmkrxQRdo9wPAj57to1t4BnHBAns6N6HO0okBe
         L67wh+31OLNZO2c62fs3/7vIr0QR3gA9lAbkD7w/8h9d/geHd3qPtevO8XUmuNgfQq79
         Qs5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798357277; x=1798962077;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dUpV2sNNHbAzaez/QoO3XNCFga5iwrl2Odw+VANNjLA=;
        b=GYHka/g3XX57SVWp4Ya95AxrIlPczl8cEWZHV0kwdvOQwWqrwTR2XZZuYKJz5NbI0a
         qwmlqJsHBT5bWr4iJiK4V8t/T0/TPq7d+7qWWkPeKNMFubs0yywAhdWAXZWA1nlpwjxr
         Up3HP2HFaB7UZrSMIkLBdysy8lQBD83tuIGhM4oXk8G+D5dY0vB/VObvtO1cXy1rINUB
         dwTFedlL36UPKn5ohxcegFY3vavpKcwEaPERo1kaFuf4eiHQu12qTPKSk2lFADZI3SuZ
         0oL1Vx/GEheE4nYJtNLN+rKn9wnYXgAjnI9zFRHaN7GjTV6taFBPWBsbbwHg2zL3gvaF
         +0zw==
X-Gm-Message-State: AB4q+uHqlRN76sQ9FTFP91ypjyU9N4feFJ6itvfnGoRyK6w70Dyc+ezK
	8kY+I5mAdPLo74hXTRqTNIfDXoUvahPDd+WrVKas5bgaH/xYgDoKAkZRghWUsI3q
X-Gm-Gg: AZFdTZdLbyXDqaSt2qoABTExnkbUoroVuCEiUzPS7xLVeMomrEaDrCJfHttZkykb/mn
	vykjONHyofyr44+J9mr9vRKF7JL/6ZeQM9i6GSnpEcFoe/tAOpfeRvQJ6kszwsPnzI45MdzuOQh
	ulnUIASdNc8XSyJmXZbRTC2wCe6ikJ+D+EYp0w3wO55GB4UzN3ZR7veNmosbq0HzmWWwpKGCest
	Y1kXd43d14S1b1TnikvuJ72iyW0/8xW/kPP5HPj61NrVBmIX1VeY33Cm9P/B32PZ1lOxeyFXQX5
	Pf/O8fCb/pXQDHpqJe5vCe112OPr/SppASbb3FDKQLGn2Ob/dwFDhe8Kc/zBYC+YjU4rCJe7toJ
	NKXKZ7a2XHWyRCoFp61qrUtnvQYJLZaoknysoxk46oXR2wnAcbVbhVD0ooqeejtHOYCRog0Oxu9
	qgNQNjvwNljE3JJ7CliBfzxYLUjNivkkyD4zLLWkrW7NtsUYddOuUp6t29LZmOGMr2zUcHeQTUV
	65QesGVhtxXxXFSQsQ31LYnZokOHP3d2tUpkUYa+Y9T0lUjDeJs4Dh4XS5Ls7bgLp2ER2501FpF
	EV7cJwASTOuyd+kJhuVaQnqn+918aHtDbfSREMm29+Skzu3bpH+mvesIa5WuSyLZXrIzH6m6Piq
	gGxpDdDdWI7jY5Mlnv5b6lSqCwMtoSjG1wHvWg3VYsA==
X-Received: by 2002:a05:600c:a47:b0:4bd:b99b:cdc4 with SMTP id 5b1f17b1804b1-4bdcf85bd9cmr279573985e9.2.1798357277141;
        Sat, 26 Dec 2026 23:41:17 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db03:7f00:7b7f:4296:1316:98c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm492272915e9.2.2026.12.26.23.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:41:16 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests] btrfs: test the available space after a missing device was replaced
Date: Sun, 27 Dec 2026 08:41:15 +0100
Message-ID: <20261227074115.245350-1-caberliner@gmail.com>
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

Replace a missing device of a RAID1, and then a second device without
unmounting. On an unfixed kernel the second replace fails with -ENOSPC, as
the space of the first new device is not taken into account.

Also fill the filesystem before the missing device is replaced, and check
that new data can be written after it.

Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 tests/btrfs/405     | 83 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/405.out |  2 ++
 2 files changed, 85 insertions(+)
 create mode 100755 tests/btrfs/405
 create mode 100644 tests/btrfs/405.out

diff --git a/tests/btrfs/405 b/tests/btrfs/405
new file mode 100755
index 00000000..bf60958c
--- /dev/null
+++ b/tests/btrfs/405
@@ -0,0 +1,83 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 405
+#
+# Replace a missing device of a RAID1, and then replace another device without
+# unmounting. The second replace must be able to use the unallocated space of
+# the first new device. The same goes for new data, if the filesystem was full
+# before the missing device was replaced.
+#
+. ./common/preamble
+_begin_fstest auto quick raid replace volume enospc
+
+_cleanup()
+{
+	cd /
+	_scratch_unmount &> /dev/null
+	_btrfs_rescan_devices
+	rm -r -f $tmp.*
+}
+
+. ./common/filter
+
+_require_scratch_dev_pool 4
+_require_scratch_dev_pool_equal_size
+_require_scratch_size $((3 * 1024 * 1024))
+_require_non_zoned_device "$SCRATCH_DEV"	# the test needs a size of 300M
+_require_btrfs_forget_or_module_loadable
+_require_command "$WIPEFS_PROG" wipefs
+_require_xfs_io_command "falloc"
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: update available space after replacing a missing device"
+
+_scratch_dev_pool_get 4
+devs=( $SCRATCH_DEV_POOL )
+
+# Create a RAID1, lose its third device and replace it.
+# The system chunk is on the first two devices. The first one stays small, so
+# there is not much space for RAID1 chunks while the third one is missing.
+# $1: "fill" to use all of that space before the replace
+replace_missing()
+{
+	# The layout depends on these options, so ignore MKFS_OPTIONS.
+	$MKFS_BTRFS_PROG -f -b 300M -d raid1 -m raid1 ${devs[0]} ${devs[1]} \
+		>> $seqres.full 2>&1 || _fail "mkfs failed"
+	_scratch_mount
+	_btrfs filesystem resize 2:max $SCRATCH_MNT
+	_btrfs device add -f ${devs[2]} $SCRATCH_MNT
+	_scratch_unmount
+
+	$WIPEFS_PROG -a ${devs[2]} >> $seqres.full
+	_btrfs_forget_or_module_reload
+	_btrfs device scan ${devs[1]}
+	_scratch_mount -o degraded
+
+	if [ "$1" == "fill" ]; then
+		for ((i = 0; i < 100; i++)); do
+			$XFS_IO_PROG -f -c "falloc 0 8M" $SCRATCH_MNT/old$i \
+				>> $seqres.full 2>&1 || break
+		done
+		[ $i -lt 100 ] || _fail "the filesystem is not full"
+	fi
+
+	_btrfs replace start -B -f 3 ${devs[2]} $SCRATCH_MNT
+	$BTRFS_UTIL_PROG filesystem usage -T $SCRATCH_MNT >> $seqres.full
+}
+
+replace_missing
+$BTRFS_UTIL_PROG replace start -B -f 2 ${devs[3]} $SCRATCH_MNT \
+	>> $seqres.full 2>&1 || echo "second replace failed"
+_scratch_unmount
+_check_scratch_fs
+
+replace_missing fill
+$XFS_IO_PROG -f -c "falloc 0 100M" $SCRATCH_MNT/new >> $seqres.full 2>&1 || \
+	echo "no space after the replace"
+_scratch_unmount
+_scratch_dev_pool_put
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/405.out b/tests/btrfs/405.out
new file mode 100644
index 00000000..bae761d2
--- /dev/null
+++ b/tests/btrfs/405.out
@@ -0,0 +1,2 @@
+QA output created by 405
+Silence is golden
-- 
2.98.0

