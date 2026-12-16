from calculator import add, subtract, multiply, divide, CircleArea, mod

def test_add():
	assert add(2, 3) == 5

def test_divide():
	assert divide(6, 2) == 3

def test_multiply():
	assert multiply(3, 2) == 6

def test_subtract():
	assert subtract(6, 3) == 3

def test_mod():
	assert mod(5, 2) == 1

def test_negitive_addition():
	a, b = -5, 2

	result = add(a, b)

	assert result == -3

def test_circleArea():
	assert CircleArea(-4) == "NaN"

def test_zero_division():
	assert divide(6, 0) == "DIVISION_BY_ZERO"

def test_not_number_entered():
	assert add("", "3") == "INVALID NUMBER ENTERED"
