# Owned LFE examples

This directory is an editable snapshot of the 22 tracked example files from
`lfe/lfe` commit `0aa820e93bb592a821fe0a50b1db7e8926e56b30` (`develop`), copied
for lfmt Project05 Arc09 slice01. It contains 20 `.lfe` modules and two
executable scripts. The initial files retain their upstream bytes, executable
modes and copyright/license notices. This is an owned snapshot: there is no
automatic sync requirement.

Run `make examples` from the lfmt source root to compile and exercise the full
corpus. Set `EXAMPLES_ROOT=/absolute/path/to/copy` to run the same suite against
another complete example tree. The command prints its selected files and test
cases before outcomes and fails for missing or empty input.

Duncan can edit these files directly as canonical-formatting inputs. Arc09
checks behavior; it does not declare the imported layout canonical. Arc07 owns
expected-output formatting fixtures and the Operator's style verdict. Preserve
the scripts' executable mode, shebang and emulator line when editing them.
