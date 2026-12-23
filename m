Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004470;
	b=PF0JNuG/Rl7qQKQ8vwcsJZc28ymH7TNflctg5ZglokUq7Qsu3So2QI6YUZayyTT6u6wO
	 wd+gmsattH4Qobr9MGZW/Ja9qEUfXC/y8zIuLjNPfgNvifrRItETcEKu+CIZnZsSGXGP+
	 H9JcqJIH0impetXQZ3867Mk6cqeCMpN1opy/b7sOyGYRhPnHqBuyFeMHzz+gjzVps3MJL
	 W27iTKSd9nsSY0G09PzMngA8LXctBecb5Z9LVOx7M1+fb2TOy8GPnocXQP76WAX+Kf9Eh
	 H+HNFFud+tXs8PkcCKOwpQNA7q62Z4QI5tZ2J1OwiM9vqynXb4cbYJYlPCYlu3UvEfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lGg4hUb4giCjddnQeGpoijynSukxlBtHrMybhIh0pI0=;
	b=P7BMHiusNd30JyEjJctnfYlJK5yv06C8EQy0Pm8SdLShF+2Js0HJn8Kmji+xME+mTwZ1
	 NcyoiG7mY3YaxLXlKGcvbjO4VHL79kZdA+4UK5IJRU9QueMrLSOaXODAMXq7uUS/midTp
	 dEiXTUJeY9vhaYzdaaAE9Avfxk7vpcnK+mP3CQXVa/YIxkWMlcDVVBO3Iw8qW2Z28seiA
	 Ubn7tt5xheR/IMadrbOOPhiKCBZZyJysPeWN1IrluDnfAPhW4YM5Lr/FW8wKzAOsWQbx+
	 SAW9DL5njCGrVyb0vgDuDDWEiGZLFEgyC4FJgmu6vgDNjOQjmAGy49by36nYY2maxJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rk8aQuP0;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0866C606A333
	for <fstests@vger.kernel.org>; Wed, 23 Dec 2026 05:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0866C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rk8aQuP0
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so1642381eec.1
        for <fstests@vger.kernel.org>; Tue, 22 Dec 2026 21:41:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004469; x=1798609269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lGg4hUb4giCjddnQeGpoijynSukxlBtHrMybhIh0pI0=;
        b=Rk8aQuP0reg6WEhbJ41rqhqAWuOmM2eJHUk0l6Eqx13RxC1R0ft3LK1rJhOGFbO1fY
         C+fOdQnSBGw9XZx14Sj0HlqV/NXI2i23hR7zfh8raRHFf68YH4rxeAvbDbo1vpFU9gKb
         HfmnGWM2v+laYgyEtAKiZUndtB1limYdAe47SweoK9f1xya915AMytgI//Z+jWzuxxfz
         wYRYKwjdTg/03z2ev9Nj1Kj8Te/EomvgnP00pOx4Qbm32QonZa0o6KQV7jphEmjY7shC
         6YZu8ONo+Wr2DClbMCyLJdYoYosC25Wdru7CTQExMm0WgwWsLnfl3kztU8Rq1Ilt3I9Q
         mtmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004469; x=1798609269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lGg4hUb4giCjddnQeGpoijynSukxlBtHrMybhIh0pI0=;
        b=htVCpiwJ4jurNKrIii/a9ffQBn0Y6Dwh/oBk+QNpomEtljOX36ecpt+gM+3izjnX00
         23NuCMFPPa+Zrh0n4s8xnf0nfzcdPOuSSRRenxtQxXa9yoZnhWHqdtOWiVmpNbmy1KZP
         lu+3rKvOE3gYJGCBU/uGlmfKYQg3cAvBdIDTdZsZhhWkkPohFdH3T8TwygL/pVWO1wAq
         OOU99PHmnkzY/pF8G4vB4RlArlnbDGWxV/DDSJoPm3P0yZyWUkkEt+2o4tcf0n4VncgO
         XB4q6Q0PqG758GuUkRYA16IPVJ1uCUWgerTOX+Rqsk/9pvFu528VO/r/8uysY+HbspDg
         1ASg==
