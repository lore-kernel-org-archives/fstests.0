Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997919;
	b=rDLaXY8Nnmg2y8sW/Yxlw+R7anUyrWbdrvOCEEdUByoQOeSXeVOU2JkmC8IFySKZQcK2
	 RB6iXuXVjr8cpH637QbrcLMJpMAfzkYG8LwcKmYadgKLyGPJl4YgGSp0YQf83WdZocrEq
	 EvpJp7sGy+dBcWmZQvaPDhWK8D0ebUgkZ1rl2aTnmBeQLvFkmSbSNL7iORZQM0u/Zq+YS
	 cpI0wHOAGaaZkrqX/+K7QasWfkAMTWFa1P2g3ie0xP+QPTJ4dSNT0lgffTZuR4CboCwCw
	 P7Wvqt394XHXY4bN0lYS6FD1c3y47SOfmjFAektmZWNpWksNTn+Fllt5kf0CWQyTz5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997919;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=JYvOusxrjhutZv+utk7P698u+ZA2xvqYNtvXu9gVXBg=;
	b=4DiN5NfVKIDdDq60MJxdb+jkN55/r6P9Qcw2uH8wgpVdgDnjqA23vMt4hsfrAcbpF0Ub
	 yCWW6eNiO+FsXLNtGfV80Zn0XNtRBksAzG5KIXSs/2paHH3CtYnuourpt2KN0qeQUA+nk
	 2Iq1FpDy2rJF5znVNTDBedn5XK88oHTCThwhVIMKTlW2PqTnVkuQKiHD6U0q8D+ZNbvKt
	 e94+APutd7WU4sfjLbT2+heFQVMnappenaKe4GGGHZpgYMUtbBkS00T3Aw3K/GhQhAkAT
	 FjHZmUxdIOrIQ+8Me4dUSd72VmVx2+bp3/RwRGTevtNDLtqWLG4Q49zxwNq1JbrRWmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vdQwIN13;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=COcKlEu+;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vdQwIN13;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=COcKlEu+;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FA8606A31A
	for <fstests@vger.kernel.org>; Fri, 11 Dec 2026 14:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89FA8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vdQwIN13;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=COcKlEu+;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vdQwIN13;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=COcKlEu+
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id A305A1F8BE;
	Fri, 11 Dec 2026 14:05:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796997916; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JYvOusxrjhutZv+utk7P698u+ZA2xvqYNtvXu9gVXBg=;
	b=vdQwIN13XeVNfpM+wBwj8JO+zuFb0maXpd46GJ7bQMfQh5UzNHTPhavzNkwgrx1qJKPjf5
	2GI4FA+SyCe+Vftg1IkFhq4VvggY+/3jxAdVuTmHhpCOQGq04W4Q/s3QHW0pL+2hAhxNLd
	S+RGRy4DmK9V0jlPewE2glv0gNZwlnY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796997916;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JYvOusxrjhutZv+utk7P698u+ZA2xvqYNtvXu9gVXBg=;
	b=COcKlEu+n3kDoUTqSDrAzUk/ypSKtCQwKIhsfSWi8FBvU1q2zW+AWTbqWnPY6q6Xwz8nhf
	yu9wxiO8q5JAYfDQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=vdQwIN13;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=COcKlEu+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796997916; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JYvOusxrjhutZv+utk7P698u+ZA2xvqYNtvXu9gVXBg=;
	b=vdQwIN13XeVNfpM+wBwj8JO+zuFb0maXpd46GJ7bQMfQh5UzNHTPhavzNkwgrx1qJKPjf5
	2GI4FA+SyCe+Vftg1IkFhq4VvggY+/3jxAdVuTmHhpCOQGq04W4Q/s3QHW0pL+2hAhxNLd
	S+RGRy4DmK9V0jlPewE2glv0gNZwlnY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796997916;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JYvOusxrjhutZv+utk7P698u+ZA2xvqYNtvXu9gVXBg=;
	b=COcKlEu+n3kDoUTqSDrAzUk/ypSKtCQwKIhsfSWi8FBvU1q2zW+AWTbqWnPY6q6Xwz8nhf
	yu9wxiO8q5JAYfDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 271F1134D6;
	Fri, 11 Dec 2026 14:05:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id e3guOhsDHGsQbAAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 11 Dec 2026 14:05:16 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 9DD0FCA1F4; Fri, 11 Dec 2026 15:05:15 +0100 (CET)
Date: Fri, 11 Dec 2026 15:05:15 +0100
From: Jan Kara <jack@suse.cz>
To: Christoph Hellwig <hch@infradead.org>
Cc: Lukas Herbolt <lherbolt@redhat.com>, zlang@kernel.org, 
	fstests@vger.kernel.org, Jan Kara <jack@suse.cz>
Subject: Re: [PATCH] common/quota, generic/234: filter unrelated setquota
 errors about /run/user mounts
