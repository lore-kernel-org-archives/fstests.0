Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021359;
	b=uTCf5dzRIbnUzIvwV9NjcvI2+skiSUJ2bcAKu9bR2XSelxTndOenU5dIfGYSnQgQDw7N
	 yredG7EAEzU/X3s0XvCN5p1vOwjpwUhzZ+H7qG5MUgU9lnpG9detnCvw03nYs4TlyGIsm
	 cFl+0LFsSykWjRTM790yju0rS4CAWzCWtbu0jjrtownNMLNsE07UtIHpbcnFyPgh7Jfon
	 bUeA8zY01QJPnfW5gQ6v2Ex5fljryZPhmiA2mdHWc9tv3BBL+J+y3SLGCoEE05vOS/Q14
	 hGzy8PVohjk62gsBKh/FoNz5OFq74WUOfgqsfRj79F/PoqEj5L+nXtjAodEY1Hz7/jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=f6ap+84bwEdnqQWDsceaO4zUFoORmOKDBuZsnghuGdE=;
	b=x29YMgGhJW6Lb3L7DWZTdjEb68Mw6soVKiMtHVYF+4B8lAGKnglnNxuThVrFi7i+a3ex
	 vL9wiODlY/q0cwjro+xJ0LBzTuIEYF4CrScSuSoOs/qQC3gqu73PwWS8dek+y+Ix5FruW
	 Bufwo2zrbZHGBzCmC0cYDkK3v3oDO2JJHpizg8sR3DLv6FE6gCzkMHuGoPwCJ+APbVcXr
	 2R37Mok9US6LKjlT5ipAcCC/jbyZQi3DBWX2iSicV2SkO3irjMTS4u1ME71PYHd4FXRgF
	 iFg+xgTPXtS+eQ19Y7lsgq+v+Dh9nKV7Dm6bOoIzDw/idAebKCngwBx0dQD2aB8rQkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MjfxYNTy;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69856606A333
	for <fstests@vger.kernel.org>; Wed, 23 Dec 2026 10:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69856606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MjfxYNTy
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55ca0025c1so278066266b.0
        for <fstests@vger.kernel.org>; Wed, 23 Dec 2026 02:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798021358; x=1798626158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f6ap+84bwEdnqQWDsceaO4zUFoORmOKDBuZsnghuGdE=;
        b=MjfxYNTyykQY9ubovpXjQMOMn5M+rMndXI5bFpCgDvAi3g7sLkK9vE6l+sDlw5f7VD
         Yd3HcTAM9fPajyzqxcARMGNpoQ4rue0l/PCR9tFJ9fGFbXl9hXP7PizY1yekS2uhOZvz
         Jt8wN61DoHlUoNtog5iDYeKJp6EiU8Y1uGG93i0fBcUAkqbyyMf82jRBMmIfXqvrJwVH
         Q08fmScDDxh6FY7nNas8DnBS836rA9JnT/KlfG/wgxqds5gfQhEZBEGgPCNRoDPv1dL+
         B3p4wvvSy3ViiOEkaYS31Dgkp/G5qhsZyH1HbEUaWjnslZcQEfQvwlguP+3RZk/UKA05
         hhwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021358; x=1798626158;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f6ap+84bwEdnqQWDsceaO4zUFoORmOKDBuZsnghuGdE=;
        b=Py/+yB5lhWNP65PGS0+b6bnwftyTmkPHynCekjCpKTlCJzn1bTZKvbuov7DiljqhfJ
         SGUTpqMRTFaeuBfxVzQK5viGq/ttL+s2fagOuWC6QeHO3eSeVqS6FxhUFJ42EzBx1OOv
         lK8EGucUJdqCySreRbEmppIfPJDQeVN06qdSCVqLxhAJBIGdOd9c4mlmIjW9FZ8EON+/
         F6ppUqAlCQoupOsjbZhGk2AxXWgmOMsTa9BnVGch64Wmf3ZzmG9URWGk5Ciwuk6/ZQOj
         zafR3vDKoev2EYSF21AetHM2gf7wLbP0Rongnbn0R/+sWacSeogSkaRBvdJoByb0iYxy
         uC4w==