X-Gm-Message-State: AB4q+uH+3qGS17LtEZp9FHxBIOHhLrxjjcF3zAGkLePeOoKIp3YC+ZxS
	VHlxGyqPt8+0zKud3gI80QT5f7D0m+9NcbTc9qRvaievCYiXvFjcgrEj7oVimlw1j1U=
X-Gm-Gg: AZFdTZcOFe7ziRmMIDlSuIZiNm/2mXFcrlhliE2xPMfkiE0wxwwDG5ykTH94Afkm8o5
	22sSSEQm2yp8g+n2xpwl2GE1GkShQM7bO1VGSuBZdXFErPnZI1OfeUL7fcnOdzLJSHvQ2h0gi1z
	uk4v8pBLzJiu6v8+laAFR0MlvjQU28ftLTD6gh8jXKQGYpzeqSDVPnKHPdqSPsRNM2RoelAAfro
	ZGTjCUXDsXNoTXL93dM0vi09vXQMuMNOvFQEkAzK1gZiTAhoaXAuQnpQF97qladsEbWwZWG07Iy
	xSO1aRJ434x4R7n29vHQClpC5njiQRQ0TefcPq+VtSpbBHDLmfnT+OlNrWosZ1z/OxdkhfaYdN0
	x2+IiAcBVrokiakXYZhM5IazWt83rqnJRKdvVqHupOY/bMCCWusOyanHwqN3ch0ZkOF6/JZgfsp
	EjUCE0r3kMcYq3NfM5g1VlPywEtTneaaq+GCII79F0L98f4NId08NmXi/SLgu/2hXfKuDN2cfXx
	xwOtC+zl6nT7FCwclu6Gt/HK7jh65GqLWyM3kxWnCvA5DnZhYp9MR/qmHcg0HFxglXSBNv01ugj
	b/vM2s4foxpjftzadW4lrqiOeWrD0IpXfXRSuXylDV1TExcNdvzppGr4CYZGq4AJC6wJZYWnOX+
	/XTirztsDXqAN00BuovWlKD+j7LdcuGckeiNLzwGgKMBXZjmmle8XhixC/ZY=
X-Received: by 2002:a05:693c:87cb:20b0:38c:910d:96c with SMTP id 5a478bee46e88-38c911c4c8cmr3824937eec.3.1798004468940;
        Tue, 22 Dec 2026 21:41:08 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3927a5sm37910228eec.22.2026.12.22.21.41.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:41:08 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: fstests@vger.kernel.org
Cc: Zorro Lang <zlang@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	Jeff Layton <jlayton@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Lukas Herbolt <lukas@herbolt.com>,
	dennylin0707@gmail.com,
	kernel test robot <yi1.lai@intel.com>
Subject: [PATCH fstests] src/locktest.c: don't expect F_SETDELEG to succeed right after a recall
Date: Wed, 23 Dec 2026 05:38:17 +0000
Message-ID: <20261223053817.98843-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

generic/786 and generic/787 fail with the proposed kernel series
"filelock: share nfsd's delegation recall filter".

The file and directory delegation tests reuse the same inode across
several subtests. When one subtest triggers a recall, the next may
try to acquire another delegation on the same inode. With the series,
F_SETDELEG returns EAGAIN for about 30 to 60 seconds after the
recalled delegation is removed.

Remove the file or directory after a recall so that the next subtest
uses a new inode. Reopen the directory on the client so that its
file descriptor refers to the new directory. Restore the original
file sizes before the two truncate tests.

The series uses Bloom filters to track recalls, so false positives
can cause F_SETDELEG to return EAGAIN even on a new inode. If an
attempt to acquire a delegation is expected to succeed but fails
with EAGAIN, retry once a second for up to 70 seconds to allow the
filter entry to expire.

