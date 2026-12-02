Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245726;
	b=o79IA87kwJ/4LMUAI+zIvmfpj11BepWpK2Jy3OXj0g9VN1SK5xAmvkJlJL+BceHsl9bn
	 nuZSeLN51s7pIOKbkQ9+CCLfrt1cjnn6UlmmN2AXqpi6B4M7Ap2ZQOC5cQm0rPLdbURnF
	 6Q5BfJQkn9VFLMqp/6fNrsLxWYPiZk3ulssqp8WECHRTSANT9MsefJZbiIm8lM7E0CTwQ
	 kJtNNqJEkaxdlVGV9Cx8yCh1fPLLfO2iLEbfEBK/sIDIz68JP/aaj80K/VoOWGsdl4Nmi
	 +zlATFOh4nR06gm6cC7bh0ldF2nC05SIMl/a4zQer6LLJnQCi3/vuvs/rlXJ8A6XY1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=X7F6OGhaxFIbJChgtbhlCJqbHZDarVV0utr4U3Ec0xI=;
	b=bYGy8gwkB/jrjHmydMx/I39eO5eHqWb4PYlrXK9JI5IDWuLpNjQCTC4gxJ+CsEaGCTGe
	 OxPE35Od49anYu+TjKRxYLMXzVC6SQSGF7r367AHn/oZgOMv+vXz6ZRcMkiAyripUALpn
	 5BrYFj8Ivzg8nT/++ZKH5GvZvrREDpH/J9o8tkkbUAgNL/xNmcLZdvM4Wq6pDFpVjDodI
	 4NDRvGX6z1OdcspVfGsfLNaLyw+pE5tZ9CSS0AcUDS8lJzh08qLDV8eG5hOK3tTfuAGvL
	 q6tlTWxPrCDSvYhvCC64GupD2aYqUMc1TI4SlyztQNrIVm6cv4W3XMntw+WNh4L7/KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TMfYTpzA;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17EDA606A330
	for <fstests@vger.kernel.org>; Wed,  2 Dec 2026 21:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17EDA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TMfYTpzA
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-536c8f958d7so102983511cf.1
        for <fstests@vger.kernel.org>; Wed, 02 Dec 2026 13:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245725; x=1796850525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X7F6OGhaxFIbJChgtbhlCJqbHZDarVV0utr4U3Ec0xI=;
        b=TMfYTpzAZJmETmWlGdKs9DEYAkJAgx674Z4754zpds9E0bDv1FqGaTTHM0i1b2i75p
         IcK+XbImQtoUqyj0fMu3kZDQQxP9hfYoPetxbTIO3ESfiAvTgVc5O7JK2lVHK4ba3Y/A
         c1tqg/Wq9DKeEdxrTkC9Pvf2uqYaX8dX+LyqiSV3kRhd+3No54OxYrmc3Gzphxa3L8rQ
         pIErZ/ijSdCQt/vYgYpB7Izsci67q66hBLX1M8QLmT1zL/22O0PJZjV2zIHjsQ1s2Il2
         FnsBonppPv8MaX0hg9h6fpu6JWxsx3ZE1uj2FGpsngKxVWCdvhDMepP3Qmo4MvRTt07S
         IZIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245725; x=1796850525;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X7F6OGhaxFIbJChgtbhlCJqbHZDarVV0utr4U3Ec0xI=;
        b=2L6YYZ+hBABbAb6fengTMKhVx8HfwtPJyW3xc7zmzw9lUR1WFZPsOtiuYhGmeeL0xa
         zijyWMvrEu26J03sftgNmPSNcS/ffqh7rio1fg2X9ao0hLpE4fGt3h12tEKyfC37vg8w
         P7SPU9o5Z822Pv6AfZ1BVxrCHrFOvh72+74jYmtEHUnFyGi6830DeZQwmQkfKLxwWSKq
         Z3a/56SO1iIuCdFQNbQL5QeVXcbdAdiw7tS+IqyR0WmGXyrM5JPPxYC5bT1BdrrXgqlF
         lRy/Ev+N2mEt0vtf0SzFmJugZoYYa+e4Kx4WDIojdO7adPKX82ZRcb+U9lGShb2MPwfu
         yPAQ==
X-Gm-Message-State: APuU4Z/osn7lfkw4kyzPjYHIrQPyo8SwtPsW7XgwbCzRAS9C5qPqF6n8
	VHMG58nS53prJPxOMdJIVHOak/lKb2y9/hCJ4cO+X5gYxizU1LN6dszvcc4wH+eP
