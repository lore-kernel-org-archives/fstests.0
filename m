Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797715551;
	b=kl8/FG6jb3+qrMz7GlxVVVG6MPk27dzAdwwKKHpgUozjALmMK/3Rj+T8kiwxcGUHYxhc
	 1eVvUmQ42Pd1rNKVgsnmAJ7MCQPss/UlSV5CkfvolC7OiUXNiMRnk1SkPl1U4Cnlgrg66
	 MPD6Vmo9KU7QqoGxMT7tT4/9tg/73Dm8W8i/b1X5lmZ2qSYHXtsPcjSB/ZbswUQohkrW/
	 FaDcOxY+R0lRhcpFGBqU6ARAMUHGEIXAcypwsekV8rF/eeSiElLui6l5Pg8/BLF/b3PUC
	 NP6eXVwhX/+kjf60wmR7JYW4YjvfXulkfiGmR+73u4QezEyGzj1302og7PvzVH5xuyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+mz7twh576U1LxIqF+XNAs7BlSagNneww2rhx1FjM1s=;
	b=M3WYcYkmZeTSsBuBJml8TccCaaj1OxTWtHd32+TfllLBCGYlKWY/6upbtF4I3k0RpGgp
	 mHMr5mQ09Kg0Kvtc6kxnaC1ZCApknI/lODXmvFF0AJ/nXCsFl1X1+zB2JCST7Vr66AM8y
	 yXjbASGto2L+HhbY3ZJEumlvqPXLsI20KjDoyq8SY9OY0+j2H0TTxa+uy6GPDlh4efXqb
	 BrxskQKhflX98YCvWsds9Ms0zo1RowFRvqVwS1rW1xPE9dRSiTl5dmrJcsjesK4XH2vgy
	 MLydtNX30PxFJl+yew3QclCunG0DJo6cw+MnUz/17QgCmkX2TXIo9JBvWD0IgbIZ6fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9p3v+Vz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC20D606A332
	for <fstests@vger.kernel.org>; Sat, 19 Dec 2026 21:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC20D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9p3v+Vz
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so4411047a12.0
        for <fstests@vger.kernel.org>; Sat, 19 Dec 2026 13:25:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797715549; cv=none;
        d=google.com; s=arc-20260327;
        b=MGMCXTreb7e2ftE8dX3PS1FGTk0USVN3S6dyXZ2y8sudQf3Q+fNOsQVaam2ktyxZMk
         5oelzB1XjUiOa+1oOEkT6V/oXMVJU0FMObHBRf/O5I/6BC9Npb9dHKZ5VqyH7qM0tff9
         RIBBO6ZUX9wRacVV5GP2ac8ZHNFZ1dEuOP4oB8XSJWgHCt68vjvEbS9s7U64HCzhPTlO
         fLqCS46hyLCWx+ooUS99hmhUVRtXTe/ds7gkZw3NSIBuTk0Fmbkcu92BMB5Z/eiKNRyD
         hnazd7m8EW+osOeGyN94/fYh6wCuPrMWeMHqWdqolmouFJPJNu8QxC9cKgYg2xTlRa3X
         Ja2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+mz7twh576U1LxIqF+XNAs7BlSagNneww2rhx1FjM1s=;
        fh=7DEW/BIt9QTfIS+eK7wrd5DfBAOrUq/TIEnFFGNZayI=;
        b=jd3PRqSI7qKphPgPTJYdmaz3o66mAjFZDkEyqqhJCtCdTnfwbzSKZoZHJNjZqyqwew
         QOYQk3SbGVGAjxEHYMT2AsaDJ6zCqJFfmB6fO0x60rC5aFQCu441EYt2ns8bqPjY8Tc+
         g/+4QDCFnPFcaPT5dZGIgJsl7YwRCsOWBUxomYAqE9HON0wDpFOG/gpqGa1AUtoc4uy3
         CyGlJTzCes11+qg/+Va128d/dJpVKJP750uDfi9+xBelZmgECwVovB5navEs+ZvzcxCm
         9JB34FVMtfdgb1maKZvw/pPNzVLmBIcZzWaLNmp3BtbuJOaaTZWnUFPljuB70BdNTsfc
         S2cQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797715549; x=1798320349; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+mz7twh576U1LxIqF+XNAs7BlSagNneww2rhx1FjM1s=;
        b=M9p3v+VzgTDVn9/l9EMlFFeaYELBpYrvuUje8Pf53ouKPBROHbGLp0alo1AlF9Qlv9
         FKNKo1LF/7po6x01qR2YwNF2qCHmUwh3DwlM2Ua4YapLz5RXktgHxFeP9tIXmJymd/1q
         gfYUhYho0zPVtaoJrv2lkRiEMyTCTTsiblBDDU1rxVms9PquWDVxUg4BedhsXbs0rq80
         5qanqgpV8q4zblqv15masbNLYFnIAbXLDGyC7KbuTn6FrS6Bx/C8LbuAofTKst4VWKr9
         UoPmvmTMdec8dqn0M+9I9z+/WHdxHa+kqFubRVy3rsZR27NY0tnNXQVZ0c/hEaUt4hOE
         IQnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715549; x=1798320349;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+mz7twh576U1LxIqF+XNAs7BlSagNneww2rhx1FjM1s=;
        b=jNHcRBihb0Nfe73SsaWeeCv4bG3dzs55mC6NDchkxW83Z/sOBY4OCskUXrKrgT/vKe
         HgBTfY2sD0TjNoXhhbh1+IVGE9xrkbjJQAPrL21nzL1havaQ2cawOkdeprorlmv1jf+p
         ezBYuil6dEom+S32TtmemeUOmYKbIlkgCb0ByX7YSGbj3iX00dYGQPT5XMZ6CkeYFFJo
         l2psluYLnq0hfuGfh1QsuMccEeM89/Mbt541p3Fl8uzAP9YJVkluqCvlxa4TyQ5n/YXe
         xZsuK+8EouA61bnYprNi6MO9YKeKcVBGjrRVk2OvjvcfAet0NZT/bcLDGHGvk73TBX7M
         h6XA==