Reported-by: kernel test robot <yi1.lai@intel.com>
Closes: https://lore.kernel.org/oe-lkp/20261223091541.29d0d150-lkp@intel.com
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
The kernel series is "[PATCH v7 00/10] filelock: share nfsd's
delegation recall filter":
https://lore.kernel.org/r/20261218104355.47010-1-dennylin0707@gmail.com

 src/locktest.c | 57 +++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 50 insertions(+), 7 deletions(-)

diff --git a/src/locktest.c b/src/locktest.c
index d0264c9..70e9ef5 100644
--- a/src/locktest.c
+++ b/src/locktest.c
@@ -785,6 +785,7 @@ static int64_t filedeleg_tests[][6] =
 	{5,	CMD_WAIT_SIGIO,	5,		0,	PASS,		CLIENT	},
 	{5,	CMD_CLOSE,	0,		0,	PASS,		SERVER	},
 	{5,	CMD_CLOSE,	0,		0,	PASS,		CLIENT	},
+	{5,	CMD_UNLINK_S,	0,		0,	PASS,		SERVER	},
 
 	/* Get SIGIO when write deleg is broken by read */
 	{6,	CMD_OPEN,	O_RDWR,		0,	PASS,		CLIENT	},
@@ -795,6 +796,7 @@ static int64_t filedeleg_tests[][6] =
 	{6,	CMD_WAIT_SIGIO,	5,		0,	PASS,		CLIENT	},
 	{6,	CMD_CLOSE,	0,		0,	PASS,		SERVER	},
 	{6,	CMD_CLOSE,	0,		0,	PASS,		CLIENT	},
+	{6,	CMD_UNLINK_S,	0,		0,	PASS,		SERVER	},
 
 	/* Don't get SIGIO when read deleg is taken by read */
 	{7,	CMD_OPEN,	O_RDONLY,	0,	PASS,		CLIENT	},
@@ -815,24 +817,29 @@ static int64_t filedeleg_tests[][6] =
 	{8,	CMD_WAIT_SIGIO,	5,		0,	PASS,		CLIENT	},
 	{8,	CMD_CLOSE,	0,		0,	PASS,		SERVER	},
 	{8,	CMD_CLOSE,	0,		0,	PASS,		CLIENT	},
+	{8,	CMD_UNLINK_S,	0,		0,	PASS,		SERVER	},
 
 	/* Get SIGIO when Write deleg is broken by Truncate */
 	{9,	CMD_OPEN,	O_RDWR,		0,	PASS,		CLIENT	},
+	{9,	CMD_TRUNCATE,	FILE_SIZE,	0,	PASS,		CLIENT	},
 	{9,	CMD_SETDELEG,	F_WRLCK,	0,	PASS,		CLIENT	},
 	{9,	CMD_GETDELEG,	F_WRLCK,	0,	PASS,		CLIENT	},
 	{9,	CMD_SIGIO,	0,		0,	PASS,		CLIENT	},
 	{9,	CMD_TRUNCATE,	FILE_SIZE/2,	0,	PASS,		CLIENT	},
 	{9,	CMD_WAIT_SIGIO,	5,		0,	PASS,		CLIENT	},
 	{9,	CMD_CLOSE,	0,		0,	PASS,		CLIENT	},
+	{9,	CMD_UNLINK_S,	0,		0,	PASS,		SERVER	},
 
 	/* Get SIGIO when Read deleg is broken by Truncate */
 	{10,	CMD_OPEN,	O_RDONLY,	0,	PASS,		CLIENT	},
+	{10,	CMD_TRUNCATE,	FILE_SIZE/2,	0,	PASS,		SERVER	},
 	{10,	CMD_SETDELEG,	F_RDLCK,	0,	PASS,		CLIENT	},
 	{10,	CMD_GETDELEG,	F_RDLCK,	0,	PASS,		CLIENT	},
 	{10,	CMD_SIGIO,	0,		0,	PASS,		CLIENT	},
 	{10,	CMD_TRUNCATE,	FILE_SIZE/2,	0,	PASS,		SERVER	},
 	{10,	CMD_WAIT_SIGIO,	5,		0,	PASS,		CLIENT	},
 	{10,	CMD_CLOSE,	0,		0,	PASS,		CLIENT	},
