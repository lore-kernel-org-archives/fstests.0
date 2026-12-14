Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287534;
	b=S+had1g069/khWI6hqQElFeBSpYIbn815Te0i5Zyx36eaUOqBn0874VODOCuiz0kV/cI
	 SPAd2VAjRWS6bGX/Ef1sjnvlfZCDq0u6/XXjZnxGdS5YoZ42084AQpcUiO6qCmaNVfooO
	 9OWUNT43oUObDKhQMYTDXS5FD1ee9QdCwxOH3KHV625TErlGpUEHW+Kih0ikk9aG0tKqP
	 Of64VaYO3hFzPsoQkfFMuHNH1HQMw+oti3OfUQjRpwQAzwTJ4p1xFSF72KcbfxJpYOTO/
	 GCBoqJ8Ug6WVQRwmjmLXU1oa2GzwrnP7OZRHV82GjclAAgFa8KhVX2yYYtlvzlRRhQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SC++yCA8eOA1/xXHFGAsoN9q3XLoA2Zl43ikGxT2n2Q=;
	b=fHo+ETVklI+6/UnbnnD8EYa7LCCxX57cyyO0Jm78iZmq/o+rUVz+7xUx5NODlV2A3Zzz
	 h+uvLKiqLG0FbxuOLgoYTLyR+f6oDiPSNMh0nThtnb8tdeh/vWbI1iZsLCovmC55YAjN7
	 XGPLjtuc9GzO3eO0urAIQuzeWNn10zV1gcoHf9QjPZHQ5+rRkMqptz/NiDu8d9UgvBfqq
	 CBIHRYCoDIEobBaHOSQ1//srnJiIwuIcMXm/OJP0di369ebEBZ7xNPj5OwaYZAy9xuaSC
	 fRw3qJF/6SAonfIrrUaxsKK7Xizv+yQp1NcSE0z/TjwZMzudIcQ/Yln+jjaCcAxJRHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AJzsX7su;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336B7606A31D
	for <fstests@vger.kernel.org>; Mon, 14 Dec 2026 22:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 336B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AJzsX7su
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491846221ffso63335f8f.3
        for <fstests@vger.kernel.org>; Mon, 14 Dec 2026 14:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797287532; x=1797892332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SC++yCA8eOA1/xXHFGAsoN9q3XLoA2Zl43ikGxT2n2Q=;
        b=AJzsX7suO1egOVB4Ytf6lmqBTdSmMix58nKQ6VQ0dJ5XkReIK39T/1rZlYre9XaSvv
         Xjr+MNkW83+UWkEXo+f/n6q0crivu2HGNZmbf04wVS96CNuBbdFMc3neYw/m5VJ8AGYZ
         PyAumrkRwfLYVzEtpx0afc8B22M42sTmygnzvp3+QeCKtmdUmrx/uffVHM0YIT4qOTqi
         ce5Nx+aa/M5TDIs0177NmG2+SeCHyZwCxi/8AAqfs4EihX12JmUEmLC/ZnI3CUeQ1Cfd
         EQtjbSWSJfbA4QwyXwine6FfzxtFphmrr1IMXLRn9DZfbPVY5JBl4elvJaDmQr3MCdUI
         Xe7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287532; x=1797892332;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SC++yCA8eOA1/xXHFGAsoN9q3XLoA2Zl43ikGxT2n2Q=;
        b=WzVLQU+KCdy6oYpLrrrkRTQ/fPaPHP0CEpE7L2S4sdGPAJdNlneiSd6jLYZMb3r2tC
         NjdlYUKh8UUMdLIsbWDnsJIRCwHbgoHUv973Z23/kqRXA1yOjeODksdifmANypBX0gz5
         gOd1g+wiu08MRiy+q6PGoMJubzUtkipjf7UryeYYXBQgb6qiX0/twYuQu+W47OvjSNFQ
         Z16b6C7MNHaZtvieIRFt1CtswugWy5hTLcxGmFhW52/91fx5auGhsU7KHqlcTabK1ZTh
         fBC+RCSWrzwyleF+he9zEBVTXCDlS+ABkbmjuY2aMmfdRPAqz4wmhcvKiU5OfYRCiBXf
         IiCg==
