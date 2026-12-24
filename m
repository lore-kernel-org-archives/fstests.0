Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113282;
	b=1bizL6aDaY9T95lGf1NGJn+g9u0hH/0WXxwrJ7Jka9TZZcl5ZaUNzLpza8wsrZi5IO90
	 wNN6V7yEg6RVQdpUU36VA9DKmyFFeqOTZ1zTD0DXPzrR4E/Uza1x2BH8UyuGqJXR7MtSx
	 he8Q8G9BoaC9wrfd7qOOiolMVoskI5TRz/w0Xk+bHcfXp2fmKBtS3P6/iGHF2RmZh2ENq
	 CpV+oxzSlTt8SO2KswkXbQdl0v5WuoTqze4GJC8qwDx6CqcYzVrlGO4rXOevOtK6Dr8CT
	 2oe9NWbgHgFkeML8FExIy6P/H5XrdBMREJmw3hRh0IDAETLS/NJ5M1FoCAe4MPqGH3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3jPKigUY2PmIEgeCpcVLfLHy+qT8LEg3kZsPN/k1Uj8=;
	b=D3V0iUBdvDZmvuJ0luOVxfvFWpZa0biTIcGWIxdgcx7ND8Q+8l7ZJIZmb7iPLecPOVYI
	 7QwwVtXNtabQnce79q0hYVzPd715HG3LBkb2dmlVX5kPmyC40N/AhOUYxO07jL3hPTODO
	 FUB4txeQUxrIpc5z6kNVwrlf8XD3XJtPeUmKu99ALealhFurJqHPUrSBEtSeAtNt/Gj7y
	 0hbxm4iCDKt7wXWcj6sTUkRVczqmsep9H77sNoN95O0xGPMhFOnhWFW6+QyB0Ymo69ZEa
	 tFZrhQcprpeu3qDR48RhFDstHRFRvMmL8B8Xun40MdkfEAvUAcllvQJg6/Z933dd29g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJH8s9Bj;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E66606A320
	for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 11:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11E66606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJH8s9Bj
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef23c94113so2030537f8f.1
        for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 03:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113280; x=1798718080; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3jPKigUY2PmIEgeCpcVLfLHy+qT8LEg3kZsPN/k1Uj8=;
        b=VJH8s9BjJOWfGL6I3IVEMRzUkWUDW09/YXa/Q9U0cUp9otP4byfe1qTZTPy7RYm/Zh
         J06OFNDHfRgM71bOc4VZjpZDO4x+Qyt8b4n3/rU9h0GEo9U3PLd2UXJoPcf+/Jm6nWDT
         lSM4bEFLwEmvMoHQ3WChDHJMuO6ueGk06rttW74ccTVsYtGSjedjiwzpPAa8/RfI4e+I
         oStbL8cdhMTpXLJjCHzB/bNe1S8XAMPlmW76hNo+j9DubGTb0Jmwg/oC0X8tYx07bZ4g
         wU/WYNeIyzwOS0mA7lnGCLBMA1ejwJw6udO21NmCZW1zGz5NZJbVIT+WGepqXUDCxHEj
         z9qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113280; x=1798718080;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3jPKigUY2PmIEgeCpcVLfLHy+qT8LEg3kZsPN/k1Uj8=;
        b=Blx05OPpHJ9559/HGBI3KAEImlRIfmtYj0d1E7iwVOFXSNVkMK+ABcx6UQlzG/VmPg
         AwK1t5OE0LxuQvDIZMtCrnBClxh3bw5c9jYVOTlwwRFjyikLJHm0fOGADzOm1FjB7YOK
         zv3dTBQH9OqkqDTZ8asz44j/PiSYuWbAqYxsw5l0qOFs3Ps1HGBYEBxyMov0WPdD4Op0
         /9rjJcSsxvrPbx66Zyep+MtD1RpoDlkIze7mPFWpLFmKdIrmeM/jVkd7kw7pG/EugFuY
         BjwyGBzqJz+FZBaGLbHGPoNSqfzb+fbvMyPHur/NvWrAs7Cgwh0PggLw41zQ8S2jV7Qz
         EGtQ==
