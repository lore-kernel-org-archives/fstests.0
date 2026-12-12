Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113875;
	b=ig/IdWyZlVAndp7LpBu2MAnB4+eHfs8IOYUA6IKW1vIu8mZvc1eBjjZcDRwYU72h1Lsy
	 fhl7dfrl5tSsqM6d/z9IZQ+MXp+m07QH/M9EPyKuZCy61qdUvIX1by7O19grfQbmbyc+o
	 erPzVwmJiX0ruGr47m1a2MKq6EeaQ5jILfEPkKQARYjE0ZO0g6/Xrvai/+dogawxL3PLN
	 6vvStLmAsPUBmQI8AsdPm5ZZLq58xewkXbUFi23rRL4vAgdmoAzdcmqDvYDkrZZVYH7JA
	 bhAZzvI468mVxMlMBUXnuvoIYnQP+kfKjhXET16659NpwJPKuODybn9qsOkjw1QmhBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113875;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M9pozrmetGJ/zypzlDSELe2VBfgxl3Bn/HD4J5dhUCg=;
	b=xiu+AA63k6zoXuJ6VF8rntKA84PNVI8aE4Eam+ynajHt8t1t+Jg6h68rKY7Bpi9TyrL6
	 PJaK9b5Rlr9D8cqdoiFQl7AE2KemcxjTb2YpVeuwUYL9y2HKGeuqt0LGp2M3nPzA1pxPQ
	 0HnBJPgaWWpTdfafnknCSk7MBAG3AvzXUy1MZjjqQps0MeNgos6pw3Jc/CqehozMqaVsN
	 dZiggj/9XfS684cDOkPW2QE67d39boGk3nngQG5aSRb/15ON3XOcLWT06dFhSM+Bu6tC2
	 cpoLQUsMssfN7T2kk3lm5EfmGDj/PZnwiBdGYygd+hfTeFRPcPCgGYlbS7MND4M61wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iObP5ifB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 599F5606A32D;
	Sat, 12 Dec 2026 22:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iObP5ifB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEE7A1F00936;
	Sat, 12 Dec 2026 22:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797113875;
	bh=M9pozrmetGJ/zypzlDSELe2VBfgxl3Bn/HD4J5dhUCg=;
	h=From:To:Cc:Subject:Date;
	b=iObP5ifB1BVEy6Xy8z8o1qFJEBRnAV5VuEUUszK9Pk4TqEBJCRoc0iN8SICGsV64o
	 /RdFb9nBXnEyJ+tIIXAgACaEDZrW0r5b1NM8n/DQAvWSx3bFwlPIss/1pAvwSAT8dC
	 WnpSw5CGlEd2zYWtVkkeft5tOMufSDZIkwiiDPzwFujrnGJ5QT2vP3m9bgyTof7Nm6
	 DLAIflFWL8MU6sDNU949Kzwsr4dD6lVSG1hwM7xjstQ++a29YMPY+4JDGMcDVnCJh6
	 mBNcyMN0Vo+HGNwUr13ehxIlLyBMfeylOEM80yLunOjwgy5W1Y6V6Bxf+vNaeDU9cl
	 LyuBXWQ60MfGA==
From: Eric Biggers <ebiggers@kernel.org>
To: fstests@vger.kernel.org
Cc: fsverity@lists.linux.dev,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH xfstests] generic/572: remove check for EBUSY
Date: Sat, 12 Dec 2026 14:17:01 -0800
Message-ID: <20261212221701.266611-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0.rc0.2.g460126620f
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

Remove the sub-test in generic/572 that tests that FS_IOC_ENABLE_VERITY
fails with EBUSY when another task is already running
FS_IOC_ENABLE_VERITY on the same file.

To fix various race conditions, the kernel needs to start holding the
inode lock during FS_IOC_ENABLE_VERITY
(https://lore.kernel.org/fsverity/20261209231745.53819-1-ebiggers@kernel.org/).
As a side effect, a concurrent call will now wait until the first
completes, which makes this sub-test take a long time (as it builds a
Merkle tree over a 16 GiB sparse file) and then fail due to the error
code being EEXIST rather than EBUSY.

This change in userspace-visible behavior is necessary and is unlikely
to break real use cases, so just update the test accordingly.

Remove the sub-test rather than update it to check for EEXIST, since
otherwise it would have a long execution time.  It could be updated to
use a smaller file, but then it would become less likely to actually
test concurrent use, and it would be redundant with the other sub-test
in generic/572 that already checks that FS_IOC_ENABLE_VERITY fails with
EEXIST when the file already has verity enabled.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 tests/generic/572     | 9 ---------
 tests/generic/572.out | 3 ---
 2 files changed, 12 deletions(-)

diff --git a/tests/generic/572 b/tests/generic/572
index 97f99a53..3327ab3c 100755
--- a/tests/generic/572
+++ b/tests/generic/572
@@ -95,15 +95,6 @@ if (( elapsed > 5 )); then
 	echo "Failed to interrupt FS_IOC_ENABLE_VERITY ($elapsed seconds elapsed)"
 fi
 
-_fsv_scratch_begin_subtest "Enabling verity on file with verity already being enabled fails with EBUSY"
-dd if=/dev/zero of=$fsv_file bs=1 count=0 seek=$((1 << 34)) status=none
-start_time=$(date +%s)
-$FSVERITY_PROG enable --block-size=$FSV_BLOCK_SIZE $fsv_file &
-sleep 0.5
-_fsv_enable $fsv_file |& filter_output
-kill %1
-wait
-
 _fsv_scratch_begin_subtest "verity file can't be opened for writing"
 _fsv_create_enable_file $fsv_file >> $seqres.full
 echo "* reading"
diff --git a/tests/generic/572.out b/tests/generic/572.out
index d703835b..ddd22876 100644
--- a/tests/generic/572.out
+++ b/tests/generic/572.out
@@ -24,9 +24,6 @@ ERROR: FS_IOC_ENABLE_VERITY failed on 'SCRATCH_MNT/file.fsv': Text file busy
 
 # Enabling verity can be interrupted
 
-# Enabling verity on file with verity already being enabled fails with EBUSY
-ERROR: FS_IOC_ENABLE_VERITY failed on 'SCRATCH_MNT/file.fsv': Device or resource busy
-
 # verity file can't be opened for writing
 * reading
 * xfs_io writing, should be O_RDWR

base-commit: 71641219a506ac62bfa231592394265ca812670e
-- 
2.98.0.rc0.2.g460126620f

