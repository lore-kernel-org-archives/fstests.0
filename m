Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011411;
	b=eftRHlTep5qGyvs0R5K/G7gZCGALM3yx6w/Cr58pXpGAN85uimCGqL6UftGB9Xd7lowE
	 4xFy/C+iEmkJhQQG737OM4SBLU7JDCB82k3Xtze2yU4AW4CDdUP+qu8VbaHaCm4Nvjj1P
	 aKmhbGzemwz6OiY9YeFcDnoAt07LQnd06WrYs4mEZ1m3VrAXLotrCksFtNBIYjo3pxBt0
	 MBQg61pCUQmKmNXGdyim8S7QrSTbPex2V3fe+YXx0Va8tyrbi2hcVRz33J60KRNbbgNpa
	 NbB2CHPD2JswCu+aQZcHhVct8fUlOSFARUPAzAiH2Kf+ohapL1D51/+Nn34cYG542sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011411;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=LSDo9D3Z/uaanbyF9EG9ePRp3XY8NZhissDHWmsl90I=;
	b=NAucYMHr2yEytkZHiJOU8AwWKRTAUflGvcjmaAYH5GvttZZ1szhFHwZJ0BOlo0ofK9Qp
	 tBsk3pxAI7OUor0ho/dzted/MiMiIdH88Hq0HrAbI8yU6CwVmeX4CPcTC2euxbLsGS1r9
	 91JV5r+oJLJxUXuHHTtmvvC5fvhgHDrvMS37XtI8A6/ljK7LuUaMpPJgSsZkjeu7TjWIT
	 H1gu1/1N3UPHD5m88sagvhhZPgdq67wDueN/F1POPV8XUD14ybMjiFMGzyFHWvUjQeYBQ
	 lhhLZrYpR9yHiT23UFJWDXUUwLtyqFNeS9Zt7Hw0/Sz5k/jLD5aY3IEiTBjSndebQMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dQNNCeRU;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WT72cA4X;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B12F606A685
	for <fstests@vger.kernel.org>; Fri, 11 Dec 2026 17:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B12F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dQNNCeRU;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WT72cA4X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797011410;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LSDo9D3Z/uaanbyF9EG9ePRp3XY8NZhissDHWmsl90I=;
	b=dQNNCeRUxwQ8MgUyFAItmK8Jp8OA4c/grFLNZZbAp+x+kfLjbEQAuyYHYKXL+oMQyefsDl
	DDJ+6zIF1ws8l181aIrGfJNVZNW63XIcBzowsE4Luif1p7E0TygtprtERTYkRHf7GwQeBw
	7q1SMxmuEmJDoodeEulzDKVPLFH5Fj8=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-102-InMt08i6MquEOL0oLBtr9g-1; Fri, 11 Dec 2026 17:50:03 +0000
X-MC-Unique: InMt08i6MquEOL0oLBtr9g-1
X-Mimecast-MFC-AGG-ID: InMt08i6MquEOL0oLBtr9g_1797011402
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4a82fb7e71eso662471f8f.0
        for <fstests@vger.kernel.org>; Fri, 11 Dec 2026 09:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797011402; x=1797616202; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LSDo9D3Z/uaanbyF9EG9ePRp3XY8NZhissDHWmsl90I=;
        b=WT72cA4X92HZP+p4b+M7O9l76IkVBUFwlTJugnfmWsKEF2flK/vL6y/SuQ5w8Fw+C6
         m6vgSbmgifm1HaR6zJA3OWC/xZxEwLgdjF7614hcZWyM6RZNon5xJOyQzRtj0NxXyk+Z
         a8nImDduQu3LJmdRjHof20CWVwkYsc/6LS8W9uFwGTm3BmFcvoe8RCn//umeUh7UERpe
         N3k/GWqjLd9C+MsztULoty/plRluRO0JkTMYbJsKWnvE2Er9QZ1r+aEWQLKuV//sg8Zk
         zLiV58Ta1HOJMKNCie3XFcwTGM/4N2tvL9FhRcIL2mbgZ5zivpCNWpApR5Tn5+UqJK4M
         /G4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011402; x=1797616202;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LSDo9D3Z/uaanbyF9EG9ePRp3XY8NZhissDHWmsl90I=;
        b=sFGsdTXdZLGdOPv1NyuiCX9NQdEfQ/hbmWD/6cJD1ARF+gE6GHRSeFaGUmzwYzx/NG
         IAh5J5/Km16MCdFh2+T+CFs4C4SwtsZ9N/wqfWlKaQE+ke8nH8iDAaBeQiBkJZSjmmbu
         pqKuG08CHTN5FinR6iGbfaSyIEtAQop2Bo0Yw35dnuH9xLzY7ImrpIAM1NI+dgrbe5s1
         LJ06exEF3qGVinwbX3zmQ34IZ9GCx3YN+KBpWzXG6t2u/5dYY3YzxwO9kulL9XN9b2JS
         0Vx7PnDazRELeqbUbC6c6ux135MC7jR8ZdmnibXBjDS6iX3IRACWquqwgpKbdwycjTXB
         uNxw==
