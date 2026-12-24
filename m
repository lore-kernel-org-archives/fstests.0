Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119031;
	b=02zO5Aq1CqraV+0qprq+LqcSBn7fNLuW1RSTRtIGqqVBXxI6Icu53/VcTduJZrsFmZAC
	 7N+KStmjXw+n6PBjveETuApyNV5Z3qrzQTkjJ2GmfQabusl2KzzV+WTJazTkt1PiwgkvX
	 Vgs8ULJFEz2HW9A4/QcwpjKRfp3+QocgJfSo7GyuK8aeBu6BXCZe77KHTFYNUq2e7uQgJ
	 DlvZH4eIT6QEnB61Amlm831psxXcyurqElkH1Efi5whpYhS05sX7M3ZZi5Vyygcf0SyFt
	 bKGby3JyYU+HsRrBU5bcylq9ckukXMe622x1dKcDoda3LpfStJ8AJDMmsNFuExTaHgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=q3AFwRkknyh8/K/xX9zTO6naIzcFajYHdCuXIylpqoc=;
	b=fpaH1u8G18bJQozQeS4Zqcr3mUrUueRpSagCNb7xwYFXUf5l54FKUkLWZ/2Cz8+UOxxI
	 gMBqUxLcM92M/5+ikUbBzhdNkcB0bxptZjugmClas4rGfEXt1HVWt3T/HncqrW9BCBhYl
	 KlzdFyTq3mHV4Hm9Vy0uVlolihS0Zoh1GMceH5OUcAbSHGLtYKHg2ermn6dbE4wLiDcv/
	 BRg/qqLhDslwF2ULH3j6DR/R/eQ7SiFWKVvDp3VjVaeExDVo4xFp3eYf6N2h9sVu1iZtB
	 /kEW9ALnf/VByu6SpxIyWChnTmmm1X9tjSI09mR4MpmONEJYNOnMajndX3vtHzKHjKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hoYXRvlv;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D96606A334
	for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 13:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1D96606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hoYXRvlv
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so3159181a12.1
        for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 05:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119029; x=1798723829; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q3AFwRkknyh8/K/xX9zTO6naIzcFajYHdCuXIylpqoc=;
        b=hoYXRvlvgAakJjIL5RlfMEKVOSuJbJ3Y7+ihI3UC7qQdo/wGiSEbRD9M6VvjlivLLz
         uXsmYLEsSMZMrwXn9ZdqlkqTlIHmZkFa2tMJwxnfYzGGKEcss2DLu4/8Ea42oJqoM3/j
         Wts6XiZHpA6PhyR8xIJoevNwLhIlOrAKlO2Q7yb+DB0T450XPwDrzl873zzmYKlZ0Z0u
         n8iYYt5dDUEAGrqn1TaSHkQPvlF5CKQ61+falTljEpQqYjLS1BUbOhyIBu8d2KjeZZ0b
         t1FcTvAGJzIRlilMPdKSMyCs2/JtiTe//mtuPnqb9Ld3XgeSlAbA7i8UqxugjCy2GOYW
         DwUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119029; x=1798723829;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q3AFwRkknyh8/K/xX9zTO6naIzcFajYHdCuXIylpqoc=;
        b=FORcgWfNxDgjWZvO+YT4NUphq+09mvympb4dMDYwuZp5aXHTUMr0eoX5Drbv+SUU6M
         4jWs+jLpQlfjrA9y3+2o2+zmIJu73dXkGXNReYHFdM4z2dRSo3n6Xn43puejr+00Wp39
         J/Fa+TlX2LPtMp0hR7eURMkuabeOv5pRSPlxPV5a1EHfCc2dToPBdG83G6g5mT9VxtOQ
         B/Cn8lpa8rRFKoloqtJJtg578QOKNlXYOs5sgyFHVt8Kdf1gzoe71DWkzt9Qn9L6NbjJ
         KBvYtsL5nyOvztUTK3IomcC3W0lnM4LfU0JyMLRz5MGOnf9gLR/yCMRgNt1eqzf2S7rB
         Dz3Q==
X-Gm-Message-State: AB4q+uGg9rIkEOkqrLjzCpqg53VBWAnxs9OBcHaqHowDaFXzqZvKNuLh
	ts2w9VBb9vZKiNNd66t7upGojhyB3dZ74M8ObyL/d0YJUy9HTC7XPWONuNgqb4/o8hQ=
