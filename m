Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514237;
	b=2wkifPwLlRNH+lh3XHcH8MPnDclb5HIsoZfJS/xqpocMactjigQXNxP6Nm8nsCRq+S5x
	 l6k1E7SzL9WvR3H9s9Z4D+FbDwu4UYi0y1SizA9xMSgNnSvUdJT4CIMTfXVNMhhQ7KKV1
	 JTp+2V9AlHsGKYr9FjjxOxM8Gkrliw/DPhh6WWWEvjUdcYaitMRaal5UQ8lnVKhancKxU
	 a2IoSWOXfOMYR+OhsqsXbHe70i5wxORA+g5PHrdOIbhGknHWNGERTlf3v0+28irYgyxs3
	 LEfdzz3lXnHn0beiDMx39+Rm0uUacXg76UEinkOZDrsUGFz7QvKG8nFN3pnJWJJzhLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NZ4PlmiiwGng7T6L2kVea37UED7tjcoKUvH8iXy5bTE=;
	b=tolWEDBe/XgqbLUW6X+vbPW8YLiIG9GwP2/Z+ANQuJOO7JOd6e3gIS9zAfYGoyaAzNfW
	 8WCECfScVyxB8I/3IMFFh/wLk33zGAgxOcDaIbyH35HTMR8sJdlAdEaiJ4d15lnoKzHDK
	 tIpF5YCvWl2bM1JKoqkeME+wf6Y9ExMQJmMPr6YrHMZD1DllFIl7jIatp6fu0ylfy1O8E
	 6zZ4gSJPVOwp8Rdq9Ozg2hUoFkpKVSBMxmgj0vSCu0A2FiBcN6X0+rBQZKB/ldxS13NSe
	 va+hkemvcb1h/d7vCUSaxaYK3VIwp0IS2vlXYBDC1qxWt+P+hBYrSx/TC6mFvRFdWfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/iFSt5D";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696E9606A32C
	for <fstests@vger.kernel.org>; Thu, 17 Dec 2026 13:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 696E9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/iFSt5D
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c92a83cbb1so1066571a12.1
        for <fstests@vger.kernel.org>; Thu, 17 Dec 2026 05:30:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514236; cv=none;
        d=google.com; s=arc-20260327;
        b=BB5mH79aTNYnu/xL/iznIFojRlkmbDULa4FwI9C+Uy0YqRk9fqCxuySeUJb13SsWnK
         3nUEm6aFmuEFdO6qq8wPy8pkBVkwxfeW9cwV2UI1MJQETCR/U/gWXC9kpx1EyYp2hvwc
         2lPwxSCKAwczOuUwIaeUjEhmgbWSAP5G+KGurrIppNDyWF3hCpZj8gLEyEQxMcQtrF2V
         IfD+yaZihCTJGWZOg99vnIXrsL0H6i+w9Tc0ZvMNLY1fu20uFPxtArVMDrzHfUYdwt1W
         hNfA9THpT5GWdZcLDDmpuWN7orYIGTCm0UGP7W0R2ZF4IzW/RzvA7d8REqc6iS525It7
         jrgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NZ4PlmiiwGng7T6L2kVea37UED7tjcoKUvH8iXy5bTE=;
        fh=s6Z80DEIKlrMArw7OrhC1rik9ScaBtlRNjesAobm0OE=;
        b=gXJvzq2GFjHpyE0CeWVVJyKIcrr6sYyr1y+HsDzPRRF3UXc1ag592OE9WXzGJQ4M9r
         FXymwagbl9oWdjKfwZzieZefMnk1T9ugCrCYFr9Pqi9Q12J9d783oZ6YPtyF4rtqwASJ
         bISp1vDwWFruvdJwRN/zDxf/SFC9kjXj85t7gSs751+raJcmttnrppw1tO/cYWcawHWO
         rcWL4lBvls1KQ5P+5VUuhkz0FvvrlQgjIe1DMoY27d+nGhXCgtsJr7jhXxYE0ARsQVK2
         +X9vKjl5JIhKgn0jNOFBmDqDHv315wz8+gxmPOuX5PvyCwAj7vbRxiX1rqL0x7aC1enk
         2RoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797514236; x=1798119036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NZ4PlmiiwGng7T6L2kVea37UED7tjcoKUvH8iXy5bTE=;
        b=J/iFSt5DoTOIBMEiHw4kAMG9Tk+A8zlyfFeVI8C/o7ItBbDfPkZc7V3Dj4HVz+LwNR
         Xyc5B6SiRAZpcomU7FKD3KSP/ZkAiM2a9VavYrGVgj2teuXnRTv5gg+UpGWLsGV+zzgd
         fBQcR0qOwGqwPXqtSdlQDMZwqZo35jGke/hoFdBuFtXt/r9ydEckWwzVzpYAwHc/baQ3
         LAhd+/Nn+Szcz7rKq3MJRoZ1Y37CrIL+XTfB3N8Jk6tItf2X+YAGwYnFHd6EdNYT2LiT
         JjG1IUTVaWEjy/ttg0ztl6123ozGOik9/+YLXfsbhnrZFL7faQdHpxbhIoeavxQwm2Qz
         u7wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514236; x=1798119036;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NZ4PlmiiwGng7T6L2kVea37UED7tjcoKUvH8iXy5bTE=;
        b=CoLdXm9jY6oo95saJFEsRbpBOqnLHzcPiAA9ITGeQNKOHtoHAfNr3tvaINw1gjhPkd
         usa5oe7x9QujMRcti4O7Qb4/dpB11XhesAvn60CRSxStEnRmC3wPTwMKjgPwPBEVR7wO
         VQIUkBei0u8xHnmaXW4indIY2bbA31U2semCO+3SmUXeJzlfQwGFY35ei4Ks3Cbtycj9
         5lBjMsHzSpiFMKfzzUYj1ApWdiiLd9RpQLN7nKl0w2DlHq32tKFa7Zx2w5IJZEfg4ays
         JdBQnnALLoNFegSKnzEm7nDqGQ5xJ7cjeQ9RP4PRut1PxdPrdzBOW3ibb304kofRscgS
         V+sw==
