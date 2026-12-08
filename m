Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703780;
	b=nIHl3oGR17hLVIw9ib7DzuN4Ywc5mt+DrdwaNMyhEHFRftCyfbpBlVjBaTwpsCbOM0l0
	 grYBi4LF4HLh6sDWvMPAtE3W9ptGiE88TEmjhGKzDkW4pCyKYIiKuJfl0Fs7XVQep5Nfn
	 scE+0xboW3YpeLZXfDDL9oXsX9+CZnFso04wMLhyrcUDEvqtmh1iGSYTtdn7UDTT+LlNV
	 10HUuOxFTPE/uUu4zNgiINTS0R/Xwt6kt5A4N+lNKCFdU16Ptz7cFsV4ExohgzZhXqUH5
	 L1/N1Plg+4rhPCYRETZ9grdNkJ3a/6PI3MoGgD5rWXGSkRwMhey/EjP2D8aMmZopNXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QMbENmDN3d5Zdi0oZGZRHWybHh56LgjDNLUDTLNqbgU=;
	b=wGV2BjuC/9ZOe99HdIWOzV/jxjhz+kHXaYy7BZooSh0D13fuRHUCSz+5bzdORQdhFSGB
	 cBzbyiP4Xi4LBItn/jQXusF8Y3vWEh1f2c+lyoJJeBWPFf+Gybd71rLSXp2w+f0vzi5AD
	 ULvMYOB8Puf7CsnEORpYxveH1UWb8JyxC4CVs1lhsp8JVyRoZXyemJpJY54MOfFQij0um
	 hLBlRx91rndqLHIv5wFFD/DRcjEuV9dSlyIYc9C5Kvd/144R5YWvziuPiYa+xHGYRMpm8
	 TtTR4Zh8vKbPVLQHbC96x/+CEY+Uh8Z9McH1hQh/C6G9FSwcWJvt3Kyzf540vBoKwkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="as/uHbby";
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC728606A335
	for <fstests@vger.kernel.org>; Tue,  8 Dec 2026 04:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC728606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=as/uHbby
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so5391408a12.0
        for <fstests@vger.kernel.org>; Mon, 07 Dec 2026 20:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796703778; x=1797308578; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QMbENmDN3d5Zdi0oZGZRHWybHh56LgjDNLUDTLNqbgU=;
        b=as/uHbbyNKvGRBBEfv9mb6InB/1bbMVXNda0KgHbdzXAy3O7S/+zZqlduqIYea6fGu
         ccIrIG/s0hvy9lmX792Sv9Y4TEXW/vehkVplC4zIY365zKyNqO69IDWVHEiEWrSRiCh7
         pnTlvG7IxBu6MhB5lzpEx3Th0GA6IFPb8j19tkFsqKy+vdJX/6gWZYFsMBQVpgdcG3bd
         Srn1nQhSRVbb39km8AdW5OtOlVaUkQoHEVBfHSCpdrQXQ54jXiqQbQRYKpU1ZMLqejaI
         cwexV5u8HnyGrP6g/TsB1kOUTu1vllbE0Y3CQEnmSzOHAPSxqAeb6WktRnUdsj8kewk0
         thFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703778; x=1797308578;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QMbENmDN3d5Zdi0oZGZRHWybHh56LgjDNLUDTLNqbgU=;
        b=2wvXHefisZW0EOhpZMmkFwRHFK/+aZuydjIrT2p6tS5Q00CWBlLLq/aRgM15Vjeoa9
         xyL7HSNKZ4QTvYE1tRCaQ9ntljc9f+A8aII3eEZHIq48KFnNxsXoLNQwC505Kd4U+6v5
         AuqY2BNAlR/zNgErUppR+TMahFgVUn2A2NZgu39OCHvj/tnesBZYZHRomC0oOAUIpFoA
         FQyZO8OACSizHSa7IS+n3H5MpeZarraVQEMcAw+unLv9zOITnj/It8f/2GvghBNJQyYh
         cacmxMhEN2pmzI6vNoTVzbNz8m7lJ1M341xjGzMvzWqTn9GTB8WTvNJitw8VeH6Rf4Dt
         hoWQ==
X-Forwarded-Encrypted: i=1; AL+hErHZlmRkE3mAM544y7EqRE7LChpJVLC6VS2iwd2BsHW9w3QVIxZaYPmzUx2yPdTuic4RIMMoDJ6K@vger.kernel.org
X-Gm-Message-State: AB4q+uFOQJ4Bns72GWBfU7khMalsxmYs3rhJftJ6zxN9GuGLjC+G4nVy
	jQKSEh95T05yLq0s5QujAurxjOK4nGeeinvkZmkZm8NrZnE0PWJmDc/7DR0HoMsj/7U=
