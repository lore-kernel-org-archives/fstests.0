Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407580;
	b=DJSY2cHxpauqUUvTAWMtu9DR94pLT5K8XI9e3Ai5VOCHSRm+I045eGt4MaQfAldOqiLa
	 oWklVXDaboL7otyXuM9H5Q8LlOAwqjd399hYOHQBkkrzMD6DbTtuBhceBQl1f7QxwPcx1
	 7iVubZ3bDaJK7OOZ8lpwuAO6cpLTXL3wzbvD/pdQNfzS4rIEtlFqjkPXBCgCxFwgxgnWj
	 vJ2q/xFNl1d4MEBZ41UNq4iLNyrzhmNDr+0ke6GytPxH7u02HEIN0pqPqi2iK/XxBzn3G
	 vmnWnAaBerlMHKPXQ6V4vGV2gQkL+Fl9jOxmRkX1tzLi7tTBsiVuX7QhV3JmfpLYVSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407580;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Cf/QO0qpmXhuH4PZPJoYdZ5gdehPFWCAA08uhVHZ8LY=;
	b=izb0MGk0HnRlfXatRMeWspubHXVu94GQiS7zCZ87YHzT4FK9l+H4JUNzKuNzOBLQCbdq
	 aZVgs6gLUv/v4tv2xFAdMlv6HVP7mhxa/N9+svAEjZPgOxbJ3TzvyzknU2IPQj05FrJtc
	 WGshF6nc6Ilb+SDjOD/rqh99LFBqHYbtoN11BKIyCOWhKWyaczyjKG5/OeRAb6VnYBUWX
	 1N0xXvuTYtvp4LeB+8+k/RQlt02gLLoSDpPtSsFuNyKjYnFCHQfW7pcbKafKwkMZVScuM
	 ZMke/Z8WF5kOL+tj7FG4sba90Bf7Wo9cV+tHAZFy2QHySXKEkm1YzTB+yIO7cPWu5ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=VvU8Uxgg;
	arc=none smtp.remote-ip=109.224.244.27
Received: from mail-24427.protonmail.ch (mail-24427.protonmail.ch [109.224.244.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2104606A6BE
	for <fstests@vger.kernel.org>; Fri,  4 Dec 2026 18:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2104606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=VvU8Uxgg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796407575; x=1796666775;
	bh=Cf/QO0qpmXhuH4PZPJoYdZ5gdehPFWCAA08uhVHZ8LY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=VvU8UxgglCVk59lSLNwUUwJnk9pKP4sjaRKh3pxGJDQ9iz8e+QJyGOj0qK9nj2bjV
	 BZjeKwcdc12QoZU3e4hOBg2Sco5NdoO17O8Y4HyDAfo90kF5sxsBZjNLp8qO4jTTBf
	 +ja5O3UuBUtVDDO2oeeY2nOqAuqNtuaDgxzUOf222M+mmfWvx614lAMnsSBcq114vC
	 pZZNfHtQ4zV8Ppn3o0YjWyoKMKGaKNw+CHfvz72wWEakbXhgLQIj4y1N5mfgRLDt39
	 2kw1fmzJucD2VWS9VSjKcNBArzKUrQDImMsQ/fXVQXFOx8wRHuOab5ygMA/8byLCgJ
	 lgwqQNKG2EwQw==
Date: Fri, 04 Dec 2026 18:06:06 +0000
To: Namjae Jeon <linkinjeon@kernel.org>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: ernest.borowski.git@proton.me, fstests@vger.kernel.org, Zorro Lang <zlang@kernel.org>, ntfs@lists.linux.dev, Hyunchul Lee <hyc.lee@gmail.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v4 4/4] generic: test a short copy into a hole of reused blocks
Message-ID: <179640755631.48541.7235574515616380690.b4-reply@b4>
In-Reply-To: <CAKYAXd9CvUJdELAW3cWaYLg31MKikLERpxLbqTAz6Nw=5sxAfw@mail.gmail.com>
References: <20261201-ntfs-reproducers-v4-0-a4ba02e7444b@proton.me> <20261201-ntfs-reproducers-v4-4-a4ba02e7444b@proton.me> <CAKYAXd9CvUJdELAW3cWaYLg31MKikLERpxLbqTAz6Nw=5sxAfw@mail.gmail.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 7ba99cc6b559d7a0d9627cf92b6ca4f72a84308c
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

> With ntfs mount option "disable_sparse", this allocates blocks instead
> of creating a hole. Skip the test if the target range isn't a hole.

Done for v5. After the truncate to 0 and back, the test runs
"xfs_io -c 'seek -d $off'" and calls _notrun when SEEK_DATA finds data
before the end of the write range. It checks this in each of the three
rounds, since each round truncates the file again. With disable_sparse
on ntfs-next the test now says "not run: truncating a file up leaves no
hole on ntfs", and the default sparse case still runs: it fails on
ntfs-next with 512, 4096 and 65536 byte clusters and passes with the
delalloc fixes v4 applied.

> Have you tested generic/818 on other filesystems? I found that it fails
> when run on btrfs. Could you check this failure?

Before v4 I had run it only on ntfs, XFS (1k and 4k blocks) and ext4
(1k and 4k, buffered_iomap). On btrfs the first round fails like this:

  copy 1024: write of 10240 bytes at 32768 returned -14

btrfs faults in the source buffer for the whole folio it is about to
copy into, before it copies anything, and returns EFAULT if any part of
it cannot be read. So the write stores nothing when the readable part
ends inside the first block. XFS, ext4 and ntfs copy the readable part
and return a short count. In the other two rounds btrfs wrote only whole
blocks (4096 and 8192 bytes for 5120 and 8704 readable bytes), and the
file contents were right after the remount. I do not see a btrfs bug
here, only a write that stops earlier, which the test did not expect.
On a kernel with large folios, btrfs likely fails all three rounds with
EFAULT; our CI kernel has no THP, so its btrfs folios are 4 KiB.

btrfs never stops a copy inside a block, so the case the test is about
cannot happen there. In v5 the test calls _notrun when the write fails
with EFAULT: "a write from a partly unreadable buffer fails with
EFAULT". btrfs also turns on discard=3Dasync on SSDs and loop devices, and
the test does not run with online discard, so I mounted it with
nodiscard to reach the write.

CI runs, generic/818 only:
- v4 test, btrfs 4k nodiscard: fails as above, XFS and ext4 pass
  https://github.com/xerrni/linux-ntfs/actions/runs/47387627787
- v5 test, btrfs 4k nodiscard: not run (EFAULT), XFS 1k/4k and ext4
  1k/4k pass
  https://github.com/xerrni/linux-ntfs/actions/runs/47387707915
- v5 test, ntfs-next: fails with 512, 4k and 64k clusters, not run
  with disable_sparse
  https://github.com/xerrni/linux-ntfs/actions/runs/47383512680
- v5 test, ntfs-next with the delalloc fixes v4: passes with 512, 4k
  and 64k clusters, not run with disable_sparse
  https://github.com/xerrni/linux-ntfs/actions/runs/47383519045

Thanks for testing it on btrfs. I will send v5 with both changes.

