! Fortran Language Basics
! This file demonstrates fundamental Fortran concepts

program fortran_basics
    implicit none
    
    ! Variable declarations
    integer :: i, j, n = 10
    real :: x, y, result
    double precision :: dp_var
    character(len=20) :: name
    logical :: flag
    
    ! Constants
    integer, parameter :: MAX_SIZE = 100
    real, parameter :: PI = 3.14159
    
    ! Arrays
    integer, dimension(5) :: arr1 = [1, 2, 3, 4, 5]
    real :: arr2(10)
    integer :: matrix(3,3)
    
    print *, '=== FORTRAN BASICS ==='
    
    ! Basic I/O
    print *, 'Enter your name:'
    read *, name
    print *, 'Hello, ', trim(name)
    
    ! Arithmetic operations
    x = 10.5
    y = 3.2
    result = x + y
    print *, 'Addition:', x, '+', y, '=', result
    result = x - y
    print *, 'Subtraction:', x, '-', y, '=', result
    result = x * y
    print *, 'Multiplication:', x, '*', y, '=', result
    result = x / y
    print *, 'Division:', x, '/', y, '=', result
    result = x ** 2
    print *, 'Power:', x, '**2 =', result
    
    ! Logical operations
    flag = .true.
    print *, 'Logical AND:', flag .and. .false.
    print *, 'Logical OR:', flag .or. .false.
    print *, 'Logical NOT:', .not. flag
    
    ! Conditional statements
    if (x > y) then
        print *, x, 'is greater than', y
    else if (x < y) then
        print *, x, 'is less than', y
    else
        print *, x, 'equals', y
    end if
    
    ! Select case
    i = 2
    select case (i)
        case (1)
            print *, 'Case 1'
        case (2)
            print *, 'Case 2'
        case default
            print *, 'Default case'
    end select
    
    ! Loops
    print *, 'Do loop:'
    do i = 1, 5
        print *, 'i =', i
    end do
    
    print *, 'Do while loop:'
    i = 1
    do while (i <= 3)
        print *, 'while i =', i
        i = i + 1
    end do
    
    ! Array operations
    print *, 'Array elements:'
    do i = 1, size(arr1)
        print *, 'arr1(', i, ') =', arr1(i)
    end do
    
    ! Matrix initialization
    do i = 1, 3
        do j = 1, 3
            matrix(i,j) = i * j
        end do
    end do
    
    print *, 'Matrix:'
    do i = 1, 3
        print *, (matrix(i,j), j=1,3)
    end do
    
    ! Function and subroutine calls
    result = square(5.0)
    print *, 'Square of 5 =', result
    
    call print_message('This is a subroutine call')
    
    ! Intrinsic functions
    print *, 'abs(-5) =', abs(-5)
    print *, 'sqrt(16) =', sqrt(16.0)
    print *, 'sin(PI/2) =', sin(PI/2)
    print *, 'max(10, 20) =', max(10, 20)
    print *, 'min(10, 20) =', min(10, 20)
    
    ! String operations
    name = 'Fortran'
    print *, 'Length of "', trim(name), '" is', len_trim(name)
    print *, 'Uppercase:', adjustl(name)
    
end program fortran_basics

! Function definition
real function square(x)
    implicit none
    real, intent(in) :: x
    square = x * x
end function square

! Subroutine definition
subroutine print_message(msg)
    implicit none
    character(len=*), intent(in) :: msg
    print *, 'Message:', msg
end subroutine print_message

! Additional concepts demonstration
subroutine advanced_concepts()
    implicit none
    
    ! Derived types (structures)
    type :: person
        character(len=30) :: name
        integer :: age
        real :: height
    end type person
    
    type(person) :: student
    
    ! Pointers
    integer, target :: target_var = 42
    integer, pointer :: ptr
    
    ! Allocatable arrays
    integer, allocatable :: dynamic_array(:)
    
    student%name = 'John Doe'
    student%age = 25
    student%height = 5.9
    
    print *, 'Student:', trim(student%name), student%age, student%height
    
    ! Pointer assignment
    ptr => target_var
    print *, 'Pointer value:', ptr
    
    ! Dynamic allocation
    allocate(dynamic_array(10))
    dynamic_array = [(i, i=1,10)]
    print *, 'Dynamic array:', dynamic_array
    deallocate(dynamic_array)
    
end subroutine advanced_concepts

! Module example
module math_operations
    implicit none
    private
    public :: factorial, fibonacci
    
contains
    
    recursive function factorial(n) result(fact)
        implicit none
        integer, intent(in) :: n
        integer :: fact
        
        if (n <= 1) then
            fact = 1
        else
            fact = n * factorial(n-1)
        end if
    end function factorial
    
    function fibonacci(n) result(fib)
        implicit none
        integer, intent(in) :: n
        integer :: fib
        integer :: a, b, i
        
        if (n <= 2) then
            fib = 1
        else
            a = 1
            b = 1
            do i = 3, n
                fib = a + b
                a = b
                b = fib
            end do
        end if
    end function fibonacci
    
end module math_operations