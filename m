Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653961;
	b=Na76ugGQDjKBVp4PJ2BZSYO+d2Cyfg8xR0FOXYj6DvehcPRKBcdz6tmv9hJ5tX4sK61t
	 GB0M1RONwdbraFZEXXx+vtvzHxMSzLkOjBCSkvOjVY3+mGZVXviZefqLNlmzpxHg/Uv1g
	 thzEyvyQKoeui0Busqh1TTitX7U5L3joH1aQdwOrXLqIlvgV+SQUVzdHgl8e435OoxMk3
	 vRiM1ottgxr/N5JkuK7kvdGZ7yTqyPcPz+hyj8S1+AOE+Kr+LQOgwKFgTLrnIyJPkrkpP
	 ZySiTx8k4+WiGwBhDWp6b5RpN/5rohaFDA2wNmnRz61zSuodYTu7+im6HfB99LvORvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653961;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Subject:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=sTxxze2nSxBErtMEAbQjl/BPt4CQaFvGec0gSDEW2nM=;
	b=diSqZtFJHKVXW6U7/5rmXzIDTB+2+Y0/mnw6TrgXKGvXTd2Y3V4/o8AIUEF47gXKBU3w
	 9BZThive5UTE3FWnvbi1iQhoi0SjKW3jFr1yTlH/iUXwPU7c62DOheS5wvo4Jkse/fAsq
	 SXOO/vn6/6KLDlTZ+BDtj0922zbIYZ4X3W0Pnr32l1T+dQRmtj/ZjfWT01801Ct3gdLpg
	 GwKUfjc9qZl9OzZC1X+OJN/nPbk/ytphKtR0cz3YxcSQr50nSklDRbjYILW+U9dUE0ss2
	 yJMJjgWXNDUlaALEtZULsFRDh01g2LLcOeF17jokCkCoqgaBbajT80/QCp7hQxDCdkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FrjBYUAo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87956606A326
	for <fstests@vger.kernel.org>; Mon,  7 Dec 2026 14:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FrjBYUAo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75C111F00A1D
	for <fstests@vger.kernel.org>; Mon,  7 Dec 2026 14:32:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653961;
	bh=sTxxze2nSxBErtMEAbQjl/BPt4CQaFvGec0gSDEW2nM=;
	h=Date:From:To:Subject;
	b=FrjBYUAoRBeR6h21IAxHXnyaFFi8QSP8CVXzWEVQuN2e7MAnXBG2/UiQFKAUD8HDd
	 yMhnU9X2XGKAzhq827aTE7Or3p1evVHD12lzpAJMjZwBNQouPbWfCx2HMpGWwHI776
	 z+fAQTJoBph3qZhEPXEnwfnsA2pbt1bsjGlYg+a7fFstDwMVoALD/ebEl9hJ2Dw3ev
	 asPp89hZ8A6DFJ1VQ3VvqcSg5XH/E9g+AlXuX76BKk1VmfNg23Pr2RXBwXp3/CizUH
	 9zQG++3Z+rkPGWxEaC/okWFUkgk4pW3hIIuUQYTNDHgqckGEOCY2jGrfXzHmUK8pFk
	 gmJSKQQHZv8DA==
Date: Mon, 07 Dec 2026 22:32:37 +0800
Message-ID: <f0bce4fbb3b3906edd8835a7e6ff179e@kernel.org>>
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Subject: [ANNOUNCE] fstests: for-next branch updated to v2026.12.07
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
  protocol="application/pgp-signature"; boundary="tvY1fj9GKdRn"
Content-Disposition: inline

--tvY1fj9GKdRn
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

The for-next branch of the xfstests repository at:

	git://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git

has just been updated and tagged as v2026.12.07 release.

Release Notes:
This release mainly introduces new test cases (11 in total), including:
     btrfs/362,
     ext4/309,
     generic/812~815,
     overlay/013, overlay/090~091,
     xfs/682~683.

More details and updates please refer to below commits, thanks for
all these contributions.

Thanks,
Zorro

The new head of the for-next branch is commit:

51346b3cce8c btrfs: test an incremental send scenario with hole punching

New commits:

Amir Goldstein (1):
      [9268c3c869d3] common/overlay: fix _check_overlay_feature for default-on param-less options

Andrey Albershteyn (1):
      [e7970a7da5d2] xfs: add tests using xfs_admin to the admin group

Avinesh Kumar (1):
      [a9493111e5b4] xfs/654: don't complain if the healthmon xfs_io already exited

Daejun Park (5):
      [65478b0af491] xfs: test that swapext waits for in-flight direct I/O
      [de86ae74d69d] src/t_dir_offset2: do not check d_ino of a stale first entry
      [78fc19eb4779] overlay: test d_ino of hard links in an impure dir
      [d99f49c91afb] xfs/438: retry failed metadata writes again
      [e41d3aa14088] xfs/438: fail metadata writes with the buf_ioerror error tag

Filipe Manana (1):
      [51346b3cce8c] btrfs: test an incremental send scenario with hole punching

