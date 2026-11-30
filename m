Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044091;
	b=SVfhIENSFTAqPq3/pWiky/PS0GJSgFVJ1mJMHGvAPc2h8btynV0Jaf0wo3M0XPqyx/rb
	 0C49J8oCkO9/sjT2T7PjerYgLFMGbUiWfazgY6xbbXG1tLRGVflCutyXVwLvyEklLlnoc
	 xMfLUqS4+sZl3JK1U9XdHq39Ak+SXxXFe4x1QmIHKMLNqJzViAzz6hTMIFqVMwZOet1Py
	 2TT1qb8WMKIKf8muGtRUDAjXCq6ib1gs3zY5H8PNLYmtubMsrUDwA0FwlnVQ8Lkgk3gsH
	 vocr3MfZeW3Mjkz3rhuBn2euLUTlcn/15C3GOwiuHlxgz+2JNwtwZ+XpY+AR597MCyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044091;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=8zrU7pVu+/DpBidFZzL9EBXc3B8jwjm/vG6oIJWfGNg=;
	b=2O+GJF0tqSiz9/THm6b3sU6SsS600ZHJOotmwfsG1h575Vkz2T7YRvOY4FKcX6/dRron
	 r4C7qhjSeHkfCMYopZvtJjiOV4GgXQTDG7y4rOnb0CJBAx/zKkF5Z6PrEtZBCle3VfiO7
	 woeUiS/smZSCZdfhvoIcJt1rplXD1kZWrylAiP979+RvR55DVDYPbAj5/ik+78ZFCFvkV
	 vMsm4MsrHzFXLNjf6Irk8Z7g+kTxJ7r2GVvmYet+phxIsNPzDMZjJas4G12xB4Blte58S
	 f7CfAUNphU4Uthl10BsxHsYmhAb7+qps0D/PqU5Rhs6TpsXHQlH7PS6rzz5CPKoFGqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oDdWLbiw;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B27C606A31C;
	Mon, 30 Nov 2026 13:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B27C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oDdWLbiw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=8zrU7pVu+/DpBidFZzL9EBXc3B8jwjm/vG6oIJWfGNg=; b=oDdWLbiwpspaiVUf4Jj1Qethqh
	0PnGGxJQxk1zI9HD5wMuBaBXGP0Im+rDb/GaDKRVYR5f9xDmrAKnM1FWCDdZHRMIyEDhcfAidEINs
	BKu+Fc7eaXEyfFJ33h4PgxWUQl32i+SEVhBLsE8wnW4++EPkySZqSK672kAgoqThOhAeDWDoUP3V2
	9yLNJd46PO5sdS+u8VOw91cR/YYZE66MVhDBLxuwTdOv/v0cz+gAL3fvIOd2m1JVov7j8/PJr1DGh
	VkiC8LXAdaYL9NPaPfc6v+ObuGtXWVQoN7XfRFdmoed90gFRviDp0VeoTeuflMx3Sr0HxNn8Gi1h8
	/1kbT6IA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY171-00000004d7F-3RIL;
	Mon, 30 Nov 2026 13:08:07 +0000
Date: Mon, 30 Nov 2026 05:08:07 -0800
From: Christoph Hellwig <hch@infradead.org>
To: ernest.borowski.git@proton.me
Cc: fstests@vger.kernel.org, Zorro Lang <zlang@kernel.org>,
	ntfs@lists.linux.dev, Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Zhan Xusheng <zhanxusheng1024@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v3 3/4] generic: test fallocate after a buffered write
 that faulted
Message-ID: <aw11Nw5K6jS29ZXM@infradead.org>
References: <20261130-ntfs-reproducers-v3-0-11c111ad6b18@proton.me>
 <20261130-ntfs-reproducers-v3-3-11c111ad6b18@proton.me>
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
In-Reply-To: <20261130-ntfs-reproducers-v3-3-11c111ad6b18@proton.me>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Mon, Nov 30, 2026 at 10:34:47AM +0100, Ernest Borowski via B4 Relay wrote:
> A buffered write into a hole may reserve or map space before it copies from

Please read up patch formatting guidelines.  The lines are too
long, and this is just a massive wall of text that is not parsable.

In doubt try to explain the changes yourself instead of having a bot
do them for you.  

> +/*
> + * Copyright (c) 2026 Ernest Borowski <ernest.borowski.git@proton.me>.  All Rights Reserved.

And this also isn't how copyrigt lines are formatted.

