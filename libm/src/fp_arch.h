/* libm.h includes this file. In musl it is arch/generic/fp_arch.h, which is empty. Here it does two things that musl's
   own build does elsewhere.

   It defines `hidden`, which the sources get from musl's src/include/features.h through <math.h> when they are built
   inside musl; here <math.h> is glibc's.

   And it renames musl's internal symbols. glibc's <math.h> declares __sin, __cos and __tan with other types, and glibc's
   static libm defines __exp_data, __math_oflow and more of these names, so a program linked with it on x86-64 would
   get them twice. <math.h> is included first, so that glibc's declarations keep their names.

   build.py includes this file at the start of every source (-include): the data files do not include libm.h. */
#ifndef FP_ARCH_H
#define FP_ARCH_H
#include <math.h>
#define hidden __attribute__((__visibility__("hidden")))
/* weak_alias is the assembler's .set, which x86arm does not translate: aliases.c has the two aliases as functions, and
   the variable signgam, which musl calls __signgam with the alias, gets the name that <math.h> declares */
#define weak_alias(old, new)
#define __signgam signgam

#define __rem_pio2_large __musl_rem_pio2_large
#define __rem_pio2 __musl_rem_pio2
#define __sin __musl_sin
#define __cos __musl_cos
#define __tan __musl_tan
#define __expo2 __musl_expo2
#define __rem_pio2f __musl_rem_pio2f
#define __sindf __musl_sindf
#define __cosdf __musl_cosdf
#define __tandf __musl_tandf
#define __expo2f __musl_expo2f
#define __rem_pio2l __musl_rem_pio2l
#define __sinl __musl_sinl
#define __cosl __musl_cosl
#define __tanl __musl_tanl
#define __polevll __musl_polevll
#define __p1evll __musl_p1evll
#define __lgamma_r __musl_lgamma_r
#define __lgammaf_r __musl_lgammaf_r
#define __math_xflowf __musl_math_xflowf
#define __math_uflowf __musl_math_uflowf
#define __math_oflowf __musl_math_oflowf
#define __math_divzerof __musl_math_divzerof
#define __math_invalidf __musl_math_invalidf
#define __math_xflow __musl_math_xflow
#define __math_uflow __musl_math_uflow
#define __math_oflow __musl_math_oflow
#define __math_divzero __musl_math_divzero
#define __math_invalid __musl_math_invalid
#define __math_invalidl __musl_math_invalidl
#define __exp_data __musl_exp_data
#define __exp2f_data __musl_exp2f_data
#define __log_data __musl_log_data
#define __log2_data __musl_log2_data
#define __logf_data __musl_logf_data
#define __log2f_data __musl_log2f_data
#define __pow_log_data __musl_pow_log_data
#define __powf_log2_data __musl_powf_log2_data
#endif
