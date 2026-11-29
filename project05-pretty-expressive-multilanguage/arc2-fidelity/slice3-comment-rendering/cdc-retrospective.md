# CDC retrospective — slice3 comment rendering

2026-11-29, CDC `/root/arc2_cdc`, selected built-in Codex gpt-6.1-sol/high.
Outcome: accepted public PE captured-line/block rendering at0ab7b2d, five source
passes / four substantive corrections. Two intake-only prompts are separate.
Inspected the governing plan, every issued prompt, dated returns and all four
independent reviews; this is analysis of this work, not a model comparison or
an independent trial of the methodology. The acceptance evidence is in
cdc-verification.md Review4, not supplied by this retrospective.

The production seam mattered. Replacing cst_to_sexpr rendering with opaque-CST
from_cst shaping retained constructors/comments instead of relying on the old
benchmark genericisation fallback. Independent native/generated checks stayed
green while direct public edge probes exposed genuine ownership and context
failures. Refusing the first changed block golden preserved the body-step
contract; the final helper fixes actual composed output rather than just tests.
The final production-only VM without lfe_io and35-file dual-mode audit make the
usable result concrete. Owner source checkout stayed clean; shared-cache effect
of the first pre-isolation --version remains unknown, not reconstructed.

CDC's initial packet preparation was incomplete: nested-block wording and a
nonexistent include/lfmt.hrl path required two intake corrections. Those occurred
before executed source refinements and must not be counted as implementation
passes. Later prompt authoring validated actual paths and supplied physical-
span, nesting, context and attachment witnesses. However, CDC's first feedback
still under-specified the **complete set of composer boundaries**: late reviews
found plain data joins, receive-after/bodyless branches and divergence between
plain/annotated prefix helpers. These were foreseeable inspection targets even
though broad tests passed. The final full four-prefix matrix should have been
part of the earlier composition review. Detailed prose alone did not establish
that every lowering path consumed the invariant.

CC preserved useful failures and returned clean stable ownership before each
review. That separation enabled source inspection and fresh reproduction without
reviewing a moving implementation. Native checks caught real public-iolist and
Dialyzer issues. Conversely, green AST/comment-count/idempotence checks missed
comments assigned to the wrong syntax node; the same source bytes can reach a
stable but wrong anchor. The explicit node-path/role oracle and structurally
discriminating code/data tests resolved that evidence weakness. The earlier
success-conditioned corpus reducer also hid input denominators; precomputing
all input rows exposed the true35/830/2062 population. Neither count nor green
unit totals substitute for property coverage.

The encoding episode is another oracle lesson. Matching a UTF-8 decoded reader
to a byte-oriented file reader caused a false mismatch in clj-tests; decoding
both sides would still miss the real compiler-file #"é" normalization control.
Inspecting pinned compiler/I/O/scanner source and running positive/negative mode
controls established what each equality means. The current corpus passes both;
the pre-existing non-corpus binary case is routed to arc07 before default,
without hiding it as a test problem or treating it as a new repair regression.

CDC also made diagnostic mistakes: a style preview omitted the existing test-
BEAM path, one encoding eval omitted spacing before a binary literal, an
io:getopts pattern assumed an ok tuple, and a planning read used the owner cwd.
These failed visibly and were corrected using actual paths/returned shapes;
crash output went to /tmp. Similar CC fixture/API-shape errors are retained in
the dated return. The evidence does not show unread instructions or a model
limitation. Exposure, elapsed effort and causal benefit of individual prompts
were not measured.

For subsequent slices, CDC has adopted two local preparation checks: inventory
all actual boundary composers and require wrong-output controls that distinguish
the claimed property, including input-failure accounting and encoding modes.
Slice4's prepared formal audit will test those controls; slice6 preparation
already inspected grammar shapes rather than relying on registry counts.
Follow-through owner is CDC at those closes: observe whether these checks catch
plausible false passes without masking real required failures. This is a scoped
proposal/observational follow-through, not proof that more checks or fewer
iterations are universally better. No framework/skill change is enacted here.
