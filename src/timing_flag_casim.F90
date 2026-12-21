! *****************************COPYRIGHT*******************************
! (C) Crown copyright Met Office. All rights reserved.
! For further details please refer to the file COPYRIGHT.txt
! which you should have received as part of this distribution.
! *****************************COPYRIGHT*******************************
!> @brief Profiling switch for the casim code, set through timing_mod
module timing_flag_casim

    implicit none

#if defined(VERNIER_BUILD) || defined(DRHOOK)
    logical, public :: lprof_casim = .false.
#else
    logical, parameter, public :: lprof_casim = .false.
#endif

end module timing_flag_casim
