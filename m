Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650954;
	b=kPQHDsgqyJadZvIYyLGJFtQVsv2y60vcToub+JhzDvZ6WgJzPYGVS6Cvg0VoewO+qiCm
	 8rtCGJb2H35t+/kclOQofUVI4kUuGtZXvYj4LLUtvmhTkgfKNnGIanAQOcAXdaNm7MZ7Z
	 zsLFpFKMefw8OFhRWkTrq4wZiLjKXYh8yj3Miq0OA71DCP27al04A5aWOyrOiN0mmxnCQ
	 FhBGUomDRZ+cEtW8l5JEw7Dz5b3tDI8DwDrpnDiB2buf+Gx9slmSuIu/7cSEdCviH1aDM
	 7/XFP1CW1rJR/qUBe0mepfspoOxhdl23Fo1HdLwRR35d+61p1htoWNQct6DD2f1pIDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650954;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6jR9rU5dk08xWoPG7mic05T52Y8cqbgZlAPzmZDZ2H8=;
	b=qmgeFDlnMmRYzBBP1foNJM8v/9hzr9nKPdEnSnj4KoTJ2onW7ufK5knNfRUGdO6xfkLF
	 QcPC5ZHCGSU7ihFCST0KzvOnsE0twyshyp5k/l5sFwO1wK5UOU/KkLMGnLk+YJ3MZoTKS
	 ZT5tIVqsx9/7hmZgDArIrqz40AHBEg2g3icm1yqxLlxlEl7rrcX009JV0UJR/YmKt3mUD
	 xsRiVXZ+hj3JVPrk6H62vhQH8vXRSPOmoLElRi9gVbPlLs7JcLyRHesagpukgM3m6yCRv
	 LhkAE1Hpl6DZH5z/VeneUMlK6Bnf1q8AOGWChYKDwXMiHbsRJyOuBSRelRG3GizHGVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZqLsrRuI;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Qf91vfhN;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A190B606A690
	for <fstests@vger.kernel.org>; Mon,  7 Dec 2026 13:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A190B606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZqLsrRuI;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Qf91vfhN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796650952;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=6jR9rU5dk08xWoPG7mic05T52Y8cqbgZlAPzmZDZ2H8=;
	b=ZqLsrRuIgY9Zeep5YVVJ6euFxu64K9padfrovrVzZ9Qp9fhF5s8Clz4ZljSJkMrgofrDRL
	Plx1FF+rfOjZ1lphKpRsgBa3ZFDjGRDXZyiJQGmDwtFZEMwzYe4DKIdSMSNEIXPEzSRN6B
	rrhsxJBtClAGZbw7ThEb/v3UM0+Xzow=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-513--QZxWaGkOkSHx6lNb9OZTA-1; Mon, 7 Dec 2026 13:42:29 +0000
X-MC-Unique: -QZxWaGkOkSHx6lNb9OZTA-1
X-Mimecast-MFC-AGG-ID: -QZxWaGkOkSHx6lNb9OZTA_1796650948
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4a589b28bddso2104063f8f.0
        for <fstests@vger.kernel.org>; Mon, 07 Dec 2026 05:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796650948; x=1797255748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6jR9rU5dk08xWoPG7mic05T52Y8cqbgZlAPzmZDZ2H8=;
        b=Qf91vfhNpIMmVFTwcDkoh+mMQ5tEEaPSuLLjpMOgzMbl230u0LjpllG0Z8fUpJRIxx
         CKgaTj/GT9LhVp8DNWYFHrdXU5u57nCG6NvPQWa9zHXDF38isL4Qo/G1I4El11y7XJyX
         IPi+4I41lSx5Nm1o3syaSYetGDytw6GH5PXZQJNJK80Ib5+WnGoVNvqBSQ9hId2c3KJ9
         ugIK1n9j9G7wLd+5JgEKkFNla+Qqyobxlvp3QHFLNC+d3BwoRmhzbmSGXfj0SYTmmMDb
         7eBHM9TY0QRKHR2vqlG2/WYlN6MGQVNOomkOIztLrv1xHhnskb7eKPFId2kMKY2NcVxX
         UDow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650948; x=1797255748;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6jR9rU5dk08xWoPG7mic05T52Y8cqbgZlAPzmZDZ2H8=;
        b=CzB9UP5CsQMEaGKn9/lYXUhJ9aB6/01GQ8/zK1BShbxEQemE9uLCtsrRXp1OzZ9B/a
         zX59UaFpQebJeJd0geXQBYtCS2CUqL0a9blCVPHrSgajYcl9EQn82e38kvF50ESUwhSA
         aCuBgwJEIw1WFHf8VctbGfN1MiCY2hmV72is0eCW0Fk9WZOJOTRP3fbYDEaWm561f7mU
         Y/cJlDYrNR2JQN9XvGqGDE+udQLTuqTdXiQ78pCdxD+lqTg78HMlpPwp3+/2Svqqo4AY
         bHJoyWLOMs2BG6u6fEmTiOqKb2BV8bQJ1Nwed5mcdKqoOx+/M+rv6izJqls/Yl64juPE
         0cCw==
X-Gm-Message-State: AB4q+uGt15rOLcUW9W06J3MRm+zvoTHb1EKspBhbLsDvIfcugSVEEJBb
	4LNXWwZ/iKgPULlxLrDNOg1yLxNsfXUxUBle9klfKrj6M5319cYLJb7lnz9+PB8R4F/Cv5VIolJ
	QrOVqSK0tnDjBxaO49Ebpd8pjyK2sbrGOIZOwDhljKSCDTshaYpYWCM6ykFV8M6IVLmw=