Message-ID: <iw5jj3tbhyb3fndwkuoqjme5mw4iarl2d6755pe2wmioz7assr@qodgls4b3jjo>
References: <20261207134201.2986157-1-lherbolt@redhat.com>
 <axuTJrmelJnd3DwH@infradead.org>
X-Mailing-List: fstests@vger.kernel.org
List-Id: <fstests.vger.kernel.org>
List-Post: <mailto:fstests@vger.kernel.org>
List-Help: <mailto:fstests+help@vger.kernel.org>
List-Subscribe: <mailto:fstests+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fstests+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fstests+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axuTJrmelJnd3DwH@infradead.org>
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	DKIM_TRACE(0.00)[suse.cz:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: A305A1F8BE
X-Spam-Flag: NO

On Thu 10-12-26 22:07:34, Christoph Hellwig wrote:
> On Mon, Dec 07, 2026 at 02:42:01PM +0100, Lukas Herbolt wrote:
> > When generic/234 runs setquota against $SCRATCH_MNT, setquota may
> > iterate over unrelated mounted filesystems and emit errors for
> > mountpoints that do not support quotas:
> > 
> >   setquota: Unable to get a filedescriptor from mountpoint: /run/user/<uid> ..
> > 
> > These errors are emitted on stderr regardless of the filesystem
> > setquota was actually invoked on, and they cause spurious failures
> > (and golden output mismatches) in generic/234.
> > 
> > This is typically observed when generic/234 runs right after
> > generic/233: the earlier test leaves the system in a state where
> > setquota's scan of other mountpoints (notably the per-user
> > /run/user/<uid> tmpfs mounts managed by systemd-logind) starts
> > tripping over quota-unsupported filesystems, so the noise shows up
> > in 234's output.
> 
> Not totally against a filter, but shoudn't we fix this in the quota
> utility as warning about an unrelated mount seems not very helpful?

Yeah, Ted actually already sent me a patch for that about a week ago. So
once I release next version of quota-tools, this should be fixed.

								Honza

> 
> > 
> > Add a _filter_setquota_err() helper to common/quota that drops these
> > unrelated setquota complaints, and pipe all setquota invocations in
> > generic/234 through it. The quota operations on $SCRATCH_MNT itself
> > are unaffected; only the noise from unrelated mountpoints is
> > filtered.
> > 
> > Signed-off-by: Lukas Herbolt <lherbolt@redhat.com>
> > ---
> >  common/quota      | 8 ++++++++
> >  tests/generic/234 | 6 +++---
> >  2 files changed, 11 insertions(+), 3 deletions(-)
> > 
> > diff --git a/common/quota b/common/quota
> > index 5d351fdf5bec..773aad9a9e1c 100644
> > --- a/common/quota
> > +++ b/common/quota
> > @@ -175,6 +175,14 @@ _scratch_enable_pquota()
> >  	esac
> >  }
> >  
> > +_filter_setquota_err()
> > +{
> > +	# setquota iterates over all mounted filesystems and complains
> > +	# about unrelated ones (e.g. /run/user/<uid>) that don't support
> > +	# quotas. Filter those out.
> > +	sed -e "/setquota: Unable to get a filedescriptor from mountpoint: \/run\/user\//d"
> > +}
> > +
> >  _require_setquota_project()
> >  {
> >  	setquota --help 2>&1 | \
> > diff --git a/tests/generic/234 b/tests/generic/234
> > index 4b25fc6507cc..1f04c772dc29 100755
> > --- a/tests/generic/234
> > +++ b/tests/generic/234
> > @@ -36,7 +36,7 @@ test_setting()
> >  				type='g'
> >  			fi
> >  			if [ $OP -eq 10 ]; then
> > -				setquota -t -$type $j $j $SCRATCH_MNT
> > +				setquota -t -$type $j $j $SCRATCH_MNT 2>&1 | _filter_setquota_err
> >  			elif [ $OP -lt 5 ]; then
> >  				ID=$((($RANDOM*32768+$RANDOM)%$idmod))
> >  				if [ $UG -eq 1 ]; then
> > @@ -46,14 +46,14 @@ test_setting()
> >  					SETGIDS[$SETGCOUNT]=$ID
> >  					SETGCOUNT=$(($SETGCOUNT+1))
> >  				fi
> > -				setquota -$type $ID $j $j $j $j $SCRATCH_MNT
> > +				setquota -$type $ID $j $j $j $j $SCRATCH_MNT 2>&1 | _filter_setquota_err
> >  			else
> >  				if [ $UG -eq 1 ]; then
> >  					ID=${SETUIDS[$(($RANDOM%$SETUCOUNT))]}
> >  				else
> >  					ID=${SETGIDS[$(($RANDOM%$SETGCOUNT))]}
> >  				fi
> > -				setquota -$type $ID 0 0 0 0 $SCRATCH_MNT
> > +				setquota -$type $ID 0 0 0 0 $SCRATCH_MNT 2>&1 | _filter_setquota_err
> >  			fi
> >  		done )&
> >  	done
> > -- 
> > 2.56.0
> > 
> > 
> ---end quoted text---
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