X-Forwarded-Encrypted: i=1; AL+hErFLUaNFPARyDVVT+0z4OQv2lznxdvDlFTSqpz/ba378cIhMVitmFC1B/VkKD99nSJqppTW6kekr@vger.kernel.org
X-Gm-Message-State: AB4q+uE6bBrkTH98APjLfVPvGtCIE9TX/fKkQqvnzh+TiW4Vo6ASrb0N
	G7o0+fiySIolGXpIhnaphSAkPdg21eueLafdNdh240ozWqM/Cy75BAXJNJbIEKdbSsy0Xiv15dF
	825Qq+0QpoOcYLT+AQ5eTEfc7ieg1VY0=
X-Gm-Gg: AZFdTZcifI/QaFEHueQChmLKlzP2TqkL18clcUfGnvNOkgVtNH1nn4sWWdztB2Q5mo9
	oPkjRXAaK0McfyXbVxp7IYSqQPZ6IRtmocCWy5bLH0GaJ9F7a98EPXYemNWAg4SPImGPCi9IkGt
	hwxGenKGSi0kQDWNMX6A49a4HGON4X4Fz9y7j2XUgkYQR9bxkSkfkK2WTfruIlJI9j6E5OvpUeL
	K2H9tdzHKKoMxvqvrhSU30bopiChgVHxba8iR3E1wFc3SSVhEAI0FrnFAB+knaTZmvkwizpxm1c
	oD7FHYMUtP4pn2BqF7k5vpg+XOoVnE4R6QOdszzbjs4TRbgAFDdUu7HoblVpO1bkapMwTASJBZI
	r9TmYfDCMiWHJ1MhvD4pNsn8B/Gyh6hu/+p6x4LPt/mgyvP6gTFDkTzDvUK1Hg5GXidvYy4oaEw
	1BBx5CoLOnbbVMxr8=
