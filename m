Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374742;
	b=T+r8xDGs6efeMT5p4K7VyS578xuHTYceZ6JDjfdGeDPEpuButW3on4+KLXoep1PU44X3
	 uoeWrpc4uyc88/ZofkSRzstzbw2+dyJDApMHEIRMuc33BT7QAuzIJsatbiS38AfggM8C3
	 DOiXBDJCUJxPHqcS04mG7Va4lVES3VoMBNTVOqUwlC5CeWZgY4wxHoGhF/g27iM5/+rA4
	 WrDCHNKSMjrWlL/eK0a8sf4I+g4wROev5v9J76ZsEBBY8bQau1Uoq5vpdLno4KU6PVxpw
	 u1tkMfUVeFl0zYA1K/BWv12kR/8JmfUIS2ltzwA//vsn1N3Cg6INHA6R2G1X5wgvlaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374742;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=HzPVKZPPiW+bimy2M3ctMl9MnenRizxZ15uqScLCf8U=;
	b=TbIz8cVTxSH1NoygFqUrc7TiiETFpbAcjAy4Se55HEQy8MHakfrak7/ZVSgRCdcNln7n
	 9oWG22y9QO1TwWJRlmNjvu/RelepE5gwYc8+e0DWLGYUTEOyzHPE8B/DlrH7k7BP8I2Jr
	 h91m42p1wGeKSCwVVVsqPFh6WlxD6TADYzrfWpUgVRySY5mohFZatHQSPphGJkR7qGZlL
	 TOHJnGkNzlekFsMp8TQu9LEwXFvs2teQbzcBNaX6gh3YIIYGAQCUxUZ7iDqV1qJS8Ovof
	 g+qibQuFUJeVtsjOU2sBSSzmy8vEXa+Kt/GLBSAPF+WQ7oDYotKRaR9TvXzZsQ7S+BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=WTFTKIpn;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xkDZtKu7;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09459606A31F
	for <fstests@vger.kernel.org>; Tue, 15 Dec 2026 22:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09459606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=WTFTKIpn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xkDZtKu7
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.phl.internal (Postfix) with ESMTP id 4A751EC030C
	for <fstests@vger.kernel.org>; Tue, 15 Dec 2026 17:45:41 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Tue, 15 Dec 2026 17:45:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1797374741; x=1797461141; bh=HzPVKZPPiW
	+bimy2M3ctMl9MnenRizxZ15uqScLCf8U=; b=WTFTKIpn2qa3odEf2IiHcmDIzn
	TWb5GN/+hzcbsSuPhDeIXf0yjGFhMHzojnof3HYcKp+HkG/4jFrU0UfF3VUdiS2t
	bFyytGSYhMl2pQO8FlifcneicG7OSttR7h5+Ah3L4iKP2xdaRZL/6IdK7Svn/mDC
	TT1IAw2l5Wc+NjrbqEB5VWmWuxqGNwG/9Hu7CXMw9JGOSusc+QCNqdFUDomTqPBF
	Mmsw08qKza1gNrSM3649G0eOF06NusOC3ZDJNxNFTERY5OwUo2flDMeHwBx58B4H
	0CvFUIF/V7gTYLkjlre3MUXxh8V4L88HIouxeWdbuikTmmWhniA+tYZR3jUA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797374741; x=1797461141; bh=HzPVKZPPiW+bimy2M3ctMl9MnenRizxZ15u
	qScLCf8U=; b=xkDZtKu78Npc2l9hRY7bIYyNkv6pGq64+d6kpb/ielqZ1Znyb01
	ptP+vXmvAZxHz/T6vMhK79HSk3oODKeBx5nnDOXTHNvl4YZHWWQiwRxEqXiijC2c
	4Uh8OV89iDqhqnU9pjQ1sLz21RSqcJrUjR2baMZKJXe+Q2BAGVyxTSexjNCVjZd7
	T+dwXLiepz/uFJOEFkCWGuKmgjQnBy2XEUvVNLQBB482m6MhbYOh5NLvZ/15v6VG
	M0iYd/3FHcu25vegZr375cwC6LLqXN3ghn9LGjuLn2R3USiU04522FYdAiWK1OY7
	TJk/FcgKawRtXhQ2D8kKJHQl8E4rGOQcrIA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797374741; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGZzdGVzdHNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm2:rsa-sha256:vaX5pVQdQ4skE2Guv/3NEcb0eSmFT69pdwzFvgGImqTMYfg
	ir2vFAaFzRon27ddCc5SbxffRBmMATnd0LPaiGW7IHBAKx17XCHpWqe9gH54hleq
	wwjJU67dq/QRdfpg0nXh6LYFnvpxa65eLuBWaokUvQqHvXm/3uItQfHGD5XSaVd7
	AROt8mWCCFpGyKMlxLQMByo8D547Vh5y/Lj21uNdxXys/+dKlpencaPKbtRqjkvD
	YjfxRgc+lCZBBGmYN1ehSAQL1C5qGQWRFVX/fwFLW86UfV13W8gZIwAbOidsRpuW
	Yqo0BdEXOIq4MjCkxtZJdp5UCg6+Md2Y5+IFn4A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:sKuhk+Na3BBre70V9EpvI49q0zbxom8ExkESPBCR6A0=:E2YeMvq12QH/Uu+MzGzMTaqQWsluIp13e0e30qQT28w=;
