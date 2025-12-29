x = 10

def outer():
    x = 20

    def inner():
        nonlocal x
        x = 30
        print("Inner x:", x)

    inner()
    print("Outer x:", x)

print("Global x before:", x)
outer()
print("Global x after:", x)


a = 5
def f1():

    a = 10

    def f2():

        global a
        a = 15
    f2()
    print("Inside f1, a =", a)
f1()
print("Outside f1, a =", a)


def func1():
    global var 
    var = 10
    func2()

def func2():
    print("var in func2:", var)
    