program main 
    implicit none
    integer :: i, n
    real :: pi, area, radius
    real, dimension(:), allocatable :: radius_array, area_array

    pi = 3.14159
    
    write (*,*) 'Enter the number of circles:'
    read (*,*) n

    allocate(radius_array(n))
    allocate(area_array(n))

    do i = 1, n
        radius = real(i)
        area = pi * radius**2
        radius_array(i) = radius
        area_array(i) = area
    end do

    open(12, file='circle_data.txt', status='replace')
    do i = 1, n
        write(12, *) radius_array(i), area_array(i)
    end do
    close(12)
    
    deallocate(radius_array)
    deallocate(area_array)
end program main
