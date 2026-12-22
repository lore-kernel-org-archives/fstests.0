Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797907915;
	b=Ls1j5h1GjAJdW6g5I/xTUq8paT7J6cmXgoVkZFG3NQF9q8X7Sv8i1WiUXWt7BT1jh9Pc
	 8PY5nFiHUPvZUhzLpXw2/bbmth3ML1USBQ/tdCrRUltWZq9PPG9c4dzUAhsWKKhcsX7gV
	 x8ZtenX9aYaOHx4hsidn+X0yaOGvR0YaWLr4RY/yDkWmhbPIUYoxbf4pSZQe2eVd+Q9Iq
	 YcP1MjVnFv/xQ7KW3bhyq4vQgjpa/N7BKQ30XNipgWleE/h3Ti8mJFaPKOvjA6dEsFf9m
	 vfHnoXvBhzgNqLXpLRXTCYLjUfngTU+nQdbYsXhee8B5QQ5jEfyZqaY3zyevhEpm4vQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Turr9eiPC41Kxrr+3Ea7KDonwWsDs9DnBPdg7vvE9DY=;
	b=0hTW1fhiQpv4aFAJ5saYnyelODLBcY5UTUFkUN/+wzm82CQcIJl2XFlgjYzO7SOBLxSO
	 0HIEFjggQLy5oUJvDdjLkZheeBLW/Xvhg9jV36/EMtC5np7IjR/Om6BIWaLoVFA0cIkAq
	 DmyrY/6F8lQQL7ukqBp65UKM9ut6kfPHqOI6+rGsZ5fxHyWTv+EpiZtS+Va+ip2ljxOLe
	 MPSFVmgDLGLC2n/QX9a9ZRwGpB7Uye/7vJLn6tC5SPLBwq6TpeUgZ7QNVLBNATMGNBS+8
	 cE/UyVundML0m1/MQizWrHPrNd9sotvAmxDsNUyjxIJQVwycCvvEaGSAJBFXWw+9jUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tMUD2MTW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9BCD606A685
	for <fstests@vger.kernel.org>; Tue, 22 Dec 2026 02:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9BCD606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tMUD2MTW
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86646029333so58594a34.3
        for <fstests@vger.kernel.org>; Mon, 21 Dec 2026 18:51:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797907914; cv=none;
        d=google.com; s=arc-20260327;
        b=cOIp8llO18PWn8Hfx+ep2vrtx0tsk5P5jEdBfLV1OwUF5wlrDZHynVoAniSBwYYK3P
         8l77JAsYsuK/vO2P/27DRzAkK9KWwu8MdBOzjSKQh3YhW3Ed8tPkhAPWls4/Kr6AHwVK
         Pgf31wSCyay5hTf2GJz7LP/nyRqb4DdpW8gsrzObqPGKyezwPZy7yawPgfYa2e+kK8vK
         DnHM4ERORwyyjz3hu1O1MYZqfMoy7JiN4UwQmziskwiKsFsz4J1Gh40+jWukX0TMDlM9
         PRYFy/N7yQZhv7jZEBCksoaMN8nfTA9YCu29HjYLYgsiATWqR3dbJ+IxkiVQ0GeFgOx/
         VGWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Turr9eiPC41Kxrr+3Ea7KDonwWsDs9DnBPdg7vvE9DY=;
        fh=4tRE0Trk1VOwnBCEqmgXCFtP+y+z4wUr1fFYvt7R6YM=;
        b=WvWNRMizkAw05pKvy66bPRNdp4MJGd9YossGlRcCsD/ynefd01cU+lN+hlofnplMPY
         FwL3hXMrbtU93kcAzyt8p3r1lisPlgBo4UWCKDezhaIKeooPUuASHtuGQgwjxQd3wMtx
         GMvz7vUfRWjdBla2xAyVZLv3D5u1qP052tTDf3yZTx7xp0RdFmulLavo0X3g9Ne0MIK+
         T4dJn1YTnLYViPbEQD8YulG37V/FBt+4xIu9OuVEme8pSRMLHMfwNS3+91iHiBjBmK0X
         cSNAEs0nar/cM4oNHxFpO4VYGD/KDnQI74mRK8FqwW/HlraRUCx/mgafWviwzpEvXFgo
         kJzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1797907914; x=1798512714; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Turr9eiPC41Kxrr+3Ea7KDonwWsDs9DnBPdg7vvE9DY=;
        b=tMUD2MTW7TlvA0dOEckgTA16MfB5jyeCrkdSLUFrwbMt0SDR5EZnkSOYetJnQZaAJ6
         fla6YuhA8bxCbJuMphyWVo+DRoU+G3u1KV6qGxzOSBDlOLLjdjodmQQhNhjz3vnCZZC/
         /bJPPlBl0z6R3U5kqAAPqelIR1kklJzPAQYu9kI0koPjMQQ4Rz31LTbIbiezIn3HeNtq
         5mXS1OgajJP8AA91dl8NJQgikADcy/VSDHK6Hlx0sN1QMSB7KzTu48oyGaGspNkJlFmF
         kQkwx4nkQwW08FrxZmBeoLe8CN4dQ0ERl8JsGOfluaOiJKBduASpaG9YfMHLrknhUS2Z
         bTyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907914; x=1798512714;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Turr9eiPC41Kxrr+3Ea7KDonwWsDs9DnBPdg7vvE9DY=;
        b=FHZW3Uf64zQKZGC/9zzzKCSa/7EEhiSffY9blGYivqDPz5D0/aNJcIZvSGIqLWgcLw
         6oUfg9ZNX+P0Azht/JR8cWNcL2HJf3MuVhBYK3kNLBD6Rzc302v+xNwcYtYvxNpWHuDj
         CQ6fba2YwZVGSy/fvQ0Jxu2Rl/1C2GjHJBYLo1YRNY4NO3428AnWK+eU6wVPoSqzADOl
         Abp3EYIRBsAkgHGSUmrzHJqqRuoksPU34jD1qfIp74tg8nx2WuMiIqI151oY4y08Tmui
         lE8irH0TTNSbkb00Jwmz/UGwLGIOxj2xBJbgLWcg323EIVUBVlgtsBxGae6vteUW+1tl
         KZMw==
