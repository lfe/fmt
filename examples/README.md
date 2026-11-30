# Owned LFE examples

This directory is an editable snapshot of the 22 tracked example files from
`lfe/lfe` commit `0aa820e93bb592a821fe0a50b1db7e8926e56b30` (`develop`), copied
for lfmt Project05 Arc09 slice01. It contains 20 `.lfe` modules and two
executable scripts. The initial files retain their upstream bytes, executable
modes and copyright/license notices. This is an owned snapshot: there is no
automatic sync requirement.

Run `make examples` from the lfmt source root to compile and exercise the checked-in
corpus. Run `make examples-formatted` to pass every module and script body through
the public Fezzik and PE LFE formatters, then compile and exercise each output
tree with the same suite in fresh VMs. `make test`, `make check`, and `make ci`
include both gates. Set `EXAMPLES_ROOT=/absolute/path/to/copy` to run either gate
against another complete example tree. The runner reports the selected files and
cases before outcomes and fails for missing, empty, uncovered module, formatter,
projection, compilation, functional, script, timeout, or skipped-case failures.

The script checks preserve the first three complete lines (shebang, editor mode,
and emulator flags) and executable mode, while formatting the complete remaining
LFE body, including comments. This is a test adapter for scripts whose envelope
is not an LFE form; it does not claim the formatter supports whole scripts.

Duncan can edit these files directly as canonical-formatting inputs. Edit the
owned files, run both gates (or an aggregate), then carry the desired output to
Arc07/slice06 for exact-byte convention fixtures and UAT. Arc09 checks behavior;
it does not declare imported or current backend output canonical. There is no
automatic upstream sync or golden-output regeneration. Preserve the scripts'
executable mode and three-line envelope when editing them.
