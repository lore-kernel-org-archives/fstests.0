Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657804;
	b=p3SwZi73Q4sEevMqvwsCGcdcI50KcFdkKD9iWCqi3OLyLXou59HGKLX1cp0kYtXjA++0
	 0JewwBXPkLUKMVdMZbSIK7NOUbH0bLntSUk/+hFxCy7TLe8XEiD3vBiJMqV4egeIGACnc
	 +7LFsIENs4s+LSUcmMju6yL4AihxyyKnjpPK83SYjWKXx8wNRUS+Lvz929/MwudMGzH7O
	 RjffbUF8yghcOG2DEUJHSrm5NPbcrec9IuClphXRD/n087RYtW8PjrOyVRqkSVo/4QLdI
	 WRt8JKrvr7vb3kVngBeOwVwQKK2S523A4OrKJgyeQ8UpDJBZKLKV1uPE5TJJImTh9ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657804;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eKWDNbHpJWg/EBDslgl9fERG67kcXQup92EDBU4aEz0=;
	b=NdoW2G8OYLOwnNzRo6hF4WC409psx/EdqopR6MVUvrHhBULN+JY/Uw3a+PPMkZ8BdUml
	 Sd9oYtZd6af0wvCjTohHdjWeCma8wjJ6FCVMErHKLDYQGLJ6mmzBs81u4FJn3uRQ8o6rE
	 FAOVEXU7nlQ+r9mBDheMU0tAxaSqU4XpBlxEIrP9lkFUvC+Kt0P8nW/RiqZgM+8Fum8wR
	 3fl+jvwK7Nh+AFdO8bi/mFjc6pVRWGjY+wrAJfE0Jbr06S73klc/0TYv5l7C8Gop7oybX
	 H38dnhdL7hba2xOR2vhcLWDaXEVXoffFpsF9nwGhE9ev+IQN/9zTg1KmToBnAZE7Kew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIh7uDmO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CDC606A31F
	for <fstests@vger.kernel.org>; Wed, 30 Dec 2026 19:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIh7uDmO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 548721F000DA;
	Wed, 30 Dec 2026 19:10:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657803;
	bh=eKWDNbHpJWg/EBDslgl9fERG67kcXQup92EDBU4aEz0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hIh7uDmOn2SBbDPP/S4bbHpaMvzDpym7t5YLzlBCYJbcAo8fX2MiGp5YB48tyK75e
	 GvMs2lZV/hLntnaDZ4IsiE1WcTNLf8idzHF/0125lJDLKhKvX4/WXdPig5dnevpckq
	 9aTEubEaSgr9E2WwUgn1pILWcDl10dcnXMiUKjeTpZPU1BuJyi/5LJMEFqPSDfkCHr
	 AeYOHn2JFxilA8cpOcvR1IVRKeodm0TEVMsnAwoXTU5XZV2iPFrWARx1Q0F37dG1L/
	 TAeMDDiAcEpMX5Os5a90opS+O/506/uNTwVCQNW3ff/JD0y4z3UzIbP1weoFr2zqLQ
	 anoyy8LTJVOYQ==
Date: Wed, 30 Dec 2026 11:10:02 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: koraynilay <koray.fra@gmail.com>
Cc: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org
Subject: Re: [PATCH] generic: test changing inode attrs on verity-enabled
 files
Message-ID: <20261230191002.GE2498@sol>
References: <20261229005100.2783023-1-koray.fra@gmail.com>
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
In-Reply-To: <20261229005100.2783023-1-koray.fra@gmail.com>

On Tue, Dec 29, 2026 at 01:51:00AM +0100, koraynilay wrote:
> Changing attributes like nodump with chattr or equivalent APIs should
> work also on files that have verity enabled.
> 
> Test this as it currently works on ext4 and f2fs but not on btrfs.
> 
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
> The btrfs fix will be in a separate patch, please renumber the test as
> needed as this is the numbering from my other file_attr[1] tests.
> 
> Thanks,
> koraynilay
> 
> [1]: https://github.com/koraynilay/xfstests/commits/patches-in-queue/
> 
> 
>  tests/generic/839     | 46 +++++++++++++++++++++++++++++++++++++++++++
>  tests/generic/839.out |  9 +++++++++
>  2 files changed, 55 insertions(+)
>  create mode 100755 tests/generic/839
>  create mode 100644 tests/generic/839.out
> 
> diff --git a/tests/generic/839 b/tests/generic/839
> new file mode 100755
> index 00000000..f9b54206
> --- /dev/null
> +++ b/tests/generic/839
> @@ -0,0 +1,46 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 koraynilay.  All Rights Reserved.
> +#
> +# FS QA Test 839
> +#
> +# Test that nodump can be toggled on an fs-verity file without failing or
> +# losing verity.
> +#
> +. ./common/preamble
> +_begin_fstest auto quick ioctl verity
> +
> +_cleanup()
> +{
> +	cd /
> +	_restore_fsverity_signatures
> +	rm -f $tmp.*
> +}
> +
> +. ./common/verity
> +
> +_require_scratch_verity
> +_require_command "$LSATTR_PROG" lsattr
> +_require_command "$CHATTR_PROG" chattr
> +_require_xfs_io_command "chattr" "d"
> +_require_file_attr
> +_disable_fsverity_signatures

Missing _require_chattr d.

> +$CHATTR_PROG +d $file
> +$LSATTR_PROG -l $file | grep -oE 'No_Dump|Verity'
> +$CHATTR_PROG -d $file
> +$LSATTR_PROG -l $file | grep -oE 'No_Dump|Verity'
> +$XFS_IO_PROG -F -r -c "chattr +d" $file
> +$LSATTR_PROG -l $file | grep -oE 'No_Dump|Verity'
> +$XFS_IO_PROG -F -r -c "chattr -d" $file
> +$LSATTR_PROG -l $file | grep -oE 'No_Dump|Verity'
> +$here/src/file_attr --set --set-nodump $SCRATCH_MNT ./verity_file
> +$LSATTR_PROG -l $file | grep -oE 'No_Dump|Verity'

Should probably run these through '_filter_scratch' before the grep.
Otherwile the tests pass if $SCRATCH_MNT contains "Verity".

- Eric
