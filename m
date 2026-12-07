Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652923;
	b=hEXimOD5iO3bMv3L4Yx8mgTpXQikwcfdt/aiv8J1FdFCAohSyDZUiWTFc1Ve926ozuIN
	 95XhDi9Bdwb8wR5OJ7+ew1u/LaYMI3S5Af/A4CjahMQHLk1wQsT5sfiyOtV1+y03JKV08
	 1eziollqTqy76YUGC+8AATn9R+7R+Gtm2Q4r8wDCWJ6vjvLoi72EMB7HLb6wH+BQQeIKR
	 pYspsRL14/5D291RzOYIIw8A7++lR7vGKb7Et2bcUVIWOaMz4EyoYMAyCK/Qft+2qVBXO
	 HeKu0xTpz+NrNXXreTwa8FFOLlCCsVtnnFjfoCv/+3tKIRED+i8VcgYyrgwqiEY+qig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652923;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rpWyki7ZKmtWtAvtmNnn8x0QVMRWXv2CzG2YtFeEd3c=;
	b=KF0weel/9BZ1ohGgbK8QL3RdXnAto+JlrULCwr6ENMRa2qBrQPlDtWBWl9Dw1/6e9NR6
	 YJtnAWte7yzKRh5No9tyZx/IlQMjGZMBywDYDmO5RzvGPgMcM+Vy3llb9kIKpyW6eRcvD
	 VetNTDs3w59hDTb8HPbQHNxQ9Qg70IFWm6gqVskVuIkaQCL4nhTHduYFwzEaxe5tmn18H
	 rXNRRm8kIHBvbNcz008Lv2M2FCrmORFPKxkl/8CjXzF35gzbVOdigCCI1fhw8aj//fHlz
	 NczYgg89ZIA8bDOMmWZfqh8BzlIUtVFf+HSOkmqUuH27/PdQxGaAI0cHQXvAT8rWlCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fS5xYSyG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A549606A31D;
	Mon,  7 Dec 2026 14:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fS5xYSyG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19B2E1F00936;
	Mon,  7 Dec 2026 14:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652923;
	bh=rpWyki7ZKmtWtAvtmNnn8x0QVMRWXv2CzG2YtFeEd3c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fS5xYSyGoU9iOng0dzzjW4yKvXnIfIKc2BFC1tkCg7NR+WjUXfofQOoopXF3GLatg
	 rfekSShys2juIoVD6eu8LDuenMaJYcDiydp5Tz5gT8yXfEdWoEAGyNW6dDja28MTHm
	 beGpwt9Ox0NUyf/l297dtFVu7anCyc5AraDn4ZVy9ELv7EVr4XYUoqhYu8XhiWYMQC
	 b/s5rE9/VhWsZ7UpJtvZDWXyMGEDb1ZgBYnJFlrqkmOV4Go/n464HcttNK15Pbvma6
	 1kLV/b4wsVVugBqV2w2t7ItooOjw5krKGeNZZI+ROzfDhkQDLRl2gQLrHb/g6q50Pm
	 EGCr0RBLnYA9w==
Date: Mon, 7 Dec 2026 22:15:09 +0800
From: Zorro Lang <zlang@kernel.org>
To: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, fstests@vger.kernel.org, 
	ntfs@lists.linux.dev, Hyunchul Lee <hyc.lee@gmail.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v4 4/4] generic: test a short copy into a hole of reused
 blocks
Message-ID: <axa_BN38JF-0y7Wo@zlang-mailbox>
Mail-Followup-To: Ernest Borowski <ernest.borowski.git@proton.me>, 
	Namjae Jeon <linkinjeon@kernel.org>, fstests@vger.kernel.org, ntfs@lists.linux.dev, 
	Hyunchul Lee <hyc.lee@gmail.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
	Baolin Liu <liubaolin@kylinos.cn>
References: <20261201-ntfs-reproducers-v4-0-a4ba02e7444b@proton.me>
 <20261201-ntfs-reproducers-v4-4-a4ba02e7444b@proton.me>
 <CAKYAXd9CvUJdELAW3cWaYLg31MKikLERpxLbqTAz6Nw=5sxAfw@mail.gmail.com>
 <179640755631.48541.7235574515616380690.b4-reply@b4>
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
In-Reply-To: <179640755631.48541.7235574515616380690.b4-reply@b4>

On Fri, Dec 04, 2026 at 06:06:06PM +0000, Ernest Borowski wrote:
> > With ntfs mount option "disable_sparse", this allocates blocks instead
> > of creating a hole. Skip the test if the target range isn't a hole.
> 
> Done for v5. After the truncate to 0 and back, the test runs

Thanks for this patch series, and thanks to the ntfs list for the support.

Now we can initially add the Linux ntfs module to the fstests supported
list. As you're going to send v5, could you please also update the
'Supported fs' section in the README file? I think the 'level' can be
considered L2 or L1+ for now.

Thanks,
Zorro

> "xfs_io -c 'seek -d $off'" and calls _notrun when SEEK_DATA finds data
> before the end of the write range. It checks this in each of the three
> rounds, since each round truncates the file again. With disable_sparse
> on ntfs-next the test now says "not run: truncating a file up leaves no
> hole on ntfs", and the default sparse case still runs: it fails on
> ntfs-next with 512, 4096 and 65536 byte clusters and passes with the
> delalloc fixes v4 applied.
> 
> > Have you tested generic/818 on other filesystems? I found that it fails
> > when run on btrfs. Could you check this failure?
> 
> Before v4 I had run it only on ntfs, XFS (1k and 4k blocks) and ext4
> (1k and 4k, buffered_iomap). On btrfs the first round fails like this:
> 
>   copy 1024: write of 10240 bytes at 32768 returned -14
> 
> btrfs faults in the source buffer for the whole folio it is about to
> copy into, before it copies anything, and returns EFAULT if any part of
> it cannot be read. So the write stores nothing when the readable part
> ends inside the first block. XFS, ext4 and ntfs copy the readable part
> and return a short count. In the other two rounds btrfs wrote only whole
> blocks (4096 and 8192 bytes for 5120 and 8704 readable bytes), and the
> file contents were right after the remount. I do not see a btrfs bug
> here, only a write that stops earlier, which the test did not expect.
> On a kernel with large folios, btrfs likely fails all three rounds with
> EFAULT; our CI kernel has no THP, so its btrfs folios are 4 KiB.
> 
> btrfs never stops a copy inside a block, so the case the test is about
> cannot happen there. In v5 the test calls _notrun when the write fails
> with EFAULT: "a write from a partly unreadable buffer fails with
> EFAULT". btrfs also turns on discard=async on SSDs and loop devices, and
> the test does not run with online discard, so I mounted it with
> nodiscard to reach the write.
> 
> CI runs, generic/818 only:
> - v4 test, btrfs 4k nodiscard: fails as above, XFS and ext4 pass
>   https://github.com/xerrni/linux-ntfs/actions/runs/47387627787
> - v5 test, btrfs 4k nodiscard: not run (EFAULT), XFS 1k/4k and ext4
>   1k/4k pass
>   https://github.com/xerrni/linux-ntfs/actions/runs/47387707915
> - v5 test, ntfs-next: fails with 512, 4k and 64k clusters, not run
>   with disable_sparse
>   https://github.com/xerrni/linux-ntfs/actions/runs/47383512680
> - v5 test, ntfs-next with the delalloc fixes v4: passes with 512, 4k
>   and 64k clusters, not run with disable_sparse
>   https://github.com/xerrni/linux-ntfs/actions/runs/47383519045
> 
> Thanks for testing it on btrfs. I will send v5 with both changes.
> 
