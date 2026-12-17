Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540783;
	b=Ld1d5rPsuPWVDpp0Nzn7y2DC+R/YE3JlM/1lEgH+085f1Hn0LDpXfOiVhr8KJpV70QqU
	 JiHMPhVqoV6vrtgYdoE2SS2605MdXMoAhbvtq45KS2HJP1t8GydmY4w/RzOW3/6/oY2LJ
	 TAngzw3pcVhSqc8BsfcKIz+c/F26jtxAC2xjD4+E0rHxBR65/gLsnKVDhkO4pTBWMKt21
	 doS1XigC29TX3g+34h9SuEdEgqB56/g6Sp3TmGJ4PqNg/kzwmAM4+urspEmIbxmWBtqLR
	 Wabz0nxF7hsbxf2f0EBxttetUm3Q92lSFe/azyeX0XtAEOgdWULtFy8j4UrXvt5BvZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zSDTLwleBfa4/d8ycHPvTl1FJjc9qriaOVqYpFbkwTg=;
	b=rqPDdCz0sDU+vQIID+lU0zm17AJsNzdHkpqMKID/JgWROvmbHnjfGdrPsP6A5m2zRP1T
	 uLCvLGNhBmkwyPdRQOkfN+kAhakSP8EGn/5OzIphnYa1DBwZ50xV95gPI+AkHBYNrfBzj
	 cPv1HZWMamGSBF0cp6jRInRQMaj8dUgldkv31lFtCtAAStuY1oLZoGMkrak1e1qsHi2Pd
	 jENtwhFtidAdTu8n4WlEgLiH7fjU9MukGdrp4eroR9k6vMIbJA3H7yfbLt2peP8agqrcZ
	 uvem1tcqRgDvqbyoVilW1bVj4yIdLknCauNQy0zOBaATOJHnwFzMSNWfrNM4rUOl0wA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xl3KgAY2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12E20606A323
	for <fstests@vger.kernel.org>; Thu, 17 Dec 2026 20:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12E20606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xl3KgAY2
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so1354322a12.0
        for <fstests@vger.kernel.org>; Thu, 17 Dec 2026 12:53:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797540780; cv=none;
        d=google.com; s=arc-20260327;
        b=aqVcgOEkVOGhU512sRxPzuoBI+McSY6IdkGfg5oLTmn1TlYcAiiRZIxkaMIWa+x2S0
         PaCJKMJgN+c351sUNGLgfcHQY49TgBvA6D7oIifLfsI7K/ESQPLnYuQND8OVUV5kiFkR
         ef5UyZidqLD4ce2zVeY+bCSD3tsdSsX2YxSJRPuvPFdQaEzb1q+PCWsI2MY+aRJKJIHk
         D4qGsIn4/wKVUwycJ6R01vhhFJhmKC80Djvjt7OFdwWpGrmEGdN01QlNCeJzIgnsARkP
         73spvEETTkdNU2VnGfZa+QxwQQXSlgm3fE5FDOIiX+CmhFK7Tkuy1OJV9o5hPM14KNSd
         M4wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zSDTLwleBfa4/d8ycHPvTl1FJjc9qriaOVqYpFbkwTg=;
        fh=7LYfGMpahPq2bQpLY6NER75adj7TaRptBqBgBF9FClc=;
        b=VoI6HeFFTcb5dITxB/gLzk8qhjdyEGC87dsDUenhzGUoNh+HqHy1Rym0i3SzVoNmtN
         gmpterEkNr/lAJN6vNwo++2DM9hPluXkVLXc8F5eCj6dV85/WhCUMJq6oOjDeRr4rwlF
         fTMIrgYgIOD+gxees28SqVyJqsIgOFr5+OT/x+f/0rfeNDqfLTrnEWODF2nsMMSz3tFb
         Ix1Gbee0ATtbz7G9sGZwkC/eIPmStAm5+YhSYSRRtfn5WtOgsm3b+jIc/pDw4wvgpUbD
         yPkaIaVhzyPZ3n4cLfejshoJ6jFh1CvGUPxO35bCzX5GF4hlNQ7gxC7X7vWqeNmArlXF
         iXIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540780; x=1798145580; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zSDTLwleBfa4/d8ycHPvTl1FJjc9qriaOVqYpFbkwTg=;
        b=xl3KgAY2p+5oFHXV8IK0yu0qEspkWdAslX5qJxzeN9Pp9LAncwETdUxDLHAMlOm6uk
         2WhjNpra0WWWOVEG7GzRD8VXAs6HPj6RSfs3NTEBcR6fYPTtaGEpuDVRLWyPGzSevaeH
         Y2zqRUvQHtN3kc6tmdoQMg0dUhypNpvKCvohJVfOYnxSXIQ3bbNY6ioJiJ9eC/FmTuTx
         SDybbGLWEN4H/1VqhVkVrec/WuMO/5EFQO2n1gwDJu6H11fbdcTFlJGjYt+3BwcVRRkf
         SxZKni2xSf9/EoA88U8P8OuqUAn+HL5RzgO6kBLp54XbnpOB7iZq9ugLaL+DNh6szSrq
         TSnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540780; x=1798145580;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zSDTLwleBfa4/d8ycHPvTl1FJjc9qriaOVqYpFbkwTg=;
        b=1WUILIB7odCrgUt9coZKXk2Wesu+3KCmmhRi0BzDDpWO9aWqjqvM97AzsRfgULNQkc
         aK+pfdFFT/A4LZzlJeh1bhtqt7+Qiy2pJQPZatDmVPxa7L1puLtboYhz3QUW/DIRGb36
         6d27rjNKuuM2IUasxBe48ZfQZghkwEkg8jJmQe4yKl9zr/rCsv5Np00la6GKwFGxsdja
         E3LZe7Azi3wCE/CGvEQGTqL242phNsPyR6l9V9z9U/YJcUYMy5yPxUkleOYfs+D3VdZX
         JfyKeDo0vKBL+Rp9UKR/Lf+HdO3Tdng0OXYgY4PcVTdqpfNAZQcp8g5UJ4KwFdwnonlt
         nTKw==
