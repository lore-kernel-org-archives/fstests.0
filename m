Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119027;
	b=D+6H7sfxO2DPzvCJwwrtap8DdfCLPrqQrAHY2/NL6Ma88NvQPPcDqEv69EKj9pn1/tPR
	 QeFtAgexQHb2/iU/3Vi1nLfgynhBCxeN5QnN0YjCvQVko8i59HZPGVWUKvNw8LBkfiVtZ
	 fS6J0sZcHa+nF/b2lx4OyIPLv2c0792WHD73ppu0pn/LAJPvZUhibUOGFOAXfmxGdslK6
	 qsaxSv4ctCG+h0Vav96popqs6WvsORnmE4D8B4ZaQqyXNkImlyNfVHRwcE5dqtocppbGr
	 LqIVVYBEDARXvnCRnJVMB2161ug6Vuoj1if2TX0UfarXV02Duuw7VoUTbnoSXXapIkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=dR93YrLk1Eo+EFgXa6Ss6q2KtKJHjXK8Phj1TrSKlN0=;
	b=yeBBrwtLhUgEbR9yQDg5HcybGS2nCkOHLEvazrgonB1yCn2/Cwlg0IN0fW1Y5CvoSu/N
	 7kK7xYIs3Vy+0Xu2uGr+xbJfKdt0mNCfk7N9U0FBeZEC2RkiM8m99NXAqQDSO1fig5U1c
	 F478jdmXmGb9G85+pAcW8Z4JbxSsyuC/C4/dQ0X2NIeLtuArbJYw0kTOHGk2uqgMQm992
	 L4EDFGrI3Gsyze4rUKfJhE/ANGwix59YUPlVKYMu7/FtR1naWA1LQ62oV0L8lgdkxThuN
	 CNYJpG5CkA7gyzmDUvc0zEpVXcePhBIxOqLykpmgrOaYCc/D3W4QbVCVecYZRDvjRLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gQGIRaKZ;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27EA4606A31F
	for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 13:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27EA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gQGIRaKZ
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso3825032a12.0
        for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 05:30:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119025; x=1798723825; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dR93YrLk1Eo+EFgXa6Ss6q2KtKJHjXK8Phj1TrSKlN0=;
        b=gQGIRaKZxl4+w9q2AEC4V/mah6EpDHTyfrsx5e6fquc9ZuoDBaXUGATywhcHyf0X43
         hbAPq8wvQewPKnehEg6mfDXrdr8mRgIifjbvTfeKE3hOEVxsSHVomoecIPNierUj+sMr
         Dgw8ctkPGEBCifukedglH7Se+/L9V6Q+xKwTHs4mtbKOCVW3lUfgyys9KJ8k7f1Cl+g1
         8vHVFkIpLZpE/d/V9J4I2zud5O6Chjz/4YChvfwir5vB5QsNJFQh9RhcFZc/WIsY3BDN
         2Qh5FaH/av4BWrF2vPGpw542O6Y7hRe/Bx3ETy6xwGbUi350XFBsXcvVSAhDuBr2uYhn
         irWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119025; x=1798723825;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:sender:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dR93YrLk1Eo+EFgXa6Ss6q2KtKJHjXK8Phj1TrSKlN0=;
        b=ivd1COQxZ7qlq6L62LSTeuc4jK3Vk9Me7VKm82ViuYeoBhrHULZHoaYsgwDVG+U5U/
         Kjy8WiOST7V4EEfyXe6G+7RkeAjsjJklfCi59rdgn8rS93jAVq1HqnBkQhZXWS3WnSiy
         yMymWpLnfe3VpknxnEUAF9fPMtXC8FRY9XmIKKcdHY4PSqjmLfIQxSUIWT4gz0nPT8Kk
         ofQVwMu4PCQ4oZ4QxKXidqVux7nBQm5G4cByeHUWxxCFzdUh+HFkqamQEBihiJTVM9sv
         Eq2STuM0s2INYUXvpPv73qPx9uS09oZR3LzD/CRd9OcyJDCrvHd6/SeZvfgrjaiaC86A
         iBAQ==
X-Gm-Message-State: AB4q+uFPE+8CoSbUVPK0Oao7hoHDuW6o+/uRd3nNKRueby01ix5b/B8M
	vmOXJngBOfOaYNIXsoV8+PjmlwckLsOF34HxBJSmOvzztefR7VHPN7b9kwndKn1BxTs=
