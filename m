Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278995;
	b=mb3F7BUoBw7ciJALGqge8yFp60tXlGldoY8jbd40rXGoltnkSqpzJ8sHlUg7AasWtSri
	 SY3H/fsbqgOc0ULkSKcnKWrNUIKQl7iKme2I4ZEm5EC6GqboTsYjkj5FXBuk1EmNWMLsK
	 J02yk7ra9t4IQNdZ0sRyALhjs9bW3FZdE/5qALhsKYD6yk9WUZI73eVyQAOVnJOFzRRSQ
	 unEJrElpYr5mK7Uz379XcK8rvkZS9zRo2RMZgK1RNwSguFEzDlcCveZk3Ofg7JvjD1lYC
	 drNMVGcft42QIi5xWCkZge9eepPO3XN6o9kWJVr5MqGWHXQIIj8vN01n+doTn/BJYDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278995;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=ry7jYSgEa2sPMIt0QssDHE0rjmkpo4ZAhm4hqKHVqtY=;
	b=rEEjWFKebeCK/vXiEMXhqf9IqWjYo3sBbxxlaU6ubzTD9YrWgSkQ3wRGjWiIbmHrXDvn
	 89F63xnHh2Bbd9WhBWJPBfHrR7CvAq0eF2nmfgoZTGEjWODB4kQvVDu09L0N/f/pp6lCX
	 CEuNxYnhLC9Z+6iAkFdcCXfm1Wa6wm0jF2K2ufBEE7cdlNwJNbCBJDO2jB+qaOxCulKyD
	 t7vQN8eio1qBtXvVn80TBDzxoN6IFQKFOoEqQXFr8ZeGr/USUpzdnWHh4wN3LKFF4uDYy
	 VZj09+sco8k50mu53jilkWRmZz4+zhlfnjiMuMjOLYI02/kZzJVyMUNONwEHQmTBydA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kHS2kbp2;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFF8606A322
	for <fstests@vger.kernel.org>; Thu,  3 Dec 2026 06:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAFF8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kHS2kbp2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=ry7jYSgEa2sPMIt0QssDHE0rjmkpo4ZAhm4hqKHVqtY=;
	b=kHS2kbp2UvwOqhfmWb3VhlYZr9oPG0McUdVaVpLufaf2t7yz50V7Aj3rRgcKXm
	CLdUMj0MoAmSdOzLuAhnbzCs19fiLxhamWQq82d2iF1xgxSnGrq4iptphz/ueAUa
	O4e8Hhao8iOMNZ3dBjT3hfStnuDYpUKNllLQmWrj3CWJ8=
Received: from [IPV6:2409:8900:1fd9:2502:909d:3ac8:6e83:4036] (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDHPqKwChFrvY0RLw--.6481S2;
	Thu, 03 Dec 2026 14:22:41 +0800 (CST)
Message-ID: <3f05bd62-a300-465f-82c2-263d3a8ae297@163.com>
Date: Thu, 3 Dec 2026 14:22:39 +0800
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
Subject: Re: [PATCH v4 0/4] fstests: ntfs support and three buffered write
 tests
To: ernest.borowski.git@proton.me, fstests@vger.kernel.org,
 Zorro Lang <zlang@kernel.org>
Cc: ntfs@lists.linux.dev, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261201-ntfs-reproducers-v4-0-a4ba02e7444b@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261201-ntfs-reproducers-v4-0-a4ba02e7444b@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDHPqKwChFrvY0RLw--.6481S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3AFyrAF1kCF1fGr13Cry3urg_yoW7WF4kpF
	Z5Kr15tr4kJr17JFsakr47Xrn5Zw4fJay5JF1xWr9F9a1qqr47uw4jqrWUXr1DGryxWr4j
	vF4rCas7GF1UArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UsJ5wUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hPNmGsRCrPD6wAA3H



在 2026/12/1 20:18, Ernest Borowski via B4 Relay 写道:
> This series lets fstests run on the ntfs driver in fs/ntfs and adds three
> generic tests for buffered write bugs found in it.
> 
> Patch 1 adds FSTYP=ntfs for the kernel driver. Volumes are made with
> mkfs.ntfs and checked with fsck.ntfs from ntfsprogs-plus [1]. Mounts pass
> -i, so that mount(8) always uses the kernel driver.
> 
> Patches 2-4 add the tests. Each names its fix with _fixed_by_fs_commit.
> None of the fixes is in mainline yet:
> 
> - generic/816 checks the size after a buffered write runs out of space.
>    Fixed by "ntfs: trim the sizes after a short write" from Zhan Xusheng,
>    now in ntfs-next [2].
> - generic/817 runs fallocate, punch hole, collapse and insert range after
>    a buffered write that faulted. Fixed by patches 7 and 8 of the ntfs
>    delalloc series [3], at v3 and still under review.
> - generic/818 makes a short copy into a hole over freed blocks and checks
>    that no old data shows. Fixed by patch 10 of the same series.
> 
> The tests need only xfs_io and one small helper, src/pwrite-short-copy.c.
> I ran them on ntfs-next at cluster sizes 512, 4096 and 65536, and with
> 4096 byte sectors and clusters. On ntfs-next, which now has Zhan's fix,
> 816 passes and 817 and 818 fail. With the delalloc series v3 on top all
> three pass. On XFS and ext4 (mounted with buffered_iomap), with 1k and 4k
> blocks, all three pass.
> 
> [1] https://github.com/ntfsprogs-plus/ntfsprogs-plus
> [2] https://lore.kernel.org/r/20261127031053.3695758-1-zhanxusheng1024@gmail.com
> [3] https://lore.kernel.org/r/20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me
> 
> ---
> Changes in v4:
> - generic/817: write the last byte of each file before the failing
>    write. With Zhan's fix in ntfs-next, a failed write that moves the
>    initialized size is rolled back by zeroing its range, and 817 then
>    passed without the delalloc fixes.
> - Rewrite the commit messages in short paragraphs (Christoph)
> - Write the copyright lines in the fstests format, without the e-mail
>    address (Christoph)
> - Wrap the lines over 80 columns in common/rc, generic/816 and
>    generic/818, which changes nothing in what they do.
> - patch 4: add Baolin's Reviewed-by, given for all of v3
> - patches 3 and 4 and the cover: link to v3 of the ntfs delalloc
>    series. Zhan's fix for generic/816 is in ntfs-next now.
> - Link to v3: https://patch.msgid.link/20261130-ntfs-reproducers-v3-0-11c111ad6b18@proton.me
> 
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
>   common/rc               |  58 ++++++++++++++++++++++--
>   src/Makefile            |   2 +-
>   src/pwrite-short-copy.c | 101 +++++++++++++++++++++++++++++++++++++++++
>   tests/generic/816       |  92 +++++++++++++++++++++++++++++++++++++
>   tests/generic/816.out   |   2 +
>   tests/generic/817       |  89 ++++++++++++++++++++++++++++++++++++
>   tests/generic/817.out   |   2 +
>   tests/generic/818       | 117 ++++++++++++++++++++++++++++++++++++++++++++++++
>   tests/generic/818.out   |   2 +
>   11 files changed, 471 insertions(+), 4 deletions(-)
> ---
> base-commit: 71641219a506ac62bfa231592394265ca812670e
> change-id: 20261125-ntfs-reproducers-d0e1b019061a
> 
> Best regards,
> --
> Ernest Borowski <ernest.borowski.git@proton.me>

The v4 changes look good to me.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