X-Gm-Message-State: AB4q+uFqSK8j8naCQadLMVnlLwoDMri9aduljBeJ6Kr+8PVSfd1b/lso
	qd0jxAsUX4sCF1EqVteq1+yYmnafXMwf9HTnZ1lX51pJ/Om4OXCfRrTSVqrxUh0+l9XmrzDyvln
	0XYUUZ1c=
X-Gm-Gg: AZFdTZfKMp8cm3W3OWXoGsdCpETWto4XuTc8pilo82GmxyPs9bKkWq1Lvjva0VBoDH6
	uU/4yCZMrOadzxt3u4mrPHS/HHWYbjU1gKe19nrdGIhdML4SwW879TNuMSWCjC9tSmhR2fsBpxM
	L3MFnAQCdkLoRm9bTY7GR7omqM1iyrQtKeCicg0kuTfL1cv7XDbEkc0Kr7aSzU88xcLuiR2MU3T
	uQ9xZ9yVz1+Btm8w0K1OeGgYuKn91cJ0Vbh/3YM7Iy8gFA/9K7p91csMSQBD1D7es78zKhyhFko
	fKNRNqBrBX0eCyWoX2njZFoQsY4j4tFq6Nm3NBoTFbNXLAXjVezFcwDWBIaOGH0g6optv29hNr2
	aJGRJSi9L3StCr76DNIq3xJG7jJJxxVsk1RCtpKi7PIfTxkixhsiGjGhy0kWnGveTR0Wx47iJmZ
	i503k5G53AkSaYtD8x/WMKEYbYSI5tsgtU57GtX+RpecjnO1myTbN0D9vTmmcqTld5Cnr454FsC
	mwKpk4KQOTRyltWULh1k2LI5QzoVDSNDS264doKladztZ8SF1q6sVGs//sjPP+VHhDOtOZzuQ+8
	WUrUbViVhies3EyzlXI5PmG97NM7
X-Received: by 2002:a05:6000:2789:b0:48f:d7cd:a5af with SMTP id ffacd0b85a97d-4e91d723fe3mr143246f8f.0.1797287532512;
        Mon, 14 Dec 2026 14:32:12 -0800 (PST)
Received: from localhost ([176.114.240.8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90487d180sm737420f8f.49.2026.12.14.14.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:32:12 -0800 (PST)
From: Avinesh Kumar <avinesh.kumar@suse.com>
To: fstests@vger.kernel.org,
	zlang@kernel.org
Cc: djwong@kernel.org
Subject: [PATCH] xfs/681: skip if the kernel lacks online scrub support
Date: Mon, 14 Dec 2026 23:32:09 +0100
Message-ID: <20261214223211.253449-1-avinesh.kumar@suse.com>
X-Mailer: git-send-email 2.56.1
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

From: Avinesh Kumar <avinesh.kumar@suse.com>

If the kernel is built without CONFIG_XFS_ONLINE_SCRUB, the scrub ioctl
returns ENOTTY. The existing probe only looks for "Operation not
supported" (EOPNOTSUPP), so the test carries on, never repairs the
corrupted unlinked inode lists, and fails with kernel corruption reports
and a bogus golden output mismatch.

Use _require_xfs_io_command "repair" to _notrun in that case.

Fixes: d07dca72 ("xfs: test unlinked inode list checking and repair with loops")
Signed-off-by: Avinesh Kumar <avinesh.kumar@suse.com>
---
 tests/xfs/681 | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tests/xfs/681 b/tests/xfs/681
index 8218249d..300b22c8 100755
--- a/tests/xfs/681
+++ b/tests/xfs/681
@@ -16,6 +16,7 @@ _begin_fstest auto quick unlink
 
 _require_command "$TIMEOUT_PROG" timeout
 _require_xfs_db_command iunlink
+_require_xfs_io_command "repair"	# online repair support
 _require_scratch_nocheck	# we'll run repair ourselves
 
 _scratch_mount
-- 
2.56.1

