#if ! defined(VERNIER_BUILD)
! *****************************COPYRIGHT*******************************
! (C) Crown copyright Met Office. All rights reserved.
! For further details please refer to the file COPYRIGHT.txt
! which you should have received as part of this distribution.
! *****************************COPYRIGHT*******************************

MODULE timing_mod

  USE variable_precision, ONLY: iwp

  IMPLICIT NONE
  PRIVATE

  TYPE, PUBLIC :: timing_handle
    INTEGER(KIND=iwp) :: handle
  END TYPE timing_handle

  PUBLIC :: start_timing, stop_timing

CONTAINS

  SUBROUTINE start_timing(timing_section_handle, timing_section_name)

    TYPE(timing_handle), INTENT(INOUT) :: timing_section_handle
    CHARACTER(LEN=*), INTENT(IN) :: timing_section_name

    RETURN
  END SUBROUTINE start_timing

  SUBROUTINE stop_timing(timing_section_handle, timing_section_name)
    TYPE(timing_handle), INTENT(INOUT) :: timing_section_handle
    CHARACTER(LEN=*), INTENT(IN) :: timing_section_name

    RETURN
  END SUBROUTINE stop_timing

END MODULE timing_mod
#endif
