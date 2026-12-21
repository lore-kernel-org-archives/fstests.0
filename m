Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859079;
	b=h970zV3J4OYO2LpYZRX7WAPfFChvAeYunR4HgEadBV82djrDBz24nlZ23GWOtTVaEmHS
	 nCPriHS/uv37wc8fJ+IGr779Y0oLRyi1Nt9XX6qNYrEeqGqBOe6Ib4NtQn8gai5/3gP/B
	 cvK4K/n+hNlQGBJ9l+deGjCG7teOrG0tEYJFdqi345DfZHTsEftHWXFOfh73bllKbU9hI
	 MUn4JP8X9AkG6Z9rIQGnsHVDiPNTPxV4/Ix2UJJehqBVjMznnoJsGyPlyJWpx6vvEMFwg
	 ACjr5oTw7ClYALPLkjkAFYIPQHkLwqh4kRsmwXkcTtSI3wIsPEFbjdztbar5Uc3uRbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859079;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=m2TOMRwDZSdTDmwfwx/XiH1DZciUcsrx+n7AUbR5gj4=;
	b=bDzMcTJBt1b4bmo7zm4eJcDgHx/kUIt36L7GH8zwAhU9lHFFqXHyvW88m91X3nC1sVUs
	 g7+tciBaO4pIrT8OZ5yyhS86sGZTU0Din8EG6UtsNyGeWQiYnwWRqTjBLF4TBRbegx7ow
	 CjABeyaKSv0zNUIAcPtfqnBIi71Mv8+ssm4TX0ziVLMkg7UXXBVDYI3yA4F6uLWV/4JEW
	 zYCCyqLaNkK98djwGECtJ2vOw/DmRFnV7C8sjSRHWqD5mXR8YcMkqq44vHpNjeOy0sF7p
	 m91G8Aef71v8GTfLHgxm+qzoLXuHr/altI7VpQIppAFPtzOM56Fjm6NrES+YoTf9H2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RGJw4Bp9;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ECXaWpnP;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB97606A31A
	for <fstests@vger.kernel.org>; Mon, 21 Dec 2026 13:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EB97606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RGJw4Bp9;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ECXaWpnP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797859077;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m2TOMRwDZSdTDmwfwx/XiH1DZciUcsrx+n7AUbR5gj4=;
	b=RGJw4Bp962jG1SiwGVGD+riG8TodJDjidabNG2sNSpy4VJIq0YqAjzyfxf3AYoWcerkLC6
	h+kv0W8mwQGNh1aiUO8xwEv8ewe5uBjKZkCURNDjPwo+djtlVtTKnAoUyB5uF0pjt0en7X
	t5gmwPkb3zcUaXSax6Ye3L0siMywcl4=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-448-OTSAtjR8MkODoX5UDMzurg-1; Mon, 21 Dec 2026 13:17:53 +0000
X-MC-Unique: OTSAtjR8MkODoX5UDMzurg-1
X-Mimecast-MFC-AGG-ID: OTSAtjR8MkODoX5UDMzurg_1797859072
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4ef130bbf4bso1486009f8f.2
        for <fstests@vger.kernel.org>; Mon, 21 Dec 2026 05:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797859072; x=1798463872; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m2TOMRwDZSdTDmwfwx/XiH1DZciUcsrx+n7AUbR5gj4=;
        b=ECXaWpnPOikt0QJGN6aJJJsOwGGtEY8lAoRQNyDQFE9NcjKD75QXfwmSddJblvY7Gp
         56NAeGr5Qxw8vve6dROWJdVuo/dwNL8gFK2OI7sClusfaQ4LtJexJxQsL37EFp1wX5u3
         vUetyJrRDXRTmXaS7mHkb3k6n6CJTLLe61+uO7kN/91XfYDcScSqw4y3XHRdL9IU5qXA
         yfQj/6xLpW5TEUxO4RPwX7X2anH9PDR1lB6vuySszZ2x1/tu4QCaqysNOJbCv4bVWXZA
         x4Tvm8Y7t3DVOJpPLQD8ncGc5kcg4i4gwVeuWgG73OoL2ZZ1GgXU2ja8ydoPdeEqLHdB
         VYjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859072; x=1798463872;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m2TOMRwDZSdTDmwfwx/XiH1DZciUcsrx+n7AUbR5gj4=;
        b=NNdIWRTWm7foACG/SxpCG8boksmXBMGC3JPLkRZfRX4D/EHkabELKOEQhBij0cg3Oe
         EtiTjH9ufnmJB5jVjcRsWdfWfI+bRredRt+ORBSLHZ2UH8GsMLO5ui7XO6UiNEFdM19w
         zhAwgLaL7c/rxzRg/E1kskPJ4Kr9TVKnb4o1k8Q0na7Inc6a8ZIN6+mhw7/8ceI4+PWl
         WQK8K6DOWacLp5NTz2U0AMtrjMn1mZpCLvDdAavtzwsaALTUqKc+XPTb5sQIytqGnKG3
         vRnv9St9IRR4zAy/C5lJ97t0k1Hw9sJJzq1KajrcrEk7aDpjnjoE5W1gfjNNcS+Yz0jK
         p5Kg==