X-Received: by 2002:a05:6402:4597:b0:6ba:92c4:2314 with SMTP id
 4fb4d7f45d1cf-6ce645908acmr1063820a12.11.1797715548856; Sat, 19 Dec 2026
 13:25:48 -0800 (PST)
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219203443.625742-1-tnealt@amazon.com>
In-Reply-To: <20261219203443.625742-1-tnealt@amazon.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 22:25:37 +0100
X-Gm-Features: Aa3M54q5BEfTGrUtN6YQ5Ln-88Ac1CKGV0R4IBo9kTsrRDWaCD7hXyJEeBALqxA
Message-ID: <CAOQ4uxjdLphPPsm2zC24d-OACctuH5AiULkDiQWAM=6WuvDSxQ@mail.gmail.com>
Subject: Re: [PATCH fstests] overlay: test ACL changes on files from an erofs lower
To: Todd Neal <tnealt@amazon.com>
Cc: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org, 
	linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 9:34=E2=80=AFPM Todd Neal <tnealt@amazon.com> wrote=
:
>
> Set and remove POSIX ACLs on files that have not been copied up from an
> erofs lower layer, mounted with and without ACL support, and check that
> they behave as with a writable tmpfs lower.
>
> Without the fix, setting an ACL on such a file fails with EOPNOTSUPP,
> because overlayfs checks the lower inode for ->set_acl().  Removing an
> ACL that is not set fails with ENODATA, or EOPNOTSUPP on a lower without
> ACL support, although it succeeds after copy-up and without overlayfs.
>
> Cover setfacl -m, -d with inheritance, -b, -k and -x, and removexattr
> of an access ACL that is set and of access and default ACLs that are
> not, before and after copy-up.
>
> Add MKFS_EROFS_PROG to common/config, as this is the first test that
> uses erofs.

Todd,

Thanks for the test. It's good, but it doesn't run on my test machine
which doesn't have mkfs.erofs.

Not the end of the world, but testers often do not notice notrun, because
it is not treated as an error, so we can lose test coverage.

The thing is that it is easy to avoid this.
You could run once on tmpfs and once on ramfs and should be all the
coverage we need for this fix.

Thanks,
Amir.


