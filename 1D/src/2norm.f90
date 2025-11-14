subroutine norm(error,U1,U2,Nt,Nx)
! compute the 2-norm of the error = U1-U2
implicit none

integer, intent(in) :: Nx, Nt 
real(kind=8), intent(in), dimension(Nx) :: U1
real(kind=8), intent(in), dimension(Nt,Nx) :: U2
real(kind=8), intent(out) :: error
integer :: i

error = 0.0_8
do i=1,Nx
        error = error + SQRT((U1(i)- U2(Nt,i))**2)
enddo

end subroutine norm