+	{10,	CMD_UNLINK_S,	0,		0,	PASS,		SERVER	},
 
 	/* Get SIGIO when Read deleg is broken by Chmod */
 	{11,	CMD_OPEN,	O_RDONLY,	0,	PASS,		SERVER	},
@@ -842,6 +849,7 @@ static int64_t filedeleg_tests[][6] =
 	{11,	CMD_CHMOD,	0644,		0,	PASS,		CLIENT	},
 	{11,	CMD_WAIT_SIGIO,	5,		0,	PASS,		SERVER	},
 	{11,	CMD_CLOSE,	0,		0,	PASS,		SERVER	},
+	{11,	CMD_UNLINK_S,	0,		0,	PASS,		SERVER	},
 
 	/* Get SIGIO when file is unlinked */
 	{12,	CMD_OPEN,	O_RDONLY,	0,	PASS,		SERVER	},
@@ -907,9 +915,12 @@ static int64_t dirdeleg_tests[][6] =
 	{3,	CMD_WAIT_SIGIO,	5,			0,	PASS,		SERVER	},
 	{3,	CMD_UNLINK,	0,			0,	PASS,		SERVER	},
 	{3,	CMD_CLOSE,	0,			0,	PASS,		SERVER	},
+	{3,	CMD_UNLINK_S,	0,			0,	PASS,		SERVER	},
 
 	/* Get SIGIO when dir lease is broken by unlink */
 	{4,	CMD_OPEN,	O_DIRECTORY|O_RDONLY,	0,	PASS,		SERVER	},
+	{4,	CMD_CLOSE,	0,			0,	PASS,		CLIENT	},
+	{4,	CMD_OPEN,	O_DIRECTORY|O_RDONLY,	0,	PASS,		CLIENT	},
 	{4,	CMD_CREATE,	0,			0,	PASS,		SERVER	},
 	{4,	CMD_SETDELEG,	F_RDLCK,		0,	PASS,		SERVER	},
 	{4,	CMD_GETDELEG,	F_RDLCK,		0,	PASS,		SERVER	},
@@ -917,9 +928,12 @@ static int64_t dirdeleg_tests[][6] =
 	{4,	CMD_UNLINK,	0,			0,	PASS,		CLIENT	},
 	{4,	CMD_WAIT_SIGIO,	5,			0,	PASS,		SERVER	},
 	{4,	CMD_CLOSE,	0,			0,	PASS,		SERVER	},
+	{4,	CMD_UNLINK_S,	0,			0,	PASS,		SERVER	},
 
 	/* Get SIGIO when dir lease is broken by rename */
 	{5,	CMD_OPEN,	O_DIRECTORY|O_RDONLY,	0,	PASS,		SERVER	},
+	{5,	CMD_CLOSE,	0,			0,	PASS,		CLIENT	},
+	{5,	CMD_OPEN,	O_DIRECTORY|O_RDONLY,	0,	PASS,		CLIENT	},
 	{5,	CMD_CREATE,	0,			0,	PASS,		SERVER	},
 	{5,	CMD_SETDELEG,	F_RDLCK,		0,	PASS,		SERVER	},
 	{5,	CMD_GETDELEG,	F_RDLCK,		0,	PASS,		SERVER	},
@@ -928,9 +942,12 @@ static int64_t dirdeleg_tests[][6] =
 	{5,	CMD_WAIT_SIGIO,	5,			0,	PASS,		SERVER	},
 	{5,	CMD_UNLINK,	1,			0,	PASS,		CLIENT	},
 	{5,	CMD_CLOSE,	0,			0,	PASS,		SERVER	},
+	{5,	CMD_UNLINK_S,	0,			0,	PASS,		SERVER	},
 
 	/* Get SIGIO when dir lease is broken by symlink */
 	{6,	CMD_OPEN,	O_DIRECTORY|O_RDONLY,	0,	PASS,		SERVER	},