X-Forwarded-Encrypted: i=1; AL+hErEAFVjEb67UwL9aCiPGCJ4PcdArCYZ5SvRDm9GqJ5jIUmNnnybSeNBSSCcTw3LDZ5SmnyFI/kgJ@vger.kernel.org
X-Gm-Message-State: AB4q+uEOdtvYXt7p0YZlkJsHbcdylfh2TbjJ2wfYD8W09ByzFczsZ14/
	heVP/2omli1cAkgfwVp1v6zkhEku4QR0xSgc2HCe9NiKyKtXd78PGRU3hWIg9pHXMjk=
X-Gm-Gg: AZFdTZdWwjMUSWEHo2YnNE6m08EqAEqxJbuAyCEz3oRNwRN8AbxSmnZUTyqDJKx/gLG
	FmnmS6C2SarOPoE8w7JXER/+kX34td/Po234c3htdC/B7l+9TSN7wA6veCMto59PvKtwN3cXkNb
	ykLupLbasstbXvEMJbKg6jec+WDGyQLQ8ZoC/rlhlLEUEUNj98VtVCw+zOPoQWsL1Rbki5fLY91
	6IC9s04JmIVYTxvAmp0agB2mOH4CGfA+KEImYiWHFIxGZeMJHvYLflGbJOI4D4iDrvnQdSL7gUI
	Csw2wE4LurcJz9beSX1KwZwCaFPr8P1ADDGu46AOORlc865zUrOiknQHffzeI7mXPlblRvMlSZN
	8Z0XsUT83nYGocGM9+5jPlCno+eU+Dx6CQeRxq00Q4rHzZGv3ogduhCsXQmsKpiCDTim9TdqFY6
	K6oUQyqwDMfLAXm8A0y3eFvMiHbEo9JLxzJVAvMJLUpC7URt6Yn+w0XUq/01hbNUQ/PVAOd7JOy
	bBeL0dz9XbtfmXR32hamqjH8f3vrsIsTE2zERbfZTQ7/GzKVACHFfyJLEylmRVxFhy0wKF+mjgE
	wDdU3lpdG8mDCCvTvS+x3uKcIWnmJf3Pg/XnxzypRzw=
X-Received: by 2002:a17:907:85a0:b0:c50:6bfa:3235 with SMTP id a640c23a62f3a-c59ea82dbb0mr412816866b.45.1798021357583;
        Wed, 23 Dec 2026 02:22:37 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b2d0sm10016391b3a.15.2026.12.23.02.22.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:22:36 -0800 (PST)
Message-ID: <14d79e72-c1c2-4b24-9840-7a8321b118d2@suse.com>
Date: Wed, 23 Dec 2026 20:52:30 +1030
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
Subject: Re: [PATCH fstests v2] btrfs: test replacing two missing devices of a
 RAID6
To: Christoph Berliner <caberliner@gmail.com>, fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>,
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>
References: <20261223110000.365003-1-caberliner@gmail.com>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <20261223110000.365003-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/23 20:49, Christoph Berliner 写道:
> Remove two devices of a RAID6 with NODATASUM data, replace them one after
> the other and verify the data.
> 
> On an unfixed kernel the first replace also writes the content of the other
> missing device to the target. This is fixed by the following kernel patch:
> 
>    btrfs: scrub: do not mix up missing devices during replace
> 
> Signed-off-by: Christoph Berliner <caberliner@gmail.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