X-Forwarded-Encrypted: i=1; AL+hErHBCpFyX7OCls2/08XKmUcoGU81BhZY0jPu+6mVsBlmccnt1NVPYRB+wlBjvdKmTGHSZsaqO3uE@vger.kernel.org
X-Gm-Message-State: AB4q+uFdv21l4tXhbwrXTrLZwCSvyAyjXfBSeb1kan+WlH5TUVcXBbyW
	6UZ+3VuxJ80nhYVdAOXChdF0zcaMJhIajX1XCCRFjVNTd0QH9SiEU/gpq/fDyICxRGfkSog7GIm
	x2rxf3RMQchO9Z4XsTfk5OGZUuAZPLPw=
X-Gm-Gg: AZFdTZeJg3pSW9gNZjbOrNJ+oNGGCOyIWabT/X5NivsxG92tZCvi003ixkKz0DDqTsP
	b9jSKqlXxdk3VBwkIL/iwYizGLrt7ekgiWTIPrAepLddEwdtK2T3bnQUSuGxMAUni5TBV9QweJ1
	YO1SaSMtrqeyJd5EQROznt9cPm+CuyvfanJV5ZUJafainfN8TbllBeagj1y0QgWriwQHBVFhHuH
	RU8hoMoojdF90Zx8Zsu/jcY7vaJ0+LRrSWMQmtoU+qR7BKNz8Fic8H6zxWRK6VrbYjC9HrolWBV
	xYXIBn+ftdkDPW2LqqxTSfF7zf9fAhS3CaUgkDNT+5YgT8uZp9biEV/Op8n3+WyU96ZfrUfvxm8
	cHPgIXsP46L/LNhMm9U5/WysDENhQ9w0qliuopg2/Nw+VGbO3t1o8Plu9jaB9tGc0P0A1/oUcBB
	PrbcY7PJEAW44UxG4=
X-Received: by 2002:a05:6402:2489:b0:6ba:12e2:46f2 with SMTP id
 4fb4d7f45d1cf-6cb339213aamr1276558a12.8.1797514235263; Thu, 17 Dec 2026
 05:30:35 -0800 (PST)
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214052929.3854084-0-zlang@kernel.org> <CAOQ4uxgf8wR+kvPNPoDy2mmXREqc2CsPKsc7tnhqeTaKjneOcA@mail.gmail.com>
 <ayPKWRLsooCE3HGs@zlang-mailbox>
In-Reply-To: <ayPKWRLsooCE3HGs@zlang-mailbox>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 17 Dec 2026 14:30:23 +0100
X-Gm-Features: Aa3M54oyXVZga5Q65Jy79gw7OkY64_kKBsAXNU0ZjtFr2qukCFfWJUW0cvSRG2Q
Message-ID: <CAOQ4uxgpWSEmBS=VTg+psVLowv9oXuc-=A9mByGBnoSR1_G-Rg@mail.gmail.com>
Subject: Re: [PATCHSET 0/3] fstests: generalize overlay base fs architecture
 and add nfs support
