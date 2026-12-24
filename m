Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798115505;
	b=bx1WGIOzNDQYyh+9D1pXOws6oAeLYA27sQtXm0Sz6uVPrQOr8OcvNY+Tj3AiuHV4ivMi
	 opZEOCBsrZJsDQ9BRR7wD/MDScCX+eyimzHepqLRP8FusPGsJy64ICWSrhzqvbX7EVVWC
	 q0vkyejOTorMfOtYPILClxTa6lNYa1/Z1V4uKlE/4csDWvvw5E07TTg5vtDuHAa+XyMqW
	 V5f2lthaUJEw34rVy6HghUR5u+A46Jz1J7gBWbK4Yuyeau/sbGjVxxmWuQDxYQklTEvzr
	 mjRMzkhPGkAZhLzmvckiMjbCENpAfvWTJWWNKoYCh/OHDtp/QJHURAw2fKza6H6Q8Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=2VjnMW3UJfM7uKog4WajQ8Koi9uDZN0UhXvUWj32Nw0=;
	b=xW7Xzipt3GDkxo68sXoNoh4eoZgKGU/CmLiFPIIfvICeMQgaTC5aMquHmkU/EC/l7b8m
	 lCxOlg7Agt30sakprpfoXf6EFGn/uXT5ZFjI+ibz557dqycPR0JgFh/EgVw8QmPA9NLu5
	 f+ap1+ttKiaNr63ZpcAiCn7s03qrfFDdCXqNSn5EgTJMQVn7335zDJ7HdsSd6eQaI056M
	 zV3yBglOnWCspLtW+fQoH3gZdqAY+eKk3vZqpa8osz9++1dPwtKx14UHDgzlMKmTNZ1hB
	 Buxekwk+D40FEU/SG2NyzLMd18t4BpJb1cMQRUomsJnDP/vY7fGPxHk88TZeRPEHuOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03sT3s0X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED859606A32A
	for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 12:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED859606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03sT3s0X
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so4372669a12.3
        for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 04:31:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798115503; cv=none;
        d=google.com; s=arc-20260327;
        b=jIp/aK4Pbw4ymERhppvRoPt+Q01B3W+SSFYaSNCQ31PGM6O23c59ST7j8+dWoF+cu/
         aq5xo7c8TiLI/f9cKEuGQtD6IV+GI3g/+sk3wYhqK3YCgpQcQDNxTFXDdp4W04ywiLQC
         1DuY/OuhGO9ioKc5+SRH6VGyW5Vs8sptf+rSD6WkcWHmCNlSost+5VFX8TrhCdrFgyJZ
         ikZzb3eVBJ0yXy2q8S3MhYqSJY3YNuX/wKW/HfwRxTtKJqFzLNStCpDsOYlvhSB2iRuV
         ZOXXJYJImztV+gjSEZAcncalus/rfBQRdjK2Y/+IEqJ1E9ZAvt5Zpd6LxxKiqfzsgLfA
         V8BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2VjnMW3UJfM7uKog4WajQ8Koi9uDZN0UhXvUWj32Nw0=;
        fh=5vMvtRrsRgU4+S9QqXxiMoJgBWKYAvOprqHmqlVBzdU=;
        b=G1taDC/3rdcAnRM/6E4vRb7/UO6apIw1JtrvSwT/Xj8YdV3Rsuz9ahBz1MIVNot/wL
         lAaH1LfwZqbH66jyqc0GZISP8DlZpG7ez06rUUEN+rEzXx7FImUQnBSXp8rxHJ/dXh6E
         FGBMnSXGyyGrVSSJdvHpCbTdoR5sdJIHGxQZOhjTaP8DPuyL/eNFkNJ6csfzy27he7OF
         yd9ukwEC0F8Tjfa6kxi0jiTShzhJA8SvcF1z6maCpDaCGUXoNCit9+VcLK8eOgcDvWkh
         vc9h5dogTzI4q/Y4HKo9yJ+SvyuA6LclxDnWGKYp1trv1koyAVAiosFWsAPmfYabMzeM
         MEYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798115503; x=1798720303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2VjnMW3UJfM7uKog4WajQ8Koi9uDZN0UhXvUWj32Nw0=;
        b=03sT3s0Xg1gTjBqnYFHyd+FWgMRGCdaA8qTyExDwRs2WpJ/+tXeVF0054ps4T4No5c
         WOi1Y7H4oFqe1UoSk9zT4jsbu55jrP9MpkTJU7xZBoyj5xzApH0cVeZ7GH5UaaHIEDDF
         aHZrH0TAR6PhrsGY6qtyz/MwjdK7CkjPn3ps5Zo+dSHNaCj4zlZqRA/J3w1RaFFk+EK+
         k9vMUdKwP/eiYCvLB4kXIy2PLOHDe9z//ydqrYefqIQdI8bpyQH6I/Du3+LQFZCmvAG2
         gIVofBllK1sf9iitU2fCmI7N9ghqEuGcowJuPPNHXFz2dh835IxF1K+v15lj1vhVfoRo
         ov1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798115503; x=1798720303;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2VjnMW3UJfM7uKog4WajQ8Koi9uDZN0UhXvUWj32Nw0=;
        b=uuGd/5fp1Lo4PV5FW3Z9Kf8DNkx+C8hbIT5/Mso/n6u8MT8/2ZvS+XRNxHpKbOUmso
         0B8sKZyqsuq6hNTTk6R8MWLFRHDCu24H3aEtuRGzJmBoTb9UT7azq2rjcdlnyjLxiuBL
         t39cNpRk5UUuKo9O1Ah9wTnEY7oUc93/Hh4X8eb/1P2x+4MpWKLS+4JvsTRZrkb8lItZ
         glnv8kwCk3fRkE5KklfDhX10qzmTl+dMxaNklKp/aczUlI0uqzqUDsDrGJpEuQ8DwIlO
         ljGej+vcaRiwZ9uEqmJogMEiEo5Z85pVP7NwzzWAqAxQjY3KHKMybHovTFXW9cvdMCfk
         Jtbw==