>
> The fix is "ovl: fix ACL changes on files from lower fs that can't write
> ACLs".  The hash in _fixed_by_kernel_commit is a placeholder until it is
> merged.
>
> Signed-off-by: Todd Neal <tnealt@amazon.com>
> ---
> Kernel fix: "[PATCH v2] ovl: fix ACL changes on files from lower fs
> that can't write ACLs", applied by Amir:
> https://lore.kernel.org/linux-unionfs/20261219144355.3107633-1-tnealt@ama=
zon.com/
>
> Tested on v7.4-rc7+ with fstests for-next: fails on unpatched mainline
> and on earlier versions of the fix, passes with it.  Skips cleanly when
> mkfs.erofs is missing.
>
> The test and the changelog were written with an AI coding assistant
> (kiro-cli, claude-opus-5.5) and reviewed by me.
>
>  common/config         |   1 +
>  tests/overlay/092     | 167 ++++++++++++++++++++++++++++++++++++++++++
>  tests/overlay/092.out | 102 ++++++++++++++++++++++++++
>  3 files changed, 270 insertions(+)
>  create mode 100755 tests/overlay/092
>  create mode 100644 tests/overlay/092.out
>
> diff --git a/common/config b/common/config
> index 69e5d833..0bffc907 100644
> --- a/common/config
> +++ b/common/config
> @@ -317,6 +317,7 @@ export MODPROBE_REMOVE_PATIENT
>  export MKFS_XFS_PROG=3D$(type -P mkfs.xfs)
>  export MKFS_EXT4_PROG=3D$(type -P mkfs.ext4)
>  export MKFS_UDF_PROG=3D$(type -P mkudffs)
> +export MKFS_EROFS_PROG=3D$(type -P mkfs.erofs)
>  export MKFS_BTRFS_PROG=3D$(set_mkfs_prog_path_with_opts btrfs)
>  export MKFS_F2FS_PROG=3D$(set_mkfs_prog_path_with_opts f2fs)
>  export DUMP_F2FS_PROG=3D$(type -P dump.f2fs)
> diff --git a/tests/overlay/092 b/tests/overlay/092
> new file mode 100755
> index 00000000..39b4593d
> --- /dev/null
> +++ b/tests/overlay/092
> @@ -0,0 +1,167 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 Amazon.com, Inc. or its affiliates. All Rights Rese=
rved.
> +#
> +# FS QA Test 092
> +#
> +# Set and remove POSIX ACLs on files that have not been copied up from a
> +# lower layer that cannot write ACLs.  The lower layer is an erofs image=
,
> +# mounted with and without ACL support, and, for comparison, a writable
> +# tmpfs directory.  erofs must behave as the tmpfs lower (with noacl, th=
e
> +# lower ACLs are not visible), and removing an ACL that is not set must
> +# succeed whether or not the file was copied up.
> +#
> +. ./common/preamble
> +_begin_fstest auto quick acl attr copyup
> +
> +# Set before any _notrun, so that _cleanup never works on an empty path.
> +tmpfsdir=3D$TEST_DIR/$seq
> +
> +# Override the default cleanup function.
> +_cleanup()
> +{
> +       cd /
> +       local m
> +
> +       for m in $tmpfsdir/mnt $tmpfsdir/lower $tmpfsdir; do
> +               mountpoint -q $m && _unmount $m
> +       done
> +       rm -rf $tmpfsdir
> +       rm -f $tmp.*
> +}
> +
> +# Import common functions.
> +. ./common/attr
> +
> +_fixed_by_kernel_commit xxxxxxxxxxxx \
> +       "ovl: fix ACL changes on files from lower fs that can't write ACL=
s"
> +
> +_require_test
> +_require_acls
> +_require_attrs
> +_require_loop
> +_require_extra_fs tmpfs
> +_require_extra_fs erofs
> +_require_command "$MKFS_EROFS_PROG" mkfs.erofs
> +
> +# Layers and the erofs image live on a tmpfs.
> +mkdir -p $tmpfsdir
> +_mount -t tmpfs tmpfs $tmpfsdir || _fail "tmpfs mount failed"
> +
> +src=3D$tmpfsdir/src
> +mkdir -p $src/dir $src/dir2 $src/dir3
> +for f in file acl acl2 acl3 noacl noacl2; do
> +       echo $f > $src/$f
> +done
> +setfacl -m u:1001:rw $src/acl $src/acl3 >> $seqres.full 2>&1 || \
> +       _notrun "tmpfs does not support ACLs"
> +setfacl -m u:1001:rw,u:1002:r $src/acl2
> +setfacl -d -m u:1001:rx $src/dir3
> +$MKFS_EROFS_PROG $tmpfsdir/lower.img $src >> $seqres.full 2>&1 || \
> +       _fail "mkfs.erofs failed"
> +
> +# Check that erofs stores and shows the ACLs, and accepts -o noacl.
> +mkdir -p $tmpfsdir/lower
> +_mount -t erofs -o loop,ro,acl $tmpfsdir/lower.img $tmpfsdir/lower || \
> +       _notrun "erofs -o acl mount failed"
> +getfacl -cpn $tmpfsdir/lower/acl 2>> $seqres.full | grep -q '^user:1001:=
' || \
> +       _notrun "erofs does not support ACLs"
> +_unmount $tmpfsdir/lower
> +_mount -t erofs -o loop,ro,noacl $tmpfsdir/lower.img $tmpfsdir/lower || =
\
> +       _notrun "erofs -o noacl mount failed"
> +_unmount $tmpfsdir/lower
> +
> +# Print the named entries of the ACL of $1, or "no ACL".
> +show_acl()
> +{
> +       local out
> +
> +       out=3D$(getfacl -cpn "$1" 2>> $seqres.full) || { echo "getfacl fa=
iled"; return; }
> +       out=3D$(echo "$out" | grep -E '^(default:)?(user|group):[0-9]+:')
> +       echo "${out:-no ACL}"
> +}
> +
> +# Print whether $1 has been copied up.
> +show_upper()
> +{
> +       [ -e "$tmpfsdir/upper/$1" ] && echo "copied up" || echo "not copi=
ed up"
> +}
> +
> +# Run a command and print its result without paths.
> +run()
> +{
> +       "$@" 2>&1 | sed -e "s|$tmpfsdir/mnt/||g" -e 's|^[a-z]*: ||'
> +       echo "exit ${PIPESTATUS[0]}"
> +}
> +
> +test_lower()
> +{
> +       local name=3D$1 opts=3D$2
> +
> +       echo "=3D=3D $name lower"
> +       mkdir -p $tmpfsdir/{lower,upper,work,mnt}
> +       if [ -n "$opts" ]; then
> +               _mount -t erofs -o loop,ro,$opts $tmpfsdir/lower.img \
> +                       $tmpfsdir/lower || _fail "erofs mount failed"
> +               grep -q " $tmpfsdir/lower erofs .*,$opts[, ]" /proc/mount=
s || \
> +                       _fail "erofs -o $opts not in effect"
> +       else
> +               cp -a $src/. $tmpfsdir/lower/
> +       fi
> +       _overlay_mount_dirs $tmpfsdir/{lower,upper,work} overlay $tmpfsdi=
r/mnt || \
> +               _fail "overlay mount failed"
> +
> +       echo "-- setfacl -m on a file"
> +       run setfacl -m u:1000:r $tmpfsdir/mnt/file
> +       show_upper file
> +       show_acl $tmpfsdir/mnt/file
> +
> +       echo "-- setfacl -d -m on a directory, then create a file in it"
> +       run setfacl -d -m u:1000:r $tmpfsdir/mnt/dir
> +       show_upper dir
> +       touch $tmpfsdir/mnt/dir/new
> +       show_acl $tmpfsdir/mnt/dir/new
> +
> +       echo "-- setfacl -b on a file with an ACL in the lower layer"
> +       show_acl $tmpfsdir/mnt/acl
> +       run setfacl -b $tmpfsdir/mnt/acl
> +       show_acl $tmpfsdir/mnt/acl
> +
> +       echo "-- setfacl -x of one entry of an ACL in the lower layer"
> +       show_acl $tmpfsdir/mnt/acl2
> +       run setfacl -x u:1001 $tmpfsdir/mnt/acl2
> +       show_acl $tmpfsdir/mnt/acl2
> +
> +       echo "-- removexattr of an access ACL in the lower layer"
> +       run $SETFATTR_PROG -x system.posix_acl_access $tmpfsdir/mnt/acl3
> +       show_acl $tmpfsdir/mnt/acl3
> +
> +       echo "-- setfacl -k on a directory with a default ACL in the lowe=
r layer"
> +       show_acl $tmpfsdir/mnt/dir3
> +       run setfacl -k $tmpfsdir/mnt/dir3
> +       show_acl $tmpfsdir/mnt/dir3
> +
> +       echo "-- removexattr of an access ACL that is not set"
> +       run $SETFATTR_PROG -x system.posix_acl_access $tmpfsdir/mnt/noacl
> +       show_upper noacl
> +
> +       echo "-- removexattr of a default ACL that is not set"
> +       run $SETFATTR_PROG -x system.posix_acl_default $tmpfsdir/mnt/dir2
> +       show_upper dir2
> +
> +       echo "-- removexattr of an access ACL that is not set, after copy=
-up"
> +       touch $tmpfsdir/mnt/noacl2
> +       show_upper noacl2
> +       run $SETFATTR_PROG -x system.posix_acl_access $tmpfsdir/mnt/noacl=
2
> +
> +       _unmount $tmpfsdir/mnt
> +       [ -n "$opts" ] && _unmount $tmpfsdir/lower
> +       rm -rf $tmpfsdir/{lower,upper,work,mnt}
> +}
> +
> +test_lower tmpfs
> +test_lower "erofs -o acl" acl
> +test_lower "erofs -o noacl" noacl
> +
> +# success, all done
> +_exit 0
> diff --git a/tests/overlay/092.out b/tests/overlay/092.out
> new file mode 100644
> index 00000000..38852108
> --- /dev/null
> +++ b/tests/overlay/092.out
> @@ -0,0 +1,102 @@
> +QA output created by 092
> +=3D=3D tmpfs lower
> +-- setfacl -m on a file
> +exit 0
> +copied up
> +user:1000:r--
> +-- setfacl -d -m on a directory, then create a file in it
> +exit 0
> +copied up
> +user:1000:r--
> +-- setfacl -b on a file with an ACL in the lower layer
> +user:1001:rw-
> +exit 0
> +no ACL
> +-- setfacl -x of one entry of an ACL in the lower layer
> +user:1001:rw-
> +user:1002:r--
> +exit 0
> +user:1002:r--
> +-- removexattr of an access ACL in the lower layer
> +exit 0
> +no ACL
> +-- setfacl -k on a directory with a default ACL in the lower layer
> +default:user:1001:r-x
> +exit 0
> +no ACL
> +-- removexattr of an access ACL that is not set
> +exit 0
> +not copied up
> +-- removexattr of a default ACL that is not set
> +exit 0
> +not copied up
> +-- removexattr of an access ACL that is not set, after copy-up
> +copied up
> +exit 0
> +=3D=3D erofs -o acl lower
> +-- setfacl -m on a file
> +exit 0
> +copied up
> +user:1000:r--
> +-- setfacl -d -m on a directory, then create a file in it
> +exit 0
> +copied up
> +user:1000:r--
> +-- setfacl -b on a file with an ACL in the lower layer
> +user:1001:rw-
> +exit 0
> +no ACL
> +-- setfacl -x of one entry of an ACL in the lower layer
> +user:1001:rw-
> +user:1002:r--
> +exit 0
> +user:1002:r--
> +-- removexattr of an access ACL in the lower layer
> +exit 0
> +no ACL
> +-- setfacl -k on a directory with a default ACL in the lower layer
> +default:user:1001:r-x
> +exit 0
> +no ACL
> +-- removexattr of an access ACL that is not set
> +exit 0
> +not copied up
> +-- removexattr of a default ACL that is not set
> +exit 0
> +not copied up
> +-- removexattr of an access ACL that is not set, after copy-up
> +copied up
> +exit 0
> +=3D=3D erofs -o noacl lower
> +-- setfacl -m on a file
> +exit 0
> +copied up
> +user:1000:r--
> +-- setfacl -d -m on a directory, then create a file in it
> +exit 0
> +copied up
> +user:1000:r--
> +-- setfacl -b on a file with an ACL in the lower layer
> +no ACL
> +exit 0
> +no ACL
> +-- setfacl -x of one entry of an ACL in the lower layer
> +no ACL
> +exit 0
> +no ACL
> +-- removexattr of an access ACL in the lower layer
> +exit 0
> +no ACL
> +-- setfacl -k on a directory with a default ACL in the lower layer
> +no ACL
> +exit 0
> +no ACL
> +-- removexattr of an access ACL that is not set
> +exit 0
> +not copied up
> +-- removexattr of a default ACL that is not set
> +exit 0
> +not copied up
> +-- removexattr of an access ACL that is not set, after copy-up
> +copied up
> +exit 0
> --
> 2.50.1
>
