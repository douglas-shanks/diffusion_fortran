LIB_LIST = #-llapack -lblas
F95 = ftn #gfortran
OPT = 

all:test1D

exactsoln.o: exactsoln.f90
	$(F95) -c exactsoln.f90
	
FTCS.o: FTCS.f90
	$(F95) -c FTCS.f90

FTCSmatrix.o: FTCSmatrix.f90
	$(F95) -c FTCSmatrix.f90

BTCSmatrix.o: BTCSmatrix.f90
	$(F95) -c BTCSmatrix.f90

BTCS_rhs.o: BTCS_rhs.f90
	$(F95) -c BTCS_rhs.f90

CNmatrix.o: CNmatrix.f90
	$(F95) -c CNmatrix.f90

CN_rhs.o: CN_rhs.f90
	$(F95) -c CN_rhs.f90
	
test1D.o: test1D.f90
	$(F95) -c test1D.f90

norm.o: norm.f90
	$(F95) -c norm.f90
	
test1D: test1D.o exactsoln.o FTCS.o FTCSmatrix.o BTCSmatrix.o CNmatrix.o BTCS_rhs.o CN_rhs.o norm.o
	 $(F95) -o test1D test1D.o exactsoln.o FTCS.o FTCSmatrix.o BTCSmatrix.o CNmatrix.o BTCS_rhs.o CN_rhs.o norm.o  $(LIB_LIST)
clean: 
	rm -rf *~ *.o *.mod core  
