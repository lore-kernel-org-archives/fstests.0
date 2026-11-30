Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031325;
	b=AOMdNdcSxtWMerM9JW1q36ZMvKRjOCDA0daFmLW7IZ8w/BUMxaLXBpOGgR/3/hloxyDm
	 Zsr/PLQgk5vTixm3Xy0+FUTvaEWgiHxFZWtMYA+BQ1/2bMTqSDMisxs7EjYh4d+xpGCaF
	 E/O1tkZaz3Lh9dh6QvhDXZmYQO0Y8nikauTHOVkie8qZrfv42PymQFNLPnzOD4LFlxrX7
	 Fn21qfBHo3pAT8P5mbHue5bBpe8Do6DURkDzw2qOEt1obzd+7+GPOJDUZoXbdDkuwlEnK
	 yVJYkzZv3w9zFDb/I5CkugixW3XQUWBUHrghajRdbFimV+0YTujmsNRvu2aNIfnMevg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031325;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fwiV0+iSIh1Cd1rloUPcv4JcWeF/JOAwJelGdu12PfY=;
	b=L00Pw+CIeMcEwcRaKvptv0j1lyNKLuXUdD3bG0rbt8hLFo2nK1y5QPWL6XnzslKMeMYQ
	 E8FGO3mu8hDpej5bY0BFt3pvXbpZj/w7lNVo+tAX6JLYsNXjvH2triEoawNZhfRxxS8Nz
	 AMw+Ghq+d8Tdaf7uZpQXnoFPKWhg5rVn6ZXRVEdTONB9Pmt94fDktlxIv8IuJ1p2kUIj5
	 7UErCAKNY9jPWLXVxY1AABzIWgIRInMVPmNB5g+BSIZpBhpK/7khg3JAoBa2e6F0LpxRc
	 q67F9Fsdg+mg/TbTd275eCepi+x11mNRhymq40ZhSy7SZFeJ+Fmy91Np8yVUzDURUpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=mHg3NLuK;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FAC606A683
	for <fstests@vger.kernel.org>; Mon, 30 Nov 2026 09:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7FAC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=mHg3NLuK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796031321; x=1796290521;
	bh=fwiV0+iSIh1Cd1rloUPcv4JcWeF/JOAwJelGdu12PfY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=mHg3NLuK0JQrbMpdqXa4uOm6rWVBc4/PO3+n1Y5N7Y0vvHN+xuSDzINMUlp/d3PCV
	 rPmHleTop5YXBvFi6wiaE8e6m25oOLr2Bdqzqz2HoB2MWj3rcP6vBRwxFHUeFzID52
	 llqSdPodESBXqdWZXk0q9eVQ/a52PD+pi8QeGJZbT9G+kL9D32VoSGcCicYSJqQ8v6
	 q08WKAsE8LWqmKnZTiHmTWDtxwp9hIIZpiL6OAZjX0CR0uo/y2lAJAxJfPk2S8xvWg
	 x3iil2uGeuPz3EFJlJHTcqFh4P8oRqUy02tYBJ/xjeD88s+Xkt0zxKXMz0GqOFgQLq
	 48tQ8A8fgFhiA==
Date: Mon, 30 Nov 2026 09:35:15 +0000
To: liubaolin <liubaolin12138@163.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: ernest.borowski.git@proton.me, fstests@vger.kernel.org, Zorro Lang <zlang@kernel.org>, ntfs@lists.linux.dev, Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>
Subject: Re: [PATCH v2 4/4] generic: test a short copy into a hole of reused blocks
Message-ID: <179603130921.1743548.12366239856922820564.b4-reply@b4>
In-Reply-To: <9c2b4abe-8150-4b90-ac31-c3c3de90034e@163.com>
References: <20261126-ntfs-reproducers-v2-0-7d5fa5a688b9@proton.me> <20261126-ntfs-reproducers-v2-4-7d5fa5a688b9@proton.me> <9c2b4abe-8150-4b90-ac31-c3c3de90034e@163.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 6397773488af2b7ec90fe58e1e43f798d609f593
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 07:43:23PM +0800, liubaolin wrote:
> > +# Online discard can make freed blocks read back as zeroes, which hide=
s the
> > +# missing zeroing.
> > +_exclude_scratch_mount_option "discard"
>
>     This helper checks MOUNT_OPTIONS using a substring match, so it also
> matches "nodiscard" and skips the test when discard is explicitly disable=
d.
>     It also misses discard enabled by default.
[...]
>     Could we check the effective mount options after _scratch_mount inste=
ad,
> matching "discard" or "discard=3D..." as a complete option so that
> "nodiscard" is not excluded?

Yes. In v3, the test reads the options of the mounted scratch
filesystem with findmnt after _scratch_mount, splits them on commas, and
skips only if an option is "discard" or starts with "discard=3D". So
"nodiscard" no longer causes a skip, and a filesystem that enables
discard by default is skipped (for example btrfs since Linux 6.2, on
devices that support discard).

> > +$XFS_IO_PROG -f -c "pwrite -S 0xcd -b 1m 0 512m" "$SCRATCH_MNT/fill1" =
\
> > +=09>> "$seqres.full" 2>&1
> > +_scratch_sync
[...]
>     Could we check the results of these fill writes and fail on errors
> other than the expected ENOSPC? The _scratch_sync results should also be
> checked.

Done in v3. Both fill passes now use a small helper that captures the
xfs_io output, still writes it to $seqres.full, and checks two things.
First, the pass must run out of space: a write fails with ENOSPC, the
fill file cannot be created because the filesystem is full, or the last
write is short (xfs_io stops without printing an error when a large
write hits a full filesystem). Second, no write and no file creation
may fail with any other error. The _scratch_sync calls after each pass
and after removing the spare file now fail the test if syncfs returns
an error. So a fill that stops early on EIO now fails the test instead
of continuing to the short-copy checks.

With these checks, the results are the same as in v2. generic/818 fails
on ntfs-next at 512-byte, 4 KiB and 64 KiB clusters, and with 4 KiB
sectors (the file shows old data after the short copy). It passes with
the delalloc series, and on XFS and ext4 with 1k and 4k blocks.

Thanks,
Ernest