Giuseppe Scrivano (2):
      [7a38c0ccaea5] overlay: add a test for redirect_dir=followdata
      [36fbf4abaf1f] overlay: accept EIO for metacopy files with missing lazy data

Hengyu Liang (1):
      [2978c5bef7d8] xfs: test that statfs does not report negative free blocks

Hungyu Lin (2):
      [6c318c74a9bb] generic: test overlayfs casefold flag changes
      [21e23cdc8205] generic: test whiteouts on casefolded overlay layers

Johannes Thumshirn (1):
      [797ca4a9a76c] generic: test that fsync on zoned doesn't fail with -EAGAIN

Josef Bacik (1):
      [d713c0cef1e3] overlay: test that syncfs and unmount persist all changes

Sahaj Chaudhari (1):
      [dcf24c4a49a2] ext4: test reserved GID block allocation

koraynilay (1):
      [32ca1b0b0193] generic: add test for garbled stat output from negative nanoseconds


Code Diffstat:

 common/overlay        |  37 +++++----
 src/t_dir_offset2.c   |  15 +++-
 tests/btrfs/362       |  84 +++++++++++++++++++++
 tests/btrfs/362.out   |   7 ++
 tests/ext4/309        |  75 +++++++++++++++++++
 tests/ext4/309.out    |   2 +
 tests/generic/812     | 147 ++++++++++++++++++++++++++++++++++++
 tests/generic/812.out |   3 +
 tests/generic/813     | 148 ++++++++++++++++++++++++++++++++++++
 tests/generic/813.out |   2 +
 tests/generic/814     |  92 +++++++++++++++++++++++
 tests/generic/814.out |   2 +
 tests/generic/815     |  46 ++++++++++++
 tests/generic/815.out |   3 +
 tests/overlay/013     |  58 ++++++++++++++
 tests/overlay/013.out |   2 +
 tests/overlay/079     |   6 +-
 tests/overlay/085     |   6 +-
 tests/overlay/088     |   6 +-
 tests/overlay/090     | 151 +++++++++++++++++++++++++++++++++++++
 tests/overlay/090.out |  50 +++++++++++++
 tests/overlay/091     | 204 ++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/overlay/091.out |   9 +++
 tests/xfs/158         |   2 +-
 tests/xfs/160         |   2 +-
 tests/xfs/161         |   2 +-
 tests/xfs/287         |   2 +-
 tests/xfs/438         |  90 ++++++----------------
 tests/xfs/548         |   2 +-
 tests/xfs/612         |   2 +-
 tests/xfs/654         |   2 +-
 tests/xfs/682         | 139 ++++++++++++++++++++++++++++++++++
 tests/xfs/682.out     |   2 +
 tests/xfs/683         |  57 ++++++++++++++
 tests/xfs/683.out     |   2 +
 35 files changed, 1363 insertions(+), 96 deletions(-)
--
Zorro Lang
zlang@kernel.org

--tvY1fj9GKdRn
Content-Type: application/pgp-signature; name="signature.asc"
Content-Disposition: inline; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEI6yX1/+Fhk84DbzBlNbPkfr2tMwFAmsWw2oACgkQlNbPkfr2
tMyH2hAAtV/YRtJRa5iwOerwtiv1tVp8gJ1dLRk/4Euf0S/ix9vnbSaQpwTRCjTH
YYaWvWVD1E3ZAytypiM4ShnX29vS/VoCLLkjCdJ/Yr2ZR7tPKw+YsuQgYYpdqbN1
zDMJSJu+xWdWtTl5lwuNeSbIRON7yVfopOCXQktb11OVp/0nGzJ37RPAtlDbYUS0
bivhHWeuxnHhDq97ifclw4pBrGemXuQMZiteQIvH1ZPDk9Dzrp12/2NHZ8Hf124U
CdbjLWH+hSwPotj5fPJ0EBAb8nfSQx1Q+wXhCiQqKW76jwcPavGzlwDBH9ZgklHm
H4Djw/FzZIpQz8KpRySCcmwKbScIMd62LMcFjfcfZQGduzmyb7hQHc18IlNmTuxA
mYEuD17T/URrU0PKqy41dP39TPo/U1EG+4VIbxTnPLp2OER3gfAfit8GtcOHHEru
WssKUNpr4oWzkDs9QJ0i9b3Rs+xGZrQy7Mc73DKynVEaDIfrKDBYBa2BYYrfG3Or
lb5puWSC+NgxMPjkVEyM4A1gTe62SpErJEFaqsfmhC3u6D9njyl2vUuE+R4qGUpN
lU9MutcuMtC5fxVXBmJb8u7+A6szZcZc0tFsBNKmIC9tdm+rMsUDRqTlPkybGXw0
RAFWipLOv79QvpUB+r4F7YuW6E3g3RgeVBdcp2mH/EK1iMlVv5o=
=yjYM
-----END PGP SIGNATURE-----

--tvY1fj9GKdRn--
