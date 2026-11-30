# Slice01 CDC retrospective

CDC arc09_cdc,2026-11-30; outcome: independently ACCEPTb455d5a after initial
b5747eb was rejected. Inspected prompts, actual suite/helper/source imports,
CC intake/returns, real passing/failing Make paths and final native/generated
proof. This is process analysis, separate from cdc-verification.md's verdict.

The delivered result is useful:22 editable inputs,42 meaningful compile/runtime/
script cases, bounded fixtures and failure status. Early real execution exposed
profile-dependent otp_vsn generation and child IO/process details that the default-
profile prerequisite probe did not cover. The initial42-green candidate still
missed incorrect messenger output and extra script output; independent controls
proved those false passes. Consolidating lost state/order/output findings into
one two-file refinement resolved them without replaying unrelated production work.

CDC contributed a concrete error: I treated messenger-back's sent tuple as a
returned server PID. The actual final send expression returns the caller PID in
that tuple; cleanup killed the testcase. Reading the expression's return contract
resolved it, and the false advice/failure remains explicit. Future prompt recipes
must trace actual return values before prescribing lifecycle ownership. Counts
and fluent intake prose are also insufficient: guessed read extents were corrected,
and pass2's late readback was recorded honestly. Neither receipt repair establishes
behavioral acceptance; the independent source/Make gate does.

For slice02, carry one direct lesson: demonstrate the full public formatter-to-
selected-output-to-real-consumer path during author readiness, then preserve that
same boundary in the implementation and a credible broken-output control. Keep
script envelopes/selected populations explicit, and use the existing runner rather
than another validation framework. Root requested this consumer preflight and CDC
is performing it before dispatch. This is a scoped prompting recommendation, not
a controlled claim that one model or methodology is superior. No framework/memory
change is enacted. Arc close will revisit whether that preparation exposed faults
before implementation and whether remaining findings were handled within scope.
