Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797209648;
	b=aRViJLB5SBty9iLOLx1H9U+MbkYE2v/SxaBYCWxdqNIOe2zaCW4YQldxMxRkkIwGFL75
	 J2+AiA2zIR3MJ2SuXfSqBHZJqTauXxTWrkRud6Z4aAYEYUDxklyNCr8MY7Vcsrjqrwz/1
	 BMp1qkcsadXing/nyypLl2DRPaB1cms2BALu5fLEaesVX9sPaZaL9IljAa47y6PHBRPlJ
	 mF4WNe4hNcjjMCOV57XtcaNNXnolVeVhHQGbnL649cXeOMUY1JHjKEBwY+uS7Fmbtc+xv
	 jGLYxSvyTdg12V9X0SLHRKJKQq1oPf0P5yxohaOH8umHruy/XjmrIJr2qTatr01xjzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209648;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bbndzoYIbH+GaE/QImMI1IexqrFvSCMbqHsgHlDqJkY=;
	b=zF5YHIs42rYuIP54U/Q0SgEyLNZBXYBvxy0aGlJWGPYDSGU2htfUhm62+lYSUOBIllBM
	 xikAkZ/G9Fkfcyl/BWtu8LFFgwBAT8xfK+G+CfDAtDDZpncdV8dHNbEbr8JmNy9e5nh8j
	 Rt59IlR0WOVXkJYiozDb8QmiQrONKyVSBsnWCye4FXspluFBxMyW9eH1nWnTYGWLqAsLw
	 HQNDQ0wqu2ycIokjIE7PLVQ5TWgJaTM618Mbt1sXNk3hpnN07nRiGuqrdykKiHxO23ij+
	 L9ViSOJixCKG833kEqBAsdEGZBPXjTViZqr5Nu73IyyIF6i3P/QgToY9NP+RkoP+rBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ki/LA4EU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D83F606A329;
	Mon, 14 Dec 2026 00:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ki/LA4EU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797209647;
	b=i2yH8LJHaVxoHlxem5nVJNBoi+v1rn8C/cViAZ4sTfmNgbhZbd5aSHeloHJJnelWQc8t
	 7+UzA655oSEZTeaDW/G73BY/ccTGUCQerosoNV0LDGngHzXHz9X4TgI9Gn+/3yn1VBM0U
	 su6AWqk23Wx39MkiopZjw9zvzumfzDWmPvq4TZDAYtWMli5rjPa0gxos5mdVGfVSAoQWX
	 Rcfbbk9MgUKApjNVj2Vv4sjjy0NNBAoqh8GLEhXNc5+cme9fWlnBGzNyQcKDfvfYR40sQ
	 qpzwWn4EjKpo9tL5foARdYZRNJUWA/z5pQq2lPRwCjODjh9NfQheEfn9pmoJahkWM7w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797209647;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bbndzoYIbH+GaE/QImMI1IexqrFvSCMbqHsgHlDqJkY=;
	b=SxUwG6GTb67ArKhuhvfyG7cg9N5IA9KIoiXFwnxawdDSsLl2Ps/dA7EswAW+eX94jrVG
	 4Dg/OLaz5Y+/pYAdQEulUJBF8GToihG06yrmyN262qJ6OfPdOZ8s5HaGbCHk5dT9XYnor
	 ZaawpBV74S2oDZmIZ/rrw99u5VnvtzscbDe24pA6os553r0drZ8qBelBgQ5/eswTyR0js
	 egtHaLIqgw5mNO0ANnddH8kAc++F5R9RW5Sz1aLPiNMKO7NCBjgYb8guJtVI89jRjISwS
	 YeKjxyxmiPKV9Cd59SL4GeEVg4nAs5HmTgUZ3kaIAaovF+ar5OI+uk/ys2KwQ5JqfYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 296591F01563;
	Mon, 14 Dec 2026 00:54:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797209647;
	bh=bbndzoYIbH+GaE/QImMI1IexqrFvSCMbqHsgHlDqJkY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ki/LA4EUkiR1Ri1uJV+ZolqvsImPnSZYVl9a3D21pBsPvCQznGf3jJMpOwd55hFeg
	 vkOUPPmsF0oYjOMD9CezIUc1ry/t4dUfREQE0z9CCJkR6efhizpQiwFFtG77OaKvVC
	 8SNvXWLJpQbH6PxNByuq+dq0U87EezQfKhQ//Ic6BzFDNON2U8lwdygSlAsUe6DcgL
	 +e9NA+u71yrVIGqJ3kxRKH2vW32xpQVyvG/8rGs8jKlvNk+RbM/wxhvaI8vK8bIUAz
	 l0OjWit6p7J763+c3eo5LjNvZoFOOUCpO7S0CjKoNR34MyTDpt2HLsBLXycudQ/iZy
	 GnnZead24ugSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD68453811;
	Mon, 14 Dec 2026 00:54:06 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 14 Dec 2026 01:54:06 +0100
Subject: [PATCH 2/2] ceph/006: update the kernel fix commit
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
Message-Id: <20261214-ceph-snapshot-cleanup-v1-2-1fff327629b2@clyso.com>
References: <20261214-ceph-snapshot-cleanup-v1-0-1fff327629b2@clyso.com>
In-Reply-To: <20261214-ceph-snapshot-cleanup-v1-0-1fff327629b2@clyso.com>
To: fstests@vger.kernel.org
Cc: Zorro Lang <zlang@kernel.org>, ceph-devel@vger.kernel.org, 
 ethanwu <ethanwu@synology.com>, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797209644; l=891;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=f+ndFa+LOjA9xSDpbHERKYceoozxmec3Maciv6CfVqE=;
 b=Rckwbw6+QG/s95gRNJl6wNw+eFp4EJWSjGdSKRVHlBZM+rLEPkh3v11HZ3cmcmhJD5uElTjnI
 N90/xPe/RAsCj4xg5EZSM/30YBj0rkC2Q3SG9tLuBEY9vkJZI1gcrrY
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

The kernel fix was merged in v7.0-rc1 as commit f16bd3fa74a2 with a
different subject.  Replace the placeholder with it.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 tests/ceph/006 | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/tests/ceph/006 b/tests/ceph/006
index 35e9123b..982f7e16 100755
--- a/tests/ceph/006
+++ b/tests/ceph/006
@@ -25,9 +25,8 @@ _require_xfs_io_command "fpunch"
 _require_ceph_snapshot
 _exclude_test_mount_option "test_dummy_encryption"
 
-# TODO: commit is not merged yet. Update with final commit SHA once merged.
-_fixed_by_kernel_commit xxxxxxxxxxxx \
-	"ceph: fix snapshot context missing in ceph_zero_partial_object"
+_fixed_by_kernel_commit f16bd3fa74a2 \
+	"ceph: supply snapshot context in ceph_zero_partial_object()"
 
 workdir=$TEST_DIR/test-$seq
 _ceph_remove_snapshot $workdir snap1

-- 
2.53.0


