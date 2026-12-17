Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797519881;
	b=CvLpy/3aQL30pj6fmadKwEj/I7MC25P9ufpGFT4FBzZdKrpX/6/fN3OM76HnRN+LlwS3
	 QsBk1lSUwOxcm0hTawl3J9ruFleZWkkiK8kTeXEadNldjKSUZDOM5LY+2KOpTx2I9fM3c
	 +b+W5pu+UXuVjuvrvWB1mI805pjJD9yUqeJqY8qdMeD+uCsZ/FcIGoGVpxBq3ZQ5NKdL5
	 Me6i8nkin47VPjpIpvMlK6TmT6ZT1V4YosXwo7f7tzlK7QK/ynGMf22nRaiJICS1Uy3hE
	 HT+F1lewNlhozyvGdPjfiTtOjqTD15/LTPqy5FIFT6KH/RV6kzOlvlcA7n79uUI2ehw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zbOFGCsr2WeC/x9C6jiXMbmGsHf9qH5dB7KxPhP3r3M=;
	b=MN8KWTorvmCaDqc14PboFJwVHD7EP+YQeKIn3xNNBN5Qwxz4jDGvw13/OfYljEHqqAHu
	 PFAZUbBp4U69tYuMEwGvgd7OSEpJmuX71r9yi3nLHTmJqehG7Z2ExZTCv6cHkJ9dXQHbk
	 I65uGj9vyYNu9n3M1gxnTPc7pbPg0Zv94Wpr1XvNZuEOHJeKsrIPMoKTe2dmsTghAiadJ
	 N4PiBfMbf1KC2nyWDJXKsTes3DqjEpdVD4OYpN9552u2nEYBMO0bjqfW6xWsY0UZF4EZE
	 AWupdHI4NTstePcBbDTjnHB29bb24LWJBAT+hOuYlO+0K0z169wnxIMGpS428Owb4xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jl9T+8UB;
	arc=fail smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677CC606A329
	for <fstests@vger.kernel.org>; Thu, 17 Dec 2026 15:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 677CC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jl9T+8UB
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4a7d3b51156so16466fac.0
        for <fstests@vger.kernel.org>; Thu, 17 Dec 2026 07:04:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797519880; cv=none;
        d=google.com; s=arc-20260327;
        b=Rjrds1d+jZQ+zDMCTiQXTillxFxncy7xN5svo0Uw/Mqms2ZDCDeXTprshvsaaqExK1
         pVvIZKq1zo9heNLePg3aqOPWIlBThf1FIGnMJTmOghE8rm8dxYzw8afZ2V86/gvMzekU
         wDcBQC0vkao0ep0F76dKBtb2lAuCwAwXK62qg6y6Erqno6GHOssiRN8HCPFVKPrpOH/X
         6EaEPR0RoVGVssDoUh0sUSxEkS0gNPnAs+QDZSXt0fToqQnpaAPYHzc9hK49l6GoDmII
         FMMTNrti5j/o5e6gxqAVZrgXvlvSp5ib+2iYjXde0lPx/ebdbk+eKPnfIKPpXY3iRXfN
         8cUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zbOFGCsr2WeC/x9C6jiXMbmGsHf9qH5dB7KxPhP3r3M=;
        fh=6qAc5X2H8nsXhbx6dlMLEuNbr1tkKaLy/O4d1fUGlYM=;
        b=h0S/JwDC/EKfr75VZ/8vDG0GFaG5Hr/5RuKObsxSC82zJ50PuMxaO0n7fhsEU+jqVm
         85yFFdTsB8eUkiYp88UcccKXI5+VxDpT1S3TK+Xpab88N8hq3i7E77Cdu2ekmz+Po/P+
         PESMZHwdGYMufDsHROdAhSipIBKmL5eJIIIPEzwtkTnB1EIWkVeh2oAxBMhOvHCru/cx
         5Pv0tIpwrIfHbTy7oAnrn/WakiwrK9sGgzcURpYJlsydm/RTr8FiWFyszaDW55I66GNv
         cp8NyZ/GsuhlYNeViWAh11og64wU9nCb2jWtKVqlQG4RbwdNyOLCL/Qicsh06p0D6OMP
         dpdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1797519880; x=1798124680; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zbOFGCsr2WeC/x9C6jiXMbmGsHf9qH5dB7KxPhP3r3M=;
        b=jl9T+8UBEc+TNPD3KA2qeEOCcUEdA/0xWVZWCzShP9VToWMl8/Xh9mV/k/McuszfhQ
         5/Spb5jI7IKWmd/8Mc0hhZghiMAhGrHWNVd8kABJ+DFQVdfiKIR73SAjZ87R6wVuRTTG
         X5OYMx5cpYNR0QQOoAvax1ScWYYgNuk+CSJ12t8ryyztwfgEhq4nhEzzREG93f68KBz/
         WLl6ch/ViHs2S54yt2ROgyAPIJkPI2ouPBBe5EIIeYCRoXRrt+SjmtUSpjZrLyutHVRo
         mANhv5q0Vo61eJbVUsQqZs+kfIA9lYsQ4vPmsICsA69ojHK+nwpn96Boqhs+kyZDCeFz
         AvFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519880; x=1798124680;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zbOFGCsr2WeC/x9C6jiXMbmGsHf9qH5dB7KxPhP3r3M=;
        b=agkE1++l4buuueHydEQ413Y7ME2qYnWYW5xQLqSFHc9cQ0PrxZzSMa+SoKVuCoDKdy
         eXIiC699nB2hCHZ9nDWoV/+kLk7vF/EBTB4PfgLRCigUBK6FIMlCyn2uqnuJ8bss7v0+
         8kSoYDCs8n9R7FPCCs9TWlLxjb6SRfDFSFdNa/E+BP6bzo6RMBuhV2nWjPMl13t7dEEF
         7z5TrOalUR9wpXHZmiflW4vVNEf04yHQHrVzfpv2Ad98xJ+RGh5OeXiwmWpV8ZGJ51AD
         9157lZ1aXpTeuuxoY9tR+ZN/BJGyCayKPIoziA0BAMieZoNV4rNjX3mc0OSv132yHAX3
         WMhg==