X-Gm-Gg: AZFdTZfrL9drf0dVH1iXwb0pQOS5zpn4Oehs0ZOTkjTggJQcJqpa+on4KRxqBQowdt0
	2KmNpdrI741d8hCbE7zEFKa/gNcgiaqXdGu3xfaco4RmdRfv3sgN0pQ8z6ikL5P69v0sqJRxMqi
	siQE3gj2i+q2IJpFoRcgqGgT712t3j/3ESQoRpEuq6lprrf6rpiGFMTBxcKU3En/QurK63qBkC/
	f7pvXWHNnOkEWfXwfbxh9P3am9dcqacZs5bY7ugXRJ4FMT95LZfrWlwz5q/GHIShPGaGxKhNToh
	6/f7nM3wMIcuJeJXOrBQzAAndGzkPN2UV8F0Omv/iLecMF9WpRJ3z1OSQeZm84y4AJMEkQryflF
	DbN2GCnUy4yGSUTsYaxUlJ2zi58lPtcN7JdAUXZfAtWx2myRbR/aIMF/lw6lwlJGE69fx5vyxHe
	O7aMt+ZFEJyTeJuMccLSnM9VQIb2oMNm+oH3DD6ONPsxVURLWp/RihfcqW8Vs4Y8OmNyy2EqL8A
	bg4Y6Ub8MxXaDOCXX69I5H5660070ApeLrE09tIq4MLFAmq6XR3I4+uzG5jKopuyERA9A/9nTcx
	HwgKFdJO1vxIH3wZvmdM2l5nbRem8M59Qje0GEjJ21eSnMaxuURiVDSjEJaH1sbBmgii+fTIgIf
	1ZfBPWYxQBuvy2gNcC43xaeS6FAcRjLOD71hRxvbK
X-Received: by 2002:ac8:59d4:0:b0:533:3af3:43b9 with SMTP id d75a77b69052e-55d76a1c9a7mr839115341cf.44.1796245724131;
        Wed, 02 Dec 2026 13:08:44 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm360928166d6.37.2026.12.02.13.08.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 13:08:43 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: fstests@vger.kernel.org
Cc: Zorro Lang <zlang@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] xfs: test that a remount keeps inode32
Date: Wed,  2 Dec 2026 13:08:37 -0800
Message-Id: <20261202210837.24902-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

A remount that named neither inode32 nor inode64 switched an inode32
mount to inode64.  Check the option that /proc/mounts shows after a
remount with an unrelated option and after a read-only/read-write
cycle, and check that remount,inode64 and remount,inode32 still switch
the mode.

Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
Fails on 7.4-rc4 ("remount,noatime: inode64") and passes with the kernel patch, https://lore.kernel.org/r/20261130001917.56901-1-evanfengff@gmail.com . Asked for by Christoph Hellwig in the review of that patch.
Found and written with the help of an AI coding assistant.

 tests/xfs/842     | 44 ++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/842.out |  7 +++++++
 2 files changed, 51 insertions(+)
 create mode 100755 tests/xfs/842
 create mode 100644 tests/xfs/842.out

diff --git a/tests/xfs/842 b/tests/xfs/842
new file mode 100755
index 0000000..fd0365c
--- /dev/null
+++ b/tests/xfs/842
@@ -0,0 +1,44 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Yifan Feng.  All Rights Reserved.
+#
+# FS QA Test 842
+#
+# Check that a remount which names neither inode32 nor inode64 keeps the
+# inode allocation mode of the mount.
+#
+. ./common/preamble
+_begin_fstest auto quick mount remount
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"xfs: don't drop inode32 on a remount without inode32 or inode64"
+
+_require_scratch
+_exclude_scratch_mount_option "inode32" "inode64"
+
+# Remount with one option, then print which of inode32 and inode64
+# /proc/mounts shows.
+remount_and_show()
+{
+	local mode
+
+	_scratch_remount $1
+	mode=$(_fs_options $SCRATCH_DEV | grep -oE 'inode(32|64)')
+	echo "remount,$1: $mode"
+}
+
+_scratch_mkfs >> $seqres.full 2>&1
+_scratch_mount -o inode32
+
+# A remount with an unrelated option keeps inode32.
+remount_and_show noatime
+remount_and_show ro
+remount_and_show rw
+
+# A remount that names inode64 switches to it, and inode64 is kept as well.
+remount_and_show inode64
+remount_and_show relatime
+remount_and_show inode32
+
+# success, all done
+_exit 0
diff --git a/tests/xfs/842.out b/tests/xfs/842.out
new file mode 100644
index 0000000..34e40a1
--- /dev/null
+++ b/tests/xfs/842.out
@@ -0,0 +1,7 @@
+QA output created by 842
+remount,noatime: inode32
+remount,ro: inode32
+remount,rw: inode32
+remount,inode64: inode64
+remount,relatime: inode64
+remount,inode32: inode32
-- 
2.39.3 (Apple Git-146)

