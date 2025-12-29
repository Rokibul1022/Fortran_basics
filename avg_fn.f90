program main

    implicit none 
    real avg, a, b, c, cal_avg
    write(*,*) 'Enter three numbers:'
    read(*,*) a, b, c

    avg = cal_avg(a, b, c);

    write(*,*) 'The 3 numbers', a, b, c
    write(*,*) 'The average is:', avg


end program main

    real function cal_avg(x, y, z)
        implicit none
        real :: x, y, z

        cal_avg = (x + y + z) / 3.0;

    end function cal_avg


    ! assignment statemet - assign value to a variable
    ! pass by reference - 

    