X-Forwarded-Encrypted: i=1; AL+hErGGmM5riKhS8XwGwpQDPcZlXQlhbtrPMvzY1eMMgDSE/sX6v9Ae7cA35czID/xTp5ikFiCcFXda@vger.kernel.org
X-Gm-Message-State: AB4q+uHgcVs0HbbnaQl7ZvWA3QhBpBnP6e6Brl4g6PIldtIz/+WOmcep
	zEc6UMwhXEGrdq+ioGNdv4ZDeXvdvlrvRN1Jrxa4BCb1XykgLohOsnZda96OENevN3oJDoD0gab
	Cm+4Can48EjIrGJtGcoS0s8HfzEKm1bw=
X-Gm-Gg: AZFdTZdW3PsViB706nytDKhJVHLaiVVvKlwsdTdSger5vxQlbu5jgd2lI16agBm9/oY
	KU8JwgOvAXcEPzFG1WHk3dtWnl9KbqYjh4K1IuW38puFVYQ/PxIs/QeltfH5taUiSPQq7eKbsKB
	Vd4wW/SMG9FeXr0Wop/uzKpYoP+cwYnYOQBH2xPvxLPjqZAFsoZTHMWcJFmZuNMJpTUbZ7xhyFJ
	N5VvHkg1g7oRuvygNu0/GaR9CSLHPmb9VUwwxUuWGgkHnekcDuEADKy4QQevFbXG74E9OtRj3mw
	nusvCtYA74mh/HgeJVPluFvyaj5gIrqd4aQ0Y6SiqxnxPXIuaLnkKrSrgt5uX4pskKTe2jgoAss
	XTZl5KQpGBMBL+E9B3oPgj0z7FNbbSgVa/UNTBLgt+MQKbNW/ylNC/7c+BtcyY6bTn6w9s8lAcw
	/KZEz2MawoJa2PnzDE
