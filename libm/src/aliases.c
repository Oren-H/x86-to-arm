/* musl makes these two names with weak_alias, which is the assembler's .set; x86arm does not translate that, so they are
   functions here. The other weak_alias of these sources, signgam for __signgam, is a rename in fp_arch.h. */
#include "libm.h"

double lgamma_r(double x, int *sign) { return __lgamma_r(x, sign); }
float lgammaf_r(float x, int *sign) { return __lgammaf_r(x, sign); }
