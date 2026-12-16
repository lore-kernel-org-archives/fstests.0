Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414004;
	b=s7bZn+DKGNolTTOdITJQZDMe3KO1qsAaN75TgXt7hrYkOQmzjKotx40rzi1SR5w7tP3E
	 xp8mvU7D+E9YB8K2EL7RWESz+Hxiv3OX0UsgXUzpzYcsP3fpyUg2TS+/5rhbCGchRglWH
	 h23ID9c1qqlffEButi2ofemuv234UDMjg1QLKEh1y897eZlFAqlNLsH6+C28s/AYb+d1H
	 Jr6cGQ8PzyYIkmmgpX8cp/WkvgGPWhpH9TAjjJyF6PwNc4abieOi5L4S+OO0mVVb+zL3G
	 WFErx+/0Djz3dTIE2sceDx9B5lAm0tJR220HjprrIl+ZUk5XUTh7Ta4T9WU9N+UKnqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PyA2OxU5aQIe4eyyBsGhko5lLjf4sZBIS8wAMxsWDbw=;
	b=RSWzqpdetWqvy7Xa2AcyxSMYjpjDRf7+KJUfQoi1um9gtXfGzOwPxIQE9Ag//ZGUMG+5
	 CfogHZhYaLa3Pb8cCno4w4hG5Ei+C7/hqViQxFeaaq7P5OYZ8Vp4Sa2NUU+TWaBoC+NE1
	 KQizYBubwQUqjVrCI4ap52a6PHHUu+emxcYNq+T7/ER/sKkdyPzEE4oIJo8K4JIDAqOCw
	 tDGIOwTXlzIBQOes+WxghPU6ZsrhKxf1vB979W5Cap2ey3+62Znxa+2lwMVSbneTXyI0e
	 r+gcqqcjEuHjKW5ptfkAKdn09x0m+Nn1B4JCqr7r0Lj0KBa3Vn8VQwHQzxVKZgcQvEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=K7JhMkRX;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B328606A322
	for <fstests@vger.kernel.org>; Wed, 16 Dec 2026 09:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B328606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=K7JhMkRX
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so18047035e9.0
        for <fstests@vger.kernel.org>; Wed, 16 Dec 2026 01:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797414003; x=1798018803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PyA2OxU5aQIe4eyyBsGhko5lLjf4sZBIS8wAMxsWDbw=;
        b=K7JhMkRXnhyRJzjR5g3khYw+6AO9vNP3Dr/UQwT3hUR3vBseJrDSdHM0R1bTqFg3sc
         0OHb8BkOiVDoeU8HTZnlVdgjV27OtEg0ShivDzn+TTfo5qZ8qSZ9QSE2PfIEF7XsNsEM
         YKLsiABomLLEwgY4FbjP+2jLLJDby5riS5MNHNl67iXOtO+sIna8vLTWnS3GEvRTXlNh
         CtSOnglvYbWZ5R6MbNNWEVUr4j7pWHBhaJgfTAyaFhwgrC5XoBubnOe/Ga8oyGOzE5wC
         m2XLbpCroeMuIg5HtEjSqKcWPJIoI6NKlYbu/0aDg/V/Mkdb055XgqfplJWO2g8Qhy/t
         0Zmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414003; x=1798018803;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PyA2OxU5aQIe4eyyBsGhko5lLjf4sZBIS8wAMxsWDbw=;
        b=mKcST+zxBwec6XXoPZVMQYqjOfL9r9NdZicuwY80p/Cv64g4u9B9S1P9LxJ+Qm1+JI
         9xaNvqmD76Jl7XiVCml6NumW3ElZlJPU0vCg/qfjw98Nrn8u22DSDA5Bv/0Orl6xCnvg
         yCyPhgpCLcyr0UwJe4fmWklaim1qFFTfrYcRcUGaVgT2a2NQPGlD/hSh1n7K+ki0/xj6
         +2lFqS2z17WanYpSRoXsJ53yCQEEsuMeGTETIv43i16wMg5X+33IHfLXjIjC7rJJA3hV
         P7sbJ3LRiGWf5GYyuWFoNGSpaA7u/SOXP3BpF6KPxAWnIaI5JdOEVuawIvjdzeGPXPlj
         ym/w==