X-Forwarded-Encrypted: i=1; AL+hErHi89KZxEIfmvhSgqaPi7Kiwa+Tje8gpWUV7b8sfOjplCWGJx+N7gcEv6ICDwX53WqAYa42B74L@vger.kernel.org
X-Gm-Message-State: AB4q+uFFRc4xeh4osvZ4UWCJmkOA7wAibpTLodP6yCoNyezliz8NQQlT
	oJ9v/jcl0Uf8Fd/oJKaZ4o+sFF+XgBCdl1/zrtwyHZlUpD/UNE89/mbFfhjh98oBg3icMDieS8y
	dokOoQIVjCueHTKZmOKabe0QfdJyb9+Pm+AH1WqxtuXM=
X-Gm-Gg: AZFdTZd6RnL8jNptcxq/ep/4o05vn7t3Bt0k2mGxd+Ge34Gu6md9zz8BYphQYVLbMQB
	O/C6KGDpyG1ykh9FuShxbYsCAcTdFKNOEXpkKKzTrQQw45RTTW0QzoI+EoM3tZIEkgooPO8XO+u
	J/pILqgIF6RUphlh20RAARb3+QIJn8Agr+x85m/Fw9tXGyQVpjtuZ8E0IyhfAKE+72F836d/+re
	TPtsvKWWG6wpvfs14AgHRPQOEB9mj7ChcVBvqJ3QimxNlMoH3YOkpZVWqPH5bCLOzCpBwrB+jx+
	mRw65PaHRJ0ZrOfnR7GffmmKiPTksRovTzJefAQXFFIPqM64UFgG1hBYliS93kFI2icYeskEWdJ
	tnhLE5bumiqiFh53ydM3uECmkOxFaq0oy6lHulVuCOp0hH2Lb9/Ez64wk
X-Received: by 2002:a05:6808:1a02:b0:587:6567:e7 with SMTP id
 5614622812f47-5899cdb87f7mr1153985b6e.4.1797907913811; Mon, 21 Dec 2026
 18:51:53 -0800 (PST)
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-generic-kill-zeroing-v3-1-b916184ef4cd@northecho.dev> <sashiko-outbox-283617@kernel.org>
In-Reply-To: <sashiko-outbox-283617@kernel.org>
From: Christopher Lusk <clusk@northecho.dev>
Date: Mon, 21 Dec 2026 21:51:42 -0500
X-Gm-Features: Aa3M54oPxYFfKcBKkSjXfnNmQrS5qsIOCf-QLiwLRkf4KuHd6ANFJEOnu7iYMWE
Message-ID: <CALgo1C-ggJJhpbSVo1xA41oN97fDfy2Qq+10oT5SeW4pF=+6=w@mail.gmail.com>
Subject: Re: [PATCH v3] generic: kill a truncate just before it zeroes the EOF block
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, tytso@mit.edu, 
	zlang@kernel.org, fstests@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 22, 2026 at 02:14:18AM +0000, sashiko-bot@kernel.org wrote:
> - [Low] fstests: writeback race between pwrite and dmsetup suspend in
>   generic/816

Right, this is the one from v2 that I left. The window is the time
between the pwrite and the suspend, and the test fails rather than
passes if it's hit. I can retry that step when the truncate doesn't
block; I'll do that in the next version if there is one.

Thanks,
Christopher
