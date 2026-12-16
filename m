Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797447030;
	b=k56u8saOTtFGRdSJIStf5f+625HkDZfHSLS2uPFUrY447KYh6uXbUYg/4Z8rq9+ippfY
	 Ax1fFkW+HwNkbPTLoIOSe45EjcQss9ZHHkh0m55R8HWElJgL4i8F6J/6SB2l7NZPr150m
	 /t6lDYtV8ujGgpxEUKUj66Q7XDfKSzDUn9gta9wq6Hey0MVq7P7VMMH4TGv704zOlrUzC
	 Gw8FNhFx1QK4zJTOjbTOuE1mAVaLwVxb7uIVi8zjxD8SADmbKGVOnltMYFAGpqBR6FWS6
	 pusns69/pBKdnrw1+GYJlECct/5V45Ewbz5hAd51gI1AaNYQGeTYBWEgkVBFA1d66PQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4IRTZ0KBz3CadTCGS/e9KneSqMrfZ8vhZJdtu+g5Chs=;
	b=MKrC7mtYxMKF72Day/KT76oBpAHhx/TaLrb1bnbNn6U/Ng07IPpqXwVKMoxT6w/dKrua
	 LzCnXlcbeLOoRdfbsHruVLyohJL0WlJAnw2e+FCpcrqC8YZ7pwedB11AOzi2LpJJsEwuF
	 fnBujCKc/KoHVUivLCab9Xa8PvK0X3ORJFImjkWC5x54oDqZ0+E8pT0FqxJ7fQO8iZA51
	 BSxMD1AZOWHeksboV8iYhVttGKQ27RZUANrND2oKkeA/OrqDIwJb1d/yO59iawxf4mPFe
	 Hziro36QRNBr2LgUsnEFKsuLVVmEXZZanMdVRDsjJDyeNJWvN9Ol5ifnNgp008wveTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kv2FvVwl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6C3606A321
	for <fstests@vger.kernel.org>; Wed, 16 Dec 2026 18:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F6C3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kv2FvVwl
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c94d1ef71fso1309929a12.2
        for <fstests@vger.kernel.org>; Wed, 16 Dec 2026 10:50:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797447028; cv=none;
        d=google.com; s=arc-20260327;
        b=mRghictTSPXxreH5R0vRdo/XGFKAgtpOyTY+7fUljzj3N4/SOv1XPfg2HD2FM2+VEl
         W3raXDDCXfT8FmyCpJKS74LxXWxYklb+G/ABjHT1vMkwaJddVHE8vlW7cwbvaDulYuQU
         eQUWC5zIrCUV4e/2Pxbi5zjJ7PIFekQAeeRscTBaNa0e7xhxJuVPuhpy4otMy2T2x8jT
         EoQspBXbaxWSIQHz5tKnxn/waICt7fot+5EUK73jxGkXC+ncEDdo7/3qPv7Jhkb5Ss/k
         cFTlUNu3B2jz8K4xzp/O4+QuwNTjTNGWvCIDSKtjLRPvsfmcJkNuy1UjN+jjQfuzXY32
         MATA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4IRTZ0KBz3CadTCGS/e9KneSqMrfZ8vhZJdtu+g5Chs=;
        fh=IwdSScw72JlSN4UY8DXhixuYKrXDIjMMPFexBMUcrB4=;
        b=k+5M5qGplrh6CCUlTx+Eh4EoPfgRS0vcZuOxaI1OFeM7+cRs7/AVvChBdN6jPyllhk
         7w9E/RNqTc9RQc4rSQCu6o5q2Jms8nGLRrF+mhU/7TJRt3EbD1jJTTOb1sQYDHObiTlw
         muVrcKCD7X9TpDPiGEKWexJHhhL1mj+IyS+khng90yCv8R6aDuO2JHjWhcqYG+5CAG6z
         NeWMO7m3J8afGr8KpgswUEJjAVZQDyqlhHZJdSxK9GGRFd0/SLhZPscmKJDkoRYFfh2g
         Ay69yaGsKfJXDIfKv2MMG+foqUCBoOi+ilpATFaXVZ+d2YZ2pqPbShYfA13+gCvjhI1I
         mL7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447028; x=1798051828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4IRTZ0KBz3CadTCGS/e9KneSqMrfZ8vhZJdtu+g5Chs=;
        b=kv2FvVwlfSsilcN89X1YCdEqEPwp4zNMHqkW308o4PDmdT9Qukwzde7wC/OjcP4HQA
         MXDRgQI1UH/AC8kLGRIiK6WOXiLRCmHESo8e4qXE1DTs0+k9Bi3JH7p75OMnnOO+/R1d
         UQoQpaWtV7oW8jrePBr6n5uUTr9kvWLMPPyrGBfpy9UjUO/jH2tYhOmoRT40wQRx4yn6
         rkZXK27XWfbArco/O4wZXnGz60h76J6PoYHZyxKS33we//bh0VJGOSbngJuEv52WBf4a
         QsSdRYXsVfBzNYAnPmkQdTEzBsce4amxbDeHVr29p6DU1V0A59PNJQHmGUlu3rhyRYpv
         4cvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447028; x=1798051828;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4IRTZ0KBz3CadTCGS/e9KneSqMrfZ8vhZJdtu+g5Chs=;
        b=PZKm6uvCwOUheRAW86vg0JFcc3RVzXRENF7MAIbZ/YINGDMX0jWTCGMmsTwclXCjNt
         8jWEpC+t/8Dz9cYKicCeXYv050ByMb0A+oQQ3HbotPd+cQDj4SXphxyZxPD1mEjPhi5R
         yidM7sHi8+Sq45KHdPz5EYxo9gxXZiFPzN+VYLeDmBjDN7ukxDbxrq1arFk7Xlhnr5sy
         i6pooFj/DOM+CJ24saaKTS606aZaxEmPqgmqPHRe/Yn/RfiPPB2RYiWWJXo+aTOdbddi
         PRCitx2kZw/fomqQHpPq98VkLnkKepybSb/My3sXZCEsQjzhZv14HyX7N6KYYQs6lkDa
         IZ1A==
