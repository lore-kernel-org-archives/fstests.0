Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031298;
	b=XhLq0otyV78dQTf8K/YM3dbE+lh7FPDYjq7Y475gUKbOlX0uT8H+zTG+FcvrugNEpUYk
	 dsOXy7pJ4g0IFdyozEzdh9r3pf0JlDIFX/hEI/re1nOanwApbCF12Qtes1DJsk8VDTKy+
	 ulTsxUfEZSa7cnGHwJYgXmaR0TFLmKx4v2+x3Mgn8UcSzTHyFPMxP8fy3JuwfU2QNQo/c
	 pyZYg/2HrEuFb6OohxeYvrfADw97jnd6gilI8cb38zFLu3kbqidcZDeY+4GpqjlelXw0k
	 x3DkF5in+nut5VYER9U4HqMTOeNrwKnkelIM2EPoeI7XPS4lByo4wKv1Tvz2RRxVDAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031298;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=SH9iMv3iKYKlzYCLEV0kN2nFZAJrqVlzkgH+A1a0VhU=;
	b=zRo9QfnFaAObWBLct6IYLnaP4gPO5AfqSIw5gfyIpK6Y44K7F4uqNnUDQ37ynKbvBJuY
	 aOwaGcwJy8Q1/c58+I+sNS79X9edsUcBySQZReF2qnaxzu4+OX68Q3Wr1B4PlJdLM/1KG
	 AInlrbIsp/j/Sxfd8sfrq5MqSLn35/AQlL0CJn/KJNNpD5rsHnFGen+hw8QwyA44KtWUD
	 OzFNO4Z2BjrOtJHRkMt0dsjZaqSiOeIorlK9STTA8i6yge/hCYWvbuGCNmw+ebKv9ZOhF
	 OC4ZIKclWuvoC00ztO9Zt1K+NktRbf8WMoYBx7l6odHQAPbn4Qfvt7B+v+fBLS/vnAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTSXV4TQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77189606A338;
	Mon, 30 Nov 2026 09:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTSXV4TQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796031297;
	b=dZu8UupfwzFkLgxvnMOn2z6keohIVQWvvriS6YZlce7fPmaEYQDKDifgv0u3GwwGDJmE
	 NOLtQBSECHZe8mri0J3HIoKWAqiqZ20dBb4td5y0wSjhTnL6xWYBPoG6Lh1tjkQPfwlyY
	 mue9L8dlCjpwkjZhwJv/HMrfBH7NpnCNUFumB/OaTs4jc0vI5IZMvgOGE8gXO8DWtuNvK
	 vcyXzjdlqhn/dy8KRcvrbqE4GvlpD6jydxmX9GhT1khegJr6lyADNE84e6JNP/boS+397
	 FSRL3cf+aBcGMzSfGisEEfIaJ+AgFRCUA5O3tPJNuP5ucQrqn8u7lQ0Oyq/kLyTLIGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796031297;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=SH9iMv3iKYKlzYCLEV0kN2nFZAJrqVlzkgH+A1a0VhU=;
	b=QfmJylMLzNfWf1h6ip+WZfmBV73R2KIDt+wvraiYdYoM/mekyjqtTaab2Kr6G3yVK9zm
	 vFaQa0bfcCKz0IoJLvJEVtn2OlPM+2gGhuoDxA+Vae4amymdt4lKrUJIA/L4B8t1YPPph
	 5Gfa/MOG5kUGPD6UpHaLgk59UvFwoeF/iEoGBtN3Upx3gABwe7eh6XIX4DBFzNhUAFFJd
	 34PK7ixEKI01+J2/SqYCoDgJIpVVbvkXFmdIIKHuggMLm6rjd+/cO+VJEqeXRo7ogLXDN
	 YHP6v1s4mrdS/WR6SQgIto6uXHa49Yxzw/ET1keY+7ZJTrDTb97DalBATLUKgjfbd/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 598A21F00897;
	Mon, 30 Nov 2026 09:34:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796031297;
	bh=SH9iMv3iKYKlzYCLEV0kN2nFZAJrqVlzkgH+A1a0VhU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=LTSXV4TQJLRUDCQ47uTD+iLBqUouWMT/CG/IuyxPeqHEYYB6p4jF6S+roe3ybopvy
	 5ZRrkzhBT1gnSpLzEOUsJGdyen7f6NQd8CFfHrxTNEbYPAeIizzDRWvY2boygKSluq
	 42d/bRILd4EH1k3YCKOoU5Wo0TplQkC8IZ8ZcrBVNTWTj3BKRKHCn1558GM5rO/LwT
	 1R9KxaZ3TXHdT6i1wMyadSpzN1GzwSIg1YR85Ifg2Uzt3JxlqjPxwsnLCqbIy1FJcM
	 JnfIus45Oz8q9+7HXGJCxd0h96TFJX3HPnlOgAsqMRej5hNwHr0pnVl8iddRbMIo/Z
	 Nd7eYyj1rqKyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C149A4E788;
	Mon, 30 Nov 2026 09:34:45 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v3 0/4] fstests: ntfs support and three buffered write
 tests
Date: Mon, 30 Nov 2026 10:34:44 +0100
Message-Id: <20261130-ntfs-reproducers-v3-0-11c111ad6b18@proton.me>
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NTQ7CIBAF4Ks0rMXwE2h15T2MCwpTi4nQACWap
 ncX6qYL4/Jl3vtmQRGChYjOzYICZButdyXwQ4P0qNwdsDUlI0aYpJQJ7NIQcYApeDNrCBEbArQ
 n9EQkVajMpgCDfW3k9fbNce4foFN1amO0Mfnw3n5mWnt/+EwxwURr2QrOTUf4pdySd8cnoMpnt
 gfkD4AVoDViUELJrutPe2Bd1w9q2zH+AwEAAA==
