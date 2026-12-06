Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592967;
	b=woDkqQ344H0IE9RHpQSXDf28zm5oo1gW7c2bCen31csSWEoO1bWGCM1/pbwY/zE/c602
	 FrxauiyE9TL45wGRYV45bpQDb7q9rTaqrR8RYKYTethwre35TnQgFhUM5R6qEltMNE8Zd
	 PA5i19cZM4WFYlszbE+Zkn3W1l+IiFavOyOGJA883QCs7vbEBj9PVsuB1rDCJUYPsnXAY
	 rUBjWrlqQx0nvkMAF2KesoqN5pbUpJ+HxfAYVTdu6X8foKx0vAvAI/BWICsq8RnnlWVsm
	 Y7qsbrIO/H2TSzRKlyJnXKiK5Kbo5lE5u9YTNcORu8V61ziAEH1oM202hDuCfY/RW/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xDNoCUXSzEtte/OQj1J4mQoSnbvuZs6RV7JWGHH8/kU=;
	b=uksWXqhE9cMpjljJvJJZDSuoRU++IGiBLhBUv/ZOEeFpoZxbmv4wTaUDoutJxKZKf7Qg
	 rVd9bXHKUXaWZ4O6BBP7duRCv968crb/9FByGbUDLzVsMiFZ21XFYWte6ZV4N7z/0E7LT
	 vRuv5KqNAzS1o5JxkWdvVwH5xbg8iqm9LHlE/psBiamIig8eca/2fr0FXVfjuNao5HVnW
	 XSqI/MgUYqbv6QBg7Hxirb92ozGKRjYMtLve+EqElr8srafdrCcTZs6vbXQJf3vLL7KEU
	 jA1Xt66Jhn0DU/nv7fO9+v9TTBtHVavlQbhRZzuei94OftvJwRgRiDBHlabyEfD+p8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXuNpjnP;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59870606A31F
	for <fstests@vger.kernel.org>; Sun,  6 Dec 2026 21:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59870606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXuNpjnP
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a9be758734so2166583f8f.1
        for <fstests@vger.kernel.org>; Sun, 06 Dec 2026 13:36:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796592966; x=1797197766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xDNoCUXSzEtte/OQj1J4mQoSnbvuZs6RV7JWGHH8/kU=;
        b=hXuNpjnPBgKV03Rxa0/aTLMGeQVQUOJafEetvmKzEfFPzJy+rI3Ittko7F7pWzDAp7
         phtPannGdMPkmIFVeq/oMn+Q3OgwcjHyVzL+28eEPsClUwk7+C+B2j6TZPEGlOQroIDs
         Fd0A4NWu6OZpE9hO3tpSdy2swdkmhOi0T/Cqs6wQ++JzrYALI5VwVjGItP/J96zxfDlQ
         P8Ti6qkzozGEVyDsI3PcYG2ujxnFcTyaiPIsFz2cJg1GaWGACUZd3LfXLLipJ/lNe8Ux
         n/J/r1XqDoKMLmb04OpOa31ncwt3HvZ0bYmXBnNlw5S57OYbzOvS8ZruGBxoyMuRIAaw
         hw6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592966; x=1797197766;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xDNoCUXSzEtte/OQj1J4mQoSnbvuZs6RV7JWGHH8/kU=;
        b=mp8t+1HgY4tgb71JEWrUFu3rXn0F+pr+cFZICIEBEyS2Cxj3mHD01fq+xIre79hDpT
         Yz1JfRecUZDM3vpGskJ2f8t59HZ8XzuaYCKC/sYpnbK22fyQP+zo//NYrTMRfD874iZ/
         oHCaV7xiZjyAMlW3G3e+2VGXVRMkenDrACL8W3lZNr7sMkvBDsGx//9rWVExbyMK9rgh
         9vdElYg8ByoHcPIpapAeHaUaGHdIoRd+RdmxOWslmj2LEmmyTo3aeDfJgqqzWdPEVDu+
         QpUzmd79RY1zFmzFTBeaVJGIxuqhOuYo9rUVMa6FWiOU9bTVGJCvLQKIAzrRdNdowq9+
         4pNQ==
X-Gm-Message-State: AB4q+uFbhJwxW4xS2V2XY8KK8SZQQI5/Fao3sxT/uH/GTPvzTssTDlIr
	gYpaT+SkWzclR8MybSkR2JeyV7cHmfhWUziWyfQX/359V3bh57MyXuWs