X-Gm-Gg: AZFdTZdsG5r1swuN/sC++F0tmFyNp1RnbzVESztpoxVHHCTPfVLStHr7gm9yYukRIcU
	D+wArLcxLWyBw4AMaNjEPTeyQZ3gfGnMzsmgOXO5G8/nUZc9W+6XnO51OL98/sxNlW9h5nOCtML
	FchwlkfrsNiO91zZuRMCwUOEBufX2yE7K17mGUixesWGj9zEq41yexOmvsFjKxEFIlE018+9MTN
	VAzK2BUTvEWDohhnbE6ShL5dJvkojTmKnll1fRtQfmh5watHHZ5pvY9nxZrX4LpvUfNI3VGgrgO
	67CivoUQgQyNbkY+aFEHRO2et5mERGrQp5rGbWRU7prBNZjbTBnYuF18cYhbhm+YWXB5umXfKce
	BIL95NINxHn9+tI4IU7yMfp8z0SZv3tBag0BdBPtoJCStZxLisSfSdrO95Lyk2ENx+azTJbXtl1
	vgp22J3MW9VdTXwKTDf8st1JwxHiE4oEfdb/tEqHuHrEjFHFSWI8qN68/C4toDWLcK3a0WnVYC2
	1FMLSsgPHowiH0U5mgsr4B5y7vUHg4w/SJAEVE5osOcuTQvstG1efImmrYJbXPNOFTzf9e8pg5e
	7wBbUjhwXpm8R1CuwAwWfjQipkGdbroPgfZ6jSwlcf0tqwNEfu4GVqJE7gE=
X-Received: by 2002:a05:6402:364a:b0:6d4:4f99:5177 with SMTP id 4fb4d7f45d1cf-6d44fa89589mr3324121a12.38.1798119025335;
        Thu, 24 Dec 2026 05:30:25 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:2307:de8e:a814:88ab])
        by smtp.googlemail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm3497069a12.32.2026.12.24.05.30.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:30:23 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Subject: [PATCH 0/6] btrfs: test RAID5/6 P/Q after a device replace
Date: Thu, 24 Dec 2026 14:30:18 +0100
Message-Id: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBCF4auQWTtRClblKsZFW6YwxrRkphoSw
 t0FXf4vL98CSsKk0FULCH1YOact6kMFYXRpIOR+azAnY2tjWvRFoqI47s8WhaaXC4SFtCjeLtY
 0VxeCbVrYgEko8vzD749/69s/KZRd3B/eKaEXl8K4T1l44HSMWTDRXGBdv8yAVHigAAAA
X-Change-ID: 20261224-btrfs-raid56-replace-tests-976238acc634
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Christoph Berliner <caberliner@gmail.com>, 
 Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798119022; l=2410;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=E3oMWiGb11KixQSD/e6RZy6wAfdRJnGBF6HKBr8w8vI=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QAsM5d+lDknVoPUwDBeeb5/7LZBDHplu6BH2Bu3r/uQh4h+4FyTcDElAHiiw2AjhTeaWxmppm8z
 /2ChEZnV56Q0=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

After a device replace of RAID5/6, P/Q can be wrong for the new device.
Nothing reports it. The loss is only seen when other devices fail later.

These tests read the files with devices missing, and not after a scrub,
because a scrub repairs P/Q and hides the problem.

373-376 fail on btrfs for-next. They need the next version (v3) of this
kernel series, which I will send after these tests. v2 is here:
https://lore.kernel.org/r/20261223-btrfs-raid56-replace-parity-v2-0-d994f401eff9@gmail.com/

377 is different. It passes on for-next and fails with v3. If the old
device has silent corruption in a file without csums, "replace -r" puts
good data on the new device, and a later write then copies the bad data
over it. There is no fix yet. The last patch can be left out until then.

Christoph sent two RAID5 tests for the same kernel series:
https://lore.kernel.org/fstests/20261224115438.876450-1-caberliner@gmail.com/

This series does not depend on them. It adds RAID6, "replace -r", a
canceled replace and an old device with read errors. The test numbers
start at 373 because Christoph's tests use 371 and 372.

Tested in a VM on btrfs for-next (67ba1c63e68b) with and without v3.

---
Torstein Eide (6):
      common/btrfs: add helpers for RAID5/6 device replace tests
      btrfs: test RAID6 P/Q after a device replace
      btrfs: test writes to RAID6 during a device replace
      btrfs: test writes during replace -r with preallocated sectors
      btrfs: test a RAID5/6 device replace with an unreadable source
      btrfs: test writes during replace -r with a corrupt source

 common/btrfs        |  97 ++++++++++++++++++++++++++++++++++
 tests/btrfs/373     |  84 ++++++++++++++++++++++++++++++
 tests/btrfs/373.out |   2 +
 tests/btrfs/374     | 111 +++++++++++++++++++++++++++++++++++++++
 tests/btrfs/374.out |   2 +
 tests/btrfs/375     | 147 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/375.out |   2 +
 tests/btrfs/376     |  99 +++++++++++++++++++++++++++++++++++
 tests/btrfs/376.out |   2 +
 tests/btrfs/377     | 133 +++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/377.out |   2 +
 11 files changed, 681 insertions(+)
---
base-commit: 51346b3cce8c5a8b60b1ad890fa8773b558d0369
change-id: 20261224-btrfs-raid56-replace-tests-976238acc634

Best regards,
--  
Torstein Eide <torsteine+linux@gmail.com>

