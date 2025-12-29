program main
    implicit none
    real x = 1
    real error_tol= 0.0001
    integer i, maxit, converg
    i = 0 
    maxit = 10
    converg = 0
    do while (converg == 0 .and. i < maxit)
        x = x - f_(x)/f_deriv_(x)
        i = i + 1
        if (abs(f_(x)) < error_tol)then
            converg = 1
        end if
    end do
    if (converg == 1) then
        write(*,*) 'Converged to cube root of 5:', x
    else
        write(*,*) 'Did not converge within', maxit, 'iterations.'
    end if
end program main