X-Gm-Gg: AZFdTZfCrHnIreEfX23/11xBwrSJKO2b4Ij+mzwgMO0mqmJAwN/gxh6PooXe6msWDsx
	wKA6assB1xtPLwQhlLtIKkCUNs97LR4af2mU8Ooqlo4BjKneymF5tQcz9fmgInQUxENNJVvTThH
	SeYVbos+SWjHzwHrmphnFAxbpfo0yJl6gASRe0BGJaDnBEjlUtrM4uG27jiuKflWnz+sSK4we4N
	6Ev6h/+iwYaVYrfESnjFkXK86XP9/bJjROfsJTFj7adObhEMXYepf2iJLoXV7nbcwFlU1TDpwy7
	PuBC6RN4L3JX3s5hBa2Bk/1romRGTVFrd72du1MjU12up7D3qNZ36mhCPZ3lVCW63JHGCZMZ33F
	aY0pvnaqEG8wnOvxS/jUGanknRmxT4zniKdB5q92waE+IwdpumtcIwIbB+l8oiyVs
X-Received: by 2002:a05:6000:2c04:b0:498:1a65:50ce with SMTP id ffacd0b85a97d-4d1ea4b377emr21649053f8f.22.1796650948208;
        Mon, 07 Dec 2026 05:42:28 -0800 (PST)
X-Received: by 2002:a05:6000:2c04:b0:498:1a65:50ce with SMTP id ffacd0b85a97d-4d1ea4b377emr21648993f8f.22.1796650947759;
        Mon, 07 Dec 2026 05:42:27 -0800 (PST)
Received: from trufa.redhat.corp (mx0.herbolt.com. [5.59.97.199])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d87sm23383018f8f.40.2026.12.07.05.42.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:42:27 -0800 (PST)
From: Lukas Herbolt <lherbolt@redhat.com>
To: zlang@kernel.org
Cc: fstests@vger.kernel.org
Subject: [PATCH] common/quota, generic/234: filter unrelated setquota errors about /run/user mounts
Date: Mon,  7 Dec 2026 14:42:01 +0100
Message-ID: <20261207134201.2986157-1-lherbolt@redhat.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When generic/234 runs setquota against $SCRATCH_MNT, setquota may
iterate over unrelated mounted filesystems and emit errors for
mountpoints that do not support quotas:

  setquota: Unable to get a filedescriptor from mountpoint: /run/user/<uid> ..

These errors are emitted on stderr regardless of the filesystem
setquota was actually invoked on, and they cause spurious failures
(and golden output mismatches) in generic/234.

This is typically observed when generic/234 runs right after
generic/233: the earlier test leaves the system in a state where
setquota's scan of other mountpoints (notably the per-user
/run/user/<uid> tmpfs mounts managed by systemd-logind) starts
tripping over quota-unsupported filesystems, so the noise shows up
in 234's output.

Add a _filter_setquota_err() helper to common/quota that drops these
unrelated setquota complaints, and pipe all setquota invocations in
generic/234 through it. The quota operations on $SCRATCH_MNT itself
are unaffected; only the noise from unrelated mountpoints is
filtered.

Signed-off-by: Lukas Herbolt <lherbolt@redhat.com>
---
 common/quota      | 8 ++++++++
 tests/generic/234 | 6 +++---
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/common/quota b/common/quota
index 5d351fdf5bec..773aad9a9e1c 100644
--- a/common/quota
+++ b/common/quota
@@ -175,6 +175,14 @@ _scratch_enable_pquota()
 	esac
 }
 
+_filter_setquota_err()
+{
+	# setquota iterates over all mounted filesystems and complains
+	# about unrelated ones (e.g. /run/user/<uid>) that don't support
+	# quotas. Filter those out.
+	sed -e "/setquota: Unable to get a filedescriptor from mountpoint: \/run\/user\//d"
+}
+
 _require_setquota_project()
 {
 	setquota --help 2>&1 | \
diff --git a/tests/generic/234 b/tests/generic/234
index 4b25fc6507cc..1f04c772dc29 100755
--- a/tests/generic/234
+++ b/tests/generic/234
@@ -36,7 +36,7 @@ test_setting()
 				type='g'
 			fi
 			if [ $OP -eq 10 ]; then
-				setquota -t -$type $j $j $SCRATCH_MNT
+				setquota -t -$type $j $j $SCRATCH_MNT 2>&1 | _filter_setquota_err
 			elif [ $OP -lt 5 ]; then
 				ID=$((($RANDOM*32768+$RANDOM)%$idmod))
 				if [ $UG -eq 1 ]; then
@@ -46,14 +46,14 @@ test_setting()
 					SETGIDS[$SETGCOUNT]=$ID
 					SETGCOUNT=$(($SETGCOUNT+1))
 				fi
-				setquota -$type $ID $j $j $j $j $SCRATCH_MNT
+				setquota -$type $ID $j $j $j $j $SCRATCH_MNT 2>&1 | _filter_setquota_err
 			else
 				if [ $UG -eq 1 ]; then
 					ID=${SETUIDS[$(($RANDOM%$SETUCOUNT))]}
 				else
 					ID=${SETGIDS[$(($RANDOM%$SETGCOUNT))]}
 				fi
-				setquota -$type $ID 0 0 0 0 $SCRATCH_MNT
+				setquota -$type $ID 0 0 0 0 $SCRATCH_MNT 2>&1 | _filter_setquota_err
 			fi
 		done )&
 	done
-- 
2.56.0

