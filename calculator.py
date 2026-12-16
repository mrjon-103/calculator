# SCCM4910 lab project

def inputTests(a, b):
	if (type(a) in (float, int)) and (type(b) in (float, int)):
		if (a == "") or (b == ""):
			return "INVALID NUMBER ENTERED"

		else:
			return 0
	else:
		return "INVALID NUMBER ENTERED"



def add(a, b):
	testing = inputTests(a, b)

	if testing == 0:
		result =  a + b
			
		if (result % 1) == 0:
			return int(result)
			
		return result

	else:
		return testing

def subtract(a, b):
	testing = inputTests(a, b)
	
	if testing == 0:
		result =  a - b
		
		if (result % 1) == 0:
			return int(result)
		
		return result

	else:
		return testing

def multiply(a, b):
	testing = inputTests(a, b)
	
	if testing == 0:
		result =  a * b
				
		if (result % 1) == 0:
			return int(result)
				
		return result

	else:
		return testing

def divide(a, b):
	testing = inputTests(a, b)
	
	if testing == 0:
		if (a == 0) or (b ==  0):
			return "DIVISION_BY_ZERO"
		else:
			result =  a / b
					
			if (result % 1) == 0:
				return int(result)
					
			return result

	else:
		return testing

def mod(a, b):
	testing = inputTests(a, b)
		
	if testing == 0:
		if (a == 0) or (b ==  0):
			return "MOD_BY_ZERO"
		else:
			result =  a % b

			if (result % 1) == 0:
				return int(result)

			return result
	
	else:
		return testing


def CircleArea(r):
	if r >= 0:
		return 3.14 * r * r
	else:
		return "NaN"

def main():
	while True:
		a = float(input("first number: "))
		op = input("Operator (+ - * /): ")
		b = float(input("Second number: "))

		if op == "+":
			print("Result:", add(a, b))

		elif op == "-":
			print("Result", subtract(a, b))

		elif op == "*":
			print("Result", multiply(a, b))

		elif op == "/":
			print("Result", divide(a, b))

		else:
			print("Unknown operator", op)

if __name__ == "__main__":
	main()