X-Gm-Message-State: AB4q+uEkDVPaXddnUgTvZt9GtIhVX3qwNqecHI0tzV3CLm//xporgrHU
	tlJ74zst6pEOxNqPN47tsvDrzCBYD7Cs9TB9w6BcMCy+7VcqEktfdomH71ZmwnFq4h7lHXKUuTw
	fIf4AHNP+Pm+npper+wOkV3Ao6RSO5B8=
X-Gm-Gg: AZFdTZcv6Q9Oe9GHyRHjIBxdmXLOxegbCPMAfoirY1SOkutZ0Pw6Xzr9nGl8wjEErA0
	Tj7VeFytK6LFa3lj6F6wDGaoMjCMDSfMtITKAvmYyKKZgEaObR4fzrd6joDKYepyqHLs/iSd2p/
	A2N5BrawRhIkBWf+XwNfQUohTJZn3/c0jeV+yYIEMSGqVf/arb9BYDt3uWUexaDMewZgf69UMPb
	7UqpK94I/F0bvoaIG705Wslo8Wy5KqNL9aMWXw26+Sr95Bnz1kq1FyVnSeLjrgim1F595Y3HKh2
	i4SMjj/IlAdme8upZKtoIPow8a5h2A+UUohE4FVqJeQ+tufBsY3TxESZl4FE8m20scVYy5iyJ5E
	MBYbd0sH6g/0LDjTw3p3mQt871miN0ZoUT57tX3ohkc8VpGxhMcdy7iJ6ZJ7NPcfrJOhLBX+piZ
	gsm9PwazCinAkAz7qPeeiHijX5UIYz3f7M6l3+
X-Received: by 2002:a05:6402:a0d5:b0:6d3:c664:4afc with SMTP id
 4fb4d7f45d1cf-6d3c6644dd6mr3692114a12.3.1798115503191; Thu, 24 Dec 2026
 04:31:43 -0800 (PST)
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223070307.727962-1-shawnq1@163.com>
In-Reply-To: <20261223070307.727962-1-shawnq1@163.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 24 Dec 2026 13:31:31 +0100
X-Gm-Features: Aa3M54pMOyZBKa9G5vT7yzjp8QUES1FEwGYGnmi-W_Uvi4d2c8x0aoOMd36l16s
Message-ID: <CAOQ4uxiPA_gmgTbVgiZ8FUkeyCsfT06M4ixjqw7q0vFrPt2W3Q@mail.gmail.com>
Subject: Re: [PATCH] overlay/118: test writes through open immutable files
To: Shawn Shao <shawnq1@163.com>
Cc: fstests@vger.kernel.org, ebiggers@kernel.org, 
	linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Was there a reason to CC ebiggers?

