Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022987;
	b=KmghjH08YDYOZ21LRfzJdNuIyVJiLBJMF9wy8sWq/nlsQgap3vT3G9Gr5V6DTwqJ8msc
	 lTHH6MgZfbzLk7xHZTCaa0Ej8/en+Nz7r3MGwgNJdOYzA/S0iRWFw9m76Zextgq1nfsYo
	 etS6seJVXIbUuP48a0XaB7Ixey7WUxD7z5Im7+pQs9wRqVGqpLmGu/Y8bCV0AVQGcZ4KO
	 44lB/d0IGDGkIpocbSPTln+jh4ueMZ5AuX4aNUruxGD7tOdmV0YIOpN5M04JB1LOlX1kx
	 aZa+IHOxKs9KqOBfr8jKCCUzOld1gSnh01nZSNZN/fCdEZ2ZFcvfHX8c+r5g0gY/Jxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022987;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kRRNekpicA7pg/CkmASCp7lgwOeJ1lMhBguAnD5m9zk=;
	b=S61hsJLNaiYXg8Ni3SXYdZoeD9GhIwoHCRl2ktoMKnze/y1YdSjpMeWxo8ApZ7Bpnhed
	 XSBflOvQlcqy/vAWsbfxk8TInVKetUnhRkQBiTvYJVbVAYqUK3am3RE008GRx5k460Q45
	 r9KwRZ3J/YCmKenTpU2O0+qYj+TUoV+/VSs96xhdpgop6VD0XxKt/wBtk2Osb6WLfgvRq
	 6mS7uyA3if03F6ugjaFISbgk+Tzv71Zc30tI7MYhZL5VPq6wXqlI0+SB8GE496A/C7ugW
	 jKyelcjsBcwzlH+EicS9gvej2bFYlP4zZyiKZ6B0e1ZQLcg3a4j93ux05iBw3oyRHVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MRgogK7h;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AgzW6pDN;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F5A606A32C
	for <fstests@vger.kernel.org>; Mon, 30 Nov 2026 07:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F5A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MRgogK7h;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AgzW6pDN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796022985;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kRRNekpicA7pg/CkmASCp7lgwOeJ1lMhBguAnD5m9zk=;
	b=MRgogK7hP6rJQbCFonBo6oJwO6WlOLTzDG0sbypZd+eSmqhtiQonx1NbLxjRWhEUN0IEKV
	kjW+pGW3HMq+tBqc6vzVwekPSC41jCeEEFnfrxt5EzBXGWIuLvwCM1zsoWXK+FGgxeNFW5
	5mJW/RVCkhzDKptEkreuI9+ZrczTbbo=
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-126-QMuDdDpQP4i9Bhvwls4p_Q-1; Mon, 30 Nov 2026 07:16:22 +0000
X-MC-Unique: QMuDdDpQP4i9Bhvwls4p_Q-1
X-Mimecast-MFC-AGG-ID: QMuDdDpQP4i9Bhvwls4p_Q_1796022982
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso8683696a91.2
        for <fstests@vger.kernel.org>; Sun, 29 Nov 2026 23:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796022982; x=1796627782; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kRRNekpicA7pg/CkmASCp7lgwOeJ1lMhBguAnD5m9zk=;
        b=AgzW6pDNIS+6aPllw0P68wKJLIDTbZujA/M780oSH4pY9ImCs4Lh+OW7uGFlEkJ555
         IMUDD4KbNUPEKA/vNu/F0uah6L6DBJH6p/dr5H7VPYn9EL/+JJGKOWaG2c3HYXTd4aHc
         eOVTSQ5kmRI5NgmhPp2ApmG05e1jtHqvoX71KYuIZaPGAIKnmKkJLhwTG1aM4x6OnDEY
         B1V8aP93LhWpL5CtOcSaCHhwniyfQ3Z7PgLuPFSZxGaLNysQ/yxhB0wQP+UQa7Y1xfE9
         B2/f9t6qOGZna+3coN+ZiXJ1SxJPyMnxAcE7wO1zPuwPvqg+y+AYcigdQ5YRg3AGxvCM
         J3eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022982; x=1796627782;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kRRNekpicA7pg/CkmASCp7lgwOeJ1lMhBguAnD5m9zk=;
        b=Ey+w1TU8XHE+eltH7PqyAP8SI72GoZcaKa5GZ5KSJVCgIJ/DKEgmA6KRrEhqZDwyCd
         yKs72EI2/NDC8JXoZ4nAghy8GvZZffSBbRi2KIFTZrmC7/32HhchEDOzK+8iiG++DVds
         7CHm0zXMa5/7mlvzRaO7je90kE43dHnrSK04IOJjJ3uZbVJ+bJZyD0AknZODT2wBsFEo
         3VmUBHmqCEv24Whjw6ODvfZxZqTbFgdVztEzyikw8r+UATbDuCmIxCjNdmoDW9FG/sxn
         NkeSybfBoYdDHjCfJm4TaKyZH8+mLPGkuQnz0Zrqh4udb7mj5XCKSDq/m+fOlSZoo/t9
         rDgw==
