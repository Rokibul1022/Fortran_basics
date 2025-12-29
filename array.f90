program main
    implicit none
    real arr_1(3), dummay, magnitude
    integer arr_size, i
    write(*,*) 'enter a_x, a_y, a_z'
    read *, arr_1(1), arr_1(2), arr_1(3)
    arr_size = size(arr_1)
    dummay = 0
    do i = 1, arr_size
        dummay = dummay + arr_1(i) * arr_1(i)
    end do 
    magnitude = sqrt(dummay)
    write(*,*) "array:", arr_1(1), arr_1(2),arr_1(3)
    write(*,*) "magnitude is", magnitude
    end
    
    
    // memory allocation: allocation - deallocate - dynamic array - 
    sparse and desparse - way - 