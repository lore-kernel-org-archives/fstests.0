Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281965;
	b=IJO6iU9wgPSISU6QLlnsdtg773n/8GWx/0Wtv1eOMIhb5vlJkTriDJ+z1S1B3jkgy2af
	 anvr93vE7Gyu7SpKnqXJ3CA/ZGfnSqarFzQ704GYtRj678t1HkGJuo8WVlG/9dLA2n6NT
	 ic0zwDabZDHzKjVR4+8BpuZK9/LslJdnLDKketRe28SK+aR/PQIXOIrsfwbKZAI/ubq7m
	 nc5+fBi21nnIPUGUkazkjwXtttpHJOLacRI05ws99gVVm4oyebflFNbCcK1CoY1ZrGF0U
	 R609Z4vTtP793MDSQkPNceMJmj4LZwKmyNycRkrLGpzjzjcR6jLyE0FUoNPGQXIIusA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=gd0EBdqQrgFJtmw+hXthTegh2JELdLlLs5uBJplpKzg=;
	b=SwAEYNOCe1TtKtzPkZDjg9pvuCFrlcgmQcBwEegLayuiJN06Od6bEnsq1XHQIVAaj/pw
	 KQLpTcE+3W4W3kujipPoxnZbKDNV7r5CAtQbkP2cuC5JNCcjEFYKGqUPHJykZka78P28I
	 T5uiaEJJuONXOzWjuKkLeZBdGqtcAl56fsyY18b1zcOB76rtJXinQwspBbZAhfzK8f6hL
	 mAHJyLXjLavYwaYIM+6pgVmiNdZ3aIo8bjwF6P20h7fNobYCwAk+/5bg5HykbAwRk/m5g
	 8mrDBHotgYcCE9MHInjbhMl0dPmGP+ea9wBzzo8K1p68pHjMsV9IkU52YopU1YnSRsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mnV9s1Uf;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2537D606A32C
	for <fstests@vger.kernel.org>; Thu,  3 Dec 2026 07:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2537D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mnV9s1Uf
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f052ae3c86so77158485ad.1
        for <fstests@vger.kernel.org>; Wed, 02 Dec 2026 23:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796281964; x=1796886764; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gd0EBdqQrgFJtmw+hXthTegh2JELdLlLs5uBJplpKzg=;
        b=mnV9s1Ufo/YaggcUjl4tzLbpr+0NpuNHAISuF1kmSfPY1fy9Orz5vA/gqm7jMP7weI
         FHXhcPHqIvM2iYSgAoH53jM78Li1KTDSVsY3Fv0NzaRB2rVBgmIk5Lf87R7wHHdmgQB7
         9o+uV86EQ+jH0r7qW4qXUFfl+xgKmPskksg1WNT7q3oo2uXxTkTNFpHef19pd89WB2JN
         5HSiONbEzNMawzqwFCTD6XXcbSjyOOAcWY3UyHaSjqo2U/QNtBD0EnoSQxBVhmexs2xf
         e3TbO/YG2fYVZUxz5OFg5kRJTsvPiETHMsnSVcLyQsnDVnI8t6a7HLTulrur0rLWPaUI
         TIOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281964; x=1796886764;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gd0EBdqQrgFJtmw+hXthTegh2JELdLlLs5uBJplpKzg=;
        b=oUlIkm5c1yNYc4LoYO/iYiztTiYGAk+bb/3PATA/SoabWSHdRn/cODuZhgpwGpbhFs
         D9BWgvZUaYF0v92s6tJyv7/Sp3k8oDd9YM/PGx0wraIieorBBnE1qA9VZK6wmNmmofxo
         plt1JGeJX/g8X3RIuEB8H7j1CjNd4grC3Kr1cr6kgZAtjnLdzOaEUFLPpUhE7IQmG4TW
         UaQO2gfHY7RjdLnlg9njZXINj/FUY2R/oK8H0NmrvXwd2xAyqhKlUVZuiP9d+QmpgNDm
         Ed2twAGSs8yAijjbnkIJmXfanfcyB25W2kfqn43AC8mX+bwH0LQWckrn3msTC0ogn5qy
         +dPg==
X-Gm-Message-State: APuU4Z8bqGPLflVSpEXgRBovA0AKVPu3m/ddZSWhuIhPHUD7xjMfp+ie
	+Lwnb5l9DTt6in28ZciOUXycazA3MxWiMUI3sAwgw2SiGeOGYWc6OLHkgmSBIjyd
