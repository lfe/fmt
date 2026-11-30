# Candidate PE formatting preview — Operator UAT input

Source candidate fa8b7e37a42a81f26ce8b558b3c68f9e85fdefb3,2026-11-30.
These are ACTUAL candidate outputs, not agreed style expectations or a UAT
verdict. Public route lfmt:new(#{engine=>pe,language=>lfe}) then lfmt:format,
current default width; no provider/default change. Arc08 explicit provider
selection is still needed before final real-provider UAT sign-off.

The three examples come from the existing LFE2.2.2 test-only corpus. Original
source spelling/line ranges are retained below; trailing blank spaces are
omitted only in the display. Actual validation inputs were unmodified. Both native UTF8 API and actual
compiler/file reader interpretations are preserved, and public repeat bytes
match for each excerpt. No runtime LFE dependency is implied. Formatting
preference remains Duncan's decision. Internal-state source credits Duncan
McGreggor; clj.lfe header credits Tim Dysinger, Duncan McGreggor and Eric Bailey;
these files carry Apache-2.0 notices in the pinned LFE distribution.

## new-account

LFE2.2.2 `examples/internal-state.lfe`, lines63–80.

Before (existing corpus):

```lisp
(defun new-account (name balance interest-rate)
  (lambda (message)
    (case message
      ('withdraw (lambda (amt)
                   (if (=< amt balance)
                     (new-account name (- balance amt) interest-rate)
                     (error 'insufficient-funds))))
      ('deposit (lambda (amt)
                  (new-account name (+ balance amt) interest-rate)))
      ('balance (lambda ()
                  balance))
      ('name (lambda ()
               name))
      ('apply-interest (lambda ()
                         (new-account
                          name
                          (+ balance (* balance interest-rate))
                          interest-rate))))))
```

After (actual PE candidate):

```lisp
(defun new-account (name balance interest-rate)
  (lambda (message)
    (case message
      ('withdraw
        (lambda (amt)
          (if (=< amt balance)
            (new-account name (- balance amt) interest-rate)
            (error 'insufficient-funds))))
      ('deposit (lambda (amt) (new-account name (+ balance amt) interest-rate)))
      ('balance (lambda () balance))
      ('name (lambda () name))
      ('apply-interest
        (lambda ()
          (new-account name
                       (+ balance (* balance interest-rate))
                       interest-rate))))))
```

## snd

LFE2.2.2 `examples/internal-state.lfe`, lines144–153.

Before (existing corpus):

```lisp
(defun snd
  ((object method-name arg) (when (not (is_list arg)))
   (snd object method-name `(,arg)))
  ((object method-name args)
   (! object `#(,(self) ,method-name ,args))
   (receive
     (`#(ok ,result)
      result)
     (error
      error))))
```

After (actual PE candidate):

```lisp
(defun snd
  ((object method-name arg)
    (when (not (is_list arg)))
    (snd object method-name `(,arg)))
  ((object method-name args)
    (! object `#(,(self) ,method-name ,args))
    (receive (`#(ok ,result) result) (error error))))
```

## if-let

LFE2.2.2 `src/clj.lfe`, lines203–216.

Before (existing corpus):

```lisp
(defmacro if-let args
  "((patt test)) then {{else}}
  If `test` evaluates to anything other than `'false` or `'undefined`,
  evaluate `then` with `patt` bound to the value of `test`,
  otherwise `else`, if supplied, else `'undefined`."
  (flet ((exp-if-let (patt test then else)
           `(case ,test
              ('false     ,else)
              ('undefined ,else)
              (,patt      ,then)
              (_          ,else))))
    (case args
      ((list (list patt test) then) (exp-if-let patt test then `'undefined))
      ((list (list patt test) then else) (exp-if-let patt test then else)))))
```

After (actual PE candidate):

```lisp
(defmacro if-let args
  "((patt test)) then {{else}}
  If `test` evaluates to anything other than `'false` or `'undefined`,
  evaluate `then` with `patt` bound to the value of `test`,
  otherwise `else`, if supplied, else `'undefined`."
  (flet
    ((exp-if-let (patt test then else)
       `(case ,test ('false ,else) ('undefined ,else) (,patt ,then) (_ ,else))))
    (case args
      ((list (list patt test) then) (exp-if-let patt test then `'undefined))
      ((list (list patt test) then else) (exp-if-let patt test then else)))))
```

## Accepted-source revalidation — 2026-11-30

After independent local source05 acceptance at
be317ca526d53316c9709030f03ae4d0598ad6d9, CDC reran the SAME three unmodified
LFE2.2.2 source excerpts/line ranges through the actual public PE route. All3
outputs byte-match the recorded fa8 After blocks above; both native UTF8 and
actual compiler/file meanings and public repeat bytes pass3/3 (tool591e3e).
The real CST changed, so this was actual reproduction, not source-tree
equivalence inference. No new examples or agreed style expectations; this
still awaits Duncan's preference/verdict and arc08 provider selection before
final real-provider UAT. Root integration/new matrix for be317 remain separate.
