Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418489;
	b=uIZIWzNuP/buwDqdU9X3j23mvwhh0SxX7KJicAqCQD3UnWtxsx214AjdWemcZNwaMmxi
	 npE/nRxTHr605vmWLmywiaU49nvjnM51nRm6hlgPNbWHBvJ1ZjZ8YaT2M9dtZV7eCcxQ2
	 E0IZGMFENhbWmQL2Pk7cDHyKtexP1q1rREAI9HQ/Yp8Q9jQZ4noKgfoG6x5qpRr7s0mwb
	 pcnXP3dEQHYnaPj9bJDM8LL2i6gluCym9OYaZl3oE9piBybawjhQZ+OKBbFnEEmJ7dMqk
	 o8YZvGxtYXUrLD6Xm2qBBUjxntdWmcd0A56k7WN5VKRokhCLLzzS25U9P49c0WKrzJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Kpp6c5BhXJQVlThKwcgm9vGKIKPZI+3f3Bfn/BGE92E=;
	b=qwzvZNwFKVk6F9bC/0aBSGzCIguoobi0YT9RIbJAH26G7068fBLttKnL76JUyqwoccbh
	 iBXdPEq0qiE/m5YBvHc1n5MIcNXaNSyMEkhiY5ZV/rWq10Ymhb+Y1nrOhxSv3CMxJeKfB
	 +MQGvOmFs/BXu3i8V/6FL6bAWblDsLmbj37UYJgHbjgrmf4MZOMyRXOHuwqf5RAHQ6J8U
	 vCO+CJiap2bB0E9Q1mPLr2nXRL/A2H/WYoL3FdpRcsP4kDgssMQWCsaN+D+5hwnAoVwkw
	 /XVjN/FnDGOytQ7bJuWgLCcRiEbcEpdBUQuSRPPw/CSyJdJcGXkvvf7aWocvB/thiMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bpTwM6YM;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3CF606A685
	for <fstests@vger.kernel.org>; Wed, 16 Dec 2026 10:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B3CF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bpTwM6YM
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8d1aec63541so811127b3a.3
        for <fstests@vger.kernel.org>; Wed, 16 Dec 2026 02:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418486; x=1798023286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kpp6c5BhXJQVlThKwcgm9vGKIKPZI+3f3Bfn/BGE92E=;
        b=bpTwM6YMziUd0eT1j4Z1/gpi39UwINl944ADAU1+7vmtXVRR24q27L61PWAbi1Tifk
         16vOWKYyqmEfcjRsj7fnU7ure7PjVjZ4XHew2b/m5yJJskvyIAVXtRZE2k7Bzd+KWtj7
         yGXcMD+/r/h8PvIYy3htbUEbSe7xX7eWFhcCn66z5ZRl5+6VUPosgVNEE6SI5TTrtvYp
         FAT31rFLFgIe6gYYiwpWL2DAFzv9egZmRrMJ4XZgh9qIFl6JiAhmi1WTfqnOcmfRZYNf
         uR4SfOPvsyFNzECMAFzGvk7h0dvTaPG5yX2h1xTA8O7xrOqd43EY6DxFlIDNZ4cjOkC0
         wh+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418486; x=1798023286;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kpp6c5BhXJQVlThKwcgm9vGKIKPZI+3f3Bfn/BGE92E=;
        b=sL3wAl56tDo9jKWbVdfeJZRs0SZOYKkUBXt5/y0+VSZMFuJLDg+HOFsP2+mZEGo5yO
         XaBzlIpMcINsqlo+ZeoA4X60tdabh+OSxZs22yXkPIj0Czgrq0UhNviMherQPDn+uKP9
         R9fko+pXFpytGWnrw7E+Jz9+LMEsLSjVqO9Ihrv6nMr2/ug2q/hlAJ/4ha53HJzt5EV0
         tq4oLjIIo31GWjR5JwCkHiPOlRFFVimerCIGpXIpaV0PgslTk7TzC41FafmRf4ECR2+k
         wxGR+GPrUW/2evjxd78nSMqQTMmUheFWgtO0ubtLyPGe+zQnOT+cWX72IPIILtUGXoTd
         E5Xg==