X-Gm-Message-State: AB4q+uEkKBaxCIwIb1CyF3g4xU6bgExsCFjyxfzyuXPRLyla0jNtD+gC
	5DUBBUXFNZdmUWxZcgdSY9GDPwiRsI64JnqVK6AMk2qLoaiWQjFyAw+q42KsXJTNcxWUsUSHbuo
	Txn+4DUc=
X-Gm-Gg: AZFdTZcI9do7ryPRMWYmbj3n43Ff1eTIc3/ueln9uaJAK6Hn4j4PYlAAiJJIvXuQ0Pz
	Y6Q65QDA/BdyoJjniNey0rqqsGml4B/CPwNHv/i0FlQ+n0B7Khm+FgD5m4yTwZ8wlXYZyjuG1R0
	e9OGkr0UhBUhimA7elhZfKL/kwK5AxKQRJmuD4dFvNtGh6f2msHVwzAmpHTLFiZ1MQECJmnGy/K
	6A/yojMkf043mD/e14ZGWrnxclJ7J7YJFOkStoZ2rLnvXuSwbD+5i+hsQb8o6K6YXnzyfZo6BvC
	QC2Z5A22JjIWRIdOccKfhSrmdSUGCoo2VT/HvTDECESL246h5VB6s54kG8yicRvqZPnAHpO4aIy
	IcE9yZDNbfbHv+mVJeUH6goB9c7h6NoE7LUOMJsPcrwQ1VVEUUiayhWhhjUblry8ngLFNhmQv8j
	cMiFu8eooZLwns1wQrWl0sx4RCu2FFvq0ADXMLzU2pLPe57Mpvxm3k0DsgSNrLmHPKTSzZBJTkk
	z6zIQ5GUC1nNE1JrWeuIAvhPMzxNXU4aQctJpP315DaXQoM0nvJJpcS/5RMb01Odw6cnA9cWTiT
	0e9DjKxWXsQ/Uxihy9e7mbb8ZJWAuSy4E1lVxlqaDQ==
X-Received: by 2002:a05:600c:a316:b0:4bd:8d60:42ea with SMTP id 5b1f17b1804b1-4bd9369db29mr28338055e9.7.1797414002690;
        Wed, 16 Dec 2026 01:40:02 -0800 (PST)
Received: from mbp.lan ([64.186.255.109])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm12569361eec.8.2026.12.16.01.40.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 01:40:01 -0800 (PST)
From: Su Yue <glass.su@suse.com>
To: fstests@vger.kernel.org
Cc: l@damenly.org,
	linux-btrfs@vger.kernel.org,
	Su Yue <glass.su@suse.com>
Subject: [PATCH] btrfs: call _btrfs_get_fsid instead of findmnt
Date: Wed, 16 Dec 2026 17:39:55 +0800
Message-ID: <20261216093955.79961-1-glass.su@suse.com>
X-Mailer: git-send-email 2.54.0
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

btrfs/285 fails like this, after
btrfs/284 left its last filesystem on the scratch device:

  cat: /sys/fs/btrfs/<uuid of 284's fs>/allocation/data/size_classes:
  No such file or directory

Some btrfs tests call `findmnt -n -o UUID` to get fsid but
findmnt reads the UUID from the udev database not from the kernel.
Right after mkfs + mount, udev may not have processed the change
event for the new superblock yet, so findmnt returns the UUID of
the previous filesystem on the device and the sysfs path does not exist.

The race can be reproduced with:
======================================================
  for i in $(seq 100); do
	mkfs.btrfs -fq $dev; mount $dev $mnt
	f=$(findmnt -no UUID $mnt)
	r=$(btrfs fi show $mnt | awk '/uuid:/ {print $NF}')
	[ "$f" != "$r" ] && echo "stale: $f, real: $r"
	umount $mnt
  done
