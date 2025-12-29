program dynamic_array_example
    implicit none
    real, dimension(:,:),allocatable::dynamic_1
    integer row_dim, column_dim
    integer i, j

    print *, "enter row_dim, and colum_dim"
    read *, row_dim, column_dim
    
    allocate(dynamic_1(row_dim,column_dim))
    do i =1, column_dim
        do j = 1, row_dim
            dynamic_1(i,j) = i * j
            print *, "dynamic_1(",j,",",i,") = ", dynamic_1(j,i)
        end do
    end do
    end program

    