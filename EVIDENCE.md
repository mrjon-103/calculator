# Coursework evidence

Use these headings to organise your own results and explanations. Replace
bracketed prompts and remove unused prompts. Supplied headings are permitted
reuse; the evidence and explanation must be your own. Refer to short saved
logs rather than pasting entire CI logs.

Staff will not open your private GitHub repository. Save PR pages and CI
runs as PDFs or screenshots, with short log excerpts, in `evidence/` and
give their paths below alongside the URLs.

Complete and commit this file with your other documentation before the final
release checks. Record the final release hash, CI run and fresh-checkout outcome
in the separately submitted `SUBMISSION.txt`, outside the repository, and
submit the final CI run as a separate PDF or screenshot.

## 1. Starting point and Git review

- Starting commit: 9496e68a124fe824bb4cd8558392ae3c4b6a65f7
- Reused lab files, tests and examples: For this coursework I am reusing all aspects of the in lab calculator build in weeks 1 - 5.
- Feature branch and PR: mrjon-103, https://github.com/mrjon-103/calculator.git 
- Self-review: currently, running git diff shows a clean tree however the current file and the files added from the student pack have not been added to the git workflow but will be in the next commit. 

## 2. Test failure, diagnosis and fix

Plan this before fixing the chosen missing requirement or defect. An initially
missing feature is acceptable; retain the test in the final suite.

- Requirement and retained test: R2, R7, R8 check.sh
- Expected result and actual failure: the expected results are for the first test to output a correct answer and the second test to check that calculattions can fail correctly
- Before/fix commits: "58f4de623aa581eb91b3b4b34046e8b9275d6b0e" was the first commit however the ci did not work which i fixed in "c79e8c15bb64c55bc90ec964f605678cdcbbce2b" and then removed unneeded information in "0610aeb7c19a5988c8f6bf760e65d5cad087ab2e" "calculator/evidence/before-commit.txt
- Failing/passing local runs: ./check.sh can be run to test the program "calculator/evidence/local-before.txt"
- Failing/passing CI runs: "https://github.com/mrjon-103/calculator/actions/runs/45473173374/job/138726303604" "0610aeb7c19a5988c8f6bf760e65d5cad087ab2e" /evidence/ci-before.txt /evidence/ci-before.png 
- CI diagnosis: both tests failed with the not implemented error
 =========================== short test summary info ============================
FAILED test_batch_calculator.py::test_batch_correct - NotImplementedError: Complete process_calculation for the coursework
FAILED test_batch_calculator.py::test_batch_on_error - NotImplementedError: Complete process_calculation for the coursework
========================= 2 failed, 6 passed in 0.04s ==========================

- Cause and implementation fix: I fully implemented the process_calculation function with all 3 errors

## 3. Repeatable checks and local hook

- Common check script: check.sh in root is used
- Prerequisites and hook installation: read README.MD
- Blocked commit attempt: === Calculator quality gate ===
============================= test session starts ==============================
platform linux -- Python 3.14.4, pytest-9.0.2, pluggy-1.6.0 -- /usr/bin/python3
cachedir: .pytest_cache
rootdir: /home/joshc/calculator
plugins: typeguard-4.4.4
collected 11 items

test_batch_calculator.py::test_batch_correct FAILED                      [  9%]
test_batch_calculator.py::test_batch_on_error PASSED                     [ 18%]
test_calculator.py::test_add PASSED                                      [ 27%]
test_calculator.py::test_divide PASSED                                   [ 36%]
test_calculator.py::test_multiply PASSED                                 [ 45%]
test_calculator.py::test_subtract PASSED                                 [ 54%]
test_calculator.py::test_mod PASSED                                      [ 63%]
test_calculator.py::test_negitive_addition PASSED                        [ 72%]
test_calculator.py::test_circleArea PASSED                               [ 81%]
test_calculator.py::test_zero_division PASSED                            [ 90%]
test_calculator.py::test_not_number_entered PASSED                       [100%]

=================================== FAILURES ===================================
______________________________ test_batch_correct ______________________________

    def test_batch_correct():
>       assert process_calculation("subtract", "6", "3") == ("OK", "3", "")
E       AssertionError: assert ('OK', '3.0', '') == ('OK', '3', '')
E
E         At index 1 diff: '3.0' != '3'
E
E         Full diff:
E           (
E               'OK',
E         -     '3',...
E
E         ...Full output truncated (4 lines hidden), use '-vv' to show

test_batch_calculator.py:5: AssertionError
=========================== short test summary info ============================
FAILED test_batch_calculator.py::test_batch_correct - AssertionError: assert ('OK', '3.0', '') == ('OK', '3', '')
========================= 1 failed, 10 passed in 0.04s =========================
Checks Have Not passed, commit cannot be made

- Permitted commit after the fix: === Calculator quality gate ===
============================= test session starts ==============================
platform linux -- Python 3.14.4, pytest-9.0.2, pluggy-1.6.0 -- /usr/bin/python3
cachedir: .pytest_cache
rootdir: /home/joshc/calculator
plugins: typeguard-4.4.4
collected 11 items

test_batch_calculator.py::test_batch_correct PASSED                      [  9%]
test_batch_calculator.py::test_batch_on_error PASSED                     [ 18%]
test_calculator.py::test_add PASSED                                      [ 27%]
test_calculator.py::test_divide PASSED                                   [ 36%]
test_calculator.py::test_multiply PASSED                                 [ 45%]
test_calculator.py::test_subtract PASSED                                 [ 54%]
test_calculator.py::test_mod PASSED                                      [ 63%]
test_calculator.py::test_negitive_addition PASSED                        [ 72%]
test_calculator.py::test_circleArea PASSED                               [ 81%]
test_calculator.py::test_zero_division PASSED                            [ 90%]
test_calculator.py::test_not_number_entered PASSED                       [100%]

============================== 11 passed in 0.01s ==============================
QUALITY GATE PASSED
Commit Made

Hash : 607271dce8c6b2c2892784f5ca1aa2388be4b8aa

- Hook limitations and independent CI checks: the hook can be turned off where as the CI checks cannot

The hook may use the same failure case as section 2 or another case. A blocked
commit attempt has no new commit hash; identify its base commit and changes.

## 4. Native and container batch runs

- Native normal/mixed runs: in evidence/
- Container build/run commands and image tag: [README reference or commands]
- Input/output transfer: see README.md
- Mixed-run interpretation: mixed runs showed that a zero in dividion was showing as a non error, this has now been fixed
- Python version and Docker environment: i used python 11 and podman latest veriosn

## 5. Container checks in CI during development

- Checked-out source commit and CI run: data/ci test.png  hash: 3a0da204760844fd4aa222198c5b968adb7b0037  both release.yml and deployment.yml used
- Test gate, image build and smoke-test outcomes: ci uses check.sh and smoketest.sh
- Smoke fixture and expected-output check: smoketest uses the expected outcomes from data/
- Failure handling: a failed test outputs a exit code 1 and fails to complete

## 6. Reproduction notes

- Checkout tested during development: 3a0da204760844fd4aa222198c5b968adb7b0037 
- Documented setup and commands tried: see README.md
- Outcome and any limitations: only runs deployment for v.0.0.0's only

The final fresh checkout must test the declared release commit. Record its
outcome in `SUBMISSION.txt` after the documentation is committed, CI passes
and the final commit is tagged. Do not create another commit just to insert
that commit's own hash or CI-run URL into this file.
