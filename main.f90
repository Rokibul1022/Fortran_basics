program add_numbers
    implicit none
    real :: num1, num2, sum
    integer :: istat

    print *, "Enter the first number:"
    read(*, *, iostat=istat) num1
    if (istat /= 0) then
        print *, "Invalid input. Please enter a number."
        stop
    end if

    print *, "Enter the second number:"
    read(*, *, iostat=istat) num2
    if (istat /= 0) then
        print *, "Invalid input. Please enter a number."
        stop
    end if

    sum = num1 + num2
    print *, "The sum is:", sum
end program add_numbers


