Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106873;
	b=yCkijs7MEwOq3cJrK99yRwEsrrzoHzzyZBXDwR4nF0CMoC6ERF1I9wWdOdgwTW3qq7yK
	 9/cv+cV8g3CfQa514HtV2AFC6mz/OiG6kf7lk9euKIu2eS80ZBTCps8o679ozzVEknoPr
	 dHFco98kQowSniHhOR9QeEVDm91rluCnto4hIW0AH6YWgGdUjyf/b4SYyGy+nRvpLV1mP
	 mnPFss3Q/d2Ph0AuWhJPhK8Kw64qYxtf0w4uYX12Kj5Xba8ALSDD2NOHTYStUoI1t4O+f
	 qLUVJ41ZoaU/FRnaylFczWQ2wAFNk2bEYn4Td1FLA8vYoqxFd30Xyz/YKJ9ziWw4c+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4UOJVYPHrpIZYA6bfH10ZLc1TQ9YjFUnZ46MNI7ostA=;
	b=Mem2QtSb1TsWHuDcqvIyUmKfgC1SAB04TuaOLNlQmMiLBt5yJilU3ShpCjWwJS++WZEz
	 Esjsj0BcojuCGupHHGBP/i+vTuHFgl3l/+mffeQvEo62oMsrzvYklcErPBxzzkLJ/JV76
	 +t0bY9cCGLbZ+8pR/ql6TdNtw1cFBNr2+adr3utUQRlmcXdup2j+sxljqjDdLtRouaHRk
	 XEahyc1tu8dIRbfkUZMrbjv38q1fvYw8NvTwbBFGmH0hykVslUnr0SbmH0gOScsPyxIsT
	 o2GIA2ULJ5y+QWzpql3ZZ8asvbcDE6G6FHcaGCgt8hOuNXiq9ACuArrD0A3ni20LPPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GL2BsShb;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C1D0606A31F
	for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 10:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C1D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GL2BsShb
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so23732365e9.2
        for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 02:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106871; x=1798711671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4UOJVYPHrpIZYA6bfH10ZLc1TQ9YjFUnZ46MNI7ostA=;
        b=GL2BsShbXO6k6on82V/M20001BHi09hpdwJMr1Z4Rd56rATprNgXQqzGFzlcTyBoJ8
         vqdzZ6g8neZ4xrGansiolblFDNc1Jccv8nLeyGHR5Bx5mELskd93PrgZ+05pQguW1B4g
         p2HhPSiOD1BCzxTRLEdLWCwtiVUO+qtu6xe6K5vabDZDBWyBB0GHSxpSQthz4jABnilr
         QYsmGSkswW/J+xGMdBIyutG27vWNIAXSu74OcWxLhKZ2wpU+aMtV2etYBP/9FAVGnfe2
         Q37tEvXowI6YOrsgmbKcU+5aIhBxDyOzTabIQ0buD+lJv0fUUcHcwTtKaLqCVNBScdTB
         hXiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106871; x=1798711671;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UOJVYPHrpIZYA6bfH10ZLc1TQ9YjFUnZ46MNI7ostA=;
        b=f/gXTDL/DBWIw7RtjtbRQ80Pkmvpu5q8MigRhVyAtbFd+a7SxVptAYp8Q0P+zeVuNc
         GjXWLmFhmOsUVkGv3nHKj3MjfAcojCLqf2Gx8zmAQdJBDNBwIurmbgL/rV7Niil6VLvk
         V04V1vt6LHFWOaqTINETzQER4kefS5IdI21MILIYz7kKEWtDhMg7O3zkaK4w2fFooehc
         3pkULuaKANXopkabXQ/cF4Tm5DP3WxOQaqqtIr8ZFgBEj9jlF4O3Hp/EjLy4XOd9QtpE
         +fyY8XXJDdhiAgqAiTlbTQ4KBQtDXlgGSjaWtytxXaOr1ee3xw++dcrmKO5yEAueR2Vc
         pp9Q==
X-Gm-Message-State: AB4q+uGAXoclfOL+sogu8VFmCj995orNedRItuQ6GhQAjdPNNGKRXv5v
	AalrsHOzCoJ+GRbV57bCaV2TLougYmGsfrB8oz9n/S1df56l+9E/S11D/022AXjH
X-Gm-Gg: AZFdTZe9/BS5XXEFBCHXh+Jcp6U8tRipOkhudk1KPsEG/cioj9EyVQtAj8TSXsPMtW3
	GW/HoFUuRcrpsulM2PXPyr2UPPppS03JTkQwmgw78by9mQ232uQIpIA706YE5aPZo3CZNyVKblO
	g9ViXAAEB+CK2ox0H7RNqsHl+HpPYQcuzhQ8HU9pZWdbhs/l74PLxr0qC835ydx8aM5ql0SIqm/
	Jrb30dguSlWR/ZJctchfpEtLyNWdinRHbhjQPe11ueh9Mcm5x5qiuzaSKY4C07g5zg1EUgaw5Yt
	A0h1b6V/Q0uAvu4pRjXURCPVo+/mF40IjCnxeXQ9sjf+R97chDmHzWf1z532B/58S9+hEOv7fIf
	r30as/e9ssVUoAi0x9HfVnOSpPf8/zZqyFRceJwMYfIg8zmYpN5qeZpRaDF5IJN6BEbvSEWVlrh
	15DwLd6Y7pfnYP1/5UOqPzyPcDkLlbXVCdPkim9BRvMid71WMOT/HUKtsd/3or5LuIukJnPJbjd
	Vc395/Wrwd+6seHGrbLoc3z0hP5N6nJFTOSTiS8wp2GlMT1XtpM3dgVuDSwTh3CduW7NO3HWdUK
	TAR8Mi/mdjXEzzLf//o2RrOdib7HwzfbAGOCUh+zb1Ja6IqYILN3Ju6WNGsFNQstgK3weuP2pbS
	AlKp+/HpKjP82H/Xl4uPxPs2H3+Xw1IB0FrLbA56Z9Q==
X-Received: by 2002:a05:600c:e546:b0:4bd:ad09:abff with SMTP id 5b1f17b1804b1-4bdcf8b0943mr104454335e9.19.1798106871533;
        Thu, 24 Dec 2026 02:07:51 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm374226815e9.1.2026.12.24.02.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:07:51 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests 0/2] btrfs: test RAID read repair and degraded RAID5 reads
Date: Thu, 24 Dec 2026 11:07:48 +0100
Message-ID: <20261224100750.564578-1-caberliner@gmail.com>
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

Christoph Berliner (2):
  btrfs: test read repair with a different bad block on each mirror
  btrfs: test degraded RAID5 read with a bad block on another device

 tests/btrfs/369     | 103 ++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/369.out |   2 +
 tests/btrfs/370     |  83 +++++++++++++++++++++++++++++++++++
 tests/btrfs/370.out |   2 +
 4 files changed, 190 insertions(+)
 create mode 100755 tests/btrfs/369
 create mode 100644 tests/btrfs/369.out
 create mode 100755 tests/btrfs/370
 create mode 100644 tests/btrfs/370.out

-- 
2.98.0

