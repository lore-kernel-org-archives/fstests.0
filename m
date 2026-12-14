Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238382;
	b=0D5AJnAyxNZRov0952hplEqt0BpJiVIc7ukgyBpiwquAifXLRs2ydjjmVTsCu4EEx1jv
	 2twypQF+p8p5GrUHgHSoC7Xs5hKVqaNylR4zlGBvP2roakaLvIPDevWaF9oZn+T66Dvxs
	 tgs7tBA9SlweuYgXtDqstFxOrS/MlikWu/9BwbyGPLtRdhn7nKfX2mkU//WOhiRAAhYL6
	 8llw6lEpQC+MGy1PC9vVENiqjse+DMnDZO9qt2w1oZ60Y7FIPuBTv/kNbwB4ISFksXbfw
	 tjRHR0Y6lQ7E8sIrLYTvvvmzsmQUuVsZYa6l7kFZXeXYHnTpguOR3qM5DXE7kXA9Qhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238382;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=4XuKENM4ruYJmDmwRapZEjqVJCcv8f3mrA7nHwoBmOc=;
	b=mORXLy8AZV/UFuobppACU1bQH/qkPz+LyhykwPOrZf2qEp9jIAWOMu5kIycGtP9eMXvF
	 IT/As868HbXy5NtfvdhMD4RpdvtLrCUU/4IiXkb7y+WXCEHtXw3FfSjHojgqc6gYtt30R
	 GCVNnpocZDZ5P/QRNXW+0Nu8FZ7HLbyKs9+CCra+a4xRibT+6IlQHAxuMKRD2kFsc+55o
	 bVV0MC7pVY+EabqNQCLQWo7p4ItiZ3k4uPrnTeLUMz1fBvhoJzxo2QfIHdLm/LUW5ZDJ7
	 y/Q/pV0/ncBs05f3yMNmsr4U/h7l1YDph5nk9TTLrhMQpbkmzgsJaREPQiOxIHszkEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="DQC/oHkJ";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 916A6606A31D
	for <fstests@vger.kernel.org>; Mon, 14 Dec 2026 08:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 916A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DQC/oHkJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=4XuKENM4ruYJmDmwRapZEjqVJCcv8f3mrA7nHwoBmOc=; b=DQC/oHkJO6KuObntTa9YSUchR5
	DCJ7Q957Xn/Ro3IuL4mVyN+UahJwoBrUsWMzvD/W0CdtwLDD0iNiH9IUolQOh6xrtqcBbRKCzJ/2z
	/9ST+6x8s68/6hUHhl8cxrRp4mrPeNagljbFQYhpm1qgCKlvOIJ6A5Xnb+YDNnRNToizVOpISAPy7
	X6uEAsChbShyqUYFLUtJMlRMGi/oiVRqgiOD8a0uchagwV4hlNy+crTR/jDUGBgEPgduRrjOcSIFX
	+gGM3/wZZzL6S8zIsMTXVInvf0Xbh8FFcuyyCrHQvbavkeabCuhnZcCgnPabh8yuGQqHL0qnXrNXz
	Ht4xKZ7w==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1nq-00000006ltH-0GEq;
	Mon, 14 Dec 2026 08:53:02 +0000
Date: Mon, 14 Dec 2026 00:53:02 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Lukas Herbolt <lherbolt@redhat.com>
Cc: Christoph Hellwig <hch@infradead.org>, zlang@kernel.org,
	fstests@vger.kernel.org, Jan Kara <jack@suse.cz>
Subject: Re: [PATCH] common/quota, generic/234: filter unrelated setquota
 errors about /run/user mounts
Message-ID: <ax-ubnQSxGdxNgBA@infradead.org>
References: <20261207134201.2986157-1-lherbolt@redhat.com>
 <axuTJrmelJnd3DwH@infradead.org>
 <DNI3DK42KGRT.3MN3ICI0TMDMW@redhat.com>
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
In-Reply-To: <DNI3DK42KGRT.3MN3ICI0TMDMW@redhat.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Fri, Dec 11, 2026 at 06:49:59PM +0100, Lukas Herbolt wrote:
> 
> Even with the Ted's fix it will take some time to for the distributions to 
> ship it.

Wouldn't it make sense to backport the fix to the distributions instead?
If I understand it correctly it is a relativel recent regression and a
simple fix.

If there's good reasons against that I'm not totally against the
filter, but just fixing the issues instead of working around would
be nicer.

