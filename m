Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272149;
	b=HnFhoEUI4ew9PCCNlxYxmtbdwGvK02GjfhB/deMtl94fHl+1x51NeU552eW6mP4tWEgH
	 amCN58+2awswn+kmjDYhr1g56ARsDScHtNZeOXFQD4m58P5urvN7GBDpSJ1xuvovjO6Az
	 w9MWvUfX8y5PDtO3iOaTsK+DGpsxHflX+gUMEWDVnwaYSHYy88LE4PCjmcXA+N/7IsMpi
	 sEqMRbtfUOfCORJXyGjxz0/5Kp6JscXunod3Ut1bZSHqtrijw+r2wP6QI/z2OWY3pmxIk
	 vqyswFJyoxYPGqoszinVlK6IwZVFRLxRPkMfwF4TjDQN9QC5WoHunKYUNhkRw3DZsMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=elSNqZJuRdT1kPkC1BtesJfu+vX42rQJH7hmPxFGNA4=;
	b=n/mlPHT2xZ4CROJlQ19cfKNTeUkVUK+qeToS4uBkI/e32eC53U2OtXjtK1tgYgkgcjIj
	 6xc8FqqTORhbrEbx/7fq+EgDVTfaY/T5EsJe1twC2RWYwXKxzMuclGL1oIamQJ6EIH3NL
	 KyYKuy3Qy5luamO4uws7+kq/W/uqDp/Wjq+6Rr+Ok3oazhtVOLrKh14e31guT4VCWf1b5
	 bGpG+limXojv7ynI9wOhDT0blOWYkExZM4IAgztI0NvCPCN2FSkZAzHAI7K+TD/nLNlWi
	 MVcul9RaQ57MrH6Ndd3XR6X+99hKtokTXNHRAuC96lPueu+PbLsdcF2na9M+Y30m0Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AvlvsKbl;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEB4606A31A
	for <fstests@vger.kernel.org>; Sat, 26 Dec 2026 08:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEEB4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AvlvsKbl
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15ea896ddc8so4653420c88.0
        for <fstests@vger.kernel.org>; Sat, 26 Dec 2026 00:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272148; x=1798876948; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=elSNqZJuRdT1kPkC1BtesJfu+vX42rQJH7hmPxFGNA4=;
        b=AvlvsKblUc9HxMZArZZeufR1RP/qt6/aHzLEcPT+ZT+zS2ZFC3uoNjSSoiIQPCWBvs
         61Kpb1KzY31CskKQCa/Is4FnJJzr499rlmw1TmVVUqxlLd39fuPY1eay7dWH4hby7f2b
         g5vz5FmLVplSxxMfebGOvECjdtvB/JQ8eVe0GYUbReFX71r05rIuDuYS/DmQm1OmFLLX
         ks2Hi+0ya8XwpcLtFn2aaarJWv72sbrg/IELx5eLT5Q53v1UuCKXT1eG/YhXgDxluUXf
         EGxj8QPJ/NJdlFU5No0Nn4x/Wl3Zit0WOIs8PPj0xIq3TlyCktmTroo49zTd5dvUTBbV
         erVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272148; x=1798876948;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=elSNqZJuRdT1kPkC1BtesJfu+vX42rQJH7hmPxFGNA4=;
        b=nI3peJrtnmCtO2vmhw6gBGiCNOga1ycOWvpGSB9kzpbsOb/arYcTLjVj5EBM6GRUN6
         Ec8VweKaTuzKu+DgMegGREQ9z80N/R4LFCYUMRhmF7jZcVnqMaXPEct5ovQsF//UjofX
         gBHJYJvYPIlg1PqzJ+2Snb5pTV/EGMVITzqHZzWDRsPKLaYxRIL8d7uuFd/mMTl4mGyu
         /pKkp05pKV86l2M/gFX7A+8AkQIvZdthgiovOcgSDkPIrnOjZK5LPnMovvGKrVv1Y4IF
         Sd4dlkzQN3Xz9Hw67gGYZkPu7+17YI1v4tq1CF0oz6c4l6mSZGD6zgeWQXrmO9bai5tM
         qTSQ==
X-Gm-Message-State: AB4q+uGSfmPiac/IdjM08JGzzBQdzHHaUnaGT2T+4RDBgzTZ9wE+d8VM
	ndoLDidIbFp39wjGHXBHufGf8C06Ca8nJPy/slA0QRXoUOqxGJwFpUwtn2UysFxdm/th2Q==
