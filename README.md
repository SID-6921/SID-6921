<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=rect&height=170&color=0:111827,100:1f2937&text=Nanda%20Siddhardha&fontColor=F9FAFB&fontSize=46&fontAlignY=40&desc=Master's%20in%20Biomedical%20Engineering&descAlignY=62" alt="Hero banner" />
</p>

<p align="center">
  <img src="https://komarev.com/ghpvc/?username=sid-6921&label=Profile%20Views&color=374151&style=flat" alt="Profile views" />
</p>

<h3 align="center">Biomedical intelligence systems for real clinical use.</h3>

## About

I am currently pursuing a Master's in Biomedical Engineering.

My work centers on biomedical signal intelligence, diagnostic modeling, and production-ready health-tech workflows. Cybersecurity was a strong undergraduate hobby and still informs my approach to reliability, privacy, and resilient deployment.

## Research Philosophy

- Build beyond prototypes: prioritize deployability from day one.
- Keep models clinically interpretable, not only statistically strong.
- Design for reliability, reproducibility, and patient-context constraints.

## Current Directions

- Biomedical signal processing for diagnostics and monitoring
- Machine learning pipelines for healthcare prediction tasks
- Embedded and VLSI-assisted sensing architectures
- Reproducible health-tech experimentation and evaluation

## Academic Trajectory

- Now: advancing biomedical ML workflows for practical clinical utility
- Next: translating validated prototypes into robust healthcare tools

## Open Source Contributions

I find bugs by reading code and comparing sibling functions, not by picking issues off a tracker. I reproduce each fix below locally before submitting it.

<!-- OSS-STATS:START -->
**Snapshot:** 45 repos where I am a credited contributor through merged commits, plus 1 co-authored credit counted separately below. 125 merged PRs. ~113 open PRs under review.
<!-- OSS-STATS:END -->

