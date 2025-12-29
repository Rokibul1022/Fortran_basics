program main 
    implicit none
    real :: a, b, sum, pi, area, redius
    pi = 3.14159
    a = 100
    b = 200
    sum = a + b
    print *, "The total is:", sum


    redius = 5
    area = pi * redius**2
    print *, "The area of circle is:", area

end program main