Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651904;
	b=hUpm9eivO3WyHEhn9LvfkUfoUmPZTUaWhWOjaOb5IFhGcECnfipc+QxvQ1GAse2e50mF
	 84/Lyn6sY8Z7w2pujQdx2dEZYTlW3LIwe+DsOD0uDB1H5hgR2nhvpIF5oJXCFFR0FAd6O
	 JGyOpbKWsvKU7eVHIK16LV3m+8qKgeZedk3JJHELALg7lR3/Oxj/H65+NBLBe6iX3k56d
	 X2vrdXYdwpUVnWYJiA1GoXiXmDVn0wJIs6x/sQ+lAhhQf6v/vDX9muardmBV/SlftUTgs
	 nPa9yjLbk6E1FDRb+tYcdpQ8Az1FFiUbE6REUI6GtehkNK8gLp3gqv13VPnEXapgs4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651904;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Subject:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=X6aLuhPyp3Q7LmFtO4NN5L+hbs6aFC6HJntKEIDddNk=;
	b=zIQeJscGkbozNxv1MopA5Vyo1+UcsO+uciaDb/Zci5rObQSNZe/JoO3tHzSVS5o5cEmB
	 q2nuLcMcQj1FP7wVVQTo3XkWea/kdv/nlol5pVxX/wou8ZevyPlz51mTpZgt8wQpxwVnJ
	 b5Mk+s841EcW4VjCVouyW3jLe4nEaTfJ4KpdkCc5QWXkMtavl81+tilfwX/CWARr8TGn1
	 0rj4j9ZW37V8bFCb1iTsDFWDdHo3GatwW93HcpIlrEGt2adTTkqiXQlOynuR7mkZPZIY2
	 x58BaTylL3I7bFbn1yGHr8ib5Xkt4rA4WMz08kb5KJyUGbcFyAzLgmb1aMEP3zich+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U/YiuZjI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0AD606A321
	for <fstests@vger.kernel.org>; Mon,  7 Dec 2026 13:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/YiuZjI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BB711F0093B
	for <fstests@vger.kernel.org>; Mon,  7 Dec 2026 13:58:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651904;
	bh=X6aLuhPyp3Q7LmFtO4NN5L+hbs6aFC6HJntKEIDddNk=;
	h=Date:From:To:Subject;
	b=U/YiuZjIuuwn+38GqKSIzIhpoLHfUl6YwmqPHoZbD4N8W52Gq9umlyApWHBoVkKkg
	 UhNyhifE8CApyi9S/m8yvLanPwJ+kOvr0yOHHX7ZG7d/cu63OhqxmJZZSqu9WUlMIM
	 x6k3npIE5asTBdx9OZ+x6vmA9rrG0vvfQ1xR9nKcJGR4ZK2FuXHgwVlQm/0IBYT3Ak
	 PxrAPkkkM6hGuOaNTyvPuqu+zGnmnKzvijV2ztoSVicU/eD5gjltC0x0TYaCW1cNcB
	 5s5pQVs5oemYpcynZH3QZtE/UCGDoT6jEwqJRcuN4uYDu21gV6Gq8nJSstfvcxQ+LT
	 lx0HCdNxpzCLQ==
Date: Mon, 07 Dec 2026 21:58:20 +0800
Message-ID: <ea1af477a7778dfde559fc51cc92e34f@kernel.org>>
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Subject: [ANNOUNCE] fstests: merge v2026.11.10 onto master branch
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
  protocol="application/pgp-signature"; boundary="tUHo5gmVAytq"
Content-Disposition: inline

--tUHo5gmVAytq
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

The master branch of the xfstests repository at:

	git://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git

has just been updated to v2026.11.10 version.

Thanks,
Zorro

The new head of the master branch is commit:

71641219a506 generic: check that RWF_DONTCACHE I/O drops its folios

New commits:

Andrey Albershteyn (2):
      [7e636452ed4f] check: set seqres before calling init_rc which could write there
      [88a7dde2f616] xfs/619: fix mistyped seqres.full variable

Christian Brauner (1):
      [2c441bfacee8] src/vfs: skip whiteout-device fixtures on overlayfs

Darrick J. Wong (1):
      [afc1dbc731b9] generic/805: mask unmount failures on cleanup

Filipe Manana (2):
      [9629b4c11da4] btrfs: test fiemap does not merge compressed extents
      [591dc4f87a1e] btrfs: test compression attribute on filesystems mounted with nodatacow

Jeff Layton (1):
      [e1b8c0ff172c] tools/get_maintainer.pl: accept and ignore --nogit-chief-penguins

Johannes Thumshirn (1):
      [f0c21237aee6] btrfs: test that fsynced data on a RAID stripe tree survives a power failure

Lukas Herbolt (2):
      [2c690bd2955c] lib/random.c fix undefined behavior on signed integer overflow.
      [b4afae2800be] xfstests: Unify the build targets under LINUX_TARGET

Qu Wenruo (1):
      [f6983d7fdbed] fstests: generic: add a test case to check fsverity reads

Tal Zussman (3):
      [d64bdb8a716e] common/rc: probe pread options with a real read
      [77d36b1aae2a] common/rc: pass -V 1 when probing pwrite and pread -U
      [71641219a506] generic: check that RWF_DONTCACHE I/O drops its folios

