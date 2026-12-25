Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216062;
	b=zVFJc25B4yCZitFfBrvxDOcgVYw8KUy/RIaymGH9ykr0eWy7c8tpXCtS+86QZQ9JTrGq
	 //E9xP6+Dy03baYZpSEjohT0D2scEQfyBD+uF4eAVdLqdmRw1JgvSv5f6w6WaU/U/bgea
	 s+eHVyWzoKXtZ61+q1LPWB/Bhx8MzjZ/4lO8tJQgNm98bIyZrPT8EX8k70piEmpLy4dOI
	 jJL6JIVPH+0ZqOO7Tu7Cfy2FNfRzwi9jfDPrEoOAUUArOatc1AOZxs+V+qDYzJ/W2bfeH
	 4x09BZJnckOuwvDmrf8NFoiDInM53PRbmoJlBAkOD1dAxlL2ZQf/W12K3MxsuGhQLKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216062;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Subject:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=xwUsfAgsjLAIjdWk+HTTWJJwVfbIpSp/IZOlfT+fphE=;
	b=q5sqkhkDF3Paxma2tZ2OOOTB+q4AEOF9ybP75wu0qtp/a07BoqX/sL33YmqXe665meft
	 FyxaPqqF3j8JtV+PVgAecGILgwLlgFZEITZkp10v3MPrEf2mQk8+jZ+z2mI/d51SuYMyM
	 FnuLuMeIQ/NUgRICnW0OBUFSkSioo0ClpS0jejFh5J8C0L7W2iy0+bRG+N7BQgPT8DMQo
	 GIvLPip1Mbh8ADzX3HTWjUMBsrLq21AV0nQjYgOJ0I4MvSI+ahG3Z/GHzi8qaz3eENDfO
	 ncGB/1VQqAf35F3xv0uTtTpY5Mzj+fXtMnHicQRDGloh8eZa3O1v6bk4W7MVqwBzL5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Qxsu/olh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430B5606A31A
	for <fstests@vger.kernel.org>; Fri, 25 Dec 2026 16:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qxsu/olh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E03BC1F000DA
	for <fstests@vger.kernel.org>; Fri, 25 Dec 2026 16:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798216061;
	bh=xwUsfAgsjLAIjdWk+HTTWJJwVfbIpSp/IZOlfT+fphE=;
	h=Date:From:To:Subject;
	b=Qxsu/olhpa+q/Q33nhZTxzdcP3kgIGGuL6vu5Fvh2Lvb6hwgoTwK8SxH11lMIJc5h
	 i69cD7NL2CXOYhZXyYMHJeMizTnCZXn7pJ0N0pgPOnOyY2sf2looiCakLZYZi8w/mc
	 RSGDNIzVJUqaQZ/1/K9j0CkO4LwMr4o1v3RqQBUkM3E5An+YcrYVO4NkC8jZIykU+u
	 7yB5odWLpC61uUacvJQNH8hs3iim3An1C9EziWBlZh7Rzn5Y+ukHoOyLkALW1qouif
	 z5Kqtc+MKvEBprkaZtlkiE/yrPc/c1Ms0iQNVMb16jAnhcv7QP/6pOSnKVecSIoyrK
	 qJJ8XfSjlQq1g==
Date: Sat, 26 Dec 2026 00:27:36 +0800
Message-ID: <4f0283fc5373eaf9ef0545fe0927d2b0@kernel.org>>
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Subject: [ANNOUNCE] fstests: for-next branch updated to v2026.12.25
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
  protocol="application/pgp-signature"; boundary="DP7n9L2nO3Qs"
Content-Disposition: inline

--DP7n9L2nO3Qs
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

The for-next branch of the xfstests repository at:

	git://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git

has just been updated and tagged as v2026.12.25 release.

Release Notes:
1) 9 new test cases in this release: include btrfs/365, generic/816~820,
   overlay/092, xfs/684 and xfs/842. There're nearly all regression
   tests for recently fixed kernel bugs.
2) ./check framework upgrade: New loop-family options to repeat tests
   automatically — --loop, --loop-on-fail (long alias for -L),
   --loop-while-successful, plus long aliases --iterate and
   --iterate-while-successful.
3) Expanded coverage: xfs/633 now verifies that xfsdump/rdump restores
   xattr values; generic/804 looks up the last sector instead of
   calculating it, avoiding wrong offsets on some devices.
4) Infrastructure fixes: common/populate no longer exhausts scratch space
   from metadump caching; _require_file_attr{,_special} now checks for the
   file_attr helper; btrfs helpers use _btrfs_get_fsid instead of findmnt.

More fixes or updates refer to below.

Thank you all for your help and contributions over the past year. Wishing
everyone a Merry Christmas and a Happy New Year in advance!

Thanks,
Zorro

The new head of the for-next branch is commit:

a4e24f0a007b check: add --loop-while-successful option

New commits:

Avinesh Kumar (1):
      [326cfd04bb9a] generic/804: look up the last sector instead of calculating it

Barnali Guha Thakurata (2):
      [5b83a6540c8b] common/populate: avoid test directory space exhaustion from metadump caching
      [7dae5b0e7cd1] xfs/601: skip test if TEST_DEV has insufficient space

Christopher Lusk (1):
      [97c80aaab151] generic: kill a truncate just before it zeroes the EOF block

Ding Feng (2):
      [c5e1353a06a8] generic: test that insert range respects RLIMIT_FSIZE
      [ce82fd89c816] generic: punch a hole past EOF over preallocated blocks

