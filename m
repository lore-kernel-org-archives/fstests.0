Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041568;
	b=xSRsD2APJnf77MPtywdzQy/EQyH6APRHr4u9I7uzHaB+qhcBldB7CPZwkhGzVOQVYgr4
	 ZVXGUTgaLHumae4UhP6BJE5Qnqhxuoqt58bjjq1ODeolg6tlMfBnGelnv5JI6JHSNRzNG
	 MxUfwXq9YsXorJokrvQRNJW8XuaaslW9s/W5CxyUw1267SIyiHV+W4VWUAsXFjYzTMPQj
	 WqdsxjAXn21HjEurh9uRyursbcJq6OwCKiR2BxnnXOMpTDapKj+Quy4k2tcSDjwcQH9+r
	 jI3cg4I6pF1KKxsbeaMArqupPYFTgwudYDwdJgg+JB7hijN0nhwW4YoB6CAys7mre5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041568;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=/9kcPxAnhfGEiDhKHRtOTtWuqAIoOdVpIlvgdzbgMLY=;
	b=d6GejfSNtSnSTqUeo2afBC0tX6OXQwn4IDG+Jj46FYgGBuYeV7i9kfdJ3ys/KHTYeIBJ
	 QQCQZSnXBvTOLOESPOE7X65Ec+tmgfz1S+rNBd98J13EmCOJg41D4WLTN4AMglIzDKdnQ
	 TXV8qr50S3YkAnI/R2gn+6XhZmSSdw7dYVOtH7CnPAbpRMxcYizO8wdI1l3bucwAtJmaU
	 7klW1aibfBs7wxK09YT6L1i9+beAU9x3SS2WsU4EMMX+91N57YPeb9B2zD0wgrb3PtQl/
	 rfT1I4g1xExse2iZquftMcO+zVjJt92FC6ELYagu+6udJX1FFRHKSsmJu/biL7lDQRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OhmCeKof;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2EF6606A320
	for <fstests@vger.kernel.org>; Mon, 30 Nov 2026 12:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2EF6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OhmCeKof
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=/9kcPxAnhfGEiDhKHRtOTtWuqAIoOdVpIlvgdzbgMLY=;
	b=OhmCeKofQNjm/mTkDzRmRgvy8s5ARf6OfyXCzeS0fA4lGr18o5d5BxYhZoctL8
	VrDpsH1ZlmrkTUmdOeRw6ofuvcgyfCBODszUofCBXMwZME72Ov9GqiK2kXdPC9Kx
	W/YZrVN+TAX8DJ9x6aqUa5NtOcvj7sBzc5c16gv0btn8A=
