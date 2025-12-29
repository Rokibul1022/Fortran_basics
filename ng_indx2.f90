program shifted_array
  implicit none
  integer, parameter :: N = 5
  integer, dimension(-N:N) :: arr  
  integer :: i
  
  
  do i = -N, N
    arr(i) = i * 10 
  end do
  
  print *, 'arr(-2) = ', arr(-2)
  print *, 'arr(0)  = ', arr(0)
  print *, 'arr(3)  = ', arr(3)
  
end program shifted_array