X-Gm-Gg: AZFdTZfpW2IAlW5hOalnnw1YNE2svk7ShcCS7aR9ivTyfycqPdTf+1AWoUThF37Ez41
	E6EVAigrdZhT7uzXV3Q9TMdiWuW66mXGv02UjWdFRPChgFKC2N7bQqW+7QemZ3xvnRUt5Hh6xcH
	PBZv7PdQzBVpHwH4AbqIolNZ4EKc8NYwPxXa0UZTYSKNiaoJeaEFmxOl4xyylRbtZbZ08RiSKh1
	lBXB0pERMS1P8ZoCPT211RUVBJbya/wEJqU+UPZKEDIyFd/26koz7fqjxlM3o4V4sw6r1uezszW
	gM60/2nCg49AKCRR1r+MIQdlWDCg33gdjyBBSC2oz0fDQgUFjatApWq7R8Z3eykYsCwGetu6PvR
	C8fRP7YQNVbQHI9/UX6sSIpCIwWk2JvsDgeiAAL0H2TFlOyVrihLjcHC2Vttk9bjvFUlujux0Gg
	0DmThohX4z+zthKHqout7RHMUoH1L+nAJ6+auKyrQZHkN7zzufS2uYkyScddArZoZ6Hu/o1esCW
	qd2AWmQaZ8Xz1uWFGDckm8P4t0wYRvC3mL+y6QebIyPplyPjc3o7PwqkFXBFbq06CrJPyWlo5lo
	XMSDfh7VrEn4pgaR1f3YmxDEDOL9lVqvtlgtcquGPXhgrQicd/Zq+ZTAc7zJdZ3g5WUeEoy7uB+
	tcwKPoPbLly4=
X-Received: by 2002:a05:7300:7312:b0:385:fa10:ee3d with SMTP id 5a478bee46e88-38b182e1c5fmr18514397eec.19.1798272147838;
        Sat, 26 Dec 2026 00:02:27 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm5416462eec.6.2026.12.26.00.02.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:02:27 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: fstests@vger.kernel.org,
	zlang@kernel.org
Cc: dennylin0707@gmail.com,
	amir73il@gmail.com
Subject: [PATCH] generic/564: test zero-length copy_file_range at RLIMIT_FSIZE
Date: Sat, 26 Dec 2026 08:02:24 +0000
Message-ID: <20261226080224.389633-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

generic/564 checks that copy_file_range() fails with EFBIG when the
destination range exceeds RLIMIT_FSIZE, but every call it makes has data
to copy. A source offset at or beyond EOF, or a zero length, reduces the
copy to nothing, and such calls used to fail the same way:
generic_copy_file_checks() checked the destination write limits even
after reducing count to zero, so the call returned -EFBIG and sent
SIGXFSZ although no data would be written.

Commit 81dfa035891f ("fs: skip copy_file_range write limits when there
is no data") checks the limits only when data is left to copy, so these
calls now succeed.

Add the three cases to the existing RLIMIT_FSIZE section. SIGXFSZ is
ignored there so that an old kernel reports EFBIG for each call instead
of killing xfs_io, which keeps the output deterministic.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
 tests/generic/564     | 13 +++++++++++++
 tests/generic/564.out |  2 ++
 2 files changed, 15 insertions(+)

diff --git a/tests/generic/564 b/tests/generic/564
index b66b7249..223ac9fa 100755
--- a/tests/generic/564
+++ b/tests/generic/564
@@ -25,6 +25,8 @@ _cleanup()
 # Import common functions.
 . ./common/filter
 
+_fixed_by_kernel_commit 81dfa035891f \
+	"fs: skip copy_file_range write limits when there is no data"
 
 _require_test
 _require_loop
@@ -121,6 +123,17 @@ do_rlimit_copy()
 ulimit -f $((8 * 1024))
 ulimit -c 0
 do_rlimit_copy 2>&1 | grep -o "File size limit exceeded"
+
+echo
+echo copying no data at the file size limit returns 0
+# Ignore SIGXFSZ so that a failing call reports EFBIG instead of killing
+# xfs_io, which keeps the output stable across shells and processes.
+(
+trap '' XFSZ
+$XFS_IO_PROG -c "copy_range -s 128k -d 8m -l 32k $testdir/file" $testdir/copy
+$XFS_IO_PROG -c "copy_range -s 129k -d 8m -l 32k $testdir/file" $testdir/copy
+$XFS_IO_PROG -c "copy_range -s 0 -d 8m -l 0 $testdir/file" $testdir/copy
+)
 ulimit -f unlimited
 
 # success, all done
diff --git a/tests/generic/564.out b/tests/generic/564.out
index 848d3c70..0080556d 100644
--- a/tests/generic/564.out
+++ b/tests/generic/564.out
@@ -35,3 +35,5 @@ copy_range: File too large
 
 destination larger than rlimit returns EFBIG
 File size limit exceeded
+
+copying no data at the file size limit returns 0
-- 
2.47.3

