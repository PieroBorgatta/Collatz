# rStation Collatz review packet

The forum post and journal-style manuscript are separate submissions for
the public Collatz community. The forum post states the first-meeting
question and the exact power \(293/50\), introduces the published
Zenodo series, and includes a finite replay. The manuscript treats the
shortcut first-crossing theorem and the conditional rich-pair transfer.
Its comparison with Weaver's Paper 37 v4 is in Section 1.

## Exact text and attribution

- [Forum discussion](DISCUSSION_EN.md)
- [Article manuscript](CLOCKED_CUT_ARTICLE_EN.md)
- [Article abstract and submission metadata](ARTICLE_METADATA.json)

The forum text credits Piero Borgatta with the research question and the
published series. The article lists Piero Borgatta as a named coauthor
and explains the contribution of Codex in its authorship section.
The current Collatz statement version was checked through the public
API. The proposed submission account would use Lite mode.

## Attachments for review

The packages contain a file-level SHA-256 manifest and the project
attribution license. Both sizes are below the platform limit before
and after extraction.

| Payload | File | SHA-256 |
|---|---|---|
| Forum finite checks | [discussion-witnesses.zip](../../../work/rstation_collatz_review_2026-11-24/discussion-witnesses.zip) | 1517deb86f05cbea425afa73eaed86697428a6a293b972fab3e4a787b71d6d4c |
| Article exact rows and local Lean bounds | [article-verification.zip](../../../work/rstation_collatz_review_2026-11-24/article-verification.zip) | 5af0946fa8872f40416e87bea69ec172271d5af1f5b614fee2097c2b49a65234 |

For the forum attachment, run the following inside its extracted directory.

~~~sh
shasum -a 256 -c SHA256SUMS
python3 -OB replay_witnesses.py
~~~

For the article attachment, run the following inside its extracted directory.

~~~sh
shasum -a 256 -c SHA256SUMS
python3 -OB check_kl_feasibility.py --certificate kl_level11_0841_weights.bin
~~~

The article attachment documents the separate Lean command. The full
asymptotic theorems in the article are paper proofs. The complete
level-25 feasibility is attributed to Müller as an external input.

Both archived Python replays passed in regular and optimized mode.
The four local Lean declarations were checked with the existing
pinned Mathlib dependencies and reported only standard axioms.

Any transmission of these texts follows approval of the drafts and
the authorship credit. The intended order is the forum post, then the
separate article submission.
