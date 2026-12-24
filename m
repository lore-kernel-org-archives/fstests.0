Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106874;
	b=FGnrV7OwpQdqPcSo8PegQh6Hrjw7S9QSwHb+CVmcpcHc7qlHaNXH1n8C2xDNnp1K1669
	 jyRSUxhUDBNbRsIqT5YjREUIYgKSIxJchTP72roiJVZq7Ord7vhYADNNw2JQa7h2k79KF
	 Q32u/Acu2OtuR9COpF7kLSSxw3YvcMA4Tfyr4MH5gcwZE7WiYYvPfuQXTfo2Swv4Swqpb
	 GMLFskie52HF2iAVC5YnhZIekyLxwRsJ2oadBJ4RIJ0IGESS5AykB5sk+4pDoGp2wJjKM
	 paGLjZE/ZGcZxLjNc57I5r43bAfOAjJ61dm2Jz0+6C6ExlOOhNhr84479i10VhDQH/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9ayP20fzmPd0izPxvAZ7O0NCYySsT5yRM3QeAUBrhHk=;
	b=FdZ1hpEauY/QjvDpjRomE8VKmKVWzMpYctTX9IzUcP4iQhLigiCcHFBw9UCzGPGleUGC
	 rNhiiEliKR1m3irGnGaDRyarRdM1kqii5mgB0PoQLP9Cb0c9tUnnNlxGbkvqpiqMI3YpS
	 1BgRXiDOMwDtuWJT4x2EjQsOMEs2dTD8pbHm0cMHDFh9NNDwTyzjHvEbWf61f6CCbEiDq
	 YCEnAlBHHSD6927pF8JyZzG5nUO/8s9OhXXxkohIYTG4GGEzwiWuPJLUzjs1n0J5rr3+K
	 3R02ymM+VRZrS1cXVCAcdVPuE3bUdUEQwPQTlrL01/wMaPfre9JFgaGFyt4zc4yz08w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9ySHNRd;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E2A606A327
	for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 10:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E2A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9ySHNRd
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so18944925e9.1
        for <fstests@vger.kernel.org>; Thu, 24 Dec 2026 02:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106872; x=1798711672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ayP20fzmPd0izPxvAZ7O0NCYySsT5yRM3QeAUBrhHk=;
        b=v9ySHNRd8NmmOAppn8RIQuJASOGjdg2AImyNzkHfo8MoHFl+SZg527j3GlZgu++em/
         0LPlKCCKBxtU7UTCuCHrcH3jn3E6RG77EqwuJVtcZMJR1UiKdh96vnDLYyadnQ+ER0lT
         is7U7xbRiYx81VGxCdFFAPInFJBagL2/PrKvRhx4brTMVhAzNsl28CccmlIIrWdSvEI5
         E4ch8Hwo0gZNtZpqvN/fpVoMX+iHpq6p4m4hVO6IzZ6OwE5/7HUkZHJlbmIizjgnEALU
         EsKkvMtjzEGbLGor1qro6lGKjOftW75GcXywdauCVu6bSYiVdy8mBeD43t8IiQdAyNlF
         wu/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106872; x=1798711672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ayP20fzmPd0izPxvAZ7O0NCYySsT5yRM3QeAUBrhHk=;
        b=yF9tnvSllmDvW+X6dvyZ80JWnTH9XbUpG8niCYQszkxi8ucslz7VAs9Yrd9p83ZGk6
         344oTHivPEVznpwxGkTXTlStYX6Z1zydsztkU2WPMYQsDVzuoup1eKvjtwoWi260/iNd
         W9BLcLTUL/dv6RXiHMFEcR7hwlqR130/YxvutXCv3qBLQxuhM1U4z9b9c2MfoIl/ge/t
         ErwxTzpLLbOz4njsvv64kAQcElNrh7HhKjpYCAOniZt1yzUzK2li3XcX5J1wVZYU21Ho
         h7twDy4R+xhJwRz3eUX10UdN9DtnJLB1yg3d2/daBR2nEfr+2F2bQ/YNFclTzzALBn2a
         IxZg==
