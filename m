Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514349;
	b=wJp+vF2X9PL7nQDctHg2kK5jGpzufjoGH1nVPx8jwaG6RwflBuBtCsOl/GNf5N7t/6pY
	 FZh0/ESL/Xp1i4Ft7X3Jz2BnJGMbRhnLCb1O1WvDTVqpXRqYjhvF1wxcW1gLxdGSJbvZT
	 FxtSmIRqSA+t76ctLxx65sw1xZg0w5fzHmf2sJvKqNaDCUtZ32IhwEpdyePmcNkd7p54P
	 Hrhs4UQ9tBqwRNXetEqXZPLz6NIrl7bOM/IIZqbvYEzB3PlwntrSO5HGpxmsviVpu+tE+
	 TwIJVOvw4WWO14RFK0cde35o2mjvOxWEBhtGiQMvP8nl79DcQMBSb/a12qqSY3mImAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514349;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=fLAQ+/b6I6RG1hzVMMVN0stHm0Ul28Ad6AVo+IgwLRc=;
	b=NaTlkbXw+CoPmXspfpMIaDeyJIdXW++8xkuhtEholqtSBBepm29twx0bMbKsXmkGJBlg
	 aRKO1T2dArbBHlk+jsVHxeLmTFJoLCDdRm9cdlnSIrf2nKwgfhcRDBDSCL663OfhNtujd
	 IothfMufa1ypWHCahUb0K4YE4CBUypmBFsQM3JN8cVxagI6reRD7tlyjuv5lanMSRJQXS
	 4H9VTMQh1ng1PYTu0fKR5D7vkwa8C5FhGQOi/1TdA5JQEm/2qZe5bSI4/wDVDVMmWb4Rp
	 MuuOtSbOM7C4Y6Gef/koidreIEn5PB3YiBoZFRXCaCoEdABbdlqTm7M9QDO+k6unfKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6mUZL39;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753F2606A31D;
	Thu, 17 Dec 2026 13:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6mUZL39
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B04F11F00936;
	Thu, 17 Dec 2026 13:32:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514348;
	bh=fLAQ+/b6I6RG1hzVMMVN0stHm0Ul28Ad6AVo+IgwLRc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V6mUZL39c+0SMlMx2uJSp1k2ThmTH66YynXMsp3OAA8ndrs/qbR/wJywba2JO/LBB
	 NQFLrSH93tHiK6R3vfxEMUY1VTNBVsQvwNnTInUDhsp79vMPTsGntL1LrrafP530ek
	 iJ3rZlVCVnZ7FidqicgYKfUVJvSp8FAprdN9+2A1KpBv0kgL8jq9OG3SV+GSguXd3i
	 I3Skxr0iP60WdtmoLABcgKjlx7mHuELi3ucdA/rw4xLnHegtlcwL6X8L8s9WvoA+xl
	 HOoO5u1eAUXEmTMrF1khrJfEnXER9xRZX53sgMiJd0laQzyrCnEluq9fSSHCYmYiE1
	 cS2Qvf43Q+chg==
Date: Thu, 17 Dec 2026 21:32:21 +0800
From: Zorro Lang <zlang@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: fstests@vger.kernel.org, fsverity@lists.linux.dev
Subject: Re: [PATCH xfstests] generic/572: remove check for EBUSY
Message-ID: <ayPS3v_ENPdOvAVL@zlang-mailbox>
Mail-Followup-To: Eric Biggers <ebiggers@kernel.org>, 
	fstests@vger.kernel.org, fsverity@lists.linux.dev
References: <20261212221701.266611-1-ebiggers@kernel.org>
 <20261216230920.GB17828@quark>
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
In-Reply-To: <20261216230920.GB17828@quark>

On Wed, Dec 16, 2026 at 03:09:20PM -0800, Eric Biggers wrote:
> On Sat, Dec 12, 2026 at 02:17:01PM -0800, Eric Biggers wrote:
> > Remove the sub-test in generic/572 that tests that FS_IOC_ENABLE_VERITY
> > fails with EBUSY when another task is already running
> > FS_IOC_ENABLE_VERITY on the same file.
> > 
> > To fix various race conditions, the kernel needs to start holding the
> > inode lock during FS_IOC_ENABLE_VERITY
> > (https://lore.kernel.org/fsverity/20261209231745.53819-1-ebiggers@kernel.org/).
> > As a side effect, a concurrent call will now wait until the first
> > completes, which makes this sub-test take a long time (as it builds a
> > Merkle tree over a 16 GiB sparse file) and then fail due to the error
> > code being EEXIST rather than EBUSY.
> 
> The kernel patch is now in mainline as commit dd909128b1cd.  Let me know
> if I should resend this with an updated commit message.

Hi Eric,

This patch looks good to me, no need to resend. If you need, I can help to
update the commit message to reference commit dd909128b1cd when applying. E.g.

  ... the kernel needs to start holding the inode lock during
  FS_IOC_ENABLE_VERITY, refer to dd909128b1cd ("fsverity: Hold
  inode lock while building the Merkle tree")

Reviewed-by: Zorro Lang <zlang@kernel.org>

Thanks,
Zorro

> 
> - Eric
> 
