program main

    implicit none
    real vec_1(3), vec_2(3), mtx_I(4,4)
    integer i,j

    vec_1(1)=5
    vec_1(2)=2
    vec_1(3)=3


    write(*,*)'vector vec_1 =',vec_1(1)
    write(*,*)'vector vec_1 =',vec_1(2)
    write(*,*)'vector vec_1 =',vec_1(3)

    write(*,*)'identity matrix mtx_I =', mtx_I

    read(*,*) mtx_I
    read(*,*) vec_1(1)
    read(*,*) vec_1(2)
    read(*,*) vec_1(3)


    do i =1,3
        do j = 1,3
            if(i>j .or. i<j) then 
                mtx_I(i,j) = 0
            else 
                mtx_I(i,j) = 1
            end if 
        end do 
    end do
    do i = 1, 3
        vec_2(i) = 0
        do j = 1,3
            vec_2(i) = vec_2(i) + mtx_I(i,j) * vec_1(j)
        end do
    end do
    write(*,*)'vec_1 =',vec_1

    write(*,*)'matrix vector product ', vec_2

    write(*,*)'matrix vector product ', mtx_I
    end 
    
   //check dimensions of matrix and vector

   