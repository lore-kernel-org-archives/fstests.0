Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113279;
	b=ZZzMSZx8mBuSCqp4s2Vtbt0xOV5iy9H9KPqyvzCKcpcE5bHvRHfeHKCld9Cd0I+Ii71U
	 5EtheKiuiPggIpewaGMrvTnguwMwtfhGtpUIopFxSPPPVVGKheXRrZRYSSOFFFJNBXd/C
	 zjSC/BMcZN+pOx/kZyrMhfqm/cvfvKfj50K5x/fC/UKDZzq1Y2/7S1DiRkEr8oMhnn67b
	 flfOBR4pGwwQyh8tCsI/LTUZOMHqhApAzwpBimS3n3UMNEfk8+HsdbPs0VZTYS3dFjbrU
	 PT1AiJNCPBTeTZWduKlbD9AySNe+GwfU8NVRb9wkFXV/G2PTwiEg1aF3bcn1BWk20oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XpULda+W3JcSTI5xObfmohaIMceIloUnIo2fIVLF7sk=;
	b=Fkuz6DFA/nu137CoO5l8u+McdDV6azgLkGJswQVgxff9/FCwzm2hYl/HtZscFcfwS1+i
	 +h0yTFpjT5AvL7AaDzqtXPepxVzb8N3+co2FilCZi8REHXK9WawookZXsGycGUNuZk+w9
	 9tkW9kJIpkGrudLZMtUlNWrNlTDDT+7o1QOACEX6lhRETd2dfgSsoIavdgblqpdLKgKuL
	 k7ZOlkSYax1lEGEOiEggeDxtdSj5FdK/psCUhEVska9uAtiM2GpANwIcjbD6HefKQvwFS
	 5atVyjOzpNs2bfKAT72c2A6ik+p/EfGNdqL0rEkQR4TcY30vbonPJBZkrkq53HRpKbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Nf9b7/mc";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E275606A31F
	for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 11:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E275606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nf9b7/mc
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so20476005e9.0
        for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 03:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113278; x=1798718078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XpULda+W3JcSTI5xObfmohaIMceIloUnIo2fIVLF7sk=;
        b=Nf9b7/mcRj0i9Pe4Z0S3Fx3NPETp9bSwKzjbAtFfRK/C6GSz3UqlrDkozbPhbSRFBy
         ZPAcA6FQu+J73xv1hYvKcMyK4NH3qbXZFOxZtP7qkPXz/bdcfx0KXHi01rmDE59+xgTL
         vcmUPcRylT4VrCfLW1oKaI8xThD4fs382KO9aF78bMCRT1Tbkg6+B4wdZTd3+MGyQJEf
         9CwTvb9y1IEr9yy9MLDycFm4JE07ij1wVJ4PrW9YKQOGN/QAnWmk4swZhX/fWRI4nH8N
         sb3Wc9WoYu/ssSri3bAanE3wtV6wEa0A8tYe9dBzESRqSXnYIQoWmharyBE8fV94SvYl
         3D7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113278; x=1798718078;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XpULda+W3JcSTI5xObfmohaIMceIloUnIo2fIVLF7sk=;
        b=qrzg3UOeFYfmpKPB7v/0u6Bw7Pws9Tc28JAkwO+JcPmB6XjuUBU0JzxE+70vFbRZ1V
         5gvgIvwCD3JbCuh1qqBuX/+3gvtnHuAqOfqqJ75/Z0kYqcspmqTRTL1gif7ja14bxQ5j
         DH8EX5M/oFFaT3fo9AE1FFixSbz70qf+K3DCvQCXpmACFRC9TOfhcPZiVC4xaxiTBIqJ
         pv+CJnXIK69A9jAmRdbg0rify7t3J5nldQhMWqb3mFAVLeLyMf7+HYdMliZO4qsLeXWl
         a1FWqTNoTaC9xHUVQYZIbICVA5BJSV3OVepQ/eWAW4cFAmSYg8oP6dbdhOvU61V+FKjE
         xhOA==
