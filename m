Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797209647;
	b=wqWsPAMeIgBYRs0yH8kGx3sFq/jbxCYzHQ8g7gUvhDWxLXPGOWGdEoyYNTbQ4Kp8pWMI
	 9m0nT58z/h3CDXSlTy2Bw/1x6KV9nGyhcfCORfNQVMLe1hYzVx4oh+pz/ve50ahRlcKCj
	 QG3tcnEtT5XBZ+gb66lNuaz0B6DYTy5yyB/2EZPFiyblaKYq+sV4bqTYGpk/xsnyiY8P9
	 OH31fhcfZIQ3dBwVZQhLC12RCoFTZJRGtmQVCPG+dvN04uL2CO5UvO6A/0SmiMY4e6Anl
	 7OMqm1gNDhkyEXPEsrGLa5bPD1uE7IsbdH2+G3plX0LvGy/EMOiTn9MiF/5ZDRQojCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209647;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f4SmQk1rjq8DFLAq9TbF4P4XVTKc+CxA8xX2z1dWyVI=;
	b=a0V1RVPSZBwehk36pNjCCfvcZr4a51lP/xt+/eDPgNnFToUinIXqsFuio/b7EACOiLNe
	 bhsLU3w4cLMAlW/vbpwi6umtBGzLpJl4TclJo3S1PSAKFHXG1ZHWXtRO+gMTMXLB5U118
	 KlaIYmky7WkgxXt1LedP+RSyU8m63b1iXukoH6pJDsXndlHqVcjF1NXnBwJvcRQLrmC8H
	 x7Vbhg3U59o7dxGD+HF0mVKzernfEErs6q1zmiOFR1perR2TOR+PC7ufi4HoKlHoRMhos
	 Ow1JgoTaQy/mieSlxeN+6vD0jKhVbkeoA4031orvN1j0QWEJGHEJ3dfjw6RkyzjuGqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqul8MZ1;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7463606A327;
	Mon, 14 Dec 2026 00:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqul8MZ1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797209647;
	b=j+/U/FuM+70af+9PeLpIeMuxdky0JBQgeITzr/3FsEeUhQCagKGZjOp+qC9iOtKsSe3l
	 nTfVEmF7kY5JzeN1KLQ9cX+Nmc0MWWROBqacGNwpBgnpblgsJGSzkeln2qAcef8haN+AV
	 TCS25rzLB5BxAehoc92K9Gx2tu8XPC0MjbO39M7i4Epcz/+jkumsqDmwdn7y4DF/WF2ns
	 WoGAqrfOMe0CrHt71/ByENpFMZe5JQW0vYOj2o/pPSuhQ3ddrJHaEoEagTf8D6k3XD8gF
	 TujRNMvlq6DgZW7kVz/XAKk4yV0yT3mJAl7MQM5pW/a1u4LYOh3oPE/01HP8UsCjgIw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797209647;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f4SmQk1rjq8DFLAq9TbF4P4XVTKc+CxA8xX2z1dWyVI=;
	b=d5d0ZmccwtXgXFc3Dj//0gIc1FDKq81xBCl/2pgq20NMe3GhG1FmZhNgcNcB/9xyjXbY
	 lDmP9cTo+fa1AdvIc6LQxkOwaGx+fRTgWsOOFWXbL3DPz7EFWd3cjz/T0IKjg17B8usaI
	 NYi2mokBUdh+c1qLE+WT6wPMlkS3yfqeOy8y7ba+pjCaSteuXqx6dQQK3icXx05ki7lFk
	 /4yBqTtyhxKQ8IW23ILD2ybjEc9OipuMJlUNB7PDVGUbT2skQ9TE3txOOD+SoAdwNHjwU
	 l8hBx66+Gz51pKM+LPsxjUaoS2XoRKzDKytf7dL9DugpKTqAtammeCy5gu2ttgbP++Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EE9621F01565;
	Mon, 14 Dec 2026 00:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797209647;
	bh=f4SmQk1rjq8DFLAq9TbF4P4XVTKc+CxA8xX2z1dWyVI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cqul8MZ1inbNva1NK+95gvApd50Jwmhq0f5lXCAGSDcORofNCP6joi6iCw/8RHyiR
	 FYKxUYoytoPD8qeJYNGP0E9k18tYs2FuZIRcQo3X7uHPmcU3iLhrhgQsrM0Elo+7kf
	 JWKnU4gPtgB3as2H+L0HuQATEhGk46QjGaQsAJgW9Ps/VrWkVvLB2uhqZKmv6K8C2+
	 84dVdCrUfCsPJFwmJmZixDp5O00wCMl80Ub96CZ7eeQVqqFbZYij7RodbILlPAWZUe
	 1G43YcVN3K3egvbZm599OSHLwbkCxz1JMDdCT2+rFMhk2DxIukcjMndM5AG3D8aKD/
	 nBLDJ8CK5KSqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7D4BF5380A;
	Mon, 14 Dec 2026 00:54:06 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 14 Dec 2026 01:54:05 +0100
Subject: [PATCH 1/2] common/ceph: don't fail _ceph_remove_snapshot on a
 missing directory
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
Message-Id: <20261214-ceph-snapshot-cleanup-v1-1-1fff327629b2@clyso.com>
References: <20261214-ceph-snapshot-cleanup-v1-0-1fff327629b2@clyso.com>
In-Reply-To: <20261214-ceph-snapshot-cleanup-v1-0-1fff327629b2@clyso.com>
To: fstests@vger.kernel.org
Cc: Zorro Lang <zlang@kernel.org>, ceph-devel@vger.kernel.org, 
 ethanwu <ethanwu@synology.com>, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797209644; l=1011;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=Udy8t2SGSxrZC+zp18CZO2rHTf4Li3ppM824uurFCHE=;
 b=xYGYFG/9IhQwTGd/5e+etZwgmIfBuvcERZN2Isc6H65OOJnFImd1xb0x4MyCkByoggspnquwk
 35zYXDbK/WSDiyn+UyxzMwbEyxWWt92L0xJu1W27tfVm2yFvxcBvViR
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

ceph/006 removes a leftover snapshot from a previous run before it
creates its work directory.  On the first run that directory does not
exist yet, so the df call in _ceph_remove_snapshot prints

  df: /mnt/xfs-test/test-006: No such file or directory

to stderr, and the test fails with an output mismatch although the
snapshot data is fine.

There can be no snapshot under a directory that does not exist, so
return early in that case.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 common/ceph | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/common/ceph b/common/ceph
index ff707bb0..79bcde73 100644
--- a/common/ceph
+++ b/common/ceph
@@ -98,6 +98,9 @@ _ceph_remove_snapshot()
 		return 1
 	fi
 
+	# Nothing to remove if the directory does not exist (yet)
+	[ -d "$dir_path" ] || return 0
+
 	# Find the mount point for this directory
 	mnt_point=$(df -P "$dir_path" | tail -1 | awk '{print $NF}')
 	snapdirname=$(_ceph_get_snapdirname "$mnt_point")

-- 
2.53.0