X-Forwarded-Encrypted: i=1; AL+hErEISZcmiNamrXqN6mL3AVb/NQFArciwYEc3MwS9u1wbI404w797+7VibqOtKBv2veRQKO4Nb19J@vger.kernel.org
X-Gm-Message-State: APuU4Z/9pajWGUiTbvjN7iUgyeZDaqW6SWWcxsDVjx3WNDWrlRxxWunc
	mTpxK5SGw46L/ZNqKrE4EdilHYl8O0PvQWvVLvek3m8hhD5DfayPlDX4TL9VUptLnnCsHWPVaIZ
	1XdQpPTCnI0aIe4J0BAFQNp9kEeLp5EKD6xHegA4BT12qEavIcGfF4yqTOsXw93a6dWo=
X-Gm-Gg: AZFdTZeD+wh+nFiT3vC1XJjIFAnUxtlx+oLT94LQ/yF5A6pn5QEODo0b97RNySf8LgU
	VfQbrPArxnOsFZLxyb97bTIVQFURFBZMG7P20SiYwb6G0PQHZGLwsJq0FBQEIIMbg8cWvA6vzn6
	3oU8LmD87XRz7hB+19c5fi+wopMCHhPuJRdc3PsKMHoPyH+cmnAaYWzjEVIKNQE+jLcz3qT/V5I
	grNn0vJTsVhMIps6cexh9JOuxi2K4F8dpfEsCSMOSHIJIfUwfiW1xjYoSj/nH5gs4zyqaxxzLwQ
	qSe6pGZ2HymZEMDV9fmJXepmeflI5OFOLiJbIXfrjn9DqTASB7StaHyo4s2WICuVtYpHONbG6QQ
	vCY0ZV3RDtgFRvXh+3EeQI1B6REXeuPilOXACfJnXYew/peAqrdSIyw==
X-Received: by 2002:a05:600c:83cf:b0:4bb:e25c:ea10 with SMTP id 5b1f17b1804b1-4bc27a40f8dmr79778065e9.32.1797011401845;
        Fri, 11 Dec 2026 09:50:01 -0800 (PST)
X-Received: by 2002:a05:600c:83cf:b0:4bb:e25c:ea10 with SMTP id 5b1f17b1804b1-4bc27a40f8dmr79777565e9.32.1797011401465;
        Fri, 11 Dec 2026 09:50:01 -0800 (PST)
