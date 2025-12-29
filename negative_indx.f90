program negative_index_test
  implicit none
  integer, dimension(1:5) :: arr = [10, 20, 30, 40, 50]
  integer :: i
  
  print *, 'Array elements (positive indices):'
  do i = 1, 5
    print *, 'arr(', i, ') = ', arr(i)
  end do
  
  print *, '\nAttempting arr(-1):'
  print *, 'arr(-1) = ', arr(-1)  ! Out-of-bounds!
  
end program negative_index_test



