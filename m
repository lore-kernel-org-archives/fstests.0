Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550757;
	b=1U5lsliaR2ITEh0+OTZvb3jFBoAOHlphMFHcH45eunaueU9dKLEZIDFSP733812JU0ZC
	 MPMbJrmNPlUOxJglKZTg5jfRx4tTSZpswu2ww++nzU6KnBhOtghdNC9W9/afArYCD7h64
	 7f0MUEhdvmryxnXC7qBARvaG6Lzz1cMtYwxOTlvXu8/yBd4w0zH5oxnuXE05kUk7/gILz
	 3q7Kith4OI9ecd02An3/urDWi3dlXGOCau+prgIqZR4a7vqyqR75JZVBigaXO0JjBSFGc
	 5fpdOQvzAJlwTnD8B11pjOXoZrYc9KEEDaso+8Clm6pmznJgkfzdyVnzVjvB9Zlf5xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550757;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Po1X16nbxBbb4Kh1ClzO82uZzoTq9402AFu98zaXw60=;
	b=MgCZrNPBlYjrVCBB0DFi0fZOsrhrPdMTTj0XEe8btZGIo95vlcJ7pT9pf/fABSak8KQI
	 BoSV0QYqJjohKmYY8ZFMVaeopttOTgjIg2BN8dS3xDs4JqVijikanx+bEJ8OKWFqFd4TA
	 dLdDwSTrbnoFTR3AL6TbwlJELLJX5aKT0/u2D8I9YZRnDytrHmtFe6+CTrFBuT63FqPbh
	 MXWC5ctyruMd3Z7m7N9ZrwXD4aLFgguu2dwuM/jDPPfn8TlOXcvXgbjM9m5wZGAHhoO+S
	 /7q7nsaATY3dReDSA/YtOfFZ8mnVwTTj+2k0TutuxRu6IPLNjp02dhAmWfMPzyLIUEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BufsyqF+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C966606A31D;
	Thu, 17 Dec 2026 23:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BufsyqF+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17E8E1F000D9;
	Thu, 17 Dec 2026 23:39:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550757;
	bh=Po1X16nbxBbb4Kh1ClzO82uZzoTq9402AFu98zaXw60=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=BufsyqF+HxYs3aHVg38WGjiDDVHXcndpsJwxMJRMpHiCRCGST5HBHUSRje75zs6d2
	 7Y9kk10UMmhuisPtY8OmsMcftRl0PINFBmPPIKMAaRFkQUhSYxi4aGUtMldDGlhA2v
	 ln/pUshglm/XZIEHCS7WscWgxWmocSh840RuEWTcobXVGSMEYmipVwfwGrOLA/uLkz
	 +8/juMvYSPfZ5gAAwhg5qHiG67lxBaPxveSUmJ5njX7BXGT+X20xEebIPd67O7TYLG
	 k10fBz/YJDFtmDJ8Y0JV6zDA7DdH8ewIBsUgydJdfVQ7GECuoDxIUuzBEHc8VTYKPP
	 4ryzSi2UbiwRA==
Date: Thu, 17 Dec 2026 23:39:15 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: fstests@vger.kernel.org, fsverity@lists.linux.dev
Subject: Re: [PATCH xfstests] generic/572: remove check for EBUSY
Message-ID: <20261217233915.GD1493153@google.com>
References: <20261212221701.266611-1-ebiggers@kernel.org>
 <20261216230920.GB17828@quark>
 <ayPS3v_ENPdOvAVL@zlang-mailbox>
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
In-Reply-To: <ayPS3v_ENPdOvAVL@zlang-mailbox>

On Thu, Dec 17, 2026 at 09:32:21PM +0800, Zorro Lang wrote:
> On Wed, Dec 16, 2026 at 03:09:20PM -0800, Eric Biggers wrote:
> > On Sat, Dec 12, 2026 at 02:17:01PM -0800, Eric Biggers wrote:
> > > Remove the sub-test in generic/572 that tests that FS_IOC_ENABLE_VERITY
> > > fails with EBUSY when another task is already running
> > > FS_IOC_ENABLE_VERITY on the same file.
> > > 
> > > To fix various race conditions, the kernel needs to start holding the
> > > inode lock during FS_IOC_ENABLE_VERITY
> > > (https://lore.kernel.org/fsverity/20261209231745.53819-1-ebiggers@kernel.org/).
> > > As a side effect, a concurrent call will now wait until the first
> > > completes, which makes this sub-test take a long time (as it builds a
> > > Merkle tree over a 16 GiB sparse file) and then fail due to the error
> > > code being EEXIST rather than EBUSY.
> > 
> > The kernel patch is now in mainline as commit dd909128b1cd.  Let me know
> > if I should resend this with an updated commit message.
> 
> Hi Eric,
> 
> This patch looks good to me, no need to resend. If you need, I can help to
> update the commit message to reference commit dd909128b1cd when applying. E.g.
> 
>   ... the kernel needs to start holding the inode lock during
>   FS_IOC_ENABLE_VERITY, refer to dd909128b1cd ("fsverity: Hold
>   inode lock while building the Merkle tree")
> 
> Reviewed-by: Zorro Lang <zlang@kernel.org>

That sounds good, thanks.

- Eric
