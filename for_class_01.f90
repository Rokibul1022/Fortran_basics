
program main
    implicit none
    
    real :: a, b, sum, pi, area, radius
    pi = 3.14159
    a = 100
    b = 200

    sum = a + b
    print *, "hello world"
    print *, "The total is:", sum
    write(*,*) "sum is.",sum

    radius = 5
    area = pi * radius**2
    print *, "The area of circle is:", area
    
end program main

