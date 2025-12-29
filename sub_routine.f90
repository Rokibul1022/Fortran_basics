!swapping numbers using sub routine

program main
    implicit none
    real :: num1, num2

    write(*,*) 'Enter two numbers :'
    read(*,*) num1, num2

    write(*,*) 'Before num1 =', num1, ', num2 =', num2

    call swap(num1, num2)

    write(*,*) 'After num1 =', num1, ', num2 =', num2

    contains

    subroutine swap(a, b)
        implicit none
        real :: a, b
        real :: temp

        temp = a
        a = b
        b = temp
    end subroutine swap

end program main

!why it works like pass by value - because the subroutine swap creates local copies of the variables a and b. Any changes made to a and b inside the subroutine do not affect the original variables num1 and num2 in the main program. Thus, after the subroutine call, num1 and num2 remain unchanged.
