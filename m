Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951949;
	b=Nxr4jcoAUO+g8kPjmWiHFu+1vZcQCwY95qG0It6Tp9tce3QusSeXvEqxHmpux+vQSpOG
	 bAAZalwM/k6KCJW/i2lXVMIOu0lbzOEYxPXMNmj4Lae/HLEKDQVCyjM0diQcQ1LBix3HX
	 rSKml9264/sWtfOF4zty/L99aJPR2ypTGCaDG0G2QC9EoPCLRW4UQitfxYnsAMz0291So
	 gLGkwCQ2Zci63nipr3GAUaeIxXW4cgWO5+kyd0LCtEVWNU8/7SI+MKbZsL69z0n0TSTb+
	 WrY3SP+56pWMp8XATwmiZjWRz6gnkbZXckrCK966xbojf6eKwSw7sqD/mzrBfp+Fw9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951949;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=NG7/ZdCBNNZJT7DbOFRfWZxDH/wyrsH+tspSz6/WCSj4ZsJmzthv44aifLmdMni0T1nN
	 3iA43wvMvaoQSKaKApJVzS6qp74XkGhW+EWR0HF8T0+sjcqpqFx+ySDp+OPS0fjL7EykY
	 gmbw3D+czZgFS7RqL2OJW3aIepyDneuRFSxxMAgDtZlGAoFrMmYFvoTd0pkjQGw2nc4or
	 6qSdhxW/GweqIBIjC/WGDpltJCtgwzzYwBWzTc5pxTVTKAyJQxHcFS6C726RYH8RXoofZ
	 IPrWTgs21gciJTM5Sy0VEKecipqadQ4FBZwdp+nPOoo3LVNTYWLgR8kjtEBpnEOhEPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5B7606A68B
	for <fstests@vger.kernel.org>; Tue, 22 Dec 2026 15:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE5B7606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 73C7268D7E; Tue, 22 Dec 2026 16:05:43 +0100 (CET)
Date: Tue, 22 Dec 2026 16:05:43 +0100
From: Christoph Hellwig <hch@lst.de>
To: Avinesh Kumar <avinesh.kumar@suse.com>
Cc: hch@lst.de, djwong@kernel.org, fstests@vger.kernel.org,
	zlang@kernel.org
Subject: Re: [PATCH v2] generic/804: look up the last sector instead of
 calculating it
Message-ID: <20261222150543.GA7696@lst.de>
References: <20261222081005.GA11708@lst.de> <20261222102449.259737-1-avinesh.kumar@suse.com>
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
In-Reply-To: <20261222102449.259737-1-avinesh.kumar@suse.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