<!-- FEATURED-REPO:START -->
📈 **Trending this run:** [alphaXiv/OpenResearch](https://github.com/alphaXiv/OpenResearch) gained +90 ⭐ since the last check (now 9.5k ⭐ total). Recomputed daily from a real snapshot, not a guess.
<!-- FEATURED-REPO:END -->

### Contributor repos (merged)

**Highlights:**
- Closed an SSRF/private-host bypass in [MakazhanAlpamys/Soup](https://github.com/MakazhanAlpamys/Soup) reachable from the whole request path, not one call site ([#625](https://github.com/MakazhanAlpamys/Soup/pull/625))
- Found [ITK](https://github.com/InsightSoftwareConsortium/ITK) silently returning a disconnected copy where the documented contract promised an in-place view, with no error raised ([#6932](https://github.com/InsightSoftwareConsortium/ITK/pull/6932))
- Fixed a negative-axis bug in [NVIDIA/Model-Optimizer](https://github.com/NVIDIA/Model-Optimizer) that let a quantized model run and silently compute the wrong output, max diff 4.09 in the PR's own check ([#2583](https://github.com/NVIDIA/Model-Optimizer/pull/2583))
- Fixed [pydicom](https://github.com/pydicom/pydicom) silently returning wrong pixel values from an LUT clipping bug on the routine 12-bit-to-8-bit clinical display path ([#2382](https://github.com/pydicom/pydicom/pull/2382))
- Fixed [scanpy](https://github.com/scverse/scanpy)'s `Ingest` silently falling back to a truncated 50-PC representation, quietly mismatching the reference neighbor graph it's supposed to map onto ([#4401](https://github.com/scverse/scanpy/pull/4401))

#### Standalone repos (27 repos)

<details>
<summary><a href="https://github.com/MakazhanAlpamys/Soup">MakazhanAlpamys/Soup</a> ⭐ 11.4k 🔥 +8 today — 14 fixes incl. an SSRF bypass, a stuck-training-run bug and a Windows PID race (Severity 4/5)</summary>

14 merged PRs:
- [#625](https://github.com/MakazhanAlpamys/Soup/pull/625) consolidated a duplicated SSRF loopback/private-host predicate copied across four files, after the same gap let a fix land in one copy and not the others three times before.
- [#637](https://github.com/MakazhanAlpamys/Soup/pull/637) added a snapshot test pinning what each of 162 recipes resolves to, since nothing previously caught a schema-default change silently retuning every recipe that relied on it.
- [#640](https://github.com/MakazhanAlpamys/Soup/pull/640) delta-encoded that snapshot fixture against a shared baseline, so a schema-default change reddens only the recipes it affects instead of all 162 identically.
- [#639](https://github.com/MakazhanAlpamys/Soup/pull/639) fixed checkpoint auto-detection recognizing only the transformers/unsloth directory shape, so an MLX run's own step-numbered adapter files never matched and `--resume` silently restarted from scratch.
- [#747](https://github.com/MakazhanAlpamys/Soup/pull/747) added the one unproven acceptance test for LoRA+ resume, a full save/resume round trip confirming optimizer momentum and scheduler LR survive, after finding the wiring itself already correct.
- [#767](https://github.com/MakazhanAlpamys/Soup/pull/767) widened `soup train`'s failure boundary so a setup-phase exception reaches `fail_run` instead of leaving the run row stuck at `status='running'` forever, 220 of 432 runs on the reporting database were stuck this way.
- [#864](https://github.com/MakazhanAlpamys/Soup/pull/864) added two GRPO recipe templates following the project's existing conventions for that recipe family.
- [#869](https://github.com/MakazhanAlpamys/Soup/pull/869) made `soup data validate --format bogus` reject an unrecognized format instead of reporting every row valid, the same silent-pass failure mode two prior fixes had already closed for a different case.
- [#950](https://github.com/MakazhanAlpamys/Soup/pull/950) fixed the MLX teacher worker's identity check comparing the parent's own process handle to the worker's reported PID, which differ on Windows because the venv launcher spawns the real interpreter as a grandchild, switching to a generated nonce the child echoes back instead.
- [#998](https://github.com/MakazhanAlpamys/Soup/pull/998) rewrote two doc pages describing four `--minillm-*` CLI flags that do not exist, to show the YAML config fields that work instead.
- [#1370](https://github.com/MakazhanAlpamys/Soup/pull/1370) fixed an Anthropic provider failure message naming the ignored `--base-url` value instead of the fixed endpoint Anthropic always uses.
- [#1544](https://github.com/MakazhanAlpamys/Soup/pull/1544) found and fixed 76 tests across 10 files silently depending on live Hugging Face Hub downloads, over three times the issue's own grep-based estimate of about 21.
- [#1663](https://github.com/MakazhanAlpamys/Soup/pull/1663) made the stripe-root validation re-run before every per-layer write instead of once up front, closing the window during which a renamed, swapped stripe root went undetected mid-write.
- [#2690](https://github.com/MakazhanAlpamys/Soup/pull/2690) added a stat-before-read size check to the airgap bundler's file hashing, which previously streamed an oversized file through SHA-256 in full before the size cap ever triggered, the same guard a sibling `_hash_file` helper already had.
- **Impact:** #625 closed a loopback and private-host bypass across the whole request path, not one call site. #1663 turned a silent data-corruption window into a surfaced, refused failure, through a maintainer-found volume-mount-point edge case I reproduced and fixed live. #2690 closed a sibling-inconsistency with the repo's own `adapter_sign._hash_file`. #767's stuck-run bug affected roughly half the runs on the reporting database. #950's Windows-only PID mismatch would otherwise silently discard a completed MLX training run as a false failure.
- **Scope:** The largest body of work here by PR count. Several of the 14 are test-infrastructure and fixture reworks (#637, #640, #747, #1544), not user-facing bug fixes.
- **Severity:** 4/5 for #625, #1663, and #2690, a real exploit path and two silent-corruption windows. 3/5 for #639, #767, #869, and #950, each a silent wrong-behavior case on a routine path. 1/5 for #864, #998, and #1370, a new recipe pair and two messaging/documentation fixes.

</details>
<details>
<summary><a href="https://github.com/alphaXiv/OpenResearch">alphaXiv/OpenResearch</a> ⭐ 9.5k 🔥 +90 today — Added a full Hindi locale and removed a drifted-out-of-sync dead helper (Severity 2/5)</summary>

2 merged PRs:
- [#351](https://github.com/alphaXiv/OpenResearch/pull/351) added a full Hindi (hi) locale, +1,413/−229 across 6 files.
- [#585](https://github.com/alphaXiv/OpenResearch/pull/585) removed a dead `statusColor` helper that had drifted out of sync with `StatusBadge`, confirmed unused through a repo-wide grep including wildcard re-export paths.
- **Impact:** #351 covers UI strings end-to-end instead of a partial translation, the largest locale contribution on the repo at the time. #585 removed dead code that was otherwise free to keep silently diverging from the component it was meant to mirror.
- **Severity:** 2/5 for #351, a feature gap, not a correctness bug. The product was unusable in Hindi, not broken. 1/5 for #585, a cleanup with no behavior change.

</details>
<details>
<summary><a href="https://github.com/nipy/nibabel">nipy/nibabel</a> ⭐ 812 — 5 fixes closing validation gaps across header classes' set_zooms/rescale_affine (Severity 3/5)</summary>

5 merged PRs:
- [#1553](https://github.com/nipy/nibabel/pull/1553) generalized `rescale_affine()` to non-4x4 affines. It had been hardcoded to `affine[:3,:3]` despite being documented for arbitrary `(N,N)`.
- [#1562](https://github.com/nipy/nibabel/pull/1562) added shape validation to `Nifti1Header.set_sform`.
- [#1596](https://github.com/nipy/nibabel/pull/1596) added the missing lower-bound and non-negative-dimension checks to `SpatialHeader.set_zooms`, which validated that zoom values were positive but let a wrong-length zoom sequence through unchecked.
- [#1616](https://github.com/nipy/nibabel/pull/1616) improved `MGHHeader.set_zooms`'s error message for a too-short zoom list, matching how its siblings `AnalyzeHeader.set_zooms` and `SpatialHeader.set_zooms` already validate length exactly rather than only an upper bound.
- [#1572](https://github.com/nipy/nibabel/pull/1572) added my entry to `CITATION.cff`.
- **Impact:** #1553 fixed a function that raised on any non-square-4 input despite its own docstring promising general support, a gap between the docs and the implementation. #1596 closed the same validation gap `set_zooms` already had, in a different header class. #1616 turned a confusing length mismatch into a clear error.
- Found through sibling-function comparison across the header classes' own `set_zooms` implementations, and `rescale_affine` versus `voxel_sizes`.
- **Severity:** 3/5. Hard crashes or silently-accepted invalid input on documented or otherwise-valid cases, each limited to one specific header class or affine shape.

</details>
<details>
<summary><a href="https://github.com/neuralinkcorp/datarepo">neuralinkcorp/datarepo</a> ⭐ 221 🔥 +1 today — 4 fixes incl. a SQL-injection-shaped bug in generated code (Severity 4/5)</summary>

4 merged PRs:
- [#75](https://github.com/neuralinkcorp/datarepo/pull/75) added missing `is null`/`is not null` filter support on `ParquetTable`, already present for Clickhouse and Delta.
- [#76](https://github.com/neuralinkcorp/datarepo/pull/76) replaced a bare dict-subscript `KeyError` with a clear error for unsupported ROAPI partition column types.
- [#78](https://github.com/neuralinkcorp/datarepo/pull/78) fixed unescaped SQL interpolation in a generated filter-catalog snippet, an injection-shaped bug in generated code.
- [#86](https://github.com/neuralinkcorp/datarepo/pull/86) fixed `ClickHouseTable` collapsing `contains`/`includes`/`includes any`/`includes all` into one `LIKE` branch with no wildcard or array handling, unlike the other two backends, so `contains` matched an exact string instead of a substring and `includes any`/`includes all` produced an invalid comma-joined `LIKE` clause that raised a ClickHouse syntax error at query time.
- **Impact:** #75 closed a feature gap between three backends meant to share one filter contract. #76 turned an opaque internal exception into an actionable error. #78 closed a real SQL-injection-shaped path in generated code. #86's own test suite had masked the bug by only ever passing an already-wrapped `"%cat%"` string as the filter value, so it never exercised a real substring or list value on any of the four affected operators.
- **Severity:** 4/5 for #78. Unescaped SQL interpolation is injection-shaped regardless of where it is generated. 3/5 for #86, silently wrong results on one backend for operators that work correctly on the other two. 2/5 for #75 and #76, a missing feature and an opaque error, annoying but not dangerous.

</details>
<details>
<summary><a href="https://github.com/InsightSoftwareConsortium/ITK">InsightSoftwareConsortium/ITK</a> ⭐ 1.7k 🔥 +2 today — 7 silent-correctness fixes across sibling code paths (Severity 4/5)</summary>

7 merged PRs:
- [#6932](https://github.com/InsightSoftwareConsortium/ITK/pull/6932) merged same day as opened: `array_view_from_vnl_vector` aliased the deep-copy function instead of the documented view/no-copy function.
- [#6936](https://github.com/InsightSoftwareConsortium/ITK/pull/6936) fixed a `TypeError` in `transform_from_dict` for composite, multi-step transforms.
- [#6937](https://github.com/InsightSoftwareConsortium/ITK/pull/6937) fixed `image_from_xarray()` assigning origin and spacing to the wrong axes on 4D images.
- [#6953](https://github.com/InsightSoftwareConsortium/ITK/pull/6953) fixed `ITKClass.__eq__` comparing only 9 of 10 fields, missing `has_superclass`, which let stub-generation caching reuse a stale pickle.
- [#6954](https://github.com/InsightSoftwareConsortium/ITK/pull/6954) fixed a pixelType string typo, `SymmetrySecondRankTensor` versus `SymmetricSecondRankTensor`, that broke the WASM round trip for tensor images.
- [#6996](https://github.com/InsightSoftwareConsortium/ITK/pull/6996) fixed `image_from_vtk_image` trimming a trailing size-1 z dimension for vector-pixel images but not scalar images, so a 2D scalar image round-tripped through VTK came back 3D.
- [#7151](https://github.com/InsightSoftwareConsortium/ITK/pull/7151) replaced a bare `KeyError('unknown')` in `itk.imread` with a message naming the reported component type and pointing at the fix.
- **Impact:** #6932 silently broke a documented no-copy contract. Callers relying on in-place mutation through the view got a disconnected copy, with no error raised. #6953, #6954, and #6996 are each a sibling-function inconsistency, one code path handled a case correctly, a nearly identical path next to it did not. #7151 turned an opaque crash into an actionable error.
- **Why this repo matters:** ITK started as a US National Institutes of Health (NIH)-funded project in 1999. It is now a standard medical-imaging toolkit in academic and clinical research worldwide, including groups across the US and India. A silent bug here does not stay theoretical. It sits underneath someone's real imaging pipeline.
- **Severity:** 4/5 for #6932 and #6996, each a silent wrong result with no error raised. 3/5 for #6953 and #6954, a stale cache and a round-trip crash, each confined to one code path. 2/5 for #6936, #6937, and #7151, a clear crash or opaque error, not a silent one.

</details>
<details>
<summary><a href="https://github.com/keras-team/keras">keras-team/keras</a> ⭐ 64.5k 🔥 +1 today — 2 fixes incl. a broken CircleLoss for dynamic-batch models (Severity 4/5)</summary>

2 merged PRs:
- [#23860](https://github.com/keras-team/keras/pull/23860) fixed `ops.ndim` returning a symbolic placeholder for dynamic-batch Functional-model inputs, crashing `circle`/`CircleLoss` with a cryptic backend error.
- [#24201](https://github.com/keras-team/keras/pull/24201) fixed the numpy backend's `divide_no_nan` raising a spurious `RuntimeWarning` on a zero divisor, a case the jax, torch, and TensorFlow backends already handle without warning.
- **Impact:** #23860 broke a documented loss function for an entire class of models. Any dynamic-batch Functional model hits this, not an edge case. #24201 is a sibling-inconsistency between keras's own backends, numpy warned on a case the other three backends treat as routine and already guard against.
- Two earlier PRs ([#23215](https://github.com/keras-team/keras/pull/23215), path-traversal hardening, and [#23216](https://github.com/keras-team/keras/pull/23216), container weight-path stabilization) were reviewed and closed unmerged.
- **Severity:** 4/5 for #23860. Not an edge case, every dynamic-batch Functional model hitting this loss function would crash. 2/5 for #24201, a spurious warning under `warnings.simplefilter("error")`, not a wrong result.

</details>
<details>
<summary><a href="https://github.com/unstablebuild/rune">unstablebuild/rune</a> ⭐ 2.0k 🔥 +4 today — Fixed a silent argument shift from an empty string in task config (Severity 3/5)</summary>

1 merged PR:
- [#219](https://github.com/unstablebuild/rune/pull/219) `BuildPluginArgv`'s `sh -c` fallback joined task args with a plain space, so an empty-string argument collapsed into nothing and silently shifted every later argument one position left.
- **Impact:** Reachable from ordinary task config. `internal/ide/idetask` builds a task's command directly from user-authored `Args []string` with no guard against an embedded empty string, so a config with one empty arg ran the wrong command with no error.
- **Severity:** 3/5. A silent argument shift a user would blame on their own config rather than a crash, but reachable from normal usage, not a contrived input.

</details>
<details>
<summary><a href="https://github.com/MRtrix3/mrtrix3">MRtrix3/mrtrix3</a> ⭐ 360 — 3 silent-correctness bugs across CLI tools (Severity 3/5)</summary>

3 merged PRs, each a distinct silent-correctness bug in a different CLI tool:
- [#3450](https://github.com/MRtrix3/mrtrix3/pull/3450) fixed an off-by-one bounds check in `toggle_axis()` that indexed one past the vector instead of growing it.
- [#3449](https://github.com/MRtrix3/mrtrix3/pull/3449) fixed `mrfilter` silently swapping the user's `-zupper`/`-zlower` threshold values.
- [#3448](https://github.com/MRtrix3/mrtrix3/pull/3448) fixed `phaseencoding` raising a wrong "unrecognized" error on a numeric axis specifier documented as valid for `dwifslpreproc -pe_dir`.
- **Impact:** #3449 silently inverted a user-supplied cleaning threshold whenever upper and lower differ, with no error. #3448 rejected documented-valid CLI input with a misleading error message.
- **Severity:** 3/5. Two of the three are silent wrong-behavior bugs rather than crashes, each scoped to one specific CLI path.

</details>
<details>
<summary><a href="https://github.com/NVIDIA/Model-Optimizer">NVIDIA/Model-Optimizer</a> ⭐ 5.9k 🔥 +3 today — 7 quantization/distillation fixes incl. a silently-wrong ONNX axis bug (Severity 4/5)</summary>

7 merged PRs in quantization and distillation:
- [#2645](https://github.com/NVIDIA/Model-Optimizer/pull/2645) fixed `MFTLoss` raising on the ordinary `(batch, seq_len, vocab)` logit shape a language model produces, despite its own docstring allowing it.
- [#2583](https://github.com/NVIDIA/Model-Optimizer/pull/2583) fixed a negative ONNX `DequantizeLinear` axis, legal per the ONNX spec, being mis-handled when transposing a per-channel-quantized weight.
- [#2554](https://github.com/NVIDIA/Model-Optimizer/pull/2554) fixed weight-quantization conversion crashing when a `Transpose` sits between `DequantizeLinear` and its consumer, as in MaxViT's attention blocks.
- [#2567](https://github.com/NVIDIA/Model-Optimizer/pull/2567) fixed `qdq_to_dq()` always writing a converted weight as `int8` regardless of the source zero point's real type, so an unsigned zero point left the weight and zero point disagreeing on type.
- [#2553](https://github.com/NVIDIA/Model-Optimizer/pull/2553) fixed `ReferenceRunner.run()` retaining one full-graph activation dump per calibration sample, then copying that data a second time before aggregation, so peak memory grew linearly with the calibration set size.
- [#2575](https://github.com/NVIDIA/Model-Optimizer/pull/2575) fixed AutoCast's FP64-to-FP32 initializer narrowing turning an out-of-range value like `DBL_MAX` into infinity, and a separate underflow path that replaced a too-small value with the target type's smallest subnormal but dropped its sign.
- [#2867](https://github.com/NVIDIA/Model-Optimizer/pull/2867) fixed ONNX AWQ-Lite's `get_weight_scale` reshaping a weight directly into `(block_size, -1)` to compute a per-block max, which reinterprets the flat buffer instead of slicing contiguous rows, so each block's scale drew from every block_size-th row instead of the rows actually in that block, on the default block size for ONNX INT4 quantization.
- **Impact:** #2583 matters most. On a square weight, a negative axis converted silently to a model that **runs but computes the wrong output** (max diff 4.09 in the PR's own check), with nothing to flag it. #2645 blocked Minifinetuning-style distillation (arXiv:2506.15702) from working at all on real LM-shaped tensors. #2567 produced a graph `onnx.checker` accepts but ONNX Runtime rejects, silently losing the top half of an unsigned weight's value range. #2553 was the direct cause of the out-of-memory failure reported in issue #2337. #2575's infinity does not stay put, it turns into a NaN at the first `inf - inf` downstream, and `DBL_MAX` is an ordinary way to spell "no bound" on a `Clip`, so this was reachable from a valid FP64 model. #2867 silently skewed the AWQ-Lite search scale on the default ONNX INT4 PTQ path, with no crash or warning to flag the wrong calibration.
- **Severity:** 4/5. #2583, #2567, #2575, and #2867 each produce a silently wrong numeric result on routine input, the highest-risk kind of bug in a quantization library, and that sets the bar for this group.

</details>
<details>
<summary><a href="https://github.com/galaxyproject/galaxy">galaxyproject/galaxy</a> ⭐ 1.9k 🔥 +1 today — 2 fixes to error clarity and a regex-anchoring test-assertion bug (Severity 2/5)</summary>

2 merged PRs:
- [#23058](https://github.com/galaxyproject/galaxy/pull/23058) made malformed matched-input tool requests raise a clear `RequestParameterInvalidException` at the API/tool-expansion boundary instead of reaching async job prep.
- [#24829](https://github.com/galaxyproject/galaxy/pull/24829) fixed `assert_element_text_is` and `assert_attribute_is` anchoring only the end of their regex, so a tool test asserting text `"blastp"` passed against actual output `"superblastp"`.
- **Impact:** #23058: per issue #22884, malformed matched-input requests were reaching Celery async job prep and surfacing as noisy internal errors instead of a clean request-validation error. #24829 silently hid real tool-output regressions instead of catching them, in test-verification code whose entire job is to catch that kind of regression.
- **Severity:** 2/5 for #23058, turns an opaque internal error into a clear one, does not change what's ultimately rejected. 3/5 for #24829, a verification assertion that does not verify what it claims to.

</details>
<details>
<summary><a href="https://github.com/google/elephant-goldfish-model">google/elephant-goldfish-model</a> ⭐ 28.5k 🔥 +85 today — Closed a backtick-fence bypass in the bot's own mention-ping guard (Severity 3/5)</summary>

1 merged PR:
- [#439](https://github.com/google/elephant-goldfish-model/pull/439) the bot's own ping-abuse guard wraps bare `@user`/`@org/team` mentions in backticks before posting a PR-review comment. A stray unpaired backtick inside a fenced code block bypassed it, since the stray backtick paired across the fence with an unrelated one and let a real `@mention` sitting between them slip through un-neutralized.
- **Impact:** A crafted PR comment, prose mentioning a shell backtick for example, got the bot to ping someone irrelevant to the PR, defeating the guard's purpose.
- **Severity:** 3/5. A real bypass of an explicit anti-abuse guard, limited to unwanted notifications rather than data exposure.

</details>
<details>
<summary><a href="https://github.com/jordan-gibbs/hyperresearch">jordan-gibbs/hyperresearch</a> ⭐ 5.5k 🔥 +10 today — Fixed a citation-density gate silently passing weak reports (Severity 3/5)</summary>

2 merged PRs:
- [#202](https://github.com/jordan-gibbs/hyperresearch/pull/202) fixed the citation-density ship-gate counting every bracketed reference in a report's own Sources/References listing, not only its body.
- [#131](https://github.com/jordan-gibbs/hyperresearch/pull/131) vectorized `semantic_search`'s per-candidate cosine scoring into a single numpy matmul, per the maintainer's own ask in #59.
- **Impact:** #202 meant a report whose body made claims with few or no real citations still cleared the citation-density floor purely because its bibliography had many numbered entries, the exact failure mode the gate exists to catch.
- **Severity:** 3/5 for #202, a quality gate silently passing what it exists to catch. 2/5 for #131, pure performance with no behavior change.

</details>
<details>
<summary><a href="https://github.com/nilearn/nilearn">nilearn/nilearn</a> ⭐ 1.5k 🔥 +1 today — 3 fixes for crashes/silent data loss on documented-valid inputs (Severity 3/5)</summary>

3 merged PRs:
- [#6709](https://github.com/nilearn/nilearn/pull/6709) fixed `clean_img` reshaping its output using the raw `sample_mask` argument's shape instead of `clean()`'s actual output shape.
- [#6726](https://github.com/nilearn/nilearn/pull/6726) fixed the multi-image maskers merging high-variance confounds into a per-image `list`/`tuple` confound entry with `confounds[i] += hv_confounds`, which falls through to `ndarray.__radd__` and tries to broadcast-add instead of appending the new confound source.
- [#6775](https://github.com/nilearn/nilearn/pull/6775) fixed `first_level_from_bids` silently discarding the `sample_mask` that `load_confounds()` computes for a requested `"scrub"` strategy, so a caller asking for motion-scrubbing got no indication the flagged volumes were never excluded from the model.
- **Impact:** #6709 crashed with `ValueError: cannot reshape array` whenever a boolean `sample_mask` was passed without `mask_img`, a combination `clean()`'s own docs describe as valid. #6726 raised a shape-mismatch error on the exact `list`/`tuple` confound format the maskers' own docstring documents as valid, whenever `high_variance_confounds=True`. #6775 meant a user who explicitly requested scrubbing got a model fit on unscrubbed data with no warning, the opposite of what they asked for.
- **Severity:** 3/5 for all three. Hard crashes or a silently discarded parameter on documented-valid input, each scoped to one specific argument combination.

</details>
<details>
<summary><a href="https://github.com/pydicom/pydicom">pydicom/pydicom</a> ⭐ 2.3k — 2 fixes incl. silently wrong pixel values from an LUT clipping bug (Severity 4/5)</summary>

2 merged PRs:
- [#2428](https://github.com/pydicom/pydicom/pull/2428) mirrored `DSfloat`'s NaN-equality fix onto `DSdecimal`, so two NaN-valued DS elements compare equal under `config.use_DS_decimal = True` too.
- [#2382](https://github.com/pydicom/pydicom/pull/2382) fixed `apply_voi()`/`apply_modality_lut()` casting LUT indices into a too-narrow dtype before clipping, so out-of-range values wrapped instead of being clamped.
- **Impact:** #2428 broke structural dataset-equality checks (`ds == deepcopy(ds)`) for the decimal backing class specifically. #2382 made an 8-bit LUT with 4096 entries, the routine way to display 12-bit data on an 8-bit display, silently return wrong pixel values with no warning.
- **Severity:** 4/5. #2382 is silently-wrong image data on a routine clinical-display path, not an edge case. #2428 is a narrower equality-comparison gap.

</details>
<details>
<summary><a href="https://github.com/scverse/scanpy">scverse/scanpy</a> ⭐ 2.7k 🔥 +1 today — Fixed Ingest silently using a truncated PCA representation (Severity 4/5)</summary>

1 merged PR:
- [#4401](https://github.com/scverse/scanpy/pull/4401) `Ingest` fell back to a hardcoded `settings.N_PCS` (50) whenever the reference `adata`'s stored neighbor params recorded neither `use_rep` nor `n_pcs`, exactly the state `pp.neighbors()` leaves with its own defaults.
- **Impact:** Whenever more than 50 PCs were computed, for example `sc.pp.pca(adata, n_comps=100)`, `Ingest` silently built its KNN index in a different, truncated representation than the one that produced the reference neighbor graph. No error, only a quietly wrong embedding and label mapping for `sc.tl.ingest`.
- **Severity:** 4/5. Silent wrong output on a default, common code path, found through sibling-branch comparison with the function that computes the real representation.

</details>
<details>
<summary><a href="https://github.com/NeuroTechX/moabb">NeuroTechX/moabb</a> ⭐ 1.1k — Fixed MotorImagery silently ignoring n_classes unlike its sibling class (Severity 3/5)</summary>

1 merged PR:
- [#1361](https://github.com/NeuroTechX/moabb/pull/1361) `MotorImagery.used_events` collected every event in a dataset regardless of `n_classes`, while its sibling `FilterBankMotorImagery.used_events` correctly stopped once it reached `n_classes`.
- **Impact:** A user who set `n_classes` on `MotorImagery` without an explicit `events` list silently got however many classes the dataset had, not the number requested, since the unfiltered result fed directly into `EventsToLabels` with no truncation downstream.
- Found through sibling-function comparison between the two paradigm classes.
- **Severity:** 3/5. Silent wrong behavior on a parameter the user sets directly, scoped to the `events=None` path.

</details>
<details>
<summary><a href="https://github.com/SpikeInterface/spikeinterface">SpikeInterface/spikeinterface</a> ⭐ 892 🔥 +1 today — Fixed a stale histogram-bin default silently inflating the spike-count floor (Severity 3/5)</summary>

1 merged PR:
- [#4943](https://github.com/SpikeInterface/spikeinterface/pull/4943) `compute_amplitude_cutoffs()`'s own `num_histogram_bins` default stayed at 500, while its own docstring, its sibling `AmplitudeCutoff.metric_params`, and the low-level helper it wraps all default to 100.
- **Impact:** With `amplitudes_bins_min_ratio=5`, the stale default silently raised the spike-count floor a unit needs before `amplitude_cutoff` stops returning `NaN`, from 500 spikes to 2500 spikes, for anyone calling the function directly without an explicit override. A prior fix (#4415) corrected the sibling defaults after a regression but missed this one.
- **Severity:** 3/5. Silent `NaN` results on a routine quality-metrics call, likely to be mistaken for a data problem rather than a stale default.

</details>
<details>
<summary><a href="https://github.com/neuropsychology/NeuroKit">neuropsychology/NeuroKit</a> ⭐ 2.5k 🔥 +3 today — Fixed the 2010 QRS detector silently dropping a beat at recording end (Severity 3/5)</summary>

1 merged PR:
- [#1257](https://github.com/neuropsychology/NeuroKit/pull/1257) the legacy 2010 Elgendi QRS detector only emits a detection on a falling edge that closes an open block, so a block still open when the signal ends, meaning the last heartbeat falls near the recording's end, is silently dropped. The newer 2013 variant already handles this exact edge case, with its own regression test.
- **Impact:** Any recording whose last heartbeat lands within the detector's QRS-duration window of the signal's end loses that beat with no warning, an ordinary recording-boundary case, not a contrived input.
- Found through sibling-function comparison between the 2010 and 2013 Elgendi detectors.
- **Severity:** 3/5. Silent data loss on a routine recording shape, in a signal-processing library where a dropped heartbeat is a real correctness problem, not cosmetic.

</details>
<details>
<summary><a href="https://github.com/Imbad0202/academic-research-skills">Imbad0202/academic-research-skills</a> ⭐ 62.0k 🔥 +65 today — 6 fixes closing lint/CI blind spots and a Windows memory leak (Severity 1/5)</summary>

6 merged PRs, all authored and merged under my own account, distinct from the co-authored credit below:
- [#1133](https://github.com/Imbad0202/academic-research-skills/pull/1133) added a Claim Decomposition pass to `source_verification_agent.md`'s factual-claim-verification section, closing issue #1128.
- [#1132](https://github.com/Imbad0202/academic-research-skills/pull/1132) fixed the committee-correspondence pointer test covering four pointer files but missing a fifth, `commands/ars-revision-coach.md`, which also carried a paraphrased pointer sentence instead of the canonical one the other four files use.
- [#965](https://github.com/Imbad0202/academic-research-skills/pull/965) fixed a paired `exception`/`exception_reason` lint check treating a null `exception_reason` as present, since `str(None)` is the non-empty string `"None"`, a bug a sibling validator had already fixed but this file never received.
- [#963](https://github.com/Imbad0202/academic-research-skills/pull/963) fixed a fixture-manifest lint comparing paths with `str(Path)` instead of `.as_posix()`, so on Windows every git-tracked fixture file reported as an orphan even when correctly declared.
- [#956](https://github.com/Imbad0202/academic-research-skills/pull/956) fixed a test's `match=` regex passed as a plain string instead of raw, the lone outlier against every other regex in the suite and a pattern Python is moving toward rejecting outright.
- [#1130](https://github.com/Imbad0202/academic-research-skills/pull/1130) made `run_guard.sh` prefer a non-WindowsApps Python interpreter on a real MINGW/MSYS/Cygwin shell, avoiding a WindowsApps App Execution Alias that leaks memory on every launch through a known upstream bug in the Python Install Manager.
- **Impact:** #1133 closed a real capability gap the maintainer had scoped out in #1128. #1132 closed a blind spot in the repo's own compliance check, the exact kind of drift that check exists to catch. #963 made a CI lint fail on every run for a Windows contributor regardless of what they changed. #965 closed the same silent-pass gap its sibling validator had already fixed. #1130 avoids a per-launch memory leak on an affected Windows setup, falling through unchanged to the prior behavior on every other platform.
- **Severity:** 1/5 for #1133, #1132, and #956, documentation, test-coverage, and style fixes with no user-facing crash or data risk. 2/5 for #963, #965, and #1130, a CI check that gave the wrong answer on a routine input and a platform-specific resource leak with a safe fallback.

</details>
<details>
<summary><a href="https://github.com/wheresryan22/anatomy">wheresryan22/anatomy</a> ⭐ 33.3k 🔥 +79 today — Fixed a hardcoded color literal bypassing the shared theme system (Severity 1/5)</summary>

[#64](https://github.com/wheresryan22/anatomy/pull/64) fixed the ripple-tank example's ink colour reading from a hardcoded inline GLSL literal instead of the shared per-theme fixed-uniform object every other tuned constant in the same file already used.
- **Impact:** The repo's own house rules state colours are tokens with a light and dark value, never literals in a figure's shader. This one line had drifted from that rule and from the rest of its own file, low risk to notice by eye since the two themes never render side by side, exactly the kind of inconsistency a line-by-line audit catches.
- **Severity:** 1/5. A plumbing fix with no visual delta, confirmed by rebuilding both themes and diffing the generated HTML.

</details>
<details>
<summary><a href="https://github.com/NVIDIA-BioNeMo/nvMolKit">NVIDIA-BioNeMo/nvMolKit</a> ⭐ 289 — Fixed a CUDA out-of-bounds crash on non-contiguous conformer indices (Severity 3/5)</summary>

[#454](https://github.com/NVIDIA-BioNeMo/nvMolKit/pull/454) fixed `Device3DResult.dense()` sizing its conformer axis from the largest per-molecule conformer count instead of the actual conformer-index range in use, so a molecule whose surviving conformer indices were non-contiguous, after an earlier stage dropped a zero-conformer entry, indexed past the sized axis.
- **Impact:** Reproduced directly against the isolated indexing arithmetic: a molecule with conformers at indices 0 and 2 alongside one with a single conformer at index 0 raised a CUDA out-of-bounds device-side assert on `main`, a routine shape once any molecule in a batch produces zero conformers, which `Device3DResult`'s own docstring says to expect.
- **Severity:** 3/5. A real crash on a documented, reachable input shape, scoped to one result-densifying path.

</details>
<details>
<summary><a href="https://github.com/sunlabuiuc/PyHealth">sunlabuiuc/PyHealth</a> ⭐ 1.7k 🔥 +1 today — Fixed forward-fill writing 0.0 instead of NaN, corrupting a later visit's padding (Severity 3/5)</summary>

[#1515](https://github.com/sunlabuiuc/PyHealth/pull/1515) fixed `NestedFloatsProcessor`'s forward-fill mode writing a literal `0.0` instead of `NaN` for a leading gap, a visit with no prior valid visit yet, so that `0.0` was later treated as a real observation and carried forward into a different, later visit's own forward-filled padding column, silently overwriting the value that visit's own fill should have produced.
- **Impact:** Two existing tests already exercised the exact triggering shape but only checked the leading visit's own zeros, never the later real visit's forward-filled padding, letting the bug sit uncaught. A patient's first visit having an unobserved value is routine in EHR data, not a contrived input.
- **Severity:** 3/5. Silently wrong forward-filled values feeding downstream models, on a routine data shape in a clinical modeling library.

</details>
<details>
<summary><a href="https://github.com/opencv/opencv">opencv/opencv</a> ⭐ 92.2k 🔥 +23 today — Fixed an intermittent segfault from an out-of-bounds read across sibling norm ops (Severity 3/5)</summary>

[#30884](https://github.com/opencv/opencv/pull/30884) fixed an intermittent segfault in the IPP HAL path behind masked float32 `minMaxIdx`/`norm`, which read a few bytes past the end of the mask buffer, crashing only when the next page happened to be unmapped. The same unguarded over-read turned out to affect every sibling masked 32f IPP norm primitive (`NORM_L1`/`NORM_L2`, the relative two-image norm, and the plain two-image norm), not only the originally reported `NORM_INF` path.
- **Impact:** Reachable through `cv2.goodFeaturesToTrack(image, mask=mask)`, which calls the affected `minMaxIdx` internally, so ordinary feature-detection code crashed with no indication why, since the bug only manifests when memory layout happens to place an unmapped page right after the mask.
- **Severity:** 3/5. An intermittent `SIGSEGV` reachable from common code, not an edge case, though it depends on memory layout to trigger.

</details>

<details>
<summary><a href="https://github.com/Imbad0202/experiment-agent">Imbad0202/experiment-agent</a> ⭐ 230 🔥 +1 today — Matched a safety-rule copy to its sibling after the two drifted apart (Severity 1/5)</summary>

1 merged PR:
- [#12](https://github.com/Imbad0202/experiment-agent/pull/12) fixed `study_manager_agent.md`'s safety rule 2 ("Never touch raw participant data") reading differently from `SKILL.md`'s already-corrected wording ("Never read raw participant data into the conversation"), the two copies having drifted out of sync, and added a test pinning the agent doc's exact wording against the skill doc's.
- [#14](https://github.com/Imbad0202/experiment-agent/pull/14) proposed closing a related gap (RESUME silently loading free-text fields that can hold pasted participant data) but needed a different fix shape than a plain skip; the maintainer merged their own replacement (`#15`) instead, crediting the bug report and the review.
- **Impact:** #12 closed a real drift between two documents meant to say the same thing, the kind of gap that's invisible until someone reads only one of the pair.
- **Severity:** 1/5. Documentation/wording consistency, not a functional bug.

</details>

<details>
<summary><a href="https://github.com/TechyCSR/OpenCluely">TechyCSR/OpenCluely</a> ⭐ 1.3k 🔥 +6 today — 2 fixes incl. an invalid-STT-locale bug and a stealth-status field disagreeing with the window it describes (Severity 3/5)</summary>

2 merged PRs:
- [#169](https://github.com/TechyCSR/OpenCluely/pull/169) fixed `transcribe_cloud`'s Azure branch special-casing only `"en"` → `"en-US"` and sending every other `whisper_language` code to Azure's REST endpoint unchanged, when Azure requires a full BCP-47 locale tag; any non-English, non-auto language picked an invalid locale and the request failed. Added an `azure_stt_locale()` map covering the same languages the Gemini Live backend already supported, with its own locale table where Gemini's codes don't carry over as-is.
- [#170](https://github.com/TechyCSR/OpenCluely/pull/170) fixed the `layered_stripped` stealth-status field computed as `opaque_mode || !click_through` in the startup bootstrap payload, when the actual Win32 style decision (`compute_ex_style_bits`) only ever sets `WS_EX_LAYERED` from `click_through` alone — with both settings on together, the reported status disagreed with the real window state, and a second code path a few hundred lines away already used the correct formula independently. Extracted one `layered_stripped_for()` helper so the two copies can't diverge again.
- **Impact:** #169 silently broke speech-to-text for every non-English Azure STT user. #170 fixed a status field actively disagreeing with itself across two code paths reading the same window state, found while reading the code around #169.
- **Severity:** 3/5. Both are real correctness bugs on live user-facing paths (STT and stealth-mode status), not crashes.

</details>

<details>
<summary><a href="https://github.com/bio-learn/biolearn">bio-learn/biolearn</a> ⭐ 96 — 2 fixes incl. a plain install failing outright and standardize_sex silently dropping numeric sex codes (Severity 3/5)</summary>

2 merged PRs:
- [#228](https://github.com/bio-learn/biolearn/pull/228) fixed three install-time dependency gaps: `data_library.py` imported `seaborn` without calling it, `ModelGallery` made `torch` a hard import-time dependency (only declared in the `dev` extra) through `AltumAgeNeuralNetwork` subclassing `torch.nn.Module` at module load, and the deconvolution model's QP pinned `solver=cp.ECOS`, dragging in a build-from-source package with no wheel for Python 3.13. Removed the unused import, moved `torch` to `dependencies`, and dropped the explicit solver so `cvxpy` picks its own bundled solver, verified against a synthetic deconvolution recovering known cell proportions.
- [#262](https://github.com/bio-learn/biolearn/pull/262) fixed `standardize_sex`'s string branch only recognizing word forms (`female`, `f`, `male`, `m`), while the numeric branch already supported GEO's `0`/`1`/`2` encoding; any dataset whose raw GEO field parses to a numeric string (`"1"` instead of `"Male"`) fell through to the unknown-value fallback and silently became `NaN` instead of `1`. Added the matching `"0"`/`"1"`/`"2"` string cases.
- **Impact:** #228 made a plain install of the package fail before any model could even be imported. #262 silently dropped sex as a covariate on any dataset using GEO's numeric encoding through the string parse path, the kind of bug that degrades a model's accuracy without ever raising an error.
- **Severity:** 3/5. #228 blocks the package outright; #262 is a silent data-quality bug in a statistical covariate, not a crash.

</details>

<details>
<summary><a href="https://github.com/Het-Bhavsar/loop0">Het-Bhavsar/loop0</a> ⭐ 702 — An open wrist band with no screen: pulse light, ECG, motion and skin temperature, with your raw data. Boards, case, firmware and SDK.</summary>

<!-- DRAFT: needs review -- mechanical stub, replace with a real write-up -->
[#8](https://github.com/Het-Bhavsar/loop0/pull/8) merged: Fix flutter analyze failing on main: use material_ui/cupertino_ui
- **Impact:** _TODO: what breaks without this fix, and who hits it._
- **Severity:** _TODO: rate 1-5 and justify._

</details>

#### udgamlabs (11 repos)

<details>
<summary><a href="https://github.com/udgamlabs/gargi">udgamlabs/gargi</a> ⭐ 3 — Fixed a doc contradicting the model's own thinking-default behavior (Severity 1/5)</summary>

1 merged PR:
- [#1](https://github.com/udgamlabs/gargi/pull/1) the Ollama quick-start comment said thinking was off by default, the opposite of what the model's own `Modelfile` and example script document.
- **Impact:** A new user following the README as written would run the wrong command and have no documented way to disable thinking.
- **Severity:** 1/5. Documentation-only, no code behavior changed.

</details>
<details>
<summary><a href="https://github.com/udgamlabs/hinglish-commands-0.6b">udgamlabs/hinglish-commands-0.6b</a> ⭐ 0 — 2 fixes: an opaque crash message and an unbounded-connection demo server (Severity 1/5)</summary>

2 merged PRs:
- [#1](https://github.com/udgamlabs/hinglish-commands-0.6b/pull/1) fixed `validate_model_card()` dynamically loading a helper script that isn't present in the repo or its history, failing with a raw `FileNotFoundError` from inside `importlib`.
- [#2](https://github.com/udgamlabs/hinglish-commands-0.6b/pull/2) fixed the local demo server accepting unlimited concurrent connections with no cap, since its per-read socket timeout does not bound a connection's total lifetime, so a client sending data slowly enough holds a handler thread open indefinitely.
- **Impact:** #1 made the documented `--model-card-dir` flag crash with an opaque internal error instead of a clear, actionable one. #2 left a loopback-only resource-exhaustion gap: a slow-trickle local client exhausts the server's thread pool, though the existing Host and Origin checks keep it from reaching a remote attacker.
- **Severity:** 1/5 for #1, error-message clarity only. 2/5 for #2, a real but access-limited resource-exhaustion gap.

</details>
<details>
<summary><a href="https://github.com/udgamlabs/shruti">udgamlabs/shruti</a> ⭐ 23 🔥 +1 today — Browser demo skipped its SHA-256 model-integrity check on cache hits (Severity 2/5)</summary>

1 merged PR:
- [#1](https://github.com/udgamlabs/shruti/pull/1) the browser demo's `getModel()` only checked a 4-byte magic number on a Cache Storage hit, skipping the SHA-256 check that the Python/shell paths always run.
- **Impact:** The model URL points at a mutable `main` ref, so a returning browser user with the old file cached would keep silently running a stale, mismatched model with no warning if the upstream model were ever replaced.
- **Severity:** 2/5. A real silent-staleness gap, conditional on the upstream model changing.

</details>
<details>
<summary><a href="https://github.com/udgamlabs/udgam-384m">udgamlabs/udgam-384m</a> ⭐ 0 — 3 fixes closing missing tool-call guards and an O(n^2) parser (Severity 2/5)</summary>

3 merged PRs:
- [#1](https://github.com/udgamlabs/udgam-384m/pull/1) fixed `transformers_tool_call.py`, the one of three tool-calling examples that executed the model's chosen tool name without checking it against an allowlist first, unlike its two siblings.
- [#2](https://github.com/udgamlabs/udgam-384m/pull/2) fixed `llama_server_tool_call.py` executing any tool the model called, including a message-sending tool, with no confirmation, despite its own docstring saying to confirm risky ones.
- [#3](https://github.com/udgamlabs/udgam-384m/pull/3) fixed `gemma4_tools.py`'s hand-rolled tool-call parser re-slicing the remaining input on nearly every character, an O(n^2) parse over raw, unbounded model output.
- **Impact:** #1 and #2 are the same gap in two siblings: an example meant to demonstrate safe tool-calling practice skipped the confirmation or allowlist guard its sibling examples already use. #3 made a long or malformed tool call take seconds to tens of seconds to parse, scaling quadratically with the length of raw model output.
- **Severity:** 2/5 for #1 and #2, example and demo code, not a library path. 3/5 for #3, a real performance cliff tied to input length, though limited to example and template code.

</details>
<details>
<summary><a href="https://github.com/udgamlabs/vemana">udgamlabs/vemana</a> ⭐ 9 — 2 fixes: a silent subprocess-failure mask and a temp-file leak (Severity 2/5)</summary>

2 merged PRs:
- [#1](https://github.com/udgamlabs/vemana/pull/1) fixed `llama_greedy` and `llama_ppl` running their `llama.cpp` subprocess without checking its exit status, unlike their near-identical sibling `llama_ids`.
- [#2](https://github.com/udgamlabs/vemana/pull/2) fixed two sites in `check_gguf.py` that each created a `NamedTemporaryFile(delete=False, ...)` and never removed it afterward, leaking up to 40 files per GGUF argument on every run at the default page count.
- **Impact:** #1 meant a crashed or missing `llama.cpp` binary silently produced empty output, reported as a spurious greedy-text or perplexity regression indistinguishable from an actual model problem. #2 accumulated temp files run after run with no cleanup.
- **Severity:** 2/5 for both. #1 is a false-signal diagnostics bug. #2 is a disk-space leak, not data loss.

</details>
<details>
<summary><a href="https://github.com/udgamlabs/chitra-tiny">udgamlabs/chitra-tiny</a> ⭐ 1 — Fixed a crash on an incomplete local checkpoint with no fallback (Severity 2/5)</summary>

1 merged PR:
- [#1](https://github.com/udgamlabs/chitra-tiny/pull/1) `app.py` decided between a local checkpoint and the hub repo by checking only for `model.safetensors`, while `from_pretrained` requires both that file and `config.json` once it takes the local-path branch.
- **Impact:** A local folder with weights but no config, from a partial download or a hand-copied checkpoint, crashed the app with an unhandled `FileNotFoundError` instead of falling back to the hub download.
- **Severity:** 2/5. A crash on an incomplete local checkout, with no graceful fallback where one already existed for the normal case.

</details>
<details>
<summary><a href="https://github.com/udgamlabs/laghu">udgamlabs/laghu</a> ⭐ 1 — 4 fixes incl. unsandboxed exec() of model-generated code (Severity 4/5)</summary>

Found during an audit pass over the training, eval, and data-prep scripts, bundled into one PR: [#1](https://github.com/udgamlabs/laghu/pull/1) fixed four separate issues.
- **Impact:** The most severe is unsandboxed code execution. `gsm_eval.py` ran model-generated code with a raw `exec()` and real builtins, inside a forked copy of the live training process, on every evaluation step by default, despite the repo already having a sandboxed `execute_code` helper built for exactly this. The other three: a contamination check that only marked one of several duplicate positions in a sorted probe array, an audit statistic that ignored the resumed-shard row offset, and an SFT document scanner with no deduplication, unlike its sibling scanner.
- **Severity:** 4/5. Running untrusted model output with no sandboxing during ordinary training is a real execution-boundary gap.

</details>
<details>
<summary><a href="https://github.com/udgamlabs/lilavati">udgamlabs/lilavati</a> ⭐ 0 — 2 fixes: silent eval-progress loss and an over-strict solution check (Severity 3/5)</summary>

2 merged PRs:
- [#1](https://github.com/udgamlabs/lilavati/pull/1) fixed `eval/gsm8k.py` never closing or flushing its results file, so an interrupted run, a Ctrl-C, an OOM-kill, a dropped SSH session, left the file truncated or empty even after most problems had been scored.
- [#2](https://github.com/udgamlabs/lilavati/pull/2) fixed the sandboxed-execution structure check rejecting any solution using `try`/`except ZeroDivisionError`, the most natural defensive pattern for a math problem, even though the sandboxed runtime already exposes that exception for this purpose.
- **Impact:** #1 silently lost real eval progress on any interrupted long run. #2 scored correct, safe solutions as failures purely for using a guard clause the runtime already supports.
- **Severity:** 3/5 for #1, silent data loss on interruption. 2/5 for #2, correct programs scored as wrong, not a security gap.

</details>
<details>
<summary><a href="https://github.com/udgamlabs/phonegpt">udgamlabs/phonegpt</a> ⭐ 0 — Fixed a hardcoded dropout seed breaking run-to-run independence (Severity 2/5)</summary>

1 merged PR:
- [#1](https://github.com/udgamlabs/phonegpt/pull/1) `drop_rng`, the dropout-mask RNG stream, stayed at a hardcoded static seed while its two siblings, the weight-init and batch-sampling RNGs, were both correctly reseeded from `-seed`.
- **Impact:** With dropout enabled, as the README's own training command uses, two runs with different seeds still drew identical dropout masks every step, an undisclosed shared source of correlation between runs meant to be independent, such as seed-variance ablations.
- **Severity:** 2/5. A reproducibility gap in experiment design, not a crash or data-correctness bug.

</details>
<details>
<summary><a href="https://github.com/udgamlabs/drishya-tiny">udgamlabs/drishya-tiny</a> ⭐ 6 — 2 fixes: a silent partial-CSV write and a tensor-comparison crash (Severity 3/5)</summary>

[#1](https://github.com/udgamlabs/drishya-tiny/pull/1) merged, two fixes: `make_clip_ids.py` wrote its output CSV directly to the real `--out` path while iterating shards, and only checked the `--expect` row count after all rows were already written. `vbench_generate.py`'s `run_jobs` recovered a job's batch position with `chunk.index(j)`, which falls through to tuple equality.
- **Impact:** A failed `--expect` check in `make_clip_ids.py` left a wrong or partial CSV sitting at the real output path, so a downstream trainer would load it with no indication anything was wrong. In `vbench_generate.py`, two i2v jobs sharing the same `prompt_en` but pointing at different source images made `chunk.index(j)` fall through to comparing image tensors directly, and `PyObject_IsTrue` on a multi-element tensor crashed the entire run with "Boolean value of Tensor with more than one element is ambiguous."
- **Severity:** 3/5. The CSV fix prevents silent partial-data corruption on a failed precondition. The indexing fix turns a real, reachable crash (not a contrived input, since VBench-I2V's own metadata file reuses prompts across images) into correct behavior through an atomic write and an enumerate-based index.

</details>

<details>
<summary><a href="https://github.com/udgamlabs/udgam-evals">udgamlabs/udgam-evals</a> ⭐ 0 — Fixed a benchmark probe level that tested nothing (Severity 3/5)</summary>

[#1](https://github.com/udgamlabs/udgam-evals/pull/1) fixed `probes/generate.py`'s `g_units()`: levels 1 and 2 correctly sample a unit pair from a 10-pair list, but level 3 silently discarded that sample and hardcoded every question to "metres -> kilometres" (x1000). This matched a symptom the project's own README already documented under "Where it falls short": level 3 was answered correctly by every model tested, because it was never actually testing varied conversions, just the same trivial decimal shift every time. The fix makes level 3 draw from the same 10-pair sample as levels 1-2, with a randomized fractional multiplier.
- **Impact:** The published 2,000-item benchmark set can no longer be regenerated byte-for-byte from the documented `--seed 2026` command, since every probe type shares one RNG sequence — fixing unit conversion shifts 1,036 of the 2,000 items, including unrelated word-problem and syllogism questions. The PR documents this precisely (pins the exact commit needed to reproduce the original published set) rather than leaving it as a silent trap for the next person trying to regenerate it.
- **Severity:** 3/5. Not a crash, but a real validity hole (one full probe level measuring nothing) paired with a reproducibility regression across the whole published dataset.

</details>

#### Moqri Lab, Harvard (5 repos)

<details>
<summary><a href="https://github.com/Moqri-Lab/APOE4.science">Moqri-Lab/APOE4.science</a> ⭐ 0 — 2 fixes: a stale “last reviewed” date and a cut-off mobile nav (Severity 2/5)</summary>

2 merged PRs:
- [#3](https://github.com/Moqri-Lab/APOE4.science/pull/3) fixed the footer's "Last reviewed" date being hardcoded to November while the What's New list already carried December entries, by computing it from the newest update instead.
- [#2](https://github.com/Moqri-Lab/APOE4.science/pull/2) added a 28px fade at the edge of the mobile nav bar, since the horizontally-scrolling nav had no visible scrollbar on iOS Safari or Android Chrome under 640px width, so the last link looked cut off mid-word with no hint there was more to scroll to.
- **Impact:** #3 meant the site's own "last reviewed" claim was already a month stale the moment it shipped, on a site whose entire premise is that every figure is linked to a source. #2 closed a real discoverability gap on a specific device/width combination, not a crash.
- **Severity:** 2/5 for #3, a stale trust-signal rather than wrong content. 1/5 for #2, a CSS-only usability fix.

</details>
<details>
<summary><a href="https://github.com/Moqri-Lab/KnowledgeMap">Moqri-Lab/KnowledgeMap</a> ⭐ 1 — Added two missing pharmacological studies to a contested causal edge</summary>

1 merged PR:
- [#3](https://github.com/Moqri-Lab/KnowledgeMap/pull/3) reviewed 10 contested/proposed causal steps against recent literature; 9 held up unchanged, but the microglial-tau edge (`mg_e26`) carried only a 2017 genetic-knockout paper and a 2019 depletion paper, missing two more recent pharmacological TREM2-agonist studies that disagree with each other, Jain 2023 (worsens tau seeding) versus Fassler 2023 (reduces tau pathology). Added both, quotes verified against their Europe PMC abstracts.
- **Impact:** The edge's note previously implied the microglia-tau question rested only on older genetic knockout data; it now reflects that direct pharmacological tests of the same TREM2 pathway reach opposite conclusions, a materially more current and more contested picture than the two older studies alone conveyed.
- **Severity:** Not a code fix; a sourced data addition to a knowledge graph, scoped to one contested edge out of ten checked.

</details>
<details>
<summary><a href="https://github.com/Moqri-Lab/hospitals">Moqri-Lab/hospitals</a> ⭐ 1 — 8 fixes incl. closing a silent-CSV-overwrite path and a mis-attribution bug (Severity 3/5)</summary>

8 merged PRs, a mix of silent-write-loss guards and data-quality fixes on a scraped price-transparency registry:
- [#87](https://github.com/Moqri-Lab/hospitals/pull/87) extended the repo's existing shrink-guard pattern to the two scripts that lacked it, `owners.py` and `care_compare_ccns.py`, closing a path where a mostly-empty API response could silently overwrite three committed CSVs (9,139/22,638/6,969 rows) with near-zero rows.
- [#77](https://github.com/Moqri-Lab/hospitals/pull/77) fixed a TLS-certificate error during a price-file check being swallowed and reported as "no price file," affecting 322 hospitals, by reusing the classifier the text-file check already had.
- [#75](https://github.com/Moqri-Lab/hospitals/pull/75) fixed a volunteer-checked website being credited to "Claude" in the site's own sourcing columns, since `per_source()` only recognized `"llm"` as distinct and folded every other source into `web_claude`.
- [#55](https://github.com/Moqri-Lab/hospitals/pull/55), [#54](https://github.com/Moqri-Lab/hospitals/pull/54), and [#53](https://github.com/Moqri-Lab/hospitals/pull/53) each fixed cross-state or wrong-system mismatches in the regex-based hospital-to-system matcher (a bare `\bjefferson\b` catching any state regardless of the two it actually operates in; three wrong website matches; two missing ones).
- [#49](https://github.com/Moqri-Lab/hospitals/pull/49) found 18 specific system rules that could never win because a broader rule earlier in the same file already matched first, reordering them and dropping 5 permanently-unreachable duplicate rules.
- [#42](https://github.com/Moqri-Lab/hospitals/pull/42) fixed a state-code exclusion written to be case-sensitive but silently recompiled case-insensitive every time, via a scoped regex substitution rather than disabling case-sensitivity for the whole pattern.
- **Impact:** #87 closes a real silent-data-loss path on three files with zero prior protection. #49's shadowed-rule bug mis-attributed 81 hospitals to the wrong parent system, the largest correctness fix in the set. #77 restored a missing signal for 322 hospitals the crawler was misreporting as having no price file at all.
- **Severity:** 3/5 for #87 and #49, silent data loss and a systematic mis-attribution bug each reaching real rows at scale. 2/5 for #77, #55, #54, #53, and #42, each a scoped correctness fix with a bounded, enumerated blast radius. 1/5 for #75, a sourcing-credit correction with no effect on the site's actual data.

</details>

<details>
<summary><a href="https://github.com/AIdoGood/AIdoGood">AIdoGood/AIdoGood</a> ⭐ 3 — 2 fixes: a broken link and a silent overwrite of hand-corrected stats (Severity 2/5)</summary>

2 merged PRs:
- [#25](https://github.com/AIdoGood/AIdoGood/pull/25) fixed the commit-count stat linking to `volunteers.html` as if it were a second, separate "Commits" page that doesn't exist, rendering it as plain text instead, matching no other change to the project/volunteer links.
- [#9](https://github.com/AIdoGood/AIdoGood/pull/9) fixed `update_volunteers.py` silently overwriting a hand-corrected `issues`/`prs` count on every scheduled run, since only the `commits` field already kept the higher of the hand-checked and freshly-fetched values.
- **Impact:** #9 meant a volunteer's manually-corrected issue or PR count got silently wiped the next time the hourly Action ran, with no error or warning. #25 was a cosmetic dead-link-shaped inconsistency with no data effect.
- **Severity:** 2/5 for #9, real silent data loss on a low-stakes stat, reproduced locally before and after the fix. 1/5 for #25, display-only.

</details>
<details>
<summary><a href="https://github.com/AIdoGood/john">AIdoGood/john</a> ⭐ 0 — Sourced literature review of 12 hackathon teams' unreviewed findings</summary>

1 merged PR:
- [#1](https://github.com/AIdoGood/john/pull/1) reviewed what each of the twelve 2019 Undiagnosed-1 hackathon teams actually found in their own write-ups, separating two teams' concrete genetic leads (ALDOB compound-heterozygous variants pointing at hereditary fructose intolerance; four AZGEN candidate genes tied to specific symptoms) from four teams' unresolved hypotheses and seven teams whose only record is an unreviewed slide deck, then listed open questions the 2019 teams themselves left unanswered, including that none of them checked a known Ehlers-Danlos collagen gene despite that being the patient's existing diagnosis.
- **Impact:** Replaces twelve scattered, six-year-old hackathon records with one document telling a current volunteer what's worth re-examining (confirming the ALDOB variants, re-checking AZGEN's genes against current ClinVar/gnomAD) versus what's still just unreviewed speculation.
- **Severity:** Not a code fix, so the 1-5 scale doesn't apply cleanly; the contribution is a sourced literature summary with no new claims of its own, scoped to what each 2019 team's own text actually says.

</details>

#### Project-MONAI (2 repos)

<details>
<summary><a href="https://github.com/Project-MONAI/MONAI">Project-MONAI/MONAI</a> ⭐ 8.9k 🔥 +2 today — 3 metrics fixes incl. silently wrong Dice/IoU scores (Severity 4/5)</summary>

3 merged PRs in the metrics module:
- [#8956](https://github.com/Project-MONAI/MONAI/pull/8956) fixed a divide-by-zero in the pydicom affine computation for single-slice volumes.
- [#9134](https://github.com/Project-MONAI/MONAI/pull/9134) fixed `MeanIoU`'s `ignore_index` zeroing a whole channel instead of masking voxels, so it disagreed with `compute_dice()` on identical input, 1.0 versus 0.667, despite sharing the same docstring wording, and had shipped untested since PR #8757.
- [#9171](https://github.com/Project-MONAI/MONAI/pull/9171) fixed the same class of gap one level deeper: `DiceHelper`'s `per_component` connected-component path never received the `ignore_index` mask the regular per-channel path already applies, so combining the two options silently scored ignored voxels as if nothing were ignored.
- **Impact:** #8956 hit single-slice DICOM series, localizers and scouts, which are routine in practice, crashing instead of producing a usable affine. #9134 and #9171 both produce a silently wrong metric value with no error, the worse failure mode in a library used to report a model's accuracy.
- #9134 and #9171 were both found through sibling comparison across MONAI's own metric functions, which kept making the same category of mistake in a new corner of the same module.
- **Severity:** 4/5 across all three. Single-slice volumes are routine, not an edge case, and a silently wrong metric is worse than a crash.

</details>
<details>
<summary><a href="https://github.com/Project-MONAI/MONAILabel">Project-MONAI/MONAILabel</a> ⭐ 929 🔥 +1 today — Fixed DICOM-SEG exports losing segment display color on one export path (Severity 2/5)</summary>

1 merged PR:
- [#1939](https://github.com/Project-MONAI/MONAILabel/pull/1939) fixed the highdicom DICOM-SEG export path building every `SegmentDescription` without a `display_color`, leaving `RecommendedDisplayCIELabValue` unset, the same user-visible symptom as #1751 but reached through the highdicom path instead of the ITK/dcmqi path #1909 had already fixed, which explicitly left this path for a follow-up. Reused the ITK path's own color source (per-segment color, falling back to `GENERIC_ANATOMY_COLORS`) through highdicom's own `CIELabColor.from_rgb`.
- **Impact:** Every DICOM-SEG export produced through the highdicom path rendered with no anatomically meaningful color in any downstream viewer, a usability regression rather than a crash, identical in symptom to a gap a sibling code path had already closed.
- **Severity:** 2/5. Cosmetic but real and reachable on an entire export path, confirmed with a round-trip encode/decode test against the live `highdicom` package rather than assumed.

</details>

### Co-authored credit (not in contributor graph)

<details>
<summary><a href="https://github.com/Imbad0202/academic-research-skills">Imbad0202/academic-research-skills</a> ⭐ 62.0k 🔥 +65 today — Co-authored a Copilot-compatibility concept the maintainer rebuilt and merged</summary>

Submitted a GitHub Copilot compatibility concept ([#457](https://github.com/Imbad0202/academic-research-skills/pull/457)). The maintainer liked the pointer-file approach and rebuilt it with corrections as [#465](https://github.com/Imbad0202/academic-research-skills/pull/465) (merged), crediting the idea through `Co-authored-by`.
- **Note:** GitHub's contributor graph is built from the git author field only and omits co-author trailers. This credit is real and verifiable in the merged commit, though it will not show as a contributor avatar.
- Two earlier utility-mode PRs were closed as architectural mismatches with the repo's thin-trigger pattern.

</details>

### Under review

<!-- OSS-TABLE:START -->
| Repo | Stars | PR | What it fixes |
|---|---|---|---|
| [google-research/timesfm](https://github.com/google-research/timesfm) | 36.7k | [#579](https://github.com/google-research/timesfm/pull/579) | Fix MLX signed_log giving zero gradient at x == 0 |
| [wheresryan22/anatomy](https://github.com/wheresryan22/anatomy) | 33.3k | [#150](https://github.com/wheresryan22/anatomy/pull/150) | print.mjs: also look in the Windows Playwright cache for Chrome |
| [Lightning-AI/pytorch-lightning](https://github.com/Lightning-AI/pytorch-lightning) | 31.6k | [#22145](https://github.com/Lightning-AI/pytorch-lightning/pull/22145) | Fix step-interval scheduler frequency under gradient accumulation |
| [NVIDIA/NemoClaw](https://github.com/NVIDIA/NemoClaw) | 23.3k | [#13925](https://github.com/NVIDIA/NemoClaw/pull/13925) | Enforce Hermes's 64k Ollama context-window floor on inference set, no… |
| [NVIDIA/NemoClaw](https://github.com/NVIDIA/NemoClaw) | 23.3k | [#14832](https://github.com/NVIDIA/NemoClaw/pull/14832) | Fix codebase-growth-guardrails beforeAll hook timeout |
| [NVIDIA/Megatron-LM](https://github.com/NVIDIA/Megatron-LM) | 18.9k | [#8649](https://github.com/NVIDIA/Megatron-LM/pull/8649) | Fix AbsorbedMLA to respect explicit config.softmax_scale override |
| [NVIDIA/DeepLearningExamples](https://github.com/NVIDIA/DeepLearningExamples) | 14.9k | [#1470](https://github.com/NVIDIA/DeepLearningExamples/pull/1470) | Fix BERT pretraining periodic loss logging to average across all ranks |
| [NVIDIA/TensorRT](https://github.com/NVIDIA/TensorRT) | 13.6k | [#4900](https://github.com/NVIDIA/TensorRT/pull/4900) | Resolve negative axis in ScatterElements plugin before indexing Dims |
| [Project-MONAI/MONAI](https://github.com/Project-MONAI/MONAI) | 8.9k | [#9268](https://github.com/Project-MONAI/MONAI/pull/9268) | fix(metrics): SurfaceDistanceMetric leaks inf for ignore_index channel |
| [timeseriesAI/tsai](https://github.com/timeseriesAI/tsai) | 6.2k | [#990](https://github.com/timeseriesAI/tsai/pull/990) | Fix TSNormalize(by_sample=True) corrupting variables excluded from a listy by_var |
| [NVIDIA/Model-Optimizer](https://github.com/NVIDIA/Model-Optimizer) | 5.9k | [#3291](https://github.com/NVIDIA/Model-Optimizer/pull/3291) | fix(quantization): pad MXFP4QTensor blocks like its sibling QTensor types |
| [pytorch/rl](https://github.com/pytorch/rl) | 3.7k | [#5005](https://github.com/pytorch/rl/pull/5005) | [BugFix] DDPGLoss should not require priority_weight as an in_key |
| [Farama-Foundation/PettingZoo](https://github.com/Farama-Foundation/PettingZoo) | 3.6k | [#1684](https://github.com/Farama-Foundation/PettingZoo/pull/1684) | Fix MultiEpisodeEnv leaving every agent untruncated at the episode limit |
| [NVIDIA-NeMo/Nemotron](https://github.com/NVIDIA-NeMo/Nemotron) | 2.9k | [#401](https://github.com/NVIDIA-NeMo/Nemotron/pull/401) | Isolate non-default config artifacts in nano3/super3/ultra3/omni3 data prep |
| [CamDavidsonPilon/lifelines](https://github.com/CamDavidsonPilon/lifelines) | 2.6k | [#1721](https://github.com/CamDavidsonPilon/lifelines/pull/1721) | Fix swapped lower/upper confidence interval columns in BreslowFlemingHarringtonFitter |
| [TorchIO-project/torchio](https://github.com/TorchIO-project/torchio) | 2.5k | [#1518](https://github.com/TorchIO-project/torchio/pull/1518) | Compute normalization statistics per sample |
| [TorchIO-project/torchio](https://github.com/TorchIO-project/torchio) | 2.5k | [#1527](https://github.com/TorchIO-project/torchio/pull/1527) | Fix include/exclude being silently ignored in 9 remaining transforms |
| [TorchIO-project/torchio](https://github.com/TorchIO-project/torchio) | 2.5k | [#1541](https://github.com/TorchIO-project/torchio/pull/1541) | Fix Crop/CropOrPad silently leaving a fully-cropped axis uncropped |
| [TorchIO-project/torchio](https://github.com/TorchIO-project/torchio) | 2.5k | [#1549](https://github.com/TorchIO-project/torchio/pull/1549) | Fix EnsureShapeMultiple computing target shape from the wrong image |
| [TorchIO-project/torchio](https://github.com/TorchIO-project/torchio) | 2.5k | [#1559](https://github.com/TorchIO-project/torchio/pull/1559) | Fix SequentialLabels computing remapping from only the first batch sample |
| [TorchIO-project/torchio](https://github.com/TorchIO-project/torchio) | 2.5k | [#1572](https://github.com/TorchIO-project/torchio/pull/1572) | Match LabelsToImage mean/std ranges to labels by value, not position |
| [TorchIO-project/torchio](https://github.com/TorchIO-project/torchio) | 2.5k | [#1574](https://github.com/TorchIO-project/torchio/pull/1574) | Discover LabelsToImage labels across the whole batch, not just sample 0 |
| [TorchIO-project/torchio](https://github.com/TorchIO-project/torchio) | 2.5k | [#1580](https://github.com/TorchIO-project/torchio/pull/1580) | Resample a second image using its own affine, not the first image's |
| [TorchIO-project/torchio](https://github.com/TorchIO-project/torchio) | 2.5k | [#1582](https://github.com/TorchIO-project/torchio/pull/1582) | Undo a shared-target Resample onto each image own original grid |
| [RikiyaT/lm_understand-logs](https://github.com/RikiyaT/lm_understand-logs) | 1.4k | [#10](https://github.com/RikiyaT/lm_understand-logs/pull/10) | Fix acc_lenient always null for non-sharded eval runs in merge.py |
| [google-deepmind/alphagenome_research](https://github.com/google-deepmind/alphagenome_research) | 945 | [#30](https://github.com/google-deepmind/alphagenome_research/pull/30) | Mask opposite-strand tracks in GeneIntervalScorer.finalize_interval |
| [google-deepmind/alphagenome_research](https://github.com/google-deepmind/alphagenome_research) | 945 | [#31](https://github.com/google-deepmind/alphagenome_research/pull/31) | Fix SpliceSitesJunctionHead mask counting named-Padding tissues as real |
| [scverse/anndata](https://github.com/scverse/anndata) | 794 | [#2517](https://github.com/scverse/anndata/pull/2517) | test(backed): add regression for filename=None after read_h5ad |
| [scverse/anndata](https://github.com/scverse/anndata) | 794 | [#2737](https://github.com/scverse/anndata/pull/2737) | Fix Reindexer._apply_to_dask_array densifying a sparse zero-axis input |
| [scverse/anndata](https://github.com/scverse/anndata) | 794 | [#2761](https://github.com/scverse/anndata/pull/2761) | Fix intermittent test_dask_view_mem memory-ceiling failures on hatch-test.min |
| [NVIDIA-BioNeMo/bionemo-agent-toolkit](https://github.com/NVIDIA-BioNeMo/bionemo-agent-toolkit) | 550 | [#61](https://github.com/NVIDIA-BioNeMo/bionemo-agent-toolkit/pull/61) | Fix ColabFold MSA script dropping selenomethionine (MSE) residues |
| [fooof-tools/fooof](https://github.com/fooof-tools/fooof) | 456 | [#413](https://github.com/fooof-tools/fooof/pull/413) | Fix get_group(None, ...) producing wrong-shaped/empty event_time_results |
| [neurodsp-tools/neurodsp](https://github.com/neurodsp-tools/neurodsp) | 363 | [#371](https://github.com/neurodsp-tools/neurodsp/pull/371) | Fix off-by-one sample shift in burst-duration filtering |
| [Proximal-Labs/frontier-swe](https://github.com/Proximal-Labs/frontier-swe) | 241 | [#87](https://github.com/Proximal-Labs/frontier-swe/pull/87) | Mount persisted trial-state volume at sandbox startup |
| [Proximal-Labs/frontier-swe](https://github.com/Proximal-Labs/frontier-swe) | 241 | [#88](https://github.com/Proximal-Labs/frontier-swe/pull/88) | dart-style-haskell: fix instruction.md reference to nonexistent test dir |
| [NVIDIA/Deep-Learning-Accelerator-SW](https://github.com/NVIDIA/Deep-Learning-Accelerator-SW) | 239 | [#38](https://github.com/NVIDIA/Deep-Learning-Accelerator-SW/pull/38) | Replace removed np.product with np.prod |
| [NVIDIA/Deep-Learning-Accelerator-SW](https://github.com/NVIDIA/Deep-Learning-Accelerator-SW) | 239 | [#40](https://github.com/NVIDIA/Deep-Learning-Accelerator-SW/pull/40) | Fix bias-less Conv handling in fuse_convs_horizontally |
| [NVIDIA/Deep-Learning-Accelerator-SW](https://github.com/NVIDIA/Deep-Learning-Accelerator-SW) | 239 | [#42](https://github.com/NVIDIA/Deep-Learning-Accelerator-SW/pull/42) | Cast scale to float in save_scales to keep it JSON-serializable |
| [neuralinkcorp/datarepo](https://github.com/neuralinkcorp/datarepo) | 221 | [#87](https://github.com/neuralinkcorp/datarepo/pull/87) | Accept ISO date/datetime strings in ParquetTable filters |
| [neuralinkcorp/datarepo](https://github.com/neuralinkcorp/datarepo) | 221 | [#94](https://github.com/neuralinkcorp/datarepo/pull/94) | Cast date/datetime filter values explicitly for ClickHouseTable |
| [neuralinkcorp/datarepo](https://github.com/neuralinkcorp/datarepo) | 221 | [#95](https://github.com/neuralinkcorp/datarepo/pull/95) | Fix SQL-style filter snippet rendering unrenderable values as [object Object] |
| [google-deepmind/neural_testbed](https://github.com/google-deepmind/neural_testbed) | 192 | [#9](https://github.com/google-deepmind/neural_testbed/pull/9) | Fix correlated PRNG keys in GaussianSampleKL.kl_estimate |
| [google-research/dream-rsi](https://github.com/google-research/dream-rsi) | 139 | [#1](https://github.com/google-research/dream-rsi/pull/1) | Fix CodexAgent leaving orphaned subprocesses on timeout/shutdown |
| [pactools/pactools](https://github.com/pactools/pactools) | 109 | [#42](https://github.com/pactools/pactools/pull/42) | Reject bandpass centers at or above Nyquist, fix auto grid endpoint |
| [NVIDIA-BioNeMo/RNAPro](https://github.com/NVIDIA-BioNeMo/RNAPro) | 105 | [#7](https://github.com/NVIDIA-BioNeMo/RNAPro/pull/7) | Fix get_prot_nuc_frame checking only the first frame atom |
| [bio-learn/biolearn](https://github.com/bio-learn/biolearn) | 96 | [#229](https://github.com/bio-learn/biolearn/pull/229) | doc: show how to use a custom cache location and size |
| [bio-learn/biolearn](https://github.com/bio-learn/biolearn) | 96 | [#230](https://github.com/bio-learn/biolearn/pull/230) | feat: add CKD methylation risk score from Jones et al. 2024 |
| [bio-learn/biolearn](https://github.com/bio-learn/biolearn) | 96 | [#234](https://github.com/bio-learn/biolearn/pull/234) | fix: compute_age_group_stats always reports zero samples for both sexes |
| [bio-learn/biolearn](https://github.com/bio-learn/biolearn) | 96 | [#241](https://github.com/bio-learn/biolearn/pull/241) | fix: PC-clock models silently produce a meaningless prediction on zero CpG overlap |
| [bio-learn/biolearn](https://github.com/bio-learn/biolearn) | 96 | [#242](https://github.com/bio-learn/biolearn/pull/242) | fix: remove leftover debug prints from impute_with_center |
| [bio-learn/biolearn](https://github.com/bio-learn/biolearn) | 96 | [#246](https://github.com/bio-learn/biolearn/pull/246) | fix: mortality Cox functions crash on missing years_until_death or age |
| [bio-learn/biolearn](https://github.com/bio-learn/biolearn) | 96 | [#247](https://github.com/bio-learn/biolearn/pull/247) | fix: get_predictions name validation is unreachable dead code |
| [bio-learn/biolearn](https://github.com/bio-learn/biolearn) | 96 | [#253](https://github.com/bio-learn/biolearn/pull/253) | fix: stop two examples from crashing on the DownSyndrome model (#249) |
| [bio-learn/biolearn](https://github.com/bio-learn/biolearn) | 96 | [#258](https://github.com/bio-learn/biolearn/pull/258) | Remove two confirmed-dead code paths |
| [open-h/open-h-mrd](https://github.com/open-h/open-h-mrd) | 40 | [#1](https://github.com/open-h/open-h-mrd/pull/1) | Fix README typo and broken Discord link markdown |
| [NVIDIA-BioNeMo/cuik-molmaker](https://github.com/NVIDIA-BioNeMo/cuik-molmaker) | 38 | [#8](https://github.com/NVIDIA-BioNeMo/cuik-molmaker/pull/8) | Fix self-loop zero-fill writing to the wrong location and size |
| [NVIDIA-BioNeMo/megalodon](https://github.com/NVIDIA-BioNeMo/megalodon) | 29 | [#2](https://github.com/NVIDIA-BioNeMo/megalodon/pull/2) | Fix double-indexing of batch in discrete_fm interpolate_edges |
| [NVIDIA-BioNeMo/warpKAN](https://github.com/NVIDIA-BioNeMo/warpKAN) | 5 | [#1](https://github.com/NVIDIA-BioNeMo/warpKAN/pull/1) | Fix order-3/4 backward B-spline kernels excluding left grid boundary |
| [udgamlabs/tinyrealm](https://github.com/udgamlabs/tinyrealm) | 4 | [#1](https://github.com/udgamlabs/tinyrealm/pull/1) | Fix GPU buffer leak on step() inference-error path |
| [AIdoGood/AIdoGood](https://github.com/AIdoGood/AIdoGood) | 3 | [#64](https://github.com/AIdoGood/AIdoGood/pull/64) | fix: 404 page has no og tags and reused mentors.htmls description |
| [AIdoGood/AIdoGood](https://github.com/AIdoGood/AIdoGood) | 3 | [#67](https://github.com/AIdoGood/AIdoGood/pull/67) | fix: hospital-price-transparency leads counted as volunteers |
| [Moqri-Lab/Human-Aging-Atlas](https://github.com/Moqri-Lab/Human-Aging-Atlas) | 2 | [#10](https://github.com/Moqri-Lab/Human-Aging-Atlas/pull/10) | fix: a Reactome pathway with several physical entities duplicated the protein or metabolite |
| [Moqri-Lab/Human-Aging-Atlas](https://github.com/Moqri-Lab/Human-Aging-Atlas) | 2 | [#11](https://github.com/Moqri-Lab/Human-Aging-Atlas/pull/11) | fix: source-replay validator checks a qualifier name the data never uses |
| [Moqri-Lab/Human-Aging-Atlas](https://github.com/Moqri-Lab/Human-Aging-Atlas) | 2 | [#12](https://github.com/Moqri-Lab/Human-Aging-Atlas/pull/12) | fix: load_longevity crashes on a retained row with no LongevityMap report ID |
| [Moqri-Lab/Human-Aging-Atlas](https://github.com/Moqri-Lab/Human-Aging-Atlas) | 2 | [#5](https://github.com/Moqri-Lab/Human-Aging-Atlas/pull/5) | fix: keep all 307 GenAge genes instead of dropping 21 |
| [Moqri-Lab/Human-Aging-Atlas](https://github.com/Moqri-Lab/Human-Aging-Atlas) | 2 | [#6](https://github.com/Moqri-Lab/Human-Aging-Atlas/pull/6) | feat: make atlas and module search and filters shareable as links |
| [Moqri-Lab/Human-Aging-Atlas](https://github.com/Moqri-Lab/Human-Aging-Atlas) | 2 | [#8](https://github.com/Moqri-Lab/Human-Aging-Atlas/pull/8) | fix: gene and pathway views disagreed on which Reactome row to show |
| [Moqri-Lab/Human-Aging-Atlas](https://github.com/Moqri-Lab/Human-Aging-Atlas) | 2 | [#9](https://github.com/Moqri-Lab/Human-Aging-Atlas/pull/9) | fix: remove dead gene-selection code that referenced undefined names |
| [Moqri-Lab/KnowledgeMap](https://github.com/Moqri-Lab/KnowledgeMap) | 1 | [#14](https://github.com/Moqri-Lab/KnowledgeMap/pull/14) | fix: via_therapy evidence order was nondeterministic across builds |
| [Moqri-Lab/KnowledgeMap](https://github.com/Moqri-Lab/KnowledgeMap) | 1 | [#15](https://github.com/Moqri-Lab/KnowledgeMap/pull/15) | fix: node_var and per-edge items order was nondeterministic across builds |
| [Moqri-Lab/KnowledgeMap](https://github.com/Moqri-Lab/KnowledgeMap) | 1 | [#16](https://github.com/Moqri-Lab/KnowledgeMap/pull/16) | Remove unused drugpos dict and a dl dict immediately overwritten by a second one |
| [Moqri-Lab/KnowledgeMap](https://github.com/Moqri-Lab/KnowledgeMap) | 1 | [#22](https://github.com/Moqri-Lab/KnowledgeMap/pull/22) | fix: CFTR interventions all get sign minus regardless of dir |
| [Moqri-Lab/KnowledgeMap](https://github.com/Moqri-Lab/KnowledgeMap) | 1 | [#5](https://github.com/Moqri-Lab/KnowledgeMap/pull/5) | fix: quotes on 6 genetics-arm steps did not support the causal claim |
| [Moqri-Lab/KnowledgeMap](https://github.com/Moqri-Lab/KnowledgeMap) | 1 | [#7](https://github.com/Moqri-Lab/KnowledgeMap/pull/7) | fix: ta_e1/ta_e10 quote describes correlation, not the hyperphosphorylation claim |
| [Moqri-Lab/KnowledgeMap](https://github.com/Moqri-Lab/KnowledgeMap) | 1 | [#9](https://github.com/Moqri-Lab/KnowledgeMap/pull/9) | fix: edge merge kept status by iteration order instead of strength |
| [Moqri-Lab/hospitals](https://github.com/Moqri-Lab/hospitals) | 1 | [#140](https://github.com/Moqri-Lab/hospitals/pull/140) | Fix Northwest Mississippi Regional Medical Center name and price-file domain |
| [Moqri-Lab/hospitals](https://github.com/Moqri-Lab/hospitals) | 1 | [#142](https://github.com/Moqri-Lab/hospitals/pull/142) | fix: osm() trusted Overpass elements even when a remark reported an error |
| [udgamlabs/nanocast](https://github.com/udgamlabs/nanocast) | 1 | [#1](https://github.com/udgamlabs/nanocast/pull/1) | Verify published checksums, load checkpoints safely, validate --lat |
| [AIdoGood/john](https://github.com/AIdoGood/john) | 0 | [#13](https://github.com/AIdoGood/john/pull/13) | fix: GRCh37 recheck rows no longer labeled grch38 |
| [AIdoGood/john](https://github.com/AIdoGood/john) | 0 | [#14](https://github.com/AIdoGood/john/pull/14) | fix: RCCX fusion classification matched gene names inside between-X-and-Y text |
| [AIdoGood/john](https://github.com/AIdoGood/john) | 0 | [#15](https://github.com/AIdoGood/john/pull/15) | fix: gene_set reading crashes on a gzipped --genes file |
| [AIdoGood/john](https://github.com/AIdoGood/john) | 0 | [#16](https://github.com/AIdoGood/john/pull/16) | fix: hard gene set missing TNXB breaks the RCCX window it is used for |
| [Moqri-Lab/APOE4.science](https://github.com/Moqri-Lab/APOE4.science) | 0 | [#10](https://github.com/Moqri-Lab/APOE4.science/pull/10) | fix: remove a non-standard meta tag shipped on every page |
| [Moqri-Lab/APOE4.science](https://github.com/Moqri-Lab/APOE4.science) | 0 | [#23](https://github.com/Moqri-Lab/APOE4.science/pull/23) | fix: forest-plot caption claimed East Asian cohorts were in the 68,756 total shown |
| [Moqri-Lab/APOE4.science](https://github.com/Moqri-Lab/APOE4.science) | 0 | [#24](https://github.com/Moqri-Lab/APOE4.science/pull/24) | fix: build.py crashes with SyntaxError on Python 3.10/3.11 |
| [Moqri-Lab/APOE4.science](https://github.com/Moqri-Lab/APOE4.science) | 0 | [#9](https://github.com/Moqri-Lab/APOE4.science/pull/9) | fix: specify UTF-8 encoding explicitly in tools/build.py |
| [Moqri-Lab/AlzPrevention](https://github.com/Moqri-Lab/AlzPrevention) | 0 | [#11](https://github.com/Moqri-Lab/AlzPrevention/pull/11) | fix: stop pill color was overridden back to the sister site's crimson |
| [Moqri-Lab/AlzPrevention](https://github.com/Moqri-Lab/AlzPrevention) | 0 | [#2](https://github.com/Moqri-Lab/AlzPrevention/pull/2) | fix: hint that the mobile nav scrolls instead of cutting it off silently |
| [Moqri-Lab/AlzPrevention](https://github.com/Moqri-Lab/AlzPrevention) | 0 | [#6](https://github.com/Moqri-Lab/AlzPrevention/pull/6) | fix: ACTIVE row cited the wrong sample size and invented percentages |
| [Moqri-Lab/AlzPrevention](https://github.com/Moqri-Lab/AlzPrevention) | 0 | [#7](https://github.com/Moqri-Lab/AlzPrevention/pull/7) | fix: shared links show no preview image on social media |
| [Moqri-Lab/AlzPrevention](https://github.com/Moqri-Lab/AlzPrevention) | 0 | [#8](https://github.com/Moqri-Lab/AlzPrevention/pull/8) | Assert table() ids and rows stay the same length |
| [Moqri-Lab/grants](https://github.com/Moqri-Lab/grants) | 0 | [#10](https://github.com/Moqri-Lab/grants/pull/10) | fix: exclude a confirmed false positive from the Alzheimer award set |
| [Moqri-Lab/grants](https://github.com/Moqri-Lab/grants) | 0 | [#11](https://github.com/Moqri-Lab/grants/pull/11) | Remove a stray test file and an unused dashboard prototype archive |
| [Moqri-Lab/grants](https://github.com/Moqri-Lab/grants) | 0 | [#12](https://github.com/Moqri-Lab/grants/pull/12) | Remove the dead sub-award filter on the client |
| [Moqri-Lab/grants](https://github.com/Moqri-Lab/grants) | 0 | [#4](https://github.com/Moqri-Lab/grants/pull/4) | fix: merge multi-year awards from NIH's sibling PHS agencies, not just NIH |
| [Moqri-Lab/grants](https://github.com/Moqri-Lab/grants) | 0 | [#9](https://github.com/Moqri-Lab/grants/pull/9) | fix: title-casing was flattening already-correct institution names |
| [Moqri-Lab/moqri-lab.github.io](https://github.com/Moqri-Lab/moqri-lab.github.io) | 0 | [#5](https://github.com/Moqri-Lab/moqri-lab.github.io/pull/5) | Fix unclosed Contact nav link on research.html and publications.html |
| [Moqri-Lab/moqri-lab.github.io](https://github.com/Moqri-Lab/moqri-lab.github.io) | 0 | [#6](https://github.com/Moqri-Lab/moqri-lab.github.io/pull/6) | fix: orphaned nav rule declarations break CSS parsing in style.css |
| [moqri/crimes-explained](https://github.com/moqri/crimes-explained) | 0 | [#10](https://github.com/moqri/crimes-explained/pull/10) | fix: search highlighting silently skips some matching text nodes |
| [moqri/crimes-explained](https://github.com/moqri/crimes-explained) | 0 | [#11](https://github.com/moqri/crimes-explained/pull/11) | fix: without_words missed wilfully and purposely as mental-state words |
| [moqri/crimes-explained](https://github.com/moqri/crimes-explained) | 0 | [#12](https://github.com/moqri/crimes-explained/pull/12) | fix: give ny/build_ny.py the same act-gap fill pass as ca, ma and federal |
| [moqri/crimes-explained](https://github.com/moqri/crimes-explained) | 0 | [#13](https://github.com/moqri/crimes-explained/pull/13) | fix: CA and NY constitution paragraph labels render as plain text |
| [moqri/crimes-explained](https://github.com/moqri/crimes-explained) | 0 | [#8](https://github.com/moqri/crimes-explained/pull/8) | Stop act highlights from swallowing the penalty clause or mental-state wording |
| [moqri/crimes-explained](https://github.com/moqri/crimes-explained) | 0 | [#9](https://github.com/moqri/crimes-explained/pull/9) | fix: regenerate related.json after the Cal. Penal Code 245 summary correction |
| [moqri/expert-wiki](https://github.com/moqri/expert-wiki) | 0 | [#101](https://github.com/moqri/expert-wiki/pull/101) | tools: remove the dead duplicate paper_url definition |
| [moqri/expert-wiki](https://github.com/moqri/expert-wiki) | 0 | [#104](https://github.com/moqri/expert-wiki/pull/104) | fix: manuscript review fallback can cite a paper with no abstract |
| [moqri/expert-wiki](https://github.com/moqri/expert-wiki) | 0 | [#109](https://github.com/moqri/expert-wiki/pull/109) | Fix a namesake false match in the new-paper name check |
| [moqri/expert-wiki](https://github.com/moqri/expert-wiki) | 0 | [#110](https://github.com/moqri/expert-wiki/pull/110) | Fix abstracts showing raw HTML entities and stray tags as literal text |
| [moqri/expert-wiki](https://github.com/moqri/expert-wiki) | 0 | [#111](https://github.com/moqri/expert-wiki/pull/111) | fix: remove unreachable and colleagues branch from cite_name |
| [moqri/expert-wiki](https://github.com/moqri/expert-wiki) | 0 | [#112](https://github.com/moqri/expert-wiki/pull/112) | fix: review panel word tokenizer drops 2-letter terms like AI |
| [moqri/expert-wiki](https://github.com/moqri/expert-wiki) | 0 | [#115](https://github.com/moqri/expert-wiki/pull/115) | fix: name matching misses authors whose PubMed record has only Initials, no ForeName |
| [moqri/expert-wiki](https://github.com/moqri/expert-wiki) | 0 | [#97](https://github.com/moqri/expert-wiki/pull/97) | fix: the fallback search can cite a paper that has no abstract |
| [udgamlabs/pocketmarket](https://github.com/udgamlabs/pocketmarket) | 0 | [#1](https://github.com/udgamlabs/pocketmarket/pull/1) | Guard portfolio weights against zero sum, unknown assets, and negatives |
<!-- OSS-TABLE:END -->

### Organizations

Owners of the repos above where a PR has merged, tagged rather than named.

<!-- OSS-ORGS:START -->
**30 organizations, 45 repos.**

<p><a href="https://github.com/AIdoGood" title="AIdoGood"><img src="https://github.com/AIdoGood.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="AIdoGood"/></a> <a href="https://github.com/Het-Bhavsar" title="Het-Bhavsar"><img src="https://github.com/Het-Bhavsar.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="Het-Bhavsar"/></a> <a href="https://github.com/Imbad0202" title="Imbad0202"><img src="https://github.com/Imbad0202.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="Imbad0202"/></a> <a href="https://github.com/InsightSoftwareConsortium" title="InsightSoftwareConsortium"><img src="https://github.com/InsightSoftwareConsortium.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="InsightSoftwareConsortium"/></a> <a href="https://github.com/MRtrix3" title="MRtrix3"><img src="https://github.com/MRtrix3.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="MRtrix3"/></a> <a href="https://github.com/MakazhanAlpamys" title="MakazhanAlpamys"><img src="https://github.com/MakazhanAlpamys.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="MakazhanAlpamys"/></a> <a href="https://github.com/Moqri-Lab" title="Moqri-Lab"><img src="https://github.com/Moqri-Lab.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="Moqri-Lab"/></a> <a href="https://github.com/NVIDIA" title="NVIDIA"><img src="https://github.com/NVIDIA.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="NVIDIA"/></a> <a href="https://github.com/NVIDIA-BioNeMo" title="NVIDIA-BioNeMo"><img src="https://github.com/NVIDIA-BioNeMo.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="NVIDIA-BioNeMo"/></a> <a href="https://github.com/NeuroTechX" title="NeuroTechX"><img src="https://github.com/NeuroTechX.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="NeuroTechX"/></a> <a href="https://github.com/Project-MONAI" title="Project-MONAI"><img src="https://github.com/Project-MONAI.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="Project-MONAI"/></a> <a href="https://github.com/SpikeInterface" title="SpikeInterface"><img src="https://github.com/SpikeInterface.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="SpikeInterface"/></a> <a href="https://github.com/TechyCSR" title="TechyCSR"><img src="https://github.com/TechyCSR.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="TechyCSR"/></a> <a href="https://github.com/alphaXiv" title="alphaXiv"><img src="https://github.com/alphaXiv.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="alphaXiv"/></a> <a href="https://github.com/bio-learn" title="bio-learn"><img src="https://github.com/bio-learn.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="bio-learn"/></a> <a href="https://github.com/galaxyproject" title="galaxyproject"><img src="https://github.com/galaxyproject.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="galaxyproject"/></a> <a href="https://github.com/google" title="google"><img src="https://github.com/google.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="google"/></a> <a href="https://github.com/jordan-gibbs" title="jordan-gibbs"><img src="https://github.com/jordan-gibbs.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="jordan-gibbs"/></a> <a href="https://github.com/keras-team" title="keras-team"><img src="https://github.com/keras-team.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="keras-team"/></a> <a href="https://github.com/neuralinkcorp" title="neuralinkcorp"><img src="https://github.com/neuralinkcorp.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="neuralinkcorp"/></a> <a href="https://github.com/neuropsychology" title="neuropsychology"><img src="https://github.com/neuropsychology.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="neuropsychology"/></a> <a href="https://github.com/nilearn" title="nilearn"><img src="https://github.com/nilearn.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="nilearn"/></a> <a href="https://github.com/nipy" title="nipy"><img src="https://github.com/nipy.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="nipy"/></a> <a href="https://github.com/opencv" title="opencv"><img src="https://github.com/opencv.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="opencv"/></a> <a href="https://github.com/pydicom" title="pydicom"><img src="https://github.com/pydicom.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="pydicom"/></a> <a href="https://github.com/scverse" title="scverse"><img src="https://github.com/scverse.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="scverse"/></a> <a href="https://github.com/sunlabuiuc" title="sunlabuiuc"><img src="https://github.com/sunlabuiuc.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="sunlabuiuc"/></a> <a href="https://github.com/udgamlabs" title="udgamlabs"><img src="https://github.com/udgamlabs.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="udgamlabs"/></a> <a href="https://github.com/unstablebuild" title="unstablebuild"><img src="https://github.com/unstablebuild.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="unstablebuild"/></a> <a href="https://github.com/wheresryan22" title="wheresryan22"><img src="https://github.com/wheresryan22.png" width="44" height="44" style="border-radius:50%;margin:0 4px" alt="wheresryan22"/></a> </p>
<!-- OSS-ORGS:END -->

## Contact

- Email: sn3199@columbia.edu
- LinkedIn: https://www.linkedin.com/in/nanda-siddhardha/
- Medium: https://medium.com/@nandasiddhardha
- ResearchGate: https://researchgate.net/profile/Nanda-Siddhardha

---

<!-- CUMULATIVE-STARS:START -->
**345.1k combined stars** across the 45 repos above (sum of each repo's current count, not a dedup of my own contribution).
<!-- CUMULATIVE-STARS:END -->

<!-- LAST-UPDATED:START -->
This page refreshes automatically every day around 13:00 UTC (1:00 PM UTC) via GitHub Actions. Last run: 2026-12-28 15:43 UTC.
<!-- LAST-UPDATED:END -->
