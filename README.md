                                Calculator
A Python 3 calculator used from the Terminal, built step by step in SCCM4910.
## What it will do

Add, subtract, multiply and divide two numbers; display the result.

## How to test
1. use the Pytest environment 

2. run ./check.sh all confirm all test cases are passed

3. run echo $? to check exit code is 0

this test is used in both the CI pipeline and local tests,
local tests are run in the pre-commit git hook

## How to run it

1. run: ./run.sh

2. Enter the first number, operator (+ - * /), then second number.

3. The program prints Result: followed by the answer.