On Wed, Dec 23, 2026 at 8:03=E2=80=AFAM Shawn Shao <shawnq1@163.com> wrote:
>
> Add a regression test for an overlayfs file opened writable before
> chattr +i. After setting the immutable flag through the overlay mount, th=
e
> test writes through the existing descriptor and checks that the operation=
 is
> rejected and the file contents are unchanged.

new line needed

> Signed-off-by: Shawn Shao <shawnq1@163.com>
>

Thanks for the test!

> ---
> Tested: bash -n tests/overlay/118 passed. The same pre-opened-descriptor
> write path was exercised by the patched-kernel QEMU reproducer.
>
>  tests/overlay/118     | 50 +++++++++++++++++++++++++++++++++++++++++++++=
+++++
>  tests/overlay/118.out |  2 ++

Sigh! why do the bots keep picking the max+1 number
while the ./new and tools/nextid tools in the repo select the first
free number...

Anyway, for ovl tests of ovl fix patches applied to my ovl-fixes branch
I maintain an ovl-fixes fstests branch on my github.
https://github.com/amir73il/xfstests/commits/ovl-fixes/

For my convenience, please use test number 093 so I can apply it to my
test branch.

Zorro can renumber on merge if needed.

>  2 files changed, 52 insertions(+)
>
> diff --git a/tests/overlay/118 b/tests/overlay/118
> new file mode 100755
> index 0000000..2065f47
> --- /dev/null
> +++ b/tests/overlay/118
> @@ -0,0 +1,50 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +#
> +# FS QA Test 118
> +#
> +# An overlayfs file opened before chattr +i must reject writes through t=
hat fd.
> +#
> +. ./common/preamble
> +_begin_fstest auto quick perms
> +
> +_cleanup()
> +{
> +       cd /
> +       exec 3>&- 2>/dev/null
> +       if [ -n "$testfile" ]; then
> +               $CHATTR_PROG -i "$testfile" > /dev/null 2>&1

This cleanup is wrong.
There is no need to chattr -i the ovl file
Instead chattr -i the upper file in case this was run on an old kernel.

> +       fi
> +       rm -f $tmp.*
> +}
> +
> +. ./common/filter
> +
> +_require_scratch
> +_require_chattr i
> +
> +_scratch_mkfs
> +
> +lowerdir=3D$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
> +mkdir -p "$lowerdir"
> +printf 'original' > "$lowerdir/testfile"

Better also create a pure upper file and test both files
(chattr +i with and without copy up)

> +
> +_scratch_mount
> +testfile=3D$SCRATCH_MNT/testfile
> +
> +exec 3<> "$testfile" || _fail "cannot open test file for writing"
> +$CHATTR_PROG +i "$testfile" || _fail "cannot set immutable flag"
> +
> +if printf X >&3 2>/dev/null; then
> +       echo "write through an open file succeeded after chattr +i"
> +fi
> +exec 3>&-

Nice for you have not covered all the cases that your kernel patch fixes
and there is an easier way of doing this with xfs_io:

$XFS_IO_PROG -c "chattr +i" -c "pwrite 0 1" \
               -c "chattr -i" $testfile 2>&1 | _filter_xfs_io_error
$XFS_IO_PROG -c "chattr +i" -c "truncate 0" \
               -c "chattr -i" $testfile 2>&1 | _filter_xfs_io_error
$XFS_IO_PROG -c "chattr +i" -c "falloc 0 4k" \
               -c "chattr -i" $testfile 2>&1 | _filter_xfs_io_error

Thanks,
Amir.

> +
> +if [ "$(cat "$testfile")" !=3D "original" ]; then
> +       echo "write through an open file changed the immutable file"
> +fi
> +
> +$CHATTR_PROG -i "$testfile"
> +echo "Silence is golden"
> +status=3D0
> +exit
> diff --git a/tests/overlay/118.out b/tests/overlay/118.out
> new file mode 100644
> index 0000000..3daed86
> --- /dev/null
> +++ b/tests/overlay/118.out
> @@ -0,0 +1,2 @@
> +QA output created by 118
> +Silence is golden
>
