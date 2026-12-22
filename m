Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927010;
	b=5EtAoA46OMNLjggU1esxu9QEeqY72nmOw24S9a+SPcukOwBQbMfz4NJ1fTEqvEQI/kts
	 p0Uhf3wLums3GmZlxXjLzbPDl2DueXeOU3wp7QcYb7iHhmZKBJm0gk2TK2a8RPrtJgboC
	 lzV6Z2WsNb4L3WiVghSpFeKGpg0GT85S2y0R8DRe438Uy3JkvM9fQ3sfowZKaZSKoB7L/
	 UdCSkxlfq2UzbBmUAtEX9CAqi3WJV0/dKiwzlmUaP0dmNE2vW6ISdH7PmnezCOnz9Dk8B
	 tmJ00n3YtJA1eVKqZczIqZcqCbWN4iWPX4BHqDrHm0Adtb1ZHCSukQscf9LjctBz29Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927010;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=6CvsManiA3p9VlHK/0cuU/1dze9ZmP65G9lFFxbTTbU=;
	b=b28PbYD1o3G4gk65N+l8e9OnDbPlMzcLEpSoBCRP7NNDif/5UNKBxVtaLyP8TC2SB4EQ
	 RJYPPpi7kKjvLW/qIJDEaz0xkMvDIdKnOHwXWM1txZ1m1E2dqMEQJUl5dkAIBnAf0QrFN
	 Bnkwo6SVylEYkG6c+FbdLDo/5YJl32/aDh0jY8lt27NCneCbQQ30YQxs9nYE9Sv0y3Dma
	 IYCGcTEeBIK1D68ISh41oUn9mSEq3Lo2aOW34wpxhScLgCDkIZuK7IQ/GXLZGf+nhH05J
	 t6JgKMy2N4gghqXYlLBNF4a2rIMZOtKgucJVIqoezczn0Tqu0qg364m+6y1uEg8dNzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B45606A334
	for <fstests@vger.kernel.org>; Tue, 22 Dec 2026 08:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84B45606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 1940D68D4E; Tue, 22 Dec 2026 09:10:06 +0100 (CET)
Date: Tue, 22 Dec 2026 09:10:05 +0100
From: Christoph Hellwig <hch@lst.de>
To: Avinesh Kumar <avinesh.kumar@suse.com>
Cc: fstests@vger.kernel.org, hch@lst.de, zlang@kernel.org,
	djwong@kernel.org
Subject: Re: [PATCH] generic/804: find the last sector from the last extent
Message-ID: <20261222081005.GA11708@lst.de>
References: <20261221192240.197618-1-avinesh.kumar@suse.com>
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
In-Reply-To: <20261221192240.197618-1-avinesh.kumar@suse.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 21, 2026 at 08:22:40PM +0100, Avinesh Kumar wrote:
> 
> diff --git a/tests/generic/804 b/tests/generic/804
> index a98e6568..d3cf0585 100755
> --- a/tests/generic/804
> +++ b/tests/generic/804
> @@ -80,9 +80,21 @@ test_dif()
>  		-c fsync \
>  		$testfile >> $seqres.full 2>&1
>  
> -	local phys_sector=$(_get_file_extent_sector $testfile 0)
> +	# Extents are listed in logical order and need not be physically
> +	# contiguous or physically ordered (e.g. ext4 mballoc), so the last
> +	# sector can't be derived from the first extent.  Use the start of the
> +	# first extent or the end of the last extent instead.

Why all this open coding vs just doing two calls to
_get_file_extent_sector?