> ---
> Changelog:
> v2:
> - Replace the awk script by a simple grep like in btrfs/237, and compare all
>    data chunks
> 
> v1: https://lore.kernel.org/fstests/20261223090000.365001-1-caberliner@gmail.com/
> 
>   tests/btrfs/365     | 86 +++++++++++++++++++++++++++++++++++++++++++++
>   tests/btrfs/365.out |  2 ++
>   2 files changed, 88 insertions(+)
>   create mode 100755 tests/btrfs/365
>   create mode 100644 tests/btrfs/365.out
> 
> diff --git a/tests/btrfs/365 b/tests/btrfs/365
> new file mode 100755
> index 00000000..c5912891
> --- /dev/null
> +++ b/tests/btrfs/365
> @@ -0,0 +1,86 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
> +#
> +# FS QA Test 365
> +#
> +# Test replacing two missing devices of a RAID6 one after the other. Make sure
> +# that the content of one missing device is not written to the replacement of
> +# the other one. Use NODATASUM data, as data with checksums would be repaired
> +# when it is read.
> +#
> +# With CONFIG_BTRFS_ASSERT a kernel without the fix crashes.
> +#
> +. ./common/preamble
> +_begin_fstest auto quick replace raid volume
> +
> +. ./common/filter
> +
> +_require_scratch_nocheck	# checked after each order
> +_require_scratch_dev_pool 6
> +_require_scratch_dev_pool_equal_size
> +_require_btrfs_raid_type raid6
> +_require_fs_sysfs_feature_attr raid1c34
> +_require_btrfs_command inspect-internal dump-tree
> +_require_command "$WIPEFS_PROG" wipefs
> +
> +_fixed_by_kernel_commit xxxxxxxxxxxx \
> +	"btrfs: scrub: do not mix up missing devices during replace"
> +
> +devs=( $SCRATCH_DEV_POOL )
> +_scratch_dev_pool_get 4
> +
> +# Print the physical offsets of all data chunks on devid $1.
> +get_data_physical()
> +{
> +	$BTRFS_UTIL_PROG inspect-internal dump-tree -t chunk $SCRATCH_DEV | \
> +		grep -A 10 "type DATA|RAID6" | \
> +		grep -Eo "devid $1 offset [[:digit:]]+" | cut -d ' ' -f 4
> +}
> +
> +# $1, $2: devids of the missing devices, in the order they are replaced
> +workload()
> +{
> +	local physical
> +
> +	echo "=== Replace devid $1, then devid $2 ===" >> $seqres.full
> +	_scratch_pool_mkfs -d raid6 -m raid1c3 >> $seqres.full 2>&1 || \
> +		_fail "mkfs failed"
> +	_scratch_mount -o nodatasum
> +	$XFS_IO_PROG -f -c "pwrite -i /dev/urandom -b 1M 0 64M" \
> +		$SCRATCH_MNT/data >> $seqres.full
> +	sync
> +	md5sum $SCRATCH_MNT/data > $tmp.md5
> +	_scratch_unmount
> +
> +	# The two devices can only be mixed up if the data chunk has the same
> +	# physical offset on both of them.
> +	physical=$(get_data_physical 2)
> +	[ -n "$physical" ] || _fail "no data chunk found"
> +	[ "$physical" == "$(get_data_physical 3)" ] || \
> +		_notrun "data chunk has different offsets on devid 2 and 3"
> +
> +	$WIPEFS_PROG -a ${devs[1]} ${devs[2]} >> $seqres.full 2>&1 || \
> +		_fail "wipefs failed"
> +	_scratch_mount -o degraded,nodatasum
> +
> +	$BTRFS_UTIL_PROG replace start -B -f $1 ${devs[4]} $SCRATCH_MNT \
> +		>> $seqres.full 2>&1 || _fail "replace of devid $1 failed"
> +	$BTRFS_UTIL_PROG replace start -B -f $2 ${devs[5]} $SCRATCH_MNT \
> +		>> $seqres.full 2>&1 || _fail "replace of devid $2 failed"
> +
> +	echo 3 > /proc/sys/vm/drop_caches
> +	md5sum -c --quiet $tmp.md5 || _fail "wrong data after replacing devid $1 and $2"
> +	_scratch_unmount
> +	_check_scratch_fs
> +}
> +
> +# Only one of these orders hits the problem, it depends on the order of the
> +# stripes in the chunk.
> +workload 2 3
> +workload 3 2
> +
> +_scratch_dev_pool_put
> +
> +echo "Silence is golden"
> +_exit 0
> diff --git a/tests/btrfs/365.out b/tests/btrfs/365.out
> new file mode 100644
> index 00000000..70cc2c64
> --- /dev/null
> +++ b/tests/btrfs/365.out
> @@ -0,0 +1,2 @@
> +QA output created by 365
> +Silence is golden