X-Gm-Message-State: AB4q+uG1Y+vXs3+pJfh1bxkT5NpSjG4bQfjLQ9Q0E1F7Fdnmvq9p0Fdp
	GYSFpP6S6qOIW6krO6Zj/xRSryyZ1u+WiQF72AIceazfj0kWA9AHm5bunOlLU/znMkMltfyod1X
	8PKfKrm/HoQ==
X-Gm-Gg: AZFdTZdqpv9KkVFyHvvLiJHxYh1pp3U5AmrrXZH+/Han6mJwFRub3nRV/alVgceosxm
	pvJfwedjhdmxO/OsPx2+PRV9IHURWN3K/OMZGkB0vSZ86CzisYZHPb49lBQ6lqaJ2hns3wcCd//
	toR3bToVGFbRzjiCUtmUMoS2o5yRc7g0Jtac1I4iX95G3BBjA3U+yZsqFNZ7sGuy2xTENOZhUYJ
	zCqqp82m6Y++BxCDIOrPcI6GE735CoumrC0iLtLJX1upfSw3W2GyLJSTg/Fs153OLFiaIJ4EEX9
	IStBOzU5eO9mWn4gLv8kJOB9AX/l23ZXmumukNE83MCWC40RrWRJs5JOScEIkaw1qPLq3lOeNmp
	f7oWfm4zszLPy9MmC4Le8I9E2e7B5ZFadGwb5zNNktYDUG36AykSYQgnlJKg1+7stUYreIDs53W
	gxWP+F/ZFuw5dP47n88/dJHuHb8GN2daypbiOyZini9YWyvdVkfOs+mVT81B0rJ3/w+b9MQYBNp
	cx/OrxfuVcjEeDU44VEGsmD/ppzAtCZqTLVfq+AGhwnZ0jvUPXsRLz/E17Bo7KzAbtgOMMvsk5D
	w/Jk/J/OujcQs/jGmHaRXoR0HBlCpyBYMwOjjrw/fKjiLBFb5Nk2ortnj35JfIvNHjOAGin9pol
	Msr46SVQFXEbzRco=
X-Received: by 2002:a05:6a00:4506:b0:8e4:bdfa:20ef with SMTP id d2e1a72fcca58-8f0a3906493mr1481973b3a.38.1797418486021;
        Wed, 16 Dec 2026 02:54:46 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm4761873b3a.53.2026.12.16.02.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:54:45 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: fstests@vger.kernel.org
Cc: Zorro Lang <zlang@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	David Howells <dhowells@redhat.com>
Subject: [PATCH 0/2] add a test for statx() STATX_PROJID
Date: Wed, 16 Dec 2026 03:52:35 -0700
Message-ID: <20261216105434.1376465-1-adilger@dilger.ca>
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

Add a test for the new STATX_PROJID statx() mask bit and the
STATX_ATTR_PROJINHERIT attribute, posted to linux-fsdevel as
"[PATCH 0/5] statx: add STATX_PROJID to return project ID".

The first patch teaches src/stat_test to check stx_projid and the
projinherit attribute.  The second adds generic/812, which sets project
IDs and PROJINHERIT with xfs_io, and checks that statx() reports them,
that new files and directories inherit them, that 32-bit IDs work, and
that the values match FS_IOC_FSGETXATTR before and after a remount.

The test is skipped when the kernel or filesystem does not return
STATX_PROJID.  With the kernel series it passes on ext4, xfs and f2fs;
it fails on all three with a kernel that does not copy stx_projid out,
and is skipped on v6.18.  generic/423, which also uses stat_test,
still passes.


Andreas Dilger (2):
  src/stat_test: check stx_projid and STATX_ATTR_PROJINHERIT
  generic: test statx() project ID reporting

 src/stat_test.c       |  12 +++++
 src/statx.h           |   6 ++-
 tests/generic/812     | 104 ++++++++++++++++++++++++++++++++++++++++++
 tests/generic/812.out |   2 +
 4 files changed, 123 insertions(+), 1 deletion(-)
 create mode 100755 tests/generic/812
 create mode 100644 tests/generic/812.out


base-commit: 71641219a506ac62bfa231592394265ca812670e
-- 
2.43.0