Received: from [IPV6:2409:8900:6ae:3295:bdf5:7149:7d26:d2ca] (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCncjc2aw1rMOKrJA--.47790S2;
	Mon, 30 Nov 2026 20:25:28 +0800 (CST)
Message-ID: <917b3efa-5228-4e13-88fb-2d7991169bf8@163.com>
Date: Mon, 30 Nov 2026 20:25:26 +0800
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
Subject: Re: [PATCH v3 0/4] fstests: ntfs support and three buffered write
 tests
To: ernest.borowski.git@proton.me, fstests@vger.kernel.org,
 Zorro Lang <zlang@kernel.org>
Cc: ntfs@lists.linux.dev, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261130-ntfs-reproducers-v3-0-11c111ad6b18@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261130-ntfs-reproducers-v3-0-11c111ad6b18@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgCncjc2aw1rMOKrJA--.47790S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxur4ktw43Aw1fZr4rWrW5Awb_yoWrZF1xpF
	WrKr15tr4kJw17Jrsakr17Xrn5Aw4fJa15Gr1xXr9ruw4DtF47uw4jqFW8Xr1DKr97Wr42
	vrWrCas7Gr1UArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j7txfUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hgH0WsNazibAQAA3L



在 2026/11/30 17:34, Ernest Borowski via B4 Relay 写道:
> This series lets fstests run on the ntfs driver in fs/ntfs and adds three
> generic tests for buffered write bugs found in it.
> 
> Patch 1 adds FSTYP=ntfs for the kernel driver. Volumes are made with
> mkfs.ntfs and checked with fsck.ntfs from ntfsprogs-plus [1]. Mounts pass
> -i, so that mount(8) always uses the kernel driver.
> 
> Patches 2-4 add the tests. Each names its fix with _fixed_by_fs_commit;
> none of the fixes is merged yet:
> 
> - generic/816 checks the size after a buffered write runs out of space.
>    Fixed by "ntfs: trim the sizes after a short write" from Zhan Xusheng,
>    at v12 now [2].
> - generic/817 runs fallocate, punch hole, collapse and insert range after
>    a buffered write that faulted. Fixed by patches 7 and 8 of the ntfs
>    delalloc series [3].
> - generic/818 makes a short copy into a hole over freed blocks and checks
>    that no old data shows. Fixed by patch 10 of the same series.
> 
> The tests need only xfs_io and one small helper, src/pwrite-short-copy.c.
> I ran them on ntfs-next at cluster sizes 512, 4096 and 65536, and with
> 4096 byte sectors and clusters. All three fail on ntfs-next as it is; with
> the delalloc series 817 and 818 pass; with Zhan's patch on top all three
> pass. On XFS and ext4 (mounted with buffered_iomap), with 1k and 4k
> blocks, all three pass.
> 
> [1] https://github.com/ntfsprogs-plus/ntfsprogs-plus
> [2] https://lore.kernel.org/r/20261127031053.3695758-1-zhanxusheng1024@gmail.com
> [3] https://lore.kernel.org/r/20261124-b4-ntfs-delalloc-fixes-v2-0-f394c800ec03@proton.me
> 
> ---
> Changes in v3:
> - generic/818: check discard in the options the scratch filesystem is
>    mounted with, as a whole option, so that nodiscard does not skip the
>    test and discard turned on by default does (Baolin)
> - generic/818: fail when a fill pass ends with an error other than
>    ENOSPC or does not run out of space, and when a sync fails (Baolin)
> - patches 1-3: add Baolin's Reviewed-by
> - Link to v2: https://patch.msgid.link/20261126-ntfs-reproducers-v2-0-7d5fa5a688b9@proton.me
> 
> Changes in v2:
> - common: pass -i in _mount(), so that it also reaches mounts with
>    MOUNT_OPTIONS or TEST_FS_MOUNT_OPTS set (Baolin)
> - common: count the size for _scratch_mkfs_sized in sectors of the -s
>    size when MKFS_OPTIONS gives one (Baolin)
> - generic/816: fail on write errors other than ENOSPC, and report "not
>    run" after the checks when the write stored nothing (Baolin); start the
>    write one unit before the end of the file, so that XFS and ext4 come up
>    short instead of failing with nothing written
> - generic/817: add Baolin's Reviewed-by
> - generic/818: check the helper's exit status and that the write returns
>    between one byte and the readable length; fill the filesystem with data
>    first, so that the hole gets blocks that held data; skip with the
>    discard mount option and with compression (Baolin)
> - all: the added lines pass shellcheck; variables in arguments are
>    quoted, and each line that keeps a warning on purpose (MKFS_OPTIONS
>    split into words, _scratch_cycle_mount without its optional argument)
>    has a disable comment with the reason
> - Link to v1: https://patch.msgid.link/20261125-ntfs-reproducers-v1-0-0cc67533d803@proton.me
> 
> ---
> Ernest Borowski (4):
>        common: add support for the ntfs driver
>        generic: check the size after a buffered write runs out of space
>        generic: test fallocate after a buffered write that faulted
>        generic: test a short copy into a hole of reused blocks
> 
>   .gitignore              |   1 +
>   common/config           |   9 ++++
>   common/rc               |  52 ++++++++++++++++++++--
>   src/Makefile            |   2 +-
>   src/pwrite-short-copy.c | 101 ++++++++++++++++++++++++++++++++++++++++++
>   tests/generic/816       |  91 ++++++++++++++++++++++++++++++++++++++
>   tests/generic/816.out   |   2 +
>   tests/generic/817       |  84 +++++++++++++++++++++++++++++++++++
>   tests/generic/817.out   |   2 +
>   tests/generic/818       | 114 ++++++++++++++++++++++++++++++++++++++++++++++++
>   tests/generic/818.out   |   2 +
>   11 files changed, 456 insertions(+), 4 deletions(-)
> ---
> base-commit: 71641219a506ac62bfa231592394265ca812670e
> change-id: 20261125-ntfs-reproducers-d0e1b019061a
> 
> Best regards,
> --
> Ernest Borowski <ernest.borowski.git@proton.me>

The v3 series looks good to me.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

