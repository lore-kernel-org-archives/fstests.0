Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817578;
	b=rJ/Z/MdjwYLx2ShBu2ku7KQxQM2e7JcypAFZ7DHmKB5Kg1RkyJvLxp8bGkVjYVYAet1i
	 Fg17oyeV+wLLNgDjb/thFB8gsU6D9Q6W/iMODrTEMU/03b2jdqzW9wChAdcrEoIRIU2G+
	 L+RZC/IhjJFOl/tSogTHxjeiWKFrUl52kd4IDC16JPHFB8gtznNeV/6DAzQcvHq0QhBKI
	 B7iaqRVbRNNuzMPWqMY9wBUATIUoQwVEtXI/pK7U7FXK1ZiQ6/gE4SlANxKp3mf8oh+QE
	 46Fibe9qCldSrvFFTBym131Q/ZKhP9BxoLtYbg8AhPMSpaKjOnqUWnCBzY8DoN+csgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817578;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eet8hgWHA9Fd+/rBL5hosba/9Q0BezRinb0RxNyHOZ8=;
	b=CvJhu2wAd7S/HHQW4kCbKiQOi7oqUzDMgQFWHPM0bwClSsqQSP9XO1cqo9dv+P5dxQXh
	 CO3nXhQUEQuGIG6vpk4+ndz6BdIm1Ct0+SYr/p+P9sYWJ3n+atHAKfQ0ty/LWiBMrGm2B
	 Sm80Oe1apmTRZ8Cr5t/v0mdl33ahy8WY3C11aNAyufDUSzRMCyoCRIXObT1Aj4+Hh4i1i
	 +JPY1TNmVu3lueEaTKDStsMB2ZCKQ+M8/7fpFHqXNG2P8BgLtHpvJ/IKm6pUEV4ygsP6E
	 NhQw41LWapdm1BqGVhKzFMejCh9c8ai2lmJd+x4L7y4o4fg4GVl0nwfaxWek+mWC2UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNcT7Nwk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025A9606A31D
	for <fstests@vger.kernel.org>; Wed,  9 Dec 2026 11:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNcT7Nwk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3BE91F00A10
	for <fstests@vger.kernel.org>; Wed,  9 Dec 2026 11:59:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817577;
	bh=eet8hgWHA9Fd+/rBL5hosba/9Q0BezRinb0RxNyHOZ8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cNcT7NwkLy9O39Z/Q9NvlUYfnjgkuKCb0kQX5j4O5rt0sQH42dsSxpKOu/aXiRinN
	 wVzSbLQm8m8ni1PwQlWCgaEz2ba0dAYtpA63dUS/zm/Vvr1NBf9J2iA89ujDdk3tMz
	 meZ4WIvFG6+SVaO/ZySfTZfkwN5yKszdYD+mEkPp+1O4den0BDzD/17PK1QkZKTJr5
	 2CSQ29k7hacoGI9dStX8Y70RxUj5AluklqjYiSc8mPmGR/Enht3cczqze5DNsheW4F
	 s5jelEHdyqVXUcT1UdJMOBi0FcKkiXpfUSd/HSV4+PPcmPuJCLYGxCaPwYJfu+IdJz
	 oFyqotiQtt/cw==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so664435e87.1
        for <fstests@vger.kernel.org>; Wed, 09 Dec 2026 03:59:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHzwneZVHBMY7Ge58X3WBHLoVNEucRkWY2VYM9aRR2yxUC3ACxoYU7jbiNc++6kry/N7lpuEU7S@vger.kernel.org
X-Gm-Message-State: AB4q+uHPk9uDD4pBKzFXaFYg7fWUw1wSNZ3cuWx2JnZKgZHIOg1LpJL1
	/hNjOIRhNJXoDlqahwMvHMGNt1XdGtuLTNo3/B2xpvIhlH2JvXGH+JfthS60WRof9dBGMzP6/tZ
	3u6O4q9hjbNU1wzoTaqrsyHKy6ePEG+E=
X-Received: by 2002:a05:6512:31d1:b0:5c3:a142:bab4 with SMTP id
 2adb3069b0e04-5c3b4bea7bfmr716430e87.16.1796817576280; Wed, 09 Dec 2026
 03:59:36 -0800 (PST)
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209115628.3153472-1-johannes.thumshirn@wdc.com>
In-Reply-To: <20261209115628.3153472-1-johannes.thumshirn@wdc.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Wed, 9 Dec 2026 11:59:00 +0000
X-Gmail-Original-Message-ID: <CAL3q7H68mEgpWuj9Woqd7c=z_BXcw9ssvuzs06U7xsdesVYVhw@mail.gmail.com>
X-Gm-Features: Aa3M54pEHp1FD4HYkVuGZ6Dc7pNrJL3c-v7e-7aUgBjPPZszaXmXp_hANIekF-Y
Message-ID: <CAL3q7H68mEgpWuj9Woqd7c=z_BXcw9ssvuzs06U7xsdesVYVhw@mail.gmail.com>
Subject: Re: [PATCH] btrfs/364: skip on zoned devices
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: Zorro Lang <zlang@kernel.org>, Filipe Manana <fdmanana@suse.com>, linux-btrfs@vger.kernel.org, 
	fstests@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:57=E2=80=AFAM Johannes Thumshirn
<johannes.thumshirn@wdc.com> wrote:
>
> BTRFS on zoned devices does not allow the NOCOW mount option to be set,
> so the test is always failing.
>
> Simply skip the test when $SCRATCH_DEV is zoned.
>
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Thanks.

> ---
>  tests/btrfs/364 | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/tests/btrfs/364 b/tests/btrfs/364
> index 61684059..f6716487 100755
> --- a/tests/btrfs/364
> +++ b/tests/btrfs/364
> @@ -18,6 +18,7 @@ _begin_fstest auto quick compress fiemap
>  _require_xfs_io_command "fiemap"
>  _require_chattr cA
>  _require_scratch
> +_require_non_zoned_device "${SCRATCH_DEV}" # no NOCOW on zoned devices
>
>  _fixed_by_kernel_commit xxxxxxxxxxxx \
>         "btrfs: dont propagate nodatacow mount option on files with inher=
ited compression"
> --
> 2.56.1
>
>