X-ME-Sender: <xms:FcMha48Iaem28YmJQqVBWOznpZbmNt6YYOvqFVsDcrJ3RsQGjufS_g>
    <xme:FcMha-gsXX6M3VIamdrZBx6671I-Wr1mgYGFmgBYKVs8EwyBlTB3-49Ao0-OfcVP6
    x6lc7-CH4f5a8jnVUNRjYYN6aOafy8KzKCvxBJhZoBtAZAqS2459qm_>
X-ME-Received: <xmr:FcMha4fEJcfGfyIXX6cfM-NCV83xY7gc9-TR1O-yrAIbPqYkMC2gSULz>
X-ME-Proxy-Cause: dmFkZTE7uJ8RTFRBgGhtkUGyCYggaq3hnCkBdj7B56JZu/okqarJy30ArCyrZ8TltKzf4K
    +2r93ir1ZUdCsbye3MJy+pcLs6tMMTda3EmWpPwtmiUxqtCXJXT5Ia948eC/Nqpw+219NF
    bKmPnCnab1BnUAtyBAaYxpzgefGp5OUIsJ0iR5dRVIpcE0e4M8ndaTAR3OdptOk1YgLcnu
    NVKbkkP+jt0IXNGgUZ4VL9mITkna0v3WoGFNYIsLXk3AXL6Jh+Q8SN4i6BrkXwYo0Ip94m
    Tq6RJPzxNpWwh9nqr/XplVe/yadl+L/tCTbbmPpdcqFyHLCzUXuLjaL/ixZNbsCzlNoknz
    pz/dCcrJ47guRYq3309I570wNe/1CP4sqV8oNi6oZpXFyAiJkSYagyegwvhv/LurFBwl4O
    jn1uUvHLuCc6PrPaF4JZXR2VafhLGLrYNCTktGqp+cElhCv6ICNOegpxaeP5FWT9v3q4RR
    uX7CrA4JL9Dr8Bi8GmxmyhB0OKQKZ4LIP6/NfVVPW9h3Nlh4K2m4MAF+cjswYnS8OYy6gR
    eK1oQPjwwDI8sXUwIdlHc60CMEi+qyUe+Ak8jPzLZlqRIMgLoRusvgGaTI162gHPd3ng5l
    abYWzL+CxCNoV0lyg752epjjBqgKrNvnzHjttDjGeroKwM6+rvE2MSiU5yqA
X-ME-Proxy: <xmx:FcMha1pFsEY1Y9mTGEbhuSSVOXvdgMNVHglPRxFfkHIQMoZzBBPm9g>
    <xmx:FcMha9B2P_q8QWXmSp6P6_9LlBJDv_3-syxkOH4jH1lEfn7oYQf3WA>
    <xmx:FcMhayZdsZRj_nH_WciwY_91TE8ZpU6Cw3eHnAFMEEW4ihYHArR60w>
    <xmx:FcMhaw5gTx_-sSoOpIpVmXr08IkCJJIX-4VnAVzZ7XAWo5MdaSU2yg>
    <xmx:FcMha-eqTHnZ1q-AdjPnbTjkFnrWbkYjtNUty7JLY62uAPO2BJBgUC1R>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 17:45:40 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: fdmanana@kernel.org, fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Filipe Manana <fdmanana@suse.com>
Subject: Re: [PATCH] generic: test fsync of a file in a new direcory with a
 hardlink removed
In-Reply-To: <0e9facfab3e5b9750b551524cf95d8a29d0a3726.1795541960.git.fdmanana@suse.com>
References: <0e9facfab3e5b9750b551524cf95d8a29d0a3726.1795541960.git.fdmanana@suse.com>
Date: Tue, 15 Dec 2026 14:46:19 -0800
Message-ID: <878q1qxiv8.fsf@bur.io>
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

