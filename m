Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779729;
	b=DZt6NgKT6+9EcUEYcwzuSTBZn55zkCFpwuemHvt+ExQysSEtY8+XqI63yBA7PqnQmWqz
	 fARDgkk587ejQb/QmmLTyUPlRv+0l8N97B9UM0J342q2EOqqaeDxv+O++jIxvfJBqVuT0
	 I9nWAr7H5dAlXH4bw6SKbyi/cfnmbh4SPOSQEbyix+z2ZEGdq8MzPWWhTdUb0o5nv50df
	 tkQ62Mo0XMggoWKxj27iJwnDFzckYOB11Aavx5kCMXBQfJhJaVmDDFDrLi77t50cgEXKt
	 MLkqiqXq4VbPkzyErJ5zs81dBcoOQPThbYBRChcru/BB5P3eUm0orNtzeH8inSf9qvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DAkxv+/VwVFZ6rcD1CoK+19jxQZSswhJn5823D9J8ik=;
	b=aXZ3NmSCXvPTKLZZL7whLvgayVqsErM2OriJ3PoJWaEJNjbsAit4nms2FaLp7wdyfRp8
	 zMRt9AAmQ7f8/M7LPPAm+risKaA6VsPIlcpCV36g4Spf59rokQaqoEJLRzcjjsTNtI27a
	 rmJex8Cp1Kgquw6wl2e6YiSpuRT8z0FthOZLA71MQK91WwPyJRCLAL7jIz2oFl/u56b4e
	 irn2JZFfMZwp3W8/I2lEW12aPoaCV+IHjMuCJG8LpdeHCI9TRaMXLNfGYhkgPRgDzgIIc
	 p4VNo3c4LrfbFokC3WAoSjubCxfKW6OKxdw9fbpufPyWknXlzyF4ZazCetT0q4VwgjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WA/mAeei";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A4D606A325
	for <fstests@vger.kernel.org>; Sun, 20 Dec 2026 15:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21A4D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WA/mAeei
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5235be7be9so487034066b.2
        for <fstests@vger.kernel.org>; Sun, 20 Dec 2026 07:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797779727; x=1798384527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DAkxv+/VwVFZ6rcD1CoK+19jxQZSswhJn5823D9J8ik=;
        b=WA/mAeeicUySLwXIiXDmfkhpnGUYARHIW6A8Bb0CVEJ/YsYG5JVMLqH16gPSIR+8jJ
         PyGJ8bTlQMNK0d+Ppz3LqNJs4xbmHahLM4r6p1n0yYwuRLyIuChh2w8bjs8GD0l4G8xF
         IBrznfinpmCuhFv0a59ODOqoQmDYETB88PYDfOJ9Cjxl52PMPOHA431nYRCCDsM2lt+R
         OCYLuBcUE8cUtfWFE89TjHoZ3DncF7orwiQZMKdtUgj1oZqPGbVjXb+w27Xa4w/Po05v
         ARexNN364bW7g8ogFjE4+Tdm+FRiLy3EJqQMtLhklbmzhc2BtHqrmS5kgZNeUrayedFB
         PHAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797779727; x=1798384527;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DAkxv+/VwVFZ6rcD1CoK+19jxQZSswhJn5823D9J8ik=;
        b=DfYYhZZYRiuWQvCOBep32gfajKAIMIPLkytu/RfVN1uLTwPb+q7nmAfugGfkUNbKmA
         NmRh8TyUaeZH0eq/hogVfE2tJQkYs6JVAyzwcWvxb4kXoe68Ds1mlcUqwWCBO2aZUT4N
         fjKk/Kyi2bTh6kWFr8OxC0uFc+0jQaQH7x9RqmGOxgxtCNlww0j6Rasp0new9kMKjypD
         aBEgD8aHq7pYJhs/faQ6Kec1/WXwf9/Yg54pQyvt+F07y7ZvqD/FqPZQqR/xWWbRa15W
         m4dgubpyXpytOFCoIpa/4T6aoptmFb8/gL9aviP5S6SO1JkandNwaxTIZkktTsT7Ygyb
         fJuQ==
X-Gm-Message-State: AB4q+uGb8mGkMouiPl6F8EdJOv5PtySkD+GeT7krkwJAl99bwQA+Idyy
	Mx4ThjhosTVmCyuPWrd2Q0+SaonSCfldAwPFZxUvrgr4FRBEfdVNZCW9719H+Zg/OBY=