X-Change-ID: 20261125-ntfs-reproducers-d0e1b019061a
To: fstests@vger.kernel.org, Zorro Lang <zlang@kernel.org>
Cc: ntfs@lists.linux.dev, Namjae Jeon <linkinjeon@kernel.org>, 
 Hyunchul Lee <hyc.lee@gmail.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4291;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=ZCrxWSsIeZ8DnkhUAr0DJjHZaxFm0Hgh+i7Ah5gUg6c=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmxeZ5Mn1Sd7lwR/e8O4Kt/6qUzL0ROfekwb81odPiicf
 fDye9bVjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAExk/k1GhqZy9wXRyXeE75Wt
 /P065mCK/A6ObQ8sdhzzm1kasCAj1YCR4eWEUMV7PRceR73zNcua9nepRkeeZV9NlMLW4gOtFfY
 nmQE=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

This series lets fstests run on the ntfs driver in fs/ntfs and adds three
generic tests for buffered write bugs found in it.

Patch 1 adds FSTYP=ntfs for the kernel driver. Volumes are made with
mkfs.ntfs and checked with fsck.ntfs from ntfsprogs-plus [1]. Mounts pass
-i, so that mount(8) always uses the kernel driver.

Patches 2-4 add the tests. Each names its fix with _fixed_by_fs_commit;
none of the fixes is merged yet:

- generic/816 checks the size after a buffered write runs out of space.
  Fixed by "ntfs: trim the sizes after a short write" from Zhan Xusheng,
  at v12 now [2].
- generic/817 runs fallocate, punch hole, collapse and insert range after
  a buffered write that faulted. Fixed by patches 7 and 8 of the ntfs
  delalloc series [3].
- generic/818 makes a short copy into a hole over freed blocks and checks
  that no old data shows. Fixed by patch 10 of the same series.

The tests need only xfs_io and one small helper, src/pwrite-short-copy.c.
I ran them on ntfs-next at cluster sizes 512, 4096 and 65536, and with
4096 byte sectors and clusters. All three fail on ntfs-next as it is; with
the delalloc series 817 and 818 pass; with Zhan's patch on top all three
pass. On XFS and ext4 (mounted with buffered_iomap), with 1k and 4k
blocks, all three pass.

[1] https://github.com/ntfsprogs-plus/ntfsprogs-plus
[2] https://lore.kernel.org/r/20261127031053.3695758-1-zhanxusheng1024@gmail.com
[3] https://lore.kernel.org/r/20261124-b4-ntfs-delalloc-fixes-v2-0-f394c800ec03@proton.me

---
Changes in v3:
- generic/818: check discard in the options the scratch filesystem is
  mounted with, as a whole option, so that nodiscard does not skip the
  test and discard turned on by default does (Baolin)
- generic/818: fail when a fill pass ends with an error other than
  ENOSPC or does not run out of space, and when a sync fails (Baolin)
- patches 1-3: add Baolin's Reviewed-by
- Link to v2: https://patch.msgid.link/20261126-ntfs-reproducers-v2-0-7d5fa5a688b9@proton.me

Changes in v2:
- common: pass -i in _mount(), so that it also reaches mounts with
  MOUNT_OPTIONS or TEST_FS_MOUNT_OPTS set (Baolin)
- common: count the size for _scratch_mkfs_sized in sectors of the -s
  size when MKFS_OPTIONS gives one (Baolin)
- generic/816: fail on write errors other than ENOSPC, and report "not
  run" after the checks when the write stored nothing (Baolin); start the
  write one unit before the end of the file, so that XFS and ext4 come up
  short instead of failing with nothing written
- generic/817: add Baolin's Reviewed-by
- generic/818: check the helper's exit status and that the write returns
  between one byte and the readable length; fill the filesystem with data
  first, so that the hole gets blocks that held data; skip with the
  discard mount option and with compression (Baolin)
- all: the added lines pass shellcheck; variables in arguments are
  quoted, and each line that keeps a warning on purpose (MKFS_OPTIONS
  split into words, _scratch_cycle_mount without its optional argument)
  has a disable comment with the reason
- Link to v1: https://patch.msgid.link/20261125-ntfs-reproducers-v1-0-0cc67533d803@proton.me

---
Ernest Borowski (4):
      common: add support for the ntfs driver
      generic: check the size after a buffered write runs out of space
      generic: test fallocate after a buffered write that faulted
      generic: test a short copy into a hole of reused blocks

 .gitignore              |   1 +
 common/config           |   9 ++++
 common/rc               |  52 ++++++++++++++++++++--
 src/Makefile            |   2 +-
 src/pwrite-short-copy.c | 101 ++++++++++++++++++++++++++++++++++++++++++
 tests/generic/816       |  91 ++++++++++++++++++++++++++++++++++++++
 tests/generic/816.out   |   2 +
 tests/generic/817       |  84 +++++++++++++++++++++++++++++++++++
 tests/generic/817.out   |   2 +
 tests/generic/818       | 114 ++++++++++++++++++++++++++++++++++++++++++++++++
 tests/generic/818.out   |   2 +
 11 files changed, 456 insertions(+), 4 deletions(-)
---
base-commit: 71641219a506ac62bfa231592394265ca812670e
change-id: 20261125-ntfs-reproducers-d0e1b019061a

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