X-Forwarded-Encrypted: i=1; AL+hErEwCQfly8BJIHfWm7MnyqcFknyKd8vKRLI3zrdPMcXIspAXJuMgAS04Dgb1Iuq/Te+pEEQvG/Hs@vger.kernel.org
X-Gm-Message-State: APuU4Z93kVvVNz1bvMf8vQf4uzYdJmVR++xShiQXP8RsrI2CTrMX4ifi
	mZr+MKBJayxp5ZqQkAA8GmSVstQHybjBMIprUUFqFI0ZMrEKM19jprHn7m2adSJa9w1c/Pn77KH
	QM3r0kUTnFjATyNw1dCCU+z1WB8IAcOvsUyPVnn1/zmfYynqq2H+p3GxNfvI=
X-Gm-Gg: AZFdTZeJL4JYL9RC1Ew/PkDvV50kzW9PdNaqt85xMUxvjgdCv1TyniTtl46uTwbEete
	AVIepMiS0B8mol7g5ha99obayrUyi0OzmK4xs0SbUKTbM1MWL2hzA8UsfmbYQdsDRSor1IkPTiV
	E4tP1iJjT56P54/35XX8EAGFcocoB+kZGkWBqjmATzqARaysM0G/VOXv+RIQVjztfsZhT9nlX9V
	LY3Y4+KxlCK9Wbuq6qrO8nDryzk0KenvkzDkiTZWd1zWmc78xyHb69EE2f2IN4qCdUY6j2MkQOO
	56QKgyZNpfzuSuOWhOnCvtl127aB9e3N6WtijFFriXpTb34fUErXiojPPKaPq83+ZToO3j71NGv
	gJLMpmhSLZMSHy5lqak7svl7VkHW7dG9BH24hDALB/s83/fUMgjA0rmoxy1CKYb6M6uWtTydRrI
	Ek2uoBR336XV0qm4xIXBoVUxxH
X-Received: by 2002:a17:90b:2c84:b0:3aa:f4af:1e16 with SMTP id 98e67ed59e1d1-3b41c7c24a4mr30200575a91.7.1796022981561;
        Sun, 29 Nov 2026 23:16:21 -0800 (PST)
X-Received: by 2002:a17:90b:2c84:b0:3aa:f4af:1e16 with SMTP id 98e67ed59e1d1-3b41c7c24a4mr30200545a91.7.1796022981008;
        Sun, 29 Nov 2026 23:16:21 -0800 (PST)
Received: from ?IPV6:2001:8003:4b1b:d902:615d:e179:f98a:6a71? ([2001:8003:4b1b:d902:615d:e179:f98a:6a71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm52969682a91.3.2026.11.29.23.16.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:16:20 -0800 (PST)
Message-ID: <f9479d86-5ff6-465c-bba4-993ae165502f@redhat.com>
Date: Mon, 30 Nov 2026 18:16:16 +1100
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: what should we do about xfs/136?
To: cem@cronus.toxiclabs.cc, Christoph Hellwig <hch@infradead.org>,
 Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
 fstests@vger.kernel.org
References: <awaK2LnBPb8f36Ig@infradead.org>
 <awae4V7kaESFV-NW@cronus.toxiclabs.cc> <awhALVy4OUef4ZNC@zlang-mailbox>
 <awhnJFLXSlENIm7y@cronus.toxiclabs.cc>
Content-Language: en-US
From: Donald Douwsma <ddouwsma@redhat.com>
In-Reply-To: <awhnJFLXSlENIm7y@cronus.toxiclabs.cc>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/11/2026 04:07, cem@cronus.toxiclabs.cc wrote:
> On Thu, Nov 26, 2026 at 10:27:34PM +0800, Zorro Lang wrote:
>> On Wed, Nov 25, 2026 at 09:40:33AM +0100, Carlos Maiolino wrote:
>>> On Tue, Nov 24, 2026 at 11:14:32PM -0800, Christoph Hellwig wrote:
>>>> Hi all,
>>>>
>>>> I stumbled upong xfs/136 because it is the only test in the attr2 group.
>>>> It also isn't in any other group, and takes more than 25 minutes and to
>>>> run in my usual test setup, and then the output doesn't match the
>>>> expected one at all and it fails.
>>>>
>>>> It goes back to:
>>>>
>>>> commit 7dcf3ce6f95603965b51c53d0a48864b0c6e8268
>>>> Author: Tim Shimmin <tes@sgi.com>
>>>> Date:   Tue Oct 17 06:10:19 2006 +0000
>>>>
>>>> and apparently wasn't run much at all for a long time.
>>>>
>>>> Should we just kill it?
>>
>> Hi Christoph,
>>
>> I'm fine with that. This's a xfs specific test case. If both you and Carlos
>> agree and there are no objections on the XFS list, I can go ahead and remove
>> it directly for you, or feel free to send a patch for review if you prefer.
> 
> This sounds find to me :)
> 

I've been meaning to ask about the workflow when old tests are removed.

At the moment test numbers are not quarantined, meaning tools/nextid 
will recycle them when ./new is run.

I've had some interesting surprises when running newer versions of 
fstests with a static lists of tests used for regression testing, and 
finding completely new tests have replaced removed tests.

i.e.

xfstests-dev$ git log --diff-filter=DA --oneline --name-status -- 
tests/generic/211
5408cc79 generic: test overwriting file with mmap on a full filesystem
A       tests/generic/211
1d47ece8 generic/211: completely remove obsolete test and related code
D       tests/generic/211
797e625f xfstests: move generic tests out of top level dir
A       tests/generic/211

Does this catch anyone else out?

If so do we want to change nextid to prevent recycling or do i just 
accept that test names are unstable?

-- Don




>>
>> Thanks,
>> Zorro
>>
>>>>
>>>
>>> Sounds good to me
>>>
>>