X-Gm-Message-State: AB4q+uEH+huq5EG8pOOrlZSHjwbZokoBHXAJhg8HPdTDk+HXhYxDdW6c
	Oq/SvE1TKoiedViSFCPthhw/NcRYQ+1ujEgvIIyBmU57OZGxnC9QYYKIgZVD7wDw
X-Gm-Gg: AZFdTZcfyMwvIqWdBffddrF08M+w8VLsYWTFcT5EM9IDZz+/0GbbTg1W752jxo0I+wi
	kM8IYK+DUt4jq/FTFIiWPywdqWPzWA0mPSuGRcHh8rbHgygIZa5ov8EPT3Nl3QI12G6osJ4MFIz
	9750/q2cklqfNBtSEyC1jlxvrpgFcGt1ykZao/oJkupWiR8ELdOHI4PY3qbTuyt1S1Mqvwt8W9y
	4CgVDNdZXZ6eq5SKY5z1289/WHFp1B8H/Ylu4qKUthQiW0pDvxbn0paUgMxMWM49kL5X5vluLAF
	tWZsbI/IMZfUqYE6tdsZs3zg/8UOtKJJ/zdPBvvhI+WMlOwquD+J3jlwjgRtM0dNg33CYkmhYoU
	PYnVYxYtFmA98l19C5wCZ0Wu8YFUFlmU7Sc+lOxRkB6pE9k5g2WSUVyfqqYYnk7RdwQwd+DCAeM
	2D2HQLHaaCB2xCww3lnWRXylN1JAJkTFu4HG/s8i1rBUpYLNFwibdSqON5qmeygdgYyxi/kgc7X
	uwxKo2vOWTYbZgJI3pZU9D14uS/6mysFh1qLVr+G2u+qU8+2I8TuCHC3Wn08WzpnaQtoewOyBy2
	lAc4VQj8JYYmFa8DIT/wuNKXUQI+SvOAXixtaI4pQUAqiQUGWq8iiauo90jxPCCeFA/lkHfZxbU
	8r0KPqow6GMzDlW7JySfE8QmQaCB1tuva3Kc/OwnH5Q==
X-Received: by 2002:a5d:4d42:0:b0:4ef:ce41:c36f with SMTP id ffacd0b85a97d-4eff7c2a2bdmr14779436f8f.26.1798113280261;
        Thu, 24 Dec 2026 03:54:40 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm34255250f8f.21.2026.12.24.03.54.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:54:39 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Torstein Eide <torsteine+linux@gmail.com>
Subject: [PATCH fstests 0/2] btrfs: test RAID5 parity after a replace
Date: Thu, 24 Dec 2026 12:54:36 +0100
Message-ID: <20261224115438.876450-1-caberliner@gmail.com>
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

Both tests are for this kernel series from Torstein:

  [PATCH v2 0/4] btrfs: keep raid56 P/Q correct on the dev-replace target
  https://lore.kernel.org/linux-btrfs/20261223-btrfs-raid56-replace-parity-v2-0-d994f401eff9@gmail.com/

Without it, both tests fail. btrfs/372 passes with patch 1. btrfs/371 needs
patch 4, and for the second half also the change in my reply to patch 4:

  https://lore.kernel.org/linux-btrfs/20261224082522.400128-1-caberliner@gmail.com/

Christoph Berliner (2):
  btrfs: test that RAID5 parity matches the new device after a replace
  btrfs: test small writes to a RAID5 during a replace

 tests/btrfs/371     |  91 ++++++++++++++++++++++++++++++++++
 tests/btrfs/371.out |   3 ++
 tests/btrfs/372     | 117 ++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/372.out |   2 +
 4 files changed, 213 insertions(+)
 create mode 100755 tests/btrfs/371
 create mode 100644 tests/btrfs/371.out
 create mode 100755 tests/btrfs/372
 create mode 100644 tests/btrfs/372.out

-- 
2.98.0