X-Gm-Gg: AZFdTZePL+4gFJRUub68hAp87vu9rBXaJs5EurcVhu0ilUxbzBoOPgtclcR6uqH+/0o
	cbtamiSr+JeFt5JrAI9yA5jLRhvbC63X9XbRAXPYHF6a84LOCLHScei2rLHaz2/moNSqw7ya5in
	iKqr54uN7LhXLQoyctyaisZR4jEip8VTTlVUSKCzMyQcEggoPXDN64yO4w3+kgqMK9DD7WYR2WW
	KsURLdDDcNOJbIE1672El9p4ivj06S1lvbHnVh6creP68Su4uMjvgxaZ6JRSh+peEPL8lqpxyKP
	Bv5ccLXjVmnfRJsUpKjiV2T0a9lg7rk5zfj8JyBZSbIFatBE7IAN/BQWHJai6j4Twv+q9OwkIlX
	jmTwE+gHUoyj35YsMvZhWiyDPe+vF1pV5x03FKbNRVS6kx1m31H1WPBO2BoYpbjUPJ6cKPmR3rC
	7+pbRua8Un1winZNvBtaAaCwi6N1jN0vV/Cqq0y3XH3vzenNltMRt4/Qm25OyJYjO3Z94/6lr8K
	xYxT9mE8V+HOxpvgXoSB5mdGAPRECH6VxFh5OjehVbmxG375jZCEWoU8ioz6Qct2fiE5fOBY9MF
	1xFbORH9oc5gO4JbkqTxfito7tDt+kLPKvzR7u6jZBkAYcG5eJiEsUVRUpU=
X-Received: by 2002:a05:6402:1d4e:b0:6d1:4fda:be9e with SMTP id 4fb4d7f45d1cf-6d3005594ccmr4976062a12.37.1798119028952;
        Thu, 24 Dec 2026 05:30:28 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:2307:de8e:a814:88ab])
        by smtp.googlemail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm3497069a12.32.2026.12.24.05.30.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:30:26 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Thu, 24 Dec 2026 14:30:19 +0100
Subject: [PATCH 1/6] common/btrfs: add helpers for RAID5/6 device replace
 tests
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
Message-Id: <20261224-btrfs-raid56-replace-tests-v1-1-297c2ded347d@gmail.com>
References: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
In-Reply-To: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Christoph Berliner <caberliner@gmail.com>, 
 Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798119022; l=4624;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=zGRnuhcZNckUCU5EhGiXsa7INgkbfdznLHxkA74dFpQ=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QENVDDpkbY8as9Sfs6/iTeqUOaPFIy+kQqGopujFmuz/I1L2ynLWhLABH+mcOYSV+RogodUqNTP
 QQiXlbIcTZww=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

Add helpers to find the RAID5/6 data chunks of a device, to fill the first
data chunk, to wait until a replace has passed an offset, and to read all
files again with some devices missing.

They are used by the next patches. The files are read with devices missing
because a scrub would repair wrong P/Q and hide the problem.

Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 common/btrfs | 97 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 97 insertions(+)

diff --git a/common/btrfs b/common/btrfs
index 0bbcb8307615..0f28e1ca60bc 100644
--- a/common/btrfs
+++ b/common/btrfs
@@ -578,6 +578,88 @@ _btrfs_rescan_devices()
 	$BTRFS_UTIL_PROG device scan &> /dev/null
 }
 