Eric Biggers (1):
      [c75ec99f4d3c] generic/572: remove check for EBUSY

Filipe Manana (3):
      [9d97841575c3] generic: test fsync of file written with direct IO after inode eviction
      [22cedaa6ce38] btrfs: test rename exchange with subvolume stubs
      [4fa345ea61db] generic: test fsync of a file in a new direcory with a hardlink removed

Josef Bacik (2):
      [f328edbd7b7b] xfs/177: let bulkstat finish before reclaim runs
      [3b236bfbd546] xfs/841: compare the tree once, after the last mkfs

Kyuwon Cho (1):
      [d23f42eadec9] xfs: test same-inode exchange range to EOF

Mohamed Bekheira (1):
      [cb856301822a] xfs/633: check that rdump restores xattr values

Su Yue (1):
      [7a39e8d63f50] btrfs: call _btrfs_get_fsid instead of findmnt

Theodore Ts'o (1):
      [841799386dad] check: add --loop option to run each test multiple times

Todd Neal (1):
      [604e814452d8] overlay: test ACL changes on files from a ramfs lower

Yifan Feng (1):
      [c645d69aebd9] xfs: test that a remount keeps inode32 and max_atomic_write

Zorro Lang (3):
      [ebb45de07b22] check: add long aliases --iterate and --iterate-while-successful
      [ab192a46f576] check: add --loop-on-fail long alias for -L
      [a4e24f0a007b] check: add --loop-while-successful option

koraynilay (1):
      [a6558d0937fc] common/rc: require file_attr program in _require_file_attr{,_special}


Code Diffstat:

 check                 | 158 ++++++++++++++++++++++++++++++++++++++++----------
 common/populate       |  20 ++++++-
 common/rc             |   4 ++
 tests/btrfs/010       |   2 +-
 tests/btrfs/215       |   2 +-
 tests/btrfs/282       |   2 +-
 tests/btrfs/285       |   3 +-
 tests/btrfs/296       |   2 +-
 tests/btrfs/365       |  49 ++++++++++++++++
 tests/btrfs/365.out   |   5 ++
 tests/generic/572     |   9 ---
 tests/generic/572.out |   3 -
 tests/generic/772     |   1 -
 tests/generic/780     |   1 -
 tests/generic/804     |  25 +++++---
 tests/generic/816     |  46 +++++++++++++++
 tests/generic/816.out |   6 ++
 tests/generic/817     |  72 +++++++++++++++++++++++
 tests/generic/817.out |   7 +++
 tests/generic/818     |  54 +++++++++++++++++
 tests/generic/818.out |   2 +
 tests/generic/819     | 142 +++++++++++++++++++++++++++++++++++++++++++++
 tests/generic/819.out |   2 +
 tests/generic/820     |  65 +++++++++++++++++++++
 tests/generic/820.out |  15 +++++
 tests/overlay/092     | 155 +++++++++++++++++++++++++++++++++++++++++++++++++
 tests/overlay/092.out |  53 +++++++++++++++++
 tests/xfs/177         |   9 ++-
 tests/xfs/601         |  12 ++++
 tests/xfs/633         |  23 ++++++++
 tests/xfs/648         |   1 -
 tests/xfs/684         |  36 ++++++++++++
 tests/xfs/684.out     |   2 +
 tests/xfs/841         |  14 ++++-
 tests/xfs/842         |  49 ++++++++++++++++
 tests/xfs/842.out     |   8 +++
 36 files changed, 991 insertions(+), 68 deletions(-)
--
Zorro Lang
zlang@kernel.org

--DP7n9L2nO3Qs
Content-Type: application/pgp-signature; name="signature.asc"
Content-Disposition: inline; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEI6yX1/+Fhk84DbzBlNbPkfr2tMwFAmsumT4ACgkQlNbPkfr2
tMyquQ/9EYAUMoBBztzs/j6SAcOYfuMt34efBruhBqZGvO9qQnhUW/vfl/UAXiQN
isOBULrBG+T3hNGmtTVpJejxvbYKw+HfQbcN5UXdKQDr3QpKLJBNzsw+So41yxt4
5HUiLpKYnIR91HMjdPs3OANlnR0I9ZKoJvr35Cj16kUAKV7GR32GX931bM/t+4sM
U+frmd6qD7tBguB4TV7Mti3oBorxtwVKXiRqI6eiyk2F2RPbwLbHFR+eROvuqoxe
d0sZFgcMLjb3HbvRmFmzwSHmis/nSmBQGdGlzsuJ+vLuZ2OrhtKYvcH4m5yZSK/R
n/Rm6slb/qHwztsVKTkNyQwishl+gXHcsa4M5H2hqwntvPAhTSBPXAcg0oIfTmrg
ealiWnEDP2SjM8lfIKie96vhSOUm54UU/ESkffgQuE3H5N+qurvo+kyuGqUmFya3
9afMW+7+p0eoKPrgCcOuXbl+meCxfh1LvTL0V/68T8/p+7h/v5pPKBeybx2ouq66
MlHMQLZ/Bq859dvpynznn7MTdIs17JAitW8jUYaVM/CF/ZxbHGQzZJ/PcmhVB9Xl
jaSNzbdMJr5ChntVdrZNCV30agwdal3WOvvyNARHTLceiwN3A5+7s8mDlmvROmdb
854Y3AlVP6uOX6yv5WUTIds2o2Z1M3eL517V9xRCMCHflwO73wU=
=aJCD
-----END PGP SIGNATURE-----

--DP7n9L2nO3Qs--
