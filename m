Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286556;
	b=TkkYdYv5CAJ4lZynS/Oo6Ya1JIqcuF0dCuxHsfW6GPRseY/qroNlbIiRwdznwoFRPxKk
	 nS7QmA8yBHJEfaZWnqpnKgI2Hiylrt5DlETBm9MjyvFbdjNNe8rbz7GDj4/Sva4PzBY5I
	 HcdzMXC4BnTlUT2BLo5lNE17aFvYVkPBQCFaMLnSBL9ke2XSDrck++qgHrOR4l1VoB8uI
	 dRbLF1+SE7FXIsayULLub4KqoN7wDX1PSJ+1Lx9s5j6PKwdLWmdcT4SJSqSNHGJ6kF1nW
	 DeScGQEYBoM4SHA/xKbnwu1ThyYteGJvLmQqH+OR2qDTTZ3su0dxN/3aYA4izvt0WjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286556;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ZRzMD3OkK6AjipBL4NE7xQO4ZdBEKz3MuIAw+fXuoJU=;
	b=G1qpDYejqwcZwIGWnkU9YhzL2Kb6lnKth8QjvWe4diIhr9XHv4xeUhKd8T9kNh3fSgwy
	 ZgkwYhqbixe11mBptNq/Op/vKv5ciWx/eLEmPvOr7njuLhMnEeunWa3PiZmYvXmJAstxf
	 fVfG/YJ1mLdxZlRIjsHCmEvAwKlI9cJxyJ8B2aBmTXZe7WBesx352E2nVBM0uQOV3DBHf
	 lKCWa2VtSPiBoBISKEZ8Cqvk52eFLeHsDc/YHdePaHrbpveogC3ZomSFA/Uw42oLJMtTN
	 K5utNvm524FwBkbs0xSNkP8KGBwkLkleAuEifDHNtOTyFC8q1rx71uvn8U8rPFh+IXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T29pvXdW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DD5606A32D
	for <fstests@vger.kernel.org>; Thu,  3 Dec 2026 08:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T29pvXdW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FE6C1F00896
	for <fstests@vger.kernel.org>; Thu,  3 Dec 2026 08:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286556;
	bh=ZRzMD3OkK6AjipBL4NE7xQO4ZdBEKz3MuIAw+fXuoJU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=T29pvXdW16JzxDn0FF+RXAdrLG9ys/E/Ud7hZSiFbSyLqTLEvXPWihAnCUTCb34a2
	 w9oMkrSdWskiLh3jOpY72qRPjaOI2z0HeHFZpr0xF3nBA7gbpwqBqXJb6b82DzWrzY
	 onCEW7ScQxlPzZeNJxXURYALbarGFV8FItHhrBDb3BM+JUdX01s/kGeQSfldal8Pf/
	 R/fuxk5cDImMyxw5DKhiCXX2bPEhpC1UTPqarAnZWvGWKyLM1gE7hsgQFxu/pO9JKt
	 2q0Uys+44qRDi8po90ER5h8Ux/xkS+hGg4X7QE7z2iX0tdI/54FUqiO7f9c6Whxs2p
	 xx/I4N7IgVxBQ==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c51c294cef6so808100766b.3
        for <fstests@vger.kernel.org>; Thu, 03 Dec 2026 00:29:16 -0800 (PST)
X-Gm-Message-State: APuU4Z9tmzEXso162Y6v6p4X1HIXsqGTQuc73wS2teVUGWrfA1rVa+62
	uK2jQQ8a0pvGnKZW4P6Wex4JE+bQMDdX7qHb+iky85o1s49egf9gtlWaOJUYv98FVUpawtDT5e2
	1RNPSRtxiMr5hIfJo4rZyFqrxL536Tpk=
X-Received: by 2002:a17:907:9306:b0:c25:afb6:2d91 with SMTP id
 a640c23a62f3a-c513a52ab6cmr3276805166b.2.1796286555141; Thu, 03 Dec 2026
 00:29:15 -0800 (PST)
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-ntfs-reproducers-v4-0-a4ba02e7444b@proton.me> <20261201-ntfs-reproducers-v4-4-a4ba02e7444b@proton.me>
In-Reply-To: <20261201-ntfs-reproducers-v4-4-a4ba02e7444b@proton.me>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 3 Dec 2026 17:29:02 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9CvUJdELAW3cWaYLg31MKikLERpxLbqTAz6Nw=5sxAfw@mail.gmail.com>
X-Gm-Features: Aa3M54qOPTQ4fKI_Cm6EfdAj5m5iI1INE5KHLbBNQ_S4w29PED-vyniRvAHB7aU
Message-ID: <CAKYAXd9CvUJdELAW3cWaYLg31MKikLERpxLbqTAz6Nw=5sxAfw@mail.gmail.com>
Subject: Re: [PATCH v4 4/4] generic: test a short copy into a hole of reused blocks
To: ernest.borowski.git@proton.me
Cc: fstests@vger.kernel.org, Zorro Lang <zlang@kernel.org>, ntfs@lists.linux.dev, 
	Hyunchul Lee <hyc.lee@gmail.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
	Baolin Liu <liubaolin@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"

> +# _scratch_cycle_mount sets $ret, so the write's result is kept in $written.
> +# Short copies that end in the first, second and third block of the write.
> +for copy in $((blksz / 4)) $((blksz + blksz / 4)) $((2 * blksz + blksz / 8)); do
> +       $XFS_IO_PROG -f -c "pwrite -q -S 0xab 0 $size" -c fsync \
> +               -c "truncate 0" -c "truncate $size" \
With ntfs mount option "disable_sparse", this allocates blocks instead
of creating a hole. Skip the test if the target range isn't a hole.

> +               -c "pwrite -q -S 0x01 $((size - 1)) 1" "$file"
> +       written=$("$here/src/pwrite-short-copy" "$file" "$off" "$len" \
> +               "$copy") || _fail "pwrite-short-copy failed"
> +       msg="copy $copy: write of $len bytes at $off returned $written"
> +       echo "$msg" >> "$seqres.full"
> +       # The first $copy bytes of the buffer are readable, so the write must
> +       # store some of them and stop at the first unreadable byte.
> +       if [ "$written" -le 0 ] || [ "$written" -gt "$copy" ]; then
Have you tested generic/818 on other filesystems? I found that it
fails when run on btrfs. Could you check this failure?
Thanks.
