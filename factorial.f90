program factorial
    implicit none
    integer factorial_n,n, i
    print *, "enter the numebr"
    read *, n 
    factorial_n = 1
    do i = 1, n
        if(i>10) exit 
        factorial_n = factorial_n * i
    end do
    write(*,*) n, factorial_n
    end program factorial

    //outer and inner - loop - end if inner - lebel - better readbility - error handle - 
    // exit - break command 