X-Gm-Gg: AZFdTZcA6GEmzxlRivMIRJwtsZNR+YaqKypoTC0gN96SaPTYCoJEfVudUic6zrS96t5
	HP+abF8i9Raf6PdlHoAxTJglzGKLDYqs4/2P6wRwriJcXfBlDVGGooeRYmfroOfksNQIwJWJjMR
	MIyej9zTW0ENCz+0Y4VI6hYWWAPYV6/73zAG+g2nUNIooQ0D8Y+YYtsmUcJgxo393cbyd8H9H9Q
	Ye6TqbzN/jFD7lpD/xlpEZeHCDGBoOnCSRZwq+hn7CuPaMMP0ZdsBFnvPDuJASYhZ+uks7rhOyZ
	7wmSkbfHDKKXd1Ll+mMk2tQYsrk1NR9wxSU6w987cG1ylk+iCxddzdYfs55hzYpj4qpmIabobjm
	OdOJptuNARGB8CeYEdj0jX45/QZ9o3dH72Qw6w+w1zi//rMMqsCeDbMji/swo3b7mEzDqMuPi8E
	QdndAU5TRjhDD31wiMnclMsw5gjKuYYKzzY2Zbofc3WrSzreehKnqivaGE0F1CGYvJ2m7y+xzjN
	0N3Yw19nFgQv7H7qqxyFj+LLyy6F5/9Ab6zQIo5xmnDitVO6UwhHTQ7edhFnHMxaD4K3hksix69
	xOdESSkdBbmRUyEIsVvSr9bs+3PERnjvQ/BveCLWIOvIsCexssHCVM+uM88VSWPvpdHl94V0w7L
	RBvSmO8021vKo90PSGUCjJoVAMzbso959
X-Received: by 2002:a17:907:9628:b0:c40:80eb:c543 with SMTP id a640c23a62f3a-c599c20d798mr256820366b.4.1797779726945;
        Sun, 20 Dec 2026 07:15:26 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e45sm113786166b.4.2026.12.20.07.15.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:15:26 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>,
	linux-unionfs@vger.kernel.org
Cc: fstests@vger.kernel.org,
	Zorro Lang <zlang@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Jori Koolstra <jkoolstra@xs4all.nl>,
	Gao Xiang <xiang@kernel.org>
Subject: unionmount-testsuite: update required running fstests --fs overlay on v7.5 for-next
Date: Sun, 20 Dec 2026 16:15:25 +0100
Message-ID: <20261220151525.158578-1-amir73il@gmail.com>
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

Hi All,

If you run the fstests union group (-g union) on linux-next or vfs.all,
overlay/100..102 and overlay/110..113 now fail with:

  /vdf/union/m/a/dir101: Unexpected error (expecting Is a directory): Invalid argument

This is an expected result of kernel commit 4593e2ce0ca6 ("vfs: return
EINVAL for O_DIRECTORY opens with write access"), queued for v7.5,
which changes the errno of O_DIRECTORY opens with write access from
EISDIR to EINVAL.  It is not an overlayfs regression.

Please update unionmount-testsuite to the latest master (419fc7c) [1].
It moves these tests to the skipped weird open dir tests, so the suite
passes on old and new kernels alike.

Since the last announcement in 2020, the master branch also gained:
- Support for user defined mount options (UNIONMOUNT_MNTOPTIONS),
  where "userxattr" implies --xdev
- Support for an erofs lower layer (thanks Gao Xiang)
- Skipping of non-reliable tests and tests whose results depend on the
  kernel version, which are not overlayfs specific

Thanks,
Amir.

[1] https://github.com/amir73il/unionmount-testsuite

Amir Goldstein (11):
      Relax layers check for older kernels
      Add support for user defined mount options
      Let "userxattr" mount option in UNIONMOUNT_MNTOPTIONS imply --xdev
      Allow user provided options with or without -o
      Auto enable xino also on kernel < v5.7
      Skip non-reliable tests until they are fixed
      Merge pull request #6 from hsiangkao/erofs
      Skip weird open dir tests
      dir-weird-open-dir.py: adjust to upstream kernel
      dir-open-dir.py: adjust to upstream kernel
      Move write access open dir tests to weird open dir tests

Gao Xiang (1):
      Add support for lower erofs

 9 files changed, 182 insertions(+), 108 deletions(-)

--
2.50.1