X-Gm-Gg: AZFdTZcaavkv+XxLUmzVK2B0D5VHaychSS+qt0ap8zpmu2rLxi9liC8VvAD5PexiVAU
	wOpHIXkPsrm1a5qjykLNnyc3V42rIgMOtARhQ8D4s8uG9Xr2c3qJpZ2OgEJUuLZMnWW6McnxsgJ
	J17N8YYbHinJyRr0p5wJn1KE8yBHNs5wp3V94rmnhp9rOXI92U1EJ8+VvlreZQtiWRCUYtWkkAY
	64XeUDGvOMbyx5VSPqGwEVbeW1faLhPbDtirt8DHGkC28Stlb11fr7oTEcnHoEqgy7Hv8IGE7Do
	g20J2qTlteIHaNgw9G1rRvGahuM5MShwr+HJNV/c7yWUq9wLBbEIbtdXmbzoeCQR+Fm2bFZ9i9v
	bBxZTgy3TzQxiNiexup3yBiV6tbu/PiwoUncQtl4JF4tLDzy0LCEyFFnuhfkoc3J5WT9KL3nHR1
	HkbtGJwiFITEWLdnz3050sLU5sBhIqyFYbuHnvMC67AUerZD6B9WzV2RgIt+oe/uDoUodPguIbu
	UQQpKGhiev5s8oXHqO1rJbSSdycF67jj5+ftBkJWNPH89KMdxUibAF9NomOCKKKzTWGyoUcx8nL
	zlI/CjCgo8B5ehhc6a57s7n8BqY3GIw2oF9T8KUov9feiDut+9aeSNfbhXJAdK1ZudE34JOZ77v
	QRDOUlLJ8obuyHntIX/WdubuKuWyBQQt/RxtJoJTeWhSRcKscGA90
X-Received: by 2002:a17:902:cec4:b0:2ed:18cc:d3ac with SMTP id d9443c01a7336-2f03f1767c7mr472966955ad.16.1796281964234;
        Wed, 02 Dec 2026 23:12:44 -0800 (PST)
Received: from ?IPV6:2406:7400:56:7a06:68f8:3f02:14c:d31d? ([2406:7400:56:7a06:68f8:3f02:14c:d31d])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee84364sm217750605ad.5.2026.12.02.23.12.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 23:12:43 -0800 (PST)
Message-ID: <85cbb7fe-079f-4492-a888-34ee3f4027b6@gmail.com>
Date: Thu, 3 Dec 2026 12:42:39 +0530
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] btrfs: add NOCOMPRESS defrag regression coverage
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Anand Jain <asj@kernel.org>,
 Filipe Manana <fdmanana@suse.com>, Zorro Lang <zlang@kernel.org>,
 Qu Wenruo <wqu@suse.com>
References: <20261025-b4-btrfs-nocomp-v2-v2-0-628c1986f9b9@gmail.com>
Content-Language: en-US
From: Dhruva G <goledhruva@gmail.com>
In-Reply-To: <20261025-b4-btrfs-nocomp-v2-v2-0-628c1986f9b9@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 25-10-2026 22:51, Dhruva Gole via B4 Relay wrote:
> Add three tests for btrfs filesystem defragment --nocomp: range and EOF
> handling, preservation of holes and preallocation, and inline eligibility
> and short EOF tails. Check extent layouts and file contents after remount.
> 
> Changes in v2 (thanks to Qu Wenruo and Filipe Manana):
> - Replace the private helper framework and C ioctl probe with direct
>   btrfs-progs, xfs_io and md5sum calls checked against golden output.
> - Move the capability probe to _require_btrfs_defrag_nocompress() in
>   common/btrfs.
> - Use a test-local FIEMAP filter preserving all flags, including INLINE,
>   as suggested by Qu; leave the shared filter interface unchanged.
> - Improve naming of variables/ filenames to be more descriptive
> 
> v1: https://lore.kernel.org/linux-btrfs/b99615bd-9b7c-48b6-ac70-d450a606388c@gmail.com/
> 
> Signed-off-by: Dhruva Gole <goledhruva@gmail.com>
> ---

Hi all,

Gentle ping on this series adding NOCOMPRESS defrag regression coverage.
When you have a chance, I’d appreciate any feedback.

Please let me know if a rebase would help with review.

Thanks,
Dhruva

> Dhruva Gole (3):
>       btrfs: exercise NOCOMPRESS range and EOF handling
>       btrfs: check NOCOMPRESS preserves holes and preallocation
>       btrfs: cover NOCOMPRESS inline eligibility and short tails
> 
>  common/btrfs        | 14 +++++++++
>  tests/btrfs/355     | 76 +++++++++++++++++++++++++++++++++++++++++++++++++
>  tests/btrfs/355.out | 45 +++++++++++++++++++++++++++++
>  tests/btrfs/356     | 64 ++++++++++++++++++++++++++++++++++++++++++
>  tests/btrfs/356.out | 28 ++++++++++++++++++
>  tests/btrfs/357     | 81 +++++++++++++++++++++++++++++++++++++++++++++++++++++
>  tests/btrfs/357.out | 39 ++++++++++++++++++++++++++
>  7 files changed, 347 insertions(+)
> ---
> base-commit: 3e1ee800e52a0f53d7d9a7809be1ffc80ec1788f
> change-id: 20261025-b4-btrfs-nocomp-v2-8bf8f633623a
> 
> Best regards,
> --  
> Dhruva Gole <goledhruva@gmail.com>
> 
> 

