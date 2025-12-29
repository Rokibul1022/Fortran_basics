program main
    implicit none
    real x, r

    write(*,*) 'Enter a number to find its cube root:'
    read(*,*) x
    r = cube_root(x)
    write(*,*) 'The cube root of', x, 'is', r

    contains !contains make it in one file - 

    real function cube_root(n)
        implicit none
        real :: n
        !intent(in) :: n
        cube_root = exp(log(n) / 3.0)
    end function cube_root
end program main


!pass by reference - default behavior of fortran means that when you pass a variable to a function or subroutine, you are passing a reference to the original variable, not a copy of its value. This means that any changes made to the variable within the function or subroutine will affect the original variable outside of it.
! pass by value - when you pass a variable by value, a copy of the variable's value is made and passed to the function or subroutine. Any changes made to the variable within the function or subroutine do not affect the original variable outside of it.

! memory efficiency - passing by reference is more memory efficient, especially for large data structures, as it avoids the overhead of copying data.



! all variables are passed by reference by default in fortran unless specified otherwise using the intent attribute.

!// intent(in)- 
!x = (log(n) / 3.0)
!cube_root = exp(x)
!intent in- recieveing value only from some other source 