X-Gm-Gg: AZFdTZcz74X8mEWyykMth8x9mdnTuKbtwLu8gJQ1bgPXi6u/+rvUDdbIiDzkVCWxoSV
	temzZI3h2zccF4LeWGbSOFpQQVv2gY11EOS1oqSQngFl81cakUPPiOccxonBJ2H++fcTJSweMtl
	kYkNz4xBZBiFmw5rwc8aLXkfP6FTo3Hwl+zPTZm15Iv11/1Mw4Co1ZQP8wJqOs+hT21N4ryULQC
	Zfs+5IPc28wh/nEmeX+7v2Ib5hoTafWhiyMlK+DmowPyoODsnkgraw/OtCJRmECd5na5k5PLB01
	4XSH0GHZ+5ok46n1nIDucrDynwCbiYwK6iONhR3PKvPzKFt7zDvJ9CDPUOLwU+RTaJyu8sVQFhY
	z4f+rvZYfwE10o6nr0aksjcx8vjIKLJcpIKn1H/AKFBahRlsXFJ7c6WEkbcu2JfD1ZrottyKqhr
	SpBpfSTxtp3aefwh3bWJJ3Vxx/rD/SZ0QaSh2tlXAzPb/snHwk8bY7RkHWeGWE0mj/qjn7hBQ6g
	x1fdqLkVS2+bNQaM4noDmW7vxDOvjq2vjnyVYVKKUMTKAuJ+K2DDn/16e6LSklmeD5EBgFvP/x7
	jRIEEw3yMEA7q4bHazaV
X-Received: by 2002:a05:6402:c9e8:b0:6bb:13af:f613 with SMTP id 4fb4d7f45d1cf-6bcc173d793mr7151643a12.36.1796703778266;
        Mon, 07 Dec 2026 20:22:58 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123461bb5sm5735095a12.1.2026.12.07.20.22.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:22:57 -0800 (PST)
Message-ID: <44779ea8-a952-4a0c-95a5-ace64f1efcad@suse.com>
Date: Tue, 8 Dec 2026 14:52:50 +1030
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
Subject: Re: [RFC PATCH 0/6] btrfs: support three-copy DUP on one device
To: Li Chen <me@linux.beauty>, Qu Wenruo <quwenruo.btrfs@gmx.com>
Cc: linux-btrfs <linux-btrfs@vger.kernel.org>, David Sterba
 <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>,
 Zorro Lang <zlang@kernel.org>, fstests <fstests@vger.kernel.org>
References: <linux-cover.1796633338.git.me@linux.beauty>
 <2b7baed2-5545-4b10-a15a-09513002f8e6@gmx.com>
 <1a253a8d5f6.66c910f71342146.3579424100677445561@linux.beauty>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <1a253a8d5f6.66c910f71342146.3579424100677445561@linux.beauty>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/8 13:48, Li Chen 写道:
> Hi Wenruo,
> 
> Thanks for your reply, and sorry for not giving the full context earlier
> 
>   ---- On Tue, 08 Dec 2026 04:53:11 +0800  Qu Wenruo <quwenruo.btrfs@gmx.com> wrote ---
>   >
>   >
>   > 在 2026/12/8 01:07, Li Chen 写道:
>   > > One intended use is spacecraft storage exposed to radiation-induced bit
>   > > upsets.
>   >
>   > Typical LLM overstatement.
>   >
>   > In that case, your storage controller is the weakest link. With it down,
>   > no matter how many copies there are, it will be not recoverable.
>   
> This use case actually comes from a real-world issue I ran into after recently joining
> a low-Earth orbit satellite startup, where I've been working on locking down the linux kernel
> because we're looking to run high-compute SoCs without radiation hardening and heavy workloads on orbit.
> 
> You're totally right that if the controller dies for good, all copies are toast anyway.
> For temporary connection glitches, though, we have an external MCU running our automated
> recovery (FDIR) that can just hard-reboot the main processor.
> 
> Using DUP:3 is really meant for when the drive is still working fine, but two copies of a
> sector get corrupted. In space, radiation makes bit-flips and data corruption way more
> common than on Earth—especially as you go to higher orbits. Honestly, dealing with that
> kind of corruption is still one of the biggest headaches in aerospace right now.
In that case, btrfs is definitely not your best choice.

A lot of features are definitely not useful for your usage, but you 
still have to pay tons of extra maintainance overhead. E.g. metadata COW 
overhead which can greatly reduce your flash storage lifespan.

There are things like FTRFS or even fsverity over other fses for 
read-only files.

Finally, without radiation hardening, the main memory itself can easily 
be the cause of all kinds of errors.
Without exposing to the low orbit, computers on earth are already 
reporting memory flips.

We know this because btrfs is already reporting it thanks to 
tree-checker, but that also means btrfs has tons of metadata to corrupt 
in the first place.
And no profile can detect/repair such in-memory corruption.

So again, you really shouldn't consider btrfs for this low-orbit 
environment in the first place.

Thanks,
Qu