+	{6,	CMD_CLOSE,	0,			0,	PASS,		CLIENT	},
+	{6,	CMD_OPEN,	O_DIRECTORY|O_RDONLY,	0,	PASS,		CLIENT	},
 	{6,	CMD_SETDELEG,	F_RDLCK,		0,	PASS,		SERVER	},
 	{6,	CMD_GETDELEG,	F_RDLCK,		0,	PASS,		SERVER	},
 	{6,	CMD_SIGIO,	0,			0,	PASS,		SERVER	},
@@ -938,9 +955,12 @@ static int64_t dirdeleg_tests[][6] =
 	{6,	CMD_WAIT_SIGIO,	5,			0,	PASS,		SERVER	},
 	{6,	CMD_UNLINK,	0,			0,	PASS,		CLIENT	},
 	{6,	CMD_CLOSE,	0,			0,	PASS,		SERVER	},
+	{6,	CMD_UNLINK_S,	0,			0,	PASS,		SERVER	},
 
 	/* Get SIGIO when dir lease is broken by mknod */
 	{7,	CMD_OPEN,	O_DIRECTORY|O_RDONLY,	0,	PASS,		SERVER	},
+	{7,	CMD_CLOSE,	0,			0,	PASS,		CLIENT	},
+	{7,	CMD_OPEN,	O_DIRECTORY|O_RDONLY,	0,	PASS,		CLIENT	},
 	{7,	CMD_SETDELEG,	F_RDLCK,		0,	PASS,		SERVER	},
 	{7,	CMD_GETDELEG,	F_RDLCK,		0,	PASS,		SERVER	},
 	{7,	CMD_SIGIO,	0,			0,	PASS,		SERVER	},
@@ -948,18 +968,24 @@ static int64_t dirdeleg_tests[][6] =
 	{7,	CMD_WAIT_SIGIO,	5,			0,	PASS,		SERVER	},
 	{7,	CMD_UNLINK,	0,			0,	PASS,		CLIENT	},
 	{7,	CMD_CLOSE,	0,			0,	PASS,		SERVER	},
+	{7,	CMD_UNLINK_S,	0,			0,	PASS,		SERVER	},
 
 	/* Get SIGIO when dir lease is broken by chmod */
 	{8,	CMD_OPEN,	O_DIRECTORY|O_RDONLY,	0,	PASS,		SERVER	},
+	{8,	CMD_CLOSE,	0,			0,	PASS,		CLIENT	},
+	{8,	CMD_OPEN,	O_DIRECTORY|O_RDONLY,	0,	PASS,		CLIENT	},
 	{8,	CMD_SETDELEG,	F_RDLCK,		0,	PASS,		SERVER	},
 	{8,	CMD_GETDELEG,	F_RDLCK,		0,	PASS,		SERVER	},
 	{8,	CMD_SIGIO,	0,			0,	PASS,		SERVER	},
 	{8,	CMD_CHMOD,	0775,			0,	PASS,		CLIENT	},
 	{8,	CMD_WAIT_SIGIO,	5,			0,	PASS,		SERVER	},
 	{8,	CMD_CLOSE,	0,			0,	PASS,		SERVER	},
+	{8,	CMD_UNLINK_S,	0,			0,	PASS,		SERVER	},
 
 	/* Get SIGIO when dir lease is broken by mkdir */
 	{9,	CMD_OPEN,	O_DIRECTORY|O_RDONLY,	0,	PASS,		SERVER	},
+	{9,	CMD_CLOSE,	0,			0,	PASS,		CLIENT	},
+	{9,	CMD_OPEN,	O_DIRECTORY|O_RDONLY,	0,	PASS,		CLIENT	},
 	{9,	CMD_SETDELEG,	F_RDLCK,		0,	PASS,		SERVER	},
 	{9,	CMD_GETDELEG,	F_RDLCK,		0,	PASS,		SERVER	},
 	{9,	CMD_SIGIO,	0,			0,	PASS,		SERVER	},