X-Gm-Message-State: AB4q+uEW8fe0xGQ6jFfr9LvrIZI1/SJzRgk1IaqwqQn1726v6fejBNgE
	5XOeqtgDE80tlt5mEwvzmL2SpLd89l21UbLtTNJyS/kEuOAO9og+ffN/Oeoae1lNqPY0frHNdsc
	u32gK9v6jVh51oDWx49VlhT/KQCIV8zA=
X-Gm-Gg: AZFdTZccCWsEhgXoXTGP/OJOVOWp2U833gfhZGAxNdFFFUU9D7R3LtMGEhEFQbfwC2e
	PlLt8G/Av19A5lyE/FFa5KcSyY+U3DioWe9zIanNQG1icmUVP5lqt8vQz39HJ+rcef+OUbY1oOA
	FcR6+RfOg/akxHpj/Bm1IrlHnO/KvHCTV5ZnzwuWJeE4xPz6aWL56F3ySCPKyNkBRUlOrSUMkXL
	BMmxojckzeDIkK8Ur48aA7c0JYHvVKngDJ3NgzYGgKYCFACfZrf4qO4QX/3+JcD4LF9RaG5m5s4
	/aDtGanGfPxczs2gJ1m2rWBpWAM2GMp1PATdymqj+GHC0HtCBRXOdXnCsYuGPxkm6MCyo/aLhrL
	urOWp3syX5REeVVJePIB9hscb1Tf62K2MbKe4vcq49+Ng41FKPsN/dqWDoxLGqPaVWvqxnugtBx
	n2tiKGte6vDz83tlc=
X-Received: by 2002:a05:6402:e96:b0:6bb:20c0:48f1 with SMTP id
 4fb4d7f45d1cf-6c96256028bmr2253835a12.31.1797447028095; Wed, 16 Dec 2026
 10:50:28 -0800 (PST)
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214052929.3854084-0-zlang@kernel.org>
In-Reply-To: <20261214052929.3854084-0-zlang@kernel.org>
From: Amir Goldstein <amir73il@gmail.com>
Date: Wed, 16 Dec 2026 19:50:17 +0100
X-Gm-Features: Aa3M54qV3hicwXsrvsJu7lj6c49x5bDQn8AhZZM9cqf0ZG6xJQIVRLx5y4A63j4
Message-ID: <CAOQ4uxgf8wR+kvPNPoDy2mmXREqc2CsPKsc7tnhqeTaKjneOcA@mail.gmail.com>
Subject: Re: [PATCHSET 0/3] fstests: generalize overlay base fs architecture
 and add nfs support
To: Zorro Lang <zlang@kernel.org>
Cc: fstests@vger.kernel.org, linux-nfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 10:29=E2=80=AFPM Zorro Lang <zlang@kernel.org> wrot=
e:
>
> fstests currently supports managing an underlying base fs only for
> overlayfs, hardcoded around OVL_BASE_* (OVL_BASE_FSTYP, etc.) and
> FSTYP=3Doverlay checks.  This patchset upgrades that overlayfs-only
> mechanism into a generic upper/base fs architecture and uses it to
> add managed nfs support ('check --fs nfs').

Zorro,

I like this very much.
The generalization is so much nicer than all the scattered if overlay
conditions.

I won't really be able to review the patches one by one, but I skimmed
over the diffs of each patch set and they look very nice.

I also ran a quick overlay run and found no regressions compared
to the baseline, so feel free to add Test-by and/or Acked-by for the
overlayfs parts.


>
> The work is split into three series:
>
> - Part 1 (patches 1-8): Generalize the base fs config model.
>   Rename OVL_BASE_* to BASE_*, introduce a (FSTYP, BASE_FSTYP)
>   state machine (none/legacy/modern), and replace overlayfs-specific

nit:

#   upper fs     local fs       modern    fstests manages the base fs,

_is_base_fs_managed()
{
       [ "$(_base_fs_mode)" =3D=3D "modern" ]
}

Why not call it "managed" mode?

Up to you.

Thanks,
Amir.