X-Gm-Message-State: AB4q+uEZzk7Am+45g4LODPHCl8Cri43NpcWUn+AeZSR9PGxlxR2xhz15
	/jC/hVkXiBNZJZ92TM/sNiQCkBxJQjyrXiV34D9vW16hlFrb/3iAgbm6NEXINyEX
X-Gm-Gg: AZFdTZdKpPZEFiCOQKM4gdaM/yq8h0qMzRcHX4emPGn3SWl79iRwfk6spZ5gCxBMScJ
	OS+0OhCGeZMMtuFUA0v7zO63G6G1Cm0IJL8PiXxfAWnOej+49uaANsHW2vcdTjKlVUL2/n3fe6Z
	cEITIc9ba5yK9YM5TFXfEie4kQAXsm1P1Cki7Qd87tM2Mf5nvBjL9T7ym7jFeq5sqkdz4f0V4HO
	LVzHJKkxal5UwpOAokF4UisGnuVPcPJYy+JyLOnUn+oBDL6H9dLWn086j/b8WqZE2tYGTQOol0v
	lgBUGUziB77QgAZvbFOLsafHTx943N+K2zp+NPIBxnzX9etRoCZh1Eudl/2Yp+vpSzOyujnxZc5
	Sg+RVgbjDgEiLWyXdXtRFpmDGuOJr/4j+Bp++XeeaqkbHqR8IDJvzUjWskwj4SuE4zXfxQ5sfAM
	je17ph3owPQRP0P+I1UP996cDSReY5m8HUQE0h3+IwB1ar6/HRzDJCcWe8owtLFj1KZtVUWef3a
	Vl72sJ4/EZdVM6QNtzIA6oxlPNTS34dyxR/xedqbVHI7/JlEYE9Nqexq4tG1V0I0eURYvOQmOng
	7aw+6dgVD1p86JnKyus+odY/FYSTs5mc3T6OI9jDll0iRrVZlQhF3m5fOO1oiG8nbQen+8FQJfc
	vmgQzHbNGNQmg0q/tyT++F+vo9EYUl8qkwygpc1vwZbjemdRti83J4jHmSJKggaA=
X-Received: by 2002:a05:600d:81af:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bdcf8c0e83mr130753125e9.35.1798106872182;
        Thu, 24 Dec 2026 02:07:52 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm374226815e9.1.2026.12.24.02.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:07:51 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests 1/2] btrfs: test read repair with a different bad block on each mirror
Date: Thu, 24 Dec 2026 11:07:49 +0100
Message-ID: <20261224100750.564578-2-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224100750.564578-1-caberliner@gmail.com>
References: <20261224100750.564578-1-caberliner@gmail.com>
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

Read two blocks of a RAID1 file with one direct read. The first block is
unreadable on one device, and the second block on the other one.

On an unfixed kernel the read fails with -EIO, although there is a good
copy of each block. The bad block fails the whole read on the first
mirror, and the repair then never tries that mirror again for the other
block. This is fixed by the following kernel patch:

  btrfs: retry the failed mirror for each block in the read repair

Link: https://lore.kernel.org/linux-btrfs/20261224100735.564359-4-caberliner@gmail.com/
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 tests/btrfs/369     | 103 ++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/369.out |   2 +
 2 files changed, 105 insertions(+)
 create mode 100755 tests/btrfs/369
 create mode 100644 tests/btrfs/369.out

