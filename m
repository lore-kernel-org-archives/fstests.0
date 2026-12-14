Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797209647;
	b=3RBVTeKd41Nzm17x/xoRausqnEdoSbtnWmf62YhWHQu5M33/fSj9VqKU+EOuLX5oVhdt
	 eRPvV7YkjFpn2kcptXkps4MKMT0+2PMlgwYs4veJuhzU7ex+HnRAh0EgziLw6IfjD2mSE
	 j/aNTx2y85MvDUZabt/tK3zkS0moPNAWwvOKCSDAoD+HzWhEQRFt9flvi5Xaeqiya7Mhz
	 +46ojqqEoCs9c3slJbh98m32/SgZki8cqEHOE9Azvaanoh73+h9s5bsxwesknPoIRzz/i
	 rpraPNrTmtflr5Xez0MgPR9Z6W3PqLpRimD323w6of3lWhCbMSONaCYlQbFkr5Z7qow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209647;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Yyf/sqznQ6wxxSi2eaNalIUPbkHtbmHTXFzOOOsDvOw=;
	b=fqmvTOn1hjKLskK7hF6MAu34nH3YLasiVVOAiND0qGSzLBMo6A7aeYcu+vxHNkpvfcvo
	 sxAppIG9vorlyk/KVL9s8FJzqHMdz7yECvzDXtNUCk7I05nW2tLNKYdPnQJQvlUrP1NkQ
	 /YLdSrirq3wxlhoKc7u/H3Fv3cxb90OX5H/VmdgrK8RCeIbS8cZmu0Bvy4gGSCr9GQWg9
	 eDhltrjA1bjaaecXr2qhSbLBH5C9+df0gdyUTotWRKvVCoVBE1VOlnuwnuvJcRnrB8xFr
	 atHcmkC3qdW098HAq+8RzGHq0Pcm8K8SR62lT2BkRxbeJun7YaYCCcqHdsrLrG8C8zQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsp6XzKx;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73E5606A31D;
	Mon, 14 Dec 2026 00:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsp6XzKx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797209647;
	b=a5jYzf21MppHJSUe052I/Fcjn63Sq0VuIcG1LouPhn96Fu/CvrvJG+Ba0sVW8qbJiD1o
	 jGfSn0jifQgwivG1WpzDp2NIO8VNFz7lOnxzDWpDodeaN6emFwTRIcqO2i1EBg3pZBWaV
	 xVnHzKv14dhddtu1B/UMC5omdCn27GuY7nDZWwI0UlwoZ3BmzrJvhAD1xHIcvzv/oDU9n
	 P7JLmjcaauD7KFSpNB3Y2QjOiPItzLFHml3Q/c9aH/7qEbwj77vGXxl++hzMeJjduCscv
	 /Y74ZwV3gVRIRL/EUJJlpF8E1P9c4e1+pifW8ErJZgYR0ueQoSXebYqmsBmgViJTUNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797209647;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Yyf/sqznQ6wxxSi2eaNalIUPbkHtbmHTXFzOOOsDvOw=;
	b=AHsrEo0T3vAOlVwQIcJJjrV/B+rApjtJ54Cvq4ohnXxeBQaL4ScgmdKKbHQuoW62bABa
	 bAmAqWsdZH5yuKNBydOIttimHsgA6TybH5dsJnQJH1XkIN791zzdEvLTkY/M4+hV1/ff9
	 m6q+vxLI1Q4Mi9QnZOWrDNPXPluxOcNPDVndDbMzU0YrjbDvikwfO9qzSlNQLjtjDwyrf
	 PKM1axvbYdnH494+hSa90lwA6mwuQAudk7MjWBmEIJdC6eXrsIRDJdoDCv+2Lj/uKalGh
	 LjGOHBx151YwV75ghC8ynqs+l4mFpUsG+sEUINdqzvm/yGNZWiX423//CDp8TvWt4yA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D69731F00936;
	Mon, 14 Dec 2026 00:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797209647;
	bh=Yyf/sqznQ6wxxSi2eaNalIUPbkHtbmHTXFzOOOsDvOw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=gsp6XzKx4Ze6CM1dPOXLiOepmhPte96rQSPfPynLoUZLYD/1AOA+ucNJspTbwzDQD
	 zdeLknmQUNQLItyVq99S5m1LaM1RGoAW+uQuoxhZMt1T2/j9UFEvJjUdzK3ZauWS4w
	 bgm07/K/cNVzJzw/U7JSMl9RwjuydE/fRRNjIkSSb3iXXnG+8HBP86JxCg8JGMDjAT
	 oU4CQHoJGCcyYRVpg9MfA/VzwxpJ4izgieQuSVwzaF4gGGzWu2r82u1JiMupfAW23U
	 T6ODgYbqptoIlDRGwq4xPTAflRtHn5iAsTLRkUYWWJfUGZ1dm4jWYNJXVvJ5xB24bu
	 3nnypKk7vP/pw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 44512537EF;
	Mon, 14 Dec 2026 00:54:06 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH 0/2] ceph: fix a spurious ceph/006 failure
Date: Mon, 14 Dec 2026 01:54:04 +0100
Message-Id: <20261214-ceph-snapshot-cleanup-v1-0-1fff327629b2@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTsJLYroVQiLMg50jClNBwgJ4
 e5WWb7F/zsoJ2GFZ7FD4lVUppBhLgWQd2FklFc22NLWxporEkePGlxUP81IH3ZhiXh72OruGqK
 mGiC3MfEg2//bdqd16d9M828Gx/EFS5jonXkAAAA=
X-Change-ID: 20261214-ceph-snapshot-cleanup-59237a8cc83f
To: fstests@vger.kernel.org
Cc: Zorro Lang <zlang@kernel.org>, ceph-devel@vger.kernel.org, 
 ethanwu <ethanwu@synology.com>, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797209644; l=1272;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=y5d9kheG/SRG52Q3he6Aj93i+U9VWyCUQT7ueUPZT34=;
 b=E13XiOC4QH6GQglUj+EfjJflO9EbPOlxBzUWorHot+M6xjOtKS2fGJ3A8vp3g+IIWOM6yvLc4
 1X+MC8OW0PaCL1y2uWwaMyxZXeAvltbAUw2MX9aBQ9Da2Tzx6Woszqy
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

ceph/006 fails on the first run against a fresh TEST_DIR:

  -Silence is golden
  +df: /mnt/xfs-test/test-006: No such file or directory
  +Silence is golden

The test removes a leftover snapshot from a previous run before it
creates its work directory, and _ceph_remove_snapshot calls df on that
directory even when it does not exist.  The snapshot data itself is
fine; a second run passes because the directory is then left behind.

Patch 1 makes _ceph_remove_snapshot return early when the directory is
missing.  Patch 2 replaces the placeholder kernel commit in ceph/006
with the merged fix.

Tested with a v7.4-rc2 kernel client against a vstart cluster: before,
ceph/006 fails on the first run and passes on the second; after, both
runs pass, and so does the rest of the ceph group.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Xiubo Li (2):
      common/ceph: don't fail _ceph_remove_snapshot on a missing directory
      ceph/006: update the kernel fix commit

 common/ceph    | 3 +++
 tests/ceph/006 | 5 ++---
 2 files changed, 5 insertions(+), 3 deletions(-)
---
base-commit: 51346b3cce8c5a8b60b1ad890fa8773b558d0369
change-id: 20261214-ceph-snapshot-cleanup-59237a8cc83f

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