X-Forwarded-Encrypted: i=1; AL+hErFP1TInrRlnI8CdirVXD4Dyh0RhbooZHAQf/xAvuhKYg0kcl5kAWkTo5Tzy/59IbtvUijC+Qfr/@vger.kernel.org
X-Gm-Message-State: AB4q+uFc2BhVT0/hV+7mQNoX8YOJ6WqccQzQwz78Lfcl8FLjuWZO+m4I
	ELxfVAf1FIsi3+AdDRxSZyhatlOhJnmkxWFCCnuZ+ZePbLRDwDTduEv8EtgK5F3wDgbNJ2nQHum
	kCHo493yiTJBKR4jh1PdwwA0swA8O4HTxeVJDxopdBM+fdUHV55EvJ6LrRPQ=
X-Gm-Gg: AZFdTZfZ2eHy54KHKKmjtqm+ALq3pzvD7JKk3oGXA1zJd/sDQkKcuChrqK3Zv9Vf5ML
	RzJJeAgWLJ/PkLBwzijcsKWnU26aMwEn7HiFQkJDkblrbExgr3Oh40GoRj5rclq+uWhJ4dBcH15
	N5IqO80lANVy+tfQA56OIF+7u0PiE/2yFkf/3wluI1TbViur7ZUE7mj+zb4DIouR7sjsnTtkLFT
	eBbr50yl1BCCa0qZ8FH9S60T0Fk2Fn15q0Q6bObEK/4qGcpBxfAu4qCrPafz7J3f3+FR6XGACA0
	QHeNRzR2KMGcso8slb5pbvwluvjjDZmO1zTnvwfQpJ0DFSP65SPcd+iDW3+e8TNlkCPl7IEOHYt
	Zz47SdVKDHVJVZDUJP+5IOgh97ciiBoGQhv7q82M+PoqpSGgEBg22YhS7DNr0cla8
X-Received: by 2002:adf:e18a:0:b0:4ef:914c:2572 with SMTP id ffacd0b85a97d-4ef914c28femr7996560f8f.41.1797859072099;
        Mon, 21 Dec 2026 05:17:52 -0800 (PST)
X-Received: by 2002:adf:e18a:0:b0:4ef:914c:2572 with SMTP id ffacd0b85a97d-4ef914c28femr7996525f8f.41.1797859071739;
        Mon, 21 Dec 2026 05:17:51 -0800 (PST)
Received: from localhost (mx0.herbolt.com. [5.59.97.199])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm7988073f8f.46.2026.12.21.05.17.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:17:51 -0800 (PST)
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 14:17:50 +0100
Message-Id: <DNQFUMS3MHJG.1JC5HNN1I3OLN@redhat.com>
Cc: <zlang@kernel.org>, <fstests@vger.kernel.org>, "Jan Kara" <jack@suse.cz>
Subject: Re: [PATCH] common/quota, generic/234: filter unrelated setquota
 errors about /run/user mounts
From: "Lukas Herbolt" <lherbolt@redhat.com>
To: "Christoph Hellwig" <hch@infradead.org>, "Lukas Herbolt"
 <lherbolt@redhat.com>
X-Mailer: aerc 0.22.0
References: <20261207134201.2986157-1-lherbolt@redhat.com>
 <axuTJrmelJnd3DwH@infradead.org> <DNI3DK42KGRT.3MN3ICI0TMDMW@redhat.com>
 <ax-ubnQSxGdxNgBA@infradead.org>
In-Reply-To: <ax-ubnQSxGdxNgBA@infradead.org>

On Mon Dec 14, 2026 at 9:53 AM CET, Christoph Hellwig wrote:
> On Fri, Dec 11, 2026 at 06:49:59PM +0100, Lukas Herbolt wrote:
>>=20
>> Even with the Ted's fix it will take some time to for the distributions =
to=20
>> ship it.
>
> Wouldn't it make sense to backport the fix to the distributions instead?
> If I understand it correctly it is a relativel recent regression and a
> simple fix.
I am not sure how long the systemd does that.

> If there's good reasons against that I'm not totally against the
> filter, but just fixing the issues instead of working around would
> be nicer.
Honestly, I thought about it as temporary patch, but I am also fine to wait
till the proper fix is backported by the distros.