======================================================

So use _btrfs_get_fsid, which calls "btrfs filesystem show" and gets the
fsid from sysfs in btrfs/10,215,282,296.
For btrfs/285, call _get_fs_sysfs_dev_attr.

Signed-off-by: Su Yue <glass.su@suse.com>
---
 tests/btrfs/010 | 2 +-
 tests/btrfs/215 | 2 +-
 tests/btrfs/282 | 2 +-
 tests/btrfs/285 | 3 +--
 tests/btrfs/296 | 2 +-
 5 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/tests/btrfs/010 b/tests/btrfs/010
index f6114c59619b..ed3851227b87 100755
--- a/tests/btrfs/010
+++ b/tests/btrfs/010
@@ -42,7 +42,7 @@ done
 sync
 
 # Make sure that we didn't leak any metadata space.
-uuid="$(findmnt -n -o UUID "$TEST_DIR")"
+uuid="$(_btrfs_get_fsid "$TEST_DIR")"
 cd "/sys/fs/btrfs/$uuid/allocation"
 echo "$(($(cat metadata/bytes_may_use) - $(cat global_rsv_reserved))) bytes leaked" | grep -v '^0 '
 
diff --git a/tests/btrfs/215 b/tests/btrfs/215
index bd82fb79bfb0..ce9d360f07ca 100755
--- a/tests/btrfs/215
+++ b/tests/btrfs/215
@@ -52,7 +52,7 @@ else
 	_notrun "this test doesn't support sectorsize $blocksize with page size $pagesize yet"
 fi
 
-uuid=$(findmnt -n -o UUID "$SCRATCH_MNT")
+uuid=$(_btrfs_get_fsid "$SCRATCH_MNT")
 
 if [ ! -e /sys/fs/btrfs/$uuid/bdi ]; then
 	_notrun "bdi link not found"
diff --git a/tests/btrfs/282 b/tests/btrfs/282
index e3bce0fe99f3..7ad9cecfed3f 100755
--- a/tests/btrfs/282
+++ b/tests/btrfs/282
@@ -39,7 +39,7 @@ fi
 _scratch_mkfs >> $seqres.full 2>&1
 _scratch_mount
 
-uuid=$(findmnt -n -o UUID $SCRATCH_MNT)
+uuid=$(_btrfs_get_fsid $SCRATCH_MNT)
 
 devinfo_dir="/sys/fs/btrfs/${uuid}/devinfo/1"
 
diff --git a/tests/btrfs/285 b/tests/btrfs/285
index fb4b4e1f4ac9..77e289cc77a7 100755
--- a/tests/btrfs/285
+++ b/tests/btrfs/285
@@ -10,8 +10,7 @@
 _begin_fstest auto quick
 
 sysfs_size_classes() {
-	local uuid="$(findmnt -n -o UUID "$SCRATCH_MNT")"
-	cat "/sys/fs/btrfs/$uuid/allocation/data/size_classes"
+	_get_fs_sysfs_dev_attr $SCRATCH_DEV allocation/data/size_classes
 }
 
 _require_scratch
diff --git a/tests/btrfs/296 b/tests/btrfs/296
index 19e3fdea7912..df2a50e33d5e 100755
--- a/tests/btrfs/296
+++ b/tests/btrfs/296
@@ -23,7 +23,7 @@ _scratch_dev_pool_get 3
 _scratch_pool_mkfs -m dup -d single >> $seqres.full 2>&1
 
 _scratch_mount
-uuid="$(findmnt -n -o UUID "$SCRATCH_MNT")"
+uuid="$(_btrfs_get_fsid "$SCRATCH_MNT")"
 per_fs_features="/sys/fs/btrfs/${uuid}/features"
 
 # First we need per-fs features directory
-- 
2.54.0