To: Amir Goldstein <amir73il@gmail.com>, fstests@vger.kernel.org, linux-nfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-unionfs@vger.kernel.org
Cc: Theodore Tso <tytso@mit.edu>, Luis Chamberlain <mcgrof@gmail.com>, Jeff Layton <jlayton@kernel.org>, 
	Chuck Lever <cel@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:04=E2=80=AFPM Zorro Lang <zlang@kernel.org> wrote=
:
>
> On Wed, Dec 16, 2026 at 07:50:17PM +0100, Amir Goldstein wrote:
> > On Sun, Dec 13, 2026 at 10:29=E2=80=AFPM Zorro Lang <zlang@kernel.org> =
wrote:
> > >
> > > fstests currently supports managing an underlying base fs only for
> > > overlayfs, hardcoded around OVL_BASE_* (OVL_BASE_FSTYP, etc.) and
> > > FSTYP=3Doverlay checks.  This patchset upgrades that overlayfs-only
> > > mechanism into a generic upper/base fs architecture and uses it to
> > > add managed nfs support ('check --fs nfs').
> >
> > Zorro,
> >
> > I like this very much.
> > The generalization is so much nicer than all the scattered if overlay
> > conditions.
> >
> > I won't really be able to review the patches one by one, but I skimmed
> > over the diffs of each patch set and they look very nice.
> >
> > I also ran a quick overlay run and found no regressions compared
> > to the baseline, so feel free to add Test-by and/or Acked-by for the
> > overlayfs parts.
>
> Hi Amir,
>
> Thanks a lot! Generalizing the base fstype is something I've been wanting=
 to
> do for a while. Initially, I planned to fully abstract out the base fstyp=
e
> layer with BASE_FSTYP, BASE_*_OPTIONS, and corresponding helpers, complet=
ely
> symmetrical to FSTYP, *_OPTIONS, etc. However, during development, I real=
ized
> that approach was overly complex, had too wide of a blast radius, and wou=
ld
> break a lot of existing usage.
>
> So for now, I'm trying to preserve existing behavior as much as possible =
and
> keep the changes manageable, and we can revisit further refactoring later=
.
> Since overlay is the most affected by this change (followed by tmpfs), ge=
tting
> your confirmation is a huge help.
>
> I'll wait a bit to see if there are any review points from the NFS side o=
r
> others, and if not, I'll look into merging this into mainline with your
> "Acked-by".
>

One thing to note about the blast radius.

This change also affects test runners which are built around fstest,
such as Ted's fstests-bld.

I had to apply this minor patch below to fix it.

I imagine other test runners such as kdevops might need minor adjustments,
but this is worth it.

FWIW, both fstests-bld and kdevops already have their own support
for testing with local nfs server and AFAIK the nfsd maintainers are using
kdevops for CI nowadays.

Thanks,
Amir.

commit 0a2d0d6045949399aa39739df9893f126ed9370e
Author: Amir Goldstein <amir73il@gmail.com>
Date:   Wed Dec 16 19:03:47 2026 +0100

    test-appliance: export BASE_FSTYP for overlay

    fstests is generalizing the overlay base fs config into a generic
    upper/base fs model and renames OVL_BASE_* to BASE_*, without
    transitional aliases. Such fstests ignores OVL_BASE_FSTYP and only
    finds the base fs type by probing TEST_DEV with blkid.

    Export BASE_FSTYP as well, so the base fs type stays explicit with
    the new fstests. Keep exporting OVL_BASE_FSTYP for older fstests,
    which never read a plain BASE_FSTYP.

diff --git a/test-appliance/files/root/fs/overlay/config
b/test-appliance/files/root/fs/overlay/config
index f252a70..422f78e 100644
--- a/test-appliance/files/root/fs/overlay/config
+++ b/test-appliance/files/root/fs/overlay/config
@@ -100,6 +100,7 @@ function setup_mount_opts()
     fi
     export OVERLAY=3Dtrue
     export OVL_BASE_FSTYP=3D$BASE_FSTYPE
+    export BASE_FSTYP=3D$BASE_FSTYPE
 }

 function get_mkfs_opts()
@@ -136,4 +137,5 @@ function reset_vars()
     unset OVL_BASE_SCRATCH_MNT
     unset OVL_BASE_TEST_DEV
     unset OVL_BASE_TEST_DIR
+    unset BASE_FSTYP
 }