Zorro Lang (6):
      [5a210444809f] fstests: rename _*_fs_sysfs_attr helpers to _*_fs_sysfs_dev_attr
      [36877358472e] fstests: consolidate _require_fs_sysfs and _require_fs_sysfs_dev_attr
      [edb33f6e3d1d] common: move btrfs-only sysfs policy helpers out of common/sysfs
      [18e17a0c7e8f] common/rc: add helpers for /sys/fs/$FSTYP/features/
      [24be66f776ab] common/rc: use common helper in _require_fanotify_ioerrors for f2fs
      [4c9f6e56ad64] fstests: replace btrfs specific helpers with common sysfs helpers


Code Diffstat:

 check                     |   8 ++-
 common/btrfs              | 176 ++++++++++++++++++++++++++++++++++++----------
 common/rc                 | 123 +++++++++++++++++++++++++-------
 common/sysfs              | 145 --------------------------------------
 common/xfs                |  24 ++++---
 lib/random.c              |  34 ++-------
 src/Makefile              |  55 ++++++++-------
 src/vfs/idmapped-mounts.c | 154 +++++++++++++++++++++-------------------
 src/vfs/utils.c           |  25 +++++++
 src/vfs/utils.h           |   1 +
 tests/btrfs/010           |   3 +-
 tests/btrfs/055           |   2 +-
 tests/btrfs/056           |   2 +-
 tests/btrfs/112           |   2 +-
 tests/btrfs/131           |   2 +-
 tests/btrfs/165           |   2 +-
 tests/btrfs/188           |   2 +-
 tests/btrfs/192           |   2 +-
 tests/btrfs/201           |   2 +-
 tests/btrfs/205           |   2 +-
 tests/btrfs/209           |   2 +-
 tests/btrfs/211           |   2 +-
 tests/btrfs/219           |   3 +-
 tests/btrfs/231           |   2 +-
 tests/btrfs/253           |  29 ++++----
 tests/btrfs/285           |   3 +-
 tests/btrfs/296           |   8 +--
 tests/btrfs/304           |   4 +-
 tests/btrfs/305           |   4 +-
 tests/btrfs/306           |   4 +-
 tests/btrfs/307           |   4 +-
 tests/btrfs/308           |   4 +-
 tests/btrfs/311           |   2 +-
 tests/btrfs/313           |   2 +-
 tests/btrfs/314           |   2 +-
 tests/btrfs/315           |   2 +-
 tests/btrfs/329           |   5 +-
 tests/btrfs/334           |   5 +-
 tests/btrfs/342           |   2 +-
 tests/btrfs/352           |   2 +-
 tests/btrfs/361           |  50 +++++++++++++
 tests/btrfs/361.out       |   8 +++
 tests/btrfs/363           |  66 +++++++++++++++++
 tests/btrfs/363.out       |  15 ++++
 tests/btrfs/364           |  44 ++++++++++++
 tests/btrfs/364.out       |   5 ++
 tests/f2fs/025            |   2 +-
 tests/generic/098         |   2 +-
 tests/generic/101         |   2 +-
 tests/generic/805         |   2 +-
 tests/generic/810         |  72 +++++++++++++++++++
 tests/generic/810.out     |   2 +
 tests/generic/811         |  77 ++++++++++++++++++++
 tests/generic/811.out     |  11 +++
 tests/xfs/006             |   4 +-
 tests/xfs/177             |   4 +-
 tests/xfs/264             |  14 ++--
 tests/xfs/619             |   2 +-
 tests/xfs/668             |   6 +-
 tests/xfs/669             |   6 +-
 tests/xfs/670             |   2 +-
 tools/get_maintainer.pl   |   2 +
 62 files changed, 822 insertions(+), 433 deletions(-)
--
Zorro Lang
zlang@kernel.org

--tUHo5gmVAytq
Content-Type: application/pgp-signature; name="signature.asc"
Content-Disposition: inline; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEI6yX1/+Fhk84DbzBlNbPkfr2tMwFAmsWu2cACgkQlNbPkfr2
tMzUFg/5ASnvPdWMod7jdUUwai3gf7GaXPXwer0bX78Kih2MNwtNzrrzudiZBpcz
CljGEXjNOcsLHText4w0ngOn7vamaQ0vLybTqi5QJVL6geXMNd7CkPxXlQbGUjD+
YGD7Obk/jtQ0pNv9Y8tfEH8ObTbZOMQoP4PHjCjMo+uxudj7jiV92proywPMW5CS
jEUOxK8LZIVCyEmLzuiTThHOl/+3JewAdGpiY5AA9Y+t81MccuNB0UJOuT9IcoNB
3NFO0xUtr0kM8EZ44g09sfik+I5ZWhSaVV/M28aVt7BiXwLuNxaO0TkZ35gioruk
Lr0VSRWW7Np8s7haV02IWzj1wwFmqISGAdmm144bvsUUqqvAAWasyvqZnKCTbqyM
g/m+s6xfPRvILy6pnkwnDUe3hpMChm4RNjVNN7q12kpenm30z03aVvsoBDFPRipo
/eb54mIOT1P+BRBEAFp0tl7jrG0BXvoU3lZT+2UTjwAB+E23GMhvJRglg2pMQ19N
HxOVwksrd6Lwhz+jBNFqhuXAFq8cor3ukPuv9IweTkM/8rtWGU5yTjivERlCXUCp
AL3vnjHlLWXVbcpN+nA6+qI9yrGOCuUX3W01scG5P+siB88Vqk1+AWrZ1f7WJ5BZ
c4On7jop5kqM2xk5fO8v73816MctiNXbBfCA++bkKW8quTMSsLc=
=FyMw
-----END PGP SIGNATURE-----

--tUHo5gmVAytq--
