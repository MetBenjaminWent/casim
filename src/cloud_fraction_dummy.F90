! Dummy module for cloud fraction scheme to ensure that MONC and KiD build

MODULE cloud_frac_scheme

IMPLICIT NONE

CHARACTER(len=*), PARAMETER, PRIVATE :: ModuleName='CLOUD_FRAC_SCHEME'

CONTAINS

SUBROUTINE cloud_frac_casim_mphys(k, pressure, T_in, T_l, rhcrit_lev, &
                                  qs, qv, cloud_mass, qfields, cloud_mass_new)

USE variable_precision, ONLY: wp

    use timing_flag_casim, only: lprof_casim
    use timing_mod, only: timing_handle, start_timing, stop_timing
    IMPLICIT NONE

INTEGER,  INTENT(IN)  :: k
REAL(wp), INTENT(IN)  :: pressure, T_in, T_l, rhcrit_lev, qs, qv, cloud_mass, qfields
REAL(wp), INTENT(OUT) :: cloud_mass_new

CHARACTER(LEN=*),   PARAMETER :: RoutineName='CLOUD_FRAC_CASIM_MPHYS'
    type(timing_handle) :: vnr_handle_1
!--------------------------------------------------------------------------
! End of header, no more declarations beyond here
!--------------------------------------------------------------------------
IF (lprof_casim) CALL start_timing(vnr_handle_1, ModuleName//':'//RoutineName)

cloud_mass_new = cloud_mass

IF (lprof_casim) CALL stop_timing(vnr_handle_1, ModuleName//':'//RoutineName)

END SUBROUTINE cloud_frac_casim_mphys

END MODULE cloud_frac_scheme
