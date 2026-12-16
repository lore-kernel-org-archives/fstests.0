Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462562;
	b=kNtyObSJiIC0GaOCjbew2L7DuwCRBRcMNJaOaqNOpTptVGRA3F69nU9YFitpTTgblJJ+
	 Ms8Nj2/q1ZdKarxD7jQ0OoJ5VKAH6vYxe+Zf9hQRo7jSI3R4pt4DXzm8M/6RFvbH0IrqO
	 QJ83wzr92AkmD5v0CrkvUzuyfr4T6II85wZjCzgcuJwTUvgmqZqfWuLrKdR/NVB9bmmYU
	 j8/P0rsCptNrtzCnertw3bDsCCUQwzcBDI7VacKW63bsJQSvBlne8uvrw6q3moqn0QeBo
	 yYBxt8TY3uwzqDvs4+C0vOyUQARd5tEktzZ6+VMX/FFvNOa8lXndGHQzwOZa+cnJfCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462562;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HX3FqNpATsB4lTxQsriQh/V5TnrIEz1NsHID2Xig/UY=;
	b=4+QldJJJXx4Bx77hn58UYjbgpuLOj9VrJ/rBAicOq2KhGUsQInzRWgdg6qrJYhkXaCKg
	 ZftHx0GapYnFb/FGW+iiVW1AqvjoQvJrVcAfw+s9ROkAo/5xxw+9qejupH0XceMZw+XsI
	 9fa2DaS0/QS+zvNrA1gosU+saXAotpBGTErQJ9Rcr/P2DsTYVJqAN9NCE39wryiA1uvxj
	 8WEI/X72rz+j79QimwdeI3xW4nE0tqrwFsuNprtW1WYjMI0D/zenAf7vNkdmvBh1wKtLH
	 dOZLR7ek6ru/uzwk63REnRQJfs3U2sw3x6n9Epfk6wwl3N6lrVeYF2T42sZFrpQCSGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeGtlskV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D0C7606A320;
	Wed, 16 Dec 2026 23:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeGtlskV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03B101F00936;
	Wed, 16 Dec 2026 23:09:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797462562;
	bh=HX3FqNpATsB4lTxQsriQh/V5TnrIEz1NsHID2Xig/UY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OeGtlskVg0AxYa5Ma0oPqKGT6KfSjWTPAaLa+7FN0icLBQw7NNaK4t4HHPXz+176C
	 RWEoqbzo6wZ3lstlWb+WFeMivJaO5MjayCfLuc1uHlBtuRF76eh2wFC++PXO4EUSni
	 LO6GuVBDvMUb3ToZDmr9Uh6mmVstlpWSk1V4siJy46ob0wE7L5nkig+pYuK09M2zsj
	 JNQjKFepEl8PzOWRBDkcav65rXOOyud6rU0zm5P6290pQ6szZ0ZcNkP8ic9/hfHUTI
	 QSnbalk8N10CQqHPMe933wxg5VewRRcEevobz297EnuVpYW9xkwlApb+gBMLu2MV7B
	 zAMmbiqLK2e3A==
Date: Wed, 16 Dec 2026 15:09:20 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: fstests@vger.kernel.org
Cc: fsverity@lists.linux.dev
Subject: Re: [PATCH xfstests] generic/572: remove check for EBUSY
Message-ID: <20261216230920.GB17828@quark>
References: <20261212221701.266611-1-ebiggers@kernel.org>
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
In-Reply-To: <20261212221701.266611-1-ebiggers@kernel.org>

On Sat, Dec 12, 2026 at 02:17:01PM -0800, Eric Biggers wrote:
> Remove the sub-test in generic/572 that tests that FS_IOC_ENABLE_VERITY
> fails with EBUSY when another task is already running
> FS_IOC_ENABLE_VERITY on the same file.
> 
> To fix various race conditions, the kernel needs to start holding the
> inode lock during FS_IOC_ENABLE_VERITY
> (https://lore.kernel.org/fsverity/20261209231745.53819-1-ebiggers@kernel.org/).
> As a side effect, a concurrent call will now wait until the first
> completes, which makes this sub-test take a long time (as it builds a
> Merkle tree over a 16 GiB sparse file) and then fail due to the error
> code being EEXIST rather than EBUSY.

The kernel patch is now in mainline as commit dd909128b1cd.  Let me know
if I should resend this with an updated commit message.

- Eric
