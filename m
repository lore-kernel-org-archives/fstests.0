Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969257;
	b=vClDZuH/2m5LMxZe9UFxjJAr93yCkjAkclWyCI9X18QccxpEwSWFlF9yZGMOhzFMYVnq
	 KvaVt9oHC5fIPODaWHp2bRHMvfzURW8vlLi4mgem1csKOqJ0lNioMz9OmkdBjnMaaoYZ4
	 BP933S97yV3+7I+0numDpvV4QnQFqopNeV0bNXMaciqGO0ZEqYfeA4sfcB+Bv4jwgwUTE
	 5FU05Aec/n0Q/38o13ie+LdhzQg3vDWUn2J9FTkNML8KbOhEGZw+5dblzfNXp5tUmz53e
	 fLq9xUfzTQ3AZmB0INAQVHSk33XYzuuOVNfd1c1c6mjjGBB+yLZzNa4voz6f7z8fQEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969257;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=6dqcKl/cKTNlge3Q6yFcKZ/CJrZFFILYF3t1JK/79qI=;
	b=mkzO/LbG2FWfCpzZfW8vIiMO/U77hbwnL9Cu4Ekhi0+CS+VidKX9GreiPTRClAWZCq5I
	 qJ27elSI2wrr5yNbwtKsBmOqRbf+ztvQMA0/3ZlGPwcQQlO6KYm80mgOljbFkTL3fm1+h
	 nyfDvLrLD/B+0Ri5RBtyUfBRQ4eCFZ7ioLcg4iH6GqHc6/Vx30rnDkkINqJPME5dyeKFP
	 AoUiMb4LgMwAt63v75hO0RwSGpcBXBsLLwto7JGvMYCUDaI8wKPIb6FoWgRWN02lwgem8
	 n3+irn/69H6Zc6DMprWzVWgbAAMgrt09w1jvsG1db4xPkcdN0gfPKkD7WSS6S42OrTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b8KiwgXV;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE8B1606A33B
	for <fstests@vger.kernel.org>; Fri, 11 Dec 2026 06:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE8B1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b8KiwgXV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=6dqcKl/cKTNlge3Q6yFcKZ/CJrZFFILYF3t1JK/79qI=; b=b8KiwgXVIzIjgguW1YcuMcze8w
	BB2McQibd0fXAL2Ty6ZOpyZXvM5wBKfPMSkwD+GukBF/yUrgtFtm+pzPvi+CK2av95Un6kvf8IcXo
	c3pyKHGwG4Mt5SnFODgez5Mh+7T0sB/Q5EcRpSa4fiGM78niAoQEvOz+V4IpoLkj1aLdeseg7sVMm
	E+khvv62+gsakIGaV4/Cqh/UmjipLP8OOjk3s7ywxByPd84ia9i5ppwAghrImuHnCmQJ2LrXHphak
	1IRKL9e4N3Dh6zSHYj43csn/VY1bEvAOzOd7WUAJ4jciTXvOqhhaHt/Jz2W8mO9uwQd01dBNFNcZw
	oXbAk5wA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtn4-0000000HNCu-3wUo;
	Fri, 11 Dec 2026 06:07:34 +0000
Date: Thu, 10 Dec 2026 22:07:34 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Lukas Herbolt <lherbolt@redhat.com>
Cc: zlang@kernel.org, fstests@vger.kernel.org, Jan Kara <jack@suse.cz>
Subject: Re: [PATCH] common/quota, generic/234: filter unrelated setquota
 errors about /run/user mounts
Message-ID: <axuTJrmelJnd3DwH@infradead.org>
References: <20261207134201.2986157-1-lherbolt@redhat.com>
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
In-Reply-To: <20261207134201.2986157-1-lherbolt@redhat.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Mon, Dec 07, 2026 at 02:42:01PM +0100, Lukas Herbolt wrote:
> When generic/234 runs setquota against $SCRATCH_MNT, setquota may
> iterate over unrelated mounted filesystems and emit errors for
> mountpoints that do not support quotas:
> 
>   setquota: Unable to get a filedescriptor from mountpoint: /run/user/<uid> ..
> 
> These errors are emitted on stderr regardless of the filesystem
> setquota was actually invoked on, and they cause spurious failures
> (and golden output mismatches) in generic/234.
> 
> This is typically observed when generic/234 runs right after
> generic/233: the earlier test leaves the system in a state where
> setquota's scan of other mountpoints (notably the per-user
> /run/user/<uid> tmpfs mounts managed by systemd-logind) starts
> tripping over quota-unsupported filesystems, so the noise shows up
> in 234's output.

Not totally against a filter, but shoudn't we fix this in the quota
utility as warning about an unrelated mount seems not very helpful?

> 
> Add a _filter_setquota_err() helper to common/quota that drops these
> unrelated setquota complaints, and pipe all setquota invocations in
> generic/234 through it. The quota operations on $SCRATCH_MNT itself
> are unaffected; only the noise from unrelated mountpoints is
> filtered.
> 
> Signed-off-by: Lukas Herbolt <lherbolt@redhat.com>
> ---
>  common/quota      | 8 ++++++++
>  tests/generic/234 | 6 +++---
>  2 files changed, 11 insertions(+), 3 deletions(-)
> 
> diff --git a/common/quota b/common/quota
> index 5d351fdf5bec..773aad9a9e1c 100644
> --- a/common/quota
> +++ b/common/quota
> @@ -175,6 +175,14 @@ _scratch_enable_pquota()
>  	esac
>  }
>  
> +_filter_setquota_err()
> +{
> +	# setquota iterates over all mounted filesystems and complains
> +	# about unrelated ones (e.g. /run/user/<uid>) that don't support
> +	# quotas. Filter those out.
> +	sed -e "/setquota: Unable to get a filedescriptor from mountpoint: \/run\/user\//d"
> +}
> +
>  _require_setquota_project()
>  {
>  	setquota --help 2>&1 | \
> diff --git a/tests/generic/234 b/tests/generic/234
> index 4b25fc6507cc..1f04c772dc29 100755
> --- a/tests/generic/234
> +++ b/tests/generic/234
> @@ -36,7 +36,7 @@ test_setting()
>  				type='g'
>  			fi
>  			if [ $OP -eq 10 ]; then
> -				setquota -t -$type $j $j $SCRATCH_MNT
> +				setquota -t -$type $j $j $SCRATCH_MNT 2>&1 | _filter_setquota_err
>  			elif [ $OP -lt 5 ]; then
>  				ID=$((($RANDOM*32768+$RANDOM)%$idmod))
>  				if [ $UG -eq 1 ]; then
> @@ -46,14 +46,14 @@ test_setting()
>  					SETGIDS[$SETGCOUNT]=$ID
>  					SETGCOUNT=$(($SETGCOUNT+1))
>  				fi
> -				setquota -$type $ID $j $j $j $j $SCRATCH_MNT
> +				setquota -$type $ID $j $j $j $j $SCRATCH_MNT 2>&1 | _filter_setquota_err
>  			else
>  				if [ $UG -eq 1 ]; then
>  					ID=${SETUIDS[$(($RANDOM%$SETUCOUNT))]}
>  				else
>  					ID=${SETGIDS[$(($RANDOM%$SETGCOUNT))]}
>  				fi
> -				setquota -$type $ID 0 0 0 0 $SCRATCH_MNT
> +				setquota -$type $ID 0 0 0 0 $SCRATCH_MNT 2>&1 | _filter_setquota_err
>  			fi
>  		done )&
>  	done
> -- 
> 2.56.0
> 
> 
---end quoted text---