X-Gm-Message-State: AB4q+uGkpq7JwFoexK25PhUgE1EymF/2AByEBovXxbIsEt6NmQ2i0G9P
	FbnH1ifYhXT1DcwoyP9+pmb2Uf2tk0LPGUIoQ4qaPGaSYN4xgm1QS2sRaRXMu6vb
X-Gm-Gg: AZFdTZdw8VwwQjDIgd7V8Egm/i3olGIekAgbCEr2Nyr61TAdfK4ya3H8rXrIWKjWuC2
	KEe31CjEc8auRzZ/lJdWe6OCHfh/uFTCUNmPtWzOLK8IEUhguqaJLgxFo8IPmYuqsGn5x3kXJXy
	ezlFOi+QIwkZamEtxdMtqi+yaUhUUih+zG2ULjc7mAi8yOOMH0u3mzSbz2dOoCm7ukYf0RJhhzb
	kS6mcKKyZ0DJ58KxYqp0ebUXWgspUR/FXiNEEKMg8+RBReXIKkAi19cP88NV0T9+X1+Y0DMYIGr
	yPNA7M5gxaF05UdBykq87tKZCOkca7Y8B122XhuHYQSF9Q7oNARr7EDq7apzdeSviVsya6yLvWi
	xM5NwhgouDZnKPxE5aUs1L/szL4AvRj+SbHx6P1fSYWNHkP9dosAwONpvk0ivIy/rPyzYGPKgsq
	W/mPYpg6EQ8pKJ7ra5rs/GnRoUCRecQ+//l4lHGSQEd29dD3Kreknc6N7apJvdKDrcIaHM2o4Cr
	2LJLozwhZiPpkd9kPSZLBKhs6dAefiEHZvHhV6uFpKJJg+qVhNU/tK7MubUpoMf4poZa6tnOYyt
	/6bvYl+V1zYY5tcmw7Eo4SJPLCQW/tV7eUqBXwKkzajhFqew6EFC4by/rufleCtJaWKaRjXIsGs
	VLT9VlD6ymslBL85xPSuu/EozB+EWF0aNbBVONhVZYgmk7BmHSYtZPphlY76i1Nw=
X-Received: by 2002:a05:600c:4f4a:b0:4bd:b570:c596 with SMTP id 5b1f17b1804b1-4bdcf8ba046mr153499775e9.11.1798113277586;
        Thu, 24 Dec 2026 03:54:37 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm118344025e9.4.2026.12.24.03.54.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:54:37 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests v2 0/2] btrfs: test RAID read repair and degraded RAID5 reads
Date: Thu, 24 Dec 2026 12:54:34 +0100
Message-ID: <20261224115436.876387-1-caberliner@gmail.com>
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

Both tests fail on an unfixed kernel. The fixes are in this kernel series,
patch 3 for btrfs/369 and patch 2 for btrfs/370:

  [PATCH v3 0/4] btrfs: raid56: read less for rebuilds
  https://lore.kernel.org/linux-btrfs/20261224100735.564359-1-caberliner@gmail.com/

Changes since v1:
btrfs/369, all to address the comments from Sashiko [1]:
- Use the logical block size of the device for dm-dust.
- Create the dust devices after the write, and get the physical offset with
  btrfs-map-logical, to support mixed block groups.
- Mount with the device option, and scan the devices again at the end.

btrfs/370 is unchanged. It still fails on devices with a logical block size
of 4K, as common/dmdust always uses 512 bytes.

v1: https://lore.kernel.org/linux-btrfs/20261224100750.564578-1-caberliner@gmail.com/
[1] https://sashiko.dev/#/patchset/20261224100750.564578-1-caberliner@gmail.com

Christoph Berliner (2):
  btrfs: test read repair with a different bad block on each mirror
  btrfs: test degraded RAID5 read with a bad block on another device

 tests/btrfs/369     | 99 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/369.out |  2 +
 tests/btrfs/370     | 83 +++++++++++++++++++++++++++++++++++++
 tests/btrfs/370.out |  2 +
 4 files changed, 186 insertions(+)
 create mode 100755 tests/btrfs/369
 create mode 100644 tests/btrfs/369.out
 create mode 100755 tests/btrfs/370
 create mode 100644 tests/btrfs/370.out

-- 
2.98.0