@@ -967,9 +993,12 @@ static int64_t dirdeleg_tests[][6] =
 	{9,	CMD_WAIT_SIGIO,	5,			0,	PASS,		SERVER	},
 	{9,	CMD_RMDIR,	0,			0,	PASS,		SERVER	},
 	{9,	CMD_CLOSE,	0,			0,	PASS,		SERVER	},
+	{9,	CMD_UNLINK_S,	0,			0,	PASS,		SERVER	},
 
 	/* Get SIGIO when dir lease is broken by rmdir */
 	{10,	CMD_OPEN,	O_DIRECTORY|O_RDONLY,	0,	PASS,		SERVER	},
+	{10,	CMD_CLOSE,	0,			0,	PASS,		CLIENT	},
+	{10,	CMD_OPEN,	O_DIRECTORY|O_RDONLY,	0,	PASS,		CLIENT	},
 	{10,	CMD_MKDIR,	0,			0,	PASS,		SERVER	},
 	{10,	CMD_SETDELEG,	F_RDLCK,		0,	PASS,		SERVER	},
 	{10,	CMD_GETDELEG,	F_RDLCK,		0,	PASS,		SERVER	},
@@ -1165,6 +1194,8 @@ int do_open(int flag)
 
     if (!(flag & O_DIRECTORY))
 	flags |= O_CREAT;
+    else if (create_directory() == FAIL)
+	return FAIL;
 
     if(debug > 1)
 	fprintf(stderr, "do_open %s 0x%x\n", filename, flags);
@@ -1278,9 +1309,9 @@ int do_unlink_self(void)
 {
 	int ret;
 
-	ret = unlink(filename);
+	ret = remove(filename);
 	if (ret < 0) {
-		perror("unlink");
+		perror("remove");
 		return FAIL;
 	}
 	return PASS;
@@ -1393,6 +1424,21 @@ static int do_deleg(int cmd, unsigned short arg, int expected)
     return(ret==0?PASS:FAIL);
 }
 
+static int do_setdeleg(unsigned short arg, int expected_result)
+{
+    int time = 70;
+    int ret;
+
+    ret = do_deleg(F_SETDELEG, arg, 0);
+    while (ret == FAIL && expected_result == PASS && arg != F_UNLCK &&
+	   saved_errno == EAGAIN && time--) {
+	sleep(1);
+	ret = do_deleg(F_SETDELEG, arg, 0);
+    }
+
+    return ret;
+}
+
 int do_close(void)
 {	
     if(debug > 1) {
@@ -1598,9 +1644,6 @@ main(int argc, char *argv[])
 
     filename=argv[optind];
 
-    if (run_dirdelegs && create_directory() == FAIL)
-	    exit(1);
-
     if (debug)
 	fprintf(stderr, "Working on file : %s\n", filename);
 
@@ -1832,7 +1875,7 @@ int run(int64_t tests[][6], char *descriptions[])
 			    result = do_truncate(tests[index][OFFSET]);
 			    break;
 			case CMD_SETDELEG:
-			    result = do_deleg(F_SETDELEG, tests[index][ARG], 0);
+			    result = do_setdeleg(tests[index][ARG], tests[index][RESULT]);
 			    break;
 			case CMD_GETDELEG:
 			    result = do_deleg(F_GETDELEG, tests[index][ARG], tests[index][ARG]);
@@ -1982,7 +2025,7 @@ int run(int64_t tests[][6], char *descriptions[])
 		    result = do_truncate(ctl.offset);
 		    break;
 		case CMD_SETDELEG:
-		    result = do_deleg(F_SETDELEG, ctl.offset, 0);
+		    result = do_setdeleg(ctl.offset, ctl.result);
 		    break;
 		case CMD_GETDELEG:
 		    result = do_deleg(F_GETDELEG, ctl.offset, ctl.offset);
-- 
2.43.0