diff --git a/tests/btrfs/369 b/tests/btrfs/369
new file mode 100755
index 00000000..91ed8b94
--- /dev/null
+++ b/tests/btrfs/369
@@ -0,0 +1,103 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 369
+#
+# Read two blocks of a RAID1 file with one read. The first block is unreadable
+# on one device and the second block on the other one, so no mirror can serve
+# the whole read, but there is still a good copy of each block.
+#
+. ./common/preamble
+_begin_fstest auto quick raid read_repair
+
+dust1=dust-test.$seq.1
+dust2=dust-test.$seq.2
+
+_cleanup()
+{
+	cd /
+	_unmount $SCRATCH_MNT &> /dev/null
+	_dmsetup_remove $dust1
+	_dmsetup_remove $dust2
+	rm -r -f $tmp.*
+}
+
+. ./common/filter
+
+_require_scratch_dev_pool 2
+_require_dm_target dust
+_require_odirect
+# The test needs the two blocks next to each other on disk.
+_require_no_compress
+# No RAID1 for data without the raid-stripe-tree feature on zoned devices.
+_require_non_zoned_device "$SCRATCH_DEV"
+_require_btrfs_command inspect-internal dump-tree
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: retry the failed mirror for each block in the read repair"
+
+create_dust()
+{
+	_dmsetup_create $1 --table "0 $(blockdev --getsz $2) dust $2 0 512" || \
+		_fail "failed to create dust device"
+}
+
+# Print the start of the chunk at $logical on the device with the given devid.
+get_physical()
+{
+	$BTRFS_UTIL_PROG inspect-internal dump-tree -t chunk \
+		/dev/mapper/$dust1 2>> $seqres.full | \
+		grep -A 8 "CHUNK_ITEM $logical)" | grep "devid $1 " | \
+		$AWK_PROG '{ print $6 }'
+}
+
+_scratch_dev_pool_get 2
+create_dust $dust1 $(echo $SCRATCH_DEV_POOL | $AWK_PROG '{ print $1 }')
+create_dust $dust2 $(echo $SCRATCH_DEV_POOL | $AWK_PROG '{ print $2 }')
+
+_mkfs_dev -d raid1 -m raid1 /dev/mapper/$dust1 /dev/mapper/$dust2
+no_v1_cache=$(SCRATCH_DEV=/dev/mapper/$dust1 _btrfs_no_v1_cache_opt)
+_mount $(_common_dev_mount_options) $no_v1_cache /dev/mapper/$dust1 \
+	$SCRATCH_MNT || _fail "mount failed"
+
+# Write both blocks with one direct write to get one extent.
+blksz=$(_get_block_size $SCRATCH_MNT)
+size=$((2 * blksz))
+$XFS_IO_PROG -f -c "pwrite -S 0xaa 0 $blksz" -c "pwrite -S 0xbb $blksz $blksz" \
+	$tmp.data >> $seqres.full
+$XFS_IO_PROG -f -d -c "pwrite -i $tmp.data -b $size 0 $size" \
+	$SCRATCH_MNT/foobar >> $seqres.full
+sync
+
+# This is the first data extent, so it is at the start of the data chunk.
+logical=$(_btrfs_get_first_logical $SCRATCH_MNT/foobar)
+physical1=$(get_physical 1)
+physical2=$(get_physical 2)
+echo "logical $logical physical $physical1 $physical2" >> $seqres.full
+[ -n "$physical1" -a -n "$physical2" ] || _fail "extent is not at a chunk start"
+
+$DMSETUP_PROG message $dust1 0 addbadblock $((physical1 / 512))
+$DMSETUP_PROG message $dust2 0 addbadblock $(((physical2 + blksz) / 512))
+$DMSETUP_PROG message $dust1 0 enable
+$DMSETUP_PROG message $dust2 0 enable
+
+# Direct IO, as a buffered read would try the blocks again one by one.
+$XFS_IO_PROG -c "pread -q -v 0 $size" $tmp.data > $tmp.expected
+$XFS_IO_PROG -d -c "pread -q -v -b $size 0 $size" $SCRATCH_MNT/foobar \
+	> $tmp.read
+cmp $tmp.expected $tmp.read
+
+# Make sure that the read did hit both bad blocks.
+$BTRFS_UTIL_PROG device stats $SCRATCH_MNT > $tmp.stats
+cat $tmp.stats >> $seqres.full
+[ $(grep -c "read_io_errs *[1-9]" $tmp.stats) -eq 2 ] || \
+	echo "no read error on at least one device"
+
+_unmount $SCRATCH_MNT
+_dmsetup_remove $dust1
+_dmsetup_remove $dust2
+_scratch_dev_pool_put
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/369.out b/tests/btrfs/369.out
new file mode 100644
index 00000000..65fd0b64
--- /dev/null
+++ b/tests/btrfs/369.out
@@ -0,0 +1,2 @@
+QA output created by 369
+Silence is golden
-- 
2.98.0