fdmanana@kernel.org writes:

> From: Filipe Manana <fdmanana@suse.com>
>
> Test creating a file in a new directory, creating a hardlink inside a new
> subdirectory, open a fd to the file, remove the first link, fsync the file
> using the fd previously opened and power fail. After the fs is mounted
> again we expect the file and the directories to exist, but only the second
> link for the file exists.
>
> This exercises a bug in btrfs that is fixed by the following patch:
>
>   "btrfs: fix loss of fsynced file after link into new dir and unlink"
>
Reviewed-by: Boris Burkov <boris@bur.io>
> Signed-off-by: Filipe Manana <fdmanana@suse.com>
> ---
>  tests/generic/900     | 65 +++++++++++++++++++++++++++++++++++++++++++
>  tests/generic/900.out | 15 ++++++++++
>  2 files changed, 80 insertions(+)
>  create mode 100755 tests/generic/900
>  create mode 100644 tests/generic/900.out
>
> diff --git a/tests/generic/900 b/tests/generic/900
> new file mode 100755
> index 00000000..1bcf2e59
> --- /dev/null
> +++ b/tests/generic/900
> @@ -0,0 +1,65 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 SUSE S.A.  All Rights Reserved.
> +#
> +# FS QA Test 900
> +#
> +# Test creating a file in a new directory, creating a hardlink inside a new
> +# subdirectory, open a fd to the file, remove the first link, fsync the file
> +# using the fd previously opened and power fail. After the fs is mounted again
> +# we expect the file and the directories to exist, but only the second link for
> +# the file exists.
> +#
> +. ./common/preamble
> +_begin_fstest auto quick log
> +
> +_cleanup()
> +{
> +	_cleanup_flakey
> +	cd /
> +	rm -r -f $tmp.*
> +}
> +
> +. ./common/filter
> +. ./common/dmflakey
> +
> +_require_scratch
> +_require_hardlinks
> +_require_test_program unlink-fsync
> +_require_dm_target flakey
> +
> +_fixed_by_fs_commit btrfs xxxxxxxxxxxx \
> +	"btrfs: fix loss of fsynced file after link into new dir and unlink"
> +
> +_scratch_mkfs >> $seqres.full 2>&1 || _fail "mkfs failed"
> +_require_metadata_journaling $SCRATCH_DEV
> +_init_flakey
> +_scratch_mount
> +
> +# Create our test file with some data.
> +mkdir $SCRATCH_MNT/testdir
> +$XFS_IO_PROG -f -c "pwrite -S 0xab 0K 64K" $SCRATCH_MNT/testdir/foo | _filter_xfs_io
> +
> +# Create a subdirectory and a link in it for our file.
> +mkdir $SCRATCH_MNT/testdir/subdir
> +ln $SCRATCH_MNT/testdir/foo $SCRATCH_MNT/testdir/subdir/bar
> +
> +# Now open an fd to our file using its first link, unlink that path and fsync
> +# the fd.
> +$here/src/unlink-fsync $SCRATCH_MNT/testdir/foo
> +
> +# Simulate a power failure and replay the log/journal.
> +# Our file should exist with a single link, as $SCRATCH_MNT/testdir/subdir/bar.
> +_flakey_drop_and_remount
> +
> +echo "Filesystem content after power failure:"
> +# Remove the 'lost+found' directory which only exists in some filesystems like
> +# extN and remove empty lines to have a consistent output regardless of the
> +# existence of the 'lost+found' directory.
> +ls -1R $SCRATCH_MNT/ | grep -v 'lost+found' | grep -v -e '^$' | _filter_scratch
> +
> +echo -e "\nFile data after power failure:"
> +_hexdump $SCRATCH_MNT/testdir/subdir/bar
> +
> +# success, all done
> +_exit 0
> diff --git a/tests/generic/900.out b/tests/generic/900.out
> new file mode 100644
> index 00000000..01988d0c
> --- /dev/null
> +++ b/tests/generic/900.out
> @@ -0,0 +1,15 @@
> +QA output created by 900
> +wrote 65536/65536 bytes at offset 0
> +XXX Bytes, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)
> +Filesystem content after power failure:
> +SCRATCH_MNT/:
> +testdir
> +SCRATCH_MNT/testdir:
> +subdir
> +SCRATCH_MNT/testdir/subdir:
> +bar
> +
> +File data after power failure:
> +000000 ab ab ab ab ab ab ab ab ab ab ab ab ab ab ab ab  >................<
> +*
> +010000
> -- 
> 2.53.0