X-Forwarded-Encrypted: i=1; AL+hErFMbEIA1nplk8s1xgUeOVJ61Dp7DhWYVgcNkdAOCqewXbGodkwxInktdsJOc1PAvLLzlHo37L3a@vger.kernel.org
X-Gm-Message-State: AB4q+uHILCIA8xHJQ2REk7LDxckd3k2/PFRejVuGv+ehYgbWOVorb1EZ
	MIKXCR62/2guEOCZEFs2z3xOxMZ2a/wf8RvzxbckBfVyYLMYO86mpoxeehVp0ZPg0Mw2d3qj0Tm
	eDnWwUoFjIgnyjPYnXF74ShI0W/BF+w/jQV48F5tx28s=
X-Gm-Gg: AZFdTZdfR+FuGDQRjhe9BNkLbC3/aT1ovWUAGYuHKVekd88kEAGIAqJe1cGotO5uZqk
	Nk1cebL1mZFiurGbEVjX8PjY7Y5A9IPWTmZB+NsDRqSW2S1BlKO1a+v0KIJeIiYKiFMAxYyPpY0
	woUkoY2/8Ei/X0iD4Cr3/gRbJKDbOwTF4Fc5Lj9DiS4SrOFVQXysj8BX7QOthGPuk5VPn5ozhUE
	DV3mpsSQDdPi0sBDqX4oI7NPXoDZq3uGL1QAUCA2swkWHKECV2pt37bDdTQbTpv8THtkmlX0yRC
	/EwTA6V3meoBjlT7NUaNxeikcCCsecZ0GMgpgdvkyK0Qwt3rolSEmfSpYqT13KxQcccswaeO6kJ
	0s9XRn//tBBq71KVKwgqC2Lyrm1H7g5ET0vFZEuFNImyYKQMbqcr1yeboTMsTVnzyg8LKEGmRDj
	LmMdc=
X-Received: by 2002:a05:6870:b295:b0:46f:5b3c:90f1 with SMTP id
 586e51a60fabf-50c8d857b27mr2222250fac.3.1797519880145; Thu, 17 Dec 2026
 07:04:40 -0800 (PST)
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-generic-kill-zeroing-v2-1-8e36ac7899f5@northecho.dev> <sashiko-outbox-275443@kernel.org>
In-Reply-To: <sashiko-outbox-275443@kernel.org>
From: Christopher Lusk <clusk@northecho.dev>
Date: Thu, 17 Dec 2026 10:04:29 -0500
X-Gm-Features: Aa3M54pi5J5X5IGYmE0pEGir7DCiCYl5L_DvDeaTp5yvFi03BCaBjTjNfQDURNg
Message-ID: <CALgo1C9C-xbC_WpyS-MJpiftJ3R5CYXa5HBrKd6j-mMO-S3fDA@mail.gmail.com>
Subject: Re: [PATCH v2] generic: kill a truncate just before it zeroes the EOF block
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, tytso@mit.edu, 
	zlang@kernel.org, fstests@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 17, 2026 at 2:07 PM <sashiko-bot@kernel.org> wrote:
> - [Medium] fstests: foreground sync_range -w can deadlock on suspended
>   dm-delay
> - [Low] generic/816: missing sync mount option exclusion causes spurious
>   failure
> - [Low] fstests: stale PID kill in _cleanup() and polling timeout in
>   generic/816
> - [Low] fstests: writeback race between pwrite and dmsetup suspend in
>   generic/816
> - [Low] fstests: generic D-state poll and unchecked wait allow false
>   pass

Ack. I'll run sync_range in the background with a timeout, exclude
the sync mount option, kill before resuming in _cleanup(), and check
that the truncate was blocked for two polls and died from SIGKILL. v3
early next week.

Thanks,
Christopher
