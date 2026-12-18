                                Calculator
A Python 3 calculator used from the Terminal, built step by step in SCCM4910 and for coursework.
## What it will do
Add, subtract, multiply and divide two numbers; display the result.

## How to test
1. use the Pytest environment 

2. run ./check.sh all confirm all test cases are passed

3. run echo $? to check exit code is 0

4. test smokeTest.sh using ./smokeTest.sh

5. run echo $? to check exit code is 0

check.sh is used in both the CI pipeline and local tests, However CI popeline releases also run the smokeTest.sh test
local tests are run in the pre-commit git hook

## Dependences
- python
- podman
- git
- pip and other python pip Denpendences

## How to run it

1. run: ./run.sh

2. Enter the first number, operator (+ - * /), then second number.

3. The program prints Result: followed by the answer.

### Run in Docker

1. Run: podman run -v "$PWD[INPUTFILE.csv  HERE]:ro" --name normalDocker eam:latest  

2. find output using: podman cp  normalDocker:/app/output.csv $PWD[OUTPUTFILE.csv HERE]

3. Run: podman stop normalDocker to stop docker