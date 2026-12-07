Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660576;
	b=CMotzpQLotqQ0kAB76IkyRKD5E04NeyGN+6vNxdTr3nzyTxYSxErM+wWmKIYYn23c36z
	 tQQQZB/u1X1VMvDUNb0JwjfGlQSrwoc5utFASkihVgO8A/YgZOSotFT3GSjAeG8XdcPxY
	 OsvBSQl81ANTL4+4SwsQ2pXO6VmQmKUUk5aZiE18ERvpE5H3Pwi5A7gUn44w7c+6hgDmE
	 r+PPgzlcnkRfUEnzecISo1jX+CN90bsogQU7al6zCHJNUjNo6ig9TrVmnQ7icsmCIuixY
	 oPfS53ww00599wAr0g36GVLBhN2nbR3J3z2/gss55muP65G3aGbg4b/dZAq0qTNbZUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660576;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rA6Y96LcU6mOyUjW6CcKAezG0gs6g2sl22Xec9Y4NYw=;
	b=P5VViGkKVANRvGZqJmwc2zAATjv92Xj1KFq9dINpTYJjijsrIgFn76hGfv+9657YIFon
	 Nojo2MHM8oyHXibE5x9N8aEyxa/j8JagPzIxGTyYf3PHdbIJbngW1LmmzQrL30atcWGyL
	 6FObTV0RqtXj+Eb9pPB37muSihLOn+G1CyTTkQqcJ94mP82Nr4X7E4Fxl801VFeIkzQT0
	 uvYlTI69LDz7LawBSvQSCV2RLzpggNZm5Zbedg9+Zzyu4xM/yZCcGxFlMkkX5Zm+tEXR/
	 h9f90WTerkK7gIXGz8bcAsWjHj6WNmk7v7VWC0fFuZWIi532I+S7TtmkH73FKC4mogQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TX6Gin3g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1426606A32D
	for <fstests@vger.kernel.org>; Mon,  7 Dec 2026 16:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TX6Gin3g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F8241F0093B;
	Mon,  7 Dec 2026 16:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660575;
	bh=rA6Y96LcU6mOyUjW6CcKAezG0gs6g2sl22Xec9Y4NYw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TX6Gin3gnr+D3vnSwbWxmCUIIpj27uOqRNafBPLHeow2qGdXd/uOZzZ/HuaP9yQaj
	 n1IT1e/d7y0jdIsnfxfS0fHMJI4fCzZKx1T5jcneKtPr76g4+rzv8Ik6MNnJit+92C
	 Fye6SvKYu8vkniokElTYNcCLi7sHL5SMpaRJQvkEitmGFFEgVWylRhz85VHQC5FjKl
	 G08pJDMx6pep5pFkt+XtoG740pYHcgJzl9LiNvhAs4/a6gznUh/rW/MsBJvxn65fBM
	 seYk4VRMT4pw0p9Dj9vypw++Z4MaOt+mEPIeLq9KbkBXi5SIWGahSY2Qm75kjYNnaa
	 YPkqrq5bAtS3g==
Date: Mon, 7 Dec 2026 17:22:51 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: koraynilay <koray.fra@gmail.com>
Cc: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org
Subject: Re: [PATCH] common/rc: require file_attr program in
 _require_file_attr{,_special}
Message-ID: <axbdQwekCg-jS_sU@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261206213554.1165817-1-koray.fra@gmail.com>
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206213554.1165817-1-koray.fra@gmail.com>

On 2026-12-06 22:35:54, koraynilay wrote:
> Since _require_test_program "file_attr" is called by all users of
> _require_file_attr{,_special}, move it there so it's cleaner.
> 
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
> While cleaning up my tests for fileattr masks [1] I noticed I had to use
> _require_test_program "file_attr" even though I was already using
> _require_file_attr.
> Since all scripts that use _require_file_attr also require the
> "file_attr" executable, I think this patch makes the scripts a bit
> cleaner.
> 
> Thanks,
> koraynilay
> 
> [1]: https://lore.kernel.org/20261205142411.164484-1-koray.fra@gmail.com/
> 
>  common/rc         | 4 ++++
>  tests/generic/772 | 1 -
>  tests/generic/780 | 1 -
>  tests/xfs/648     | 1 -
>  4 files changed, 4 insertions(+), 3 deletions(-)

Looks good to me
Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>

-- 
- Andrey
