Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798213845;
	b=u6cOwQQ0B3YUjMOXXjuWI8wN06lPk0++h4IX6hvfwj+I5zeuQZnkjvNZar74ygThKWn1
	 985bG8An7fPacH/kd9LOZsokHB+xaeOX6i4GSoasmjTWjv4f82fz5cOT2K9L36Qxd7ZC9
	 cq55+gOYHLMJvFL7GgFtvl170V1tj5xVRsTSM5CQuedylJWk1n8y1nDfDp1/N5WdyiDRa
	 2yXMmgci+hG7Q7Z6qshKd49GbFHvCid5BDaAhSSin5fBpcx9JytoXgIwyPq7TX1kwlBDS
	 Pt6HbOj43jQXzVmny98QZzfYlJMKvAAPij3NXZP/TXzOOgEFh6haNZjn8V5/NwJwVjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798213845;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Subject:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=4Q5yNv6kDXZVqxp3SNBb2LQAULQWL1DPaQDX5bdyEvY=;
	b=ElnTvBCSUOPT1cbuSkLxjHeLvsWdVTJjZcJ6rBPyeAYT69+2j6HKs0vCNYz7LaWsoFyY
	 pM0CH4sj8rMkpr6V2bNHL7XXJVi0Bwug3jkKMWfALOUAmMAXPtRc8lKmFzVMLKO/eWzKR
	 d3fiIivNA35V6Op3b4ciUe3Z2bdkevIgPR/uk/OMbAnq9aIiAAYxTLOKpmiLFI47bMgCa
	 QqCeT77UK9YWFBBbI/QXogHxPHqsng3/4bnJdc77t2hkc9XfbBHUh6cgWFrgini5yTdl0
	 zpJBWQsQUukreXIz9TI0iTk2nPEuqUX3d8vkYVDIUNkIFy32FT12xtuU/jnR48qMLrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNK5NPlV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615D2606A31A
	for <fstests@vger.kernel.org>; Fri, 25 Dec 2026 15:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNK5NPlV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2481F1F000D9
	for <fstests@vger.kernel.org>; Fri, 25 Dec 2026 15:50:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798213844;
	bh=4Q5yNv6kDXZVqxp3SNBb2LQAULQWL1DPaQDX5bdyEvY=;
	h=Date:From:To:Subject;
	b=hNK5NPlVmdNz/tkjE9RBlLJBM7eiYfbuOjH1iiBR3IM7qCvCynI9Pf4NhA0UJO3fd
	 b6Qd0sm9d0x9aYGM0NN9Wv60lvW4sqO7BOPio7IafBR6L/qMd4BDXA7TsXH1Mer+wc
	 4wbIA0PiXN4t0rIBbag8rqQJfgCUJbhP0wjocpt9G5Yhgp0x8NZ+SE6hnxmpOj0W2i
	 KqZd783xtUZaDbI2w/rgVfc+ZQLuaR4YzX4oBdjc9TFWei2a+DaBxXp5TF29sQDeSj
	 OQvfNnheB6DS+QIyE876NpwHPxGOVuUQUcothueewoKGBWf1V3co+muuZUyyu59YjR
	 ZOhAm4CjqVWyA==
Date: Fri, 25 Dec 2026 23:50:40 +0800
Message-ID: <828fe9cb62964a3ba6401413f98475c7@kernel.org>>
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Subject: [ANNOUNCE] fstests: merge v2026.12.07 onto master branch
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
  protocol="application/pgp-signature"; boundary="X4HOQJyIVtMb"
Content-Disposition: inline

--X4HOQJyIVtMb
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

The master branch of the xfstests repository at:

	git://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git

has just been updated to v2026.12.07 version.

Thanks,
Zorro

The new head of the master branch is commit:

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

--X4HOQJyIVtMb
Content-Type: application/pgp-signature; name="signature.asc"
Content-Disposition: inline; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEI6yX1/+Fhk84DbzBlNbPkfr2tMwFAmsukLEACgkQlNbPkfr2
tMz+fA//X2eVMpLYfG5Jo7opMlUtSZc4Druw/wwe9kKqB5+wwXcJPCwCNRzwkCk5
sPi1gqemAodAQfV9os/HTS677mFt2tmg3j0bh8JcTXAmQpKnfxzuOqEfaVJVBBQJ
VQWv9DpA+TB90EHnDMmYGOukTx9W7PjNl+XyiwdsQiUEZ7NzN1kBtSeN/cIgCd9y
GPs/emdnb8ZjUZf2a3ZQ77uMCPMbx3qW9k8Luc+SMEvWFVPBZvNLjGWfhryIgl0e
GRuu6B3527bk7nNw1GdcEsGwb9n29Jp+VQvaH+TgPVVlFUjR7fpUUqLGaQVWvRqm
VMZy+MUiPv/gUTicXxakWLfOao3n7WNaoPsYRiAwSFBu6VnuKUAUmIytVtRnzfpf
S+9uXEyIMNvhNsILrje0uVb/YEqyyTn8kCGjbwQEmAkffOJ0yih2030jNQ1PYGuY
SUfWfurHRU4X9jDpVBSxZpRJnqcph13LTD5S29KpWY2AugdHLBgheFBkmBw85HmI
j/OVEkXWhRzMqOH+OhIsxXmLCSmDvHySq57pqJIXq5ciijwXiqvjQCYoJRL9qEcT
TZFUt1Uw9kVnrtcy64w5FlNXZFgQd+tx81fksSTZP9FUB42IRMgdUixBUImIcnuj
UWmxYrUFwy6Ib0RCDBTKR6zmLKsDk2REyozPmGnHl6JYI+z3PcM=
=crm1
-----END PGP SIGNATURE-----

--X4HOQJyIVtMb--