+# Unmount $SCRATCH_MNT, and read all files again with devices missing.
+# $1: a file from "md5sum $SCRATCH_MNT/...", $2: name for the messages,
+# $3...: each a set of devids, all missing at the same time.
+# There is no scrub, as it would repair wrong P/Q and hide the problem.
+_btrfs_check_files_degraded()
+{
+	local md5=$1
+	local what="$2"
+	local fsid=$(_btrfs_get_fsid $SCRATCH_MNT)
+	local missing id dev opts first bad
+	local -a devs	# the index is the devid
+
+	shift 2
+	while read -r id dev; do
+		devs[$id]=$dev
+	done < <($BTRFS_UTIL_PROG filesystem show $SCRATCH_MNT | \
+		$AWK_PROG '$1 == "devid" { print $2, $NF }')
+	_scratch_unmount
+
+	for missing in "$@"; do
+		opts="degraded,ro"
+		first=
+		for id in ${!devs[@]}; do
+			[[ " $missing " == *" $id "* ]] && continue
+			opts+=",device=${devs[$id]}"
+			first=${first:-${devs[$id]}}
+		done
+		# udev can register the devices again after the unmount.
+		$UDEV_SETTLE_PROG > /dev/null 2>&1
+		_btrfs_forget_or_module_reload
+		_mount -o $opts $first $SCRATCH_MNT || \
+			_fail "$what: mount without devid $missing failed"
+		for id in $missing; do
+			[ "$(cat /sys/fs/btrfs/$fsid/devinfo/$id/missing)" == 1 ] || \
+				_fail "devid $id is not missing"
+		done
+		echo "=== $what, without devid $missing ===" >> $seqres.full
+		if ! md5sum -c --quiet $md5 >> $seqres.full 2>&1; then
+			echo "$what: wrong data without devid $missing"
+			bad=1
+		fi
+		_scratch_unmount
+	done
+	_btrfs_rescan_devices
+	# Stop here, a _notrun later in the test would hide the wrong data.
+	[ -z "$bad" ] || _fail "$what: P/Q do not match the data"
+}
+
+# Preallocate files $SCRATCH_MNT/pad* until devid 2 has a second RAID5/6 data
+# chunk. Print its physical offset. New data goes to it until the pads are removed.
+_btrfs_fill_first_data_chunk()
+{
+	local i physical
+
+	for ((i = 0; i < 100; i++)); do
+		$XFS_IO_PROG -f -c "falloc 0 32M" $SCRATCH_MNT/pad$i || return 1
+		_scratch_sync
+		read -r physical _ < <(_btrfs_get_raid56_data_chunks 2 | sed -n 2p)
+		[ -z "$physical" ] || break
+	done
+	echo $physical
+}
+
+# Wait until a replace of $SCRATCH_MNT has copied all below a physical offset.
+# $1: pid of "btrfs replace start -B", $2: the offset, $3: size of the device in
+# the filesystem. Returns 1 if the replace ended first.
+_btrfs_wait_replace_offset()
+{
+	local pid=$1
+	# The status is in steps of 0.1% of the device.
+	local want=$(($2 / ($3 / 1000)))
+	local done
+
+	while kill -0 $pid 2> /dev/null; do
+		done=$($BTRFS_UTIL_PROG replace status -1 $SCRATCH_MNT | \
+			sed -n 's/^\([0-9]*\)\.\([0-9]\)% done.*/\1\2/p')
+		[ -n "$done" ] && [ $((10#$done)) -ge $want ] && return 0
+		sleep 0.1
+	done
+	return 1
+}
+
 _scratch_btrfs_is_zoned()
 {
 	[ `_zone_type ${SCRATCH_DEV}` != "none" ] && return 0
@@ -729,6 +811,21 @@ _btrfs_get_physical()
 		$AWK_PROG "(\$1 ~ /mirror/ && \$2 ~ /$stripe/) { print \$6 }"
 }
 
+# Print the RAID5/6 data chunks of $SCRATCH_DEV on devid $1, in the order of the
+# device: physical offset, length on the device, logical offset.
+_btrfs_get_raid56_data_chunks()
+{
+	$BTRFS_UTIL_PROG inspect-internal dump-tree -t chunk $SCRATCH_DEV | \
+		$AWK_PROG -v devid=$1 '
+		$3 == "key" { logical = $6 + 0; parity = 0 }
+		$1 == "length" && /type DATA\|RAID5/ { len = $2; parity = 1 }
+		$1 == "length" && /type DATA\|RAID6/ { len = $2; parity = 2 }
+		$1 == "num_stripes" { ndata = $2 - parity }
+		parity && $1 == "stripe" && $4 == devid {
+			printf "%.0f %.0f %.0f\n", $6, len / ndata, logical
+		}' | sort -n
+}
+
 # Read from a specific stripe to test read recovery that corrupted a specific
 # stripe.  Btrfs uses the PID to select the mirror, so keep reading until the
 # xfs_io process that performed the read was executed with a PID that ends up

-- 
2.53.0