Received: from localhost (mx0.herbolt.com. [5.59.97.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm4464525e9.4.2026.12.11.09.49.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:50:00 -0800 (PST)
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
Date: Fri, 11 Dec 2026 18:49:59 +0100
Message-Id: <DNI3DK42KGRT.3MN3ICI0TMDMW@redhat.com>
Cc: <zlang@kernel.org>, <fstests@vger.kernel.org>, "Jan Kara" <jack@suse.cz>
Subject: Re: [PATCH] common/quota, generic/234: filter unrelated setquota
 errors about /run/user mounts
From: "Lukas Herbolt" <lherbolt@redhat.com>
To: "Christoph Hellwig" <hch@infradead.org>, "Lukas Herbolt"
 <lherbolt@redhat.com>
X-Mailer: aerc 0.22.0
References: <20261207134201.2986157-1-lherbolt@redhat.com>
 <axuTJrmelJnd3DwH@infradead.org>
In-Reply-To: <axuTJrmelJnd3DwH@infradead.org>

On Fri Dec 11, 2026 at 7:07 AM CET, Christoph Hellwig wrote:
> On Mon, Dec 07, 2026 at 02:42:01PM +0100, Lukas Herbolt wrote:
>> When generic/234 runs setquota against $SCRATCH_MNT, setquota may
>> iterate over unrelated mounted filesystems and emit errors for
>> mountpoints that do not support quotas:
>>=20
>>   setquota: Unable to get a filedescriptor from mountpoint: /run/user/<u=
id> ..
>>=20
>> These errors are emitted on stderr regardless of the filesystem
>> setquota was actually invoked on, and they cause spurious failures
>> (and golden output mismatches) in generic/234.
>>=20
>> This is typically observed when generic/234 runs right after
>> generic/233: the earlier test leaves the system in a state where
>> setquota's scan of other mountpoints (notably the per-user
>> /run/user/<uid> tmpfs mounts managed by systemd-logind) starts
>> tripping over quota-unsupported filesystems, so the noise shows up
>> in 234's output.
>
> Not totally against a filter, but shoudn't we fix this in the quota
> utility as warning about an unrelated mount seems not very helpful?
>
I started working on the quota fix, but then I saw Ted already send it.
I run (and maybe others too) upstream xfstests on downstream distro kernels=
.

Even with the Ted's fix it will take some time to for the distributions to=
=20
ship it.

>>=20
>> Add a _filter_setquota_err() helper to common/quota that drops these
>> unrelated setquota complaints, and pipe all setquota invocations in
>> generic/234 through it. The quota operations on $SCRATCH_MNT itself
>> are unaffected; only the noise from unrelated mountpoints is
>> filtered.
>>=20
>> Signed-off-by: Lukas Herbolt <lherbolt@redhat.com>
>> ---
>>  common/quota      | 8 ++++++++
>>  tests/generic/234 | 6 +++---
>>  2 files changed, 11 insertions(+), 3 deletions(-)
>>=20
>> diff --git a/common/quota b/common/quota
>> index 5d351fdf5bec..773aad9a9e1c 100644
>> --- a/common/quota
>> +++ b/common/quota
>> @@ -175,6 +175,14 @@ _scratch_enable_pquota()
>>  	esac
>>  }
>> =20
>> +_filter_setquota_err()
>> +{
>> +	# setquota iterates over all mounted filesystems and complains
>> +	# about unrelated ones (e.g. /run/user/<uid>) that don't support
>> +	# quotas. Filter those out.
>> +	sed -e "/setquota: Unable to get a filedescriptor from mountpoint: \/r=
un\/user\//d"
>> +}
>> +
>>  _require_setquota_project()
>>  {
>>  	setquota --help 2>&1 | \
>> diff --git a/tests/generic/234 b/tests/generic/234
>> index 4b25fc6507cc..1f04c772dc29 100755
>> --- a/tests/generic/234
>> +++ b/tests/generic/234
>> @@ -36,7 +36,7 @@ test_setting()
>>  				type=3D'g'
>>  			fi
>>  			if [ $OP -eq 10 ]; then
>> -				setquota -t -$type $j $j $SCRATCH_MNT
>> +				setquota -t -$type $j $j $SCRATCH_MNT 2>&1 | _filter_setquota_err
>>  			elif [ $OP -lt 5 ]; then
>>  				ID=3D$((($RANDOM*32768+$RANDOM)%$idmod))
>>  				if [ $UG -eq 1 ]; then
>> @@ -46,14 +46,14 @@ test_setting()
>>  					SETGIDS[$SETGCOUNT]=3D$ID
>>  					SETGCOUNT=3D$(($SETGCOUNT+1))
>>  				fi
>> -				setquota -$type $ID $j $j $j $j $SCRATCH_MNT
>> +				setquota -$type $ID $j $j $j $j $SCRATCH_MNT 2>&1 | _filter_setquot=
a_err
>>  			else
>>  				if [ $UG -eq 1 ]; then
>>  					ID=3D${SETUIDS[$(($RANDOM%$SETUCOUNT))]}
>>  				else
>>  					ID=3D${SETGIDS[$(($RANDOM%$SETGCOUNT))]}
>>  				fi
>> -				setquota -$type $ID 0 0 0 0 $SCRATCH_MNT
>> +				setquota -$type $ID 0 0 0 0 $SCRATCH_MNT 2>&1 | _filter_setquota_er=
r
>>  			fi
>>  		done )&
>>  	done
>> --=20
>> 2.56.0
>>=20
>>=20
> ---end quoted text---