X-Received: by 2002:a05:6402:13cd:b0:6b6:efc4:9eb2 with SMTP id
 4fb4d7f45d1cf-6cb2eb5c49dmr1933964a12.0.1797540779973; Thu, 17 Dec 2026
 12:52:59 -0800 (PST)
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-ovl-untracked-warning-v1-1-2a6b629b8576@bacik.io>
In-Reply-To: <20261210-b4-ovl-untracked-warning-v1-1-2a6b629b8576@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 17 Dec 2026 21:52:47 +0100
X-Gm-Features: Aa3M54p63ktcUDh8S7NtxL3CnZetz-aYDpLbq133JjFn-P-Kbns_jbVusGiOMDQ
Message-ID: <CAOQ4uxha5xCseMBzWMq5x5Cjt4cja5iV=J7-qaF1FezSycMQKA@mail.gmail.com>
Subject: Re: [PATCH] common/rc: catch inodes that overlayfs fails to track
To: Josef Bacik <josef@bacik.io>
Cc: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org, 
	linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 7:11=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> A test can pass although overlayfs has missed a modification, so that a
> crash after syncfs(2) or unmount would lose it.  With fsync=3Drelaxed,
> overlayfs only syncs the upper inodes that it has tracked as modified,
> and few tests shut the filesystem down to check what is on disk.
>
> overlayfs prints a warning when it evicts an untracked inode whose upper
> inode is dirty:
>
>     overlayfs: upper inode is dirty and not tracked (ovl-upper/file)
>
> That is a pr_warn_once() instead of a WARN_ON(), because a direct write t=
o
> the upper filesystem can cause it as well, so _check_dmesg() does not
> match it.  Since check writes to clear_warn_once before each test, every
> test can print it again.
>
> No test of the overlay group or generic's quick group prints it.
>
> Fix by adding the warning to the patterns in _check_dmesg().
>
> Suggested-by: Amir Goldstein <amir73il@gmail.com>
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---
> The warning is new in v8 of "ovl: only sync what was written through the
> overlay".
>
>  common/rc | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/common/rc b/common/rc
> index 750a8d836ccd7..036520105d0c5 100644
> --- a/common/rc
> +++ b/common/rc
> @@ -4992,6 +4992,7 @@ _check_dmesg()
>              -e "BUG .* remaining" \
>              -e "oom-kill" \
>              -e "UBSAN:" \
> +            -e "overlayfs: .*is dirty and not tracked" \

Hmm, this feels way too specific.

At first I thought we should just do something like:

/*
   * A condition that tests must catch, but that is not a kernel bug, e.g. =
it
   * can be caused by changes to underlying layers.  fstests and bots match
   * "WARNING:", but this has no stack trace and does not trip panic_on_war=
n.
   */
  #define ovl_warn_test(fmt, ...) \
          pr_warn_once("WARNING: " fmt, ##__VA_ARGS__)

and be done with it, but Claude warned me that we may be getting spammed
from syzbot if we do that, because this evil bot is doing nothing but chang=
ing
underlying layer on mounted overlayfs.

My second idea is

#define ovl_warn_tampered(fmt, ...) \
          pr_warn_once("possible changes to underlying layers: " fmt,
##__VA_ARGS__)

So that the _check_dmesg() trigger would be as generic as
"possible recursive locking detected"

[ Hmm.. strange - the lockdep print already contains WARNING: anyway:
  pr_warn("WARNING: possible recursive locking detected\n"); ]

Anyway, then we can document an example of this special warning in the
Changes to underlying filesystems section in overlayfs.rst.

There might be other places in overlayfs code that we currently issue a
WARN_ON or no warning at all that could use this pattern.
For example, the existing case in ovl_drop_nlink():
"Changes to underlying layers may cause i_nlink to lose sync with reality."
which is also touched by your patch set.

Thanks,
Amir.





Changes to underlying filesystems