X-Gm-Gg: AZFdTZfXHdOli5kjorhDlFCTqfyqvmcEc9am0imKCMrTUhmIgGeoIZdHFrJnfPm5foe
	tvHxIqFco/vCJnYJt5uzlTIbP7Zh8upo5acl8G6s2iX5oKdS972GaVWhTNwLWBmVvfvNDeC5OG3
	6Yra9WWMgf0swCYgn/4gei3BbSQVxSYdhl0Li3tDwXiS4mFbwUvsiJjOprvE51TBYs+CMlb8Qs9
	NDqr1JO61DB+ejW8LrI3l/B3iRBQjZxCh8yaAvScr2fGGv812Jy1WEdBzjXhFFTRtbGc5RHujUx
	eYXBo5bsUeFU37aVA1o7zEHrVBo9dkv0Le5RHHoHiDKcNJVjoYyOsP0/stRwOtJRiQ9o1WaIw4e
	lKay8Us5qi68cbv0VT4eXYwk1nTq58Cf+Kqbjbgvy50yYysNUEbFuz3AWUEEG/lkjFHNlhp6hVR
	NkPRPhgWRlMUc37wQ4RfQ0yAlJKcQLXaMBS+Dtyw4WuIajNGwR2QoeNnb6Sk/d0QErVkFt0q2Dh
	2XfEUIm9SQFuwcNXswplI9vk7f4o1EGmfJtdGAQ2+YOYM8Wwb70bqnDjyir/i5Ubut9ob03AGUP
	ftkEOogVGzxLJzSzk+DECMsJ
X-Received: by 2002:a05:6000:2b89:b0:4b3:71c7:42bb with SMTP id ffacd0b85a97d-4d1e8dbce66mr10908790f8f.19.1796592965493;
        Sun, 06 Dec 2026 13:36:05 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm19484587f8f.22.2026.12.06.13.36.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:36:05 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Zorro Lang <zlang@kernel.org>
Cc: fstests@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH] common/rc: require file_attr program in _require_file_attr{,_special}
Date: Sun,  6 Dec 2026 22:35:54 +0100
Message-ID: <20261206213554.1165817-1-koray.fra@gmail.com>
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

Since _require_test_program "file_attr" is called by all users of
_require_file_attr{,_special}, move it there so it's cleaner.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
While cleaning up my tests for fileattr masks [1] I noticed I had to use
_require_test_program "file_attr" even though I was already using
_require_file_attr.
Since all scripts that use _require_file_attr also require the
"file_attr" executable, I think this patch makes the scripts a bit
cleaner.

Thanks,
koraynilay

[1]: https://lore.kernel.org/20261205142411.164484-1-koray.fra@gmail.com/

 common/rc         | 4 ++++
 tests/generic/772 | 1 -
 tests/generic/780 | 1 -
 tests/xfs/648     | 1 -
 4 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/common/rc b/common/rc
index 750a8d83..b7f7ec81 100644
--- a/common/rc
+++ b/common/rc
@@ -6315,6 +6315,8 @@ __require_fio_version() {
 # regular files
 _require_file_attr()
 {
+	_require_test_program "file_attr"
+
 	local test_file="$TEST_DIR/foo"
 	touch $test_file
 
@@ -6331,6 +6333,8 @@ _require_file_attr()
 # special files (chardev, fifo...)
 _require_file_attr_special()
 {
+	_require_test_program "file_attr"
+
 	local test_file="$TEST_DIR/fifo"
 	mkfifo $test_file
 
diff --git a/tests/generic/772 b/tests/generic/772
index 8346de89..96a53ab5 100755
--- a/tests/generic/772
+++ b/tests/generic/772
@@ -13,7 +13,6 @@ _begin_fstest auto
 
 # Modify as appropriate.
 _require_scratch
-_require_test_program "file_attr"
 _require_symlinks
 _require_mknod
 _require_file_attr
diff --git a/tests/generic/780 b/tests/generic/780
index fce179ff..92f4d5b5 100755
--- a/tests/generic/780
+++ b/tests/generic/780
@@ -16,7 +16,6 @@ _begin_fstest quick
 # Modify as appropriate.
 _require_scratch
 _require_test_program "af_unix"
-_require_test_program "file_attr"
 _require_symlinks
 _require_mknod
 _require_file_attr
diff --git a/tests/xfs/648 b/tests/xfs/648
index 58e5aa8c..6b9ed262 100755
--- a/tests/xfs/648
+++ b/tests/xfs/648
@@ -17,7 +17,6 @@ _begin_fstest auto quota
 _require_scratch
 _require_xfs_quota
 _require_test_program "af_unix"
-_require_test_program "file_attr"
 _require_symlinks
 _require_mknod
 _require_file_attr

base-commit: 51346b3cce8c5a8b60b1ad890fa8773b558d0369
-- 
2.56.1

