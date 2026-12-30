Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=63.250.43.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659222;
	b=MiPgp3fPzwXTDUkcJHf9fqPLQYt/jS6p3mOegnbcqM9tyMXSfS3sZp85hEKaiWk167sb
	 B70nG7NR0UjWFR0FdAliLoZAwxL4SdLf1jaV7g68oQBrlBIiuf7whePK3gNuC6/+T09Ut
	 wuXLXQjoFpN7DX9wKzCnrlJz/DGhfOJ5Iz3pQjvkCaQ8KaGPTCzakAOehygZuvF78G4eR
	 rvMlVYj01cBCsB9bVVg0szb9ST0QlhceRlNTi5pzxwYEQt+n9QKwaxKOZAV5lTmYRdALd
	 Dggz9nU2u3zK3htnH6AoV7BMv9NhmDF5ZFWes1HNEsYSQEnqzz3TR8n5wimy9VBDDMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659222;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=aBzcqDnxx8EETqXylDfaMyzVxu0c4mimj8YZYZ9tBaA=;
	b=aqj6Lpa+cm0ATnSQt5zYFN0jpIOwlrz2EXvbmX0IPEUlJsaGEEbfnIVDSnmZIjta7+yY
	 oRU+jw2aWL9cDFzxYFmN3NzRAng+gSdTYnx2F9UdDtYBGmrXEltvQ9l9PKnv5fczBA8aO
	 /QUUxFVIVIgfU/oUKtag0OQruy4B9efaKR7Zq2wq+d5LXn2yU8021ZxjVN96lKoRJoTjt
	 jMufXU5CieFOP18zUekA+QDeirN5zSLweguDBV7Ni3yt2xQD+YviwbEdYN8AUuJezrICo
	 +HJxN41noKwYTYBi5ssA2u9IEimo6x8ML0wez0mkPasYOvVY7a1FsFi9HZKf9vYVqYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=RXqq6uqp;
	arc=none smtp.remote-ip=63.250.43.81
Received: from out-2uec-a81.jellyfish.systems (out-2uec-a81.jellyfish.systems [63.250.43.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD728606A31F
	for <fstests@vger.kernel.org>; Wed, 30 Dec 2026 19:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD728606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=RXqq6uqp
Received: from tychen.cc (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4k00cC2X3Gz8sWR;
	Wed, 30 Dec 2026 19:33:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1798659213;
	bh=aBzcqDnxx8EETqXylDfaMyzVxu0c4mimj8YZYZ9tBaA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=RXqq6uqpcKN6wAMkfFHduI/k9YUGOax8Zb3hQm2DaHN0uow0pyM1kXPV+d6gsIiU3
	 /RFL0DNXi5NFTd3q530B3HBtIIWxVLGwKwKE/cPUXXWmdOnl0AV6u+GkhZPdcrR2Xf
	 Kysda52BGpYRC7Xgb/0I8P+KLKmDdQbssFDi/XN9EBRAdTChPoHyY2j2UMGehRzDVK
	 2LTH2DDRiDc+ExTmGjgEiNdXzoNnwbtyvpKF7ZvQE/E3RIRx6tJunw2uTQp1Bp1sJl
	 oet+3yCOJNzA3Up9zYKza0DBpx5DWEKgUrG2d9PWUL0xy0/a4Qut4gWdpQ0UwmVLEe
	 1I9Hs1O/a5TtA==
From: Tianyi Chen <hi@tychen.cc>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: fstests@vger.kernel.org, Zorro Lang <zlang@kernel.org>,
    linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>,
    Christian Brauner <brauner@kernel.org>,
    Lukas Herbolt <lukas@herbolt.com>,
    kernel test robot <yi1.lai@intel.com>, Tianyi Chen <hi@tychen.cc>
Subject: Re: [PATCH fstests] src/locktest.c: don't expect F_SETDELEG to succeed right after a recall
In-Reply-To: <20261223053817.98843-1-dennylin0707@gmail.com>
References: <20261223053817.98843-1-dennylin0707@gmail.com>
Date: Thu, 31 Dec 2026 04:33:30 +0900
Message-ID: <179865921093.221884.9681217449607161369@tychen.cc>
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
Content-Transfer-Encoding: 7bit
X-Envelope-From: hi@tychen.cc

Hi Hungyu,

I got the same failures on ext4 with v7. Both tests pass with
your patch, even with retries disabled. :)

Tested-by: Tianyi Chen <hi@tychen.cc>

Thanks,
Tianyi
