const __root = @This();
pub const __builtin = @import("std").zig.c_translation.builtins;
pub const __helpers = @import("std").zig.c_translation.helpers;
pub const stbtt_uint8 = u8;
pub const stbtt_int8 = i8;
pub const stbtt_uint16 = c_ushort;
pub const stbtt_int16 = c_short;
pub const stbtt_uint32 = c_uint;
pub const stbtt_int32 = c_int;
pub const stbtt__check_size32 = [1]u8;
pub const stbtt__check_size16 = [1]u8;
pub const __u_char = u8;
pub const __u_short = c_ushort;
pub const __u_int = c_uint;
pub const __u_long = c_ulong;
pub const __int8_t = i8;
pub const __uint8_t = u8;
pub const __int16_t = c_short;
pub const __uint16_t = c_ushort;
pub const __int32_t = c_int;
pub const __uint32_t = c_uint;
pub const __int64_t = c_long;
pub const __uint64_t = c_ulong;
pub const __int_least8_t = __int8_t;
pub const __uint_least8_t = __uint8_t;
pub const __int_least16_t = __int16_t;
pub const __uint_least16_t = __uint16_t;
pub const __int_least32_t = __int32_t;
pub const __uint_least32_t = __uint32_t;
pub const __int_least64_t = __int64_t;
pub const __uint_least64_t = __uint64_t;
pub const __quad_t = c_long;
pub const __u_quad_t = c_ulong;
pub const __intmax_t = c_long;
pub const __uintmax_t = c_ulong;
pub const __dev_t = c_ulong;
pub const __uid_t = c_uint;
pub const __gid_t = c_uint;
pub const __ino_t = c_ulong;
pub const __ino64_t = c_ulong;
pub const __mode_t = c_uint;
pub const __nlink_t = c_ulong;
pub const __off_t = c_long;
pub const __off64_t = c_long;
pub const __pid_t = c_int;
pub const __fsid_t = extern struct {
    __val: [2]c_int = @import("std").mem.zeroes([2]c_int),
};
pub const __clock_t = c_long;
pub const __rlim_t = c_ulong;
pub const __rlim64_t = c_ulong;
pub const __id_t = c_uint;
pub const __time_t = c_long;
pub const __useconds_t = c_uint;
pub const __suseconds_t = c_long;
pub const __suseconds64_t = c_long;
pub const __daddr_t = c_int;
pub const __key_t = c_int;
pub const __clockid_t = c_int;
pub const __timer_t = ?*anyopaque;
pub const __blksize_t = c_long;
pub const __blkcnt_t = c_long;
pub const __blkcnt64_t = c_long;
pub const __fsblkcnt_t = c_ulong;
pub const __fsblkcnt64_t = c_ulong;
pub const __fsfilcnt_t = c_ulong;
pub const __fsfilcnt64_t = c_ulong;
pub const __fsword_t = c_long;
pub const __ssize_t = c_long;
pub const __syscall_slong_t = c_long;
pub const __syscall_ulong_t = c_ulong;
pub const __loff_t = __off64_t;
pub const __caddr_t = [*c]u8;
pub const __intptr_t = c_long;
pub const __socklen_t = c_uint;
pub const __sig_atomic_t = c_int;
pub const float_t = f32;
pub const double_t = f64;
pub extern fn __fpclassify(__value: f64) c_int;
pub extern fn __signbit(__value: f64) c_int;
pub extern fn __isinf(__value: f64) c_int;
pub extern fn __finite(__value: f64) c_int;
pub extern fn __isnan(__value: f64) c_int;
pub extern fn __iseqsig(__x: f64, __y: f64) c_int;
pub extern fn __issignaling(__value: f64) c_int;
pub extern fn acos(__x: f64) f64;
pub extern fn __acos(__x: f64) f64;
pub extern fn asin(__x: f64) f64;
pub extern fn __asin(__x: f64) f64;
pub extern fn atan(__x: f64) f64;
pub extern fn __atan(__x: f64) f64;
pub extern fn atan2(__y: f64, __x: f64) f64;
pub extern fn __atan2(__y: f64, __x: f64) f64;
pub extern fn cos(__x: f64) f64;
pub extern fn __cos(__x: f64) f64;
pub extern fn sin(__x: f64) f64;
pub extern fn __sin(__x: f64) f64;
pub extern fn tan(__x: f64) f64;
pub extern fn __tan(__x: f64) f64;
pub extern fn cosh(__x: f64) f64;
pub extern fn __cosh(__x: f64) f64;
pub extern fn sinh(__x: f64) f64;
pub extern fn __sinh(__x: f64) f64;
pub extern fn tanh(__x: f64) f64;
pub extern fn __tanh(__x: f64) f64;
pub extern fn acosh(__x: f64) f64;
pub extern fn __acosh(__x: f64) f64;
pub extern fn asinh(__x: f64) f64;
pub extern fn __asinh(__x: f64) f64;
pub extern fn atanh(__x: f64) f64;
pub extern fn __atanh(__x: f64) f64;
pub extern fn exp(__x: f64) f64;
pub extern fn __exp(__x: f64) f64;
pub extern fn frexp(__x: f64, __exponent: [*c]c_int) f64;
pub extern fn __frexp(__x: f64, __exponent: [*c]c_int) f64;
pub extern fn ldexp(__x: f64, __exponent: c_int) f64;
pub extern fn __ldexp(__x: f64, __exponent: c_int) f64;
pub extern fn log(__x: f64) f64;
pub extern fn __log(__x: f64) f64;
pub extern fn log10(__x: f64) f64;
pub extern fn __log10(__x: f64) f64;
pub extern fn modf(__x: f64, __iptr: [*c]f64) f64;
pub extern fn __modf(__x: f64, __iptr: [*c]f64) f64;
pub extern fn expm1(__x: f64) f64;
pub extern fn __expm1(__x: f64) f64;
pub extern fn log1p(__x: f64) f64;
pub extern fn __log1p(__x: f64) f64;
pub extern fn logb(__x: f64) f64;
pub extern fn __logb(__x: f64) f64;
pub extern fn exp2(__x: f64) f64;
pub extern fn __exp2(__x: f64) f64;
pub extern fn log2(__x: f64) f64;
pub extern fn __log2(__x: f64) f64;
pub extern fn pow(__x: f64, __y: f64) f64;
pub extern fn __pow(__x: f64, __y: f64) f64;
pub extern fn sqrt(__x: f64) f64;
pub extern fn __sqrt(__x: f64) f64;
pub extern fn hypot(__x: f64, __y: f64) f64;
pub extern fn __hypot(__x: f64, __y: f64) f64;
pub extern fn cbrt(__x: f64) f64;
pub extern fn __cbrt(__x: f64) f64;
pub extern fn ceil(__x: f64) f64;
pub extern fn fabs(__x: f64) f64;
pub extern fn floor(__x: f64) f64;
pub extern fn fmod(__x: f64, __y: f64) f64;
pub extern fn __fmod(__x: f64, __y: f64) f64;
pub extern fn isinf(__value: f64) c_int;
pub extern fn finite(__value: f64) c_int;
pub extern fn drem(__x: f64, __y: f64) f64;
pub extern fn __drem(__x: f64, __y: f64) f64;
pub extern fn significand(__x: f64) f64;
pub extern fn __significand(__x: f64) f64;
pub extern fn copysign(__x: f64, __y: f64) f64;
pub extern fn nan(__tagb: [*c]const u8) f64;
pub extern fn __nan(__tagb: [*c]const u8) f64;
pub extern fn isnan(__value: f64) c_int;
pub extern fn j0(f64) f64;
pub extern fn __j0(f64) f64;
pub extern fn j1(f64) f64;
pub extern fn __j1(f64) f64;
pub extern fn jn(c_int, f64) f64;
pub extern fn __jn(c_int, f64) f64;
pub extern fn y0(f64) f64;
pub extern fn __y0(f64) f64;
pub extern fn y1(f64) f64;
pub extern fn __y1(f64) f64;
pub extern fn yn(c_int, f64) f64;
pub extern fn __yn(c_int, f64) f64;
pub extern fn erf(f64) f64;
pub extern fn __erf(f64) f64;
pub extern fn erfc(f64) f64;
pub extern fn __erfc(f64) f64;
pub extern fn lgamma(f64) f64;
pub extern fn __lgamma(f64) f64;
pub extern fn tgamma(f64) f64;
pub extern fn __tgamma(f64) f64;
pub extern fn gamma(f64) f64;
pub extern fn __gamma(f64) f64;
pub extern fn lgamma_r(f64, __signgamp: [*c]c_int) f64;
pub extern fn __lgamma_r(f64, __signgamp: [*c]c_int) f64;
pub extern fn rint(__x: f64) f64;
pub extern fn __rint(__x: f64) f64;
pub extern fn nextafter(__x: f64, __y: f64) f64;
pub extern fn __nextafter(__x: f64, __y: f64) f64;
pub extern fn nexttoward(__x: f64, __y: c_longdouble) f64;
pub extern fn __nexttoward(__x: f64, __y: c_longdouble) f64;
pub extern fn remainder(__x: f64, __y: f64) f64;
pub extern fn __remainder(__x: f64, __y: f64) f64;
pub extern fn scalbn(__x: f64, __n: c_int) f64;
pub extern fn __scalbn(__x: f64, __n: c_int) f64;
pub extern fn ilogb(__x: f64) c_int;
pub extern fn __ilogb(__x: f64) c_int;
pub extern fn scalbln(__x: f64, __n: c_long) f64;
pub extern fn __scalbln(__x: f64, __n: c_long) f64;
pub extern fn nearbyint(__x: f64) f64;
pub extern fn __nearbyint(__x: f64) f64;
pub extern fn round(__x: f64) f64;
pub extern fn trunc(__x: f64) f64;
pub extern fn remquo(__x: f64, __y: f64, __quo: [*c]c_int) f64;
pub extern fn __remquo(__x: f64, __y: f64, __quo: [*c]c_int) f64;
pub extern fn lrint(__x: f64) c_long;
pub extern fn __lrint(__x: f64) c_long;
pub extern fn llrint(__x: f64) c_longlong;
pub extern fn __llrint(__x: f64) c_longlong;
pub extern fn lround(__x: f64) c_long;
pub extern fn __lround(__x: f64) c_long;
pub extern fn llround(__x: f64) c_longlong;
pub extern fn __llround(__x: f64) c_longlong;
pub extern fn fdim(__x: f64, __y: f64) f64;
pub extern fn __fdim(__x: f64, __y: f64) f64;
pub extern fn fmax(__x: f64, __y: f64) f64;
pub extern fn fmin(__x: f64, __y: f64) f64;
pub extern fn fma(__x: f64, __y: f64, __z: f64) f64;
pub extern fn __fma(__x: f64, __y: f64, __z: f64) f64;
pub extern fn scalb(__x: f64, __n: f64) f64;
pub extern fn __scalb(__x: f64, __n: f64) f64;
pub extern fn __fpclassifyf(__value: f32) c_int;
pub extern fn __signbitf(__value: f32) c_int;
pub extern fn __isinff(__value: f32) c_int;
pub extern fn __finitef(__value: f32) c_int;
pub extern fn __isnanf(__value: f32) c_int;
pub extern fn __iseqsigf(__x: f32, __y: f32) c_int;
pub extern fn __issignalingf(__value: f32) c_int;
pub extern fn acosf(__x: f32) f32;
pub extern fn __acosf(__x: f32) f32;
pub extern fn asinf(__x: f32) f32;
pub extern fn __asinf(__x: f32) f32;
pub extern fn atanf(__x: f32) f32;
pub extern fn __atanf(__x: f32) f32;
pub extern fn atan2f(__y: f32, __x: f32) f32;
pub extern fn __atan2f(__y: f32, __x: f32) f32;
pub extern fn cosf(__x: f32) f32;
pub extern fn __cosf(__x: f32) f32;
pub extern fn sinf(__x: f32) f32;
pub extern fn __sinf(__x: f32) f32;
pub extern fn tanf(__x: f32) f32;
pub extern fn __tanf(__x: f32) f32;
pub extern fn coshf(__x: f32) f32;
pub extern fn __coshf(__x: f32) f32;
pub extern fn sinhf(__x: f32) f32;
pub extern fn __sinhf(__x: f32) f32;
pub extern fn tanhf(__x: f32) f32;
pub extern fn __tanhf(__x: f32) f32;
pub extern fn acoshf(__x: f32) f32;
pub extern fn __acoshf(__x: f32) f32;
pub extern fn asinhf(__x: f32) f32;
pub extern fn __asinhf(__x: f32) f32;
pub extern fn atanhf(__x: f32) f32;
pub extern fn __atanhf(__x: f32) f32;
pub extern fn expf(__x: f32) f32;
pub extern fn __expf(__x: f32) f32;
pub extern fn frexpf(__x: f32, __exponent: [*c]c_int) f32;
pub extern fn __frexpf(__x: f32, __exponent: [*c]c_int) f32;
pub extern fn ldexpf(__x: f32, __exponent: c_int) f32;
pub extern fn __ldexpf(__x: f32, __exponent: c_int) f32;
pub extern fn logf(__x: f32) f32;
pub extern fn __logf(__x: f32) f32;
pub extern fn log10f(__x: f32) f32;
pub extern fn __log10f(__x: f32) f32;
pub extern fn modff(__x: f32, __iptr: [*c]f32) f32;
pub extern fn __modff(__x: f32, __iptr: [*c]f32) f32;
pub extern fn expm1f(__x: f32) f32;
pub extern fn __expm1f(__x: f32) f32;
pub extern fn log1pf(__x: f32) f32;
pub extern fn __log1pf(__x: f32) f32;
pub extern fn logbf(__x: f32) f32;
pub extern fn __logbf(__x: f32) f32;
pub extern fn exp2f(__x: f32) f32;
pub extern fn __exp2f(__x: f32) f32;
pub extern fn log2f(__x: f32) f32;
pub extern fn __log2f(__x: f32) f32;
pub extern fn powf(__x: f32, __y: f32) f32;
pub extern fn __powf(__x: f32, __y: f32) f32;
pub extern fn sqrtf(__x: f32) f32;
pub extern fn __sqrtf(__x: f32) f32;
pub extern fn hypotf(__x: f32, __y: f32) f32;
pub extern fn __hypotf(__x: f32, __y: f32) f32;
pub extern fn cbrtf(__x: f32) f32;
pub extern fn __cbrtf(__x: f32) f32;
pub extern fn ceilf(__x: f32) f32;
pub extern fn fabsf(__x: f32) f32;
pub extern fn floorf(__x: f32) f32;
pub extern fn fmodf(__x: f32, __y: f32) f32;
pub extern fn __fmodf(__x: f32, __y: f32) f32;
pub extern fn isinff(__value: f32) c_int;
pub extern fn finitef(__value: f32) c_int;
pub extern fn dremf(__x: f32, __y: f32) f32;
pub extern fn __dremf(__x: f32, __y: f32) f32;
pub extern fn significandf(__x: f32) f32;
pub extern fn __significandf(__x: f32) f32;
pub extern fn copysignf(__x: f32, __y: f32) f32;
pub extern fn nanf(__tagb: [*c]const u8) f32;
pub extern fn __nanf(__tagb: [*c]const u8) f32;
pub extern fn isnanf(__value: f32) c_int;
pub extern fn j0f(f32) f32;
pub extern fn __j0f(f32) f32;
pub extern fn j1f(f32) f32;
pub extern fn __j1f(f32) f32;
pub extern fn jnf(c_int, f32) f32;
pub extern fn __jnf(c_int, f32) f32;
pub extern fn y0f(f32) f32;
pub extern fn __y0f(f32) f32;
pub extern fn y1f(f32) f32;
pub extern fn __y1f(f32) f32;
pub extern fn ynf(c_int, f32) f32;
pub extern fn __ynf(c_int, f32) f32;
pub extern fn erff(f32) f32;
pub extern fn __erff(f32) f32;
pub extern fn erfcf(f32) f32;
pub extern fn __erfcf(f32) f32;
pub extern fn lgammaf(f32) f32;
pub extern fn __lgammaf(f32) f32;
pub extern fn tgammaf(f32) f32;
pub extern fn __tgammaf(f32) f32;
pub extern fn gammaf(f32) f32;
pub extern fn __gammaf(f32) f32;
pub extern fn lgammaf_r(f32, __signgamp: [*c]c_int) f32;
pub extern fn __lgammaf_r(f32, __signgamp: [*c]c_int) f32;
pub extern fn rintf(__x: f32) f32;
pub extern fn __rintf(__x: f32) f32;
pub extern fn nextafterf(__x: f32, __y: f32) f32;
pub extern fn __nextafterf(__x: f32, __y: f32) f32;
pub extern fn nexttowardf(__x: f32, __y: c_longdouble) f32;
pub extern fn __nexttowardf(__x: f32, __y: c_longdouble) f32;
pub extern fn remainderf(__x: f32, __y: f32) f32;
pub extern fn __remainderf(__x: f32, __y: f32) f32;
pub extern fn scalbnf(__x: f32, __n: c_int) f32;
pub extern fn __scalbnf(__x: f32, __n: c_int) f32;
pub extern fn ilogbf(__x: f32) c_int;
pub extern fn __ilogbf(__x: f32) c_int;
pub extern fn scalblnf(__x: f32, __n: c_long) f32;
pub extern fn __scalblnf(__x: f32, __n: c_long) f32;
pub extern fn nearbyintf(__x: f32) f32;
pub extern fn __nearbyintf(__x: f32) f32;
pub extern fn roundf(__x: f32) f32;
pub extern fn truncf(__x: f32) f32;
pub extern fn remquof(__x: f32, __y: f32, __quo: [*c]c_int) f32;
pub extern fn __remquof(__x: f32, __y: f32, __quo: [*c]c_int) f32;
pub extern fn lrintf(__x: f32) c_long;
pub extern fn __lrintf(__x: f32) c_long;
pub extern fn llrintf(__x: f32) c_longlong;
pub extern fn __llrintf(__x: f32) c_longlong;
pub extern fn lroundf(__x: f32) c_long;
pub extern fn __lroundf(__x: f32) c_long;
pub extern fn llroundf(__x: f32) c_longlong;
pub extern fn __llroundf(__x: f32) c_longlong;
pub extern fn fdimf(__x: f32, __y: f32) f32;
pub extern fn __fdimf(__x: f32, __y: f32) f32;
pub extern fn fmaxf(__x: f32, __y: f32) f32;
pub extern fn fminf(__x: f32, __y: f32) f32;
pub extern fn fmaf(__x: f32, __y: f32, __z: f32) f32;
pub extern fn __fmaf(__x: f32, __y: f32, __z: f32) f32;
pub extern fn scalbf(__x: f32, __n: f32) f32;
pub extern fn __scalbf(__x: f32, __n: f32) f32;
pub extern fn __fpclassifyl(__value: c_longdouble) c_int;
pub extern fn __signbitl(__value: c_longdouble) c_int;
pub extern fn __isinfl(__value: c_longdouble) c_int;
pub extern fn __finitel(__value: c_longdouble) c_int;
pub extern fn __isnanl(__value: c_longdouble) c_int;
pub extern fn __iseqsigl(__x: c_longdouble, __y: c_longdouble) c_int;
pub extern fn __issignalingl(__value: c_longdouble) c_int;
pub extern fn acosl(__x: c_longdouble) c_longdouble;
pub extern fn __acosl(__x: c_longdouble) c_longdouble;
pub extern fn asinl(__x: c_longdouble) c_longdouble;
pub extern fn __asinl(__x: c_longdouble) c_longdouble;
pub extern fn atanl(__x: c_longdouble) c_longdouble;
pub extern fn __atanl(__x: c_longdouble) c_longdouble;
pub extern fn atan2l(__y: c_longdouble, __x: c_longdouble) c_longdouble;
pub extern fn __atan2l(__y: c_longdouble, __x: c_longdouble) c_longdouble;
pub extern fn cosl(__x: c_longdouble) c_longdouble;
pub extern fn __cosl(__x: c_longdouble) c_longdouble;
pub extern fn sinl(__x: c_longdouble) c_longdouble;
pub extern fn __sinl(__x: c_longdouble) c_longdouble;
pub extern fn tanl(__x: c_longdouble) c_longdouble;
pub extern fn __tanl(__x: c_longdouble) c_longdouble;
pub extern fn coshl(__x: c_longdouble) c_longdouble;
pub extern fn __coshl(__x: c_longdouble) c_longdouble;
pub extern fn sinhl(__x: c_longdouble) c_longdouble;
pub extern fn __sinhl(__x: c_longdouble) c_longdouble;
pub extern fn tanhl(__x: c_longdouble) c_longdouble;
pub extern fn __tanhl(__x: c_longdouble) c_longdouble;
pub extern fn acoshl(__x: c_longdouble) c_longdouble;
pub extern fn __acoshl(__x: c_longdouble) c_longdouble;
pub extern fn asinhl(__x: c_longdouble) c_longdouble;
pub extern fn __asinhl(__x: c_longdouble) c_longdouble;
pub extern fn atanhl(__x: c_longdouble) c_longdouble;
pub extern fn __atanhl(__x: c_longdouble) c_longdouble;
pub extern fn expl(__x: c_longdouble) c_longdouble;
pub extern fn __expl(__x: c_longdouble) c_longdouble;
pub extern fn frexpl(__x: c_longdouble, __exponent: [*c]c_int) c_longdouble;
pub extern fn __frexpl(__x: c_longdouble, __exponent: [*c]c_int) c_longdouble;
pub extern fn ldexpl(__x: c_longdouble, __exponent: c_int) c_longdouble;
pub extern fn __ldexpl(__x: c_longdouble, __exponent: c_int) c_longdouble;
pub extern fn logl(__x: c_longdouble) c_longdouble;
pub extern fn __logl(__x: c_longdouble) c_longdouble;
pub extern fn log10l(__x: c_longdouble) c_longdouble;
pub extern fn __log10l(__x: c_longdouble) c_longdouble;
pub extern fn modfl(__x: c_longdouble, __iptr: [*c]c_longdouble) c_longdouble;
pub extern fn __modfl(__x: c_longdouble, __iptr: [*c]c_longdouble) c_longdouble;
pub extern fn expm1l(__x: c_longdouble) c_longdouble;
pub extern fn __expm1l(__x: c_longdouble) c_longdouble;
pub extern fn log1pl(__x: c_longdouble) c_longdouble;
pub extern fn __log1pl(__x: c_longdouble) c_longdouble;
pub extern fn logbl(__x: c_longdouble) c_longdouble;
pub extern fn __logbl(__x: c_longdouble) c_longdouble;
pub extern fn exp2l(__x: c_longdouble) c_longdouble;
pub extern fn __exp2l(__x: c_longdouble) c_longdouble;
pub extern fn log2l(__x: c_longdouble) c_longdouble;
pub extern fn __log2l(__x: c_longdouble) c_longdouble;
pub extern fn powl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __powl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn sqrtl(__x: c_longdouble) c_longdouble;
pub extern fn __sqrtl(__x: c_longdouble) c_longdouble;
pub extern fn hypotl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __hypotl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn cbrtl(__x: c_longdouble) c_longdouble;
pub extern fn __cbrtl(__x: c_longdouble) c_longdouble;
pub extern fn ceill(__x: c_longdouble) c_longdouble;
pub extern fn fabsl(__x: c_longdouble) c_longdouble;
pub extern fn floorl(__x: c_longdouble) c_longdouble;
pub extern fn fmodl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __fmodl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn isinfl(__value: c_longdouble) c_int;
pub extern fn finitel(__value: c_longdouble) c_int;
pub extern fn dreml(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __dreml(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn significandl(__x: c_longdouble) c_longdouble;
pub extern fn __significandl(__x: c_longdouble) c_longdouble;
pub extern fn copysignl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn nanl(__tagb: [*c]const u8) c_longdouble;
pub extern fn __nanl(__tagb: [*c]const u8) c_longdouble;
pub extern fn isnanl(__value: c_longdouble) c_int;
pub extern fn j0l(c_longdouble) c_longdouble;
pub extern fn __j0l(c_longdouble) c_longdouble;
pub extern fn j1l(c_longdouble) c_longdouble;
pub extern fn __j1l(c_longdouble) c_longdouble;
pub extern fn jnl(c_int, c_longdouble) c_longdouble;
pub extern fn __jnl(c_int, c_longdouble) c_longdouble;
pub extern fn y0l(c_longdouble) c_longdouble;
pub extern fn __y0l(c_longdouble) c_longdouble;
pub extern fn y1l(c_longdouble) c_longdouble;
pub extern fn __y1l(c_longdouble) c_longdouble;
pub extern fn ynl(c_int, c_longdouble) c_longdouble;
pub extern fn __ynl(c_int, c_longdouble) c_longdouble;
pub extern fn erfl(c_longdouble) c_longdouble;
pub extern fn __erfl(c_longdouble) c_longdouble;
pub extern fn erfcl(c_longdouble) c_longdouble;
pub extern fn __erfcl(c_longdouble) c_longdouble;
pub extern fn lgammal(c_longdouble) c_longdouble;
pub extern fn __lgammal(c_longdouble) c_longdouble;
pub extern fn tgammal(c_longdouble) c_longdouble;
pub extern fn __tgammal(c_longdouble) c_longdouble;
pub extern fn gammal(c_longdouble) c_longdouble;
pub extern fn __gammal(c_longdouble) c_longdouble;
pub extern fn lgammal_r(c_longdouble, __signgamp: [*c]c_int) c_longdouble;
pub extern fn __lgammal_r(c_longdouble, __signgamp: [*c]c_int) c_longdouble;
pub extern fn rintl(__x: c_longdouble) c_longdouble;
pub extern fn __rintl(__x: c_longdouble) c_longdouble;
pub extern fn nextafterl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __nextafterl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn nexttowardl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __nexttowardl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn remainderl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __remainderl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn scalbnl(__x: c_longdouble, __n: c_int) c_longdouble;
pub extern fn __scalbnl(__x: c_longdouble, __n: c_int) c_longdouble;
pub extern fn ilogbl(__x: c_longdouble) c_int;
pub extern fn __ilogbl(__x: c_longdouble) c_int;
pub extern fn scalblnl(__x: c_longdouble, __n: c_long) c_longdouble;
pub extern fn __scalblnl(__x: c_longdouble, __n: c_long) c_longdouble;
pub extern fn nearbyintl(__x: c_longdouble) c_longdouble;
pub extern fn __nearbyintl(__x: c_longdouble) c_longdouble;
pub extern fn roundl(__x: c_longdouble) c_longdouble;
pub extern fn truncl(__x: c_longdouble) c_longdouble;
pub extern fn remquol(__x: c_longdouble, __y: c_longdouble, __quo: [*c]c_int) c_longdouble;
pub extern fn __remquol(__x: c_longdouble, __y: c_longdouble, __quo: [*c]c_int) c_longdouble;
pub extern fn lrintl(__x: c_longdouble) c_long;
pub extern fn __lrintl(__x: c_longdouble) c_long;
pub extern fn llrintl(__x: c_longdouble) c_longlong;
pub extern fn __llrintl(__x: c_longdouble) c_longlong;
pub extern fn lroundl(__x: c_longdouble) c_long;
pub extern fn __lroundl(__x: c_longdouble) c_long;
pub extern fn llroundl(__x: c_longdouble) c_longlong;
pub extern fn __llroundl(__x: c_longdouble) c_longlong;
pub extern fn fdiml(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __fdiml(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fmaxl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fminl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fmal(__x: c_longdouble, __y: c_longdouble, __z: c_longdouble) c_longdouble;
pub extern fn __fmal(__x: c_longdouble, __y: c_longdouble, __z: c_longdouble) c_longdouble;
pub extern fn scalbl(__x: c_longdouble, __n: c_longdouble) c_longdouble;
pub extern fn __scalbl(__x: c_longdouble, __n: c_longdouble) c_longdouble;
pub extern fn __fpclassifyf128(__value: f128) c_int;
pub extern fn __signbitf128(__value: f128) c_int;
pub extern fn __isinff128(__value: f128) c_int;
pub extern fn __finitef128(__value: f128) c_int;
pub extern fn __isnanf128(__value: f128) c_int;
pub extern fn __iseqsigf128(__x: f128, __y: f128) c_int;
pub extern fn __issignalingf128(__value: f128) c_int;
pub extern var signgam: c_int;
pub const FP_NAN: c_int = 0;
pub const FP_INFINITE: c_int = 1;
pub const FP_ZERO: c_int = 2;
pub const FP_SUBNORMAL: c_int = 3;
pub const FP_NORMAL: c_int = 4;
const enum_unnamed_1 = c_uint;
pub const ptrdiff_t = c_long;
pub const wchar_t = c_int;
pub const max_align_t = extern struct {
    __aro_max_align_ll: c_longlong = 0,
    __aro_max_align_ld: c_longdouble = 0,
};
pub const div_t = extern struct {
    quot: c_int = 0,
    rem: c_int = 0,
};
pub const ldiv_t = extern struct {
    quot: c_long = 0,
    rem: c_long = 0,
};
pub const lldiv_t = extern struct {
    quot: c_longlong = 0,
    rem: c_longlong = 0,
};
pub extern fn __ctype_get_mb_cur_max() usize;
pub extern fn atof(__nptr: [*c]const u8) f64;
pub extern fn atoi(__nptr: [*c]const u8) c_int;
pub extern fn atol(__nptr: [*c]const u8) c_long;
pub extern fn atoll(__nptr: [*c]const u8) c_longlong;
pub extern fn strtod(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8) f64;
pub extern fn strtof(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8) f32;
pub extern fn strtold(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8) c_longdouble;
pub extern fn strtol(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __base: c_int) c_long;
pub extern fn strtoul(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __base: c_int) c_ulong;
pub extern fn strtoq(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __base: c_int) c_longlong;
pub extern fn strtouq(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __base: c_int) c_ulonglong;
pub extern fn strtoll(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __base: c_int) c_longlong;
pub extern fn strtoull(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __base: c_int) c_ulonglong;
pub extern fn l64a(__n: c_long) [*c]u8;
pub extern fn a64l(__s: [*c]const u8) c_long;
pub const u_char = __u_char;
pub const u_short = __u_short;
pub const u_int = __u_int;
pub const u_long = __u_long;
pub const quad_t = __quad_t;
pub const u_quad_t = __u_quad_t;
pub const fsid_t = __fsid_t;
pub const loff_t = __loff_t;
pub const ino_t = __ino_t;
pub const dev_t = __dev_t;
pub const gid_t = __gid_t;
pub const mode_t = __mode_t;
pub const nlink_t = __nlink_t;
pub const uid_t = __uid_t;
pub const off_t = __off_t;
pub const pid_t = __pid_t;
pub const id_t = __id_t;
pub const daddr_t = __daddr_t;
pub const caddr_t = __caddr_t;
pub const key_t = __key_t;
pub const clock_t = __clock_t;
pub const clockid_t = __clockid_t;
pub const time_t = __time_t;
pub const timer_t = __timer_t;
pub const ulong = c_ulong;
pub const ushort = c_ushort;
pub const uint = c_uint;
pub const u_int8_t = __uint8_t;
pub const u_int16_t = __uint16_t;
pub const u_int32_t = __uint32_t;
pub const u_int64_t = __uint64_t;
pub const register_t = c_int;
pub fn __bswap_16(arg___bsx: __uint16_t) callconv(.c) __uint16_t {
    var __bsx = arg___bsx;
    _ = &__bsx;
    return @byteSwap(@as(__uint16_t, __bsx));
}
pub fn __bswap_32(arg___bsx: __uint32_t) callconv(.c) __uint32_t {
    var __bsx = arg___bsx;
    _ = &__bsx;
    return @bitCast(@as(c_int, @byteSwap(@as(c_int, @bitCast(@as(c_uint, @truncate(__bsx)))))));
}
pub fn __bswap_64(arg___bsx: __uint64_t) callconv(.c) __uint64_t {
    var __bsx = arg___bsx;
    _ = &__bsx;
    return @bitCast(@as(c_long, @byteSwap(@as(c_long, @bitCast(@as(c_ulong, @truncate(__bsx)))))));
}
pub fn __uint16_identity(arg___x: __uint16_t) callconv(.c) __uint16_t {
    var __x = arg___x;
    _ = &__x;
    return __x;
}
pub fn __uint32_identity(arg___x: __uint32_t) callconv(.c) __uint32_t {
    var __x = arg___x;
    _ = &__x;
    return __x;
}
pub fn __uint64_identity(arg___x: __uint64_t) callconv(.c) __uint64_t {
    var __x = arg___x;
    _ = &__x;
    return __x;
}
pub const __sigset_t = extern struct {
    __val: [16]c_ulong = @import("std").mem.zeroes([16]c_ulong),
};
pub const sigset_t = __sigset_t;
pub const struct_timeval = extern struct {
    tv_sec: __time_t = 0,
    tv_usec: __suseconds_t = 0,
};
pub const struct_timespec = extern struct {
    tv_sec: __time_t = 0,
    tv_nsec: __syscall_slong_t = 0,
};
pub const suseconds_t = __suseconds_t;
pub const __fd_mask = c_long;
pub const fd_set = extern struct {
    __fds_bits: [16]__fd_mask = @import("std").mem.zeroes([16]__fd_mask),
};
pub const fd_mask = __fd_mask;
pub extern fn select(__nfds: c_int, noalias __readfds: [*c]fd_set, noalias __writefds: [*c]fd_set, noalias __exceptfds: [*c]fd_set, noalias __timeout: [*c]struct_timeval) c_int;
pub extern fn pselect(__nfds: c_int, noalias __readfds: [*c]fd_set, noalias __writefds: [*c]fd_set, noalias __exceptfds: [*c]fd_set, noalias __timeout: [*c]const struct_timespec, noalias __sigmask: [*c]const __sigset_t) c_int;
pub const blksize_t = __blksize_t;
pub const blkcnt_t = __blkcnt_t;
pub const fsblkcnt_t = __fsblkcnt_t;
pub const fsfilcnt_t = __fsfilcnt_t;
const struct_unnamed_2 = extern struct {
    __low: c_uint = 0,
    __high: c_uint = 0,
};
pub const __atomic_wide_counter = extern union {
    __value64: c_ulonglong,
    __value32: struct_unnamed_2,
};
pub const struct___pthread_internal_list = extern struct {
    __prev: [*c]struct___pthread_internal_list = null,
    __next: [*c]struct___pthread_internal_list = null,
};
pub const __pthread_list_t = struct___pthread_internal_list;
pub const struct___pthread_internal_slist = extern struct {
    __next: [*c]struct___pthread_internal_slist = null,
};
pub const __pthread_slist_t = struct___pthread_internal_slist;
pub const struct___pthread_mutex_s = extern struct {
    __lock: c_int = 0,
    __count: c_uint = 0,
    __owner: c_int = 0,
    __nusers: c_uint = 0,
    __kind: c_int = 0,
    __spins: c_short = 0,
    __elision: c_short = 0,
    __list: __pthread_list_t = @import("std").mem.zeroes(__pthread_list_t),
};
pub const struct___pthread_rwlock_arch_t = extern struct {
    __readers: c_uint = 0,
    __writers: c_uint = 0,
    __wrphase_futex: c_uint = 0,
    __writers_futex: c_uint = 0,
    __pad3: c_uint = 0,
    __pad4: c_uint = 0,
    __cur_writer: c_int = 0,
    __shared: c_int = 0,
    __rwelision: i8 = 0,
    __pad1: [7]u8 = @import("std").mem.zeroes([7]u8),
    __pad2: c_ulong = 0,
    __flags: c_uint = 0,
};
pub const struct___pthread_cond_s = extern struct {
    __wseq: __atomic_wide_counter = @import("std").mem.zeroes(__atomic_wide_counter),
    __g1_start: __atomic_wide_counter = @import("std").mem.zeroes(__atomic_wide_counter),
    __g_size: [2]c_uint = @import("std").mem.zeroes([2]c_uint),
    __g1_orig_size: c_uint = 0,
    __wrefs: c_uint = 0,
    __g_signals: [2]c_uint = @import("std").mem.zeroes([2]c_uint),
    __unused_initialized_1: c_uint = 0,
    __unused_initialized_2: c_uint = 0,
};
pub const __tss_t = c_uint;
pub const __thrd_t = c_ulong;
pub const __once_flag = extern struct {
    __data: c_int = 0,
};
pub const pthread_t = c_ulong;
pub const pthread_mutexattr_t = extern union {
    __size: [4]u8,
    __align: c_int,
};
pub const pthread_condattr_t = extern union {
    __size: [4]u8,
    __align: c_int,
};
pub const pthread_key_t = c_uint;
pub const pthread_once_t = c_int;
pub const union_pthread_attr_t = extern union {
    __size: [56]u8,
    __align: c_long,
};
pub const pthread_attr_t = union_pthread_attr_t;
pub const pthread_mutex_t = extern union {
    __data: struct___pthread_mutex_s,
    __size: [40]u8,
    __align: c_long,
};
pub const pthread_cond_t = extern union {
    __data: struct___pthread_cond_s,
    __size: [48]u8,
    __align: c_longlong,
};
pub const pthread_rwlock_t = extern union {
    __data: struct___pthread_rwlock_arch_t,
    __size: [56]u8,
    __align: c_long,
};
pub const pthread_rwlockattr_t = extern union {
    __size: [8]u8,
    __align: c_long,
};
pub const pthread_spinlock_t = c_int;
pub const pthread_barrier_t = extern union {
    __size: [32]u8,
    __align: c_long,
};
pub const pthread_barrierattr_t = extern union {
    __size: [4]u8,
    __align: c_int,
};
pub extern fn random() c_long;
pub extern fn srandom(__seed: c_uint) void;
pub extern fn initstate(__seed: c_uint, __statebuf: [*c]u8, __statelen: usize) [*c]u8;
pub extern fn setstate(__statebuf: [*c]u8) [*c]u8;
pub const struct_random_data = extern struct {
    fptr: [*c]i32 = null,
    rptr: [*c]i32 = null,
    state: [*c]i32 = null,
    rand_type: c_int = 0,
    rand_deg: c_int = 0,
    rand_sep: c_int = 0,
    end_ptr: [*c]i32 = null,
    pub const random_r = __root.random_r;
    pub const r = __root.random_r;
};
pub extern fn random_r(noalias __buf: [*c]struct_random_data, noalias __result: [*c]i32) c_int;
pub extern fn srandom_r(__seed: c_uint, __buf: [*c]struct_random_data) c_int;
pub extern fn initstate_r(__seed: c_uint, noalias __statebuf: [*c]u8, __statelen: usize, noalias __buf: [*c]struct_random_data) c_int;
pub extern fn setstate_r(noalias __statebuf: [*c]u8, noalias __buf: [*c]struct_random_data) c_int;
pub extern fn rand() c_int;
pub extern fn srand(__seed: c_uint) void;
pub extern fn rand_r(__seed: [*c]c_uint) c_int;
pub extern fn drand48() f64;
pub extern fn erand48(__xsubi: [*c]c_ushort) f64;
pub extern fn lrand48() c_long;
pub extern fn nrand48(__xsubi: [*c]c_ushort) c_long;
pub extern fn mrand48() c_long;
pub extern fn jrand48(__xsubi: [*c]c_ushort) c_long;
pub extern fn srand48(__seedval: c_long) void;
pub extern fn seed48(__seed16v: [*c]c_ushort) [*c]c_ushort;
pub extern fn lcong48(__param: [*c]c_ushort) void;
pub const struct_drand48_data = extern struct {
    __x: [3]c_ushort = @import("std").mem.zeroes([3]c_ushort),
    __old_x: [3]c_ushort = @import("std").mem.zeroes([3]c_ushort),
    __c: c_ushort = 0,
    __init: c_ushort = 0,
    __a: c_ulonglong = 0,
    pub const drand48_r = __root.drand48_r;
    pub const lrand48_r = __root.lrand48_r;
    pub const mrand48_r = __root.mrand48_r;
    pub const r = __root.drand48_r;
};
pub extern fn drand48_r(noalias __buffer: [*c]struct_drand48_data, noalias __result: [*c]f64) c_int;
pub extern fn erand48_r(__xsubi: [*c]c_ushort, noalias __buffer: [*c]struct_drand48_data, noalias __result: [*c]f64) c_int;
pub extern fn lrand48_r(noalias __buffer: [*c]struct_drand48_data, noalias __result: [*c]c_long) c_int;
pub extern fn nrand48_r(__xsubi: [*c]c_ushort, noalias __buffer: [*c]struct_drand48_data, noalias __result: [*c]c_long) c_int;
pub extern fn mrand48_r(noalias __buffer: [*c]struct_drand48_data, noalias __result: [*c]c_long) c_int;
pub extern fn jrand48_r(__xsubi: [*c]c_ushort, noalias __buffer: [*c]struct_drand48_data, noalias __result: [*c]c_long) c_int;
pub extern fn srand48_r(__seedval: c_long, __buffer: [*c]struct_drand48_data) c_int;
pub extern fn seed48_r(__seed16v: [*c]c_ushort, __buffer: [*c]struct_drand48_data) c_int;
pub extern fn lcong48_r(__param: [*c]c_ushort, __buffer: [*c]struct_drand48_data) c_int;
pub extern fn arc4random() __uint32_t;
pub extern fn arc4random_buf(__buf: ?*anyopaque, __size: usize) void;
pub extern fn arc4random_uniform(__upper_bound: __uint32_t) __uint32_t;
pub extern fn malloc(__size: usize) ?*anyopaque;
pub extern fn calloc(__nmemb: usize, __size: usize) ?*anyopaque;
pub extern fn realloc(__ptr: ?*anyopaque, __size: usize) ?*anyopaque;
pub extern fn free(__ptr: ?*anyopaque) void;
pub extern fn reallocarray(__ptr: ?*anyopaque, __nmemb: usize, __size: usize) ?*anyopaque;
pub extern fn alloca(__size: usize) ?*anyopaque;
pub extern fn valloc(__size: usize) ?*anyopaque;
pub extern fn posix_memalign(__memptr: [*c]?*anyopaque, __alignment: usize, __size: usize) c_int;
pub extern fn aligned_alloc(__alignment: usize, __size: usize) ?*anyopaque;
pub extern fn abort() noreturn;
pub extern fn atexit(__func: ?*const fn () callconv(.c) void) c_int;
pub extern fn at_quick_exit(__func: ?*const fn () callconv(.c) void) c_int;
pub extern fn on_exit(__func: ?*const fn (__status: c_int, __arg: ?*anyopaque) callconv(.c) void, __arg: ?*anyopaque) c_int;
pub extern fn exit(__status: c_int) noreturn;
pub extern fn quick_exit(__status: c_int) noreturn;
pub extern fn _Exit(__status: c_int) noreturn;
pub extern fn getenv(__name: [*c]const u8) [*c]u8;
pub extern fn putenv(__string: [*c]u8) c_int;
pub extern fn setenv(__name: [*c]const u8, __value: [*c]const u8, __replace: c_int) c_int;
pub extern fn unsetenv(__name: [*c]const u8) c_int;
pub extern fn clearenv() c_int;
pub extern fn mktemp(__template: [*c]u8) [*c]u8;
pub extern fn mkstemp(__template: [*c]u8) c_int;
pub extern fn mkstemps(__template: [*c]u8, __suffixlen: c_int) c_int;
pub extern fn mkdtemp(__template: [*c]u8) [*c]u8;
pub extern fn system(__command: [*c]const u8) c_int;
pub extern fn realpath(noalias __name: [*c]const u8, noalias __resolved: [*c]u8) [*c]u8;
pub const __compar_fn_t = ?*const fn (?*const anyopaque, ?*const anyopaque) callconv(.c) c_int;
pub extern fn bsearch(__key: ?*const anyopaque, __base: ?*const anyopaque, __nmemb: usize, __size: usize, __compar: __compar_fn_t) ?*anyopaque;
pub extern fn qsort(__base: ?*anyopaque, __nmemb: usize, __size: usize, __compar: __compar_fn_t) void;
pub extern fn abs(__x: c_int) c_int;
pub extern fn labs(__x: c_long) c_long;
pub extern fn llabs(__x: c_longlong) c_longlong;
pub extern fn div(__numer: c_int, __denom: c_int) div_t;
pub extern fn ldiv(__numer: c_long, __denom: c_long) ldiv_t;
pub extern fn lldiv(__numer: c_longlong, __denom: c_longlong) lldiv_t;
pub extern fn ecvt(__value: f64, __ndigit: c_int, noalias __decpt: [*c]c_int, noalias __sign: [*c]c_int) [*c]u8;
pub extern fn fcvt(__value: f64, __ndigit: c_int, noalias __decpt: [*c]c_int, noalias __sign: [*c]c_int) [*c]u8;
pub extern fn gcvt(__value: f64, __ndigit: c_int, __buf: [*c]u8) [*c]u8;
pub extern fn qecvt(__value: c_longdouble, __ndigit: c_int, noalias __decpt: [*c]c_int, noalias __sign: [*c]c_int) [*c]u8;
pub extern fn qfcvt(__value: c_longdouble, __ndigit: c_int, noalias __decpt: [*c]c_int, noalias __sign: [*c]c_int) [*c]u8;
pub extern fn qgcvt(__value: c_longdouble, __ndigit: c_int, __buf: [*c]u8) [*c]u8;
pub extern fn ecvt_r(__value: f64, __ndigit: c_int, noalias __decpt: [*c]c_int, noalias __sign: [*c]c_int, noalias __buf: [*c]u8, __len: usize) c_int;
pub extern fn fcvt_r(__value: f64, __ndigit: c_int, noalias __decpt: [*c]c_int, noalias __sign: [*c]c_int, noalias __buf: [*c]u8, __len: usize) c_int;
pub extern fn qecvt_r(__value: c_longdouble, __ndigit: c_int, noalias __decpt: [*c]c_int, noalias __sign: [*c]c_int, noalias __buf: [*c]u8, __len: usize) c_int;
pub extern fn qfcvt_r(__value: c_longdouble, __ndigit: c_int, noalias __decpt: [*c]c_int, noalias __sign: [*c]c_int, noalias __buf: [*c]u8, __len: usize) c_int;
pub extern fn mblen(__s: [*c]const u8, __n: usize) c_int;
pub extern fn mbtowc(noalias __pwc: [*c]wchar_t, noalias __s: [*c]const u8, __n: usize) c_int;
pub extern fn wctomb(__s: [*c]u8, __wchar: wchar_t) c_int;
pub extern fn mbstowcs(noalias __pwcs: [*c]wchar_t, noalias __s: [*c]const u8, __n: usize) usize;
pub extern fn wcstombs(noalias __s: [*c]u8, noalias __pwcs: [*c]const wchar_t, __n: usize) usize;
pub extern fn rpmatch(__response: [*c]const u8) c_int;
pub extern fn getsubopt(noalias __optionp: [*c][*c]u8, noalias __tokens: [*c]const [*c]u8, noalias __valuep: [*c][*c]u8) c_int;
pub extern fn getloadavg(__loadavg: [*c]f64, __nelem: c_int) c_int;
pub extern fn __assert_fail(__assertion: [*c]const u8, __file: [*c]const u8, __line: c_uint, __function: [*c]const u8) noreturn;
pub extern fn __assert_perror_fail(__errnum: c_int, __file: [*c]const u8, __line: c_uint, __function: [*c]const u8) noreturn;
pub extern fn __assert(__assertion: [*c]const u8, __file: [*c]const u8, __line: c_int) noreturn;
pub extern fn memcpy(noalias __dest: ?*anyopaque, noalias __src: ?*const anyopaque, __n: usize) ?*anyopaque;
pub extern fn memmove(__dest: ?*anyopaque, __src: ?*const anyopaque, __n: usize) ?*anyopaque;
pub extern fn memccpy(noalias __dest: ?*anyopaque, noalias __src: ?*const anyopaque, __c: c_int, __n: usize) ?*anyopaque;
pub extern fn memset(__s: ?*anyopaque, __c: c_int, __n: usize) ?*anyopaque;
pub extern fn memcmp(__s1: ?*const anyopaque, __s2: ?*const anyopaque, __n: usize) c_int;
pub extern fn __memcmpeq(__s1: ?*const anyopaque, __s2: ?*const anyopaque, __n: usize) c_int;
pub extern fn memchr(__s: ?*const anyopaque, __c: c_int, __n: usize) ?*anyopaque;
pub extern fn strcpy(noalias __dest: [*c]u8, noalias __src: [*c]const u8) [*c]u8;
pub extern fn strncpy(noalias __dest: [*c]u8, noalias __src: [*c]const u8, __n: usize) [*c]u8;
pub extern fn strcat(noalias __dest: [*c]u8, noalias __src: [*c]const u8) [*c]u8;
pub extern fn strncat(noalias __dest: [*c]u8, noalias __src: [*c]const u8, __n: usize) [*c]u8;
pub extern fn strcmp(__s1: [*c]const u8, __s2: [*c]const u8) c_int;
pub extern fn strncmp(__s1: [*c]const u8, __s2: [*c]const u8, __n: usize) c_int;
pub extern fn strcoll(__s1: [*c]const u8, __s2: [*c]const u8) c_int;
pub extern fn strxfrm(noalias __dest: [*c]u8, noalias __src: [*c]const u8, __n: usize) usize;
pub const struct___locale_data_3 = opaque {};
pub const struct___locale_struct = extern struct {
    __locales: [13]?*struct___locale_data_3 = @import("std").mem.zeroes([13]?*struct___locale_data_3),
    __ctype_b: [*c]const c_ushort = null,
    __ctype_tolower: [*c]const c_int = null,
    __ctype_toupper: [*c]const c_int = null,
    __names: [13][*c]const u8 = @import("std").mem.zeroes([13][*c]const u8),
};
pub const __locale_t = [*c]struct___locale_struct;
pub const locale_t = __locale_t;
pub extern fn strcoll_l(__s1: [*c]const u8, __s2: [*c]const u8, __l: locale_t) c_int;
pub extern fn strxfrm_l(__dest: [*c]u8, __src: [*c]const u8, __n: usize, __l: locale_t) usize;
pub extern fn strdup(__s: [*c]const u8) [*c]u8;
pub extern fn strndup(__string: [*c]const u8, __n: usize) [*c]u8;
pub extern fn strchr(__s: [*c]const u8, __c: c_int) [*c]u8;
pub extern fn strrchr(__s: [*c]const u8, __c: c_int) [*c]u8;
pub extern fn strchrnul(__s: [*c]const u8, __c: c_int) [*c]u8;
pub extern fn strcspn(__s: [*c]const u8, __reject: [*c]const u8) usize;
pub extern fn strspn(__s: [*c]const u8, __accept: [*c]const u8) usize;
pub extern fn strpbrk(__s: [*c]const u8, __accept: [*c]const u8) [*c]u8;
pub extern fn strstr(__haystack: [*c]const u8, __needle: [*c]const u8) [*c]u8;
pub extern fn strtok(noalias __s: [*c]u8, noalias __delim: [*c]const u8) [*c]u8;
pub extern fn __strtok_r(noalias __s: [*c]u8, noalias __delim: [*c]const u8, noalias __save_ptr: [*c][*c]u8) [*c]u8;
pub extern fn strtok_r(noalias __s: [*c]u8, noalias __delim: [*c]const u8, noalias __save_ptr: [*c][*c]u8) [*c]u8;
pub extern fn strcasestr(__haystack: [*c]const u8, __needle: [*c]const u8) [*c]u8;
pub extern fn memmem(__haystack: ?*const anyopaque, __haystacklen: usize, __needle: ?*const anyopaque, __needlelen: usize) ?*anyopaque;
pub extern fn __mempcpy(noalias __dest: ?*anyopaque, noalias __src: ?*const anyopaque, __n: usize) ?*anyopaque;
pub extern fn mempcpy(noalias __dest: ?*anyopaque, noalias __src: ?*const anyopaque, __n: usize) ?*anyopaque;
pub extern fn strlen(__s: [*c]const u8) usize;
pub extern fn strnlen(__string: [*c]const u8, __maxlen: usize) usize;
pub extern fn strerror(__errnum: c_int) [*c]u8;
pub extern fn strerror_r(__errnum: c_int, __buf: [*c]u8, __buflen: usize) c_int;
pub extern fn strerror_l(__errnum: c_int, __l: locale_t) [*c]u8;
pub extern fn bcmp(__s1: ?*const anyopaque, __s2: ?*const anyopaque, __n: usize) c_int;
pub extern fn bcopy(__src: ?*const anyopaque, __dest: ?*anyopaque, __n: usize) void;
pub extern fn bzero(__s: ?*anyopaque, __n: usize) void;
pub extern fn index(__s: [*c]const u8, __c: c_int) [*c]u8;
pub extern fn rindex(__s: [*c]const u8, __c: c_int) [*c]u8;
pub extern fn ffs(__i: c_int) c_int;
pub extern fn ffsl(__l: c_long) c_int;
pub extern fn ffsll(__ll: c_longlong) c_int;
pub extern fn strcasecmp(__s1: [*c]const u8, __s2: [*c]const u8) c_int;
pub extern fn strncasecmp(__s1: [*c]const u8, __s2: [*c]const u8, __n: usize) c_int;
pub extern fn strcasecmp_l(__s1: [*c]const u8, __s2: [*c]const u8, __loc: locale_t) c_int;
pub extern fn strncasecmp_l(__s1: [*c]const u8, __s2: [*c]const u8, __n: usize, __loc: locale_t) c_int;
pub extern fn explicit_bzero(__s: ?*anyopaque, __n: usize) void;
pub extern fn strsep(noalias __stringp: [*c][*c]u8, noalias __delim: [*c]const u8) [*c]u8;
pub extern fn strsignal(__sig: c_int) [*c]u8;
pub extern fn __stpcpy(noalias __dest: [*c]u8, noalias __src: [*c]const u8) [*c]u8;
pub extern fn stpcpy(noalias __dest: [*c]u8, noalias __src: [*c]const u8) [*c]u8;
pub extern fn __stpncpy(noalias __dest: [*c]u8, noalias __src: [*c]const u8, __n: usize) [*c]u8;
pub extern fn stpncpy(noalias __dest: [*c]u8, noalias __src: [*c]const u8, __n: usize) [*c]u8;
pub extern fn strlcpy(noalias __dest: [*c]u8, noalias __src: [*c]const u8, __n: usize) usize;
pub extern fn strlcat(noalias __dest: [*c]u8, noalias __src: [*c]const u8, __n: usize) usize;
pub const stbtt__buf = extern struct {
    data: [*c]u8 = null,
    cursor: c_int = 0,
    size: c_int = 0,
    pub const stbtt__buf_get8 = __root.stbtt__buf_get8;
    pub const stbtt__buf_peek8 = __root.stbtt__buf_peek8;
    pub const stbtt__buf_seek = __root.stbtt__buf_seek;
    pub const stbtt__buf_skip = __root.stbtt__buf_skip;
    pub const stbtt__buf_get = __root.stbtt__buf_get;
    pub const stbtt__buf_range = __root.stbtt__buf_range;
    pub const stbtt__cff_get_index = __root.stbtt__cff_get_index;
    pub const stbtt__cff_int = __root.stbtt__cff_int;
    pub const stbtt__cff_skip_operand = __root.stbtt__cff_skip_operand;
    pub const stbtt__dict_get = __root.stbtt__dict_get;
    pub const stbtt__dict_get_ints = __root.stbtt__dict_get_ints;
    pub const stbtt__cff_index_count = __root.stbtt__cff_index_count;
    pub const stbtt__cff_index_get = __root.stbtt__cff_index_get;
    pub const stbtt__get_subrs = __root.stbtt__get_subrs;
    pub const stbtt__get_subr = __root.stbtt__get_subr;
    pub const get8 = __root.stbtt__buf_get8;
    pub const peek8 = __root.stbtt__buf_peek8;
    pub const seek = __root.stbtt__buf_seek;
    pub const skip = __root.stbtt__buf_skip;
    pub const get = __root.stbtt__buf_get;
    pub const range = __root.stbtt__buf_range;
    pub const int = __root.stbtt__cff_int;
    pub const operand = __root.stbtt__cff_skip_operand;
    pub const ints = __root.stbtt__dict_get_ints;
    pub const count = __root.stbtt__cff_index_count;
    pub const subrs = __root.stbtt__get_subrs;
    pub const subr = __root.stbtt__get_subr;
};
pub const stbtt_bakedchar = extern struct {
    x0: c_ushort = 0,
    y0: c_ushort = 0,
    x1: c_ushort = 0,
    y1: c_ushort = 0,
    xoff: f32 = 0,
    yoff: f32 = 0,
    xadvance: f32 = 0,
    pub const stbtt_GetBakedQuad = __root.stbtt_GetBakedQuad;
    pub const GetBakedQuad = __root.stbtt_GetBakedQuad;
};
pub export fn stbtt_BakeFontBitmap(arg_data: [*c]const u8, arg_offset: c_int, arg_pixel_height: f32, arg_pixels: [*c]u8, arg_pw: c_int, arg_ph: c_int, arg_first_char: c_int, arg_num_chars: c_int, arg_chardata: [*c]stbtt_bakedchar) c_int {
    var data = arg_data;
    _ = &data;
    var offset = arg_offset;
    _ = &offset;
    var pixel_height = arg_pixel_height;
    _ = &pixel_height;
    var pixels = arg_pixels;
    _ = &pixels;
    var pw = arg_pw;
    _ = &pw;
    var ph = arg_ph;
    _ = &ph;
    var first_char = arg_first_char;
    _ = &first_char;
    var num_chars = arg_num_chars;
    _ = &num_chars;
    var chardata = arg_chardata;
    _ = &chardata;
    return stbtt_BakeFontBitmap_internal(@ptrCast(@alignCast(@constCast(data))), offset, pixel_height, pixels, pw, ph, first_char, num_chars, chardata);
}
pub const stbtt_aligned_quad = extern struct {
    x0: f32 = 0,
    y0: f32 = 0,
    s0: f32 = 0,
    t0: f32 = 0,
    x1: f32 = 0,
    y1: f32 = 0,
    s1: f32 = 0,
    t1: f32 = 0,
};
pub export fn stbtt_GetBakedQuad(arg_chardata: [*c]const stbtt_bakedchar, arg_pw: c_int, arg_ph: c_int, arg_char_index: c_int, arg_xpos: [*c]f32, arg_ypos: [*c]f32, arg_q: [*c]stbtt_aligned_quad, arg_opengl_fillrule: c_int) void {
    var chardata = arg_chardata;
    _ = &chardata;
    var pw = arg_pw;
    _ = &pw;
    var ph = arg_ph;
    _ = &ph;
    var char_index = arg_char_index;
    _ = &char_index;
    var xpos = arg_xpos;
    _ = &xpos;
    var ypos = arg_ypos;
    _ = &ypos;
    var q = arg_q;
    _ = &q;
    var opengl_fillrule = arg_opengl_fillrule;
    _ = &opengl_fillrule;
    var d3d_bias: f32 = if (opengl_fillrule != 0) @as(f32, @floatFromInt(@as(c_int, 0))) else -@as(f32, 0.5);
    _ = &d3d_bias;
    var ipw: f32 = @as(f32, 1.0) / @as(f32, @floatFromInt(pw));
    _ = &ipw;
    var iph: f32 = @as(f32, 1.0) / @as(f32, @floatFromInt(ph));
    _ = &iph;
    var b: [*c]const stbtt_bakedchar = chardata + @as(usize, @bitCast(@as(isize, @intCast(char_index))));
    _ = &b;
    var round_x: c_int = @as(c_int, @intFromFloat(floor(@floatCast((xpos.* + b.*.xoff) + @as(f32, 0.5)))));
    _ = &round_x;
    var round_y: c_int = @as(c_int, @intFromFloat(floor(@floatCast((ypos.* + b.*.yoff) + @as(f32, 0.5)))));
    _ = &round_y;
    q.*.x0 = @as(f32, @floatFromInt(round_x)) + d3d_bias;
    q.*.y0 = @as(f32, @floatFromInt(round_y)) + d3d_bias;
    q.*.x1 = @as(f32, @floatFromInt((round_x + @as(c_int, b.*.x1)) - @as(c_int, b.*.x0))) + d3d_bias;
    q.*.y1 = @as(f32, @floatFromInt((round_y + @as(c_int, b.*.y1)) - @as(c_int, b.*.y0))) + d3d_bias;
    q.*.s0 = @as(f32, @floatFromInt(@as(c_int, b.*.x0))) * ipw;
    q.*.t0 = @as(f32, @floatFromInt(@as(c_int, b.*.y0))) * iph;
    q.*.s1 = @as(f32, @floatFromInt(@as(c_int, b.*.x1))) * ipw;
    q.*.t1 = @as(f32, @floatFromInt(@as(c_int, b.*.y1))) * iph;
    xpos.* += b.*.xadvance;
}
pub const struct_stbtt_fontinfo = extern struct {
    userdata: ?*anyopaque = null,
    data: [*c]u8 = null,
    fontstart: c_int = 0,
    numGlyphs: c_int = 0,
    loca: c_int = 0,
    head: c_int = 0,
    glyf: c_int = 0,
    hhea: c_int = 0,
    hmtx: c_int = 0,
    kern: c_int = 0,
    gpos: c_int = 0,
    svg: c_int = 0,
    index_map: c_int = 0,
    indexToLocFormat: c_int = 0,
    cff: stbtt__buf = @import("std").mem.zeroes(stbtt__buf),
    charstrings: stbtt__buf = @import("std").mem.zeroes(stbtt__buf),
    gsubrs: stbtt__buf = @import("std").mem.zeroes(stbtt__buf),
    subrs: stbtt__buf = @import("std").mem.zeroes(stbtt__buf),
    fontdicts: stbtt__buf = @import("std").mem.zeroes(stbtt__buf),
    fdselect: stbtt__buf = @import("std").mem.zeroes(stbtt__buf),
    pub const stbtt_InitFont = __root.stbtt_InitFont;
    pub const stbtt_FindGlyphIndex = __root.stbtt_FindGlyphIndex;
    pub const stbtt_ScaleForPixelHeight = __root.stbtt_ScaleForPixelHeight;
    pub const stbtt_ScaleForMappingEmToPixels = __root.stbtt_ScaleForMappingEmToPixels;
    pub const stbtt_GetFontVMetrics = __root.stbtt_GetFontVMetrics;
    pub const stbtt_GetFontVMetricsOS2 = __root.stbtt_GetFontVMetricsOS2;
    pub const stbtt_GetFontBoundingBox = __root.stbtt_GetFontBoundingBox;
    pub const stbtt_GetCodepointHMetrics = __root.stbtt_GetCodepointHMetrics;
    pub const stbtt_GetCodepointKernAdvance = __root.stbtt_GetCodepointKernAdvance;
    pub const stbtt_GetCodepointBox = __root.stbtt_GetCodepointBox;
    pub const stbtt_GetGlyphHMetrics = __root.stbtt_GetGlyphHMetrics;
    pub const stbtt_GetGlyphKernAdvance = __root.stbtt_GetGlyphKernAdvance;
    pub const stbtt_GetGlyphBox = __root.stbtt_GetGlyphBox;
    pub const stbtt_GetKerningTableLength = __root.stbtt_GetKerningTableLength;
    pub const stbtt_GetKerningTable = __root.stbtt_GetKerningTable;
    pub const stbtt_IsGlyphEmpty = __root.stbtt_IsGlyphEmpty;
    pub const stbtt_GetCodepointShape = __root.stbtt_GetCodepointShape;
    pub const stbtt_GetGlyphShape = __root.stbtt_GetGlyphShape;
    pub const stbtt_FreeShape = __root.stbtt_FreeShape;
    pub const stbtt_FindSVGDoc = __root.stbtt_FindSVGDoc;
    pub const stbtt_GetCodepointSVG = __root.stbtt_GetCodepointSVG;
    pub const stbtt_GetGlyphSVG = __root.stbtt_GetGlyphSVG;
    pub const stbtt_GetCodepointBitmap = __root.stbtt_GetCodepointBitmap;
    pub const stbtt_GetCodepointBitmapSubpixel = __root.stbtt_GetCodepointBitmapSubpixel;
    pub const stbtt_MakeCodepointBitmap = __root.stbtt_MakeCodepointBitmap;
    pub const stbtt_MakeCodepointBitmapSubpixel = __root.stbtt_MakeCodepointBitmapSubpixel;
    pub const stbtt_MakeCodepointBitmapSubpixelPrefilter = __root.stbtt_MakeCodepointBitmapSubpixelPrefilter;
    pub const stbtt_GetCodepointBitmapBox = __root.stbtt_GetCodepointBitmapBox;
    pub const stbtt_GetCodepointBitmapBoxSubpixel = __root.stbtt_GetCodepointBitmapBoxSubpixel;
    pub const stbtt_GetGlyphBitmap = __root.stbtt_GetGlyphBitmap;
    pub const stbtt_GetGlyphBitmapSubpixel = __root.stbtt_GetGlyphBitmapSubpixel;
    pub const stbtt_MakeGlyphBitmap = __root.stbtt_MakeGlyphBitmap;
    pub const stbtt_MakeGlyphBitmapSubpixel = __root.stbtt_MakeGlyphBitmapSubpixel;
    pub const stbtt_MakeGlyphBitmapSubpixelPrefilter = __root.stbtt_MakeGlyphBitmapSubpixelPrefilter;
    pub const stbtt_GetGlyphBitmapBox = __root.stbtt_GetGlyphBitmapBox;
    pub const stbtt_GetGlyphBitmapBoxSubpixel = __root.stbtt_GetGlyphBitmapBoxSubpixel;
    pub const stbtt_GetGlyphSDF = __root.stbtt_GetGlyphSDF;
    pub const stbtt_GetCodepointSDF = __root.stbtt_GetCodepointSDF;
    pub const stbtt_GetFontNameString = __root.stbtt_GetFontNameString;
    pub const stbtt__get_svg = __root.stbtt__get_svg;
    pub const stbtt_InitFont_internal = __root.stbtt_InitFont_internal;
    pub const stbtt__GetGlyfOffset = __root.stbtt__GetGlyfOffset;
    pub const stbtt__GetGlyphInfoT2 = __root.stbtt__GetGlyphInfoT2;
    pub const stbtt__GetGlyphShapeTT = __root.stbtt__GetGlyphShapeTT;
    pub const stbtt__cid_get_glyph_subrs = __root.stbtt__cid_get_glyph_subrs;
    pub const stbtt__GetGlyphShapeT2 = __root.stbtt__GetGlyphShapeT2;
    pub const stbtt__GetGlyphKernInfoAdvance = __root.stbtt__GetGlyphKernInfoAdvance;
    pub const stbtt__GetGlyphGPOSInfoAdvance = __root.stbtt__GetGlyphGPOSInfoAdvance;
    pub const InitFont = __root.stbtt_InitFont;
    pub const FindGlyphIndex = __root.stbtt_FindGlyphIndex;
    pub const ScaleForPixelHeight = __root.stbtt_ScaleForPixelHeight;
    pub const ScaleForMappingEmToPixels = __root.stbtt_ScaleForMappingEmToPixels;
    pub const GetFontVMetrics = __root.stbtt_GetFontVMetrics;
    pub const GetFontVMetricsOS2 = __root.stbtt_GetFontVMetricsOS2;
    pub const GetFontBoundingBox = __root.stbtt_GetFontBoundingBox;
    pub const GetCodepointHMetrics = __root.stbtt_GetCodepointHMetrics;
    pub const GetCodepointKernAdvance = __root.stbtt_GetCodepointKernAdvance;
    pub const GetCodepointBox = __root.stbtt_GetCodepointBox;
    pub const GetGlyphHMetrics = __root.stbtt_GetGlyphHMetrics;
    pub const GetGlyphKernAdvance = __root.stbtt_GetGlyphKernAdvance;
    pub const GetGlyphBox = __root.stbtt_GetGlyphBox;
    pub const GetKerningTableLength = __root.stbtt_GetKerningTableLength;
    pub const GetKerningTable = __root.stbtt_GetKerningTable;
    pub const IsGlyphEmpty = __root.stbtt_IsGlyphEmpty;
    pub const GetCodepointShape = __root.stbtt_GetCodepointShape;
    pub const GetGlyphShape = __root.stbtt_GetGlyphShape;
    pub const FreeShape = __root.stbtt_FreeShape;
    pub const FindSVGDoc = __root.stbtt_FindSVGDoc;
    pub const GetCodepointSVG = __root.stbtt_GetCodepointSVG;
    pub const GetGlyphSVG = __root.stbtt_GetGlyphSVG;
    pub const GetCodepointBitmap = __root.stbtt_GetCodepointBitmap;
    pub const GetCodepointBitmapSubpixel = __root.stbtt_GetCodepointBitmapSubpixel;
    pub const MakeCodepointBitmap = __root.stbtt_MakeCodepointBitmap;
    pub const MakeCodepointBitmapSubpixel = __root.stbtt_MakeCodepointBitmapSubpixel;
    pub const MakeCodepointBitmapSubpixelPrefilter = __root.stbtt_MakeCodepointBitmapSubpixelPrefilter;
    pub const GetCodepointBitmapBox = __root.stbtt_GetCodepointBitmapBox;
    pub const GetCodepointBitmapBoxSubpixel = __root.stbtt_GetCodepointBitmapBoxSubpixel;
    pub const GetGlyphBitmap = __root.stbtt_GetGlyphBitmap;
    pub const GetGlyphBitmapSubpixel = __root.stbtt_GetGlyphBitmapSubpixel;
    pub const MakeGlyphBitmap = __root.stbtt_MakeGlyphBitmap;
    pub const MakeGlyphBitmapSubpixel = __root.stbtt_MakeGlyphBitmapSubpixel;
    pub const MakeGlyphBitmapSubpixelPrefilter = __root.stbtt_MakeGlyphBitmapSubpixelPrefilter;
    pub const GetGlyphBitmapBox = __root.stbtt_GetGlyphBitmapBox;
    pub const GetGlyphBitmapBoxSubpixel = __root.stbtt_GetGlyphBitmapBoxSubpixel;
    pub const GetGlyphSDF = __root.stbtt_GetGlyphSDF;
    pub const GetCodepointSDF = __root.stbtt_GetCodepointSDF;
    pub const GetFontNameString = __root.stbtt_GetFontNameString;
    pub const internal = __root.stbtt_InitFont_internal;
    pub const GetGlyfOffset = __root.stbtt__GetGlyfOffset;
    pub const GetGlyphInfoT2 = __root.stbtt__GetGlyphInfoT2;
    pub const GetGlyphShapeTT = __root.stbtt__GetGlyphShapeTT;
    pub const GetGlyphShapeT2 = __root.stbtt__GetGlyphShapeT2;
    pub const GetGlyphKernInfoAdvance = __root.stbtt__GetGlyphKernInfoAdvance;
    pub const GetGlyphGPOSInfoAdvance = __root.stbtt__GetGlyphGPOSInfoAdvance;
};
pub const stbtt_fontinfo = struct_stbtt_fontinfo;
pub export fn stbtt_GetScaledFontVMetrics(arg_fontdata: [*c]const u8, arg_index_1: c_int, arg_size: f32, arg_ascent: [*c]f32, arg_descent: [*c]f32, arg_lineGap: [*c]f32) void {
    var fontdata = arg_fontdata;
    _ = &fontdata;
    var index_1 = arg_index_1;
    _ = &index_1;
    var size = arg_size;
    _ = &size;
    var ascent = arg_ascent;
    _ = &ascent;
    var descent = arg_descent;
    _ = &descent;
    var lineGap = arg_lineGap;
    _ = &lineGap;
    var i_ascent: c_int = undefined;
    _ = &i_ascent;
    var i_descent: c_int = undefined;
    _ = &i_descent;
    var i_lineGap: c_int = undefined;
    _ = &i_lineGap;
    var scale: f32 = undefined;
    _ = &scale;
    var info: stbtt_fontinfo = undefined;
    _ = &info;
    _ = stbtt_InitFont(&info, fontdata, stbtt_GetFontOffsetForIndex(fontdata, index_1));
    scale = if (size > @as(f32, @floatFromInt(@as(c_int, 0)))) stbtt_ScaleForPixelHeight(&info, size) else stbtt_ScaleForMappingEmToPixels(&info, -size);
    stbtt_GetFontVMetrics(&info, &i_ascent, &i_descent, &i_lineGap);
    ascent.* = @as(f32, @floatFromInt(i_ascent)) * scale;
    descent.* = @as(f32, @floatFromInt(i_descent)) * scale;
    lineGap.* = @as(f32, @floatFromInt(i_lineGap)) * scale;
}
pub const stbtt_packedchar = extern struct {
    x0: c_ushort = 0,
    y0: c_ushort = 0,
    x1: c_ushort = 0,
    y1: c_ushort = 0,
    xoff: f32 = 0,
    yoff: f32 = 0,
    xadvance: f32 = 0,
    xoff2: f32 = 0,
    yoff2: f32 = 0,
    pub const stbtt_GetPackedQuad = __root.stbtt_GetPackedQuad;
    pub const GetPackedQuad = __root.stbtt_GetPackedQuad;
};
pub const struct_stbtt_pack_context = extern struct {
    user_allocator_context: ?*anyopaque = null,
    pack_info: ?*anyopaque = null,
    width: c_int = 0,
    height: c_int = 0,
    stride_in_bytes: c_int = 0,
    padding: c_int = 0,
    skip_missing: c_int = 0,
    h_oversample: c_uint = 0,
    v_oversample: c_uint = 0,
    pixels: [*c]u8 = null,
    nodes: ?*anyopaque = null,
    pub const stbtt_PackBegin = __root.stbtt_PackBegin;
    pub const stbtt_PackEnd = __root.stbtt_PackEnd;
    pub const stbtt_PackFontRange = __root.stbtt_PackFontRange;
    pub const stbtt_PackFontRanges = __root.stbtt_PackFontRanges;
    pub const stbtt_PackSetOversampling = __root.stbtt_PackSetOversampling;
    pub const stbtt_PackSetSkipMissingCodepoints = __root.stbtt_PackSetSkipMissingCodepoints;
    pub const stbtt_PackFontRangesGatherRects = __root.stbtt_PackFontRangesGatherRects;
    pub const stbtt_PackFontRangesPackRects = __root.stbtt_PackFontRangesPackRects;
    pub const stbtt_PackFontRangesRenderIntoRects = __root.stbtt_PackFontRangesRenderIntoRects;
    pub const PackBegin = __root.stbtt_PackBegin;
    pub const PackEnd = __root.stbtt_PackEnd;
    pub const PackFontRange = __root.stbtt_PackFontRange;
    pub const PackFontRanges = __root.stbtt_PackFontRanges;
    pub const PackSetOversampling = __root.stbtt_PackSetOversampling;
    pub const PackSetSkipMissingCodepoints = __root.stbtt_PackSetSkipMissingCodepoints;
    pub const PackFontRangesGatherRects = __root.stbtt_PackFontRangesGatherRects;
    pub const PackFontRangesPackRects = __root.stbtt_PackFontRangesPackRects;
    pub const PackFontRangesRenderIntoRects = __root.stbtt_PackFontRangesRenderIntoRects;
};
pub const stbtt_pack_context = struct_stbtt_pack_context;
pub const stbrp_coord = c_int;
pub const struct_stbrp_rect = extern struct {
    x: stbrp_coord = 0,
    y: stbrp_coord = 0,
    id: c_int = 0,
    w: c_int = 0,
    h: c_int = 0,
    was_packed: c_int = 0,
};
pub const stbrp_rect = struct_stbrp_rect;
pub export fn stbtt_PackBegin(arg_spc: [*c]stbtt_pack_context, arg_pixels: [*c]u8, arg_pw: c_int, arg_ph: c_int, arg_stride_in_bytes: c_int, arg_padding: c_int, arg_alloc_context: ?*anyopaque) c_int {
    var spc = arg_spc;
    _ = &spc;
    var pixels = arg_pixels;
    _ = &pixels;
    var pw = arg_pw;
    _ = &pw;
    var ph = arg_ph;
    _ = &ph;
    var stride_in_bytes = arg_stride_in_bytes;
    _ = &stride_in_bytes;
    var padding = arg_padding;
    _ = &padding;
    var alloc_context = arg_alloc_context;
    _ = &alloc_context;
    var context: [*c]stbrp_context = undefined;
    context = @ptrCast(@alignCast(blk: {
        _ = &alloc_context;
        break :blk malloc(@sizeOf(@TypeOf(context.*)));
    }));
    _ = &context;
    var num_nodes: c_int = pw - padding;
    _ = &num_nodes;
    var nodes: [*c]stbrp_node = undefined;
    nodes = @ptrCast(@alignCast(blk: {
        _ = &alloc_context;
        break :blk malloc(@sizeOf(@TypeOf(nodes.*)) *% @as(c_ulong, @bitCast(@as(c_long, num_nodes))));
    }));
    _ = &nodes;
    if ((@as(?*anyopaque, @ptrCast(@alignCast(context))) == @as(?*anyopaque, null)) or (@as(?*anyopaque, @ptrCast(@alignCast(nodes))) == @as(?*anyopaque, null))) {
        if (@as(?*anyopaque, @ptrCast(@alignCast(context))) != @as(?*anyopaque, null)) {
            _ = &alloc_context;
            free(@ptrCast(@alignCast(context)));
        }
        if (@as(?*anyopaque, @ptrCast(@alignCast(nodes))) != @as(?*anyopaque, null)) {
            _ = &alloc_context;
            free(@ptrCast(@alignCast(nodes)));
        }
        return 0;
    }
    spc.*.user_allocator_context = alloc_context;
    spc.*.width = pw;
    spc.*.height = ph;
    spc.*.pixels = pixels;
    spc.*.pack_info = @ptrCast(@alignCast(context));
    spc.*.nodes = @ptrCast(@alignCast(nodes));
    spc.*.padding = padding;
    spc.*.stride_in_bytes = if (stride_in_bytes != @as(c_int, 0)) stride_in_bytes else pw;
    spc.*.h_oversample = 1;
    spc.*.v_oversample = 1;
    spc.*.skip_missing = 0;
    stbrp_init_target(context, pw - padding, ph - padding, nodes, num_nodes);
    if (pixels != null) {
        _ = memset(@ptrCast(@alignCast(pixels)), 0, @bitCast(@as(c_long, pw * ph)));
    }
    return 1;
}
pub export fn stbtt_PackEnd(arg_spc: [*c]stbtt_pack_context) void {
    var spc = arg_spc;
    _ = &spc;
    _ = spc.*.user_allocator_context;
    free(spc.*.nodes);
    _ = spc.*.user_allocator_context;
    free(spc.*.pack_info);
}
pub export fn stbtt_PackFontRange(arg_spc: [*c]stbtt_pack_context, arg_fontdata: [*c]const u8, arg_font_index: c_int, arg_font_size: f32, arg_first_unicode_codepoint_in_range: c_int, arg_num_chars_in_range: c_int, arg_chardata_for_range: [*c]stbtt_packedchar) c_int {
    var spc = arg_spc;
    _ = &spc;
    var fontdata = arg_fontdata;
    _ = &fontdata;
    var font_index = arg_font_index;
    _ = &font_index;
    var font_size = arg_font_size;
    _ = &font_size;
    var first_unicode_codepoint_in_range = arg_first_unicode_codepoint_in_range;
    _ = &first_unicode_codepoint_in_range;
    var num_chars_in_range = arg_num_chars_in_range;
    _ = &num_chars_in_range;
    var chardata_for_range = arg_chardata_for_range;
    _ = &chardata_for_range;
    var range: stbtt_pack_range = undefined;
    _ = &range;
    range.first_unicode_codepoint_in_range = first_unicode_codepoint_in_range;
    range.array_of_unicode_codepoints = null;
    range.num_chars = num_chars_in_range;
    range.chardata_for_range = chardata_for_range;
    range.font_size = font_size;
    return stbtt_PackFontRanges(spc, fontdata, font_index, &range, 1);
}
pub const stbtt_pack_range = extern struct {
    font_size: f32 = 0,
    first_unicode_codepoint_in_range: c_int = 0,
    array_of_unicode_codepoints: [*c]c_int = null,
    num_chars: c_int = 0,
    chardata_for_range: [*c]stbtt_packedchar = null,
    h_oversample: u8 = 0,
    v_oversample: u8 = 0,
};
pub export fn stbtt_PackFontRanges(arg_spc: [*c]stbtt_pack_context, arg_fontdata: [*c]const u8, arg_font_index: c_int, arg_ranges: [*c]stbtt_pack_range, arg_num_ranges: c_int) c_int {
    var spc = arg_spc;
    _ = &spc;
    var fontdata = arg_fontdata;
    _ = &fontdata;
    var font_index = arg_font_index;
    _ = &font_index;
    var ranges = arg_ranges;
    _ = &ranges;
    var num_ranges = arg_num_ranges;
    _ = &num_ranges;
    var info: stbtt_fontinfo = undefined;
    _ = &info;
    var i: c_int = undefined;
    _ = &i;
    var j: c_int = undefined;
    _ = &j;
    var n: c_int = undefined;
    _ = &n;
    var return_value: c_int = 1;
    _ = &return_value;
    var rects: [*c]stbrp_rect = undefined;
    _ = &rects;
    {
        i = 0;
        while (i < num_ranges) : (i += 1) {
            j = 0;
            while (j < ranges[@bitCast(@as(isize, @intCast(i)))].num_chars) : (j += 1) {
                ranges[@bitCast(@as(isize, @intCast(i)))].chardata_for_range[@bitCast(@as(isize, @intCast(j)))].x0 = blk: {
                    const tmp = blk_1: {
                        const tmp_2 = blk_2: {
                            const tmp_3 = @as(c_ushort, 0);
                            ranges[@bitCast(@as(isize, @intCast(i)))].chardata_for_range[@bitCast(@as(isize, @intCast(j)))].y1 = tmp_3;
                            break :blk_2 tmp_3;
                        };
                        ranges[@bitCast(@as(isize, @intCast(i)))].chardata_for_range[@bitCast(@as(isize, @intCast(j)))].x1 = tmp_2;
                        break :blk_1 tmp_2;
                    };
                    ranges[@bitCast(@as(isize, @intCast(i)))].chardata_for_range[@bitCast(@as(isize, @intCast(j)))].y0 = tmp;
                    break :blk tmp;
                };
            }
        }
    }
    n = 0;
    {
        i = 0;
        while (i < num_ranges) : (i += 1) {
            n += ranges[@bitCast(@as(isize, @intCast(i)))].num_chars;
        }
    }
    rects = @ptrCast(@alignCast(blk: {
        _ = spc.*.user_allocator_context;
        break :blk malloc(@sizeOf(@TypeOf(rects.*)) *% @as(c_ulong, @bitCast(@as(c_long, n))));
    }));
    if (@as(?*anyopaque, @ptrCast(@alignCast(rects))) == @as(?*anyopaque, null)) return 0;
    info.userdata = spc.*.user_allocator_context;
    _ = stbtt_InitFont(&info, fontdata, stbtt_GetFontOffsetForIndex(fontdata, font_index));
    n = stbtt_PackFontRangesGatherRects(spc, &info, ranges, num_ranges, rects);
    stbtt_PackFontRangesPackRects(spc, rects, n);
    return_value = stbtt_PackFontRangesRenderIntoRects(spc, &info, ranges, num_ranges, rects);
    _ = spc.*.user_allocator_context;
    free(@ptrCast(@alignCast(rects)));
    return return_value;
}
pub export fn stbtt_PackSetOversampling(arg_spc: [*c]stbtt_pack_context, arg_h_oversample: c_uint, arg_v_oversample: c_uint) void {
    var spc = arg_spc;
    _ = &spc;
    var h_oversample = arg_h_oversample;
    _ = &h_oversample;
    var v_oversample = arg_v_oversample;
    _ = &v_oversample;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [80:0]u8 = "void stbtt_PackSetOversampling(stbtt_pack_context *, unsigned int, unsigned int)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    _ = @sizeOf(@TypeOf(if (h_oversample <= @as(c_uint, STBTT_MAX_OVERSAMPLE)) @as(c_int, 1) else @as(c_int, 0)));
    {
        if (h_oversample <= @as(c_uint, STBTT_MAX_OVERSAMPLE)) {} else {
            __assert_fail("h_oversample <= 8", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3997, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
        }
    }
    _ = @sizeOf(@TypeOf(if (v_oversample <= @as(c_uint, STBTT_MAX_OVERSAMPLE)) @as(c_int, 1) else @as(c_int, 0)));
    {
        if (v_oversample <= @as(c_uint, STBTT_MAX_OVERSAMPLE)) {} else {
            __assert_fail("v_oversample <= 8", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3998, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
        }
    }
    if (h_oversample <= @as(c_uint, STBTT_MAX_OVERSAMPLE)) {
        spc.*.h_oversample = h_oversample;
    }
    if (v_oversample <= @as(c_uint, STBTT_MAX_OVERSAMPLE)) {
        spc.*.v_oversample = v_oversample;
    }
}
pub export fn stbtt_PackSetSkipMissingCodepoints(arg_spc: [*c]stbtt_pack_context, arg_skip: c_int) void {
    var spc = arg_spc;
    _ = &spc;
    var skip = arg_skip;
    _ = &skip;
    spc.*.skip_missing = skip;
}
pub export fn stbtt_GetPackedQuad(arg_chardata: [*c]const stbtt_packedchar, arg_pw: c_int, arg_ph: c_int, arg_char_index: c_int, arg_xpos: [*c]f32, arg_ypos: [*c]f32, arg_q: [*c]stbtt_aligned_quad, arg_align_to_integer: c_int) void {
    var chardata = arg_chardata;
    _ = &chardata;
    var pw = arg_pw;
    _ = &pw;
    var ph = arg_ph;
    _ = &ph;
    var char_index = arg_char_index;
    _ = &char_index;
    var xpos = arg_xpos;
    _ = &xpos;
    var ypos = arg_ypos;
    _ = &ypos;
    var q = arg_q;
    _ = &q;
    var align_to_integer = arg_align_to_integer;
    _ = &align_to_integer;
    var ipw: f32 = @as(f32, 1.0) / @as(f32, @floatFromInt(pw));
    _ = &ipw;
    var iph: f32 = @as(f32, 1.0) / @as(f32, @floatFromInt(ph));
    _ = &iph;
    var b: [*c]const stbtt_packedchar = chardata + @as(usize, @bitCast(@as(isize, @intCast(char_index))));
    _ = &b;
    if (align_to_integer != 0) {
        var x: f32 = @floatFromInt(@as(c_int, @intFromFloat(floor(@floatCast((xpos.* + b.*.xoff) + @as(f32, 0.5))))));
        _ = &x;
        var y: f32 = @floatFromInt(@as(c_int, @intFromFloat(floor(@floatCast((ypos.* + b.*.yoff) + @as(f32, 0.5))))));
        _ = &y;
        q.*.x0 = x;
        q.*.y0 = y;
        q.*.x1 = (x + b.*.xoff2) - b.*.xoff;
        q.*.y1 = (y + b.*.yoff2) - b.*.yoff;
    } else {
        q.*.x0 = xpos.* + b.*.xoff;
        q.*.y0 = ypos.* + b.*.yoff;
        q.*.x1 = xpos.* + b.*.xoff2;
        q.*.y1 = ypos.* + b.*.yoff2;
    }
    q.*.s0 = @as(f32, @floatFromInt(@as(c_int, b.*.x0))) * ipw;
    q.*.t0 = @as(f32, @floatFromInt(@as(c_int, b.*.y0))) * iph;
    q.*.s1 = @as(f32, @floatFromInt(@as(c_int, b.*.x1))) * ipw;
    q.*.t1 = @as(f32, @floatFromInt(@as(c_int, b.*.y1))) * iph;
    xpos.* += b.*.xadvance;
}
pub export fn stbtt_PackFontRangesGatherRects(arg_spc: [*c]stbtt_pack_context, arg_info: [*c]const stbtt_fontinfo, arg_ranges: [*c]stbtt_pack_range, arg_num_ranges: c_int, arg_rects: [*c]stbrp_rect) c_int {
    var spc = arg_spc;
    _ = &spc;
    var info = arg_info;
    _ = &info;
    var ranges = arg_ranges;
    _ = &ranges;
    var num_ranges = arg_num_ranges;
    _ = &num_ranges;
    var rects = arg_rects;
    _ = &rects;
    var i: c_int = undefined;
    _ = &i;
    var j: c_int = undefined;
    _ = &j;
    var k: c_int = undefined;
    _ = &k;
    var missing_glyph_added: c_int = 0;
    _ = &missing_glyph_added;
    k = 0;
    {
        i = 0;
        while (i < num_ranges) : (i += 1) {
            var fh: f32 = ranges[@bitCast(@as(isize, @intCast(i)))].font_size;
            _ = &fh;
            var scale: f32 = if (fh > @as(f32, @floatFromInt(@as(c_int, 0)))) stbtt_ScaleForPixelHeight(info, fh) else stbtt_ScaleForMappingEmToPixels(info, -fh);
            _ = &scale;
            ranges[@bitCast(@as(isize, @intCast(i)))].h_oversample = @truncate(spc.*.h_oversample);
            ranges[@bitCast(@as(isize, @intCast(i)))].v_oversample = @truncate(spc.*.v_oversample);
            {
                j = 0;
                while (j < ranges[@bitCast(@as(isize, @intCast(i)))].num_chars) : (j += 1) {
                    var x0: c_int = undefined;
                    _ = &x0;
                    var y0_1: c_int = undefined;
                    _ = &y0_1;
                    var x1: c_int = undefined;
                    _ = &x1;
                    var y1_2: c_int = undefined;
                    _ = &y1_2;
                    var codepoint: c_int = if (@as(?*anyopaque, @ptrCast(@alignCast(ranges[@bitCast(@as(isize, @intCast(i)))].array_of_unicode_codepoints))) == @as(?*anyopaque, null)) ranges[@bitCast(@as(isize, @intCast(i)))].first_unicode_codepoint_in_range + j else ranges[@bitCast(@as(isize, @intCast(i)))].array_of_unicode_codepoints[@bitCast(@as(isize, @intCast(j)))];
                    _ = &codepoint;
                    var glyph: c_int = stbtt_FindGlyphIndex(info, codepoint);
                    _ = &glyph;
                    if ((glyph == @as(c_int, 0)) and ((spc.*.skip_missing != 0) or (missing_glyph_added != 0))) {
                        rects[@bitCast(@as(isize, @intCast(k)))].w = blk: {
                            const tmp = @as(c_int, 0);
                            rects[@bitCast(@as(isize, @intCast(k)))].h = tmp;
                            break :blk tmp;
                        };
                    } else {
                        stbtt_GetGlyphBitmapBoxSubpixel(info, glyph, scale * @as(f32, @floatFromInt(spc.*.h_oversample)), scale * @as(f32, @floatFromInt(spc.*.v_oversample)), @floatFromInt(@as(c_int, 0)), @floatFromInt(@as(c_int, 0)), &x0, &y0_1, &x1, &y1_2);
                        rects[@bitCast(@as(isize, @intCast(k)))].w = @bitCast(@as(c_uint, @truncate((@as(c_uint, @bitCast(@as(c_int, (x1 - x0) + spc.*.padding))) +% spc.*.h_oversample) -% @as(c_uint, 1))));
                        rects[@bitCast(@as(isize, @intCast(k)))].h = @bitCast(@as(c_uint, @truncate((@as(c_uint, @bitCast(@as(c_int, (y1_2 - y0_1) + spc.*.padding))) +% spc.*.v_oversample) -% @as(c_uint, 1))));
                        if (glyph == @as(c_int, 0)) {
                            missing_glyph_added = 1;
                        }
                    }
                    k += 1;
                }
            }
        }
    }
    return k;
}
pub export fn stbtt_PackFontRangesPackRects(arg_spc: [*c]stbtt_pack_context, arg_rects: [*c]stbrp_rect, arg_num_rects: c_int) void {
    var spc = arg_spc;
    _ = &spc;
    var rects = arg_rects;
    _ = &rects;
    var num_rects = arg_num_rects;
    _ = &num_rects;
    stbrp_pack_rects(@ptrCast(@alignCast(spc.*.pack_info)), rects, num_rects);
}
pub export fn stbtt_PackFontRangesRenderIntoRects(arg_spc: [*c]stbtt_pack_context, arg_info: [*c]const stbtt_fontinfo, arg_ranges: [*c]stbtt_pack_range, arg_num_ranges: c_int, arg_rects: [*c]stbrp_rect) c_int {
    var spc = arg_spc;
    _ = &spc;
    var info = arg_info;
    _ = &info;
    var ranges = arg_ranges;
    _ = &ranges;
    var num_ranges = arg_num_ranges;
    _ = &num_ranges;
    var rects = arg_rects;
    _ = &rects;
    var i: c_int = undefined;
    _ = &i;
    var j: c_int = undefined;
    _ = &j;
    var k: c_int = undefined;
    _ = &k;
    var missing_glyph: c_int = -@as(c_int, 1);
    _ = &missing_glyph;
    var return_value: c_int = 1;
    _ = &return_value;
    var old_h_over: c_int = @bitCast(@as(c_uint, @truncate(spc.*.h_oversample)));
    _ = &old_h_over;
    var old_v_over: c_int = @bitCast(@as(c_uint, @truncate(spc.*.v_oversample)));
    _ = &old_v_over;
    k = 0;
    {
        i = 0;
        while (i < num_ranges) : (i += 1) {
            var fh: f32 = ranges[@bitCast(@as(isize, @intCast(i)))].font_size;
            _ = &fh;
            var scale: f32 = if (fh > @as(f32, @floatFromInt(@as(c_int, 0)))) stbtt_ScaleForPixelHeight(info, fh) else stbtt_ScaleForMappingEmToPixels(info, -fh);
            _ = &scale;
            var recip_h: f32 = undefined;
            _ = &recip_h;
            var recip_v: f32 = undefined;
            _ = &recip_v;
            var sub_x: f32 = undefined;
            _ = &sub_x;
            var sub_y: f32 = undefined;
            _ = &sub_y;
            spc.*.h_oversample = ranges[@bitCast(@as(isize, @intCast(i)))].h_oversample;
            spc.*.v_oversample = ranges[@bitCast(@as(isize, @intCast(i)))].v_oversample;
            recip_h = @as(f32, 1.0) / @as(f32, @floatFromInt(spc.*.h_oversample));
            recip_v = @as(f32, 1.0) / @as(f32, @floatFromInt(spc.*.v_oversample));
            sub_x = stbtt__oversample_shift(@bitCast(@as(c_uint, @truncate(spc.*.h_oversample))));
            sub_y = stbtt__oversample_shift(@bitCast(@as(c_uint, @truncate(spc.*.v_oversample))));
            {
                j = 0;
                while (j < ranges[@bitCast(@as(isize, @intCast(i)))].num_chars) : (j += 1) {
                    var r: [*c]stbrp_rect = &rects[@bitCast(@as(isize, @intCast(k)))];
                    _ = &r;
                    if (((r.*.was_packed != 0) and (r.*.w != @as(c_int, 0))) and (r.*.h != @as(c_int, 0))) {
                        var bc: [*c]stbtt_packedchar = &ranges[@bitCast(@as(isize, @intCast(i)))].chardata_for_range[@bitCast(@as(isize, @intCast(j)))];
                        _ = &bc;
                        var advance: c_int = undefined;
                        _ = &advance;
                        var lsb: c_int = undefined;
                        _ = &lsb;
                        var x0: c_int = undefined;
                        _ = &x0;
                        var y0_1: c_int = undefined;
                        _ = &y0_1;
                        var x1: c_int = undefined;
                        _ = &x1;
                        var y1_2: c_int = undefined;
                        _ = &y1_2;
                        var codepoint: c_int = if (@as(?*anyopaque, @ptrCast(@alignCast(ranges[@bitCast(@as(isize, @intCast(i)))].array_of_unicode_codepoints))) == @as(?*anyopaque, null)) ranges[@bitCast(@as(isize, @intCast(i)))].first_unicode_codepoint_in_range + j else ranges[@bitCast(@as(isize, @intCast(i)))].array_of_unicode_codepoints[@bitCast(@as(isize, @intCast(j)))];
                        _ = &codepoint;
                        var glyph: c_int = stbtt_FindGlyphIndex(info, codepoint);
                        _ = &glyph;
                        var pad: stbrp_coord = spc.*.padding;
                        _ = &pad;
                        r.*.x += pad;
                        r.*.y += pad;
                        r.*.w -= pad;
                        r.*.h -= pad;
                        stbtt_GetGlyphHMetrics(info, glyph, &advance, &lsb);
                        stbtt_GetGlyphBitmapBox(info, glyph, scale * @as(f32, @floatFromInt(spc.*.h_oversample)), scale * @as(f32, @floatFromInt(spc.*.v_oversample)), &x0, &y0_1, &x1, &y1_2);
                        stbtt_MakeGlyphBitmapSubpixel(info, (spc.*.pixels + @as(usize, @bitCast(@as(isize, @intCast(r.*.x))))) + @as(usize, @bitCast(@as(isize, @intCast(r.*.y * spc.*.stride_in_bytes)))), @bitCast(@as(c_uint, @truncate((@as(c_uint, @bitCast(@as(c_int, r.*.w))) -% spc.*.h_oversample) +% @as(c_uint, 1)))), @bitCast(@as(c_uint, @truncate((@as(c_uint, @bitCast(@as(c_int, r.*.h))) -% spc.*.v_oversample) +% @as(c_uint, 1)))), spc.*.stride_in_bytes, scale * @as(f32, @floatFromInt(spc.*.h_oversample)), scale * @as(f32, @floatFromInt(spc.*.v_oversample)), @floatFromInt(@as(c_int, 0)), @floatFromInt(@as(c_int, 0)), glyph);
                        if (spc.*.h_oversample > @as(c_uint, 1)) {
                            stbtt__h_prefilter((spc.*.pixels + @as(usize, @bitCast(@as(isize, @intCast(r.*.x))))) + @as(usize, @bitCast(@as(isize, @intCast(r.*.y * spc.*.stride_in_bytes)))), r.*.w, r.*.h, spc.*.stride_in_bytes, spc.*.h_oversample);
                        }
                        if (spc.*.v_oversample > @as(c_uint, 1)) {
                            stbtt__v_prefilter((spc.*.pixels + @as(usize, @bitCast(@as(isize, @intCast(r.*.x))))) + @as(usize, @bitCast(@as(isize, @intCast(r.*.y * spc.*.stride_in_bytes)))), r.*.w, r.*.h, spc.*.stride_in_bytes, spc.*.v_oversample);
                        }
                        bc.*.x0 = @bitCast(@as(c_short, @as(stbtt_int16, @truncate(r.*.x))));
                        bc.*.y0 = @bitCast(@as(c_short, @as(stbtt_int16, @truncate(r.*.y))));
                        bc.*.x1 = @bitCast(@as(c_short, @as(stbtt_int16, @truncate(r.*.x + r.*.w))));
                        bc.*.y1 = @bitCast(@as(c_short, @as(stbtt_int16, @truncate(r.*.y + r.*.h))));
                        bc.*.xadvance = scale * @as(f32, @floatFromInt(advance));
                        bc.*.xoff = (@as(f32, @floatFromInt(x0)) * recip_h) + sub_x;
                        bc.*.yoff = (@as(f32, @floatFromInt(y0_1)) * recip_v) + sub_y;
                        bc.*.xoff2 = (@as(f32, @floatFromInt(x0 + r.*.w)) * recip_h) + sub_x;
                        bc.*.yoff2 = (@as(f32, @floatFromInt(y0_1 + r.*.h)) * recip_v) + sub_y;
                        if (glyph == @as(c_int, 0)) {
                            missing_glyph = j;
                        }
                    } else if (spc.*.skip_missing != 0) {
                        return_value = 0;
                    } else if ((((r.*.was_packed != 0) and (r.*.w == @as(c_int, 0))) and (r.*.h == @as(c_int, 0))) and (missing_glyph >= @as(c_int, 0))) {
                        ranges[@bitCast(@as(isize, @intCast(i)))].chardata_for_range[@bitCast(@as(isize, @intCast(j)))] = ranges[@bitCast(@as(isize, @intCast(i)))].chardata_for_range[@bitCast(@as(isize, @intCast(missing_glyph)))];
                    } else {
                        return_value = 0;
                    }
                    k += 1;
                }
            }
        }
    }
    spc.*.h_oversample = @bitCast(@as(c_int, old_h_over));
    spc.*.v_oversample = @bitCast(@as(c_int, old_v_over));
    return return_value;
}
pub export fn stbtt_GetNumberOfFonts(arg_data: [*c]const u8) c_int {
    var data = arg_data;
    _ = &data;
    return stbtt_GetNumberOfFonts_internal(@ptrCast(@alignCast(@constCast(data))));
}
pub export fn stbtt_GetFontOffsetForIndex(arg_data: [*c]const u8, arg_index_1: c_int) c_int {
    var data = arg_data;
    _ = &data;
    var index_1 = arg_index_1;
    _ = &index_1;
    return stbtt_GetFontOffsetForIndex_internal(@ptrCast(@alignCast(@constCast(data))), index_1);
}
pub export fn stbtt_InitFont(arg_info: [*c]stbtt_fontinfo, arg_data: [*c]const u8, arg_offset: c_int) c_int {
    var info = arg_info;
    _ = &info;
    var data = arg_data;
    _ = &data;
    var offset = arg_offset;
    _ = &offset;
    return stbtt_InitFont_internal(info, @ptrCast(@alignCast(@constCast(data))), offset);
}
pub export fn stbtt_FindGlyphIndex(arg_info: [*c]const stbtt_fontinfo, arg_unicode_codepoint: c_int) c_int {
    var info = arg_info;
    _ = &info;
    var unicode_codepoint = arg_unicode_codepoint;
    _ = &unicode_codepoint;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [47:0]u8 = "int stbtt_FindGlyphIndex(stbtt_fontinfo *, int)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    var data: [*c]stbtt_uint8 = info.*.data;
    _ = &data;
    var index_map: stbtt_uint32 = @bitCast(@as(c_int, info.*.index_map));
    _ = &index_map;
    var format: stbtt_uint16 = ttUSHORT((data + index_map) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 0))))));
    _ = &format;
    if (@as(c_int, format) == @as(c_int, 0)) {
        var bytes: stbtt_int32 = ttUSHORT((data + index_map) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))));
        _ = &bytes;
        if (unicode_codepoint < (bytes - @as(c_int, 6))) return (((data + index_map) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 6)))))) + @as(usize, @bitCast(@as(isize, @intCast(unicode_codepoint))))).*;
        return 0;
    } else if (@as(c_int, format) == @as(c_int, 6)) {
        var first: stbtt_uint32 = ttUSHORT((data + index_map) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 6))))));
        _ = &first;
        var count: stbtt_uint32 = ttUSHORT((data + index_map) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 8))))));
        _ = &count;
        if ((@as(stbtt_uint32, @bitCast(@as(c_int, unicode_codepoint))) >= first) and (@as(stbtt_uint32, @bitCast(@as(c_int, unicode_codepoint))) < (first +% count))) return ttUSHORT(((data + index_map) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 10)))))) + ((@as(stbtt_uint32, @bitCast(@as(c_int, unicode_codepoint))) -% first) *% @as(stbtt_uint32, 2)));
        return 0;
    } else if (@as(c_int, format) == @as(c_int, 2)) {
        _ = @sizeOf(@TypeOf(if (@as(c_int, 0) != 0) @as(c_int, 1) else @as(c_int, 0)));
        {
            if (false) {} else {
                __assert_fail("0", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 1514, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
            }
        }
        return 0;
    } else if (@as(c_int, format) == @as(c_int, 4)) {
        var segcount: stbtt_uint16 = @bitCast(@as(c_short, @truncate(@as(c_int, ttUSHORT((data + index_map) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 6))))))) >> @intCast(@as(c_int, 1)))));
        _ = &segcount;
        var searchRange: stbtt_uint16 = @bitCast(@as(c_short, @truncate(@as(c_int, ttUSHORT((data + index_map) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 8))))))) >> @intCast(@as(c_int, 1)))));
        _ = &searchRange;
        var entrySelector: stbtt_uint16 = ttUSHORT((data + index_map) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 10))))));
        _ = &entrySelector;
        var rangeShift: stbtt_uint16 = @bitCast(@as(c_short, @truncate(@as(c_int, ttUSHORT((data + index_map) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 12))))))) >> @intCast(@as(c_int, 1)))));
        _ = &rangeShift;
        var endCount: stbtt_uint32 = index_map +% @as(stbtt_uint32, 14);
        _ = &endCount;
        var search: stbtt_uint32 = endCount;
        _ = &search;
        if (unicode_codepoint > @as(c_int, 65535)) return 0;
        if (unicode_codepoint >= @as(c_int, ttUSHORT((data + search) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, rangeShift) * @as(c_int, 2)))))))) {
            search +%= @bitCast(@as(c_int, @as(c_int, rangeShift) * @as(c_int, 2)));
        }
        search -%= 2;
        while (@as(c_int, entrySelector) != 0) {
            var end: stbtt_uint16 = undefined;
            _ = &end;
            {
                const ref = &searchRange;
                ref.* = @bitCast(@as(c_short, @truncate(@as(c_int, ref.*) >> @intCast(@as(c_int, 1)))));
            }
            end = ttUSHORT((data + search) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, searchRange) * @as(c_int, 2))))));
            if (unicode_codepoint > @as(c_int, end)) {
                search +%= @bitCast(@as(c_int, @as(c_int, searchRange) * @as(c_int, 2)));
            }
            entrySelector -= 1;
        }
        search +%= 2;
        {
            var offset: stbtt_uint16 = undefined;
            _ = &offset;
            var start: stbtt_uint16 = undefined;
            _ = &start;
            var last: stbtt_uint16 = undefined;
            _ = &last;
            var item: stbtt_uint16 = @truncate((search -% endCount) >> @intCast(@as(stbtt_uint32, 1)));
            _ = &item;
            start = ttUSHORT(((((data + index_map) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 14)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, segcount) * @as(c_int, 2)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2) * @as(c_int, item))))));
            last = ttUSHORT((data + endCount) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2) * @as(c_int, item))))));
            if ((unicode_codepoint < @as(c_int, start)) or (unicode_codepoint > @as(c_int, last))) return 0;
            offset = ttUSHORT(((((data + index_map) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 14)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, segcount) * @as(c_int, 6)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2) * @as(c_int, item))))));
            if (@as(c_int, offset) == @as(c_int, 0)) return @as(stbtt_uint16, @bitCast(@as(c_short, @truncate(unicode_codepoint + @as(c_int, ttSHORT(((((data + index_map) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 14)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, segcount) * @as(c_int, 4)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2) * @as(c_int, item)))))))))));
            return ttUSHORT(((((((data + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, offset)))))) + @as(usize, @bitCast(@as(isize, @intCast((unicode_codepoint - @as(c_int, start)) * @as(c_int, 2)))))) + index_map) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 14)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, segcount) * @as(c_int, 6)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2) * @as(c_int, item))))));
        }
    } else if ((@as(c_int, format) == @as(c_int, 12)) or (@as(c_int, format) == @as(c_int, 13))) {
        var ngroups: stbtt_uint32 = ttULONG((data + index_map) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 12))))));
        _ = &ngroups;
        var low: stbtt_int32 = undefined;
        _ = &low;
        var high: stbtt_int32 = undefined;
        _ = &high;
        low = 0;
        high = @bitCast(@as(c_uint, @truncate(ngroups)));
        while (low < high) {
            var mid: stbtt_int32 = low + ((high - low) >> @intCast(@as(c_int, 1)));
            _ = &mid;
            var start_char: stbtt_uint32 = ttULONG(((data + index_map) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 16)))))) + @as(usize, @bitCast(@as(isize, @intCast(mid * @as(c_int, 12))))));
            _ = &start_char;
            var end_char: stbtt_uint32 = ttULONG((((data + index_map) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 16)))))) + @as(usize, @bitCast(@as(isize, @intCast(mid * @as(c_int, 12)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4))))));
            _ = &end_char;
            if (@as(stbtt_uint32, @bitCast(@as(c_int, unicode_codepoint))) < start_char) {
                high = mid;
            } else if (@as(stbtt_uint32, @bitCast(@as(c_int, unicode_codepoint))) > end_char) {
                low = mid + @as(c_int, 1);
            } else {
                var start_glyph: stbtt_uint32 = ttULONG((((data + index_map) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 16)))))) + @as(usize, @bitCast(@as(isize, @intCast(mid * @as(c_int, 12)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 8))))));
                _ = &start_glyph;
                if (@as(c_int, format) == @as(c_int, 12)) return @bitCast(@as(c_uint, @truncate((start_glyph +% @as(stbtt_uint32, @bitCast(@as(c_int, unicode_codepoint)))) -% start_char))) else return @bitCast(@as(c_uint, @truncate(start_glyph)));
            }
        }
        return 0;
    }
    _ = @sizeOf(@TypeOf(if (@as(c_int, 0) != 0) @as(c_int, 1) else @as(c_int, 0)));
    {
        if (false) {} else {
            __assert_fail("0", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 1585, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
        }
    }
    return 0;
}
pub export fn stbtt_ScaleForPixelHeight(arg_info: [*c]const stbtt_fontinfo, arg_height: f32) f32 {
    var info = arg_info;
    _ = &info;
    var height = arg_height;
    _ = &height;
    var fheight: c_int = @as(c_int, ttSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.hhea))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4))))))) - @as(c_int, ttSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.hhea))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 6)))))));
    _ = &fheight;
    return height / @as(f32, @floatFromInt(fheight));
}
pub export fn stbtt_ScaleForMappingEmToPixels(arg_info: [*c]const stbtt_fontinfo, arg_pixels: f32) f32 {
    var info = arg_info;
    _ = &info;
    var pixels = arg_pixels;
    _ = &pixels;
    var unitsPerEm: c_int = ttUSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.head))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 18))))));
    _ = &unitsPerEm;
    return pixels / @as(f32, @floatFromInt(unitsPerEm));
}
pub export fn stbtt_GetFontVMetrics(arg_info: [*c]const stbtt_fontinfo, arg_ascent: [*c]c_int, arg_descent: [*c]c_int, arg_lineGap: [*c]c_int) void {
    var info = arg_info;
    _ = &info;
    var ascent = arg_ascent;
    _ = &ascent;
    var descent = arg_descent;
    _ = &descent;
    var lineGap = arg_lineGap;
    _ = &lineGap;
    if (ascent != null) {
        ascent.* = ttSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.hhea))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4))))));
    }
    if (descent != null) {
        descent.* = ttSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.hhea))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 6))))));
    }
    if (lineGap != null) {
        lineGap.* = ttSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.hhea))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 8))))));
    }
}
pub export fn stbtt_GetFontVMetricsOS2(arg_info: [*c]const stbtt_fontinfo, arg_typoAscent: [*c]c_int, arg_typoDescent: [*c]c_int, arg_typoLineGap: [*c]c_int) c_int {
    var info = arg_info;
    _ = &info;
    var typoAscent = arg_typoAscent;
    _ = &typoAscent;
    var typoDescent = arg_typoDescent;
    _ = &typoDescent;
    var typoLineGap = arg_typoLineGap;
    _ = &typoLineGap;
    var tab: c_int = @bitCast(@as(c_uint, @truncate(stbtt__find_table(info.*.data, @bitCast(@as(c_int, info.*.fontstart)), "OS/2"))));
    _ = &tab;
    if (!(tab != 0)) return 0;
    if (typoAscent != null) {
        typoAscent.* = ttSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(tab))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 68))))));
    }
    if (typoDescent != null) {
        typoDescent.* = ttSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(tab))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 70))))));
    }
    if (typoLineGap != null) {
        typoLineGap.* = ttSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(tab))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 72))))));
    }
    return 1;
}
pub export fn stbtt_GetFontBoundingBox(arg_info: [*c]const stbtt_fontinfo, arg_x0: [*c]c_int, arg_y0_1: [*c]c_int, arg_x1: [*c]c_int, arg_y1_2: [*c]c_int) void {
    var info = arg_info;
    _ = &info;
    var x0 = arg_x0;
    _ = &x0;
    var y0_1 = arg_y0_1;
    _ = &y0_1;
    var x1 = arg_x1;
    _ = &x1;
    var y1_2 = arg_y1_2;
    _ = &y1_2;
    x0.* = ttSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.head))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 36))))));
    y0_1.* = ttSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.head))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 38))))));
    x1.* = ttSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.head))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 40))))));
    y1_2.* = ttSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.head))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 42))))));
}
pub export fn stbtt_GetCodepointHMetrics(arg_info: [*c]const stbtt_fontinfo, arg_codepoint: c_int, arg_advanceWidth: [*c]c_int, arg_leftSideBearing: [*c]c_int) void {
    var info = arg_info;
    _ = &info;
    var codepoint = arg_codepoint;
    _ = &codepoint;
    var advanceWidth = arg_advanceWidth;
    _ = &advanceWidth;
    var leftSideBearing = arg_leftSideBearing;
    _ = &leftSideBearing;
    stbtt_GetGlyphHMetrics(info, stbtt_FindGlyphIndex(info, codepoint), advanceWidth, leftSideBearing);
}
pub export fn stbtt_GetCodepointKernAdvance(arg_info: [*c]const stbtt_fontinfo, arg_ch1: c_int, arg_ch2: c_int) c_int {
    var info = arg_info;
    _ = &info;
    var ch1 = arg_ch1;
    _ = &ch1;
    var ch2 = arg_ch2;
    _ = &ch2;
    if (!(info.*.kern != 0) and !(info.*.gpos != 0)) return 0;
    return stbtt_GetGlyphKernAdvance(info, stbtt_FindGlyphIndex(info, ch1), stbtt_FindGlyphIndex(info, ch2));
}
pub export fn stbtt_GetCodepointBox(arg_info: [*c]const stbtt_fontinfo, arg_codepoint: c_int, arg_x0: [*c]c_int, arg_y0_1: [*c]c_int, arg_x1: [*c]c_int, arg_y1_2: [*c]c_int) c_int {
    var info = arg_info;
    _ = &info;
    var codepoint = arg_codepoint;
    _ = &codepoint;
    var x0 = arg_x0;
    _ = &x0;
    var y0_1 = arg_y0_1;
    _ = &y0_1;
    var x1 = arg_x1;
    _ = &x1;
    var y1_2 = arg_y1_2;
    _ = &y1_2;
    return stbtt_GetGlyphBox(info, stbtt_FindGlyphIndex(info, codepoint), x0, y0_1, x1, y1_2);
}
pub export fn stbtt_GetGlyphHMetrics(arg_info: [*c]const stbtt_fontinfo, arg_glyph_index: c_int, arg_advanceWidth: [*c]c_int, arg_leftSideBearing: [*c]c_int) void {
    var info = arg_info;
    _ = &info;
    var glyph_index = arg_glyph_index;
    _ = &glyph_index;
    var advanceWidth = arg_advanceWidth;
    _ = &advanceWidth;
    var leftSideBearing = arg_leftSideBearing;
    _ = &leftSideBearing;
    var numOfLongHorMetrics: stbtt_uint16 = ttUSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.hhea))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 34))))));
    _ = &numOfLongHorMetrics;
    if (glyph_index < @as(c_int, numOfLongHorMetrics)) {
        if (advanceWidth != null) {
            advanceWidth.* = ttSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.hmtx))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4) * glyph_index)))));
        }
        if (leftSideBearing != null) {
            leftSideBearing.* = ttSHORT(((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.hmtx))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4) * glyph_index))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))));
        }
    } else {
        if (advanceWidth != null) {
            advanceWidth.* = ttSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.hmtx))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4) * (@as(c_int, numOfLongHorMetrics) - @as(c_int, 1)))))));
        }
        if (leftSideBearing != null) {
            leftSideBearing.* = ttSHORT(((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.hmtx))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4) * @as(c_int, numOfLongHorMetrics)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2) * (glyph_index - @as(c_int, numOfLongHorMetrics)))))));
        }
    }
}
pub export fn stbtt_GetGlyphKernAdvance(arg_info: [*c]const stbtt_fontinfo, arg_g1: c_int, arg_g2: c_int) c_int {
    var info = arg_info;
    _ = &info;
    var g1 = arg_g1;
    _ = &g1;
    var g2 = arg_g2;
    _ = &g2;
    var xAdvance: c_int = 0;
    _ = &xAdvance;
    if (info.*.gpos != 0) {
        xAdvance += stbtt__GetGlyphGPOSInfoAdvance(info, g1, g2);
    } else if (info.*.kern != 0) {
        xAdvance += stbtt__GetGlyphKernInfoAdvance(info, g1, g2);
    }
    return xAdvance;
}
pub export fn stbtt_GetGlyphBox(arg_info: [*c]const stbtt_fontinfo, arg_glyph_index: c_int, arg_x0: [*c]c_int, arg_y0_1: [*c]c_int, arg_x1: [*c]c_int, arg_y1_2: [*c]c_int) c_int {
    var info = arg_info;
    _ = &info;
    var glyph_index = arg_glyph_index;
    _ = &glyph_index;
    var x0 = arg_x0;
    _ = &x0;
    var y0_1 = arg_y0_1;
    _ = &y0_1;
    var x1 = arg_x1;
    _ = &x1;
    var y1_2 = arg_y1_2;
    _ = &y1_2;
    if (info.*.cff.size != 0) {
        _ = stbtt__GetGlyphInfoT2(info, glyph_index, x0, y0_1, x1, y1_2);
    } else {
        var g: c_int = stbtt__GetGlyfOffset(info, glyph_index);
        _ = &g;
        if (g < @as(c_int, 0)) return 0;
        if (x0 != null) {
            x0.* = ttSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(g))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))));
        }
        if (y0_1 != null) {
            y0_1.* = ttSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(g))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4))))));
        }
        if (x1 != null) {
            x1.* = ttSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(g))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 6))))));
        }
        if (y1_2 != null) {
            y1_2.* = ttSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(g))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 8))))));
        }
    }
    return 1;
}
pub const struct_stbtt_kerningentry = extern struct {
    glyph1: c_int = 0,
    glyph2: c_int = 0,
    advance: c_int = 0,
};
pub const stbtt_kerningentry = struct_stbtt_kerningentry;
pub export fn stbtt_GetKerningTableLength(arg_info: [*c]const stbtt_fontinfo) c_int {
    var info = arg_info;
    _ = &info;
    var data: [*c]stbtt_uint8 = info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.kern))));
    _ = &data;
    if (!(info.*.kern != 0)) return 0;
    if (@as(c_int, ttUSHORT(data + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))))) < @as(c_int, 1)) return 0;
    if (@as(c_int, ttUSHORT(data + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 8))))))) != @as(c_int, 1)) return 0;
    return ttUSHORT(data + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 10))))));
}
pub export fn stbtt_GetKerningTable(arg_info: [*c]const stbtt_fontinfo, arg_table: [*c]stbtt_kerningentry, arg_table_length: c_int) c_int {
    var info = arg_info;
    _ = &info;
    var table = arg_table;
    _ = &table;
    var table_length = arg_table_length;
    _ = &table_length;
    var data: [*c]stbtt_uint8 = info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.kern))));
    _ = &data;
    var k: c_int = undefined;
    _ = &k;
    var length: c_int = undefined;
    _ = &length;
    if (!(info.*.kern != 0)) return 0;
    if (@as(c_int, ttUSHORT(data + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))))) < @as(c_int, 1)) return 0;
    if (@as(c_int, ttUSHORT(data + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 8))))))) != @as(c_int, 1)) return 0;
    length = ttUSHORT(data + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 10))))));
    if (table_length < length) {
        length = table_length;
    }
    {
        k = 0;
        while (k < length) : (k += 1) {
            table[@bitCast(@as(isize, @intCast(k)))].glyph1 = ttUSHORT((data + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 18)))))) + @as(usize, @bitCast(@as(isize, @intCast(k * @as(c_int, 6))))));
            table[@bitCast(@as(isize, @intCast(k)))].glyph2 = ttUSHORT((data + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 20)))))) + @as(usize, @bitCast(@as(isize, @intCast(k * @as(c_int, 6))))));
            table[@bitCast(@as(isize, @intCast(k)))].advance = ttSHORT((data + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 22)))))) + @as(usize, @bitCast(@as(isize, @intCast(k * @as(c_int, 6))))));
        }
    }
    return length;
}
pub const STBTT_vmove: c_int = 1;
pub const STBTT_vline: c_int = 2;
pub const STBTT_vcurve: c_int = 3;
pub const STBTT_vcubic: c_int = 4;
const enum_unnamed_4 = c_uint;
pub const stbtt_vertex = extern struct {
    x: c_short = 0,
    y: c_short = 0,
    cx: c_short = 0,
    cy: c_short = 0,
    cx1: c_short = 0,
    cy1: c_short = 0,
    type: u8 = 0,
    padding: u8 = 0,
    pub const stbtt_setvertex = __root.stbtt_setvertex;
    pub const stbtt__close_shape = __root.stbtt__close_shape;
    pub const setvertex = __root.stbtt_setvertex;
    pub const shape = __root.stbtt__close_shape;
};
pub export fn stbtt_IsGlyphEmpty(arg_info: [*c]const stbtt_fontinfo, arg_glyph_index: c_int) c_int {
    var info = arg_info;
    _ = &info;
    var glyph_index = arg_glyph_index;
    _ = &glyph_index;
    var numberOfContours: stbtt_int16 = undefined;
    _ = &numberOfContours;
    var g: c_int = undefined;
    _ = &g;
    if (info.*.cff.size != 0) return @intFromBool(stbtt__GetGlyphInfoT2(info, glyph_index, null, null, null, null) == @as(c_int, 0));
    g = stbtt__GetGlyfOffset(info, glyph_index);
    if (g < @as(c_int, 0)) return 1;
    numberOfContours = ttSHORT(info.*.data + @as(usize, @bitCast(@as(isize, @intCast(g)))));
    return @intFromBool(@as(c_int, numberOfContours) == @as(c_int, 0));
}
pub export fn stbtt_GetCodepointShape(arg_info: [*c]const stbtt_fontinfo, arg_unicode_codepoint: c_int, arg_vertices: [*c][*c]stbtt_vertex) c_int {
    var info = arg_info;
    _ = &info;
    var unicode_codepoint = arg_unicode_codepoint;
    _ = &unicode_codepoint;
    var vertices = arg_vertices;
    _ = &vertices;
    return stbtt_GetGlyphShape(info, stbtt_FindGlyphIndex(info, unicode_codepoint), vertices);
}
pub export fn stbtt_GetGlyphShape(arg_info: [*c]const stbtt_fontinfo, arg_glyph_index: c_int, arg_pvertices: [*c][*c]stbtt_vertex) c_int {
    var info = arg_info;
    _ = &info;
    var glyph_index = arg_glyph_index;
    _ = &glyph_index;
    var pvertices = arg_pvertices;
    _ = &pvertices;
    if (!(info.*.cff.size != 0)) return stbtt__GetGlyphShapeTT(info, glyph_index, pvertices) else return stbtt__GetGlyphShapeT2(info, glyph_index, pvertices);
}
pub export fn stbtt_FreeShape(arg_info: [*c]const stbtt_fontinfo, arg_v: [*c]stbtt_vertex) void {
    var info = arg_info;
    _ = &info;
    var v = arg_v;
    _ = &v;
    _ = info.*.userdata;
    free(@ptrCast(@alignCast(v)));
}
pub export fn stbtt_FindSVGDoc(arg_info: [*c]const stbtt_fontinfo, arg_gl: c_int) [*c]stbtt_uint8 {
    var info = arg_info;
    _ = &info;
    var gl = arg_gl;
    _ = &gl;
    var i: c_int = undefined;
    _ = &i;
    var data: [*c]stbtt_uint8 = info.*.data;
    _ = &data;
    var svg_doc_list: [*c]stbtt_uint8 = data + @as(usize, @bitCast(@as(isize, @intCast(stbtt__get_svg(@ptrCast(@alignCast(@constCast(info))))))));
    _ = &svg_doc_list;
    var numEntries: c_int = ttUSHORT(svg_doc_list);
    _ = &numEntries;
    var svg_docs: [*c]stbtt_uint8 = svg_doc_list + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2)))));
    _ = &svg_docs;
    {
        i = 0;
        while (i < numEntries) : (i += 1) {
            var svg_doc: [*c]stbtt_uint8 = svg_docs + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 12) * i))));
            _ = &svg_doc;
            if ((gl >= @as(c_int, ttUSHORT(svg_doc))) and (gl <= @as(c_int, ttUSHORT(svg_doc + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))))))) return svg_doc;
        }
    }
    return null;
}
pub export fn stbtt_GetCodepointSVG(arg_info: [*c]const stbtt_fontinfo, arg_unicode_codepoint: c_int, arg_svg: [*c][*c]const u8) c_int {
    var info = arg_info;
    _ = &info;
    var unicode_codepoint = arg_unicode_codepoint;
    _ = &unicode_codepoint;
    var svg = arg_svg;
    _ = &svg;
    return stbtt_GetGlyphSVG(info, stbtt_FindGlyphIndex(info, unicode_codepoint), svg);
}
pub export fn stbtt_GetGlyphSVG(arg_info: [*c]const stbtt_fontinfo, arg_gl: c_int, arg_svg: [*c][*c]const u8) c_int {
    var info = arg_info;
    _ = &info;
    var gl = arg_gl;
    _ = &gl;
    var svg = arg_svg;
    _ = &svg;
    var data: [*c]stbtt_uint8 = info.*.data;
    _ = &data;
    var svg_doc: [*c]stbtt_uint8 = undefined;
    _ = &svg_doc;
    if (info.*.svg == @as(c_int, 0)) return 0;
    svg_doc = stbtt_FindSVGDoc(info, gl);
    if (@as(?*anyopaque, @ptrCast(@alignCast(svg_doc))) != @as(?*anyopaque, null)) {
        svg.* = (@as([*c]u8, @ptrCast(@alignCast(data))) + @as(usize, @bitCast(@as(isize, @intCast(info.*.svg))))) + ttULONG(svg_doc + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4))))));
        return @bitCast(@as(c_uint, @truncate(ttULONG(svg_doc + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 8)))))))));
    } else {
        return 0;
    }
}
pub export fn stbtt_FreeBitmap(arg_bitmap: [*c]u8, arg_userdata: ?*anyopaque) void {
    var bitmap = arg_bitmap;
    _ = &bitmap;
    var userdata = arg_userdata;
    _ = &userdata;
    _ = &userdata;
    free(@ptrCast(@alignCast(bitmap)));
}
pub export fn stbtt_GetCodepointBitmap(arg_info: [*c]const stbtt_fontinfo, arg_scale_x: f32, arg_scale_y: f32, arg_codepoint: c_int, arg_width: [*c]c_int, arg_height: [*c]c_int, arg_xoff: [*c]c_int, arg_yoff: [*c]c_int) [*c]u8 {
    var info = arg_info;
    _ = &info;
    var scale_x = arg_scale_x;
    _ = &scale_x;
    var scale_y = arg_scale_y;
    _ = &scale_y;
    var codepoint = arg_codepoint;
    _ = &codepoint;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    var xoff = arg_xoff;
    _ = &xoff;
    var yoff = arg_yoff;
    _ = &yoff;
    return stbtt_GetCodepointBitmapSubpixel(info, scale_x, scale_y, 0.0, 0.0, codepoint, width, height, xoff, yoff);
}
pub export fn stbtt_GetCodepointBitmapSubpixel(arg_info: [*c]const stbtt_fontinfo, arg_scale_x: f32, arg_scale_y: f32, arg_shift_x: f32, arg_shift_y: f32, arg_codepoint: c_int, arg_width: [*c]c_int, arg_height: [*c]c_int, arg_xoff: [*c]c_int, arg_yoff: [*c]c_int) [*c]u8 {
    var info = arg_info;
    _ = &info;
    var scale_x = arg_scale_x;
    _ = &scale_x;
    var scale_y = arg_scale_y;
    _ = &scale_y;
    var shift_x = arg_shift_x;
    _ = &shift_x;
    var shift_y = arg_shift_y;
    _ = &shift_y;
    var codepoint = arg_codepoint;
    _ = &codepoint;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    var xoff = arg_xoff;
    _ = &xoff;
    var yoff = arg_yoff;
    _ = &yoff;
    return stbtt_GetGlyphBitmapSubpixel(info, scale_x, scale_y, shift_x, shift_y, stbtt_FindGlyphIndex(info, codepoint), width, height, xoff, yoff);
}
pub export fn stbtt_MakeCodepointBitmap(arg_info: [*c]const stbtt_fontinfo, arg_output: [*c]u8, arg_out_w: c_int, arg_out_h: c_int, arg_out_stride: c_int, arg_scale_x: f32, arg_scale_y: f32, arg_codepoint: c_int) void {
    var info = arg_info;
    _ = &info;
    var output = arg_output;
    _ = &output;
    var out_w = arg_out_w;
    _ = &out_w;
    var out_h = arg_out_h;
    _ = &out_h;
    var out_stride = arg_out_stride;
    _ = &out_stride;
    var scale_x = arg_scale_x;
    _ = &scale_x;
    var scale_y = arg_scale_y;
    _ = &scale_y;
    var codepoint = arg_codepoint;
    _ = &codepoint;
    stbtt_MakeCodepointBitmapSubpixel(info, output, out_w, out_h, out_stride, scale_x, scale_y, 0.0, 0.0, codepoint);
}
pub export fn stbtt_MakeCodepointBitmapSubpixel(arg_info: [*c]const stbtt_fontinfo, arg_output: [*c]u8, arg_out_w: c_int, arg_out_h: c_int, arg_out_stride: c_int, arg_scale_x: f32, arg_scale_y: f32, arg_shift_x: f32, arg_shift_y: f32, arg_codepoint: c_int) void {
    var info = arg_info;
    _ = &info;
    var output = arg_output;
    _ = &output;
    var out_w = arg_out_w;
    _ = &out_w;
    var out_h = arg_out_h;
    _ = &out_h;
    var out_stride = arg_out_stride;
    _ = &out_stride;
    var scale_x = arg_scale_x;
    _ = &scale_x;
    var scale_y = arg_scale_y;
    _ = &scale_y;
    var shift_x = arg_shift_x;
    _ = &shift_x;
    var shift_y = arg_shift_y;
    _ = &shift_y;
    var codepoint = arg_codepoint;
    _ = &codepoint;
    stbtt_MakeGlyphBitmapSubpixel(info, output, out_w, out_h, out_stride, scale_x, scale_y, shift_x, shift_y, stbtt_FindGlyphIndex(info, codepoint));
}
pub export fn stbtt_MakeCodepointBitmapSubpixelPrefilter(arg_info: [*c]const stbtt_fontinfo, arg_output: [*c]u8, arg_out_w: c_int, arg_out_h: c_int, arg_out_stride: c_int, arg_scale_x: f32, arg_scale_y: f32, arg_shift_x: f32, arg_shift_y: f32, arg_oversample_x: c_int, arg_oversample_y: c_int, arg_sub_x: [*c]f32, arg_sub_y: [*c]f32, arg_codepoint: c_int) void {
    var info = arg_info;
    _ = &info;
    var output = arg_output;
    _ = &output;
    var out_w = arg_out_w;
    _ = &out_w;
    var out_h = arg_out_h;
    _ = &out_h;
    var out_stride = arg_out_stride;
    _ = &out_stride;
    var scale_x = arg_scale_x;
    _ = &scale_x;
    var scale_y = arg_scale_y;
    _ = &scale_y;
    var shift_x = arg_shift_x;
    _ = &shift_x;
    var shift_y = arg_shift_y;
    _ = &shift_y;
    var oversample_x = arg_oversample_x;
    _ = &oversample_x;
    var oversample_y = arg_oversample_y;
    _ = &oversample_y;
    var sub_x = arg_sub_x;
    _ = &sub_x;
    var sub_y = arg_sub_y;
    _ = &sub_y;
    var codepoint = arg_codepoint;
    _ = &codepoint;
    stbtt_MakeGlyphBitmapSubpixelPrefilter(info, output, out_w, out_h, out_stride, scale_x, scale_y, shift_x, shift_y, oversample_x, oversample_y, sub_x, sub_y, stbtt_FindGlyphIndex(info, codepoint));
}
pub export fn stbtt_GetCodepointBitmapBox(arg_font: [*c]const stbtt_fontinfo, arg_codepoint: c_int, arg_scale_x: f32, arg_scale_y: f32, arg_ix0: [*c]c_int, arg_iy0: [*c]c_int, arg_ix1: [*c]c_int, arg_iy1: [*c]c_int) void {
    var font = arg_font;
    _ = &font;
    var codepoint = arg_codepoint;
    _ = &codepoint;
    var scale_x = arg_scale_x;
    _ = &scale_x;
    var scale_y = arg_scale_y;
    _ = &scale_y;
    var ix0 = arg_ix0;
    _ = &ix0;
    var iy0 = arg_iy0;
    _ = &iy0;
    var ix1 = arg_ix1;
    _ = &ix1;
    var iy1 = arg_iy1;
    _ = &iy1;
    stbtt_GetCodepointBitmapBoxSubpixel(font, codepoint, scale_x, scale_y, 0.0, 0.0, ix0, iy0, ix1, iy1);
}
pub export fn stbtt_GetCodepointBitmapBoxSubpixel(arg_font: [*c]const stbtt_fontinfo, arg_codepoint: c_int, arg_scale_x: f32, arg_scale_y: f32, arg_shift_x: f32, arg_shift_y: f32, arg_ix0: [*c]c_int, arg_iy0: [*c]c_int, arg_ix1: [*c]c_int, arg_iy1: [*c]c_int) void {
    var font = arg_font;
    _ = &font;
    var codepoint = arg_codepoint;
    _ = &codepoint;
    var scale_x = arg_scale_x;
    _ = &scale_x;
    var scale_y = arg_scale_y;
    _ = &scale_y;
    var shift_x = arg_shift_x;
    _ = &shift_x;
    var shift_y = arg_shift_y;
    _ = &shift_y;
    var ix0 = arg_ix0;
    _ = &ix0;
    var iy0 = arg_iy0;
    _ = &iy0;
    var ix1 = arg_ix1;
    _ = &ix1;
    var iy1 = arg_iy1;
    _ = &iy1;
    stbtt_GetGlyphBitmapBoxSubpixel(font, stbtt_FindGlyphIndex(font, codepoint), scale_x, scale_y, shift_x, shift_y, ix0, iy0, ix1, iy1);
}
pub export fn stbtt_GetGlyphBitmap(arg_info: [*c]const stbtt_fontinfo, arg_scale_x: f32, arg_scale_y: f32, arg_glyph: c_int, arg_width: [*c]c_int, arg_height: [*c]c_int, arg_xoff: [*c]c_int, arg_yoff: [*c]c_int) [*c]u8 {
    var info = arg_info;
    _ = &info;
    var scale_x = arg_scale_x;
    _ = &scale_x;
    var scale_y = arg_scale_y;
    _ = &scale_y;
    var glyph = arg_glyph;
    _ = &glyph;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    var xoff = arg_xoff;
    _ = &xoff;
    var yoff = arg_yoff;
    _ = &yoff;
    return stbtt_GetGlyphBitmapSubpixel(info, scale_x, scale_y, 0.0, 0.0, glyph, width, height, xoff, yoff);
}
pub export fn stbtt_GetGlyphBitmapSubpixel(arg_info: [*c]const stbtt_fontinfo, arg_scale_x: f32, arg_scale_y: f32, arg_shift_x: f32, arg_shift_y: f32, arg_glyph: c_int, arg_width: [*c]c_int, arg_height: [*c]c_int, arg_xoff: [*c]c_int, arg_yoff: [*c]c_int) [*c]u8 {
    var info = arg_info;
    _ = &info;
    var scale_x = arg_scale_x;
    _ = &scale_x;
    var scale_y = arg_scale_y;
    _ = &scale_y;
    var shift_x = arg_shift_x;
    _ = &shift_x;
    var shift_y = arg_shift_y;
    _ = &shift_y;
    var glyph = arg_glyph;
    _ = &glyph;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    var xoff = arg_xoff;
    _ = &xoff;
    var yoff = arg_yoff;
    _ = &yoff;
    var ix0: c_int = undefined;
    _ = &ix0;
    var iy0: c_int = undefined;
    _ = &iy0;
    var ix1: c_int = undefined;
    _ = &ix1;
    var iy1: c_int = undefined;
    _ = &iy1;
    var gbm: stbtt__bitmap = undefined;
    _ = &gbm;
    var vertices: [*c]stbtt_vertex = undefined;
    _ = &vertices;
    var num_verts: c_int = stbtt_GetGlyphShape(info, glyph, &vertices);
    _ = &num_verts;
    if (scale_x == @as(f32, @floatFromInt(@as(c_int, 0)))) {
        scale_x = scale_y;
    }
    if (scale_y == @as(f32, @floatFromInt(@as(c_int, 0)))) {
        if (scale_x == @as(f32, @floatFromInt(@as(c_int, 0)))) {
            _ = info.*.userdata;
            free(@ptrCast(@alignCast(vertices)));
            return null;
        }
        scale_y = scale_x;
    }
    stbtt_GetGlyphBitmapBoxSubpixel(info, glyph, scale_x, scale_y, shift_x, shift_y, &ix0, &iy0, &ix1, &iy1);
    gbm.w = ix1 - ix0;
    gbm.h = iy1 - iy0;
    gbm.pixels = null;
    if (width != null) {
        width.* = gbm.w;
    }
    if (height != null) {
        height.* = gbm.h;
    }
    if (xoff != null) {
        xoff.* = ix0;
    }
    if (yoff != null) {
        yoff.* = iy0;
    }
    if ((gbm.w != 0) and (gbm.h != 0)) {
        gbm.pixels = @ptrCast(@alignCast(blk: {
            _ = info.*.userdata;
            break :blk malloc(@bitCast(@as(c_long, gbm.w * gbm.h)));
        }));
        if (gbm.pixels != null) {
            gbm.stride = gbm.w;
            stbtt_Rasterize(&gbm, 0.35, vertices, num_verts, scale_x, scale_y, shift_x, shift_y, ix0, iy0, 1, info.*.userdata);
        }
    }
    _ = info.*.userdata;
    free(@ptrCast(@alignCast(vertices)));
    return gbm.pixels;
}
pub export fn stbtt_MakeGlyphBitmap(arg_info: [*c]const stbtt_fontinfo, arg_output: [*c]u8, arg_out_w: c_int, arg_out_h: c_int, arg_out_stride: c_int, arg_scale_x: f32, arg_scale_y: f32, arg_glyph: c_int) void {
    var info = arg_info;
    _ = &info;
    var output = arg_output;
    _ = &output;
    var out_w = arg_out_w;
    _ = &out_w;
    var out_h = arg_out_h;
    _ = &out_h;
    var out_stride = arg_out_stride;
    _ = &out_stride;
    var scale_x = arg_scale_x;
    _ = &scale_x;
    var scale_y = arg_scale_y;
    _ = &scale_y;
    var glyph = arg_glyph;
    _ = &glyph;
    stbtt_MakeGlyphBitmapSubpixel(info, output, out_w, out_h, out_stride, scale_x, scale_y, 0.0, 0.0, glyph);
}
pub export fn stbtt_MakeGlyphBitmapSubpixel(arg_info: [*c]const stbtt_fontinfo, arg_output: [*c]u8, arg_out_w: c_int, arg_out_h: c_int, arg_out_stride: c_int, arg_scale_x: f32, arg_scale_y: f32, arg_shift_x: f32, arg_shift_y: f32, arg_glyph: c_int) void {
    var info = arg_info;
    _ = &info;
    var output = arg_output;
    _ = &output;
    var out_w = arg_out_w;
    _ = &out_w;
    var out_h = arg_out_h;
    _ = &out_h;
    var out_stride = arg_out_stride;
    _ = &out_stride;
    var scale_x = arg_scale_x;
    _ = &scale_x;
    var scale_y = arg_scale_y;
    _ = &scale_y;
    var shift_x = arg_shift_x;
    _ = &shift_x;
    var shift_y = arg_shift_y;
    _ = &shift_y;
    var glyph = arg_glyph;
    _ = &glyph;
    var ix0: c_int = undefined;
    _ = &ix0;
    var iy0: c_int = undefined;
    _ = &iy0;
    var vertices: [*c]stbtt_vertex = undefined;
    _ = &vertices;
    var num_verts: c_int = stbtt_GetGlyphShape(info, glyph, &vertices);
    _ = &num_verts;
    var gbm: stbtt__bitmap = undefined;
    _ = &gbm;
    stbtt_GetGlyphBitmapBoxSubpixel(info, glyph, scale_x, scale_y, shift_x, shift_y, &ix0, &iy0, null, null);
    gbm.pixels = output;
    gbm.w = out_w;
    gbm.h = out_h;
    gbm.stride = out_stride;
    if ((gbm.w != 0) and (gbm.h != 0)) {
        stbtt_Rasterize(&gbm, 0.35, vertices, num_verts, scale_x, scale_y, shift_x, shift_y, ix0, iy0, 1, info.*.userdata);
    }
    _ = info.*.userdata;
    free(@ptrCast(@alignCast(vertices)));
}
pub export fn stbtt_MakeGlyphBitmapSubpixelPrefilter(arg_info: [*c]const stbtt_fontinfo, arg_output: [*c]u8, arg_out_w: c_int, arg_out_h: c_int, arg_out_stride: c_int, arg_scale_x: f32, arg_scale_y: f32, arg_shift_x: f32, arg_shift_y: f32, arg_prefilter_x: c_int, arg_prefilter_y: c_int, arg_sub_x: [*c]f32, arg_sub_y: [*c]f32, arg_glyph: c_int) void {
    var info = arg_info;
    _ = &info;
    var output = arg_output;
    _ = &output;
    var out_w = arg_out_w;
    _ = &out_w;
    var out_h = arg_out_h;
    _ = &out_h;
    var out_stride = arg_out_stride;
    _ = &out_stride;
    var scale_x = arg_scale_x;
    _ = &scale_x;
    var scale_y = arg_scale_y;
    _ = &scale_y;
    var shift_x = arg_shift_x;
    _ = &shift_x;
    var shift_y = arg_shift_y;
    _ = &shift_y;
    var prefilter_x = arg_prefilter_x;
    _ = &prefilter_x;
    var prefilter_y = arg_prefilter_y;
    _ = &prefilter_y;
    var sub_x = arg_sub_x;
    _ = &sub_x;
    var sub_y = arg_sub_y;
    _ = &sub_y;
    var glyph = arg_glyph;
    _ = &glyph;
    stbtt_MakeGlyphBitmapSubpixel(info, output, out_w - (prefilter_x - @as(c_int, 1)), out_h - (prefilter_y - @as(c_int, 1)), out_stride, scale_x, scale_y, shift_x, shift_y, glyph);
    if (prefilter_x > @as(c_int, 1)) {
        stbtt__h_prefilter(output, out_w, out_h, out_stride, @bitCast(@as(c_int, prefilter_x)));
    }
    if (prefilter_y > @as(c_int, 1)) {
        stbtt__v_prefilter(output, out_w, out_h, out_stride, @bitCast(@as(c_int, prefilter_y)));
    }
    sub_x.* = stbtt__oversample_shift(prefilter_x);
    sub_y.* = stbtt__oversample_shift(prefilter_y);
}
pub export fn stbtt_GetGlyphBitmapBox(arg_font: [*c]const stbtt_fontinfo, arg_glyph: c_int, arg_scale_x: f32, arg_scale_y: f32, arg_ix0: [*c]c_int, arg_iy0: [*c]c_int, arg_ix1: [*c]c_int, arg_iy1: [*c]c_int) void {
    var font = arg_font;
    _ = &font;
    var glyph = arg_glyph;
    _ = &glyph;
    var scale_x = arg_scale_x;
    _ = &scale_x;
    var scale_y = arg_scale_y;
    _ = &scale_y;
    var ix0 = arg_ix0;
    _ = &ix0;
    var iy0 = arg_iy0;
    _ = &iy0;
    var ix1 = arg_ix1;
    _ = &ix1;
    var iy1 = arg_iy1;
    _ = &iy1;
    stbtt_GetGlyphBitmapBoxSubpixel(font, glyph, scale_x, scale_y, 0.0, 0.0, ix0, iy0, ix1, iy1);
}
pub export fn stbtt_GetGlyphBitmapBoxSubpixel(arg_font: [*c]const stbtt_fontinfo, arg_glyph: c_int, arg_scale_x: f32, arg_scale_y: f32, arg_shift_x: f32, arg_shift_y: f32, arg_ix0: [*c]c_int, arg_iy0: [*c]c_int, arg_ix1: [*c]c_int, arg_iy1: [*c]c_int) void {
    var font = arg_font;
    _ = &font;
    var glyph = arg_glyph;
    _ = &glyph;
    var scale_x = arg_scale_x;
    _ = &scale_x;
    var scale_y = arg_scale_y;
    _ = &scale_y;
    var shift_x = arg_shift_x;
    _ = &shift_x;
    var shift_y = arg_shift_y;
    _ = &shift_y;
    var ix0 = arg_ix0;
    _ = &ix0;
    var iy0 = arg_iy0;
    _ = &iy0;
    var ix1 = arg_ix1;
    _ = &ix1;
    var iy1 = arg_iy1;
    _ = &iy1;
    var x0: c_int = 0;
    _ = &x0;
    var y0_1: c_int = 0;
    _ = &y0_1;
    var x1: c_int = undefined;
    _ = &x1;
    var y1_2: c_int = undefined;
    _ = &y1_2;
    if (!(stbtt_GetGlyphBox(font, glyph, &x0, &y0_1, &x1, &y1_2) != 0)) {
        if (ix0 != null) {
            ix0.* = 0;
        }
        if (iy0 != null) {
            iy0.* = 0;
        }
        if (ix1 != null) {
            ix1.* = 0;
        }
        if (iy1 != null) {
            iy1.* = 0;
        }
    } else {
        if (ix0 != null) {
            ix0.* = @as(c_int, @intFromFloat(floor(@floatCast((@as(f32, @floatFromInt(x0)) * scale_x) + shift_x))));
        }
        if (iy0 != null) {
            iy0.* = @as(c_int, @intFromFloat(floor(@floatCast((@as(f32, @floatFromInt(-y1_2)) * scale_y) + shift_y))));
        }
        if (ix1 != null) {
            ix1.* = @as(c_int, @intFromFloat(ceil(@floatCast((@as(f32, @floatFromInt(x1)) * scale_x) + shift_x))));
        }
        if (iy1 != null) {
            iy1.* = @as(c_int, @intFromFloat(ceil(@floatCast((@as(f32, @floatFromInt(-y0_1)) * scale_y) + shift_y))));
        }
    }
}
pub const stbtt__bitmap = extern struct {
    w: c_int = 0,
    h: c_int = 0,
    stride: c_int = 0,
    pixels: [*c]u8 = null,
    pub const stbtt_Rasterize = __root.stbtt_Rasterize;
    pub const stbtt__rasterize_sorted_edges = __root.stbtt__rasterize_sorted_edges;
    pub const stbtt__rasterize = __root.stbtt__rasterize;
    pub const Rasterize = __root.stbtt_Rasterize;
    pub const edges = __root.stbtt__rasterize_sorted_edges;
    pub const rasterize = __root.stbtt__rasterize;
};
pub export fn stbtt_Rasterize(arg_result: [*c]stbtt__bitmap, arg_flatness_in_pixels: f32, arg_vertices: [*c]stbtt_vertex, arg_num_verts: c_int, arg_scale_x: f32, arg_scale_y: f32, arg_shift_x: f32, arg_shift_y: f32, arg_x_off: c_int, arg_y_off: c_int, arg_invert: c_int, arg_userdata: ?*anyopaque) void {
    var result = arg_result;
    _ = &result;
    var flatness_in_pixels = arg_flatness_in_pixels;
    _ = &flatness_in_pixels;
    var vertices = arg_vertices;
    _ = &vertices;
    var num_verts = arg_num_verts;
    _ = &num_verts;
    var scale_x = arg_scale_x;
    _ = &scale_x;
    var scale_y = arg_scale_y;
    _ = &scale_y;
    var shift_x = arg_shift_x;
    _ = &shift_x;
    var shift_y = arg_shift_y;
    _ = &shift_y;
    var x_off = arg_x_off;
    _ = &x_off;
    var y_off = arg_y_off;
    _ = &y_off;
    var invert = arg_invert;
    _ = &invert;
    var userdata = arg_userdata;
    _ = &userdata;
    var scale: f32 = if (scale_x > scale_y) scale_y else scale_x;
    _ = &scale;
    var winding_count: c_int = 0;
    _ = &winding_count;
    var winding_lengths: [*c]c_int = null;
    _ = &winding_lengths;
    var windings: [*c]stbtt__point = stbtt_FlattenCurves(vertices, num_verts, flatness_in_pixels / scale, &winding_lengths, &winding_count, userdata);
    _ = &windings;
    if (windings != null) {
        stbtt__rasterize(result, windings, winding_lengths, winding_count, scale_x, scale_y, shift_x, shift_y, x_off, y_off, invert, userdata);
        _ = &userdata;
        free(@ptrCast(@alignCast(winding_lengths)));
        _ = &userdata;
        free(@ptrCast(@alignCast(windings)));
    }
}
pub export fn stbtt_FreeSDF(arg_bitmap: [*c]u8, arg_userdata: ?*anyopaque) void {
    var bitmap = arg_bitmap;
    _ = &bitmap;
    var userdata = arg_userdata;
    _ = &userdata;
    _ = &userdata;
    free(@ptrCast(@alignCast(bitmap)));
}
pub export fn stbtt_GetGlyphSDF(arg_info: [*c]const stbtt_fontinfo, arg_scale: f32, arg_glyph: c_int, arg_padding: c_int, arg_onedge_value: u8, arg_pixel_dist_scale: f32, arg_width: [*c]c_int, arg_height: [*c]c_int, arg_xoff: [*c]c_int, arg_yoff: [*c]c_int) [*c]u8 {
    var info = arg_info;
    _ = &info;
    var scale = arg_scale;
    _ = &scale;
    var glyph = arg_glyph;
    _ = &glyph;
    var padding = arg_padding;
    _ = &padding;
    var onedge_value = arg_onedge_value;
    _ = &onedge_value;
    var pixel_dist_scale = arg_pixel_dist_scale;
    _ = &pixel_dist_scale;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    var xoff = arg_xoff;
    _ = &xoff;
    var yoff = arg_yoff;
    _ = &yoff;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [117:0]u8 = "unsigned char *stbtt_GetGlyphSDF(stbtt_fontinfo *, float, int, int, unsigned char, float, int *, int *, int *, int *)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    var scale_x: f32 = scale;
    _ = &scale_x;
    var scale_y: f32 = scale;
    _ = &scale_y;
    var ix0: c_int = undefined;
    _ = &ix0;
    var iy0: c_int = undefined;
    _ = &iy0;
    var ix1: c_int = undefined;
    _ = &ix1;
    var iy1: c_int = undefined;
    _ = &iy1;
    var w: c_int = undefined;
    _ = &w;
    var h: c_int = undefined;
    _ = &h;
    var data: [*c]u8 = undefined;
    _ = &data;
    if (scale == @as(f32, @floatFromInt(@as(c_int, 0)))) return null;
    stbtt_GetGlyphBitmapBoxSubpixel(info, glyph, scale, scale, 0.0, 0.0, &ix0, &iy0, &ix1, &iy1);
    if ((ix0 == ix1) or (iy0 == iy1)) return null;
    ix0 -= padding;
    iy0 -= padding;
    ix1 += padding;
    iy1 += padding;
    w = ix1 - ix0;
    h = iy1 - iy0;
    if (width != null) {
        width.* = w;
    }
    if (height != null) {
        height.* = h;
    }
    if (xoff != null) {
        xoff.* = ix0;
    }
    if (yoff != null) {
        yoff.* = iy0;
    }
    scale_y = -scale_y;
    {
        const eps: f32 = @floatCast(@as(f64, 1.0) / @as(f64, @floatFromInt(@as(c_int, 1024))));
        _ = &eps;
        const eps2: f32 = eps * eps;
        _ = &eps2;
        var x: c_int = undefined;
        _ = &x;
        var y: c_int = undefined;
        _ = &y;
        var i: c_int = undefined;
        _ = &i;
        var j: c_int = undefined;
        _ = &j;
        var precompute: [*c]f32 = undefined;
        _ = &precompute;
        var verts: [*c]stbtt_vertex = undefined;
        _ = &verts;
        var num_verts: c_int = stbtt_GetGlyphShape(info, glyph, &verts);
        _ = &num_verts;
        data = @ptrCast(@alignCast(blk: {
            _ = info.*.userdata;
            break :blk malloc(@bitCast(@as(c_long, w * h)));
        }));
        precompute = @ptrCast(@alignCast(blk: {
            _ = info.*.userdata;
            break :blk malloc(@as(c_ulong, @bitCast(@as(c_long, num_verts))) *% @sizeOf(f32));
        }));
        {
            i = 0;
            j = num_verts - @as(c_int, 1);
            while (i < num_verts) : (j = blk: {
                const ref = &i;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }) {
                if (@as(c_int, verts[@bitCast(@as(isize, @intCast(i)))].type) == STBTT_vline) {
                    var x0: f32 = @as(f32, @floatFromInt(@as(c_int, verts[@bitCast(@as(isize, @intCast(i)))].x))) * scale_x;
                    _ = &x0;
                    var y0_1: f32 = @as(f32, @floatFromInt(@as(c_int, verts[@bitCast(@as(isize, @intCast(i)))].y))) * scale_y;
                    _ = &y0_1;
                    var x1: f32 = @as(f32, @floatFromInt(@as(c_int, verts[@bitCast(@as(isize, @intCast(j)))].x))) * scale_x;
                    _ = &x1;
                    var y1_2: f32 = @as(f32, @floatFromInt(@as(c_int, verts[@bitCast(@as(isize, @intCast(j)))].y))) * scale_y;
                    _ = &y1_2;
                    var dist: f32 = @floatCast(sqrt(@floatCast(((x1 - x0) * (x1 - x0)) + ((y1_2 - y0_1) * (y1_2 - y0_1)))));
                    _ = &dist;
                    precompute[@bitCast(@as(isize, @intCast(i)))] = if (dist < eps) @as(f32, 0.0) else @as(f32, 1.0) / dist;
                } else if (@as(c_int, verts[@bitCast(@as(isize, @intCast(i)))].type) == STBTT_vcurve) {
                    var x2: f32 = @as(f32, @floatFromInt(@as(c_int, verts[@bitCast(@as(isize, @intCast(j)))].x))) * scale_x;
                    _ = &x2;
                    var y2: f32 = @as(f32, @floatFromInt(@as(c_int, verts[@bitCast(@as(isize, @intCast(j)))].y))) * scale_y;
                    _ = &y2;
                    var x1: f32 = @as(f32, @floatFromInt(@as(c_int, verts[@bitCast(@as(isize, @intCast(i)))].cx))) * scale_x;
                    _ = &x1;
                    var y1_1: f32 = @as(f32, @floatFromInt(@as(c_int, verts[@bitCast(@as(isize, @intCast(i)))].cy))) * scale_y;
                    _ = &y1_1;
                    var x0: f32 = @as(f32, @floatFromInt(@as(c_int, verts[@bitCast(@as(isize, @intCast(i)))].x))) * scale_x;
                    _ = &x0;
                    var y0_2: f32 = @as(f32, @floatFromInt(@as(c_int, verts[@bitCast(@as(isize, @intCast(i)))].y))) * scale_y;
                    _ = &y0_2;
                    var bx: f32 = (x0 - (@as(f32, @floatFromInt(@as(c_int, 2))) * x1)) + x2;
                    _ = &bx;
                    var by: f32 = (y0_2 - (@as(f32, @floatFromInt(@as(c_int, 2))) * y1_1)) + y2;
                    _ = &by;
                    var len2: f32 = (bx * bx) + (by * by);
                    _ = &len2;
                    if (len2 >= eps2) {
                        precompute[@bitCast(@as(isize, @intCast(i)))] = @as(f32, 1.0) / len2;
                    } else {
                        precompute[@bitCast(@as(isize, @intCast(i)))] = 0.0;
                    }
                } else {
                    precompute[@bitCast(@as(isize, @intCast(i)))] = 0.0;
                }
            }
        }
        {
            y = iy0;
            while (y < iy1) : (y += 1) {
                {
                    x = ix0;
                    while (x < ix1) : (x += 1) {
                        var val: f32 = undefined;
                        _ = &val;
                        var min_dist: f32 = 999999.0;
                        _ = &min_dist;
                        var sx: f32 = @as(f32, @floatFromInt(x)) + @as(f32, 0.5);
                        _ = &sx;
                        var sy: f32 = @as(f32, @floatFromInt(y)) + @as(f32, 0.5);
                        _ = &sy;
                        var x_gspace: f32 = sx / scale_x;
                        _ = &x_gspace;
                        var y_gspace: f32 = sy / scale_y;
                        _ = &y_gspace;
                        var winding: c_int = stbtt__compute_crossings_x(x_gspace, y_gspace, num_verts, verts);
                        _ = &winding;
                        {
                            i = 0;
                            while (i < num_verts) : (i += 1) {
                                var x0: f32 = @as(f32, @floatFromInt(@as(c_int, verts[@bitCast(@as(isize, @intCast(i)))].x))) * scale_x;
                                _ = &x0;
                                var y0_1: f32 = @as(f32, @floatFromInt(@as(c_int, verts[@bitCast(@as(isize, @intCast(i)))].y))) * scale_y;
                                _ = &y0_1;
                                if ((@as(c_int, verts[@bitCast(@as(isize, @intCast(i)))].type) == STBTT_vline) and (precompute[@bitCast(@as(isize, @intCast(i)))] != @as(f32, 0.0))) {
                                    var x1: f32 = @as(f32, @floatFromInt(@as(c_int, verts[@bitCast(@as(isize, @intCast(i - @as(c_int, 1))))].x))) * scale_x;
                                    _ = &x1;
                                    var y1_1: f32 = @as(f32, @floatFromInt(@as(c_int, verts[@bitCast(@as(isize, @intCast(i - @as(c_int, 1))))].y))) * scale_y;
                                    _ = &y1_1;
                                    var dist: f32 = undefined;
                                    _ = &dist;
                                    var dist2: f32 = ((x0 - sx) * (x0 - sx)) + ((y0_1 - sy) * (y0_1 - sy));
                                    _ = &dist2;
                                    if (dist2 < (min_dist * min_dist)) {
                                        min_dist = @floatCast(sqrt(@floatCast(dist2)));
                                    }
                                    dist = @as(f32, @floatCast(fabs(@floatCast(((x1 - x0) * (y0_1 - sy)) - ((y1_1 - y0_1) * (x0 - sx)))))) * precompute[@bitCast(@as(isize, @intCast(i)))];
                                    _ = @sizeOf(@TypeOf(if (i != @as(c_int, 0)) @as(c_int, 1) else @as(c_int, 0)));
                                    {
                                        if (i != @as(c_int, 0)) {} else {
                                            __assert_fail("i != 0", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 4661, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
                                        }
                                    }
                                    if (dist < min_dist) {
                                        var dx: f32 = x1 - x0;
                                        _ = &dx;
                                        var dy: f32 = y1_1 - y0_1;
                                        _ = &dy;
                                        var px: f32 = x0 - sx;
                                        _ = &px;
                                        var py: f32 = y0_1 - sy;
                                        _ = &py;
                                        var t: f32 = -((px * dx) + (py * dy)) / ((dx * dx) + (dy * dy));
                                        _ = &t;
                                        if ((t >= @as(f32, 0.0)) and (t <= @as(f32, 1.0))) {
                                            min_dist = dist;
                                        }
                                    }
                                } else if (@as(c_int, verts[@bitCast(@as(isize, @intCast(i)))].type) == STBTT_vcurve) {
                                    var x2: f32 = @as(f32, @floatFromInt(@as(c_int, verts[@bitCast(@as(isize, @intCast(i - @as(c_int, 1))))].x))) * scale_x;
                                    _ = &x2;
                                    var y2: f32 = @as(f32, @floatFromInt(@as(c_int, verts[@bitCast(@as(isize, @intCast(i - @as(c_int, 1))))].y))) * scale_y;
                                    _ = &y2;
                                    var x1: f32 = @as(f32, @floatFromInt(@as(c_int, verts[@bitCast(@as(isize, @intCast(i)))].cx))) * scale_x;
                                    _ = &x1;
                                    var y1_1: f32 = @as(f32, @floatFromInt(@as(c_int, verts[@bitCast(@as(isize, @intCast(i)))].cy))) * scale_y;
                                    _ = &y1_1;
                                    var box_x0: f32 = if ((if (x0 < x1) x0 else x1) < x2) if (x0 < x1) x0 else x1 else x2;
                                    _ = &box_x0;
                                    var box_y0: f32 = if ((if (y0_1 < y1_1) y0_1 else y1_1) < y2) if (y0_1 < y1_1) y0_1 else y1_1 else y2;
                                    _ = &box_y0;
                                    var box_x1: f32 = if ((if (x0 < x1) x1 else x0) < x2) x2 else if (x0 < x1) x1 else x0;
                                    _ = &box_x1;
                                    var box_y1: f32 = if ((if (y0_1 < y1_1) y1_1 else y0_1) < y2) y2 else if (y0_1 < y1_1) y1_1 else y0_1;
                                    _ = &box_y1;
                                    if ((((sx > (box_x0 - min_dist)) and (sx < (box_x1 + min_dist))) and (sy > (box_y0 - min_dist))) and (sy < (box_y1 + min_dist))) {
                                        var num: c_int = 0;
                                        _ = &num;
                                        var ax: f32 = x1 - x0;
                                        _ = &ax;
                                        var ay: f32 = y1_1 - y0_1;
                                        _ = &ay;
                                        var bx: f32 = (x0 - (@as(f32, @floatFromInt(@as(c_int, 2))) * x1)) + x2;
                                        _ = &bx;
                                        var by: f32 = (y0_1 - (@as(f32, @floatFromInt(@as(c_int, 2))) * y1_1)) + y2;
                                        _ = &by;
                                        var mx: f32 = x0 - sx;
                                        _ = &mx;
                                        var my: f32 = y0_1 - sy;
                                        _ = &my;
                                        var res: [3]f32 = [3]f32{
                                            0.0,
                                            0.0,
                                            0.0,
                                        };
                                        _ = &res;
                                        var px: f32 = undefined;
                                        _ = &px;
                                        var py: f32 = undefined;
                                        _ = &py;
                                        var t: f32 = undefined;
                                        _ = &t;
                                        var it: f32 = undefined;
                                        _ = &it;
                                        var dist2: f32 = undefined;
                                        _ = &dist2;
                                        var a_inv: f32 = precompute[@bitCast(@as(isize, @intCast(i)))];
                                        _ = &a_inv;
                                        if (@as(f64, @floatCast(a_inv)) == @as(f64, 0.0)) {
                                            var a: f32 = @as(f32, @floatFromInt(@as(c_int, 3))) * ((ax * bx) + (ay * by));
                                            _ = &a;
                                            var b: f32 = (@as(f32, @floatFromInt(@as(c_int, 2))) * ((ax * ax) + (ay * ay))) + ((mx * bx) + (my * by));
                                            _ = &b;
                                            var c: f32 = (mx * ax) + (my * ay);
                                            _ = &c;
                                            if (fabs(@floatCast(a)) < @as(f64, @floatCast(eps2))) {
                                                if (fabs(@floatCast(b)) >= @as(f64, @floatCast(eps2))) {
                                                    res[
                                                        @bitCast(@as(isize, @intCast(blk: {
                                                            const ref = &num;
                                                            const tmp = ref.*;
                                                            ref.* += 1;
                                                            break :blk tmp;
                                                        })))
                                                    ] = -c / b;
                                                }
                                            } else {
                                                var discriminant: f32 = (b * b) - ((@as(f32, @floatFromInt(@as(c_int, 4))) * a) * c);
                                                _ = &discriminant;
                                                if (discriminant < @as(f32, @floatFromInt(@as(c_int, 0)))) {
                                                    num = 0;
                                                } else {
                                                    var root: f32 = @floatCast(sqrt(@floatCast(discriminant)));
                                                    _ = &root;
                                                    res[@as(c_int, 0)] = (-b - root) / (@as(f32, @floatFromInt(@as(c_int, 2))) * a);
                                                    res[@as(c_int, 1)] = (-b + root) / (@as(f32, @floatFromInt(@as(c_int, 2))) * a);
                                                    num = 2;
                                                }
                                            }
                                        } else {
                                            var b: f32 = (@as(f32, @floatFromInt(@as(c_int, 3))) * ((ax * bx) + (ay * by))) * a_inv;
                                            _ = &b;
                                            var c: f32 = ((@as(f32, @floatFromInt(@as(c_int, 2))) * ((ax * ax) + (ay * ay))) + ((mx * bx) + (my * by))) * a_inv;
                                            _ = &c;
                                            var d: f32 = ((mx * ax) + (my * ay)) * a_inv;
                                            _ = &d;
                                            num = stbtt__solve_cubic(b, c, d, @ptrCast(@alignCast(&res)));
                                        }
                                        dist2 = ((x0 - sx) * (x0 - sx)) + ((y0_1 - sy) * (y0_1 - sy));
                                        if (dist2 < (min_dist * min_dist)) {
                                            min_dist = @floatCast(sqrt(@floatCast(dist2)));
                                        }
                                        if (((num >= @as(c_int, 1)) and (res[@as(c_int, 0)] >= @as(f32, 0.0))) and (res[@as(c_int, 0)] <= @as(f32, 1.0))) {
                                            t = res[@as(c_int, 0)];
                                            it = @as(f32, 1.0) - t;
                                            px = (((it * it) * x0) + (((@as(f32, @floatFromInt(@as(c_int, 2))) * t) * it) * x1)) + ((t * t) * x2);
                                            py = (((it * it) * y0_1) + (((@as(f32, @floatFromInt(@as(c_int, 2))) * t) * it) * y1_1)) + ((t * t) * y2);
                                            dist2 = ((px - sx) * (px - sx)) + ((py - sy) * (py - sy));
                                            if (dist2 < (min_dist * min_dist)) {
                                                min_dist = @floatCast(sqrt(@floatCast(dist2)));
                                            }
                                        }
                                        if (((num >= @as(c_int, 2)) and (res[@as(c_int, 1)] >= @as(f32, 0.0))) and (res[@as(c_int, 1)] <= @as(f32, 1.0))) {
                                            t = res[@as(c_int, 1)];
                                            it = @as(f32, 1.0) - t;
                                            px = (((it * it) * x0) + (((@as(f32, @floatFromInt(@as(c_int, 2))) * t) * it) * x1)) + ((t * t) * x2);
                                            py = (((it * it) * y0_1) + (((@as(f32, @floatFromInt(@as(c_int, 2))) * t) * it) * y1_1)) + ((t * t) * y2);
                                            dist2 = ((px - sx) * (px - sx)) + ((py - sy) * (py - sy));
                                            if (dist2 < (min_dist * min_dist)) {
                                                min_dist = @floatCast(sqrt(@floatCast(dist2)));
                                            }
                                        }
                                        if (((num >= @as(c_int, 3)) and (res[@as(c_int, 2)] >= @as(f32, 0.0))) and (res[@as(c_int, 2)] <= @as(f32, 1.0))) {
                                            t = res[@as(c_int, 2)];
                                            it = @as(f32, 1.0) - t;
                                            px = (((it * it) * x0) + (((@as(f32, @floatFromInt(@as(c_int, 2))) * t) * it) * x1)) + ((t * t) * x2);
                                            py = (((it * it) * y0_1) + (((@as(f32, @floatFromInt(@as(c_int, 2))) * t) * it) * y1_1)) + ((t * t) * y2);
                                            dist2 = ((px - sx) * (px - sx)) + ((py - sy) * (py - sy));
                                            if (dist2 < (min_dist * min_dist)) {
                                                min_dist = @floatCast(sqrt(@floatCast(dist2)));
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        if (winding == @as(c_int, 0)) {
                            min_dist = -min_dist;
                        }
                        val = @as(f32, @floatFromInt(@as(c_int, onedge_value))) + (pixel_dist_scale * min_dist);
                        if (val < @as(f32, @floatFromInt(@as(c_int, 0)))) {
                            val = @floatFromInt(@as(c_int, 0));
                        } else if (val > @as(f32, @floatFromInt(@as(c_int, 255)))) {
                            val = @floatFromInt(@as(c_int, 255));
                        }
                        data[@bitCast(@as(isize, @intCast(((y - iy0) * w) + (x - ix0))))] = @intFromFloat(val);
                    }
                }
            }
        }
        _ = info.*.userdata;
        free(@ptrCast(@alignCast(precompute)));
        _ = info.*.userdata;
        free(@ptrCast(@alignCast(verts)));
    }
    return data;
}
pub export fn stbtt_GetCodepointSDF(arg_info: [*c]const stbtt_fontinfo, arg_scale: f32, arg_codepoint: c_int, arg_padding: c_int, arg_onedge_value: u8, arg_pixel_dist_scale: f32, arg_width: [*c]c_int, arg_height: [*c]c_int, arg_xoff: [*c]c_int, arg_yoff: [*c]c_int) [*c]u8 {
    var info = arg_info;
    _ = &info;
    var scale = arg_scale;
    _ = &scale;
    var codepoint = arg_codepoint;
    _ = &codepoint;
    var padding = arg_padding;
    _ = &padding;
    var onedge_value = arg_onedge_value;
    _ = &onedge_value;
    var pixel_dist_scale = arg_pixel_dist_scale;
    _ = &pixel_dist_scale;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    var xoff = arg_xoff;
    _ = &xoff;
    var yoff = arg_yoff;
    _ = &yoff;
    return stbtt_GetGlyphSDF(info, scale, stbtt_FindGlyphIndex(info, codepoint), padding, onedge_value, pixel_dist_scale, width, height, xoff, yoff);
}
pub export fn stbtt_FindMatchingFont(arg_fontdata: [*c]const u8, arg_name: [*c]const u8, arg_flags: c_int) c_int {
    var fontdata = arg_fontdata;
    _ = &fontdata;
    var name = arg_name;
    _ = &name;
    var flags = arg_flags;
    _ = &flags;
    return stbtt_FindMatchingFont_internal(@ptrCast(@alignCast(@constCast(fontdata))), @ptrCast(@alignCast(@constCast(name))), flags);
}
pub export fn stbtt_CompareUTF8toUTF16_bigendian(arg_s1: [*c]const u8, arg_len1: c_int, arg_s2: [*c]const u8, arg_len2: c_int) c_int {
    var s1 = arg_s1;
    _ = &s1;
    var len1 = arg_len1;
    _ = &len1;
    var s2 = arg_s2;
    _ = &s2;
    var len2 = arg_len2;
    _ = &len2;
    return stbtt_CompareUTF8toUTF16_bigendian_internal(@ptrCast(@alignCast(@constCast(s1))), len1, @ptrCast(@alignCast(@constCast(s2))), len2);
}
pub export fn stbtt_GetFontNameString(arg_font: [*c]const stbtt_fontinfo, arg_length: [*c]c_int, arg_platformID: c_int, arg_encodingID: c_int, arg_languageID: c_int, arg_nameID: c_int) [*c]const u8 {
    var font = arg_font;
    _ = &font;
    var length = arg_length;
    _ = &length;
    var platformID = arg_platformID;
    _ = &platformID;
    var encodingID = arg_encodingID;
    _ = &encodingID;
    var languageID = arg_languageID;
    _ = &languageID;
    var nameID = arg_nameID;
    _ = &nameID;
    var i: stbtt_int32 = undefined;
    _ = &i;
    var count: stbtt_int32 = undefined;
    _ = &count;
    var stringOffset: stbtt_int32 = undefined;
    _ = &stringOffset;
    var fc: [*c]stbtt_uint8 = font.*.data;
    _ = &fc;
    var offset: stbtt_uint32 = @bitCast(@as(c_int, font.*.fontstart));
    _ = &offset;
    var nm: stbtt_uint32 = stbtt__find_table(fc, offset, "name");
    _ = &nm;
    if (!(nm != 0)) return null;
    count = ttUSHORT((fc + nm) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))));
    stringOffset = @bitCast(@as(c_uint, @truncate(nm +% @as(stbtt_uint32, @bitCast(@as(c_int, @as(c_int, ttUSHORT((fc + nm) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4)))))))))))));
    {
        i = 0;
        while (i < count) : (i += 1) {
            var loc: stbtt_uint32 = (nm +% @as(stbtt_uint32, 6)) +% @as(stbtt_uint32, @bitCast(@as(c_int, @as(c_int, 12) * i)));
            _ = &loc;
            if ((((platformID == @as(c_int, ttUSHORT((fc + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 0)))))))) and (encodingID == @as(c_int, ttUSHORT((fc + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))))))) and (languageID == @as(c_int, ttUSHORT((fc + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4))))))))) and (nameID == @as(c_int, ttUSHORT((fc + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 6))))))))) {
                length.* = ttUSHORT((fc + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 8))))));
                return @ptrCast(@alignCast((fc + @as(usize, @bitCast(@as(isize, @intCast(stringOffset))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, ttUSHORT((fc + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 10)))))))))))));
            }
        }
    }
    return null;
}
pub const STBTT_PLATFORM_ID_UNICODE: c_int = 0;
pub const STBTT_PLATFORM_ID_MAC: c_int = 1;
pub const STBTT_PLATFORM_ID_ISO: c_int = 2;
pub const STBTT_PLATFORM_ID_MICROSOFT: c_int = 3;
const enum_unnamed_5 = c_uint;
pub const STBTT_UNICODE_EID_UNICODE_1_0: c_int = 0;
pub const STBTT_UNICODE_EID_UNICODE_1_1: c_int = 1;
pub const STBTT_UNICODE_EID_ISO_10646: c_int = 2;
pub const STBTT_UNICODE_EID_UNICODE_2_0_BMP: c_int = 3;
pub const STBTT_UNICODE_EID_UNICODE_2_0_FULL: c_int = 4;
const enum_unnamed_6 = c_uint;
pub const STBTT_MS_EID_SYMBOL: c_int = 0;
pub const STBTT_MS_EID_UNICODE_BMP: c_int = 1;
pub const STBTT_MS_EID_SHIFTJIS: c_int = 2;
pub const STBTT_MS_EID_UNICODE_FULL: c_int = 10;
const enum_unnamed_7 = c_uint;
pub const STBTT_MAC_EID_ROMAN: c_int = 0;
pub const STBTT_MAC_EID_ARABIC: c_int = 4;
pub const STBTT_MAC_EID_JAPANESE: c_int = 1;
pub const STBTT_MAC_EID_HEBREW: c_int = 5;
pub const STBTT_MAC_EID_CHINESE_TRAD: c_int = 2;
pub const STBTT_MAC_EID_GREEK: c_int = 6;
pub const STBTT_MAC_EID_KOREAN: c_int = 3;
pub const STBTT_MAC_EID_RUSSIAN: c_int = 7;
const enum_unnamed_8 = c_uint;
pub const STBTT_MS_LANG_ENGLISH: c_int = 1033;
pub const STBTT_MS_LANG_ITALIAN: c_int = 1040;
pub const STBTT_MS_LANG_CHINESE: c_int = 2052;
pub const STBTT_MS_LANG_JAPANESE: c_int = 1041;
pub const STBTT_MS_LANG_DUTCH: c_int = 1043;
pub const STBTT_MS_LANG_KOREAN: c_int = 1042;
pub const STBTT_MS_LANG_FRENCH: c_int = 1036;
pub const STBTT_MS_LANG_RUSSIAN: c_int = 1049;
pub const STBTT_MS_LANG_GERMAN: c_int = 1031;
pub const STBTT_MS_LANG_SPANISH: c_int = 1033;
pub const STBTT_MS_LANG_HEBREW: c_int = 1037;
pub const STBTT_MS_LANG_SWEDISH: c_int = 1053;
const enum_unnamed_9 = c_uint;
pub const STBTT_MAC_LANG_ENGLISH: c_int = 0;
pub const STBTT_MAC_LANG_JAPANESE: c_int = 11;
pub const STBTT_MAC_LANG_ARABIC: c_int = 12;
pub const STBTT_MAC_LANG_KOREAN: c_int = 23;
pub const STBTT_MAC_LANG_DUTCH: c_int = 4;
pub const STBTT_MAC_LANG_RUSSIAN: c_int = 32;
pub const STBTT_MAC_LANG_FRENCH: c_int = 1;
pub const STBTT_MAC_LANG_SPANISH: c_int = 6;
pub const STBTT_MAC_LANG_GERMAN: c_int = 2;
pub const STBTT_MAC_LANG_SWEDISH: c_int = 5;
pub const STBTT_MAC_LANG_HEBREW: c_int = 10;
pub const STBTT_MAC_LANG_CHINESE_SIMPLIFIED: c_int = 33;
pub const STBTT_MAC_LANG_ITALIAN: c_int = 3;
pub const STBTT_MAC_LANG_CHINESE_TRAD: c_int = 19;
const enum_unnamed_10 = c_uint;
pub const stbtt__test_oversample_pow2 = [1]c_int;
pub fn stbtt__buf_get8(arg_b: [*c]stbtt__buf) callconv(.c) stbtt_uint8 {
    var b = arg_b;
    _ = &b;
    if (b.*.cursor >= b.*.size) return 0;
    return b.*.data[
        @bitCast(@as(isize, @intCast(blk: {
            const ref = &b.*.cursor;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        })))
    ];
}
pub fn stbtt__buf_peek8(arg_b: [*c]stbtt__buf) callconv(.c) stbtt_uint8 {
    var b = arg_b;
    _ = &b;
    if (b.*.cursor >= b.*.size) return 0;
    return b.*.data[@bitCast(@as(isize, @intCast(b.*.cursor)))];
}
pub fn stbtt__buf_seek(arg_b: [*c]stbtt__buf, arg_o: c_int) callconv(.c) void {
    var b = arg_b;
    _ = &b;
    var o = arg_o;
    _ = &o;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [39:0]u8 = "void stbtt__buf_seek(stbtt__buf *, int)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    _ = @sizeOf(@TypeOf(if (!((o > b.*.size) or (o < @as(c_int, 0)))) @as(c_int, 1) else @as(c_int, 0)));
    {
        if (!((o > b.*.size) or (o < @as(c_int, 0)))) {} else {
            __assert_fail("!(o > b->size || o < 0)", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 1149, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
        }
    }
    b.*.cursor = if ((o > b.*.size) or (o < @as(c_int, 0))) b.*.size else o;
}
pub fn stbtt__buf_skip(arg_b: [*c]stbtt__buf, arg_o: c_int) callconv(.c) void {
    var b = arg_b;
    _ = &b;
    var o = arg_o;
    _ = &o;
    stbtt__buf_seek(b, b.*.cursor + o);
}
pub fn stbtt__buf_get(arg_b: [*c]stbtt__buf, arg_n: c_int) callconv(.c) stbtt_uint32 {
    var b = arg_b;
    _ = &b;
    var n = arg_n;
    _ = &n;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [46:0]u8 = "stbtt_uint32 stbtt__buf_get(stbtt__buf *, int)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    var v: stbtt_uint32 = 0;
    _ = &v;
    var i: c_int = undefined;
    _ = &i;
    _ = @sizeOf(@TypeOf(if ((n >= @as(c_int, 1)) and (n <= @as(c_int, 4))) @as(c_int, 1) else @as(c_int, 0)));
    {
        if ((n >= @as(c_int, 1)) and (n <= @as(c_int, 4))) {} else {
            __assert_fail("n >= 1 && n <= 4", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 1162, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
        }
    }
    {
        i = 0;
        while (i < n) : (i += 1) {
            v = (v << @intCast(@as(stbtt_uint32, 8))) | @as(stbtt_uint32, @bitCast(@as(c_int, @as(c_int, stbtt__buf_get8(b)))));
        }
    }
    return v;
}
pub fn stbtt__new_buf(arg_p: ?*const anyopaque, arg_size: usize) callconv(.c) stbtt__buf {
    var p = arg_p;
    _ = &p;
    var size = arg_size;
    _ = &size;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [47:0]u8 = "stbtt__buf stbtt__new_buf(const void *, size_t)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    var r: stbtt__buf = undefined;
    _ = &r;
    _ = @sizeOf(@TypeOf(if (size < @as(usize, 1073741824)) @as(c_int, 1) else @as(c_int, 0)));
    {
        if (size < @as(usize, 1073741824)) {} else {
            __assert_fail("size < 0x40000000", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 1171, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
        }
    }
    r.data = @ptrCast(@alignCast(@constCast(p)));
    r.size = @bitCast(@as(c_uint, @truncate(size)));
    r.cursor = 0;
    return r;
}
pub fn stbtt__buf_range(arg_b: [*c]const stbtt__buf, arg_o: c_int, arg_s: c_int) callconv(.c) stbtt__buf {
    var b = arg_b;
    _ = &b;
    var o = arg_o;
    _ = &o;
    var s = arg_s;
    _ = &s;
    var r: stbtt__buf = stbtt__new_buf(null, 0);
    _ = &r;
    if ((((o < @as(c_int, 0)) or (s < @as(c_int, 0))) or (o > b.*.size)) or (s > (b.*.size - o))) return r;
    r.data = b.*.data + @as(usize, @bitCast(@as(isize, @intCast(o))));
    r.size = s;
    return r;
}
pub fn stbtt__cff_get_index(arg_b: [*c]stbtt__buf) callconv(.c) stbtt__buf {
    var b = arg_b;
    _ = &b;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [45:0]u8 = "stbtt__buf stbtt__cff_get_index(stbtt__buf *)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    var count: c_int = undefined;
    _ = &count;
    var start: c_int = undefined;
    _ = &start;
    var offsize: c_int = undefined;
    _ = &offsize;
    start = b.*.cursor;
    count = @bitCast(@as(c_uint, @truncate(stbtt__buf_get(b, 2))));
    if (count != 0) {
        offsize = stbtt__buf_get8(b);
        _ = @sizeOf(@TypeOf(if ((offsize >= @as(c_int, 1)) and (offsize <= @as(c_int, 4))) @as(c_int, 1) else @as(c_int, 0)));
        {
            if ((offsize >= @as(c_int, 1)) and (offsize <= @as(c_int, 4))) {} else {
                __assert_fail("offsize >= 1 && offsize <= 4", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 1197, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
            }
        }
        stbtt__buf_skip(b, offsize * count);
        stbtt__buf_skip(b, @bitCast(@as(c_uint, @truncate(stbtt__buf_get(b, offsize) -% @as(stbtt_uint32, 1)))));
    }
    return stbtt__buf_range(b, start, b.*.cursor - start);
}
pub fn stbtt__cff_int(arg_b: [*c]stbtt__buf) callconv(.c) stbtt_uint32 {
    var b = arg_b;
    _ = &b;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [41:0]u8 = "stbtt_uint32 stbtt__cff_int(stbtt__buf *)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    var b0: c_int = stbtt__buf_get8(b);
    _ = &b0;
    if ((b0 >= @as(c_int, 32)) and (b0 <= @as(c_int, 246))) return @bitCast(@as(c_int, b0 - @as(c_int, 139))) else if ((b0 >= @as(c_int, 247)) and (b0 <= @as(c_int, 250))) return @bitCast(@as(c_int, (((b0 - @as(c_int, 247)) * @as(c_int, 256)) + @as(c_int, stbtt__buf_get8(b))) + @as(c_int, 108))) else if ((b0 >= @as(c_int, 251)) and (b0 <= @as(c_int, 254))) return @bitCast(@as(c_int, ((-(b0 - @as(c_int, 251)) * @as(c_int, 256)) - @as(c_int, stbtt__buf_get8(b))) - @as(c_int, 108))) else if (b0 == @as(c_int, 28)) return stbtt__buf_get(b, 2) else if (b0 == @as(c_int, 29)) return stbtt__buf_get(b, 4);
    _ = @sizeOf(@TypeOf(if (@as(c_int, 0) != 0) @as(c_int, 1) else @as(c_int, 0)));
    {
        if (false) {} else {
            __assert_fail("0", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 1212, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
        }
    }
    return 0;
}
pub fn stbtt__cff_skip_operand(arg_b: [*c]stbtt__buf) callconv(.c) void {
    var b = arg_b;
    _ = &b;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [42:0]u8 = "void stbtt__cff_skip_operand(stbtt__buf *)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    var v: c_int = undefined;
    _ = &v;
    var b0: c_int = stbtt__buf_peek8(b);
    _ = &b0;
    _ = @sizeOf(@TypeOf(if (b0 >= @as(c_int, 28)) @as(c_int, 1) else @as(c_int, 0)));
    {
        if (b0 >= @as(c_int, 28)) {} else {
            __assert_fail("b0 >= 28", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 1218, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
        }
    }
    if (b0 == @as(c_int, 30)) {
        stbtt__buf_skip(b, 1);
        while (b.*.cursor < b.*.size) {
            v = stbtt__buf_get8(b);
            if (((v & @as(c_int, 15)) == @as(c_int, 15)) or ((v >> @intCast(@as(c_int, 4))) == @as(c_int, 15))) break;
        }
    } else {
        _ = stbtt__cff_int(b);
    }
}
pub fn stbtt__dict_get(arg_b: [*c]stbtt__buf, arg_key: c_int) callconv(.c) stbtt__buf {
    var b = arg_b;
    _ = &b;
    var key = arg_key;
    _ = &key;
    stbtt__buf_seek(b, 0);
    while (b.*.cursor < b.*.size) {
        var start: c_int = b.*.cursor;
        _ = &start;
        var end: c_int = undefined;
        _ = &end;
        var op: c_int = undefined;
        _ = &op;
        while (@as(c_int, stbtt__buf_peek8(b)) >= @as(c_int, 28)) {
            stbtt__cff_skip_operand(b);
        }
        end = b.*.cursor;
        op = stbtt__buf_get8(b);
        if (op == @as(c_int, 12)) {
            op = @as(c_int, stbtt__buf_get8(b)) | @as(c_int, 256);
        }
        if (op == key) return stbtt__buf_range(b, start, end - start);
    }
    return stbtt__buf_range(b, 0, 0);
}
pub fn stbtt__dict_get_ints(arg_b: [*c]stbtt__buf, arg_key: c_int, arg_outcount: c_int, arg_out: [*c]stbtt_uint32) callconv(.c) void {
    var b = arg_b;
    _ = &b;
    var key = arg_key;
    _ = &key;
    var outcount = arg_outcount;
    _ = &outcount;
    var out = arg_out;
    _ = &out;
    var i: c_int = undefined;
    _ = &i;
    var operands: stbtt__buf = stbtt__dict_get(b, key);
    _ = &operands;
    {
        i = 0;
        while ((i < outcount) and (operands.cursor < operands.size)) : (i += 1) {
            out[@bitCast(@as(isize, @intCast(i)))] = stbtt__cff_int(&operands);
        }
    }
}
pub fn stbtt__cff_index_count(arg_b: [*c]stbtt__buf) callconv(.c) c_int {
    var b = arg_b;
    _ = &b;
    stbtt__buf_seek(b, 0);
    return @bitCast(@as(c_uint, @truncate(stbtt__buf_get(b, 2))));
}
pub fn stbtt__cff_index_get(arg_b: stbtt__buf, arg_i: c_int) callconv(.c) stbtt__buf {
    var b = arg_b;
    _ = &b;
    var i = arg_i;
    _ = &i;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [48:0]u8 = "stbtt__buf stbtt__cff_index_get(stbtt__buf, int)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    var count: c_int = undefined;
    _ = &count;
    var offsize: c_int = undefined;
    _ = &offsize;
    var start: c_int = undefined;
    _ = &start;
    var end: c_int = undefined;
    _ = &end;
    stbtt__buf_seek(&b, 0);
    count = @bitCast(@as(c_uint, @truncate(stbtt__buf_get(&b, 2))));
    offsize = stbtt__buf_get8(&b);
    _ = @sizeOf(@TypeOf(if ((i >= @as(c_int, 0)) and (i < count)) @as(c_int, 1) else @as(c_int, 0)));
    {
        if ((i >= @as(c_int, 0)) and (i < count)) {} else {
            __assert_fail("i >= 0 && i < count", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 1266, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
        }
    }
    _ = @sizeOf(@TypeOf(if ((offsize >= @as(c_int, 1)) and (offsize <= @as(c_int, 4))) @as(c_int, 1) else @as(c_int, 0)));
    {
        if ((offsize >= @as(c_int, 1)) and (offsize <= @as(c_int, 4))) {} else {
            __assert_fail("offsize >= 1 && offsize <= 4", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 1267, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
        }
    }
    stbtt__buf_skip(&b, i * offsize);
    start = @bitCast(@as(c_uint, @truncate(stbtt__buf_get(&b, offsize))));
    end = @bitCast(@as(c_uint, @truncate(stbtt__buf_get(&b, offsize))));
    return stbtt__buf_range(&b, (@as(c_int, 2) + ((count + @as(c_int, 1)) * offsize)) + start, end - start);
}
pub fn ttUSHORT(arg_p: [*c]stbtt_uint8) callconv(.c) stbtt_uint16 {
    var p = arg_p;
    _ = &p;
    return @bitCast(@as(c_short, @truncate((@as(c_int, p[@as(c_int, 0)]) * @as(c_int, 256)) + @as(c_int, p[@as(c_int, 1)]))));
}
pub fn ttSHORT(arg_p: [*c]stbtt_uint8) callconv(.c) stbtt_int16 {
    var p = arg_p;
    _ = &p;
    return @truncate((@as(c_int, p[@as(c_int, 0)]) * @as(c_int, 256)) + @as(c_int, p[@as(c_int, 1)]));
}
pub fn ttULONG(arg_p: [*c]stbtt_uint8) callconv(.c) stbtt_uint32 {
    var p = arg_p;
    _ = &p;
    return @bitCast(@as(c_int, (((@as(c_int, p[@as(c_int, 0)]) << @intCast(@as(c_int, 24))) + (@as(c_int, p[@as(c_int, 1)]) << @intCast(@as(c_int, 16)))) + (@as(c_int, p[@as(c_int, 2)]) << @intCast(@as(c_int, 8)))) + @as(c_int, p[@as(c_int, 3)])));
}
pub fn ttLONG(arg_p: [*c]stbtt_uint8) callconv(.c) stbtt_int32 {
    var p = arg_p;
    _ = &p;
    return (((@as(c_int, p[@as(c_int, 0)]) << @intCast(@as(c_int, 24))) + (@as(c_int, p[@as(c_int, 1)]) << @intCast(@as(c_int, 16)))) + (@as(c_int, p[@as(c_int, 2)]) << @intCast(@as(c_int, 8)))) + @as(c_int, p[@as(c_int, 3)]);
}
pub fn stbtt__isfont(arg_font: [*c]stbtt_uint8) callconv(.c) c_int {
    var font = arg_font;
    _ = &font;
    if ((((@as(c_int, font[@as(c_int, 0)]) == @as(c_int, '1')) and (@as(c_int, font[@as(c_int, 1)]) == @as(c_int, 0))) and (@as(c_int, font[@as(c_int, 2)]) == @as(c_int, 0))) and (@as(c_int, font[@as(c_int, 3)]) == @as(c_int, 0))) return 1;
    if ((((@as(c_int, font[@as(c_int, 0)]) == @as(c_int, "typ1"[@as(c_int, 0)])) and (@as(c_int, font[@as(c_int, 1)]) == @as(c_int, "typ1"[@as(c_int, 1)]))) and (@as(c_int, font[@as(c_int, 2)]) == @as(c_int, "typ1"[@as(c_int, 2)]))) and (@as(c_int, font[@as(c_int, 3)]) == @as(c_int, "typ1"[@as(c_int, 3)]))) return 1;
    if ((((@as(c_int, font[@as(c_int, 0)]) == @as(c_int, "OTTO"[@as(c_int, 0)])) and (@as(c_int, font[@as(c_int, 1)]) == @as(c_int, "OTTO"[@as(c_int, 1)]))) and (@as(c_int, font[@as(c_int, 2)]) == @as(c_int, "OTTO"[@as(c_int, 2)]))) and (@as(c_int, font[@as(c_int, 3)]) == @as(c_int, "OTTO"[@as(c_int, 3)]))) return 1;
    if ((((@as(c_int, font[@as(c_int, 0)]) == @as(c_int, 0)) and (@as(c_int, font[@as(c_int, 1)]) == @as(c_int, 1))) and (@as(c_int, font[@as(c_int, 2)]) == @as(c_int, 0))) and (@as(c_int, font[@as(c_int, 3)]) == @as(c_int, 0))) return 1;
    if ((((@as(c_int, font[@as(c_int, 0)]) == @as(c_int, "true"[@as(c_int, 0)])) and (@as(c_int, font[@as(c_int, 1)]) == @as(c_int, "true"[@as(c_int, 1)]))) and (@as(c_int, font[@as(c_int, 2)]) == @as(c_int, "true"[@as(c_int, 2)]))) and (@as(c_int, font[@as(c_int, 3)]) == @as(c_int, "true"[@as(c_int, 3)]))) return 1;
    return 0;
}
pub fn stbtt__find_table(arg_data: [*c]stbtt_uint8, arg_fontstart: stbtt_uint32, arg_tag: [*c]const u8) callconv(.c) stbtt_uint32 {
    var data = arg_data;
    _ = &data;
    var fontstart = arg_fontstart;
    _ = &fontstart;
    var tag = arg_tag;
    _ = &tag;
    var num_tables: stbtt_int32 = ttUSHORT((data + fontstart) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4))))));
    _ = &num_tables;
    var tabledir: stbtt_uint32 = fontstart +% @as(stbtt_uint32, 12);
    _ = &tabledir;
    var i: stbtt_int32 = undefined;
    _ = &i;
    {
        i = 0;
        while (i < num_tables) : (i += 1) {
            var loc: stbtt_uint32 = tabledir +% @as(stbtt_uint32, @bitCast(@as(c_int, @as(c_int, 16) * i)));
            _ = &loc;
            if ((((@as(c_int, ((data + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 0))))))[@as(c_int, 0)]) == @as(c_int, tag[@as(c_int, 0)])) and (@as(c_int, ((data + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 0))))))[@as(c_int, 1)]) == @as(c_int, tag[@as(c_int, 1)]))) and (@as(c_int, ((data + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 0))))))[@as(c_int, 2)]) == @as(c_int, tag[@as(c_int, 2)]))) and (@as(c_int, ((data + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 0))))))[@as(c_int, 3)]) == @as(c_int, tag[@as(c_int, 3)]))) return ttULONG((data + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 8))))));
        }
    }
    return 0;
}
pub fn stbtt_GetFontOffsetForIndex_internal(arg_font_collection: [*c]u8, arg_index_1: c_int) callconv(.c) c_int {
    var font_collection = arg_font_collection;
    _ = &font_collection;
    var index_1 = arg_index_1;
    _ = &index_1;
    if (stbtt__isfont(font_collection) != 0) return if (index_1 == @as(c_int, 0)) @as(c_int, 0) else -@as(c_int, 1);
    if ((((@as(c_int, font_collection[@as(c_int, 0)]) == @as(c_int, "ttcf"[@as(c_int, 0)])) and (@as(c_int, font_collection[@as(c_int, 1)]) == @as(c_int, "ttcf"[@as(c_int, 1)]))) and (@as(c_int, font_collection[@as(c_int, 2)]) == @as(c_int, "ttcf"[@as(c_int, 2)]))) and (@as(c_int, font_collection[@as(c_int, 3)]) == @as(c_int, "ttcf"[@as(c_int, 3)]))) {
        if ((ttULONG(font_collection + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4)))))) == @as(stbtt_uint32, 65536)) or (ttULONG(font_collection + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4)))))) == @as(stbtt_uint32, 131072))) {
            var n: stbtt_int32 = ttLONG(font_collection + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 8))))));
            _ = &n;
            if (index_1 >= n) return -@as(c_int, 1);
            return @bitCast(@as(c_uint, @truncate(ttULONG((font_collection + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 12)))))) + @as(usize, @bitCast(@as(isize, @intCast(index_1 * @as(c_int, 4)))))))));
        }
    }
    return -@as(c_int, 1);
}
pub fn stbtt_GetNumberOfFonts_internal(arg_font_collection: [*c]u8) callconv(.c) c_int {
    var font_collection = arg_font_collection;
    _ = &font_collection;
    if (stbtt__isfont(font_collection) != 0) return 1;
    if ((((@as(c_int, font_collection[@as(c_int, 0)]) == @as(c_int, "ttcf"[@as(c_int, 0)])) and (@as(c_int, font_collection[@as(c_int, 1)]) == @as(c_int, "ttcf"[@as(c_int, 1)]))) and (@as(c_int, font_collection[@as(c_int, 2)]) == @as(c_int, "ttcf"[@as(c_int, 2)]))) and (@as(c_int, font_collection[@as(c_int, 3)]) == @as(c_int, "ttcf"[@as(c_int, 3)]))) {
        if ((ttULONG(font_collection + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4)))))) == @as(stbtt_uint32, 65536)) or (ttULONG(font_collection + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4)))))) == @as(stbtt_uint32, 131072))) {
            return ttLONG(font_collection + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 8))))));
        }
    }
    return 0;
}
pub fn stbtt__get_subrs(arg_cff: stbtt__buf, arg_fontdict: stbtt__buf) callconv(.c) stbtt__buf {
    var cff = arg_cff;
    _ = &cff;
    var fontdict = arg_fontdict;
    _ = &fontdict;
    var subrsoff: stbtt_uint32 = 0;
    _ = &subrsoff;
    var private_loc: [2]stbtt_uint32 = [2]stbtt_uint32{
        0,
        0,
    };
    _ = &private_loc;
    var pdict: stbtt__buf = undefined;
    _ = &pdict;
    stbtt__dict_get_ints(&fontdict, 18, 2, @ptrCast(@alignCast(&private_loc)));
    if (!(private_loc[@as(c_int, 1)] != 0) or !(private_loc[@as(c_int, 0)] != 0)) return stbtt__new_buf(null, 0);
    pdict = stbtt__buf_range(&cff, @bitCast(@as(c_uint, @truncate(private_loc[@as(c_int, 1)]))), @bitCast(@as(c_uint, @truncate(private_loc[@as(c_int, 0)]))));
    stbtt__dict_get_ints(&pdict, 19, 1, &subrsoff);
    if (!(subrsoff != 0)) return stbtt__new_buf(null, 0);
    stbtt__buf_seek(&cff, @bitCast(@as(c_uint, @truncate(private_loc[@as(c_int, 1)] +% subrsoff))));
    return stbtt__cff_get_index(&cff);
}
pub fn stbtt__get_svg(arg_info: [*c]stbtt_fontinfo) callconv(.c) c_int {
    var info = arg_info;
    _ = &info;
    var t: stbtt_uint32 = undefined;
    _ = &t;
    if (info.*.svg < @as(c_int, 0)) {
        t = stbtt__find_table(info.*.data, @bitCast(@as(c_int, info.*.fontstart)), "SVG ");
        if (t != 0) {
            var offset: stbtt_uint32 = ttULONG((info.*.data + t) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))));
            _ = &offset;
            info.*.svg = @bitCast(@as(c_uint, @truncate(t +% offset)));
        } else {
            info.*.svg = 0;
        }
    }
    return info.*.svg;
}
pub fn stbtt_InitFont_internal(arg_info: [*c]stbtt_fontinfo, arg_data: [*c]u8, arg_fontstart: c_int) callconv(.c) c_int {
    var info = arg_info;
    _ = &info;
    var data = arg_data;
    _ = &data;
    var fontstart = arg_fontstart;
    _ = &fontstart;
    var cmap: stbtt_uint32 = undefined;
    _ = &cmap;
    var t: stbtt_uint32 = undefined;
    _ = &t;
    var i: stbtt_int32 = undefined;
    _ = &i;
    var numTables: stbtt_int32 = undefined;
    _ = &numTables;
    info.*.data = data;
    info.*.fontstart = fontstart;
    info.*.cff = stbtt__new_buf(null, 0);
    cmap = stbtt__find_table(data, @bitCast(@as(c_int, fontstart)), "cmap");
    info.*.loca = @bitCast(@as(c_uint, @truncate(stbtt__find_table(data, @bitCast(@as(c_int, fontstart)), "loca"))));
    info.*.head = @bitCast(@as(c_uint, @truncate(stbtt__find_table(data, @bitCast(@as(c_int, fontstart)), "head"))));
    info.*.glyf = @bitCast(@as(c_uint, @truncate(stbtt__find_table(data, @bitCast(@as(c_int, fontstart)), "glyf"))));
    info.*.hhea = @bitCast(@as(c_uint, @truncate(stbtt__find_table(data, @bitCast(@as(c_int, fontstart)), "hhea"))));
    info.*.hmtx = @bitCast(@as(c_uint, @truncate(stbtt__find_table(data, @bitCast(@as(c_int, fontstart)), "hmtx"))));
    info.*.kern = @bitCast(@as(c_uint, @truncate(stbtt__find_table(data, @bitCast(@as(c_int, fontstart)), "kern"))));
    info.*.gpos = @bitCast(@as(c_uint, @truncate(stbtt__find_table(data, @bitCast(@as(c_int, fontstart)), "GPOS"))));
    if (((!(cmap != 0) or !(info.*.head != 0)) or !(info.*.hhea != 0)) or !(info.*.hmtx != 0)) return 0;
    if (info.*.glyf != 0) {
        if (!(info.*.loca != 0)) return 0;
    } else {
        var b: stbtt__buf = undefined;
        _ = &b;
        var topdict: stbtt__buf = undefined;
        _ = &topdict;
        var topdictidx: stbtt__buf = undefined;
        _ = &topdictidx;
        var cstype: stbtt_uint32 = 2;
        _ = &cstype;
        var charstrings: stbtt_uint32 = 0;
        _ = &charstrings;
        var fdarrayoff: stbtt_uint32 = 0;
        _ = &fdarrayoff;
        var fdselectoff: stbtt_uint32 = 0;
        _ = &fdselectoff;
        var cff: stbtt_uint32 = undefined;
        _ = &cff;
        cff = stbtt__find_table(data, @bitCast(@as(c_int, fontstart)), "CFF ");
        if (!(cff != 0)) return 0;
        info.*.fontdicts = stbtt__new_buf(null, 0);
        info.*.fdselect = stbtt__new_buf(null, 0);
        info.*.cff = stbtt__new_buf(@ptrCast(@alignCast(data + cff)), @bitCast(@as(c_long, (@as(c_int, 512) * @as(c_int, 1024)) * @as(c_int, 1024))));
        b = info.*.cff;
        stbtt__buf_skip(&b, 2);
        stbtt__buf_seek(&b, stbtt__buf_get8(&b));
        _ = stbtt__cff_get_index(&b);
        topdictidx = stbtt__cff_get_index(&b);
        topdict = stbtt__cff_index_get(topdictidx, 0);
        _ = stbtt__cff_get_index(&b);
        info.*.gsubrs = stbtt__cff_get_index(&b);
        stbtt__dict_get_ints(&topdict, 17, 1, &charstrings);
        stbtt__dict_get_ints(&topdict, @as(c_int, 256) | @as(c_int, 6), 1, &cstype);
        stbtt__dict_get_ints(&topdict, @as(c_int, 256) | @as(c_int, 36), 1, &fdarrayoff);
        stbtt__dict_get_ints(&topdict, @as(c_int, 256) | @as(c_int, 37), 1, &fdselectoff);
        info.*.subrs = stbtt__get_subrs(b, topdict);
        if (cstype != @as(stbtt_uint32, 2)) return 0;
        if (charstrings == @as(stbtt_uint32, 0)) return 0;
        if (fdarrayoff != 0) {
            if (!(fdselectoff != 0)) return 0;
            stbtt__buf_seek(&b, @bitCast(@as(c_uint, @truncate(fdarrayoff))));
            info.*.fontdicts = stbtt__cff_get_index(&b);
            info.*.fdselect = stbtt__buf_range(&b, @bitCast(@as(c_uint, @truncate(fdselectoff))), @bitCast(@as(c_uint, @truncate(@as(stbtt_uint32, @bitCast(@as(c_int, b.size))) -% fdselectoff))));
        }
        stbtt__buf_seek(&b, @bitCast(@as(c_uint, @truncate(charstrings))));
        info.*.charstrings = stbtt__cff_get_index(&b);
    }
    t = stbtt__find_table(data, @bitCast(@as(c_int, fontstart)), "maxp");
    if (t != 0) {
        info.*.numGlyphs = ttUSHORT((data + t) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4))))));
    } else {
        info.*.numGlyphs = 65535;
    }
    info.*.svg = -@as(c_int, 1);
    numTables = ttUSHORT((data + cmap) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))));
    info.*.index_map = 0;
    {
        i = 0;
        while (i < numTables) : (i += 1) {
            var encoding_record: stbtt_uint32 = (cmap +% @as(stbtt_uint32, 4)) +% @as(stbtt_uint32, @bitCast(@as(c_int, @as(c_int, 8) * i)));
            _ = &encoding_record;
            while (true) {
                switch (@as(c_int, ttUSHORT(data + encoding_record))) {
                    STBTT_PLATFORM_ID_MICROSOFT => {
                        while (true) {
                            switch (@as(c_int, ttUSHORT((data + encoding_record) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2)))))))) {
                                STBTT_MS_EID_UNICODE_BMP, STBTT_MS_EID_UNICODE_FULL => {
                                    info.*.index_map = @bitCast(@as(c_uint, @truncate(cmap +% ttULONG((data + encoding_record) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4)))))))));
                                    break;
                                },
                                else => {},
                            }
                            break;
                        }
                        break;
                    },
                    STBTT_PLATFORM_ID_UNICODE => {
                        info.*.index_map = @bitCast(@as(c_uint, @truncate(cmap +% ttULONG((data + encoding_record) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4)))))))));
                        break;
                    },
                    else => {},
                }
                break;
            }
        }
    }
    if (info.*.index_map == @as(c_int, 0)) return 0;
    info.*.indexToLocFormat = ttUSHORT((data + @as(usize, @bitCast(@as(isize, @intCast(info.*.head))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 50))))));
    return 1;
}
pub fn stbtt_setvertex(arg_v: [*c]stbtt_vertex, arg_type: stbtt_uint8, arg_x: stbtt_int32, arg_y: stbtt_int32, arg_cx: stbtt_int32, arg_cy: stbtt_int32) callconv(.c) void {
    var v = arg_v;
    _ = &v;
    var @"type" = arg_type;
    _ = &@"type";
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var cx = arg_cx;
    _ = &cx;
    var cy = arg_cy;
    _ = &cy;
    v.*.type = @"type";
    v.*.x = @truncate(x);
    v.*.y = @truncate(y);
    v.*.cx = @truncate(cx);
    v.*.cy = @truncate(cy);
}
pub fn stbtt__GetGlyfOffset(arg_info: [*c]const stbtt_fontinfo, arg_glyph_index: c_int) callconv(.c) c_int {
    var info = arg_info;
    _ = &info;
    var glyph_index = arg_glyph_index;
    _ = &glyph_index;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [47:0]u8 = "int stbtt__GetGlyfOffset(stbtt_fontinfo *, int)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    var g1: c_int = undefined;
    _ = &g1;
    var g2: c_int = undefined;
    _ = &g2;
    _ = @sizeOf(@TypeOf(if (!(info.*.cff.size != 0)) @as(c_int, 1) else @as(c_int, 0)));
    {
        if (!(info.*.cff.size != 0)) {} else {
            __assert_fail("!info->cff.size", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 1607, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
        }
    }
    if (glyph_index >= info.*.numGlyphs) return -@as(c_int, 1);
    if (info.*.indexToLocFormat >= @as(c_int, 2)) return -@as(c_int, 1);
    if (info.*.indexToLocFormat == @as(c_int, 0)) {
        g1 = info.*.glyf + (@as(c_int, ttUSHORT((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.loca))))) + @as(usize, @bitCast(@as(isize, @intCast(glyph_index * @as(c_int, 2))))))) * @as(c_int, 2));
        g2 = info.*.glyf + (@as(c_int, ttUSHORT(((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.loca))))) + @as(usize, @bitCast(@as(isize, @intCast(glyph_index * @as(c_int, 2)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))))) * @as(c_int, 2));
    } else {
        g1 = @bitCast(@as(c_uint, @truncate(@as(stbtt_uint32, @bitCast(@as(c_int, info.*.glyf))) +% ttULONG((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.loca))))) + @as(usize, @bitCast(@as(isize, @intCast(glyph_index * @as(c_int, 4)))))))));
        g2 = @bitCast(@as(c_uint, @truncate(@as(stbtt_uint32, @bitCast(@as(c_int, info.*.glyf))) +% ttULONG(((info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.loca))))) + @as(usize, @bitCast(@as(isize, @intCast(glyph_index * @as(c_int, 4)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4)))))))));
    }
    return if (g1 == g2) -@as(c_int, 1) else g1;
}
pub fn stbtt__GetGlyphInfoT2(arg_info: [*c]const stbtt_fontinfo, arg_glyph_index: c_int, arg_x0: [*c]c_int, arg_y0_1: [*c]c_int, arg_x1: [*c]c_int, arg_y1_2: [*c]c_int) callconv(.c) c_int {
    var info = arg_info;
    _ = &info;
    var glyph_index = arg_glyph_index;
    _ = &glyph_index;
    var x0 = arg_x0;
    _ = &x0;
    var y0_1 = arg_y0_1;
    _ = &y0_1;
    var x1 = arg_x1;
    _ = &x1;
    var y1_2 = arg_y1_2;
    _ = &y1_2;
    var c: stbtt__csctx = stbtt__csctx{
        .bounds = 1,
        .started = 0,
        .first_x = @floatFromInt(@as(c_int, 0)),
        .first_y = @floatFromInt(@as(c_int, 0)),
        .x = @floatFromInt(@as(c_int, 0)),
        .y = @floatFromInt(@as(c_int, 0)),
        .min_x = 0,
        .max_x = 0,
        .min_y = 0,
        .max_y = 0,
        .pvertices = null,
        .num_vertices = 0,
    };
    _ = &c;
    var r: c_int = stbtt__run_charstring(info, glyph_index, &c);
    _ = &r;
    if (x0 != null) {
        x0.* = if (r != 0) c.min_x else @as(c_int, 0);
    }
    if (y0_1 != null) {
        y0_1.* = if (r != 0) c.min_y else @as(c_int, 0);
    }
    if (x1 != null) {
        x1.* = if (r != 0) c.max_x else @as(c_int, 0);
    }
    if (y1_2 != null) {
        y1_2.* = if (r != 0) c.max_y else @as(c_int, 0);
    }
    return if (r != 0) c.num_vertices else @as(c_int, 0);
}
pub fn stbtt__close_shape(arg_vertices: [*c]stbtt_vertex, arg_num_vertices: c_int, arg_was_off: c_int, arg_start_off: c_int, arg_sx: stbtt_int32, arg_sy: stbtt_int32, arg_scx: stbtt_int32, arg_scy: stbtt_int32, arg_cx: stbtt_int32, arg_cy: stbtt_int32) callconv(.c) c_int {
    var vertices = arg_vertices;
    _ = &vertices;
    var num_vertices = arg_num_vertices;
    _ = &num_vertices;
    var was_off = arg_was_off;
    _ = &was_off;
    var start_off = arg_start_off;
    _ = &start_off;
    var sx = arg_sx;
    _ = &sx;
    var sy = arg_sy;
    _ = &sy;
    var scx = arg_scx;
    _ = &scx;
    var scy = arg_scy;
    _ = &scy;
    var cx = arg_cx;
    _ = &cx;
    var cy = arg_cy;
    _ = &cy;
    if (start_off != 0) {
        if (was_off != 0) {
            stbtt_setvertex(&vertices[
                @bitCast(@as(isize, @intCast(blk: {
                    const ref = &num_vertices;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                })))
            ], STBTT_vcurve, (cx + scx) >> @intCast(@as(c_int, 1)), (cy + scy) >> @intCast(@as(c_int, 1)), cx, cy);
        }
        stbtt_setvertex(&vertices[
            @bitCast(@as(isize, @intCast(blk: {
                const ref = &num_vertices;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            })))
        ], STBTT_vcurve, sx, sy, scx, scy);
    } else {
        if (was_off != 0) {
            stbtt_setvertex(&vertices[
                @bitCast(@as(isize, @intCast(blk: {
                    const ref = &num_vertices;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                })))
            ], STBTT_vcurve, sx, sy, cx, cy);
        } else {
            stbtt_setvertex(&vertices[
                @bitCast(@as(isize, @intCast(blk: {
                    const ref = &num_vertices;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                })))
            ], STBTT_vline, sx, sy, 0, 0);
        }
    }
    return num_vertices;
}
pub fn stbtt__GetGlyphShapeTT(arg_info: [*c]const stbtt_fontinfo, arg_glyph_index: c_int, arg_pvertices: [*c][*c]stbtt_vertex) callconv(.c) c_int {
    var info = arg_info;
    _ = &info;
    var glyph_index = arg_glyph_index;
    _ = &glyph_index;
    var pvertices = arg_pvertices;
    _ = &pvertices;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [66:0]u8 = "int stbtt__GetGlyphShapeTT(stbtt_fontinfo *, int, stbtt_vertex **)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    var numberOfContours: stbtt_int16 = undefined;
    _ = &numberOfContours;
    var endPtsOfContours: [*c]stbtt_uint8 = undefined;
    _ = &endPtsOfContours;
    var data: [*c]stbtt_uint8 = info.*.data;
    _ = &data;
    var vertices: [*c]stbtt_vertex = null;
    _ = &vertices;
    var num_vertices: c_int = 0;
    _ = &num_vertices;
    var g: c_int = stbtt__GetGlyfOffset(info, glyph_index);
    _ = &g;
    pvertices.* = null;
    if (g < @as(c_int, 0)) return 0;
    numberOfContours = ttSHORT(data + @as(usize, @bitCast(@as(isize, @intCast(g)))));
    if (@as(c_int, numberOfContours) > @as(c_int, 0)) {
        var flags: stbtt_uint8 = 0;
        _ = &flags;
        var flagcount: stbtt_uint8 = undefined;
        _ = &flagcount;
        var ins: stbtt_int32 = undefined;
        _ = &ins;
        var i: stbtt_int32 = undefined;
        _ = &i;
        var j: stbtt_int32 = 0;
        _ = &j;
        var m: stbtt_int32 = undefined;
        _ = &m;
        var n: stbtt_int32 = undefined;
        _ = &n;
        var next_move: stbtt_int32 = undefined;
        _ = &next_move;
        var was_off: stbtt_int32 = 0;
        _ = &was_off;
        var off: stbtt_int32 = undefined;
        _ = &off;
        var start_off: stbtt_int32 = 0;
        _ = &start_off;
        var x: stbtt_int32 = undefined;
        _ = &x;
        var y: stbtt_int32 = undefined;
        _ = &y;
        var cx: stbtt_int32 = undefined;
        _ = &cx;
        var cy: stbtt_int32 = undefined;
        _ = &cy;
        var sx: stbtt_int32 = undefined;
        _ = &sx;
        var sy: stbtt_int32 = undefined;
        _ = &sy;
        var scx: stbtt_int32 = undefined;
        _ = &scx;
        var scy: stbtt_int32 = undefined;
        _ = &scy;
        var points: [*c]stbtt_uint8 = undefined;
        _ = &points;
        endPtsOfContours = (data + @as(usize, @bitCast(@as(isize, @intCast(g))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 10)))));
        ins = ttUSHORT(((data + @as(usize, @bitCast(@as(isize, @intCast(g))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 10)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, numberOfContours) * @as(c_int, 2))))));
        points = ((((data + @as(usize, @bitCast(@as(isize, @intCast(g))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 10)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, numberOfContours) * @as(c_int, 2)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2)))))) + @as(usize, @bitCast(@as(isize, @intCast(ins))));
        n = @as(c_int, 1) + @as(c_int, ttUSHORT((endPtsOfContours + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, numberOfContours) * @as(c_int, 2)))))) - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2)))))));
        m = n + (@as(c_int, 2) * @as(c_int, numberOfContours));
        vertices = @ptrCast(@alignCast(blk: {
            _ = info.*.userdata;
            break :blk malloc(@as(c_ulong, @bitCast(@as(c_long, m))) *% @sizeOf(@TypeOf(vertices[@as(c_int, 0)])));
        }));
        if (vertices == @as([*c]stbtt_vertex, @ptrFromInt(@as(usize, @intCast(@as(c_int, 0)))))) return 0;
        next_move = 0;
        flagcount = 0;
        off = m - n;
        {
            i = 0;
            while (i < n) : (i += 1) {
                if (@as(c_int, flagcount) == @as(c_int, 0)) {
                    flags = (blk: {
                        const ref = &points;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    }).*;
                    if ((@as(c_int, flags) & @as(c_int, 8)) != 0) {
                        flagcount = (blk: {
                            const ref = &points;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk tmp;
                        }).*;
                    }
                } else {
                    flagcount -= 1;
                }
                vertices[@bitCast(@as(isize, @intCast(off + i)))].type = flags;
            }
        }
        x = 0;
        {
            i = 0;
            while (i < n) : (i += 1) {
                flags = vertices[@bitCast(@as(isize, @intCast(off + i)))].type;
                if ((@as(c_int, flags) & @as(c_int, 2)) != 0) {
                    var dx: stbtt_int16 = (blk: {
                        const ref = &points;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    }).*;
                    _ = &dx;
                    x += if ((@as(c_int, flags) & @as(c_int, 16)) != 0) @as(c_int, dx) else -@as(c_int, dx);
                } else {
                    if (!((@as(c_int, flags) & @as(c_int, 16)) != 0)) {
                        x = x + @as(c_int, @as(stbtt_int16, @truncate((@as(c_int, points[@as(c_int, 0)]) * @as(c_int, 256)) + @as(c_int, points[@as(c_int, 1)]))));
                        points += @as(usize, @bitCast(@as(isize, @intCast(2))));
                    }
                }
                vertices[@bitCast(@as(isize, @intCast(off + i)))].x = @truncate(x);
            }
        }
        y = 0;
        {
            i = 0;
            while (i < n) : (i += 1) {
                flags = vertices[@bitCast(@as(isize, @intCast(off + i)))].type;
                if ((@as(c_int, flags) & @as(c_int, 4)) != 0) {
                    var dy: stbtt_int16 = (blk: {
                        const ref = &points;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    }).*;
                    _ = &dy;
                    y += if ((@as(c_int, flags) & @as(c_int, 32)) != 0) @as(c_int, dy) else -@as(c_int, dy);
                } else {
                    if (!((@as(c_int, flags) & @as(c_int, 32)) != 0)) {
                        y = y + @as(c_int, @as(stbtt_int16, @truncate((@as(c_int, points[@as(c_int, 0)]) * @as(c_int, 256)) + @as(c_int, points[@as(c_int, 1)]))));
                        points += @as(usize, @bitCast(@as(isize, @intCast(2))));
                    }
                }
                vertices[@bitCast(@as(isize, @intCast(off + i)))].y = @truncate(y);
            }
        }
        num_vertices = 0;
        sx = blk: {
            const tmp = blk_1: {
                const tmp_2 = blk_2: {
                    const tmp_3 = blk_3: {
                        const tmp_4 = blk_4: {
                            const tmp_5 = @as(c_int, 0);
                            scy = tmp_5;
                            break :blk_4 tmp_5;
                        };
                        scx = tmp_4;
                        break :blk_3 tmp_4;
                    };
                    cy = tmp_3;
                    break :blk_2 tmp_3;
                };
                cx = tmp_2;
                break :blk_1 tmp_2;
            };
            sy = tmp;
            break :blk tmp;
        };
        {
            i = 0;
            while (i < n) : (i += 1) {
                flags = vertices[@bitCast(@as(isize, @intCast(off + i)))].type;
                x = vertices[@bitCast(@as(isize, @intCast(off + i)))].x;
                y = vertices[@bitCast(@as(isize, @intCast(off + i)))].y;
                if (next_move == i) {
                    if (i != @as(c_int, 0)) {
                        num_vertices = stbtt__close_shape(vertices, num_vertices, was_off, start_off, sx, sy, scx, scy, cx, cy);
                    }
                    start_off = @intFromBool(!((@as(c_int, flags) & @as(c_int, 1)) != 0));
                    if (start_off != 0) {
                        scx = x;
                        scy = y;
                        if (!((@as(c_int, vertices[@bitCast(@as(isize, @intCast((off + i) + @as(c_int, 1))))].type) & @as(c_int, 1)) != 0)) {
                            sx = (x + @as(stbtt_int32, vertices[@bitCast(@as(isize, @intCast((off + i) + @as(c_int, 1))))].x)) >> @intCast(@as(c_int, 1));
                            sy = (y + @as(stbtt_int32, vertices[@bitCast(@as(isize, @intCast((off + i) + @as(c_int, 1))))].y)) >> @intCast(@as(c_int, 1));
                        } else {
                            sx = vertices[@bitCast(@as(isize, @intCast((off + i) + @as(c_int, 1))))].x;
                            sy = vertices[@bitCast(@as(isize, @intCast((off + i) + @as(c_int, 1))))].y;
                            i += 1;
                        }
                    } else {
                        sx = x;
                        sy = y;
                    }
                    stbtt_setvertex(&vertices[
                        @bitCast(@as(isize, @intCast(blk: {
                            const ref = &num_vertices;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk tmp;
                        })))
                    ], STBTT_vmove, sx, sy, 0, 0);
                    was_off = 0;
                    next_move = @as(c_int, 1) + @as(c_int, ttUSHORT(endPtsOfContours + @as(usize, @bitCast(@as(isize, @intCast(j * @as(c_int, 2)))))));
                    j += 1;
                } else {
                    if (!((@as(c_int, flags) & @as(c_int, 1)) != 0)) {
                        if (was_off != 0) {
                            stbtt_setvertex(&vertices[
                                @bitCast(@as(isize, @intCast(blk: {
                                    const ref = &num_vertices;
                                    const tmp = ref.*;
                                    ref.* += 1;
                                    break :blk tmp;
                                })))
                            ], STBTT_vcurve, (cx + x) >> @intCast(@as(c_int, 1)), (cy + y) >> @intCast(@as(c_int, 1)), cx, cy);
                        }
                        cx = x;
                        cy = y;
                        was_off = 1;
                    } else {
                        if (was_off != 0) {
                            stbtt_setvertex(&vertices[
                                @bitCast(@as(isize, @intCast(blk: {
                                    const ref = &num_vertices;
                                    const tmp = ref.*;
                                    ref.* += 1;
                                    break :blk tmp;
                                })))
                            ], STBTT_vcurve, x, y, cx, cy);
                        } else {
                            stbtt_setvertex(&vertices[
                                @bitCast(@as(isize, @intCast(blk: {
                                    const ref = &num_vertices;
                                    const tmp = ref.*;
                                    ref.* += 1;
                                    break :blk tmp;
                                })))
                            ], STBTT_vline, x, y, 0, 0);
                        }
                        was_off = 0;
                    }
                }
            }
        }
        num_vertices = stbtt__close_shape(vertices, num_vertices, was_off, start_off, sx, sy, scx, scy, cx, cy);
    } else if (@as(c_int, numberOfContours) < @as(c_int, 0)) {
        var more: c_int = 1;
        _ = &more;
        var comp: [*c]stbtt_uint8 = (data + @as(usize, @bitCast(@as(isize, @intCast(g))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 10)))));
        _ = &comp;
        num_vertices = 0;
        vertices = null;
        while (more != 0) {
            var flags: stbtt_uint16 = undefined;
            _ = &flags;
            var gidx: stbtt_uint16 = undefined;
            _ = &gidx;
            var comp_num_verts: c_int = 0;
            _ = &comp_num_verts;
            var i: c_int = undefined;
            _ = &i;
            var comp_verts: [*c]stbtt_vertex = null;
            _ = &comp_verts;
            var tmp: [*c]stbtt_vertex = null;
            _ = &tmp;
            var mtx: [6]f32 = [6]f32{
                @floatFromInt(@as(c_int, 1)),
                @floatFromInt(@as(c_int, 0)),
                @floatFromInt(@as(c_int, 0)),
                @floatFromInt(@as(c_int, 1)),
                @floatFromInt(@as(c_int, 0)),
                @floatFromInt(@as(c_int, 0)),
            };
            _ = &mtx;
            var m: f32 = undefined;
            _ = &m;
            var n: f32 = undefined;
            _ = &n;
            flags = @bitCast(@as(c_short, ttSHORT(comp)));
            comp += @as(usize, @bitCast(@as(isize, @intCast(2))));
            gidx = @bitCast(@as(c_short, ttSHORT(comp)));
            comp += @as(usize, @bitCast(@as(isize, @intCast(2))));
            if ((@as(c_int, flags) & @as(c_int, 2)) != 0) {
                if ((@as(c_int, flags) & @as(c_int, 1)) != 0) {
                    mtx[@as(c_int, 4)] = @floatFromInt(ttSHORT(comp));
                    comp += @as(usize, @bitCast(@as(isize, @intCast(2))));
                    mtx[@as(c_int, 5)] = @floatFromInt(ttSHORT(comp));
                    comp += @as(usize, @bitCast(@as(isize, @intCast(2))));
                } else {
                    mtx[@as(c_int, 4)] = @floatFromInt(@as([*c]stbtt_int8, @ptrCast(@alignCast(comp))).*);
                    comp += @as(usize, @bitCast(@as(isize, @intCast(1))));
                    mtx[@as(c_int, 5)] = @floatFromInt(@as([*c]stbtt_int8, @ptrCast(@alignCast(comp))).*);
                    comp += @as(usize, @bitCast(@as(isize, @intCast(1))));
                }
            } else {
                _ = @sizeOf(@TypeOf(if (@as(c_int, 0) != 0) @as(c_int, 1) else @as(c_int, 0)));
                {
                    if (false) {} else {
                        __assert_fail("0", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 1838, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
                    }
                }
            }
            if ((@as(c_int, flags) & (@as(c_int, 1) << @intCast(@as(c_int, 3)))) != 0) {
                mtx[@as(c_int, 0)] = blk: {
                    const tmp_1 = @as(f32, @floatFromInt(@as(c_int, ttSHORT(comp)))) / @as(f32, 16384.0);
                    mtx[@as(c_int, 3)] = tmp_1;
                    break :blk tmp_1;
                };
                comp += @as(usize, @bitCast(@as(isize, @intCast(2))));
                mtx[@as(c_int, 1)] = blk: {
                    const tmp_1 = @as(f32, @floatFromInt(@as(c_int, 0)));
                    mtx[@as(c_int, 2)] = tmp_1;
                    break :blk tmp_1;
                };
            } else if ((@as(c_int, flags) & (@as(c_int, 1) << @intCast(@as(c_int, 6)))) != 0) {
                mtx[@as(c_int, 0)] = @as(f32, @floatFromInt(@as(c_int, ttSHORT(comp)))) / @as(f32, 16384.0);
                comp += @as(usize, @bitCast(@as(isize, @intCast(2))));
                mtx[@as(c_int, 1)] = blk: {
                    const tmp_1 = @as(f32, @floatFromInt(@as(c_int, 0)));
                    mtx[@as(c_int, 2)] = tmp_1;
                    break :blk tmp_1;
                };
                mtx[@as(c_int, 3)] = @as(f32, @floatFromInt(@as(c_int, ttSHORT(comp)))) / @as(f32, 16384.0);
                comp += @as(usize, @bitCast(@as(isize, @intCast(2))));
            } else if ((@as(c_int, flags) & (@as(c_int, 1) << @intCast(@as(c_int, 7)))) != 0) {
                mtx[@as(c_int, 0)] = @as(f32, @floatFromInt(@as(c_int, ttSHORT(comp)))) / @as(f32, 16384.0);
                comp += @as(usize, @bitCast(@as(isize, @intCast(2))));
                mtx[@as(c_int, 1)] = @as(f32, @floatFromInt(@as(c_int, ttSHORT(comp)))) / @as(f32, 16384.0);
                comp += @as(usize, @bitCast(@as(isize, @intCast(2))));
                mtx[@as(c_int, 2)] = @as(f32, @floatFromInt(@as(c_int, ttSHORT(comp)))) / @as(f32, 16384.0);
                comp += @as(usize, @bitCast(@as(isize, @intCast(2))));
                mtx[@as(c_int, 3)] = @as(f32, @floatFromInt(@as(c_int, ttSHORT(comp)))) / @as(f32, 16384.0);
                comp += @as(usize, @bitCast(@as(isize, @intCast(2))));
            }
            m = @floatCast(sqrt(@floatCast((mtx[@as(c_int, 0)] * mtx[@as(c_int, 0)]) + (mtx[@as(c_int, 1)] * mtx[@as(c_int, 1)]))));
            n = @floatCast(sqrt(@floatCast((mtx[@as(c_int, 2)] * mtx[@as(c_int, 2)]) + (mtx[@as(c_int, 3)] * mtx[@as(c_int, 3)]))));
            comp_num_verts = stbtt_GetGlyphShape(info, gidx, &comp_verts);
            if (comp_num_verts > @as(c_int, 0)) {
                {
                    i = 0;
                    while (i < comp_num_verts) : (i += 1) {
                        var v: [*c]stbtt_vertex = &comp_verts[@bitCast(@as(isize, @intCast(i)))];
                        _ = &v;
                        var x: c_short = undefined;
                        _ = &x;
                        var y: c_short = undefined;
                        _ = &y;
                        x = v.*.x;
                        y = v.*.y;
                        v.*.x = @intFromFloat(m * (((mtx[@as(c_int, 0)] * @as(f32, @floatFromInt(@as(c_int, x)))) + (mtx[@as(c_int, 2)] * @as(f32, @floatFromInt(@as(c_int, y))))) + mtx[@as(c_int, 4)]));
                        v.*.y = @intFromFloat(n * (((mtx[@as(c_int, 1)] * @as(f32, @floatFromInt(@as(c_int, x)))) + (mtx[@as(c_int, 3)] * @as(f32, @floatFromInt(@as(c_int, y))))) + mtx[@as(c_int, 5)]));
                        x = v.*.cx;
                        y = v.*.cy;
                        v.*.cx = @intFromFloat(m * (((mtx[@as(c_int, 0)] * @as(f32, @floatFromInt(@as(c_int, x)))) + (mtx[@as(c_int, 2)] * @as(f32, @floatFromInt(@as(c_int, y))))) + mtx[@as(c_int, 4)]));
                        v.*.cy = @intFromFloat(n * (((mtx[@as(c_int, 1)] * @as(f32, @floatFromInt(@as(c_int, x)))) + (mtx[@as(c_int, 3)] * @as(f32, @floatFromInt(@as(c_int, y))))) + mtx[@as(c_int, 5)]));
                    }
                }
                tmp = @ptrCast(@alignCast(blk: {
                    _ = info.*.userdata;
                    break :blk malloc(@as(c_ulong, @bitCast(@as(c_long, num_vertices + comp_num_verts))) *% @sizeOf(stbtt_vertex));
                }));
                if (!(tmp != null)) {
                    if (vertices != null) {
                        _ = info.*.userdata;
                        free(@ptrCast(@alignCast(vertices)));
                    }
                    if (comp_verts != null) {
                        _ = info.*.userdata;
                        free(@ptrCast(@alignCast(comp_verts)));
                    }
                    return 0;
                }
                if ((num_vertices > @as(c_int, 0)) and (vertices != null)) {
                    _ = memcpy(@ptrCast(@alignCast(tmp)), @ptrCast(@alignCast(vertices)), @as(c_ulong, @bitCast(@as(c_long, num_vertices))) *% @sizeOf(stbtt_vertex));
                }
                _ = memcpy(@ptrCast(@alignCast(tmp + @as(usize, @bitCast(@as(isize, @intCast(num_vertices)))))), @ptrCast(@alignCast(comp_verts)), @as(c_ulong, @bitCast(@as(c_long, comp_num_verts))) *% @sizeOf(stbtt_vertex));
                if (vertices != null) {
                    _ = info.*.userdata;
                    free(@ptrCast(@alignCast(vertices)));
                }
                vertices = tmp;
                _ = info.*.userdata;
                free(@ptrCast(@alignCast(comp_verts)));
                num_vertices += comp_num_verts;
            }
            more = @as(c_int, flags) & (@as(c_int, 1) << @intCast(@as(c_int, 5)));
        }
    } else {}
    pvertices.* = vertices;
    return num_vertices;
}
pub const stbtt__csctx = extern struct {
    bounds: c_int = 0,
    started: c_int = 0,
    first_x: f32 = 0,
    first_y: f32 = 0,
    x: f32 = 0,
    y: f32 = 0,
    min_x: stbtt_int32 = 0,
    max_x: stbtt_int32 = 0,
    min_y: stbtt_int32 = 0,
    max_y: stbtt_int32 = 0,
    pvertices: [*c]stbtt_vertex = null,
    num_vertices: c_int = 0,
    pub const stbtt__track_vertex = __root.stbtt__track_vertex;
    pub const stbtt__csctx_v = __root.stbtt__csctx_v;
    pub const stbtt__csctx_close_shape = __root.stbtt__csctx_close_shape;
    pub const stbtt__csctx_rmove_to = __root.stbtt__csctx_rmove_to;
    pub const stbtt__csctx_rline_to = __root.stbtt__csctx_rline_to;
    pub const stbtt__csctx_rccurve_to = __root.stbtt__csctx_rccurve_to;
    pub const vertex = __root.stbtt__track_vertex;
    pub const v = __root.stbtt__csctx_v;
    pub const close_shape = __root.stbtt__csctx_close_shape;
    pub const rmove_to = __root.stbtt__csctx_rmove_to;
    pub const rline_to = __root.stbtt__csctx_rline_to;
    pub const rccurve_to = __root.stbtt__csctx_rccurve_to;
};
pub fn stbtt__track_vertex(arg_c: [*c]stbtt__csctx, arg_x: stbtt_int32, arg_y: stbtt_int32) callconv(.c) void {
    var c = arg_c;
    _ = &c;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    if ((x > c.*.max_x) or !(c.*.started != 0)) {
        c.*.max_x = x;
    }
    if ((y > c.*.max_y) or !(c.*.started != 0)) {
        c.*.max_y = y;
    }
    if ((x < c.*.min_x) or !(c.*.started != 0)) {
        c.*.min_x = x;
    }
    if ((y < c.*.min_y) or !(c.*.started != 0)) {
        c.*.min_y = y;
    }
    c.*.started = 1;
}
pub fn stbtt__csctx_v(arg_c: [*c]stbtt__csctx, arg_type: stbtt_uint8, arg_x: stbtt_int32, arg_y: stbtt_int32, arg_cx: stbtt_int32, arg_cy: stbtt_int32, arg_cx1: stbtt_int32, arg_cy1: stbtt_int32) callconv(.c) void {
    var c = arg_c;
    _ = &c;
    var @"type" = arg_type;
    _ = &@"type";
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var cx = arg_cx;
    _ = &cx;
    var cy = arg_cy;
    _ = &cy;
    var cx1 = arg_cx1;
    _ = &cx1;
    var cy1 = arg_cy1;
    _ = &cy1;
    if (c.*.bounds != 0) {
        stbtt__track_vertex(c, x, y);
        if (@as(c_int, @"type") == STBTT_vcubic) {
            stbtt__track_vertex(c, cx, cy);
            stbtt__track_vertex(c, cx1, cy1);
        }
    } else {
        stbtt_setvertex(&c.*.pvertices[@bitCast(@as(isize, @intCast(c.*.num_vertices)))], @"type", x, y, cx, cy);
        c.*.pvertices[@bitCast(@as(isize, @intCast(c.*.num_vertices)))].cx1 = @truncate(cx1);
        c.*.pvertices[@bitCast(@as(isize, @intCast(c.*.num_vertices)))].cy1 = @truncate(cy1);
    }
    c.*.num_vertices += 1;
}
pub fn stbtt__csctx_close_shape(arg_ctx: [*c]stbtt__csctx) callconv(.c) void {
    var ctx = arg_ctx;
    _ = &ctx;
    if ((ctx.*.first_x != ctx.*.x) or (ctx.*.first_y != ctx.*.y)) {
        stbtt__csctx_v(ctx, STBTT_vline, @intFromFloat(ctx.*.first_x), @intFromFloat(ctx.*.first_y), 0, 0, 0, 0);
    }
}
pub fn stbtt__csctx_rmove_to(arg_ctx: [*c]stbtt__csctx, arg_dx: f32, arg_dy: f32) callconv(.c) void {
    var ctx = arg_ctx;
    _ = &ctx;
    var dx = arg_dx;
    _ = &dx;
    var dy = arg_dy;
    _ = &dy;
    stbtt__csctx_close_shape(ctx);
    ctx.*.first_x = blk: {
        const tmp = ctx.*.x + dx;
        ctx.*.x = tmp;
        break :blk tmp;
    };
    ctx.*.first_y = blk: {
        const tmp = ctx.*.y + dy;
        ctx.*.y = tmp;
        break :blk tmp;
    };
    stbtt__csctx_v(ctx, STBTT_vmove, @intFromFloat(ctx.*.x), @intFromFloat(ctx.*.y), 0, 0, 0, 0);
}
pub fn stbtt__csctx_rline_to(arg_ctx: [*c]stbtt__csctx, arg_dx: f32, arg_dy: f32) callconv(.c) void {
    var ctx = arg_ctx;
    _ = &ctx;
    var dx = arg_dx;
    _ = &dx;
    var dy = arg_dy;
    _ = &dy;
    ctx.*.x += dx;
    ctx.*.y += dy;
    stbtt__csctx_v(ctx, STBTT_vline, @intFromFloat(ctx.*.x), @intFromFloat(ctx.*.y), 0, 0, 0, 0);
}
pub fn stbtt__csctx_rccurve_to(arg_ctx: [*c]stbtt__csctx, arg_dx1: f32, arg_dy1: f32, arg_dx2: f32, arg_dy2: f32, arg_dx3: f32, arg_dy3: f32) callconv(.c) void {
    var ctx = arg_ctx;
    _ = &ctx;
    var dx1 = arg_dx1;
    _ = &dx1;
    var dy1 = arg_dy1;
    _ = &dy1;
    var dx2 = arg_dx2;
    _ = &dx2;
    var dy2 = arg_dy2;
    _ = &dy2;
    var dx3 = arg_dx3;
    _ = &dx3;
    var dy3 = arg_dy3;
    _ = &dy3;
    var cx1: f32 = ctx.*.x + dx1;
    _ = &cx1;
    var cy1: f32 = ctx.*.y + dy1;
    _ = &cy1;
    var cx2: f32 = cx1 + dx2;
    _ = &cx2;
    var cy2: f32 = cy1 + dy2;
    _ = &cy2;
    ctx.*.x = cx2 + dx3;
    ctx.*.y = cy2 + dy3;
    stbtt__csctx_v(ctx, STBTT_vcubic, @intFromFloat(ctx.*.x), @intFromFloat(ctx.*.y), @intFromFloat(cx1), @intFromFloat(cy1), @intFromFloat(cx2), @intFromFloat(cy2));
}
pub fn stbtt__get_subr(arg_idx: stbtt__buf, arg_n: c_int) callconv(.c) stbtt__buf {
    var idx = arg_idx;
    _ = &idx;
    var n = arg_n;
    _ = &n;
    var count: c_int = stbtt__cff_index_count(&idx);
    _ = &count;
    var bias: c_int = 107;
    _ = &bias;
    if (count >= @as(c_int, 33900)) {
        bias = 32768;
    } else if (count >= @as(c_int, 1240)) {
        bias = 1131;
    }
    n += bias;
    if ((n < @as(c_int, 0)) or (n >= count)) return stbtt__new_buf(null, 0);
    return stbtt__cff_index_get(idx, n);
}
pub fn stbtt__cid_get_glyph_subrs(arg_info: [*c]const stbtt_fontinfo, arg_glyph_index: c_int) callconv(.c) stbtt__buf {
    var info = arg_info;
    _ = &info;
    var glyph_index = arg_glyph_index;
    _ = &glyph_index;
    var fdselect: stbtt__buf = info.*.fdselect;
    _ = &fdselect;
    var nranges: c_int = undefined;
    _ = &nranges;
    var start: c_int = undefined;
    _ = &start;
    var end: c_int = undefined;
    _ = &end;
    var v: c_int = undefined;
    _ = &v;
    var fmt: c_int = undefined;
    _ = &fmt;
    var fdselector: c_int = -@as(c_int, 1);
    _ = &fdselector;
    var i: c_int = undefined;
    _ = &i;
    stbtt__buf_seek(&fdselect, 0);
    fmt = stbtt__buf_get8(&fdselect);
    if (fmt == @as(c_int, 0)) {
        stbtt__buf_skip(&fdselect, glyph_index);
        fdselector = stbtt__buf_get8(&fdselect);
    } else if (fmt == @as(c_int, 3)) {
        nranges = @bitCast(@as(c_uint, @truncate(stbtt__buf_get(&fdselect, 2))));
        start = @bitCast(@as(c_uint, @truncate(stbtt__buf_get(&fdselect, 2))));
        {
            i = 0;
            while (i < nranges) : (i += 1) {
                v = stbtt__buf_get8(&fdselect);
                end = @bitCast(@as(c_uint, @truncate(stbtt__buf_get(&fdselect, 2))));
                if ((glyph_index >= start) and (glyph_index < end)) {
                    fdselector = v;
                    break;
                }
                start = end;
            }
        }
    }
    if (fdselector == -@as(c_int, 1)) {
        _ = stbtt__new_buf(null, 0);
    }
    return stbtt__get_subrs(info.*.cff, stbtt__cff_index_get(info.*.fontdicts, fdselector));
}

pub fn stbtt__run_charstring(arg_info: [*c]const stbtt_fontinfo, arg_glyph_index: c_int, arg_c: [*c]stbtt__csctx) callconv(.c) c_int {
    _ = arg_info;
    _ = arg_glyph_index;
    _ = arg_c;
    return 0;
}

pub fn stbtt__GetGlyphShapeT2(arg_info: [*c]const stbtt_fontinfo, arg_glyph_index: c_int, arg_pvertices: [*c][*c]stbtt_vertex) callconv(.c) c_int {
    var info = arg_info;
    _ = &info;
    var glyph_index = arg_glyph_index;
    _ = &glyph_index;
    var pvertices = arg_pvertices;
    _ = &pvertices;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [66:0]u8 = "int stbtt__GetGlyphShapeT2(stbtt_fontinfo *, int, stbtt_vertex **)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    var count_ctx: stbtt__csctx = stbtt__csctx{
        .bounds = 1,
        .started = 0,
        .first_x = @floatFromInt(@as(c_int, 0)),
        .first_y = @floatFromInt(@as(c_int, 0)),
        .x = @floatFromInt(@as(c_int, 0)),
        .y = @floatFromInt(@as(c_int, 0)),
        .min_x = 0,
        .max_x = 0,
        .min_y = 0,
        .max_y = 0,
        .pvertices = null,
        .num_vertices = 0,
    };
    _ = &count_ctx;
    var output_ctx: stbtt__csctx = stbtt__csctx{
        .bounds = 0,
        .started = 0,
        .first_x = @floatFromInt(@as(c_int, 0)),
        .first_y = @floatFromInt(@as(c_int, 0)),
        .x = @floatFromInt(@as(c_int, 0)),
        .y = @floatFromInt(@as(c_int, 0)),
        .min_x = 0,
        .max_x = 0,
        .min_y = 0,
        .max_y = 0,
        .pvertices = null,
        .num_vertices = 0,
    };
    _ = &output_ctx;
    if (stbtt__run_charstring(info, glyph_index, &count_ctx) != 0) {
        pvertices.* = @ptrCast(@alignCast(blk: {
            _ = info.*.userdata;
            break :blk malloc(@as(c_ulong, @bitCast(@as(c_long, count_ctx.num_vertices))) *% @sizeOf(stbtt_vertex));
        }));
        output_ctx.pvertices = pvertices.*;
        if (stbtt__run_charstring(info, glyph_index, &output_ctx) != 0) {
            _ = @sizeOf(@TypeOf(if (output_ctx.num_vertices == count_ctx.num_vertices) @as(c_int, 1) else @as(c_int, 0)));
            {
                if (output_ctx.num_vertices == count_ctx.num_vertices) {} else {
                    __assert_fail("output_ctx.num_vertices == count_ctx.num_vertices", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 2278, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
                }
            }
            return output_ctx.num_vertices;
        }
    }
    pvertices.* = null;
    return 0;
}
pub fn stbtt__GetGlyphKernInfoAdvance(arg_info: [*c]const stbtt_fontinfo, arg_glyph1: c_int, arg_glyph2: c_int) callconv(.c) c_int {
    var info = arg_info;
    _ = &info;
    var glyph1 = arg_glyph1;
    _ = &glyph1;
    var glyph2 = arg_glyph2;
    _ = &glyph2;
    var data: [*c]stbtt_uint8 = info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.kern))));
    _ = &data;
    var needle: stbtt_uint32 = undefined;
    _ = &needle;
    var straw: stbtt_uint32 = undefined;
    _ = &straw;
    var l: c_int = undefined;
    _ = &l;
    var r: c_int = undefined;
    _ = &r;
    var m: c_int = undefined;
    _ = &m;
    if (!(info.*.kern != 0)) return 0;
    if (@as(c_int, ttUSHORT(data + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))))) < @as(c_int, 1)) return 0;
    if (@as(c_int, ttUSHORT(data + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 8))))))) != @as(c_int, 1)) return 0;
    l = 0;
    r = @as(c_int, ttUSHORT(data + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 10))))))) - @as(c_int, 1);
    needle = @bitCast(@as(c_int, (glyph1 << @intCast(@as(c_int, 16))) | glyph2));
    while (l <= r) {
        m = (l + r) >> @intCast(@as(c_int, 1));
        straw = ttULONG((data + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 18)))))) + @as(usize, @bitCast(@as(isize, @intCast(m * @as(c_int, 6))))));
        if (needle < straw) {
            r = m - @as(c_int, 1);
        } else if (needle > straw) {
            l = m + @as(c_int, 1);
        } else return ttSHORT((data + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 22)))))) + @as(usize, @bitCast(@as(isize, @intCast(m * @as(c_int, 6))))));
    }
    return 0;
}
pub fn stbtt__GetCoverageIndex(arg_coverageTable: [*c]stbtt_uint8, arg_glyph: c_int) callconv(.c) stbtt_int32 {
    var coverageTable = arg_coverageTable;
    _ = &coverageTable;
    var glyph = arg_glyph;
    _ = &glyph;
    var coverageFormat: stbtt_uint16 = ttUSHORT(coverageTable);
    _ = &coverageFormat;
    while (true) {
        switch (@as(c_int, coverageFormat)) {
            @as(c_int, 1) => {
                {
                    var glyphCount: stbtt_uint16 = ttUSHORT(coverageTable + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))));
                    _ = &glyphCount;
                    var l: stbtt_int32 = 0;
                    _ = &l;
                    var r: stbtt_int32 = @as(c_int, glyphCount) - @as(c_int, 1);
                    _ = &r;
                    var m: stbtt_int32 = undefined;
                    _ = &m;
                    var straw: c_int = undefined;
                    _ = &straw;
                    var needle: c_int = glyph;
                    _ = &needle;
                    while (l <= r) {
                        var glyphArray: [*c]stbtt_uint8 = coverageTable + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4)))));
                        _ = &glyphArray;
                        var glyphID: stbtt_uint16 = undefined;
                        _ = &glyphID;
                        m = (l + r) >> @intCast(@as(c_int, 1));
                        glyphID = ttUSHORT(glyphArray + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2) * m)))));
                        straw = glyphID;
                        if (needle < straw) {
                            r = m - @as(c_int, 1);
                        } else if (needle > straw) {
                            l = m + @as(c_int, 1);
                        } else {
                            return m;
                        }
                    }
                    break;
                }
            },
            @as(c_int, 2) => {
                {
                    var rangeCount: stbtt_uint16 = ttUSHORT(coverageTable + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))));
                    _ = &rangeCount;
                    var rangeArray: [*c]stbtt_uint8 = coverageTable + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4)))));
                    _ = &rangeArray;
                    var l: stbtt_int32 = 0;
                    _ = &l;
                    var r: stbtt_int32 = @as(c_int, rangeCount) - @as(c_int, 1);
                    _ = &r;
                    var m: stbtt_int32 = undefined;
                    _ = &m;
                    var strawStart: c_int = undefined;
                    _ = &strawStart;
                    var strawEnd: c_int = undefined;
                    _ = &strawEnd;
                    var needle: c_int = glyph;
                    _ = &needle;
                    while (l <= r) {
                        var rangeRecord: [*c]stbtt_uint8 = undefined;
                        _ = &rangeRecord;
                        m = (l + r) >> @intCast(@as(c_int, 1));
                        rangeRecord = rangeArray + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 6) * m))));
                        strawStart = ttUSHORT(rangeRecord);
                        strawEnd = ttUSHORT(rangeRecord + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))));
                        if (needle < strawStart) {
                            r = m - @as(c_int, 1);
                        } else if (needle > strawEnd) {
                            l = m + @as(c_int, 1);
                        } else {
                            var startCoverageIndex: stbtt_uint16 = ttUSHORT(rangeRecord + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4))))));
                            _ = &startCoverageIndex;
                            return (@as(c_int, startCoverageIndex) + glyph) - strawStart;
                        }
                    }
                    break;
                }
            },
            else => {
                return -@as(c_int, 1);
            },
        }
        break;
    }
    return -@as(c_int, 1);
}
pub fn stbtt__GetGlyphClass(arg_classDefTable: [*c]stbtt_uint8, arg_glyph: c_int) callconv(.c) stbtt_int32 {
    var classDefTable = arg_classDefTable;
    _ = &classDefTable;
    var glyph = arg_glyph;
    _ = &glyph;
    var classDefFormat: stbtt_uint16 = ttUSHORT(classDefTable);
    _ = &classDefFormat;
    while (true) {
        switch (@as(c_int, classDefFormat)) {
            @as(c_int, 1) => {
                {
                    var startGlyphID: stbtt_uint16 = ttUSHORT(classDefTable + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))));
                    _ = &startGlyphID;
                    var glyphCount: stbtt_uint16 = ttUSHORT(classDefTable + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4))))));
                    _ = &glyphCount;
                    var classDef1ValueArray: [*c]stbtt_uint8 = classDefTable + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 6)))));
                    _ = &classDef1ValueArray;
                    if ((glyph >= @as(c_int, startGlyphID)) and (glyph < (@as(c_int, startGlyphID) + @as(c_int, glyphCount)))) return ttUSHORT(classDef1ValueArray + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2) * (glyph - @as(c_int, startGlyphID)))))));
                    break;
                }
            },
            @as(c_int, 2) => {
                {
                    var classRangeCount: stbtt_uint16 = ttUSHORT(classDefTable + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))));
                    _ = &classRangeCount;
                    var classRangeRecords: [*c]stbtt_uint8 = classDefTable + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4)))));
                    _ = &classRangeRecords;
                    var l: stbtt_int32 = 0;
                    _ = &l;
                    var r: stbtt_int32 = @as(c_int, classRangeCount) - @as(c_int, 1);
                    _ = &r;
                    var m: stbtt_int32 = undefined;
                    _ = &m;
                    var strawStart: c_int = undefined;
                    _ = &strawStart;
                    var strawEnd: c_int = undefined;
                    _ = &strawEnd;
                    var needle: c_int = glyph;
                    _ = &needle;
                    while (l <= r) {
                        var classRangeRecord: [*c]stbtt_uint8 = undefined;
                        _ = &classRangeRecord;
                        m = (l + r) >> @intCast(@as(c_int, 1));
                        classRangeRecord = classRangeRecords + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 6) * m))));
                        strawStart = ttUSHORT(classRangeRecord);
                        strawEnd = ttUSHORT(classRangeRecord + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))));
                        if (needle < strawStart) {
                            r = m - @as(c_int, 1);
                        } else if (needle > strawEnd) {
                            l = m + @as(c_int, 1);
                        } else return ttUSHORT(classRangeRecord + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4))))));
                    }
                    break;
                }
            },
            else => {
                return -@as(c_int, 1);
            },
        }
        break;
    }
    return 0;
}
pub fn stbtt__GetGlyphGPOSInfoAdvance(arg_info: [*c]const stbtt_fontinfo, arg_glyph1: c_int, arg_glyph2: c_int) callconv(.c) stbtt_int32 {
    var info = arg_info;
    _ = &info;
    var glyph1 = arg_glyph1;
    _ = &glyph1;
    var glyph2 = arg_glyph2;
    _ = &glyph2;
    var lookupListOffset: stbtt_uint16 = undefined;
    _ = &lookupListOffset;
    var lookupList: [*c]stbtt_uint8 = undefined;
    _ = &lookupList;
    var lookupCount: stbtt_uint16 = undefined;
    _ = &lookupCount;
    var data: [*c]stbtt_uint8 = undefined;
    _ = &data;
    var i: stbtt_int32 = undefined;
    _ = &i;
    var sti: stbtt_int32 = undefined;
    _ = &sti;
    if (!(info.*.gpos != 0)) return 0;
    data = info.*.data + @as(usize, @bitCast(@as(isize, @intCast(info.*.gpos))));
    if (@as(c_int, ttUSHORT(data + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 0))))))) != @as(c_int, 1)) return 0;
    if (@as(c_int, ttUSHORT(data + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))))) != @as(c_int, 0)) return 0;
    lookupListOffset = ttUSHORT(data + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 8))))));
    lookupList = data + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, lookupListOffset)))));
    lookupCount = ttUSHORT(lookupList);
    {
        i = 0;
        while (i < @as(c_int, lookupCount)) : (i += 1) {
            var lookupOffset: stbtt_uint16 = ttUSHORT((lookupList + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2) * i)))));
            _ = &lookupOffset;
            var lookupTable: [*c]stbtt_uint8 = lookupList + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, lookupOffset)))));
            _ = &lookupTable;
            var lookupType: stbtt_uint16 = ttUSHORT(lookupTable);
            _ = &lookupType;
            var subTableCount: stbtt_uint16 = ttUSHORT(lookupTable + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4))))));
            _ = &subTableCount;
            var subTableOffsets: [*c]stbtt_uint8 = lookupTable + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 6)))));
            _ = &subTableOffsets;
            if (@as(c_int, lookupType) != @as(c_int, 2)) continue;
            {
                sti = 0;
                while (sti < @as(c_int, subTableCount)) : (sti += 1) {
                    var subtableOffset: stbtt_uint16 = ttUSHORT(subTableOffsets + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2) * sti)))));
                    _ = &subtableOffset;
                    var table: [*c]stbtt_uint8 = lookupTable + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, subtableOffset)))));
                    _ = &table;
                    var posFormat: stbtt_uint16 = ttUSHORT(table);
                    _ = &posFormat;
                    var coverageOffset: stbtt_uint16 = ttUSHORT(table + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))));
                    _ = &coverageOffset;
                    var coverageIndex: stbtt_int32 = stbtt__GetCoverageIndex(table + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, coverageOffset))))), glyph1);
                    _ = &coverageIndex;
                    if (coverageIndex == -@as(c_int, 1)) continue;
                    while (true) {
                        switch (@as(c_int, posFormat)) {
                            @as(c_int, 1) => {
                                {
                                    var l: stbtt_int32 = undefined;
                                    _ = &l;
                                    var r: stbtt_int32 = undefined;
                                    _ = &r;
                                    var m: stbtt_int32 = undefined;
                                    _ = &m;
                                    var straw: c_int = undefined;
                                    _ = &straw;
                                    var needle: c_int = undefined;
                                    _ = &needle;
                                    var valueFormat1: stbtt_uint16 = ttUSHORT(table + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4))))));
                                    _ = &valueFormat1;
                                    var valueFormat2: stbtt_uint16 = ttUSHORT(table + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 6))))));
                                    _ = &valueFormat2;
                                    if ((@as(c_int, valueFormat1) == @as(c_int, 4)) and (@as(c_int, valueFormat2) == @as(c_int, 0))) {
                                        var valueRecordPairSizeInBytes: stbtt_int32 = 2;
                                        _ = &valueRecordPairSizeInBytes;
                                        var pairSetCount: stbtt_uint16 = ttUSHORT(table + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 8))))));
                                        _ = &pairSetCount;
                                        var pairPosOffset: stbtt_uint16 = ttUSHORT((table + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 10)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2) * coverageIndex)))));
                                        _ = &pairPosOffset;
                                        var pairValueTable: [*c]stbtt_uint8 = table + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, pairPosOffset)))));
                                        _ = &pairValueTable;
                                        var pairValueCount: stbtt_uint16 = ttUSHORT(pairValueTable);
                                        _ = &pairValueCount;
                                        var pairValueArray: [*c]stbtt_uint8 = pairValueTable + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2)))));
                                        _ = &pairValueArray;
                                        if (coverageIndex >= @as(c_int, pairSetCount)) return 0;
                                        needle = glyph2;
                                        r = @as(c_int, pairValueCount) - @as(c_int, 1);
                                        l = 0;
                                        while (l <= r) {
                                            var secondGlyph: stbtt_uint16 = undefined;
                                            _ = &secondGlyph;
                                            var pairValue: [*c]stbtt_uint8 = undefined;
                                            _ = &pairValue;
                                            m = (l + r) >> @intCast(@as(c_int, 1));
                                            pairValue = pairValueArray + @as(usize, @bitCast(@as(isize, @intCast((@as(c_int, 2) + valueRecordPairSizeInBytes) * m))));
                                            secondGlyph = ttUSHORT(pairValue);
                                            straw = secondGlyph;
                                            if (needle < straw) {
                                                r = m - @as(c_int, 1);
                                            } else if (needle > straw) {
                                                l = m + @as(c_int, 1);
                                            } else {
                                                var xAdvance: stbtt_int16 = ttSHORT(pairValue + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))));
                                                _ = &xAdvance;
                                                return xAdvance;
                                            }
                                        }
                                    } else return 0;
                                    break;
                                }
                            },
                            @as(c_int, 2) => {
                                {
                                    var valueFormat1: stbtt_uint16 = ttUSHORT(table + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4))))));
                                    _ = &valueFormat1;
                                    var valueFormat2: stbtt_uint16 = ttUSHORT(table + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 6))))));
                                    _ = &valueFormat2;
                                    if ((@as(c_int, valueFormat1) == @as(c_int, 4)) and (@as(c_int, valueFormat2) == @as(c_int, 0))) {
                                        var classDef1Offset: stbtt_uint16 = ttUSHORT(table + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 8))))));
                                        _ = &classDef1Offset;
                                        var classDef2Offset: stbtt_uint16 = ttUSHORT(table + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 10))))));
                                        _ = &classDef2Offset;
                                        var glyph1class: c_int = stbtt__GetGlyphClass(table + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, classDef1Offset))))), glyph1);
                                        _ = &glyph1class;
                                        var glyph2class: c_int = stbtt__GetGlyphClass(table + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, classDef2Offset))))), glyph2);
                                        _ = &glyph2class;
                                        var class1Count: stbtt_uint16 = ttUSHORT(table + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 12))))));
                                        _ = &class1Count;
                                        var class2Count: stbtt_uint16 = ttUSHORT(table + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 14))))));
                                        _ = &class2Count;
                                        var class1Records: [*c]stbtt_uint8 = undefined;
                                        _ = &class1Records;
                                        var class2Records: [*c]stbtt_uint8 = undefined;
                                        _ = &class2Records;
                                        var xAdvance: stbtt_int16 = undefined;
                                        _ = &xAdvance;
                                        if ((glyph1class < @as(c_int, 0)) or (glyph1class >= @as(c_int, class1Count))) return 0;
                                        if ((glyph2class < @as(c_int, 0)) or (glyph2class >= @as(c_int, class2Count))) return 0;
                                        class1Records = table + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 16)))));
                                        class2Records = class1Records + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2) * (glyph1class * @as(c_int, class2Count))))));
                                        xAdvance = ttSHORT(class2Records + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2) * glyph2class)))));
                                        return xAdvance;
                                    } else return 0;
                                    break;
                                }
                            },
                            else => {
                                return 0;
                            },
                        }
                        break;
                    }
                }
            }
        }
    }
    return 0;
}
pub const struct_stbtt__hheap_chunk = extern struct {
    next: [*c]struct_stbtt__hheap_chunk = null,
};
pub const stbtt__hheap_chunk = struct_stbtt__hheap_chunk;
pub const struct_stbtt__hheap = extern struct {
    head: [*c]struct_stbtt__hheap_chunk = null,
    first_free: ?*anyopaque = null,
    num_remaining_in_head_chunk: c_int = 0,
    pub const stbtt__hheap_alloc = __root.stbtt__hheap_alloc;
    pub const stbtt__hheap_free = __root.stbtt__hheap_free;
    pub const stbtt__hheap_cleanup = __root.stbtt__hheap_cleanup;
    pub const stbtt__new_active = __root.stbtt__new_active;
    pub const alloc = __root.stbtt__hheap_alloc;
    pub const cleanup = __root.stbtt__hheap_cleanup;
    pub const active = __root.stbtt__new_active;
};
pub const stbtt__hheap = struct_stbtt__hheap;
pub fn stbtt__hheap_alloc(arg_hh: [*c]stbtt__hheap, arg_size: usize, arg_userdata: ?*anyopaque) callconv(.c) ?*anyopaque {
    var hh = arg_hh;
    _ = &hh;
    var size = arg_size;
    _ = &size;
    var userdata = arg_userdata;
    _ = &userdata;
    if (hh.*.first_free != null) {
        var p: ?*anyopaque = hh.*.first_free;
        _ = &p;
        hh.*.first_free = @as([*c]?*anyopaque, @ptrCast(@alignCast(p))).*;
        return p;
    } else {
        if (hh.*.num_remaining_in_head_chunk == @as(c_int, 0)) {
            var count: c_int = if (size < @as(usize, 32)) @as(c_int, 2000) else if (size < @as(usize, 128)) @as(c_int, 800) else @as(c_int, 100);
            _ = &count;
            var c: [*c]stbtt__hheap_chunk = @ptrCast(@alignCast(blk: {
                _ = &userdata;
                break :blk malloc(@sizeOf(stbtt__hheap_chunk) +% (size *% @as(usize, @bitCast(@as(c_long, count)))));
            }));
            _ = &c;
            if (@as(?*anyopaque, @ptrCast(@alignCast(c))) == @as(?*anyopaque, null)) return null;
            c.*.next = hh.*.head;
            hh.*.head = c;
            hh.*.num_remaining_in_head_chunk = count;
        }
        hh.*.num_remaining_in_head_chunk -= 1;
        return @ptrCast(@alignCast((@as([*c]u8, @ptrCast(@alignCast(hh.*.head))) + @sizeOf(stbtt__hheap_chunk)) + (size *% @as(usize, @bitCast(@as(c_long, hh.*.num_remaining_in_head_chunk))))));
    }
}
pub fn stbtt__hheap_free(arg_hh: [*c]stbtt__hheap, arg_p: ?*anyopaque) callconv(.c) void {
    var hh = arg_hh;
    _ = &hh;
    var p = arg_p;
    _ = &p;
    @as([*c]?*anyopaque, @ptrCast(@alignCast(p))).* = hh.*.first_free;
    hh.*.first_free = p;
}
pub fn stbtt__hheap_cleanup(arg_hh: [*c]stbtt__hheap, arg_userdata: ?*anyopaque) callconv(.c) void {
    var hh = arg_hh;
    _ = &hh;
    var userdata = arg_userdata;
    _ = &userdata;
    var c: [*c]stbtt__hheap_chunk = hh.*.head;
    _ = &c;
    while (c != null) {
        var n: [*c]stbtt__hheap_chunk = c.*.next;
        _ = &n;
        _ = &userdata;
        free(@ptrCast(@alignCast(c)));
        c = n;
    }
}
pub const struct_stbtt__edge = extern struct {
    x0: f32 = 0,
    y0: f32 = 0,
    x1: f32 = 0,
    y1: f32 = 0,
    invert: c_int = 0,
    pub const stbtt__sort_edges_ins_sort = __root.stbtt__sort_edges_ins_sort;
    pub const stbtt__sort_edges_quicksort = __root.stbtt__sort_edges_quicksort;
    pub const stbtt__sort_edges = __root.stbtt__sort_edges;
    pub const sort = __root.stbtt__sort_edges_ins_sort;
    pub const quicksort = __root.stbtt__sort_edges_quicksort;
    pub const edges = __root.stbtt__sort_edges;
};
pub const stbtt__edge = struct_stbtt__edge;
pub const struct_stbtt__active_edge = extern struct {
    next: [*c]struct_stbtt__active_edge = null,
    fx: f32 = 0,
    fdx: f32 = 0,
    fdy: f32 = 0,
    direction: f32 = 0,
    sy: f32 = 0,
    ey: f32 = 0,
};
pub const stbtt__active_edge = struct_stbtt__active_edge;
pub fn stbtt__new_active(arg_hh: [*c]stbtt__hheap, arg_e: [*c]stbtt__edge, arg_off_x: c_int, arg_start_point: f32, arg_userdata: ?*anyopaque) callconv(.c) [*c]stbtt__active_edge {
    var hh = arg_hh;
    _ = &hh;
    var e = arg_e;
    _ = &e;
    var off_x = arg_off_x;
    _ = &off_x;
    var start_point = arg_start_point;
    _ = &start_point;
    var userdata = arg_userdata;
    _ = &userdata;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [88:0]u8 = "stbtt__active_edge *stbtt__new_active(stbtt__hheap *, stbtt__edge *, int, float, void *)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    var z: [*c]stbtt__active_edge = undefined;
    z = @ptrCast(@alignCast(stbtt__hheap_alloc(hh, @sizeOf(@TypeOf(z.*)), userdata)));
    _ = &z;
    var dxdy: f32 = (e.*.x1 - e.*.x0) / (e.*.y1 - e.*.y0);
    _ = &dxdy;
    _ = @sizeOf(@TypeOf(if (@as(?*anyopaque, @ptrCast(@alignCast(z))) != @as(?*anyopaque, null)) @as(c_int, 1) else @as(c_int, 0)));
    {
        if (@as(?*anyopaque, @ptrCast(@alignCast(z))) != @as(?*anyopaque, null)) {} else {
            __assert_fail("z != ((void*)0)", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 2861, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
        }
    }
    if (!(z != null)) return z;
    z.*.fdx = dxdy;
    z.*.fdy = if (dxdy != @as(f32, 0.0)) @as(f32, 1.0) / dxdy else @as(f32, 0.0);
    z.*.fx = e.*.x0 + (dxdy * (start_point - e.*.y0));
    z.*.fx -= @floatFromInt(off_x);
    z.*.direction = if (e.*.invert != 0) @as(f32, 1.0) else -@as(f32, 1.0);
    z.*.sy = e.*.y0;
    z.*.ey = e.*.y1;
    z.*.next = null;
    return z;
}
pub fn stbtt__handle_clipped_edge(arg_scanline: [*c]f32, arg_x: c_int, arg_e: [*c]stbtt__active_edge, arg_x0: f32, arg_y0_1: f32, arg_x1: f32, arg_y1_2: f32) callconv(.c) void {
    var scanline = arg_scanline;
    _ = &scanline;
    var x = arg_x;
    _ = &x;
    var e = arg_e;
    _ = &e;
    var x0 = arg_x0;
    _ = &x0;
    var y0_1 = arg_y0_1;
    _ = &y0_1;
    var x1 = arg_x1;
    _ = &x1;
    var y1_2 = arg_y1_2;
    _ = &y1_2;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [95:0]u8 = "void stbtt__handle_clipped_edge(float *, int, stbtt__active_edge *, float, float, float, float)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    if (y0_1 == y1_2) return;
    _ = @sizeOf(@TypeOf(if (y0_1 < y1_2) @as(c_int, 1) else @as(c_int, 0)));
    {
        if (y0_1 < y1_2) {} else {
            __assert_fail("y0 < y1", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3031, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
        }
    }
    _ = @sizeOf(@TypeOf(if (e.*.sy <= e.*.ey) @as(c_int, 1) else @as(c_int, 0)));
    {
        if (e.*.sy <= e.*.ey) {} else {
            __assert_fail("e->sy <= e->ey", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3032, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
        }
    }
    if (y0_1 > e.*.ey) return;
    if (y1_2 < e.*.sy) return;
    if (y0_1 < e.*.sy) {
        x0 += ((x1 - x0) * (e.*.sy - y0_1)) / (y1_2 - y0_1);
        y0_1 = e.*.sy;
    }
    if (y1_2 > e.*.ey) {
        x1 += ((x1 - x0) * (e.*.ey - y1_2)) / (y1_2 - y0_1);
        y1_2 = e.*.ey;
    }
    if (x0 == @as(f32, @floatFromInt(x))) {
        _ = @sizeOf(@TypeOf(if (x1 <= @as(f32, @floatFromInt(x + @as(c_int, 1)))) @as(c_int, 1) else @as(c_int, 0)));
        {
            if (x1 <= @as(f32, @floatFromInt(x + @as(c_int, 1)))) {} else {
                __assert_fail("x1 <= x+1", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3045, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
            }
        }
    } else if (x0 == @as(f32, @floatFromInt(x + @as(c_int, 1)))) {
        _ = @sizeOf(@TypeOf(if (x1 >= @as(f32, @floatFromInt(x))) @as(c_int, 1) else @as(c_int, 0)));
        {
            if (x1 >= @as(f32, @floatFromInt(x))) {} else {
                __assert_fail("x1 >= x", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3047, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
            }
        }
    } else if (x0 <= @as(f32, @floatFromInt(x))) {
        _ = @sizeOf(@TypeOf(if (x1 <= @as(f32, @floatFromInt(x))) @as(c_int, 1) else @as(c_int, 0)));
        {
            if (x1 <= @as(f32, @floatFromInt(x))) {} else {
                __assert_fail("x1 <= x", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3049, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
            }
        }
    } else if (x0 >= @as(f32, @floatFromInt(x + @as(c_int, 1)))) {
        _ = @sizeOf(@TypeOf(if (x1 >= @as(f32, @floatFromInt(x + @as(c_int, 1)))) @as(c_int, 1) else @as(c_int, 0)));
        {
            if (x1 >= @as(f32, @floatFromInt(x + @as(c_int, 1)))) {} else {
                __assert_fail("x1 >= x+1", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3051, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
            }
        }
    } else {
        _ = @sizeOf(@TypeOf(if ((x1 >= @as(f32, @floatFromInt(x))) and (x1 <= @as(f32, @floatFromInt(x + @as(c_int, 1))))) @as(c_int, 1) else @as(c_int, 0)));
        {
            if ((x1 >= @as(f32, @floatFromInt(x))) and (x1 <= @as(f32, @floatFromInt(x + @as(c_int, 1))))) {} else {
                __assert_fail("x1 >= x && x1 <= x+1", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3053, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
            }
        }
    }
    if ((x0 <= @as(f32, @floatFromInt(x))) and (x1 <= @as(f32, @floatFromInt(x)))) {
        scanline[@bitCast(@as(isize, @intCast(x)))] += e.*.direction * (y1_2 - y0_1);
    } else if ((x0 >= @as(f32, @floatFromInt(x + @as(c_int, 1)))) and (x1 >= @as(f32, @floatFromInt(x + @as(c_int, 1))))) {} else {
        _ = @sizeOf(@TypeOf(if ((((x0 >= @as(f32, @floatFromInt(x))) and (x0 <= @as(f32, @floatFromInt(x + @as(c_int, 1))))) and (x1 >= @as(f32, @floatFromInt(x)))) and (x1 <= @as(f32, @floatFromInt(x + @as(c_int, 1))))) @as(c_int, 1) else @as(c_int, 0)));
        {
            if ((((x0 >= @as(f32, @floatFromInt(x))) and (x0 <= @as(f32, @floatFromInt(x + @as(c_int, 1))))) and (x1 >= @as(f32, @floatFromInt(x)))) and (x1 <= @as(f32, @floatFromInt(x + @as(c_int, 1))))) {} else {
                __assert_fail("x0 >= x && x0 <= x+1 && x1 >= x && x1 <= x+1", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3060, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
            }
        }
        scanline[@bitCast(@as(isize, @intCast(x)))] += (e.*.direction * (y1_2 - y0_1)) * (@as(f32, @floatFromInt(@as(c_int, 1))) - (((x0 - @as(f32, @floatFromInt(x))) + (x1 - @as(f32, @floatFromInt(x)))) / @as(f32, @floatFromInt(@as(c_int, 2)))));
    }
}
pub fn stbtt__sized_trapezoid_area(arg_height: f32, arg_top_width: f32, arg_bottom_width: f32) callconv(.c) f32 {
    var height = arg_height;
    _ = &height;
    var top_width = arg_top_width;
    _ = &top_width;
    var bottom_width = arg_bottom_width;
    _ = &bottom_width;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [54:0]u8 = "float stbtt__sized_trapezoid_area(float, float, float)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    _ = @sizeOf(@TypeOf(if (top_width >= @as(f32, @floatFromInt(@as(c_int, 0)))) @as(c_int, 1) else @as(c_int, 0)));
    {
        if (top_width >= @as(f32, @floatFromInt(@as(c_int, 0)))) {} else {
            __assert_fail("top_width >= 0", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3067, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
        }
    }
    _ = @sizeOf(@TypeOf(if (bottom_width >= @as(f32, @floatFromInt(@as(c_int, 0)))) @as(c_int, 1) else @as(c_int, 0)));
    {
        if (bottom_width >= @as(f32, @floatFromInt(@as(c_int, 0)))) {} else {
            __assert_fail("bottom_width >= 0", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3068, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
        }
    }
    return ((top_width + bottom_width) / @as(f32, 2.0)) * height;
}
pub fn stbtt__position_trapezoid_area(arg_height: f32, arg_tx0: f32, arg_tx1: f32, arg_bx0: f32, arg_bx1: f32) callconv(.c) f32 {
    var height = arg_height;
    _ = &height;
    var tx0 = arg_tx0;
    _ = &tx0;
    var tx1 = arg_tx1;
    _ = &tx1;
    var bx0 = arg_bx0;
    _ = &bx0;
    var bx1 = arg_bx1;
    _ = &bx1;
    return stbtt__sized_trapezoid_area(height, tx1 - tx0, bx1 - bx0);
}
pub fn stbtt__sized_triangle_area(arg_height: f32, arg_width: f32) callconv(.c) f32 {
    var height = arg_height;
    _ = &height;
    var width = arg_width;
    _ = &width;
    return (height * width) / @as(f32, @floatFromInt(@as(c_int, 2)));
}
pub fn stbtt__fill_active_edges_new(arg_scanline: [*c]f32, arg_scanline_fill: [*c]f32, arg_len: c_int, arg_e: [*c]stbtt__active_edge, arg_y_top: f32) callconv(.c) void {
    var scanline = arg_scanline;
    _ = &scanline;
    var scanline_fill = arg_scanline_fill;
    _ = &scanline_fill;
    var len = arg_len;
    _ = &len;
    var e = arg_e;
    _ = &e;
    var y_top = arg_y_top;
    _ = &y_top;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [85:0]u8 = "void stbtt__fill_active_edges_new(float *, float *, int, stbtt__active_edge *, float)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    var y_bottom: f32 = y_top + @as(f32, @floatFromInt(@as(c_int, 1)));
    _ = &y_bottom;
    while (e != null) {
        _ = @sizeOf(@TypeOf(if (e.*.ey >= y_top) @as(c_int, 1) else @as(c_int, 0)));
        {
            if (e.*.ey >= y_top) {} else {
                __assert_fail("e->ey >= y_top", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3090, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
            }
        }
        if (e.*.fdx == @as(f32, @floatFromInt(@as(c_int, 0)))) {
            var x0: f32 = e.*.fx;
            _ = &x0;
            if (x0 < @as(f32, @floatFromInt(len))) {
                if (x0 >= @as(f32, @floatFromInt(@as(c_int, 0)))) {
                    stbtt__handle_clipped_edge(scanline, @intFromFloat(x0), e, x0, y_top, x0, y_bottom);
                    stbtt__handle_clipped_edge(scanline_fill - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))), @as(c_int, @intFromFloat(x0)) + @as(c_int, 1), e, x0, y_top, x0, y_bottom);
                } else {
                    stbtt__handle_clipped_edge(scanline_fill - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))), 0, e, x0, y_top, x0, y_bottom);
                }
            }
        } else {
            var x0: f32 = e.*.fx;
            _ = &x0;
            var dx: f32 = e.*.fdx;
            _ = &dx;
            var xb: f32 = x0 + dx;
            _ = &xb;
            var x_top: f32 = undefined;
            _ = &x_top;
            var x_bottom: f32 = undefined;
            _ = &x_bottom;
            var sy0: f32 = undefined;
            _ = &sy0;
            var sy1: f32 = undefined;
            _ = &sy1;
            var dy: f32 = e.*.fdy;
            _ = &dy;
            _ = @sizeOf(@TypeOf(if ((e.*.sy <= y_bottom) and (e.*.ey >= y_top)) @as(c_int, 1) else @as(c_int, 0)));
            {
                if ((e.*.sy <= y_bottom) and (e.*.ey >= y_top)) {} else {
                    __assert_fail("e->sy <= y_bottom && e->ey >= y_top", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3109, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
                }
            }
            if (e.*.sy > y_top) {
                x_top = x0 + (dx * (e.*.sy - y_top));
                sy0 = e.*.sy;
            } else {
                x_top = x0;
                sy0 = y_top;
            }
            if (e.*.ey < y_bottom) {
                x_bottom = x0 + (dx * (e.*.ey - y_top));
                sy1 = e.*.ey;
            } else {
                x_bottom = xb;
                sy1 = y_bottom;
            }
            if ((((x_top >= @as(f32, @floatFromInt(@as(c_int, 0)))) and (x_bottom >= @as(f32, @floatFromInt(@as(c_int, 0))))) and (x_top < @as(f32, @floatFromInt(len)))) and (x_bottom < @as(f32, @floatFromInt(len)))) {
                if (@as(c_int, @intFromFloat(x_top)) == @as(c_int, @intFromFloat(x_bottom))) {
                    var height: f32 = undefined;
                    _ = &height;
                    var x: c_int = @intFromFloat(x_top);
                    _ = &x;
                    height = (sy1 - sy0) * e.*.direction;
                    _ = @sizeOf(@TypeOf(if ((x >= @as(c_int, 0)) and (x < len)) @as(c_int, 1) else @as(c_int, 0)));
                    {
                        if ((x >= @as(c_int, 0)) and (x < len)) {} else {
                            __assert_fail("x >= 0 && x < len", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3137, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
                        }
                    }
                    scanline[@bitCast(@as(isize, @intCast(x)))] += stbtt__position_trapezoid_area(height, x_top, @as(f32, @floatFromInt(x)) + @as(f32, 1.0), x_bottom, @as(f32, @floatFromInt(x)) + @as(f32, 1.0));
                    scanline_fill[@bitCast(@as(isize, @intCast(x)))] += height;
                } else {
                    var x: c_int = undefined;
                    _ = &x;
                    var x1: c_int = undefined;
                    _ = &x1;
                    var x2: c_int = undefined;
                    _ = &x2;
                    var y_crossing: f32 = undefined;
                    _ = &y_crossing;
                    var y_final: f32 = undefined;
                    _ = &y_final;
                    var step: f32 = undefined;
                    _ = &step;
                    var sign: f32 = undefined;
                    _ = &sign;
                    var area: f32 = undefined;
                    _ = &area;
                    if (x_top > x_bottom) {
                        var t: f32 = undefined;
                        _ = &t;
                        sy0 = y_bottom - (sy0 - y_top);
                        sy1 = y_bottom - (sy1 - y_top);
                        t = sy0;
                        sy0 = sy1;
                        sy1 = t;
                        t = x_bottom;
                        x_bottom = x_top;
                        x_top = t;
                        dx = -dx;
                        dy = -dy;
                        t = x0;
                        x0 = xb;
                        xb = t;
                    }
                    _ = @sizeOf(@TypeOf(if (dy >= @as(f32, @floatFromInt(@as(c_int, 0)))) @as(c_int, 1) else @as(c_int, 0)));
                    {
                        if (dy >= @as(f32, @floatFromInt(@as(c_int, 0)))) {} else {
                            __assert_fail("dy >= 0", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3155, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
                        }
                    }
                    _ = @sizeOf(@TypeOf(if (dx >= @as(f32, @floatFromInt(@as(c_int, 0)))) @as(c_int, 1) else @as(c_int, 0)));
                    {
                        if (dx >= @as(f32, @floatFromInt(@as(c_int, 0)))) {} else {
                            __assert_fail("dx >= 0", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3156, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
                        }
                    }
                    x1 = @intFromFloat(x_top);
                    x2 = @intFromFloat(x_bottom);
                    y_crossing = y_top + (dy * (@as(f32, @floatFromInt(x1 + @as(c_int, 1))) - x0));
                    y_final = y_top + (dy * (@as(f32, @floatFromInt(x2)) - x0));
                    if (y_crossing > y_bottom) {
                        y_crossing = y_bottom;
                    }
                    sign = e.*.direction;
                    area = sign * (y_crossing - sy0);
                    scanline[@bitCast(@as(isize, @intCast(x1)))] += stbtt__sized_triangle_area(area, @as(f32, @floatFromInt(x1 + @as(c_int, 1))) - x_top);
                    if (y_final > y_bottom) {
                        y_final = y_bottom;
                        dy = (y_final - y_crossing) / @as(f32, @floatFromInt(x2 - (x1 + @as(c_int, 1))));
                    }
                    step = (sign * dy) * @as(f32, @floatFromInt(@as(c_int, 1)));
                    {
                        x = x1 + @as(c_int, 1);
                        while (x < x2) : (x += 1) {
                            scanline[@bitCast(@as(isize, @intCast(x)))] += area + (step / @as(f32, @floatFromInt(@as(c_int, 2))));
                            area += step;
                        }
                    }
                    _ = @sizeOf(@TypeOf(if (fabs(@floatCast(area)) <= @as(f64, @floatCast(@as(f32, 1.01)))) @as(c_int, 1) else @as(c_int, 0)));
                    {
                        if (fabs(@floatCast(area)) <= @as(f64, @floatCast(@as(f32, 1.01)))) {} else {
                            __assert_fail("fabs(area) <= 1.01f", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3220, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
                        }
                    }
                    _ = @sizeOf(@TypeOf(if (sy1 > (y_final - @as(f32, 0.01))) @as(c_int, 1) else @as(c_int, 0)));
                    {
                        if (sy1 > (y_final - @as(f32, 0.01))) {} else {
                            __assert_fail("sy1 > y_final-0.01f", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3221, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
                        }
                    }
                    scanline[@bitCast(@as(isize, @intCast(x2)))] += area + (sign * stbtt__position_trapezoid_area(sy1 - y_final, @floatFromInt(x2), @as(f32, @floatFromInt(x2)) + @as(f32, 1.0), x_bottom, @as(f32, @floatFromInt(x2)) + @as(f32, 1.0)));
                    scanline_fill[@bitCast(@as(isize, @intCast(x2)))] += sign * (sy1 - sy0);
                }
            } else {
                var x: c_int = undefined;
                _ = &x;
                {
                    x = 0;
                    while (x < len) : (x += 1) {
                        var y0_1: f32 = y_top;
                        _ = &y0_1;
                        var x1: f32 = @floatFromInt(x);
                        _ = &x1;
                        var x2: f32 = @floatFromInt(x + @as(c_int, 1));
                        _ = &x2;
                        var x3: f32 = xb;
                        _ = &x3;
                        var y3: f32 = y_bottom;
                        _ = &y3;
                        var y1_2: f32 = ((@as(f32, @floatFromInt(x)) - x0) / dx) + y_top;
                        _ = &y1_2;
                        var y2: f32 = ((@as(f32, @floatFromInt(x + @as(c_int, 1))) - x0) / dx) + y_top;
                        _ = &y2;
                        if ((x0 < x1) and (x3 > x2)) {
                            stbtt__handle_clipped_edge(scanline, x, e, x0, y0_1, x1, y1_2);
                            stbtt__handle_clipped_edge(scanline, x, e, x1, y1_2, x2, y2);
                            stbtt__handle_clipped_edge(scanline, x, e, x2, y2, x3, y3);
                        } else if ((x3 < x1) and (x0 > x2)) {
                            stbtt__handle_clipped_edge(scanline, x, e, x0, y0_1, x2, y2);
                            stbtt__handle_clipped_edge(scanline, x, e, x2, y2, x1, y1_2);
                            stbtt__handle_clipped_edge(scanline, x, e, x1, y1_2, x3, y3);
                        } else if ((x0 < x1) and (x3 > x1)) {
                            stbtt__handle_clipped_edge(scanline, x, e, x0, y0_1, x1, y1_2);
                            stbtt__handle_clipped_edge(scanline, x, e, x1, y1_2, x3, y3);
                        } else if ((x3 < x1) and (x0 > x1)) {
                            stbtt__handle_clipped_edge(scanline, x, e, x0, y0_1, x1, y1_2);
                            stbtt__handle_clipped_edge(scanline, x, e, x1, y1_2, x3, y3);
                        } else if ((x0 < x2) and (x3 > x2)) {
                            stbtt__handle_clipped_edge(scanline, x, e, x0, y0_1, x2, y2);
                            stbtt__handle_clipped_edge(scanline, x, e, x2, y2, x3, y3);
                        } else if ((x3 < x2) and (x0 > x2)) {
                            stbtt__handle_clipped_edge(scanline, x, e, x0, y0_1, x2, y2);
                            stbtt__handle_clipped_edge(scanline, x, e, x2, y2, x3, y3);
                        } else {
                            stbtt__handle_clipped_edge(scanline, x, e, x0, y0_1, x3, y3);
                        }
                    }
                }
            }
        }
        e = e.*.next;
    }
}
pub fn stbtt__rasterize_sorted_edges(arg_result: [*c]stbtt__bitmap, arg_e: [*c]stbtt__edge, arg_n: c_int, arg_vsubsample: c_int, arg_off_x: c_int, arg_off_y: c_int, arg_userdata: ?*anyopaque) callconv(.c) void {
    var result = arg_result;
    _ = &result;
    var e = arg_e;
    _ = &e;
    var n = arg_n;
    _ = &n;
    var vsubsample = arg_vsubsample;
    _ = &vsubsample;
    var off_x = arg_off_x;
    _ = &off_x;
    var off_y = arg_off_y;
    _ = &off_y;
    var userdata = arg_userdata;
    _ = &userdata;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [94:0]u8 = "void stbtt__rasterize_sorted_edges(stbtt__bitmap *, stbtt__edge *, int, int, int, int, void *)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    var hh: stbtt__hheap = stbtt__hheap{
        .head = null,
        .first_free = null,
        .num_remaining_in_head_chunk = 0,
    };
    _ = &hh;
    var active: [*c]stbtt__active_edge = null;
    _ = &active;
    var y: c_int = undefined;
    _ = &y;
    var j: c_int = 0;
    _ = &j;
    var i: c_int = undefined;
    _ = &i;
    var scanline_data: [129]f32 = undefined;
    _ = &scanline_data;
    var scanline: [*c]f32 = undefined;
    _ = &scanline;
    var scanline2: [*c]f32 = undefined;
    _ = &scanline2;
    _ = @sizeOf(@TypeOf(vsubsample));
    if (result.*.w > @as(c_int, 64)) {
        scanline = @ptrCast(@alignCast(blk: {
            _ = &userdata;
            break :blk malloc(@as(c_ulong, @bitCast(@as(c_long, (result.*.w * @as(c_int, 2)) + @as(c_int, 1)))) *% @sizeOf(f32));
        }));
    } else {
        scanline = @ptrCast(@alignCast(&scanline_data));
    }
    scanline2 = scanline + @as(usize, @bitCast(@as(isize, @intCast(result.*.w))));
    y = off_y;
    e[@bitCast(@as(isize, @intCast(n)))].y0 = @as(f32, @floatFromInt(off_y + result.*.h)) + @as(f32, @floatFromInt(@as(c_int, 1)));
    while (j < result.*.h) {
        var scan_y_top: f32 = @as(f32, @floatFromInt(y)) + @as(f32, 0.0);
        _ = &scan_y_top;
        var scan_y_bottom: f32 = @as(f32, @floatFromInt(y)) + @as(f32, 1.0);
        _ = &scan_y_bottom;
        var step: [*c][*c]stbtt__active_edge = &active;
        _ = &step;
        _ = memset(@ptrCast(@alignCast(scanline)), 0, @as(c_ulong, @bitCast(@as(c_long, result.*.w))) *% @sizeOf(@TypeOf(scanline[@as(c_int, 0)])));
        _ = memset(@ptrCast(@alignCast(scanline2)), 0, @as(c_ulong, @bitCast(@as(c_long, result.*.w + @as(c_int, 1)))) *% @sizeOf(@TypeOf(scanline[@as(c_int, 0)])));
        while (step.* != null) {
            var z: [*c]stbtt__active_edge = step.*;
            _ = &z;
            if (z.*.ey <= scan_y_top) {
                step.* = z.*.next;
                _ = @sizeOf(@TypeOf(if (z.*.direction != 0) @as(c_int, 1) else @as(c_int, 0)));
                {
                    if (z.*.direction != 0) {} else {
                        __assert_fail("z->direction", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3331, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
                    }
                }
                z.*.direction = @floatFromInt(@as(c_int, 0));
                stbtt__hheap_free(&hh, @ptrCast(@alignCast(z)));
            } else {
                step = &step.*.*.next;
            }
        }
        while (e.*.y0 <= scan_y_bottom) {
            if (e.*.y0 != e.*.y1) {
                var z: [*c]stbtt__active_edge = stbtt__new_active(&hh, e, off_x, scan_y_top, userdata);
                _ = &z;
                if (@as(?*anyopaque, @ptrCast(@alignCast(z))) != @as(?*anyopaque, null)) {
                    if ((j == @as(c_int, 0)) and (off_y != @as(c_int, 0))) {
                        if (z.*.ey < scan_y_top) {
                            z.*.ey = scan_y_top;
                        }
                    }
                    _ = @sizeOf(@TypeOf(if (z.*.ey >= scan_y_top) @as(c_int, 1) else @as(c_int, 0)));
                    {
                        if (z.*.ey >= scan_y_top) {} else {
                            __assert_fail("z->ey >= scan_y_top", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3350, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
                        }
                    }
                    z.*.next = active;
                    active = z;
                }
            }
            e += 1;
        }
        if (active != null) {
            stbtt__fill_active_edges_new(scanline, scanline2 + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))), result.*.w, active, scan_y_top);
        }
        {
            var sum: f32 = @floatFromInt(@as(c_int, 0));
            _ = &sum;
            {
                i = 0;
                while (i < result.*.w) : (i += 1) {
                    var k: f32 = undefined;
                    _ = &k;
                    var m: c_int = undefined;
                    _ = &m;
                    sum += scanline2[@bitCast(@as(isize, @intCast(i)))];
                    k = scanline[@bitCast(@as(isize, @intCast(i)))] + sum;
                    k = (@as(f32, @floatCast(fabs(@floatCast(k)))) * @as(f32, @floatFromInt(@as(c_int, 255)))) + @as(f32, 0.5);
                    m = @intFromFloat(k);
                    if (m > @as(c_int, 255)) {
                        m = 255;
                    }
                    result.*.pixels[@bitCast(@as(isize, @intCast((j * result.*.stride) + i)))] = @bitCast(@as(i8, @truncate(m)));
                }
            }
        }
        step = &active;
        while (step.* != null) {
            var z: [*c]stbtt__active_edge = step.*;
            _ = &z;
            z.*.fx += z.*.fdx;
            step = &step.*.*.next;
        }
        y += 1;
        j += 1;
    }
    stbtt__hheap_cleanup(&hh, userdata);
    if (scanline != @as([*c]f32, @ptrCast(@alignCast(&scanline_data)))) {
        _ = &userdata;
        free(@ptrCast(@alignCast(scanline)));
    }
}
pub fn stbtt__sort_edges_ins_sort(arg_p: [*c]stbtt__edge, arg_n: c_int) callconv(.c) void {
    var p = arg_p;
    _ = &p;
    var n = arg_n;
    _ = &n;
    var i: c_int = undefined;
    _ = &i;
    var j: c_int = undefined;
    _ = &j;
    {
        i = 1;
        while (i < n) : (i += 1) {
            var t: stbtt__edge = p[@bitCast(@as(isize, @intCast(i)))];
            _ = &t;
            var a: [*c]stbtt__edge = &t;
            _ = &a;
            j = i;
            while (j > @as(c_int, 0)) {
                var b: [*c]stbtt__edge = &p[@bitCast(@as(isize, @intCast(j - @as(c_int, 1))))];
                _ = &b;
                var c: c_int = @intFromBool(a.*.y0 < b.*.y0);
                _ = &c;
                if (!(c != 0)) break;
                p[@bitCast(@as(isize, @intCast(j)))] = p[@bitCast(@as(isize, @intCast(j - @as(c_int, 1))))];
                j -= 1;
            }
            if (i != j) {
                p[@bitCast(@as(isize, @intCast(j)))] = t;
            }
        }
    }
}
pub fn stbtt__sort_edges_quicksort(arg_p: [*c]stbtt__edge, arg_n: c_int) callconv(.c) void {
    var p = arg_p;
    _ = &p;
    var n = arg_n;
    _ = &n;
    while (n > @as(c_int, 12)) {
        var t: stbtt__edge = undefined;
        _ = &t;
        var c01: c_int = undefined;
        _ = &c01;
        var c12: c_int = undefined;
        _ = &c12;
        var c: c_int = undefined;
        _ = &c;
        var m: c_int = undefined;
        _ = &m;
        var i: c_int = undefined;
        _ = &i;
        var j: c_int = undefined;
        _ = &j;
        m = n >> @intCast(@as(c_int, 1));
        c01 = @intFromBool((&p[@as(c_int, 0)]).*.y0 < (&p[@bitCast(@as(isize, @intCast(m)))]).*.y0);
        c12 = @intFromBool((&p[@bitCast(@as(isize, @intCast(m)))]).*.y0 < (&p[@bitCast(@as(isize, @intCast(n - @as(c_int, 1))))]).*.y0);
        if (c01 != c12) {
            var z: c_int = undefined;
            _ = &z;
            c = @intFromBool((&p[@as(c_int, 0)]).*.y0 < (&p[@bitCast(@as(isize, @intCast(n - @as(c_int, 1))))]).*.y0);
            z = if (c == c12) @as(c_int, 0) else n - @as(c_int, 1);
            t = p[@bitCast(@as(isize, @intCast(z)))];
            p[@bitCast(@as(isize, @intCast(z)))] = p[@bitCast(@as(isize, @intCast(m)))];
            p[@bitCast(@as(isize, @intCast(m)))] = t;
        }
        t = p[@as(c_int, 0)];
        p[@as(c_int, 0)] = p[@bitCast(@as(isize, @intCast(m)))];
        p[@bitCast(@as(isize, @intCast(m)))] = t;
        i = 1;
        j = n - @as(c_int, 1);
        while (true) {
            while (true) : (i += 1) {
                if (!((&p[@bitCast(@as(isize, @intCast(i)))]).*.y0 < (&p[@as(c_int, 0)]).*.y0)) break;
            }
            while (true) : (j -= 1) {
                if (!((&p[@as(c_int, 0)]).*.y0 < (&p[@bitCast(@as(isize, @intCast(j)))]).*.y0)) break;
            }
            if (i >= j) break;
            t = p[@bitCast(@as(isize, @intCast(i)))];
            p[@bitCast(@as(isize, @intCast(i)))] = p[@bitCast(@as(isize, @intCast(j)))];
            p[@bitCast(@as(isize, @intCast(j)))] = t;
            i += 1;
            j -= 1;
        }
        if (j < (n - i)) {
            stbtt__sort_edges_quicksort(p, j);
            p = p + @as(usize, @bitCast(@as(isize, @intCast(i))));
            n = n - i;
        } else {
            stbtt__sort_edges_quicksort(p + @as(usize, @bitCast(@as(isize, @intCast(i)))), n - i);
            n = j;
        }
    }
}
pub fn stbtt__sort_edges(arg_p: [*c]stbtt__edge, arg_n: c_int) callconv(.c) void {
    var p = arg_p;
    _ = &p;
    var n = arg_n;
    _ = &n;
    stbtt__sort_edges_quicksort(p, n);
    stbtt__sort_edges_ins_sort(p, n);
}
pub const stbtt__point = extern struct {
    x: f32 = 0,
    y: f32 = 0,
    pub const stbtt__add_point = __root.stbtt__add_point;
    pub const stbtt__tesselate_curve = __root.stbtt__tesselate_curve;
    pub const stbtt__tesselate_cubic = __root.stbtt__tesselate_cubic;
    pub const point = __root.stbtt__add_point;
    pub const curve = __root.stbtt__tesselate_curve;
    pub const cubic = __root.stbtt__tesselate_cubic;
};
pub fn stbtt__rasterize(arg_result: [*c]stbtt__bitmap, arg_pts: [*c]stbtt__point, arg_wcount: [*c]c_int, arg_windings: c_int, arg_scale_x: f32, arg_scale_y: f32, arg_shift_x: f32, arg_shift_y: f32, arg_off_x: c_int, arg_off_y: c_int, arg_invert: c_int, arg_userdata: ?*anyopaque) callconv(.c) void {
    var result = arg_result;
    _ = &result;
    var pts = arg_pts;
    _ = &pts;
    var wcount = arg_wcount;
    _ = &wcount;
    var windings = arg_windings;
    _ = &windings;
    var scale_x = arg_scale_x;
    _ = &scale_x;
    var scale_y = arg_scale_y;
    _ = &scale_y;
    var shift_x = arg_shift_x;
    _ = &shift_x;
    var shift_y = arg_shift_y;
    _ = &shift_y;
    var off_x = arg_off_x;
    _ = &off_x;
    var off_y = arg_off_y;
    _ = &off_y;
    var invert = arg_invert;
    _ = &invert;
    var userdata = arg_userdata;
    _ = &userdata;
    var y_scale_inv: f32 = if (invert != 0) -scale_y else scale_y;
    _ = &y_scale_inv;
    var e: [*c]stbtt__edge = undefined;
    _ = &e;
    var n: c_int = undefined;
    _ = &n;
    var i: c_int = undefined;
    _ = &i;
    var j: c_int = undefined;
    _ = &j;
    var k: c_int = undefined;
    _ = &k;
    var m: c_int = undefined;
    _ = &m;
    var vsubsample: c_int = 1;
    _ = &vsubsample;
    n = 0;
    {
        i = 0;
        while (i < windings) : (i += 1) {
            n += wcount[@bitCast(@as(isize, @intCast(i)))];
        }
    }
    e = @ptrCast(@alignCast(blk: {
        _ = &userdata;
        break :blk malloc(@sizeOf(@TypeOf(e.*)) *% @as(c_ulong, @bitCast(@as(c_long, n + @as(c_int, 1)))));
    }));
    if (e == @as([*c]stbtt__edge, @ptrFromInt(@as(usize, @intCast(@as(c_int, 0)))))) return;
    n = 0;
    m = 0;
    {
        i = 0;
        while (i < windings) : (i += 1) {
            var p: [*c]stbtt__point = pts + @as(usize, @bitCast(@as(isize, @intCast(m))));
            _ = &p;
            m += wcount[@bitCast(@as(isize, @intCast(i)))];
            j = wcount[@bitCast(@as(isize, @intCast(i)))] - @as(c_int, 1);
            {
                k = 0;
                while (k < wcount[@bitCast(@as(isize, @intCast(i)))]) : (j = blk: {
                    const ref = &k;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                }) {
                    var a: c_int = k;
                    _ = &a;
                    var b: c_int = j;
                    _ = &b;
                    if (p[@bitCast(@as(isize, @intCast(j)))].y == p[@bitCast(@as(isize, @intCast(k)))].y) continue;
                    e[@bitCast(@as(isize, @intCast(n)))].invert = 0;
                    if ((if (invert != 0) @intFromBool(p[@bitCast(@as(isize, @intCast(j)))].y > p[@bitCast(@as(isize, @intCast(k)))].y) else @intFromBool(p[@bitCast(@as(isize, @intCast(j)))].y < p[@bitCast(@as(isize, @intCast(k)))].y)) != 0) {
                        e[@bitCast(@as(isize, @intCast(n)))].invert = 1;
                        a = j;
                        b = k;
                    }
                    e[@bitCast(@as(isize, @intCast(n)))].x0 = (p[@bitCast(@as(isize, @intCast(a)))].x * scale_x) + shift_x;
                    e[@bitCast(@as(isize, @intCast(n)))].y0 = ((p[@bitCast(@as(isize, @intCast(a)))].y * y_scale_inv) + shift_y) * @as(f32, @floatFromInt(vsubsample));
                    e[@bitCast(@as(isize, @intCast(n)))].x1 = (p[@bitCast(@as(isize, @intCast(b)))].x * scale_x) + shift_x;
                    e[@bitCast(@as(isize, @intCast(n)))].y1 = ((p[@bitCast(@as(isize, @intCast(b)))].y * y_scale_inv) + shift_y) * @as(f32, @floatFromInt(vsubsample));
                    n += 1;
                }
            }
        }
    }
    stbtt__sort_edges(e, n);
    stbtt__rasterize_sorted_edges(result, e, n, vsubsample, off_x, off_y, userdata);
    _ = &userdata;
    free(@ptrCast(@alignCast(e)));
}
pub fn stbtt__add_point(arg_points: [*c]stbtt__point, arg_n: c_int, arg_x: f32, arg_y: f32) callconv(.c) void {
    var points = arg_points;
    _ = &points;
    var n = arg_n;
    _ = &n;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    if (!(points != null)) return;
    points[@bitCast(@as(isize, @intCast(n)))].x = x;
    points[@bitCast(@as(isize, @intCast(n)))].y = y;
}
pub fn stbtt__tesselate_curve(arg_points: [*c]stbtt__point, arg_num_points: [*c]c_int, arg_x0: f32, arg_y0_1: f32, arg_x1: f32, arg_y1_2: f32, arg_x2: f32, arg_y2: f32, arg_objspace_flatness_squared: f32, arg_n: c_int) callconv(.c) c_int {
    var points = arg_points;
    _ = &points;
    var num_points = arg_num_points;
    _ = &num_points;
    var x0 = arg_x0;
    _ = &x0;
    var y0_1 = arg_y0_1;
    _ = &y0_1;
    var x1 = arg_x1;
    _ = &x1;
    var y1_2 = arg_y1_2;
    _ = &y1_2;
    var x2 = arg_x2;
    _ = &x2;
    var y2 = arg_y2;
    _ = &y2;
    var objspace_flatness_squared = arg_objspace_flatness_squared;
    _ = &objspace_flatness_squared;
    var n = arg_n;
    _ = &n;
    var mx: f32 = ((x0 + (@as(f32, @floatFromInt(@as(c_int, 2))) * x1)) + x2) / @as(f32, @floatFromInt(@as(c_int, 4)));
    _ = &mx;
    var my: f32 = ((y0_1 + (@as(f32, @floatFromInt(@as(c_int, 2))) * y1_2)) + y2) / @as(f32, @floatFromInt(@as(c_int, 4)));
    _ = &my;
    var dx: f32 = ((x0 + x2) / @as(f32, @floatFromInt(@as(c_int, 2)))) - mx;
    _ = &dx;
    var dy: f32 = ((y0_1 + y2) / @as(f32, @floatFromInt(@as(c_int, 2)))) - my;
    _ = &dy;
    if (n > @as(c_int, 16)) return 1;
    if (((dx * dx) + (dy * dy)) > objspace_flatness_squared) {
        _ = stbtt__tesselate_curve(points, num_points, x0, y0_1, (x0 + x1) / @as(f32, 2.0), (y0_1 + y1_2) / @as(f32, 2.0), mx, my, objspace_flatness_squared, n + @as(c_int, 1));
        _ = stbtt__tesselate_curve(points, num_points, mx, my, (x1 + x2) / @as(f32, 2.0), (y1_2 + y2) / @as(f32, 2.0), x2, y2, objspace_flatness_squared, n + @as(c_int, 1));
    } else {
        stbtt__add_point(points, num_points.*, x2, y2);
        num_points.* = num_points.* + @as(c_int, 1);
    }
    return 1;
}
pub fn stbtt__tesselate_cubic(arg_points: [*c]stbtt__point, arg_num_points: [*c]c_int, arg_x0: f32, arg_y0_1: f32, arg_x1: f32, arg_y1_2: f32, arg_x2: f32, arg_y2: f32, arg_x3: f32, arg_y3: f32, arg_objspace_flatness_squared: f32, arg_n: c_int) callconv(.c) void {
    var points = arg_points;
    _ = &points;
    var num_points = arg_num_points;
    _ = &num_points;
    var x0 = arg_x0;
    _ = &x0;
    var y0_1 = arg_y0_1;
    _ = &y0_1;
    var x1 = arg_x1;
    _ = &x1;
    var y1_2 = arg_y1_2;
    _ = &y1_2;
    var x2 = arg_x2;
    _ = &x2;
    var y2 = arg_y2;
    _ = &y2;
    var x3 = arg_x3;
    _ = &x3;
    var y3 = arg_y3;
    _ = &y3;
    var objspace_flatness_squared = arg_objspace_flatness_squared;
    _ = &objspace_flatness_squared;
    var n = arg_n;
    _ = &n;
    var dx0: f32 = x1 - x0;
    _ = &dx0;
    var dy0: f32 = y1_2 - y0_1;
    _ = &dy0;
    var dx1: f32 = x2 - x1;
    _ = &dx1;
    var dy1: f32 = y2 - y1_2;
    _ = &dy1;
    var dx2: f32 = x3 - x2;
    _ = &dx2;
    var dy2: f32 = y3 - y2;
    _ = &dy2;
    var dx: f32 = x3 - x0;
    _ = &dx;
    var dy: f32 = y3 - y0_1;
    _ = &dy;
    var longlen: f32 = @floatCast((sqrt(@floatCast((dx0 * dx0) + (dy0 * dy0))) + sqrt(@floatCast((dx1 * dx1) + (dy1 * dy1)))) + sqrt(@floatCast((dx2 * dx2) + (dy2 * dy2))));
    _ = &longlen;
    var shortlen: f32 = @floatCast(sqrt(@floatCast((dx * dx) + (dy * dy))));
    _ = &shortlen;
    var flatness_squared: f32 = (longlen * longlen) - (shortlen * shortlen);
    _ = &flatness_squared;
    if (n > @as(c_int, 16)) return;
    if (flatness_squared > objspace_flatness_squared) {
        var x01: f32 = (x0 + x1) / @as(f32, @floatFromInt(@as(c_int, 2)));
        _ = &x01;
        var y01: f32 = (y0_1 + y1_2) / @as(f32, @floatFromInt(@as(c_int, 2)));
        _ = &y01;
        var x12: f32 = (x1 + x2) / @as(f32, @floatFromInt(@as(c_int, 2)));
        _ = &x12;
        var y12: f32 = (y1_2 + y2) / @as(f32, @floatFromInt(@as(c_int, 2)));
        _ = &y12;
        var x23: f32 = (x2 + x3) / @as(f32, @floatFromInt(@as(c_int, 2)));
        _ = &x23;
        var y23: f32 = (y2 + y3) / @as(f32, @floatFromInt(@as(c_int, 2)));
        _ = &y23;
        var xa: f32 = (x01 + x12) / @as(f32, @floatFromInt(@as(c_int, 2)));
        _ = &xa;
        var ya: f32 = (y01 + y12) / @as(f32, @floatFromInt(@as(c_int, 2)));
        _ = &ya;
        var xb: f32 = (x12 + x23) / @as(f32, @floatFromInt(@as(c_int, 2)));
        _ = &xb;
        var yb: f32 = (y12 + y23) / @as(f32, @floatFromInt(@as(c_int, 2)));
        _ = &yb;
        var mx: f32 = (xa + xb) / @as(f32, @floatFromInt(@as(c_int, 2)));
        _ = &mx;
        var my: f32 = (ya + yb) / @as(f32, @floatFromInt(@as(c_int, 2)));
        _ = &my;
        stbtt__tesselate_cubic(points, num_points, x0, y0_1, x01, y01, xa, ya, mx, my, objspace_flatness_squared, n + @as(c_int, 1));
        stbtt__tesselate_cubic(points, num_points, mx, my, xb, yb, x23, y23, x3, y3, objspace_flatness_squared, n + @as(c_int, 1));
    } else {
        stbtt__add_point(points, num_points.*, x3, y3);
        num_points.* = num_points.* + @as(c_int, 1);
    }
}

pub fn stbtt_FlattenCurves(arg_vertices: [*c]stbtt_vertex, arg_num_verts: c_int, arg_objspace_flatness: f32, arg_contour_lengths: [*c][*c]c_int, arg_num_contours: [*c]c_int, arg_userdata: ?*anyopaque) callconv(.c) [*c]stbtt__point {
    var vertices = arg_vertices;
    var num_verts = arg_num_verts;
    var objspace_flatness = arg_objspace_flatness;
    var contour_lengths = arg_contour_lengths;
    var num_contours = arg_num_contours;
    var userdata = arg_userdata;
    _ = &vertices;
    _ = &num_verts;
    _ = &objspace_flatness;
    _ = &contour_lengths;
    _ = &num_contours;
    _ = &userdata;

    var points: [*c]stbtt__point = null;
    var num_points: c_int = 0;
    const objspace_flatness_squared = objspace_flatness * objspace_flatness;
    var contour_count: c_int = 0;
    var i: c_int = 0;
    while (i < num_verts) : (i += 1) {
        if (vertices[@intCast(i)].@"type" == STBTT_vmove) contour_count += 1;
    }

    num_contours.* = contour_count;
    if (contour_count == 0) return null;

    contour_lengths.* = @ptrCast(@alignCast(malloc(@sizeOf(c_int) * @as(usize, @intCast(contour_count)))));
    if (contour_lengths.* == null) {
        num_contours.* = 0;
        return null;
    }

    var pass: c_int = 0;
    while (pass < 2) : (pass += 1) {
        var x: f32 = 0;
        var y: f32 = 0;
        if (pass == 1) {
            points = @ptrCast(@alignCast(malloc(@sizeOf(stbtt__point) * @as(usize, @intCast(num_points)))));
            if (points == null) {
                free(contour_lengths.*);
                contour_lengths.* = null;
                num_contours.* = 0;
                return null;
            }
        }

        num_points = 0;
        var n: c_int = -1;
        var start: c_int = 0;
        i = 0;
        while (i < num_verts) : (i += 1) {
            const v = vertices[@intCast(i)];
            switch (v.@"type") {
                STBTT_vmove => {
                    if (n >= 0) contour_lengths.*[@intCast(n)] = num_points - start;
                    n += 1;
                    start = num_points;
                    x = @floatFromInt(v.x);
                    y = @floatFromInt(v.y);
                    stbtt__add_point(points, num_points, x, y);
                    num_points += 1;
                },
                STBTT_vline => {
                    x = @floatFromInt(v.x);
                    y = @floatFromInt(v.y);
                    stbtt__add_point(points, num_points, x, y);
                    num_points += 1;
                },
                STBTT_vcurve => {
                    _ = stbtt__tesselate_curve(points, &num_points, x, y, @floatFromInt(v.cx), @floatFromInt(v.cy), @floatFromInt(v.x), @floatFromInt(v.y), objspace_flatness_squared, 0);
                    x = @floatFromInt(v.x);
                    y = @floatFromInt(v.y);
                },
                STBTT_vcubic => {
                    stbtt__tesselate_cubic(points, &num_points, x, y, @floatFromInt(v.cx), @floatFromInt(v.cy), @floatFromInt(v.cx1), @floatFromInt(v.cy1), @floatFromInt(v.x), @floatFromInt(v.y), objspace_flatness_squared, 0);
                    x = @floatFromInt(v.x);
                    y = @floatFromInt(v.y);
                },
                else => {},
            }
        }
        if (n >= 0) contour_lengths.*[@intCast(n)] = num_points - start;
    }

    return points;
}

pub fn stbtt_BakeFontBitmap_internal(arg_data: [*c]u8, arg_offset: c_int, arg_pixel_height: f32, arg_pixels: [*c]u8, arg_pw: c_int, arg_ph: c_int, arg_first_char: c_int, arg_num_chars: c_int, arg_chardata: [*c]stbtt_bakedchar) callconv(.c) c_int {
    var data = arg_data;
    _ = &data;
    var offset = arg_offset;
    _ = &offset;
    var pixel_height = arg_pixel_height;
    _ = &pixel_height;
    var pixels = arg_pixels;
    _ = &pixels;
    var pw = arg_pw;
    _ = &pw;
    var ph = arg_ph;
    _ = &ph;
    var first_char = arg_first_char;
    _ = &first_char;
    var num_chars = arg_num_chars;
    _ = &num_chars;
    var chardata = arg_chardata;
    _ = &chardata;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [118:0]u8 = "int stbtt_BakeFontBitmap_internal(unsigned char *, int, float, unsigned char *, int, int, int, int, stbtt_bakedchar *)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    var scale: f32 = undefined;
    _ = &scale;
    var x: c_int = undefined;
    _ = &x;
    var y: c_int = undefined;
    _ = &y;
    var bottom_y: c_int = undefined;
    _ = &bottom_y;
    var i: c_int = undefined;
    _ = &i;
    var f: stbtt_fontinfo = undefined;
    _ = &f;
    f.userdata = null;
    if (!(stbtt_InitFont(&f, data, offset) != 0)) return -@as(c_int, 1);
    _ = memset(@ptrCast(@alignCast(pixels)), 0, @bitCast(@as(c_long, pw * ph)));
    x = blk: {
        const tmp = @as(c_int, 1);
        y = tmp;
        break :blk tmp;
    };
    bottom_y = 1;
    scale = stbtt_ScaleForPixelHeight(&f, pixel_height);
    {
        i = 0;
        while (i < num_chars) : (i += 1) {
            var advance: c_int = undefined;
            _ = &advance;
            var lsb: c_int = undefined;
            _ = &lsb;
            var x0: c_int = undefined;
            _ = &x0;
            var y0_1: c_int = undefined;
            _ = &y0_1;
            var x1: c_int = undefined;
            _ = &x1;
            var y1_2: c_int = undefined;
            _ = &y1_2;
            var gw: c_int = undefined;
            _ = &gw;
            var gh: c_int = undefined;
            _ = &gh;
            var g: c_int = stbtt_FindGlyphIndex(&f, first_char + i);
            _ = &g;
            stbtt_GetGlyphHMetrics(&f, g, &advance, &lsb);
            stbtt_GetGlyphBitmapBox(&f, g, scale, scale, &x0, &y0_1, &x1, &y1_2);
            gw = x1 - x0;
            gh = y1_2 - y0_1;
            if (((x + gw) + @as(c_int, 1)) >= pw) {
                y = bottom_y;
                x = 1;
            }
            if (((y + gh) + @as(c_int, 1)) >= ph) return -i;
            _ = @sizeOf(@TypeOf(if ((x + gw) < pw) @as(c_int, 1) else @as(c_int, 0)));
            {
                if ((x + gw) < pw) {} else {
                    __assert_fail("x+gw < pw", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3842, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
                }
            }
            _ = @sizeOf(@TypeOf(if ((y + gh) < ph) @as(c_int, 1) else @as(c_int, 0)));
            {
                if ((y + gh) < ph) {} else {
                    __assert_fail("y+gh < ph", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 3843, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
                }
            }
            stbtt_MakeGlyphBitmap(&f, (pixels + @as(usize, @bitCast(@as(isize, @intCast(x))))) + @as(usize, @bitCast(@as(isize, @intCast(y * pw)))), gw, gh, pw, scale, scale, g);
            chardata[@bitCast(@as(isize, @intCast(i)))].x0 = @bitCast(@as(c_short, @as(stbtt_int16, @truncate(x))));
            chardata[@bitCast(@as(isize, @intCast(i)))].y0 = @bitCast(@as(c_short, @as(stbtt_int16, @truncate(y))));
            chardata[@bitCast(@as(isize, @intCast(i)))].x1 = @bitCast(@as(c_short, @as(stbtt_int16, @truncate(x + gw))));
            chardata[@bitCast(@as(isize, @intCast(i)))].y1 = @bitCast(@as(c_short, @as(stbtt_int16, @truncate(y + gh))));
            chardata[@bitCast(@as(isize, @intCast(i)))].xadvance = scale * @as(f32, @floatFromInt(advance));
            chardata[@bitCast(@as(isize, @intCast(i)))].xoff = @floatFromInt(x0);
            chardata[@bitCast(@as(isize, @intCast(i)))].yoff = @floatFromInt(y0_1);
            x = (x + gw) + @as(c_int, 1);
            if (((y + gh) + @as(c_int, 1)) > bottom_y) {
                bottom_y = (y + gh) + @as(c_int, 1);
            }
        }
    }
    return bottom_y;
}
pub const stbrp_context = extern struct {
    width: c_int = 0,
    height: c_int = 0,
    x: c_int = 0,
    y: c_int = 0,
    bottom_y: c_int = 0,
    pub const stbrp_init_target = __root.stbrp_init_target;
    pub const stbrp_pack_rects = __root.stbrp_pack_rects;
    pub const target = __root.stbrp_init_target;
    pub const rects = __root.stbrp_pack_rects;
};
pub const stbrp_node = extern struct {
    x: u8 = 0,
};
pub fn stbrp_init_target(arg_con: [*c]stbrp_context, arg_pw: c_int, arg_ph: c_int, arg_nodes: [*c]stbrp_node, arg_num_nodes: c_int) callconv(.c) void {
    var con = arg_con;
    _ = &con;
    var pw = arg_pw;
    _ = &pw;
    var ph = arg_ph;
    _ = &ph;
    var nodes = arg_nodes;
    _ = &nodes;
    var num_nodes = arg_num_nodes;
    _ = &num_nodes;
    con.*.width = pw;
    con.*.height = ph;
    con.*.x = 0;
    con.*.y = 0;
    con.*.bottom_y = 0;
    _ = @sizeOf(@TypeOf(nodes));
    _ = @sizeOf(@TypeOf(num_nodes));
}
pub fn stbrp_pack_rects(arg_con: [*c]stbrp_context, arg_rects: [*c]stbrp_rect, arg_num_rects: c_int) callconv(.c) void {
    var con = arg_con;
    _ = &con;
    var rects = arg_rects;
    _ = &rects;
    var num_rects = arg_num_rects;
    _ = &num_rects;
    var i: c_int = undefined;
    _ = &i;
    {
        i = 0;
        while (i < num_rects) : (i += 1) {
            if ((con.*.x + rects[@bitCast(@as(isize, @intCast(i)))].w) > con.*.width) {
                con.*.x = 0;
                con.*.y = con.*.bottom_y;
            }
            if ((con.*.y + rects[@bitCast(@as(isize, @intCast(i)))].h) > con.*.height) break;
            rects[@bitCast(@as(isize, @intCast(i)))].x = con.*.x;
            rects[@bitCast(@as(isize, @intCast(i)))].y = con.*.y;
            rects[@bitCast(@as(isize, @intCast(i)))].was_packed = 1;
            con.*.x += rects[@bitCast(@as(isize, @intCast(i)))].w;
            if ((con.*.y + rects[@bitCast(@as(isize, @intCast(i)))].h) > con.*.bottom_y) {
                con.*.bottom_y = con.*.y + rects[@bitCast(@as(isize, @intCast(i)))].h;
            }
        }
    }
    while (i < num_rects) : (i += 1) {
        rects[@bitCast(@as(isize, @intCast(i)))].was_packed = 0;
    }
}
pub fn stbtt__h_prefilter(arg_pixels: [*c]u8, arg_w: c_int, arg_h: c_int, arg_stride_in_bytes: c_int, arg_kernel_width: c_uint) callconv(.c) void {
    var pixels = arg_pixels;
    _ = &pixels;
    var w = arg_w;
    _ = &w;
    var h = arg_h;
    _ = &h;
    var stride_in_bytes = arg_stride_in_bytes;
    _ = &stride_in_bytes;
    var kernel_width = arg_kernel_width;
    _ = &kernel_width;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [69:0]u8 = "void stbtt__h_prefilter(unsigned char *, int, int, int, unsigned int)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    var buffer: [8]u8 = undefined;
    _ = &buffer;
    var safe_w: c_int = @bitCast(@as(c_uint, @truncate(@as(c_uint, @bitCast(@as(c_int, w))) -% kernel_width)));
    _ = &safe_w;
    var j: c_int = undefined;
    _ = &j;
    _ = memset(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&buffer))))), 0, STBTT_MAX_OVERSAMPLE);
    {
        j = 0;
        while (j < h) : (j += 1) {
            var i: c_int = undefined;
            _ = &i;
            var total: c_uint = undefined;
            _ = &total;
            _ = memset(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&buffer))))), 0, kernel_width);
            total = 0;
            while (true) {
                switch (kernel_width) {
                    @as(c_uint, 2) => {
                        {
                            i = 0;
                            while (i <= safe_w) : (i += 1) {
                                total +%= @bitCast(@as(c_int, @as(c_int, pixels[@bitCast(@as(isize, @intCast(i)))]) - @as(c_int, buffer[@bitCast(@as(isize, @intCast(i & (STBTT_MAX_OVERSAMPLE - @as(c_int, 1)))))])));
                                buffer[(@as(c_uint, @bitCast(@as(c_int, i))) +% kernel_width) & @as(c_uint, @bitCast(@as(c_int, STBTT_MAX_OVERSAMPLE - @as(c_int, 1))))] = pixels[@bitCast(@as(isize, @intCast(i)))];
                                pixels[@bitCast(@as(isize, @intCast(i)))] = @truncate(total / @as(c_uint, 2));
                            }
                        }
                        break;
                    },
                    @as(c_uint, 3) => {
                        {
                            i = 0;
                            while (i <= safe_w) : (i += 1) {
                                total +%= @bitCast(@as(c_int, @as(c_int, pixels[@bitCast(@as(isize, @intCast(i)))]) - @as(c_int, buffer[@bitCast(@as(isize, @intCast(i & (STBTT_MAX_OVERSAMPLE - @as(c_int, 1)))))])));
                                buffer[(@as(c_uint, @bitCast(@as(c_int, i))) +% kernel_width) & @as(c_uint, @bitCast(@as(c_int, STBTT_MAX_OVERSAMPLE - @as(c_int, 1))))] = pixels[@bitCast(@as(isize, @intCast(i)))];
                                pixels[@bitCast(@as(isize, @intCast(i)))] = @truncate(total / @as(c_uint, 3));
                            }
                        }
                        break;
                    },
                    @as(c_uint, 4) => {
                        {
                            i = 0;
                            while (i <= safe_w) : (i += 1) {
                                total +%= @bitCast(@as(c_int, @as(c_int, pixels[@bitCast(@as(isize, @intCast(i)))]) - @as(c_int, buffer[@bitCast(@as(isize, @intCast(i & (STBTT_MAX_OVERSAMPLE - @as(c_int, 1)))))])));
                                buffer[(@as(c_uint, @bitCast(@as(c_int, i))) +% kernel_width) & @as(c_uint, @bitCast(@as(c_int, STBTT_MAX_OVERSAMPLE - @as(c_int, 1))))] = pixels[@bitCast(@as(isize, @intCast(i)))];
                                pixels[@bitCast(@as(isize, @intCast(i)))] = @truncate(total / @as(c_uint, 4));
                            }
                        }
                        break;
                    },
                    @as(c_uint, 5) => {
                        {
                            i = 0;
                            while (i <= safe_w) : (i += 1) {
                                total +%= @bitCast(@as(c_int, @as(c_int, pixels[@bitCast(@as(isize, @intCast(i)))]) - @as(c_int, buffer[@bitCast(@as(isize, @intCast(i & (STBTT_MAX_OVERSAMPLE - @as(c_int, 1)))))])));
                                buffer[(@as(c_uint, @bitCast(@as(c_int, i))) +% kernel_width) & @as(c_uint, @bitCast(@as(c_int, STBTT_MAX_OVERSAMPLE - @as(c_int, 1))))] = pixels[@bitCast(@as(isize, @intCast(i)))];
                                pixels[@bitCast(@as(isize, @intCast(i)))] = @truncate(total / @as(c_uint, 5));
                            }
                        }
                        break;
                    },
                    else => {
                        {
                            i = 0;
                            while (i <= safe_w) : (i += 1) {
                                total +%= @bitCast(@as(c_int, @as(c_int, pixels[@bitCast(@as(isize, @intCast(i)))]) - @as(c_int, buffer[@bitCast(@as(isize, @intCast(i & (STBTT_MAX_OVERSAMPLE - @as(c_int, 1)))))])));
                                buffer[(@as(c_uint, @bitCast(@as(c_int, i))) +% kernel_width) & @as(c_uint, @bitCast(@as(c_int, STBTT_MAX_OVERSAMPLE - @as(c_int, 1))))] = pixels[@bitCast(@as(isize, @intCast(i)))];
                                pixels[@bitCast(@as(isize, @intCast(i)))] = @truncate(total / kernel_width);
                            }
                        }
                        break;
                    },
                }
                break;
            }
            while (i < w) : (i += 1) {
                _ = @sizeOf(@TypeOf(if (@as(c_int, pixels[@bitCast(@as(isize, @intCast(i)))]) == @as(c_int, 0)) @as(c_int, 1) else @as(c_int, 0)));
                {
                    if (@as(c_int, pixels[@bitCast(@as(isize, @intCast(i)))]) == @as(c_int, 0)) {} else {
                        __assert_fail("pixels[i] == 0", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 4065, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
                    }
                }
                total -%= @bitCast(@as(c_int, @as(c_int, buffer[@bitCast(@as(isize, @intCast(i & (STBTT_MAX_OVERSAMPLE - @as(c_int, 1)))))])));
                pixels[@bitCast(@as(isize, @intCast(i)))] = @truncate(total / kernel_width);
            }
            pixels += @as(usize, @bitCast(@as(isize, @intCast(stride_in_bytes))));
        }
    }
}
pub fn stbtt__v_prefilter(arg_pixels: [*c]u8, arg_w: c_int, arg_h: c_int, arg_stride_in_bytes: c_int, arg_kernel_width: c_uint) callconv(.c) void {
    var pixels = arg_pixels;
    _ = &pixels;
    var w = arg_w;
    _ = &w;
    var h = arg_h;
    _ = &h;
    var stride_in_bytes = arg_stride_in_bytes;
    _ = &stride_in_bytes;
    var kernel_width = arg_kernel_width;
    _ = &kernel_width;
    const static_local___PRETTY_FUNCTION__ = struct {
        const __PRETTY_FUNCTION__: [69:0]u8 = "void stbtt__v_prefilter(unsigned char *, int, int, int, unsigned int)".*;
    };
    _ = &static_local___PRETTY_FUNCTION__;
    var buffer: [8]u8 = undefined;
    _ = &buffer;
    var safe_h: c_int = @bitCast(@as(c_uint, @truncate(@as(c_uint, @bitCast(@as(c_int, h))) -% kernel_width)));
    _ = &safe_h;
    var j: c_int = undefined;
    _ = &j;
    _ = memset(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&buffer))))), 0, STBTT_MAX_OVERSAMPLE);
    {
        j = 0;
        while (j < w) : (j += 1) {
            var i: c_int = undefined;
            _ = &i;
            var total: c_uint = undefined;
            _ = &total;
            _ = memset(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&buffer))))), 0, kernel_width);
            total = 0;
            while (true) {
                switch (kernel_width) {
                    @as(c_uint, 2) => {
                        {
                            i = 0;
                            while (i <= safe_h) : (i += 1) {
                                total +%= @bitCast(@as(c_int, @as(c_int, pixels[@bitCast(@as(isize, @intCast(i * stride_in_bytes)))]) - @as(c_int, buffer[@bitCast(@as(isize, @intCast(i & (STBTT_MAX_OVERSAMPLE - @as(c_int, 1)))))])));
                                buffer[(@as(c_uint, @bitCast(@as(c_int, i))) +% kernel_width) & @as(c_uint, @bitCast(@as(c_int, STBTT_MAX_OVERSAMPLE - @as(c_int, 1))))] = pixels[@bitCast(@as(isize, @intCast(i * stride_in_bytes)))];
                                pixels[@bitCast(@as(isize, @intCast(i * stride_in_bytes)))] = @truncate(total / @as(c_uint, 2));
                            }
                        }
                        break;
                    },
                    @as(c_uint, 3) => {
                        {
                            i = 0;
                            while (i <= safe_h) : (i += 1) {
                                total +%= @bitCast(@as(c_int, @as(c_int, pixels[@bitCast(@as(isize, @intCast(i * stride_in_bytes)))]) - @as(c_int, buffer[@bitCast(@as(isize, @intCast(i & (STBTT_MAX_OVERSAMPLE - @as(c_int, 1)))))])));
                                buffer[(@as(c_uint, @bitCast(@as(c_int, i))) +% kernel_width) & @as(c_uint, @bitCast(@as(c_int, STBTT_MAX_OVERSAMPLE - @as(c_int, 1))))] = pixels[@bitCast(@as(isize, @intCast(i * stride_in_bytes)))];
                                pixels[@bitCast(@as(isize, @intCast(i * stride_in_bytes)))] = @truncate(total / @as(c_uint, 3));
                            }
                        }
                        break;
                    },
                    @as(c_uint, 4) => {
                        {
                            i = 0;
                            while (i <= safe_h) : (i += 1) {
                                total +%= @bitCast(@as(c_int, @as(c_int, pixels[@bitCast(@as(isize, @intCast(i * stride_in_bytes)))]) - @as(c_int, buffer[@bitCast(@as(isize, @intCast(i & (STBTT_MAX_OVERSAMPLE - @as(c_int, 1)))))])));
                                buffer[(@as(c_uint, @bitCast(@as(c_int, i))) +% kernel_width) & @as(c_uint, @bitCast(@as(c_int, STBTT_MAX_OVERSAMPLE - @as(c_int, 1))))] = pixels[@bitCast(@as(isize, @intCast(i * stride_in_bytes)))];
                                pixels[@bitCast(@as(isize, @intCast(i * stride_in_bytes)))] = @truncate(total / @as(c_uint, 4));
                            }
                        }
                        break;
                    },
                    @as(c_uint, 5) => {
                        {
                            i = 0;
                            while (i <= safe_h) : (i += 1) {
                                total +%= @bitCast(@as(c_int, @as(c_int, pixels[@bitCast(@as(isize, @intCast(i * stride_in_bytes)))]) - @as(c_int, buffer[@bitCast(@as(isize, @intCast(i & (STBTT_MAX_OVERSAMPLE - @as(c_int, 1)))))])));
                                buffer[(@as(c_uint, @bitCast(@as(c_int, i))) +% kernel_width) & @as(c_uint, @bitCast(@as(c_int, STBTT_MAX_OVERSAMPLE - @as(c_int, 1))))] = pixels[@bitCast(@as(isize, @intCast(i * stride_in_bytes)))];
                                pixels[@bitCast(@as(isize, @intCast(i * stride_in_bytes)))] = @truncate(total / @as(c_uint, 5));
                            }
                        }
                        break;
                    },
                    else => {
                        {
                            i = 0;
                            while (i <= safe_h) : (i += 1) {
                                total +%= @bitCast(@as(c_int, @as(c_int, pixels[@bitCast(@as(isize, @intCast(i * stride_in_bytes)))]) - @as(c_int, buffer[@bitCast(@as(isize, @intCast(i & (STBTT_MAX_OVERSAMPLE - @as(c_int, 1)))))])));
                                buffer[(@as(c_uint, @bitCast(@as(c_int, i))) +% kernel_width) & @as(c_uint, @bitCast(@as(c_int, STBTT_MAX_OVERSAMPLE - @as(c_int, 1))))] = pixels[@bitCast(@as(isize, @intCast(i * stride_in_bytes)))];
                                pixels[@bitCast(@as(isize, @intCast(i * stride_in_bytes)))] = @truncate(total / kernel_width);
                            }
                        }
                        break;
                    },
                }
                break;
            }
            while (i < h) : (i += 1) {
                _ = @sizeOf(@TypeOf(if (@as(c_int, pixels[@bitCast(@as(isize, @intCast(i * stride_in_bytes)))]) == @as(c_int, 0)) @as(c_int, 1) else @as(c_int, 0)));
                {
                    if (@as(c_int, pixels[@bitCast(@as(isize, @intCast(i * stride_in_bytes)))]) == @as(c_int, 0)) {} else {
                        __assert_fail("pixels[i*stride_in_bytes] == 0", "/home/ben/prog/ecksell/src/render/../include/stb_truetype.h", 4127, @ptrCast(@alignCast(&static_local___PRETTY_FUNCTION__.__PRETTY_FUNCTION__)));
                    }
                }
                total -%= @bitCast(@as(c_int, @as(c_int, buffer[@bitCast(@as(isize, @intCast(i & (STBTT_MAX_OVERSAMPLE - @as(c_int, 1)))))])));
                pixels[@bitCast(@as(isize, @intCast(i * stride_in_bytes)))] = @truncate(total / kernel_width);
            }
            pixels += @as(usize, @bitCast(@as(isize, @intCast(1))));
        }
    }
}
pub fn stbtt__oversample_shift(arg_oversample: c_int) callconv(.c) f32 {
    var oversample = arg_oversample;
    _ = &oversample;
    if (!(oversample != 0)) return 0.0;
    return @as(f32, @floatFromInt(-(oversample - @as(c_int, 1)))) / (@as(f32, 2.0) * @as(f32, @floatFromInt(oversample)));
}
pub fn stbtt__ray_intersect_bezier(arg_orig: [*c]f32, arg_ray: [*c]f32, arg_q0: [*c]f32, arg_q1: [*c]f32, arg_q2: [*c]f32, arg_hits: [*c][2]f32) callconv(.c) c_int {
    var orig = arg_orig;
    _ = &orig;
    var ray = arg_ray;
    _ = &ray;
    var q0 = arg_q0;
    _ = &q0;
    var q1 = arg_q1;
    _ = &q1;
    var q2 = arg_q2;
    _ = &q2;
    var hits = arg_hits;
    _ = &hits;
    var q0perp: f32 = (q0[@as(c_int, 1)] * ray[@as(c_int, 0)]) - (q0[@as(c_int, 0)] * ray[@as(c_int, 1)]);
    _ = &q0perp;
    var q1perp: f32 = (q1[@as(c_int, 1)] * ray[@as(c_int, 0)]) - (q1[@as(c_int, 0)] * ray[@as(c_int, 1)]);
    _ = &q1perp;
    var q2perp: f32 = (q2[@as(c_int, 1)] * ray[@as(c_int, 0)]) - (q2[@as(c_int, 0)] * ray[@as(c_int, 1)]);
    _ = &q2perp;
    var roperp: f32 = (orig[@as(c_int, 1)] * ray[@as(c_int, 0)]) - (orig[@as(c_int, 0)] * ray[@as(c_int, 1)]);
    _ = &roperp;
    var a: f32 = (q0perp - (@as(f32, @floatFromInt(@as(c_int, 2))) * q1perp)) + q2perp;
    _ = &a;
    var b: f32 = q1perp - q0perp;
    _ = &b;
    var c: f32 = q0perp - roperp;
    _ = &c;
    var s0: f32 = @floatCast(@as(f64, 0.0));
    _ = &s0;
    var s1: f32 = @floatCast(@as(f64, 0.0));
    _ = &s1;
    var num_s: c_int = 0;
    _ = &num_s;
    if (@as(f64, @floatCast(a)) != @as(f64, 0.0)) {
        var discr: f32 = (b * b) - (a * c);
        _ = &discr;
        if (@as(f64, @floatCast(discr)) > @as(f64, 0.0)) {
            var rcpna: f32 = @as(f32, @floatFromInt(-@as(c_int, 1))) / a;
            _ = &rcpna;
            var d: f32 = @floatCast(sqrt(@floatCast(discr)));
            _ = &d;
            s0 = (b + d) * rcpna;
            s1 = (b - d) * rcpna;
            if ((@as(f64, @floatCast(s0)) >= @as(f64, 0.0)) and (@as(f64, @floatCast(s0)) <= @as(f64, 1.0))) {
                num_s = 1;
            }
            if (((@as(f64, @floatCast(d)) > @as(f64, 0.0)) and (@as(f64, @floatCast(s1)) >= @as(f64, 0.0))) and (@as(f64, @floatCast(s1)) <= @as(f64, 1.0))) {
                if (num_s == @as(c_int, 0)) {
                    s0 = s1;
                }
                num_s += 1;
            }
        }
    } else {
        s0 = c / (@as(f32, @floatFromInt(-@as(c_int, 2))) * b);
        if ((@as(f64, @floatCast(s0)) >= @as(f64, 0.0)) and (@as(f64, @floatCast(s0)) <= @as(f64, 1.0))) {
            num_s = 1;
        }
    }
    if (num_s == @as(c_int, 0)) return 0 else {
        var rcp_len2: f32 = @as(f32, @floatFromInt(@as(c_int, 1))) / ((ray[@as(c_int, 0)] * ray[@as(c_int, 0)]) + (ray[@as(c_int, 1)] * ray[@as(c_int, 1)]));
        _ = &rcp_len2;
        var rayn_x: f32 = ray[@as(c_int, 0)] * rcp_len2;
        _ = &rayn_x;
        var rayn_y: f32 = ray[@as(c_int, 1)] * rcp_len2;
        _ = &rayn_y;
        var q0d: f32 = (q0[@as(c_int, 0)] * rayn_x) + (q0[@as(c_int, 1)] * rayn_y);
        _ = &q0d;
        var q1d: f32 = (q1[@as(c_int, 0)] * rayn_x) + (q1[@as(c_int, 1)] * rayn_y);
        _ = &q1d;
        var q2d: f32 = (q2[@as(c_int, 0)] * rayn_x) + (q2[@as(c_int, 1)] * rayn_y);
        _ = &q2d;
        var rod: f32 = (orig[@as(c_int, 0)] * rayn_x) + (orig[@as(c_int, 1)] * rayn_y);
        _ = &rod;
        var q10d: f32 = q1d - q0d;
        _ = &q10d;
        var q20d: f32 = q2d - q0d;
        _ = &q20d;
        var q0rd: f32 = q0d - rod;
        _ = &q0rd;
        hits[@as(c_int, 0)][@as(c_int, 0)] = (q0rd + ((s0 * (@as(f32, 2.0) - (@as(f32, 2.0) * s0))) * q10d)) + ((s0 * s0) * q20d);
        hits[@as(c_int, 0)][@as(c_int, 1)] = (a * s0) + b;
        if (num_s > @as(c_int, 1)) {
            hits[@as(c_int, 1)][@as(c_int, 0)] = (q0rd + ((s1 * (@as(f32, 2.0) - (@as(f32, 2.0) * s1))) * q10d)) + ((s1 * s1) * q20d);
            hits[@as(c_int, 1)][@as(c_int, 1)] = (a * s1) + b;
            return 2;
        } else {
            return 1;
        }
    }
}
pub fn equal(arg_a: [*c]f32, arg_b: [*c]f32) callconv(.c) c_int {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    return @intFromBool((a[@as(c_int, 0)] == b[@as(c_int, 0)]) and (a[@as(c_int, 1)] == b[@as(c_int, 1)]));
}
pub fn stbtt__compute_crossings_x(arg_x: f32, arg_y: f32, arg_nverts: c_int, arg_verts: [*c]stbtt_vertex) callconv(.c) c_int {
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var nverts = arg_nverts;
    _ = &nverts;
    var verts = arg_verts;
    _ = &verts;
    var i: c_int = undefined;
    _ = &i;
    var orig: [2]f32 = undefined;
    _ = &orig;
    var ray: [2]f32 = [2]f32{
        @floatFromInt(@as(c_int, 1)),
        @floatFromInt(@as(c_int, 0)),
    };
    _ = &ray;
    var y_frac: f32 = undefined;
    _ = &y_frac;
    var winding: c_int = 0;
    _ = &winding;
    y_frac = @floatCast(fmod(@floatCast(y), @floatCast(@as(f32, 1.0))));
    if (y_frac < @as(f32, 0.01)) {
        y += 0.01;
    } else if (y_frac > @as(f32, 0.99)) {
        y -= 0.01;
    }
    orig[@as(c_int, 0)] = x;
    orig[@as(c_int, 1)] = y;
    {
        i = 0;
        while (i < nverts) : (i += 1) {
            if (@as(c_int, verts[@bitCast(@as(isize, @intCast(i)))].type) == STBTT_vline) {
                var x0: c_int = verts[@bitCast(@as(isize, @intCast(i - @as(c_int, 1))))].x;
                _ = &x0;
                var y0_1: c_int = verts[@bitCast(@as(isize, @intCast(i - @as(c_int, 1))))].y;
                _ = &y0_1;
                var x1: c_int = verts[@bitCast(@as(isize, @intCast(i)))].x;
                _ = &x1;
                var y1_2: c_int = verts[@bitCast(@as(isize, @intCast(i)))].y;
                _ = &y1_2;
                if (((y > @as(f32, @floatFromInt(if (y0_1 < y1_2) y0_1 else y1_2))) and (y < @as(f32, @floatFromInt(if (y0_1 < y1_2) y1_2 else y0_1)))) and (x > @as(f32, @floatFromInt(if (x0 < x1) x0 else x1)))) {
                    var x_inter: f32 = (((y - @as(f32, @floatFromInt(y0_1))) / @as(f32, @floatFromInt(y1_2 - y0_1))) * @as(f32, @floatFromInt(x1 - x0))) + @as(f32, @floatFromInt(x0));
                    _ = &x_inter;
                    if (x_inter < x) {
                        winding += if (y0_1 < y1_2) @as(c_int, 1) else -@as(c_int, 1);
                    }
                }
            }
            if (@as(c_int, verts[@bitCast(@as(isize, @intCast(i)))].type) == STBTT_vcurve) {
                var x0: c_int = verts[@bitCast(@as(isize, @intCast(i - @as(c_int, 1))))].x;
                _ = &x0;
                var y0_1: c_int = verts[@bitCast(@as(isize, @intCast(i - @as(c_int, 1))))].y;
                _ = &y0_1;
                var x1: c_int = verts[@bitCast(@as(isize, @intCast(i)))].cx;
                _ = &x1;
                var y1_2: c_int = verts[@bitCast(@as(isize, @intCast(i)))].cy;
                _ = &y1_2;
                var x2: c_int = verts[@bitCast(@as(isize, @intCast(i)))].x;
                _ = &x2;
                var y2: c_int = verts[@bitCast(@as(isize, @intCast(i)))].y;
                _ = &y2;
                var ax: c_int = if (x0 < (if (x1 < x2) x1 else x2)) x0 else if (x1 < x2) x1 else x2;
                _ = &ax;
                var ay: c_int = if (y0_1 < (if (y1_2 < y2) y1_2 else y2)) y0_1 else if (y1_2 < y2) y1_2 else y2;
                _ = &ay;
                var by: c_int = if (y0_1 < (if (y1_2 < y2) y2 else y1_2)) if (y1_2 < y2) y2 else y1_2 else y0_1;
                _ = &by;
                if (((y > @as(f32, @floatFromInt(ay))) and (y < @as(f32, @floatFromInt(by)))) and (x > @as(f32, @floatFromInt(ax)))) {
                    var q0: [2]f32 = undefined;
                    _ = &q0;
                    var q1: [2]f32 = undefined;
                    _ = &q1;
                    var q2: [2]f32 = undefined;
                    _ = &q2;
                    var hits: [2][2]f32 = undefined;
                    _ = &hits;
                    q0[@as(c_int, 0)] = @floatFromInt(x0);
                    q0[@as(c_int, 1)] = @floatFromInt(y0_1);
                    q1[@as(c_int, 0)] = @floatFromInt(x1);
                    q1[@as(c_int, 1)] = @floatFromInt(y1_2);
                    q2[@as(c_int, 0)] = @floatFromInt(x2);
                    q2[@as(c_int, 1)] = @floatFromInt(y2);
                    if ((equal(@ptrCast(@alignCast(&q0)), @ptrCast(@alignCast(&q1))) != 0) or (equal(@ptrCast(@alignCast(&q1)), @ptrCast(@alignCast(&q2))) != 0)) {
                        x0 = verts[@bitCast(@as(isize, @intCast(i - @as(c_int, 1))))].x;
                        y0_1 = verts[@bitCast(@as(isize, @intCast(i - @as(c_int, 1))))].y;
                        x1 = verts[@bitCast(@as(isize, @intCast(i)))].x;
                        y1_2 = verts[@bitCast(@as(isize, @intCast(i)))].y;
                        if (((y > @as(f32, @floatFromInt(if (y0_1 < y1_2) y0_1 else y1_2))) and (y < @as(f32, @floatFromInt(if (y0_1 < y1_2) y1_2 else y0_1)))) and (x > @as(f32, @floatFromInt(if (x0 < x1) x0 else x1)))) {
                            var x_inter: f32 = (((y - @as(f32, @floatFromInt(y0_1))) / @as(f32, @floatFromInt(y1_2 - y0_1))) * @as(f32, @floatFromInt(x1 - x0))) + @as(f32, @floatFromInt(x0));
                            _ = &x_inter;
                            if (x_inter < x) {
                                winding += if (y0_1 < y1_2) @as(c_int, 1) else -@as(c_int, 1);
                            }
                        }
                    } else {
                        var num_hits: c_int = stbtt__ray_intersect_bezier(@ptrCast(@alignCast(&orig)), @ptrCast(@alignCast(&ray)), @ptrCast(@alignCast(&q0)), @ptrCast(@alignCast(&q1)), @ptrCast(@alignCast(&q2)), @ptrCast(@alignCast(&hits)));
                        _ = &num_hits;
                        if (num_hits >= @as(c_int, 1)) if (hits[@as(c_int, 0)][@as(c_int, 0)] < @as(f32, @floatFromInt(@as(c_int, 0)))) {
                            winding += if (hits[@as(c_int, 0)][@as(c_int, 1)] < @as(f32, @floatFromInt(@as(c_int, 0)))) -@as(c_int, 1) else @as(c_int, 1);
                        };
                        if (num_hits >= @as(c_int, 2)) if (hits[@as(c_int, 1)][@as(c_int, 0)] < @as(f32, @floatFromInt(@as(c_int, 0)))) {
                            winding += if (hits[@as(c_int, 1)][@as(c_int, 1)] < @as(f32, @floatFromInt(@as(c_int, 0)))) -@as(c_int, 1) else @as(c_int, 1);
                        };
                    }
                }
            }
        }
    }
    return winding;
}
pub fn stbtt__cuberoot(arg_x: f32) callconv(.c) f32 {
    var x = arg_x;
    _ = &x;
    if (x < @as(f32, @floatFromInt(@as(c_int, 0)))) return -@as(f32, @floatCast(pow(@floatCast(-x), @floatCast(@as(f32, 1.0) / @as(f32, 3.0))))) else return @floatCast(pow(@floatCast(x), @floatCast(@as(f32, 1.0) / @as(f32, 3.0))));
}
pub fn stbtt__solve_cubic(arg_a: f32, arg_b: f32, arg_c: f32, arg_r: [*c]f32) callconv(.c) c_int {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var c = arg_c;
    _ = &c;
    var r = arg_r;
    _ = &r;
    var s: f32 = -a / @as(f32, @floatFromInt(@as(c_int, 3)));
    _ = &s;
    var p: f32 = b - ((a * a) / @as(f32, @floatFromInt(@as(c_int, 3))));
    _ = &p;
    var q: f32 = ((a * (((@as(f32, @floatFromInt(@as(c_int, 2))) * a) * a) - (@as(f32, @floatFromInt(@as(c_int, 9))) * b))) / @as(f32, @floatFromInt(@as(c_int, 27)))) + c;
    _ = &q;
    var p3: f32 = (p * p) * p;
    _ = &p3;
    var d: f32 = (q * q) + ((@as(f32, @floatFromInt(@as(c_int, 4))) * p3) / @as(f32, @floatFromInt(@as(c_int, 27))));
    _ = &d;
    if (d >= @as(f32, @floatFromInt(@as(c_int, 0)))) {
        var z: f32 = @floatCast(sqrt(@floatCast(d)));
        _ = &z;
        var u: f32 = (-q + z) / @as(f32, @floatFromInt(@as(c_int, 2)));
        _ = &u;
        var v: f32 = (-q - z) / @as(f32, @floatFromInt(@as(c_int, 2)));
        _ = &v;
        u = stbtt__cuberoot(u);
        v = stbtt__cuberoot(v);
        r[@as(c_int, 0)] = (s + u) + v;
        return 1;
    } else {
        var u: f32 = @floatCast(sqrt(@floatCast(-p / @as(f32, @floatFromInt(@as(c_int, 3))))));
        _ = &u;
        var v: f32 = @as(f32, @floatCast(acos((-sqrt(@floatCast(@as(f32, @floatFromInt(-@as(c_int, 27))) / p3)) * @as(f64, @floatCast(q))) / @as(f64, @floatFromInt(@as(c_int, 2)))))) / @as(f32, @floatFromInt(@as(c_int, 3)));
        _ = &v;
        var m: f32 = @floatCast(cos(@floatCast(v)));
        _ = &m;
        var n: f32 = @as(f32, @floatCast(cos(@as(f64, @floatCast(v)) - (@as(f64, 3.141592) / @as(f64, @floatFromInt(@as(c_int, 2))))))) * @as(f32, 1.732051);
        _ = &n;
        r[@as(c_int, 0)] = s + ((u * @as(f32, @floatFromInt(@as(c_int, 2)))) * m);
        r[@as(c_int, 1)] = s - (u * (m + n));
        r[@as(c_int, 2)] = s - (u * (m - n));
        return 3;
    }
}
pub fn stbtt__CompareUTF8toUTF16_bigendian_prefix(arg_s1: [*c]stbtt_uint8, arg_len1: stbtt_int32, arg_s2: [*c]stbtt_uint8, arg_len2: stbtt_int32) callconv(.c) stbtt_int32 {
    var s1 = arg_s1;
    _ = &s1;
    var len1 = arg_len1;
    _ = &len1;
    var s2 = arg_s2;
    _ = &s2;
    var len2 = arg_len2;
    _ = &len2;
    var i: stbtt_int32 = 0;
    _ = &i;
    while (len2 != 0) {
        var ch: stbtt_uint16 = @bitCast(@as(c_short, @truncate((@as(c_int, s2[@as(c_int, 0)]) * @as(c_int, 256)) + @as(c_int, s2[@as(c_int, 1)]))));
        _ = &ch;
        if (@as(c_int, ch) < @as(c_int, 128)) {
            if (i >= len1) return -@as(c_int, 1);
            if (@as(c_int, s1[
                @bitCast(@as(isize, @intCast(blk: {
                    const ref = &i;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                })))
            ]) != @as(c_int, ch)) return -@as(c_int, 1);
        } else if (@as(c_int, ch) < @as(c_int, 2048)) {
            if ((i + @as(c_int, 1)) >= len1) return -@as(c_int, 1);
            if (@as(c_int, s1[
                @bitCast(@as(isize, @intCast(blk: {
                    const ref = &i;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                })))
            ]) != (@as(c_int, 192) + (@as(c_int, ch) >> @intCast(@as(c_int, 6))))) return -@as(c_int, 1);
            if (@as(c_int, s1[
                @bitCast(@as(isize, @intCast(blk: {
                    const ref = &i;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                })))
            ]) != (@as(c_int, 128) + (@as(c_int, ch) & @as(c_int, 63)))) return -@as(c_int, 1);
        } else if ((@as(c_int, ch) >= @as(c_int, 55296)) and (@as(c_int, ch) < @as(c_int, 56320))) {
            var c: stbtt_uint32 = undefined;
            _ = &c;
            var ch2: stbtt_uint16 = @bitCast(@as(c_short, @truncate((@as(c_int, s2[@as(c_int, 2)]) * @as(c_int, 256)) + @as(c_int, s2[@as(c_int, 3)]))));
            _ = &ch2;
            if ((i + @as(c_int, 3)) >= len1) return -@as(c_int, 1);
            c = @bitCast(@as(c_int, (((@as(c_int, ch) - @as(c_int, 55296)) << @intCast(@as(c_int, 10))) + (@as(c_int, ch2) - @as(c_int, 56320))) + @as(c_int, 65536)));
            if (@as(stbtt_uint32, @bitCast(@as(c_int, @as(c_int, s1[
                @bitCast(@as(isize, @intCast(blk: {
                    const ref = &i;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                })))
            ])))) != (@as(stbtt_uint32, 240) +% (c >> @intCast(@as(stbtt_uint32, 18))))) return -@as(c_int, 1);
            if (@as(stbtt_uint32, @bitCast(@as(c_int, @as(c_int, s1[
                @bitCast(@as(isize, @intCast(blk: {
                    const ref = &i;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                })))
            ])))) != (@as(stbtt_uint32, 128) +% ((c >> @intCast(@as(stbtt_uint32, 12))) & @as(stbtt_uint32, 63)))) return -@as(c_int, 1);
            if (@as(stbtt_uint32, @bitCast(@as(c_int, @as(c_int, s1[
                @bitCast(@as(isize, @intCast(blk: {
                    const ref = &i;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                })))
            ])))) != (@as(stbtt_uint32, 128) +% ((c >> @intCast(@as(stbtt_uint32, 6))) & @as(stbtt_uint32, 63)))) return -@as(c_int, 1);
            if (@as(stbtt_uint32, @bitCast(@as(c_int, @as(c_int, s1[
                @bitCast(@as(isize, @intCast(blk: {
                    const ref = &i;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                })))
            ])))) != (@as(stbtt_uint32, 128) +% (c & @as(stbtt_uint32, 63)))) return -@as(c_int, 1);
            s2 += @as(usize, @bitCast(@as(isize, @intCast(2))));
            len2 -= 2;
        } else if ((@as(c_int, ch) >= @as(c_int, 56320)) and (@as(c_int, ch) < @as(c_int, 57344))) {
            return -@as(c_int, 1);
        } else {
            if ((i + @as(c_int, 2)) >= len1) return -@as(c_int, 1);
            if (@as(c_int, s1[
                @bitCast(@as(isize, @intCast(blk: {
                    const ref = &i;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                })))
            ]) != (@as(c_int, 224) + (@as(c_int, ch) >> @intCast(@as(c_int, 12))))) return -@as(c_int, 1);
            if (@as(c_int, s1[
                @bitCast(@as(isize, @intCast(blk: {
                    const ref = &i;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                })))
            ]) != (@as(c_int, 128) + ((@as(c_int, ch) >> @intCast(@as(c_int, 6))) & @as(c_int, 63)))) return -@as(c_int, 1);
            if (@as(c_int, s1[
                @bitCast(@as(isize, @intCast(blk: {
                    const ref = &i;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                })))
            ]) != (@as(c_int, 128) + (@as(c_int, ch) & @as(c_int, 63)))) return -@as(c_int, 1);
        }
        s2 += @as(usize, @bitCast(@as(isize, @intCast(2))));
        len2 -= 2;
    }
    return i;
}
pub fn stbtt_CompareUTF8toUTF16_bigendian_internal(arg_s1: [*c]u8, arg_len1: c_int, arg_s2: [*c]u8, arg_len2: c_int) callconv(.c) c_int {
    var s1 = arg_s1;
    _ = &s1;
    var len1 = arg_len1;
    _ = &len1;
    var s2 = arg_s2;
    _ = &s2;
    var len2 = arg_len2;
    _ = &len2;
    return @intFromBool(len1 == stbtt__CompareUTF8toUTF16_bigendian_prefix(@ptrCast(@alignCast(s1)), len1, @ptrCast(@alignCast(s2)), len2));
}
pub fn stbtt__matchpair(arg_fc: [*c]stbtt_uint8, arg_nm: stbtt_uint32, arg_name: [*c]stbtt_uint8, arg_nlen: stbtt_int32, arg_target_id: stbtt_int32, arg_next_id: stbtt_int32) callconv(.c) c_int {
    var fc = arg_fc;
    _ = &fc;
    var nm = arg_nm;
    _ = &nm;
    var name = arg_name;
    _ = &name;
    var nlen = arg_nlen;
    _ = &nlen;
    var target_id = arg_target_id;
    _ = &target_id;
    var next_id = arg_next_id;
    _ = &next_id;
    var i: stbtt_int32 = undefined;
    _ = &i;
    var count: stbtt_int32 = ttUSHORT((fc + nm) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))));
    _ = &count;
    var stringOffset: stbtt_int32 = @bitCast(@as(c_uint, @truncate(nm +% @as(stbtt_uint32, @bitCast(@as(c_int, @as(c_int, ttUSHORT((fc + nm) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4)))))))))))));
    _ = &stringOffset;
    {
        i = 0;
        while (i < count) : (i += 1) {
            var loc: stbtt_uint32 = (nm +% @as(stbtt_uint32, 6)) +% @as(stbtt_uint32, @bitCast(@as(c_int, @as(c_int, 12) * i)));
            _ = &loc;
            var id: stbtt_int32 = ttUSHORT((fc + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 6))))));
            _ = &id;
            if (id == target_id) {
                var platform: stbtt_int32 = ttUSHORT((fc + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 0))))));
                _ = &platform;
                var encoding: stbtt_int32 = ttUSHORT((fc + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))));
                _ = &encoding;
                var language: stbtt_int32 = ttUSHORT((fc + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4))))));
                _ = &language;
                if (((platform == @as(c_int, 0)) or ((platform == @as(c_int, 3)) and (encoding == @as(c_int, 1)))) or ((platform == @as(c_int, 3)) and (encoding == @as(c_int, 10)))) {
                    var slen: stbtt_int32 = ttUSHORT((fc + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 8))))));
                    _ = &slen;
                    var off: stbtt_int32 = ttUSHORT((fc + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 10))))));
                    _ = &off;
                    var matchlen: stbtt_int32 = stbtt__CompareUTF8toUTF16_bigendian_prefix(name, nlen, (fc + @as(usize, @bitCast(@as(isize, @intCast(stringOffset))))) + @as(usize, @bitCast(@as(isize, @intCast(off)))), slen);
                    _ = &matchlen;
                    if (matchlen >= @as(c_int, 0)) {
                        if ((((((i + @as(c_int, 1)) < count) and (@as(c_int, ttUSHORT(((fc + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 12)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 6))))))) == next_id)) and (@as(c_int, ttUSHORT((fc + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 12))))))) == platform)) and (@as(c_int, ttUSHORT(((fc + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 12)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))))) == encoding)) and (@as(c_int, ttUSHORT(((fc + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 12)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 4))))))) == language)) {
                            slen = ttUSHORT(((fc + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 12)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 8))))));
                            off = ttUSHORT(((fc + loc) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 12)))))) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 10))))));
                            if (slen == @as(c_int, 0)) {
                                if (matchlen == nlen) return 1;
                            } else if ((matchlen < nlen) and (@as(c_int, name[@bitCast(@as(isize, @intCast(matchlen)))]) == @as(c_int, ' '))) {
                                matchlen += 1;
                                if (stbtt_CompareUTF8toUTF16_bigendian_internal(@ptrCast(@alignCast(name + @as(usize, @bitCast(@as(isize, @intCast(matchlen)))))), nlen - matchlen, @ptrCast(@alignCast((fc + @as(usize, @bitCast(@as(isize, @intCast(stringOffset))))) + @as(usize, @bitCast(@as(isize, @intCast(off)))))), slen) != 0) return 1;
                            }
                        } else {
                            if (matchlen == nlen) return 1;
                        }
                    }
                }
            }
        }
    }
    return 0;
}
pub fn stbtt__matches(arg_fc: [*c]stbtt_uint8, arg_offset: stbtt_uint32, arg_name: [*c]stbtt_uint8, arg_flags: stbtt_int32) callconv(.c) c_int {
    var fc = arg_fc;
    _ = &fc;
    var offset = arg_offset;
    _ = &offset;
    var name = arg_name;
    _ = &name;
    var flags = arg_flags;
    _ = &flags;
    var nlen: stbtt_int32 = @bitCast(@as(c_uint, @truncate(strlen(@ptrCast(@alignCast(name))))));
    _ = &nlen;
    var nm: stbtt_uint32 = undefined;
    _ = &nm;
    var hd: stbtt_uint32 = undefined;
    _ = &hd;
    if (!(stbtt__isfont(fc + offset) != 0)) return 0;
    if (flags != 0) {
        hd = stbtt__find_table(fc, offset, "head");
        if ((@as(c_int, ttUSHORT((fc + hd) + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 44))))))) & @as(c_int, 7)) != (flags & @as(c_int, 7))) return 0;
    }
    nm = stbtt__find_table(fc, offset, "name");
    if (!(nm != 0)) return 0;
    if (flags != 0) {
        if (stbtt__matchpair(fc, nm, name, nlen, 16, -@as(c_int, 1)) != 0) return 1;
        if (stbtt__matchpair(fc, nm, name, nlen, 1, -@as(c_int, 1)) != 0) return 1;
        if (stbtt__matchpair(fc, nm, name, nlen, 3, -@as(c_int, 1)) != 0) return 1;
    } else {
        if (stbtt__matchpair(fc, nm, name, nlen, 16, 17) != 0) return 1;
        if (stbtt__matchpair(fc, nm, name, nlen, 1, 2) != 0) return 1;
        if (stbtt__matchpair(fc, nm, name, nlen, 3, -@as(c_int, 1)) != 0) return 1;
    }
    return 0;
}
pub fn stbtt_FindMatchingFont_internal(arg_font_collection: [*c]u8, arg_name_utf8: [*c]u8, arg_flags: stbtt_int32) callconv(.c) c_int {
    var font_collection = arg_font_collection;
    _ = &font_collection;
    var name_utf8 = arg_name_utf8;
    _ = &name_utf8;
    var flags = arg_flags;
    _ = &flags;
    var i: stbtt_int32 = undefined;
    _ = &i;
    {
        i = 0;
        while (true) : (i += 1) {
            var off: stbtt_int32 = stbtt_GetFontOffsetForIndex(font_collection, i);
            _ = &off;
            if (off < @as(c_int, 0)) return off;
            if (stbtt__matches(font_collection, @bitCast(@as(c_int, off)), @ptrCast(@alignCast(name_utf8)), flags) != 0) return off;
        }
    }
    return undefined;
}

pub const __VERSION__ = "Aro aro-zig";
pub const __Aro__ = "";
pub const __STDC__ = @as(c_int, 1);
pub const __STDC_HOSTED__ = @as(c_int, 1);
pub const __STDC_UTF_16__ = @as(c_int, 1);
pub const __STDC_UTF_32__ = @as(c_int, 1);
pub const __STDC_EMBED_NOT_FOUND__ = @as(c_int, 0);
pub const __STDC_EMBED_FOUND__ = @as(c_int, 1);
pub const __STDC_EMBED_EMPTY__ = @as(c_int, 2);
pub const __STDC_VERSION__ = @as(c_long, 201710);
pub const __GNUC__ = @as(c_int, 7);
pub const __GNUC_MINOR__ = @as(c_int, 1);
pub const __GNUC_PATCHLEVEL__ = @as(c_int, 0);
pub const __ARO_EMULATE_NO__ = @as(c_int, 0);
pub const __ARO_EMULATE_CLANG__ = @as(c_int, 1);
pub const __ARO_EMULATE_GCC__ = @as(c_int, 2);
pub const __ARO_EMULATE_MSVC__ = @as(c_int, 3);
pub const __ARO_EMULATE__ = __ARO_EMULATE_GCC__;
pub inline fn __building_module(x: anytype) @TypeOf(@as(c_int, 0)) {
    _ = &x;
    return @as(c_int, 0);
}
pub const linux = @as(c_int, 1);
pub const __linux = @as(c_int, 1);
pub const __linux__ = @as(c_int, 1);
pub const unix = @as(c_int, 1);
pub const __unix = @as(c_int, 1);
pub const __unix__ = @as(c_int, 1);
pub const __code_model_small__ = @as(c_int, 1);
pub const __amd64__ = @as(c_int, 1);
pub const __amd64 = @as(c_int, 1);
pub const __x86_64__ = @as(c_int, 1);
pub const __x86_64 = @as(c_int, 1);
pub const __SEG_GS = @as(c_int, 1);
pub const __SEG_FS = @as(c_int, 1);
pub const __seg_gs = @compileError("unable to translate macro: undefined identifier `address_space`"); // <builtin>:33:9
pub const __seg_fs = @compileError("unable to translate macro: undefined identifier `address_space`"); // <builtin>:34:9
pub const __LAHF_SAHF__ = @as(c_int, 1);
pub const __AES__ = @as(c_int, 1);
pub const __VAES__ = @as(c_int, 1);
pub const __PCLMUL__ = @as(c_int, 1);
pub const __VPCLMULQDQ__ = @as(c_int, 1);
pub const __LZCNT__ = @as(c_int, 1);
pub const __RDRND__ = @as(c_int, 1);
pub const __FSGSBASE__ = @as(c_int, 1);
pub const __BMI__ = @as(c_int, 1);
pub const __BMI2__ = @as(c_int, 1);
pub const __POPCNT__ = @as(c_int, 1);
pub const __PRFCHW__ = @as(c_int, 1);
pub const __RDSEED__ = @as(c_int, 1);
pub const __ADX__ = @as(c_int, 1);
pub const __MWAITX__ = @as(c_int, 1);
pub const __MOVBE__ = @as(c_int, 1);
pub const __SSE4A__ = @as(c_int, 1);
pub const __FMA__ = @as(c_int, 1);
pub const __F16C__ = @as(c_int, 1);
pub const __GFNI__ = @as(c_int, 1);
pub const __EVEX512__ = @as(c_int, 1);
pub const __AVX512CD__ = @as(c_int, 1);
pub const __AVX512VPOPCNTDQ__ = @as(c_int, 1);
pub const __AVX512VNNI__ = @as(c_int, 1);
pub const __AVX512BF16__ = @as(c_int, 1);
pub const __AVX512DQ__ = @as(c_int, 1);
pub const __AVX512BITALG__ = @as(c_int, 1);
pub const __AVX512BW__ = @as(c_int, 1);
pub const __AVX512VL__ = @as(c_int, 1);
pub const __EVEX256__ = @as(c_int, 1);
pub const __AVX512VBMI__ = @as(c_int, 1);
pub const __AVX512VBMI2__ = @as(c_int, 1);
pub const __AVX512IFMA__ = @as(c_int, 1);
pub const __SHA__ = @as(c_int, 1);
pub const __FXSR__ = @as(c_int, 1);
pub const __XSAVE__ = @as(c_int, 1);
pub const __XSAVEOPT__ = @as(c_int, 1);
pub const __XSAVEC__ = @as(c_int, 1);
pub const __XSAVES__ = @as(c_int, 1);
pub const __PKU__ = @as(c_int, 1);
pub const __CLFLUSHOPT__ = @as(c_int, 1);
pub const __CLWB__ = @as(c_int, 1);
pub const __WBNOINVD__ = @as(c_int, 1);
pub const __SHSTK__ = @as(c_int, 1);
pub const __CLZERO__ = @as(c_int, 1);
pub const __RDPID__ = @as(c_int, 1);
pub const __RDPRU__ = @as(c_int, 1);
pub const __INVPCID__ = @as(c_int, 1);
pub const __CRC32__ = @as(c_int, 1);
pub const __AVX512F__ = @as(c_int, 1);
pub const __AVX2__ = @as(c_int, 1);
pub const __AVX__ = @as(c_int, 1);
pub const __SSE4_2__ = @as(c_int, 1);
pub const __SSE4_1__ = @as(c_int, 1);
pub const __SSSE3__ = @as(c_int, 1);
pub const __SSE3__ = @as(c_int, 1);
pub const __SSE2__ = @as(c_int, 1);
pub const __SSE__ = @as(c_int, 1);
pub const __SSE_MATH__ = @as(c_int, 1);
pub const __MMX__ = @as(c_int, 1);
pub const __GCC_HAVE_SYNC_COMPARE_AND_SWAP_8 = @as(c_int, 1);
pub const __SIZEOF_FLOAT128__ = @as(c_int, 16);
pub const _LP64 = @as(c_int, 1);
pub const __LP64__ = @as(c_int, 1);
pub const __FLOAT128__ = @as(c_int, 1);
pub const __ORDER_LITTLE_ENDIAN__ = @as(c_int, 1234);
pub const __ORDER_BIG_ENDIAN__ = @as(c_int, 4321);
pub const __ORDER_PDP_ENDIAN__ = @as(c_int, 3412);
pub const __BYTE_ORDER__ = __ORDER_LITTLE_ENDIAN__;
pub const __LITTLE_ENDIAN__ = @as(c_int, 1);
pub const __ELF__ = @as(c_int, 1);
pub const __ATOMIC_RELAXED = @as(c_int, 0);
pub const __ATOMIC_CONSUME = @as(c_int, 1);
pub const __ATOMIC_ACQUIRE = @as(c_int, 2);
pub const __ATOMIC_RELEASE = @as(c_int, 3);
pub const __ATOMIC_ACQ_REL = @as(c_int, 4);
pub const __ATOMIC_SEQ_CST = @as(c_int, 5);
pub const __ATOMIC_BOOL_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR16_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR32_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_WCHAR_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_WINT_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_SHORT_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_INT_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_LONG_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_LLONG_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_POINTER_LOCK_FREE = @as(c_int, 1);
pub const __WINT_UNSIGNED__ = @as(c_int, 1);
pub const __CHAR_BIT__ = @as(c_int, 8);
pub const __BOOL_WIDTH__ = @as(c_int, 8);
pub const __SCHAR_MAX__ = @as(c_int, 127);
pub const __SCHAR_WIDTH__ = @as(c_int, 8);
pub const __SHRT_MAX__ = @as(c_int, 32767);
pub const __SHRT_WIDTH__ = @as(c_int, 16);
pub const __INT_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_WIDTH__ = @as(c_int, 32);
pub const __LONG_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __LONG_WIDTH__ = @as(c_int, 64);
pub const __LONG_LONG_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __LONG_LONG_WIDTH__ = @as(c_int, 64);
pub const __WCHAR_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __WCHAR_WIDTH__ = @as(c_int, 32);
pub const __WINT_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const __WINT_WIDTH__ = @as(c_int, 32);
pub const __INTMAX_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INTMAX_WIDTH__ = @as(c_int, 64);
pub const __SIZE_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __SIZE_WIDTH__ = @as(c_int, 64);
pub const __UINTMAX_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __UINTMAX_WIDTH__ = @as(c_int, 64);
pub const __PTRDIFF_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __PTRDIFF_WIDTH__ = @as(c_int, 64);
pub const __INTPTR_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INTPTR_WIDTH__ = @as(c_int, 64);
pub const __UINTPTR_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __UINTPTR_WIDTH__ = @as(c_int, 64);
pub const __SIG_ATOMIC_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __SIG_ATOMIC_WIDTH__ = @as(c_int, 32);
pub const __BITINT_MAXWIDTH__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const __SIZEOF_FLOAT__ = @as(c_int, 4);
pub const __SIZEOF_DOUBLE__ = @as(c_int, 8);
pub const __SIZEOF_LONG_DOUBLE__ = @as(c_int, 10);
pub const __SIZEOF_SHORT__ = @as(c_int, 2);
pub const __SIZEOF_INT__ = @as(c_int, 4);
pub const __SIZEOF_LONG__ = @as(c_int, 8);
pub const __SIZEOF_LONG_LONG__ = @as(c_int, 8);
pub const __SIZEOF_POINTER__ = @as(c_int, 8);
pub const __SIZEOF_PTRDIFF_T__ = @as(c_int, 8);
pub const __SIZEOF_SIZE_T__ = @as(c_int, 8);
pub const __SIZEOF_WCHAR_T__ = @as(c_int, 4);
pub const __SIZEOF_WINT_T__ = @as(c_int, 4);
pub const __SIZEOF_INT128__ = @as(c_int, 16);
pub const __INTPTR_TYPE__ = c_long;
pub const __UINTPTR_TYPE__ = c_ulong;
pub const __INTMAX_TYPE__ = c_long;
pub const __INTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `L`"); // <builtin>:172:9
pub const __INTMAX_C = __helpers.L_SUFFIX;
pub const __UINTMAX_TYPE__ = c_ulong;
pub const __UINTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `UL`"); // <builtin>:175:9
pub const __UINTMAX_C = __helpers.UL_SUFFIX;
pub const __PTRDIFF_TYPE__ = c_long;
pub const __SIZE_TYPE__ = c_ulong;
pub const __WCHAR_TYPE__ = c_int;
pub const __WINT_TYPE__ = c_uint;
pub const __CHAR16_TYPE__ = c_ushort;
pub const __CHAR32_TYPE__ = c_uint;
pub const __INT8_TYPE__ = i8;
pub const __INT8_FMTd__ = "hhd";
pub const __INT8_FMTi__ = "hhi";
pub const __INT8_C_SUFFIX__ = "";
pub inline fn __INT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT16_TYPE__ = c_short;
pub const __INT16_FMTd__ = "hd";
pub const __INT16_FMTi__ = "hi";
pub const __INT16_C_SUFFIX__ = "";
pub inline fn __INT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT32_TYPE__ = c_int;
pub const __INT32_FMTd__ = "d";
pub const __INT32_FMTi__ = "i";
pub const __INT32_C_SUFFIX__ = "";
pub inline fn __INT32_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT64_TYPE__ = c_long;
pub const __INT64_FMTd__ = "ld";
pub const __INT64_FMTi__ = "li";
pub const __INT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `L`"); // <builtin>:201:9
pub const __INT64_C = __helpers.L_SUFFIX;
pub const __UINT8_TYPE__ = u8;
pub const __UINT8_FMTo__ = "hho";
pub const __UINT8_FMTu__ = "hhu";
pub const __UINT8_FMTx__ = "hhx";
pub const __UINT8_FMTX__ = "hhX";
pub const __UINT8_C_SUFFIX__ = "";
pub inline fn __UINT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __UINT8_MAX__ = @as(c_int, 255);
pub const __INT8_MAX__ = @as(c_int, 127);
pub const __UINT16_TYPE__ = c_ushort;
pub const __UINT16_FMTo__ = "ho";
pub const __UINT16_FMTu__ = "hu";
pub const __UINT16_FMTx__ = "hx";
pub const __UINT16_FMTX__ = "hX";
pub const __UINT16_C_SUFFIX__ = "";
pub inline fn __UINT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __UINT16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const __INT16_MAX__ = @as(c_int, 32767);
pub const __UINT32_TYPE__ = c_uint;
pub const __UINT32_FMTo__ = "o";
pub const __UINT32_FMTu__ = "u";
pub const __UINT32_FMTx__ = "x";
pub const __UINT32_FMTX__ = "X";
pub const __UINT32_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `U`"); // <builtin>:226:9
pub const __UINT32_C = __helpers.U_SUFFIX;
pub const __UINT32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const __INT32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __UINT64_TYPE__ = c_ulong;
pub const __UINT64_FMTo__ = "lo";
pub const __UINT64_FMTu__ = "lu";
pub const __UINT64_FMTx__ = "lx";
pub const __UINT64_FMTX__ = "lX";
pub const __UINT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `UL`"); // <builtin>:235:9
pub const __UINT64_C = __helpers.UL_SUFFIX;
pub const __UINT64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __INT64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INT_LEAST8_TYPE__ = i8;
pub const __INT_LEAST8_MAX__ = @as(c_int, 127);
pub const __INT_LEAST8_WIDTH__ = @as(c_int, 8);
pub const INT_LEAST8_FMTd__ = "hhd";
pub const INT_LEAST8_FMTi__ = "hhi";
pub const __UINT_LEAST8_TYPE__ = u8;
pub const __UINT_LEAST8_MAX__ = @as(c_int, 255);
pub const UINT_LEAST8_FMTo__ = "hho";
pub const UINT_LEAST8_FMTu__ = "hhu";
pub const UINT_LEAST8_FMTx__ = "hhx";
pub const UINT_LEAST8_FMTX__ = "hhX";
pub const __INT_FAST8_TYPE__ = i8;
pub const __INT_FAST8_MAX__ = @as(c_int, 127);
pub const __INT_FAST8_WIDTH__ = @as(c_int, 8);
pub const INT_FAST8_FMTd__ = "hhd";
pub const INT_FAST8_FMTi__ = "hhi";
pub const __UINT_FAST8_TYPE__ = u8;
pub const __UINT_FAST8_MAX__ = @as(c_int, 255);
pub const UINT_FAST8_FMTo__ = "hho";
pub const UINT_FAST8_FMTu__ = "hhu";
pub const UINT_FAST8_FMTx__ = "hhx";
pub const UINT_FAST8_FMTX__ = "hhX";
pub const __INT_LEAST16_TYPE__ = c_short;
pub const __INT_LEAST16_MAX__ = @as(c_int, 32767);
pub const __INT_LEAST16_WIDTH__ = @as(c_int, 16);
pub const INT_LEAST16_FMTd__ = "hd";
pub const INT_LEAST16_FMTi__ = "hi";
pub const __UINT_LEAST16_TYPE__ = c_ushort;
pub const __UINT_LEAST16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const UINT_LEAST16_FMTo__ = "ho";
pub const UINT_LEAST16_FMTu__ = "hu";
pub const UINT_LEAST16_FMTx__ = "hx";
pub const UINT_LEAST16_FMTX__ = "hX";
pub const __INT_FAST16_TYPE__ = c_short;
pub const __INT_FAST16_MAX__ = @as(c_int, 32767);
pub const __INT_FAST16_WIDTH__ = @as(c_int, 16);
pub const INT_FAST16_FMTd__ = "hd";
pub const INT_FAST16_FMTi__ = "hi";
pub const __UINT_FAST16_TYPE__ = c_ushort;
pub const __UINT_FAST16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const UINT_FAST16_FMTo__ = "ho";
pub const UINT_FAST16_FMTu__ = "hu";
pub const UINT_FAST16_FMTx__ = "hx";
pub const UINT_FAST16_FMTX__ = "hX";
pub const __INT_LEAST32_TYPE__ = c_int;
pub const __INT_LEAST32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_LEAST32_WIDTH__ = @as(c_int, 32);
pub const INT_LEAST32_FMTd__ = "d";
pub const INT_LEAST32_FMTi__ = "i";
pub const __UINT_LEAST32_TYPE__ = c_uint;
pub const __UINT_LEAST32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const UINT_LEAST32_FMTo__ = "o";
pub const UINT_LEAST32_FMTu__ = "u";
pub const UINT_LEAST32_FMTx__ = "x";
pub const UINT_LEAST32_FMTX__ = "X";
pub const __INT_FAST32_TYPE__ = c_int;
pub const __INT_FAST32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_FAST32_WIDTH__ = @as(c_int, 32);
pub const INT_FAST32_FMTd__ = "d";
pub const INT_FAST32_FMTi__ = "i";
pub const __UINT_FAST32_TYPE__ = c_uint;
pub const __UINT_FAST32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const UINT_FAST32_FMTo__ = "o";
pub const UINT_FAST32_FMTu__ = "u";
pub const UINT_FAST32_FMTx__ = "x";
pub const UINT_FAST32_FMTX__ = "X";
pub const __INT_LEAST64_TYPE__ = c_long;
pub const __INT_LEAST64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INT_LEAST64_WIDTH__ = @as(c_int, 64);
pub const INT_LEAST64_FMTd__ = "ld";
pub const INT_LEAST64_FMTi__ = "li";
pub const __UINT_LEAST64_TYPE__ = c_ulong;
pub const __UINT_LEAST64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const UINT_LEAST64_FMTo__ = "lo";
pub const UINT_LEAST64_FMTu__ = "lu";
pub const UINT_LEAST64_FMTx__ = "lx";
pub const UINT_LEAST64_FMTX__ = "lX";
pub const __INT_FAST64_TYPE__ = c_long;
pub const __INT_FAST64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INT_FAST64_WIDTH__ = @as(c_int, 64);
pub const INT_FAST64_FMTd__ = "ld";
pub const INT_FAST64_FMTi__ = "li";
pub const __UINT_FAST64_TYPE__ = c_ulong;
pub const __UINT_FAST64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const UINT_FAST64_FMTo__ = "lo";
pub const UINT_FAST64_FMTu__ = "lu";
pub const UINT_FAST64_FMTx__ = "lx";
pub const UINT_FAST64_FMTX__ = "lX";
pub const __FLT16_DENORM_MIN__ = @as(f16, 5.9604644775390625e-8);
pub const __FLT16_HAS_DENORM__ = "";
pub const __FLT16_DIG__ = @as(c_int, 3);
pub const __FLT16_DECIMAL_DIG__ = @as(c_int, 5);
pub const __FLT16_EPSILON__ = @as(f16, 9.765625e-4);
pub const __FLT16_HAS_INFINITY__ = "";
pub const __FLT16_HAS_QUIET_NAN__ = "";
pub const __FLT16_MANT_DIG__ = @as(c_int, 11);
pub const __FLT16_MAX_10_EXP__ = @as(c_int, 4);
pub const __FLT16_MAX_EXP__ = @as(c_int, 16);
pub const __FLT16_MAX__ = @as(f16, 6.5504e+4);
pub const __FLT16_MIN_10_EXP__ = -@as(c_int, 4);
pub const __FLT16_MIN_EXP__ = -@as(c_int, 13);
pub const __FLT16_MIN__ = @as(f16, 6.103515625e-5);
pub const __FLT_DENORM_MIN__ = @as(f32, 1.40129846e-45);
pub const __FLT_HAS_DENORM__ = "";
pub const __FLT_DIG__ = @as(c_int, 6);
pub const __FLT_DECIMAL_DIG__ = @as(c_int, 9);
pub const __FLT_EPSILON__ = @as(f32, 1.19209290e-7);
pub const __FLT_HAS_INFINITY__ = "";
pub const __FLT_HAS_QUIET_NAN__ = "";
pub const __FLT_MANT_DIG__ = @as(c_int, 24);
pub const __FLT_MAX_10_EXP__ = @as(c_int, 38);
pub const __FLT_MAX_EXP__ = @as(c_int, 128);
pub const __FLT_MAX__ = @as(f32, 3.40282347e+38);
pub const __FLT_MIN_10_EXP__ = -@as(c_int, 37);
pub const __FLT_MIN_EXP__ = -@as(c_int, 125);
pub const __FLT_MIN__ = @as(f32, 1.17549435e-38);
pub const __DBL_DENORM_MIN__ = @as(f64, 4.9406564584124654e-324);
pub const __DBL_HAS_DENORM__ = "";
pub const __DBL_DIG__ = @as(c_int, 15);
pub const __DBL_DECIMAL_DIG__ = @as(c_int, 17);
pub const __DBL_EPSILON__ = @as(f64, 2.2204460492503131e-16);
pub const __DBL_HAS_INFINITY__ = "";
pub const __DBL_HAS_QUIET_NAN__ = "";
pub const __DBL_MANT_DIG__ = @as(c_int, 53);
pub const __DBL_MAX_10_EXP__ = @as(c_int, 308);
pub const __DBL_MAX_EXP__ = @as(c_int, 1024);
pub const __DBL_MAX__ = @as(f64, 1.7976931348623157e+308);
pub const __DBL_MIN_10_EXP__ = -@as(c_int, 307);
pub const __DBL_MIN_EXP__ = -@as(c_int, 1021);
pub const __DBL_MIN__ = @as(f64, 2.2250738585072014e-308);
pub const __LDBL_DENORM_MIN__ = @as(c_longdouble, 3.64519953188247460253e-4951);
pub const __LDBL_HAS_DENORM__ = "";
pub const __LDBL_DIG__ = @as(c_int, 18);
pub const __LDBL_DECIMAL_DIG__ = @as(c_int, 21);
pub const __LDBL_EPSILON__ = @as(c_longdouble, 1.08420217248550443401e-19);
pub const __LDBL_HAS_INFINITY__ = "";
pub const __LDBL_HAS_QUIET_NAN__ = "";
pub const __LDBL_MANT_DIG__ = @as(c_int, 64);
pub const __LDBL_MAX_10_EXP__ = @as(c_int, 4932);
pub const __LDBL_MAX_EXP__ = @as(c_int, 16384);
pub const __LDBL_MAX__ = @as(c_longdouble, 1.18973149535723176502e+4932);
pub const __LDBL_MIN_10_EXP__ = -@as(c_int, 4931);
pub const __LDBL_MIN_EXP__ = -@as(c_int, 16381);
pub const __LDBL_MIN__ = @as(c_longdouble, 3.36210314311209350626e-4932);
pub const __FLT_EVAL_METHOD__ = @as(c_int, 0);
pub const __FLT_RADIX__ = @as(c_int, 2);
pub const __DECIMAL_DIG__ = __LDBL_DECIMAL_DIG__;
pub const __pic__ = @as(c_int, 2);
pub const __PIC__ = @as(c_int, 2);
pub const __GLIBC_MINOR__ = @as(c_int, 42);
pub const STB_TRUETYPE_IMPLEMENTATION = "";
pub const _MATH_H = @as(c_int, 1);
pub const _FEATURES_H = @as(c_int, 1);
pub const __KERNEL_STRICT_NAMES = "";
pub inline fn __GNUC_PREREQ(maj: anytype, min: anytype) @TypeOf(((__GNUC__ << @as(c_int, 16)) + __GNUC_MINOR__) >= ((maj << @as(c_int, 16)) + min)) {
    _ = &maj;
    _ = &min;
    return ((__GNUC__ << @as(c_int, 16)) + __GNUC_MINOR__) >= ((maj << @as(c_int, 16)) + min);
}
pub inline fn __glibc_clang_prereq(maj: anytype, min: anytype) @TypeOf(@as(c_int, 0)) {
    _ = &maj;
    _ = &min;
    return @as(c_int, 0);
}
pub const __GLIBC_USE = @compileError("unable to translate macro: undefined identifier `__GLIBC_USE_`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/features.h:191:9
pub const _DEFAULT_SOURCE = @as(c_int, 1);
pub const __GLIBC_USE_ISOC2Y = @as(c_int, 0);
pub const __GLIBC_USE_ISOC23 = @as(c_int, 0);
pub const __USE_ISOC11 = @as(c_int, 1);
pub const __USE_POSIX_IMPLICITLY = @as(c_int, 1);
pub const _POSIX_SOURCE = @as(c_int, 1);
pub const _POSIX_C_SOURCE = @as(c_long, 200809);
pub const __USE_POSIX = @as(c_int, 1);
pub const __USE_POSIX2 = @as(c_int, 1);
pub const __USE_POSIX199309 = @as(c_int, 1);
pub const __USE_POSIX199506 = @as(c_int, 1);
pub const __USE_XOPEN2K = @as(c_int, 1);
pub const __USE_ISOC95 = @as(c_int, 1);
pub const __USE_ISOC99 = @as(c_int, 1);
pub const __USE_XOPEN2K8 = @as(c_int, 1);
pub const _ATFILE_SOURCE = @as(c_int, 1);
pub const __WORDSIZE = @as(c_int, 64);
pub const __WORDSIZE_TIME64_COMPAT32 = @as(c_int, 1);
pub const __SYSCALL_WORDSIZE = @as(c_int, 64);
pub const __TIMESIZE = __WORDSIZE;
pub const __USE_TIME_BITS64 = @as(c_int, 1);
pub const __USE_MISC = @as(c_int, 1);
pub const __USE_ATFILE = @as(c_int, 1);
pub const __USE_FORTIFY_LEVEL = @as(c_int, 0);
pub const __GLIBC_USE_DEPRECATED_GETS = @as(c_int, 0);
pub const __GLIBC_USE_DEPRECATED_SCANF = @as(c_int, 0);
pub const __GLIBC_USE_C23_STRTOL = @as(c_int, 0);
pub const _STDC_PREDEF_H = @as(c_int, 1);
pub const __STDC_IEC_559__ = @as(c_int, 1);
pub const __STDC_IEC_60559_BFP__ = @as(c_long, 201404);
pub const __STDC_IEC_559_COMPLEX__ = @as(c_int, 1);
pub const __STDC_IEC_60559_COMPLEX__ = @as(c_long, 201404);
pub const __STDC_ISO_10646__ = @as(c_long, 201706);
pub const __GNU_LIBRARY__ = @as(c_int, 6);
pub const __GLIBC__ = @as(c_int, 2);
pub inline fn __GLIBC_PREREQ(maj: anytype, min: anytype) @TypeOf(((__GLIBC__ << @as(c_int, 16)) + __GLIBC_MINOR__) >= ((maj << @as(c_int, 16)) + min)) {
    _ = &maj;
    _ = &min;
    return ((__GLIBC__ << @as(c_int, 16)) + __GLIBC_MINOR__) >= ((maj << @as(c_int, 16)) + min);
}
pub const _SYS_CDEFS_H = @as(c_int, 1);
pub const __glibc_has_attribute = @compileError("unable to translate macro: undefined identifier `__has_attribute`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:45:10
pub inline fn __glibc_has_builtin(name: anytype) @TypeOf(__builtin.has_builtin(name)) {
    _ = &name;
    return __builtin.has_builtin(name);
}
pub const __glibc_has_extension = @compileError("unable to translate macro: undefined identifier `__has_extension`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:55:10
pub const __LEAF = @compileError("unable to translate macro: undefined identifier `__leaf__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:65:11
pub const __LEAF_ATTR = @compileError("unable to translate macro: undefined identifier `__leaf__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:66:11
pub const __THROW = @compileError("unable to translate macro: undefined identifier `__nothrow__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:79:11
pub const __THROWNL = @compileError("unable to translate macro: undefined identifier `__nothrow__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:80:11
pub const __NTH = @compileError("unable to translate macro: undefined identifier `__nothrow__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:81:11
pub const __NTHNL = @compileError("unable to translate macro: undefined identifier `__nothrow__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:82:11
pub const __COLD = @compileError("unable to translate macro: undefined identifier `__cold__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:102:11
pub inline fn __P(args: anytype) @TypeOf(args) {
    _ = &args;
    return args;
}
pub inline fn __PMT(args: anytype) @TypeOf(args) {
    _ = &args;
    return args;
}
pub const __CONCAT = @compileError("unable to translate C expr: unexpected token '##'"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:131:9
pub const __STRING = @compileError("unable to translate C expr: unexpected token ''"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:132:9
pub const __ptr_t = ?*anyopaque;
pub const __BEGIN_DECLS = "";
pub const __END_DECLS = "";
pub const __attribute_overloadable__ = "";
pub inline fn __bos(ptr: anytype) @TypeOf(__builtin.object_size(ptr, __USE_FORTIFY_LEVEL > @as(c_int, 1))) {
    _ = &ptr;
    return __builtin.object_size(ptr, __USE_FORTIFY_LEVEL > @as(c_int, 1));
}
pub inline fn __bos0(ptr: anytype) @TypeOf(__builtin.object_size(ptr, @as(c_int, 0))) {
    _ = &ptr;
    return __builtin.object_size(ptr, @as(c_int, 0));
}
pub inline fn __glibc_objsize0(__o: anytype) @TypeOf(__bos0(__o)) {
    _ = &__o;
    return __bos0(__o);
}
pub inline fn __glibc_objsize(__o: anytype) @TypeOf(__bos(__o)) {
    _ = &__o;
    return __bos(__o);
}
pub const __warnattr = @compileError("unable to translate macro: undefined identifier `__warning__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:366:10
pub const __errordecl = @compileError("unable to translate macro: undefined identifier `__error__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:367:10
pub const __flexarr = @compileError("unable to translate C expr: unexpected token '['"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:379:10
pub const __glibc_c99_flexarr_available = @as(c_int, 1);
pub const __REDIRECT = @compileError("unable to translate C expr: unexpected token '__asm__'"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:410:10
pub const __REDIRECT_NTH = @compileError("unable to translate C expr: unexpected token '__asm__'"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:417:11
pub const __REDIRECT_NTHNL = @compileError("unable to translate C expr: unexpected token '__asm__'"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:419:11
pub const __ASMNAME = @compileError("unable to translate macro: undefined identifier `__USER_LABEL_PREFIX__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:422:10
pub inline fn __ASMNAME2(prefix: anytype, cname: anytype) @TypeOf(__STRING(prefix) ++ cname) {
    _ = &prefix;
    _ = &cname;
    return __STRING(prefix) ++ cname;
}
pub const __REDIRECT_FORTIFY = __REDIRECT;
pub const __REDIRECT_FORTIFY_NTH = __REDIRECT_NTH;
pub const __attribute_malloc__ = @compileError("unable to translate macro: undefined identifier `__malloc__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:452:10
pub const __attribute_alloc_size__ = @compileError("unable to translate macro: undefined identifier `__alloc_size__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:460:10
pub const __attribute_alloc_align__ = @compileError("unable to translate macro: undefined identifier `__alloc_align__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:469:10
pub const __attribute_pure__ = @compileError("unable to translate macro: undefined identifier `__pure__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:479:10
pub const __attribute_const__ = @compileError("unable to translate C expr: unexpected token '__attribute__'"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:486:10
pub const __attribute_maybe_unused__ = @compileError("unable to translate macro: undefined identifier `__unused__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:492:10
pub const __attribute_used__ = @compileError("unable to translate macro: undefined identifier `__used__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:501:10
pub const __attribute_noinline__ = @compileError("unable to translate macro: undefined identifier `__noinline__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:502:10
pub const __attribute_deprecated__ = @compileError("unable to translate macro: undefined identifier `__deprecated__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:510:10
pub const __attribute_deprecated_msg__ = @compileError("unable to translate macro: undefined identifier `__deprecated__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:520:10
pub const __attribute_format_arg__ = @compileError("unable to translate macro: undefined identifier `__format_arg__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:533:10
pub const __attribute_format_strfmon__ = @compileError("unable to translate macro: undefined identifier `__format__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:543:10
pub const __attribute_nonnull__ = @compileError("unable to translate macro: undefined identifier `__nonnull__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:555:11
pub inline fn __nonnull(params: anytype) @TypeOf(__attribute_nonnull__(params)) {
    _ = &params;
    return __attribute_nonnull__(params);
}
pub const __returns_nonnull = @compileError("unable to translate macro: undefined identifier `__returns_nonnull__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:568:10
pub const __attribute_warn_unused_result__ = @compileError("unable to translate macro: undefined identifier `__warn_unused_result__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:577:10
pub const __wur = "";
pub const __always_inline = @compileError("unable to translate macro: undefined identifier `__always_inline__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:595:10
pub const __attribute_artificial__ = @compileError("unable to translate macro: undefined identifier `__artificial__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:604:10
pub const __extern_inline = @compileError("unable to translate C expr: unexpected token 'extern'"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:626:11
pub const __extern_always_inline = @compileError("unable to translate C expr: unexpected token 'extern'"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:627:11
pub const __fortify_function = __extern_always_inline ++ __attribute_artificial__;
pub const __va_arg_pack = @compileError("unable to translate macro: undefined identifier `__builtin_va_arg_pack`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:638:10
pub const __va_arg_pack_len = @compileError("unable to translate macro: undefined identifier `__builtin_va_arg_pack_len`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:639:10
pub const __restrict_arr = @compileError("unable to translate C expr: unexpected token '__restrict'"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:666:10
pub inline fn __glibc_unlikely(cond: anytype) @TypeOf(__builtin.expect(cond, @as(c_int, 0))) {
    _ = &cond;
    return __builtin.expect(cond, @as(c_int, 0));
}
pub inline fn __glibc_likely(cond: anytype) @TypeOf(__builtin.expect(cond, @as(c_int, 1))) {
    _ = &cond;
    return __builtin.expect(cond, @as(c_int, 1));
}
pub const __attribute_nonstring__ = "";
pub inline fn __attribute_copy__(arg: anytype) void {
    _ = &arg;
    return;
}
pub const __LDOUBLE_REDIRECTS_TO_FLOAT128_ABI = @as(c_int, 0);
pub inline fn __LDBL_REDIR1(name: anytype, proto: anytype, alias: anytype) @TypeOf(name ++ proto) {
    _ = &name;
    _ = &proto;
    _ = &alias;
    return name ++ proto;
}
pub inline fn __LDBL_REDIR(name: anytype, proto: anytype) @TypeOf(name ++ proto) {
    _ = &name;
    _ = &proto;
    return name ++ proto;
}
pub inline fn __LDBL_REDIR1_NTH(name: anytype, proto: anytype, alias: anytype) @TypeOf(name ++ proto ++ __THROW) {
    _ = &name;
    _ = &proto;
    _ = &alias;
    return name ++ proto ++ __THROW;
}
pub inline fn __LDBL_REDIR_NTH(name: anytype, proto: anytype) @TypeOf(name ++ proto ++ __THROW) {
    _ = &name;
    _ = &proto;
    return name ++ proto ++ __THROW;
}
pub inline fn __LDBL_REDIR2_DECL(name: anytype) void {
    _ = &name;
    return;
}
pub inline fn __LDBL_REDIR_DECL(name: anytype) void {
    _ = &name;
    return;
}
pub inline fn __REDIRECT_LDBL(name: anytype, proto: anytype, alias: anytype) @TypeOf(__REDIRECT(name, proto, alias)) {
    _ = &name;
    _ = &proto;
    _ = &alias;
    return __REDIRECT(name, proto, alias);
}
pub inline fn __REDIRECT_NTH_LDBL(name: anytype, proto: anytype, alias: anytype) @TypeOf(__REDIRECT_NTH(name, proto, alias)) {
    _ = &name;
    _ = &proto;
    _ = &alias;
    return __REDIRECT_NTH(name, proto, alias);
}
pub const __glibc_macro_warning1 = @compileError("unable to translate macro: undefined identifier `_Pragma`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:807:10
pub const __glibc_macro_warning = @compileError("unable to translate macro: undefined identifier `GCC`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:808:10
pub const __HAVE_GENERIC_SELECTION = @as(c_int, 1);
pub inline fn __fortified_attr_access(a: anytype, o: anytype, s: anytype) void {
    _ = &a;
    _ = &o;
    _ = &s;
    return;
}
pub inline fn __attr_access(x: anytype) void {
    _ = &x;
    return;
}
pub inline fn __attr_access_none(argno: anytype) void {
    _ = &argno;
    return;
}
pub inline fn __attr_dealloc(dealloc: anytype, argno: anytype) void {
    _ = &dealloc;
    _ = &argno;
    return;
}
pub const __attr_dealloc_free = "";
pub const __attribute_returns_twice__ = @compileError("unable to translate macro: undefined identifier `__returns_twice__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:872:10
pub const __attribute_struct_may_alias__ = @compileError("unable to translate macro: undefined identifier `__may_alias__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/sys/cdefs.h:881:10
pub const __stub___compat_bdflush = "";
pub const __stub_chflags = "";
pub const __stub_fchflags = "";
pub const __stub_gtty = "";
pub const __stub_revoke = "";
pub const __stub_setlogin = "";
pub const __stub_sigreturn = "";
pub const __stub_stty = "";
pub const _BITS_TYPES_H = @as(c_int, 1);
pub const __S16_TYPE = c_short;
pub const __U16_TYPE = c_ushort;
pub const __S32_TYPE = c_int;
pub const __U32_TYPE = c_uint;
pub const __SLONGWORD_TYPE = c_long;
pub const __ULONGWORD_TYPE = c_ulong;
pub const __SQUAD_TYPE = c_long;
pub const __UQUAD_TYPE = c_ulong;
pub const __SWORD_TYPE = c_long;
pub const __UWORD_TYPE = c_ulong;
pub const __SLONG32_TYPE = c_int;
pub const __ULONG32_TYPE = c_uint;
pub const __S64_TYPE = c_long;
pub const __U64_TYPE = c_ulong;
pub const _BITS_TYPESIZES_H = @as(c_int, 1);
pub const __SYSCALL_SLONG_TYPE = __SLONGWORD_TYPE;
pub const __SYSCALL_ULONG_TYPE = __ULONGWORD_TYPE;
pub const __DEV_T_TYPE = __UQUAD_TYPE;
pub const __UID_T_TYPE = __U32_TYPE;
pub const __GID_T_TYPE = __U32_TYPE;
pub const __INO_T_TYPE = __SYSCALL_ULONG_TYPE;
pub const __INO64_T_TYPE = __UQUAD_TYPE;
pub const __MODE_T_TYPE = __U32_TYPE;
pub const __NLINK_T_TYPE = __SYSCALL_ULONG_TYPE;
pub const __FSWORD_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __OFF_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __OFF64_T_TYPE = __SQUAD_TYPE;
pub const __PID_T_TYPE = __S32_TYPE;
pub const __RLIM_T_TYPE = __SYSCALL_ULONG_TYPE;
pub const __RLIM64_T_TYPE = __UQUAD_TYPE;
pub const __BLKCNT_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __BLKCNT64_T_TYPE = __SQUAD_TYPE;
pub const __FSBLKCNT_T_TYPE = __SYSCALL_ULONG_TYPE;
pub const __FSBLKCNT64_T_TYPE = __UQUAD_TYPE;
pub const __FSFILCNT_T_TYPE = __SYSCALL_ULONG_TYPE;
pub const __FSFILCNT64_T_TYPE = __UQUAD_TYPE;
pub const __ID_T_TYPE = __U32_TYPE;
pub const __CLOCK_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __TIME_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __USECONDS_T_TYPE = __U32_TYPE;
pub const __SUSECONDS_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __SUSECONDS64_T_TYPE = __SQUAD_TYPE;
pub const __DADDR_T_TYPE = __S32_TYPE;
pub const __KEY_T_TYPE = __S32_TYPE;
pub const __CLOCKID_T_TYPE = __S32_TYPE;
pub const __TIMER_T_TYPE = ?*anyopaque;
pub const __BLKSIZE_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __FSID_T_TYPE = @compileError("unable to translate macro: undefined identifier `__val`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/typesizes.h:73:9
pub const __SSIZE_T_TYPE = __SWORD_TYPE;
pub const __CPU_MASK_TYPE = __SYSCALL_ULONG_TYPE;
pub const __OFF_T_MATCHES_OFF64_T = @as(c_int, 1);
pub const __INO_T_MATCHES_INO64_T = @as(c_int, 1);
pub const __RLIM_T_MATCHES_RLIM64_T = @as(c_int, 1);
pub const __STATFS_MATCHES_STATFS64 = @as(c_int, 1);
pub const __KERNEL_OLD_TIMEVAL_MATCHES_TIMEVAL64 = @as(c_int, 1);
pub const __FD_SETSIZE = @as(c_int, 1024);
pub const _BITS_TIME64_H = @as(c_int, 1);
pub const __TIME64_T_TYPE = __TIME_T_TYPE;
pub const _BITS_LIBM_SIMD_DECL_STUBS_H = @as(c_int, 1);
pub const __DECL_SIMD_cos = "";
pub const __DECL_SIMD_cosf = "";
pub const __DECL_SIMD_cosl = "";
pub const __DECL_SIMD_cosf16 = "";
pub const __DECL_SIMD_cosf32 = "";
pub const __DECL_SIMD_cosf64 = "";
pub const __DECL_SIMD_cosf128 = "";
pub const __DECL_SIMD_cosf32x = "";
pub const __DECL_SIMD_cosf64x = "";
pub const __DECL_SIMD_cosf128x = "";
pub const __DECL_SIMD_sin = "";
pub const __DECL_SIMD_sinf = "";
pub const __DECL_SIMD_sinl = "";
pub const __DECL_SIMD_sinf16 = "";
pub const __DECL_SIMD_sinf32 = "";
pub const __DECL_SIMD_sinf64 = "";
pub const __DECL_SIMD_sinf128 = "";
pub const __DECL_SIMD_sinf32x = "";
pub const __DECL_SIMD_sinf64x = "";
pub const __DECL_SIMD_sinf128x = "";
pub const __DECL_SIMD_sincos = "";
pub const __DECL_SIMD_sincosf = "";
pub const __DECL_SIMD_sincosl = "";
pub const __DECL_SIMD_sincosf16 = "";
pub const __DECL_SIMD_sincosf32 = "";
pub const __DECL_SIMD_sincosf64 = "";
pub const __DECL_SIMD_sincosf128 = "";
pub const __DECL_SIMD_sincosf32x = "";
pub const __DECL_SIMD_sincosf64x = "";
pub const __DECL_SIMD_sincosf128x = "";
pub const __DECL_SIMD_log = "";
pub const __DECL_SIMD_logf = "";
pub const __DECL_SIMD_logl = "";
pub const __DECL_SIMD_logf16 = "";
pub const __DECL_SIMD_logf32 = "";
pub const __DECL_SIMD_logf64 = "";
pub const __DECL_SIMD_logf128 = "";
pub const __DECL_SIMD_logf32x = "";
pub const __DECL_SIMD_logf64x = "";
pub const __DECL_SIMD_logf128x = "";
pub const __DECL_SIMD_exp = "";
pub const __DECL_SIMD_expf = "";
pub const __DECL_SIMD_expl = "";
pub const __DECL_SIMD_expf16 = "";
pub const __DECL_SIMD_expf32 = "";
pub const __DECL_SIMD_expf64 = "";
pub const __DECL_SIMD_expf128 = "";
pub const __DECL_SIMD_expf32x = "";
pub const __DECL_SIMD_expf64x = "";
pub const __DECL_SIMD_expf128x = "";
pub const __DECL_SIMD_pow = "";
pub const __DECL_SIMD_powf = "";
pub const __DECL_SIMD_powl = "";
pub const __DECL_SIMD_powf16 = "";
pub const __DECL_SIMD_powf32 = "";
pub const __DECL_SIMD_powf64 = "";
pub const __DECL_SIMD_powf128 = "";
pub const __DECL_SIMD_powf32x = "";
pub const __DECL_SIMD_powf64x = "";
pub const __DECL_SIMD_powf128x = "";
pub const __DECL_SIMD_acos = "";
pub const __DECL_SIMD_acosf = "";
pub const __DECL_SIMD_acosl = "";
pub const __DECL_SIMD_acosf16 = "";
pub const __DECL_SIMD_acosf32 = "";
pub const __DECL_SIMD_acosf64 = "";
pub const __DECL_SIMD_acosf128 = "";
pub const __DECL_SIMD_acosf32x = "";
pub const __DECL_SIMD_acosf64x = "";
pub const __DECL_SIMD_acosf128x = "";
pub const __DECL_SIMD_atan = "";
pub const __DECL_SIMD_atanf = "";
pub const __DECL_SIMD_atanl = "";
pub const __DECL_SIMD_atanf16 = "";
pub const __DECL_SIMD_atanf32 = "";
pub const __DECL_SIMD_atanf64 = "";
pub const __DECL_SIMD_atanf128 = "";
pub const __DECL_SIMD_atanf32x = "";
pub const __DECL_SIMD_atanf64x = "";
pub const __DECL_SIMD_atanf128x = "";
pub const __DECL_SIMD_asin = "";
pub const __DECL_SIMD_asinf = "";
pub const __DECL_SIMD_asinl = "";
pub const __DECL_SIMD_asinf16 = "";
pub const __DECL_SIMD_asinf32 = "";
pub const __DECL_SIMD_asinf64 = "";
pub const __DECL_SIMD_asinf128 = "";
pub const __DECL_SIMD_asinf32x = "";
pub const __DECL_SIMD_asinf64x = "";
pub const __DECL_SIMD_asinf128x = "";
pub const __DECL_SIMD_hypot = "";
pub const __DECL_SIMD_hypotf = "";
pub const __DECL_SIMD_hypotl = "";
pub const __DECL_SIMD_hypotf16 = "";
pub const __DECL_SIMD_hypotf32 = "";
pub const __DECL_SIMD_hypotf64 = "";
pub const __DECL_SIMD_hypotf128 = "";
pub const __DECL_SIMD_hypotf32x = "";
pub const __DECL_SIMD_hypotf64x = "";
pub const __DECL_SIMD_hypotf128x = "";
pub const __DECL_SIMD_exp2 = "";
pub const __DECL_SIMD_exp2f = "";
pub const __DECL_SIMD_exp2l = "";
pub const __DECL_SIMD_exp2f16 = "";
pub const __DECL_SIMD_exp2f32 = "";
pub const __DECL_SIMD_exp2f64 = "";
pub const __DECL_SIMD_exp2f128 = "";
pub const __DECL_SIMD_exp2f32x = "";
pub const __DECL_SIMD_exp2f64x = "";
pub const __DECL_SIMD_exp2f128x = "";
pub const __DECL_SIMD_exp10 = "";
pub const __DECL_SIMD_exp10f = "";
pub const __DECL_SIMD_exp10l = "";
pub const __DECL_SIMD_exp10f16 = "";
pub const __DECL_SIMD_exp10f32 = "";
pub const __DECL_SIMD_exp10f64 = "";
pub const __DECL_SIMD_exp10f128 = "";
pub const __DECL_SIMD_exp10f32x = "";
pub const __DECL_SIMD_exp10f64x = "";
pub const __DECL_SIMD_exp10f128x = "";
pub const __DECL_SIMD_cosh = "";
pub const __DECL_SIMD_coshf = "";
pub const __DECL_SIMD_coshl = "";
pub const __DECL_SIMD_coshf16 = "";
pub const __DECL_SIMD_coshf32 = "";
pub const __DECL_SIMD_coshf64 = "";
pub const __DECL_SIMD_coshf128 = "";
pub const __DECL_SIMD_coshf32x = "";
pub const __DECL_SIMD_coshf64x = "";
pub const __DECL_SIMD_coshf128x = "";
pub const __DECL_SIMD_expm1 = "";
pub const __DECL_SIMD_expm1f = "";
pub const __DECL_SIMD_expm1l = "";
pub const __DECL_SIMD_expm1f16 = "";
pub const __DECL_SIMD_expm1f32 = "";
pub const __DECL_SIMD_expm1f64 = "";
pub const __DECL_SIMD_expm1f128 = "";
pub const __DECL_SIMD_expm1f32x = "";
pub const __DECL_SIMD_expm1f64x = "";
pub const __DECL_SIMD_expm1f128x = "";
pub const __DECL_SIMD_sinh = "";
pub const __DECL_SIMD_sinhf = "";
pub const __DECL_SIMD_sinhl = "";
pub const __DECL_SIMD_sinhf16 = "";
pub const __DECL_SIMD_sinhf32 = "";
pub const __DECL_SIMD_sinhf64 = "";
pub const __DECL_SIMD_sinhf128 = "";
pub const __DECL_SIMD_sinhf32x = "";
pub const __DECL_SIMD_sinhf64x = "";
pub const __DECL_SIMD_sinhf128x = "";
pub const __DECL_SIMD_cbrt = "";
pub const __DECL_SIMD_cbrtf = "";
pub const __DECL_SIMD_cbrtl = "";
pub const __DECL_SIMD_cbrtf16 = "";
pub const __DECL_SIMD_cbrtf32 = "";
pub const __DECL_SIMD_cbrtf64 = "";
pub const __DECL_SIMD_cbrtf128 = "";
pub const __DECL_SIMD_cbrtf32x = "";
pub const __DECL_SIMD_cbrtf64x = "";
pub const __DECL_SIMD_cbrtf128x = "";
pub const __DECL_SIMD_atan2 = "";
pub const __DECL_SIMD_atan2f = "";
pub const __DECL_SIMD_atan2l = "";
pub const __DECL_SIMD_atan2f16 = "";
pub const __DECL_SIMD_atan2f32 = "";
pub const __DECL_SIMD_atan2f64 = "";
pub const __DECL_SIMD_atan2f128 = "";
pub const __DECL_SIMD_atan2f32x = "";
pub const __DECL_SIMD_atan2f64x = "";
pub const __DECL_SIMD_atan2f128x = "";
pub const __DECL_SIMD_log10 = "";
pub const __DECL_SIMD_log10f = "";
pub const __DECL_SIMD_log10l = "";
pub const __DECL_SIMD_log10f16 = "";
pub const __DECL_SIMD_log10f32 = "";
pub const __DECL_SIMD_log10f64 = "";
pub const __DECL_SIMD_log10f128 = "";
pub const __DECL_SIMD_log10f32x = "";
pub const __DECL_SIMD_log10f64x = "";
pub const __DECL_SIMD_log10f128x = "";
pub const __DECL_SIMD_log2 = "";
pub const __DECL_SIMD_log2f = "";
pub const __DECL_SIMD_log2l = "";
pub const __DECL_SIMD_log2f16 = "";
pub const __DECL_SIMD_log2f32 = "";
pub const __DECL_SIMD_log2f64 = "";
pub const __DECL_SIMD_log2f128 = "";
pub const __DECL_SIMD_log2f32x = "";
pub const __DECL_SIMD_log2f64x = "";
pub const __DECL_SIMD_log2f128x = "";
pub const __DECL_SIMD_log1p = "";
pub const __DECL_SIMD_log1pf = "";
pub const __DECL_SIMD_log1pl = "";
pub const __DECL_SIMD_log1pf16 = "";
pub const __DECL_SIMD_log1pf32 = "";
pub const __DECL_SIMD_log1pf64 = "";
pub const __DECL_SIMD_log1pf128 = "";
pub const __DECL_SIMD_log1pf32x = "";
pub const __DECL_SIMD_log1pf64x = "";
pub const __DECL_SIMD_log1pf128x = "";
pub const __DECL_SIMD_logp1 = "";
pub const __DECL_SIMD_logp1f = "";
pub const __DECL_SIMD_logp1l = "";
pub const __DECL_SIMD_logp1f16 = "";
pub const __DECL_SIMD_logp1f32 = "";
pub const __DECL_SIMD_logp1f64 = "";
pub const __DECL_SIMD_logp1f128 = "";
pub const __DECL_SIMD_logp1f32x = "";
pub const __DECL_SIMD_logp1f64x = "";
pub const __DECL_SIMD_logp1f128x = "";
pub const __DECL_SIMD_atanh = "";
pub const __DECL_SIMD_atanhf = "";
pub const __DECL_SIMD_atanhl = "";
pub const __DECL_SIMD_atanhf16 = "";
pub const __DECL_SIMD_atanhf32 = "";
pub const __DECL_SIMD_atanhf64 = "";
pub const __DECL_SIMD_atanhf128 = "";
pub const __DECL_SIMD_atanhf32x = "";
pub const __DECL_SIMD_atanhf64x = "";
pub const __DECL_SIMD_atanhf128x = "";
pub const __DECL_SIMD_acosh = "";
pub const __DECL_SIMD_acoshf = "";
pub const __DECL_SIMD_acoshl = "";
pub const __DECL_SIMD_acoshf16 = "";
pub const __DECL_SIMD_acoshf32 = "";
pub const __DECL_SIMD_acoshf64 = "";
pub const __DECL_SIMD_acoshf128 = "";
pub const __DECL_SIMD_acoshf32x = "";
pub const __DECL_SIMD_acoshf64x = "";
pub const __DECL_SIMD_acoshf128x = "";
pub const __DECL_SIMD_erf = "";
pub const __DECL_SIMD_erff = "";
pub const __DECL_SIMD_erfl = "";
pub const __DECL_SIMD_erff16 = "";
pub const __DECL_SIMD_erff32 = "";
pub const __DECL_SIMD_erff64 = "";
pub const __DECL_SIMD_erff128 = "";
pub const __DECL_SIMD_erff32x = "";
pub const __DECL_SIMD_erff64x = "";
pub const __DECL_SIMD_erff128x = "";
pub const __DECL_SIMD_tanh = "";
pub const __DECL_SIMD_tanhf = "";
pub const __DECL_SIMD_tanhl = "";
pub const __DECL_SIMD_tanhf16 = "";
pub const __DECL_SIMD_tanhf32 = "";
pub const __DECL_SIMD_tanhf64 = "";
pub const __DECL_SIMD_tanhf128 = "";
pub const __DECL_SIMD_tanhf32x = "";
pub const __DECL_SIMD_tanhf64x = "";
pub const __DECL_SIMD_tanhf128x = "";
pub const __DECL_SIMD_asinh = "";
pub const __DECL_SIMD_asinhf = "";
pub const __DECL_SIMD_asinhl = "";
pub const __DECL_SIMD_asinhf16 = "";
pub const __DECL_SIMD_asinhf32 = "";
pub const __DECL_SIMD_asinhf64 = "";
pub const __DECL_SIMD_asinhf128 = "";
pub const __DECL_SIMD_asinhf32x = "";
pub const __DECL_SIMD_asinhf64x = "";
pub const __DECL_SIMD_asinhf128x = "";
pub const __DECL_SIMD_erfc = "";
pub const __DECL_SIMD_erfcf = "";
pub const __DECL_SIMD_erfcl = "";
pub const __DECL_SIMD_erfcf16 = "";
pub const __DECL_SIMD_erfcf32 = "";
pub const __DECL_SIMD_erfcf64 = "";
pub const __DECL_SIMD_erfcf128 = "";
pub const __DECL_SIMD_erfcf32x = "";
pub const __DECL_SIMD_erfcf64x = "";
pub const __DECL_SIMD_erfcf128x = "";
pub const __DECL_SIMD_tan = "";
pub const __DECL_SIMD_tanf = "";
pub const __DECL_SIMD_tanl = "";
pub const __DECL_SIMD_tanf16 = "";
pub const __DECL_SIMD_tanf32 = "";
pub const __DECL_SIMD_tanf64 = "";
pub const __DECL_SIMD_tanf128 = "";
pub const __DECL_SIMD_tanf32x = "";
pub const __DECL_SIMD_tanf64x = "";
pub const __DECL_SIMD_tanf128x = "";
pub const __DECL_SIMD_sinpi = "";
pub const __DECL_SIMD_sinpif = "";
pub const __DECL_SIMD_sinpil = "";
pub const __DECL_SIMD_sinpif16 = "";
pub const __DECL_SIMD_sinpif32 = "";
pub const __DECL_SIMD_sinpif64 = "";
pub const __DECL_SIMD_sinpif128 = "";
pub const __DECL_SIMD_sinpif32x = "";
pub const __DECL_SIMD_sinpif64x = "";
pub const __DECL_SIMD_sinpif128x = "";
pub const __DECL_SIMD_cospi = "";
pub const __DECL_SIMD_cospif = "";
pub const __DECL_SIMD_cospil = "";
pub const __DECL_SIMD_cospif16 = "";
pub const __DECL_SIMD_cospif32 = "";
pub const __DECL_SIMD_cospif64 = "";
pub const __DECL_SIMD_cospif128 = "";
pub const __DECL_SIMD_cospif32x = "";
pub const __DECL_SIMD_cospif64x = "";
pub const __DECL_SIMD_cospif128x = "";
pub const __DECL_SIMD_tanpi = "";
pub const __DECL_SIMD_tanpif = "";
pub const __DECL_SIMD_tanpil = "";
pub const __DECL_SIMD_tanpif16 = "";
pub const __DECL_SIMD_tanpif32 = "";
pub const __DECL_SIMD_tanpif64 = "";
pub const __DECL_SIMD_tanpif128 = "";
pub const __DECL_SIMD_tanpif32x = "";
pub const __DECL_SIMD_tanpif64x = "";
pub const __DECL_SIMD_tanpif128x = "";
pub const __DECL_SIMD_acospi = "";
pub const __DECL_SIMD_acospif = "";
pub const __DECL_SIMD_acospil = "";
pub const __DECL_SIMD_acospif16 = "";
pub const __DECL_SIMD_acospif32 = "";
pub const __DECL_SIMD_acospif64 = "";
pub const __DECL_SIMD_acospif128 = "";
pub const __DECL_SIMD_acospif32x = "";
pub const __DECL_SIMD_acospif64x = "";
pub const __DECL_SIMD_acospif128x = "";
pub const __DECL_SIMD_asinpi = "";
pub const __DECL_SIMD_asinpif = "";
pub const __DECL_SIMD_asinpil = "";
pub const __DECL_SIMD_asinpif16 = "";
pub const __DECL_SIMD_asinpif32 = "";
pub const __DECL_SIMD_asinpif64 = "";
pub const __DECL_SIMD_asinpif128 = "";
pub const __DECL_SIMD_asinpif32x = "";
pub const __DECL_SIMD_asinpif64x = "";
pub const __DECL_SIMD_asinpif128x = "";
pub const __DECL_SIMD_atanpi = "";
pub const __DECL_SIMD_atanpif = "";
pub const __DECL_SIMD_atanpil = "";
pub const __DECL_SIMD_atanpif16 = "";
pub const __DECL_SIMD_atanpif32 = "";
pub const __DECL_SIMD_atanpif64 = "";
pub const __DECL_SIMD_atanpif128 = "";
pub const __DECL_SIMD_atanpif32x = "";
pub const __DECL_SIMD_atanpif64x = "";
pub const __DECL_SIMD_atanpif128x = "";
pub const __DECL_SIMD_atan2pi = "";
pub const __DECL_SIMD_atan2pif = "";
pub const __DECL_SIMD_atan2pil = "";
pub const __DECL_SIMD_atan2pif16 = "";
pub const __DECL_SIMD_atan2pif32 = "";
pub const __DECL_SIMD_atan2pif64 = "";
pub const __DECL_SIMD_atan2pif128 = "";
pub const __DECL_SIMD_atan2pif32x = "";
pub const __DECL_SIMD_atan2pif64x = "";
pub const __DECL_SIMD_atan2pif128x = "";
pub const _BITS_FLOATN_H = "";
pub const __HAVE_FLOAT128 = @as(c_int, 1);
pub const __HAVE_DISTINCT_FLOAT128 = @as(c_int, 1);
pub const __HAVE_FLOAT64X = @as(c_int, 1);
pub const __HAVE_FLOAT64X_LONG_DOUBLE = @as(c_int, 1);
pub const __f128 = @compileError("unable to translate macro: undefined identifier `f128`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/floatn.h:72:12
pub const __CFLOAT128 = @compileError("unable to translate: invalid numeric type"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/floatn.h:86:12
pub const _BITS_FLOATN_COMMON_H = "";
pub const __HAVE_FLOAT16 = @as(c_int, 0);
pub const __HAVE_FLOAT32 = @as(c_int, 1);
pub const __HAVE_FLOAT64 = @as(c_int, 1);
pub const __HAVE_FLOAT32X = @as(c_int, 1);
pub const __HAVE_FLOAT128X = @as(c_int, 0);
pub const __HAVE_DISTINCT_FLOAT16 = __HAVE_FLOAT16;
pub const __HAVE_DISTINCT_FLOAT32 = @as(c_int, 0);
pub const __HAVE_DISTINCT_FLOAT64 = @as(c_int, 0);
pub const __HAVE_DISTINCT_FLOAT32X = @as(c_int, 0);
pub const __HAVE_DISTINCT_FLOAT64X = @as(c_int, 0);
pub const __HAVE_DISTINCT_FLOAT128X = __HAVE_FLOAT128X;
pub const __HAVE_FLOAT128_UNLIKE_LDBL = (__HAVE_DISTINCT_FLOAT128 != 0) and (__LDBL_MANT_DIG__ != @as(c_int, 113));
pub const __HAVE_FLOATN_NOT_TYPEDEF = @as(c_int, 1);
pub const __f32 = @compileError("unable to translate macro: undefined identifier `f32`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/floatn-common.h:93:12
pub const __f64 = @compileError("unable to translate macro: undefined identifier `f64`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/floatn-common.h:105:12
pub const __f32x = @compileError("unable to translate macro: undefined identifier `f32x`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/floatn-common.h:113:12
pub const __f64x = @compileError("unable to translate macro: undefined identifier `f64x`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/floatn-common.h:125:12
pub const __CFLOAT32 = @compileError("unable to translate: invalid numeric type"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/floatn-common.h:151:12
pub const __CFLOAT64 = @compileError("unable to translate: invalid numeric type"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/floatn-common.h:163:12
pub const __CFLOAT32X = @compileError("unable to translate: invalid numeric type"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/floatn-common.h:171:12
pub const __CFLOAT64X = @compileError("unable to translate: invalid numeric type"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/floatn-common.h:183:12
pub const HUGE_VAL = @compileError("unable to translate macro: undefined identifier `__builtin_huge_val`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/math.h:48:10
pub const HUGE_VALF = __builtin.huge_valf();
pub const HUGE_VALL = @compileError("unable to translate macro: undefined identifier `__builtin_huge_vall`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/math.h:60:11
pub const INFINITY = __builtin.inff();
pub const NAN = __builtin.nanf("");
pub const __GLIBC_FLT_EVAL_METHOD = __FLT_EVAL_METHOD__;
pub const __FP_LOGB0_IS_MIN = @as(c_int, 1);
pub const __FP_LOGBNAN_IS_MIN = @as(c_int, 1);
pub const FP_ILOGB0 = -__helpers.promoteIntLiteral(c_int, 2147483647, .decimal) - @as(c_int, 1);
pub const FP_ILOGBNAN = -__helpers.promoteIntLiteral(c_int, 2147483647, .decimal) - @as(c_int, 1);
pub const __SIMD_DECL = @compileError("unable to translate macro: undefined identifier `__DECL_SIMD_`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/mathcalls-macros.h:19:9
pub const __MATHCALL_VEC = @compileError("unable to translate macro: undefined identifier `__MATH_PRECNAME`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/mathcalls-macros.h:21:9
pub const __MATHDECL_VEC = @compileError("unable to translate macro: undefined identifier `__MATH_PRECNAME`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/mathcalls-macros.h:25:9
pub const __MATHCALLX = @compileError("unable to translate macro: undefined identifier `_Mdouble_`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/mathcalls-macros.h:34:9
pub const __MATHDECLX = @compileError("unable to translate macro: undefined identifier `__MATHDECL_1`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/mathcalls-macros.h:36:9
pub const __MATHREDIR = @compileError("unable to translate macro: undefined identifier `__MATH_PRECNAME`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/mathcalls-macros.h:47:9
pub const __MATH_DECLARE_LDOUBLE = @as(c_int, 1);
pub const __MATH_TG_F32 = @compileError("unable to translate macro: undefined identifier `f`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/math.h:853:12
pub const __MATH_TG_F64X = @compileError("unable to translate macro: undefined identifier `l`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/math.h:859:13
pub const __MATH_TG = @compileError("unable to translate macro: undefined identifier `f`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/math.h:866:11
pub const fpclassify = @compileError("unable to translate macro: undefined identifier `__builtin_fpclassify`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/math.h:936:11
pub inline fn signbit(x: anytype) @TypeOf(__builtin.signbit(x)) {
    _ = &x;
    return __builtin.signbit(x);
}
pub const isfinite = @compileError("unable to translate macro: undefined identifier `__builtin_isfinite`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/math.h:963:11
pub const isnormal = @compileError("unable to translate macro: undefined identifier `__builtin_isnormal`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/math.h:971:11
pub const MATH_ERRNO = @as(c_int, 1);
pub const MATH_ERREXCEPT = @as(c_int, 2);
pub const math_errhandling = MATH_ERRNO | MATH_ERREXCEPT;
pub const M_E = @as(f64, 2.7182818284590452354);
pub const M_LOG2E = @as(f64, 1.4426950408889634074);
pub const M_LOG10E = @as(f64, 0.43429448190325182765);
pub const M_LN2 = @as(f64, 0.69314718055994530942);
pub const M_LN10 = @as(f64, 2.30258509299404568402);
pub const M_PI = @as(f64, 3.14159265358979323846);
pub const M_PI_2 = @as(f64, 1.57079632679489661923);
pub const M_PI_4 = @as(f64, 0.78539816339744830962);
pub const M_1_PI = @as(f64, 0.31830988618379067154);
pub const M_2_PI = @as(f64, 0.63661977236758134308);
pub const M_2_SQRTPI = @as(f64, 1.12837916709551257390);
pub const M_SQRT2 = @as(f64, 1.41421356237309504880);
pub const M_SQRT1_2 = @as(f64, 0.70710678118654752440);
pub const isgreater = @compileError("unable to translate macro: undefined identifier `__builtin_isgreater`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/math.h:1275:11
pub const isgreaterequal = @compileError("unable to translate macro: undefined identifier `__builtin_isgreaterequal`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/math.h:1276:11
pub const isless = @compileError("unable to translate macro: undefined identifier `__builtin_isless`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/math.h:1277:11
pub const islessequal = @compileError("unable to translate macro: undefined identifier `__builtin_islessequal`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/math.h:1278:11
pub const islessgreater = @compileError("unable to translate macro: undefined identifier `__builtin_islessgreater`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/math.h:1279:11
pub const isunordered = @compileError("unable to translate macro: undefined identifier `__builtin_isunordered`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/math.h:1280:11
pub inline fn STBTT_ifloor(x: anytype) c_int {
    _ = &x;
    return __helpers.cast(c_int, floor(x));
}
pub inline fn STBTT_iceil(x: anytype) c_int {
    _ = &x;
    return __helpers.cast(c_int, ceil(x));
}
pub inline fn STBTT_sqrt(x: anytype) @TypeOf(sqrt(x)) {
    _ = &x;
    return sqrt(x);
}
pub inline fn STBTT_pow(x: anytype, y: anytype) @TypeOf(pow(x, y)) {
    _ = &x;
    _ = &y;
    return pow(x, y);
}
pub inline fn STBTT_fmod(x: anytype, y: anytype) @TypeOf(fmod(x, y)) {
    _ = &x;
    _ = &y;
    return fmod(x, y);
}
pub inline fn STBTT_cos(x: anytype) @TypeOf(cos(x)) {
    _ = &x;
    return cos(x);
}
pub inline fn STBTT_acos(x: anytype) @TypeOf(acos(x)) {
    _ = &x;
    return acos(x);
}
pub inline fn STBTT_fabs(x: anytype) @TypeOf(fabs(x)) {
    _ = &x;
    return fabs(x);
}
pub const __need_size_t = "";
pub const __need_wchar_t = "";
pub const __need_NULL = "";
pub const __STDC_VERSION_STDDEF_H__ = @as(c_long, 202311);
pub const NULL = __helpers.cast(?*anyopaque, @as(c_int, 0));
pub const offsetof = @compileError("unable to translate macro: undefined identifier `__builtin_offsetof`"); // /nix/store/9zyky24fffkbhnkmjcnrjcl3dmvx6w9x-zig-0.16.0/lib/compiler/aro/include/stddef.h:18:9
pub const _STDLIB_H = @as(c_int, 1);
pub const WNOHANG = @as(c_int, 1);
pub const WUNTRACED = @as(c_int, 2);
pub const WSTOPPED = @as(c_int, 2);
pub const WEXITED = @as(c_int, 4);
pub const WCONTINUED = @as(c_int, 8);
pub const WNOWAIT = __helpers.promoteIntLiteral(c_int, 0x01000000, .hex);
pub const __WNOTHREAD = __helpers.promoteIntLiteral(c_int, 0x20000000, .hex);
pub const __WALL = __helpers.promoteIntLiteral(c_int, 0x40000000, .hex);
pub const __WCLONE = __helpers.promoteIntLiteral(c_int, 0x80000000, .hex);
pub inline fn __WEXITSTATUS(status: anytype) @TypeOf((status & __helpers.promoteIntLiteral(c_int, 0xff00, .hex)) >> @as(c_int, 8)) {
    _ = &status;
    return (status & __helpers.promoteIntLiteral(c_int, 0xff00, .hex)) >> @as(c_int, 8);
}
pub inline fn __WTERMSIG(status: anytype) @TypeOf(status & @as(c_int, 0x7f)) {
    _ = &status;
    return status & @as(c_int, 0x7f);
}
pub inline fn __WSTOPSIG(status: anytype) @TypeOf(__WEXITSTATUS(status)) {
    _ = &status;
    return __WEXITSTATUS(status);
}
pub inline fn __WIFEXITED(status: anytype) @TypeOf(__WTERMSIG(status) == @as(c_int, 0)) {
    _ = &status;
    return __WTERMSIG(status) == @as(c_int, 0);
}
pub inline fn __WIFSIGNALED(status: anytype) @TypeOf((__helpers.cast(i8, (status & @as(c_int, 0x7f)) + @as(c_int, 1)) >> @as(c_int, 1)) > @as(c_int, 0)) {
    _ = &status;
    return (__helpers.cast(i8, (status & @as(c_int, 0x7f)) + @as(c_int, 1)) >> @as(c_int, 1)) > @as(c_int, 0);
}
pub inline fn __WIFSTOPPED(status: anytype) @TypeOf((status & @as(c_int, 0xff)) == @as(c_int, 0x7f)) {
    _ = &status;
    return (status & @as(c_int, 0xff)) == @as(c_int, 0x7f);
}
pub inline fn __WIFCONTINUED(status: anytype) @TypeOf(status == __W_CONTINUED) {
    _ = &status;
    return status == __W_CONTINUED;
}
pub inline fn __WCOREDUMP(status: anytype) @TypeOf(status & __WCOREFLAG) {
    _ = &status;
    return status & __WCOREFLAG;
}
pub inline fn __W_EXITCODE(ret: anytype, sig: anytype) @TypeOf((ret << @as(c_int, 8)) | sig) {
    _ = &ret;
    _ = &sig;
    return (ret << @as(c_int, 8)) | sig;
}
pub inline fn __W_STOPCODE(sig: anytype) @TypeOf((sig << @as(c_int, 8)) | @as(c_int, 0x7f)) {
    _ = &sig;
    return (sig << @as(c_int, 8)) | @as(c_int, 0x7f);
}
pub const __W_CONTINUED = __helpers.promoteIntLiteral(c_int, 0xffff, .hex);
pub const __WCOREFLAG = @as(c_int, 0x80);
pub inline fn WEXITSTATUS(status: anytype) @TypeOf(__WEXITSTATUS(status)) {
    _ = &status;
    return __WEXITSTATUS(status);
}
pub inline fn WTERMSIG(status: anytype) @TypeOf(__WTERMSIG(status)) {
    _ = &status;
    return __WTERMSIG(status);
}
pub inline fn WSTOPSIG(status: anytype) @TypeOf(__WSTOPSIG(status)) {
    _ = &status;
    return __WSTOPSIG(status);
}
pub inline fn WIFEXITED(status: anytype) @TypeOf(__WIFEXITED(status)) {
    _ = &status;
    return __WIFEXITED(status);
}
pub inline fn WIFSIGNALED(status: anytype) @TypeOf(__WIFSIGNALED(status)) {
    _ = &status;
    return __WIFSIGNALED(status);
}
pub inline fn WIFSTOPPED(status: anytype) @TypeOf(__WIFSTOPPED(status)) {
    _ = &status;
    return __WIFSTOPPED(status);
}
pub inline fn WIFCONTINUED(status: anytype) @TypeOf(__WIFCONTINUED(status)) {
    _ = &status;
    return __WIFCONTINUED(status);
}
pub const __ldiv_t_defined = @as(c_int, 1);
pub const __lldiv_t_defined = @as(c_int, 1);
pub const RAND_MAX = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const EXIT_FAILURE = @as(c_int, 1);
pub const EXIT_SUCCESS = @as(c_int, 0);
pub const MB_CUR_MAX = __ctype_get_mb_cur_max();
pub const _SYS_TYPES_H = @as(c_int, 1);
pub const __u_char_defined = "";
pub const __ino_t_defined = "";
pub const __dev_t_defined = "";
pub const __gid_t_defined = "";
pub const __mode_t_defined = "";
pub const __nlink_t_defined = "";
pub const __uid_t_defined = "";
pub const __off_t_defined = "";
pub const __pid_t_defined = "";
pub const __id_t_defined = "";
pub const __ssize_t_defined = "";
pub const __daddr_t_defined = "";
pub const __key_t_defined = "";
pub const __clock_t_defined = @as(c_int, 1);
pub const __clockid_t_defined = @as(c_int, 1);
pub const __time_t_defined = @as(c_int, 1);
pub const __timer_t_defined = @as(c_int, 1);
pub const _BITS_STDINT_INTN_H = @as(c_int, 1);
pub const __BIT_TYPES_DEFINED__ = @as(c_int, 1);
pub const _ENDIAN_H = @as(c_int, 1);
pub const _BITS_ENDIAN_H = @as(c_int, 1);
pub const __LITTLE_ENDIAN = @as(c_int, 1234);
pub const __BIG_ENDIAN = @as(c_int, 4321);
pub const __PDP_ENDIAN = @as(c_int, 3412);
pub const _BITS_ENDIANNESS_H = @as(c_int, 1);
pub const __BYTE_ORDER = __LITTLE_ENDIAN;
pub const __FLOAT_WORD_ORDER = __BYTE_ORDER;
pub inline fn __LONG_LONG_PAIR(HI: anytype, LO: anytype) @TypeOf(HI) {
    _ = &HI;
    _ = &LO;
    return blk: {
        _ = &LO;
        break :blk HI;
    };
}
pub const LITTLE_ENDIAN = __LITTLE_ENDIAN;
pub const BIG_ENDIAN = __BIG_ENDIAN;
pub const PDP_ENDIAN = __PDP_ENDIAN;
pub const BYTE_ORDER = __BYTE_ORDER;
pub const _BITS_BYTESWAP_H = @as(c_int, 1);
pub inline fn __bswap_constant_16(x: anytype) __uint16_t {
    _ = &x;
    return __helpers.cast(__uint16_t, ((x >> @as(c_int, 8)) & @as(c_int, 0xff)) | ((x & @as(c_int, 0xff)) << @as(c_int, 8)));
}
pub inline fn __bswap_constant_32(x: anytype) @TypeOf(((((x & __helpers.promoteIntLiteral(c_uint, 0xff000000, .hex)) >> @as(c_int, 24)) | ((x & __helpers.promoteIntLiteral(c_uint, 0x00ff0000, .hex)) >> @as(c_int, 8))) | ((x & @as(c_uint, 0x0000ff00)) << @as(c_int, 8))) | ((x & @as(c_uint, 0x000000ff)) << @as(c_int, 24))) {
    _ = &x;
    return ((((x & __helpers.promoteIntLiteral(c_uint, 0xff000000, .hex)) >> @as(c_int, 24)) | ((x & __helpers.promoteIntLiteral(c_uint, 0x00ff0000, .hex)) >> @as(c_int, 8))) | ((x & @as(c_uint, 0x0000ff00)) << @as(c_int, 8))) | ((x & @as(c_uint, 0x000000ff)) << @as(c_int, 24));
}
pub inline fn __bswap_constant_64(x: anytype) @TypeOf(((((((((x & @as(c_ulonglong, 0xff00000000000000)) >> @as(c_int, 56)) | ((x & @as(c_ulonglong, 0x00ff000000000000)) >> @as(c_int, 40))) | ((x & @as(c_ulonglong, 0x0000ff0000000000)) >> @as(c_int, 24))) | ((x & @as(c_ulonglong, 0x000000ff00000000)) >> @as(c_int, 8))) | ((x & @as(c_ulonglong, 0x00000000ff000000)) << @as(c_int, 8))) | ((x & @as(c_ulonglong, 0x0000000000ff0000)) << @as(c_int, 24))) | ((x & @as(c_ulonglong, 0x000000000000ff00)) << @as(c_int, 40))) | ((x & @as(c_ulonglong, 0x00000000000000ff)) << @as(c_int, 56))) {
    _ = &x;
    return ((((((((x & @as(c_ulonglong, 0xff00000000000000)) >> @as(c_int, 56)) | ((x & @as(c_ulonglong, 0x00ff000000000000)) >> @as(c_int, 40))) | ((x & @as(c_ulonglong, 0x0000ff0000000000)) >> @as(c_int, 24))) | ((x & @as(c_ulonglong, 0x000000ff00000000)) >> @as(c_int, 8))) | ((x & @as(c_ulonglong, 0x00000000ff000000)) << @as(c_int, 8))) | ((x & @as(c_ulonglong, 0x0000000000ff0000)) << @as(c_int, 24))) | ((x & @as(c_ulonglong, 0x000000000000ff00)) << @as(c_int, 40))) | ((x & @as(c_ulonglong, 0x00000000000000ff)) << @as(c_int, 56));
}
pub const _BITS_UINTN_IDENTITY_H = @as(c_int, 1);
pub inline fn htobe16(x: anytype) @TypeOf(__bswap_16(x)) {
    _ = &x;
    return __bswap_16(x);
}
pub inline fn htole16(x: anytype) @TypeOf(__uint16_identity(x)) {
    _ = &x;
    return __uint16_identity(x);
}
pub inline fn be16toh(x: anytype) @TypeOf(__bswap_16(x)) {
    _ = &x;
    return __bswap_16(x);
}
pub inline fn le16toh(x: anytype) @TypeOf(__uint16_identity(x)) {
    _ = &x;
    return __uint16_identity(x);
}
pub inline fn htobe32(x: anytype) @TypeOf(__bswap_32(x)) {
    _ = &x;
    return __bswap_32(x);
}
pub inline fn htole32(x: anytype) @TypeOf(__uint32_identity(x)) {
    _ = &x;
    return __uint32_identity(x);
}
pub inline fn be32toh(x: anytype) @TypeOf(__bswap_32(x)) {
    _ = &x;
    return __bswap_32(x);
}
pub inline fn le32toh(x: anytype) @TypeOf(__uint32_identity(x)) {
    _ = &x;
    return __uint32_identity(x);
}
pub inline fn htobe64(x: anytype) @TypeOf(__bswap_64(x)) {
    _ = &x;
    return __bswap_64(x);
}
pub inline fn htole64(x: anytype) @TypeOf(__uint64_identity(x)) {
    _ = &x;
    return __uint64_identity(x);
}
pub inline fn be64toh(x: anytype) @TypeOf(__bswap_64(x)) {
    _ = &x;
    return __bswap_64(x);
}
pub inline fn le64toh(x: anytype) @TypeOf(__uint64_identity(x)) {
    _ = &x;
    return __uint64_identity(x);
}
pub const _SYS_SELECT_H = @as(c_int, 1);
pub const __FD_ZERO = @compileError("unable to translate macro: undefined identifier `__i`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/select.h:25:9
pub const __FD_SET = @compileError("unable to translate C expr: expected ')' instead got '|='"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/select.h:32:9
pub const __FD_CLR = @compileError("unable to translate C expr: expected ')' instead got '&='"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/select.h:34:9
pub inline fn __FD_ISSET(d: anytype, s: anytype) @TypeOf((__FDS_BITS(s)[@as(usize, @intCast(__FD_ELT(d)))] & __FD_MASK(d)) != @as(c_int, 0)) {
    _ = &d;
    _ = &s;
    return (__FDS_BITS(s)[@as(usize, @intCast(__FD_ELT(d)))] & __FD_MASK(d)) != @as(c_int, 0);
}
pub const __sigset_t_defined = @as(c_int, 1);
pub const ____sigset_t_defined = "";
pub const _SIGSET_NWORDS = __helpers.div(@as(c_int, 1024), @as(c_int, 8) * __helpers.sizeof(c_ulong));
pub const __timeval_defined = @as(c_int, 1);
pub const _STRUCT_TIMESPEC = @as(c_int, 1);
pub const __suseconds_t_defined = "";
pub const __NFDBITS = @as(c_int, 8) * __helpers.cast(c_int, __helpers.sizeof(__fd_mask));
pub inline fn __FD_ELT(d: anytype) @TypeOf(__helpers.div(d, __NFDBITS)) {
    _ = &d;
    return __helpers.div(d, __NFDBITS);
}
pub inline fn __FD_MASK(d: anytype) __fd_mask {
    _ = &d;
    return __helpers.cast(__fd_mask, @as(c_ulong, 1) << __helpers.rem(d, __NFDBITS));
}
pub inline fn __FDS_BITS(set: anytype) @TypeOf(set.*.__fds_bits) {
    _ = &set;
    return set.*.__fds_bits;
}
pub const FD_SETSIZE = __FD_SETSIZE;
pub const NFDBITS = __NFDBITS;
pub inline fn FD_SET(fd: anytype, fdsetp: anytype) @TypeOf(__FD_SET(fd, fdsetp)) {
    _ = &fd;
    _ = &fdsetp;
    return __FD_SET(fd, fdsetp);
}
pub inline fn FD_CLR(fd: anytype, fdsetp: anytype) @TypeOf(__FD_CLR(fd, fdsetp)) {
    _ = &fd;
    _ = &fdsetp;
    return __FD_CLR(fd, fdsetp);
}
pub inline fn FD_ISSET(fd: anytype, fdsetp: anytype) @TypeOf(__FD_ISSET(fd, fdsetp)) {
    _ = &fd;
    _ = &fdsetp;
    return __FD_ISSET(fd, fdsetp);
}
pub inline fn FD_ZERO(fdsetp: anytype) @TypeOf(__FD_ZERO(fdsetp)) {
    _ = &fdsetp;
    return __FD_ZERO(fdsetp);
}
pub const __blksize_t_defined = "";
pub const __blkcnt_t_defined = "";
pub const __fsblkcnt_t_defined = "";
pub const __fsfilcnt_t_defined = "";
pub const _BITS_PTHREADTYPES_COMMON_H = @as(c_int, 1);
pub const _THREAD_SHARED_TYPES_H = @as(c_int, 1);
pub const _BITS_PTHREADTYPES_ARCH_H = @as(c_int, 1);
pub const __SIZEOF_PTHREAD_MUTEX_T = @as(c_int, 40);
pub const __SIZEOF_PTHREAD_ATTR_T = @as(c_int, 56);
pub const __SIZEOF_PTHREAD_RWLOCK_T = @as(c_int, 56);
pub const __SIZEOF_PTHREAD_BARRIER_T = @as(c_int, 32);
pub const __SIZEOF_PTHREAD_MUTEXATTR_T = @as(c_int, 4);
pub const __SIZEOF_PTHREAD_COND_T = @as(c_int, 48);
pub const __SIZEOF_PTHREAD_CONDATTR_T = @as(c_int, 4);
pub const __SIZEOF_PTHREAD_RWLOCKATTR_T = @as(c_int, 8);
pub const __SIZEOF_PTHREAD_BARRIERATTR_T = @as(c_int, 4);
pub const __LOCK_ALIGNMENT = "";
pub const __ONCE_ALIGNMENT = "";
pub const _BITS_ATOMIC_WIDE_COUNTER_H = "";
pub const _THREAD_MUTEX_INTERNAL_H = @as(c_int, 1);
pub const __PTHREAD_MUTEX_HAVE_PREV = @as(c_int, 1);
pub const __PTHREAD_MUTEX_INITIALIZER = @compileError("unable to translate C expr: unexpected token '{'"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/struct_mutex.h:56:10
pub const _RWLOCK_INTERNAL_H = "";
pub const __PTHREAD_RWLOCK_ELISION_EXTRA = @compileError("unable to translate C expr: unexpected token '{'"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/struct_rwlock.h:40:11
pub inline fn __PTHREAD_RWLOCK_INITIALIZER(__flags: anytype) @TypeOf(__flags) {
    _ = &__flags;
    return blk: {
        _ = @as(c_int, 0);
        _ = @as(c_int, 0);
        _ = @as(c_int, 0);
        _ = @as(c_int, 0);
        _ = @as(c_int, 0);
        _ = @as(c_int, 0);
        _ = @as(c_int, 0);
        _ = @as(c_int, 0);
        _ = &__PTHREAD_RWLOCK_ELISION_EXTRA;
        _ = @as(c_int, 0);
        break :blk __flags;
    };
}
pub const __ONCE_FLAG_INIT = @compileError("unable to translate C expr: unexpected token '{'"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/thread-shared-types.h:114:9
pub const __have_pthread_attr_t = @as(c_int, 1);
pub const _ALLOCA_H = @as(c_int, 1);
pub const __COMPAR_FN_T = "";
pub inline fn STBTT_malloc(x: anytype, u: anytype) @TypeOf(malloc(x)) {
    _ = &x;
    _ = &u;
    return blk_1: {
        _ = __helpers.cast(anyopaque, u);
        break :blk_1 malloc(x);
    };
}
pub inline fn STBTT_free(x: anytype, u: anytype) @TypeOf(free(x)) {
    _ = &x;
    _ = &u;
    return blk_1: {
        _ = __helpers.cast(anyopaque, u);
        break :blk_1 free(x);
    };
}
pub const _ASSERT_H = @as(c_int, 1);
pub const __ASSERT_VOID_CAST = @compileError("unable to translate C expr: unexpected token ''"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/assert.h:40:10
pub const assert = @compileError("unable to translate macro: undefined identifier `__FILE__`"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/assert.h:115:11
pub const __ASSERT_FUNCTION = @compileError("unable to translate C expr: unexpected token '__extension__'"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/assert.h:137:12
pub const static_assert = @compileError("unable to translate C expr: unexpected token '_Static_assert'"); // /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/assert.h:155:10
pub inline fn STBTT_assert(x: anytype) @TypeOf(assert(x)) {
    _ = &x;
    return assert(x);
}
pub const _STRING_H = @as(c_int, 1);
pub const __GLIBC_USE_LIB_EXT2 = @as(c_int, 0);
pub const __GLIBC_USE_IEC_60559_BFP_EXT = @as(c_int, 0);
pub const __GLIBC_USE_IEC_60559_BFP_EXT_C23 = @as(c_int, 0);
pub const __GLIBC_USE_IEC_60559_EXT = @as(c_int, 0);
pub const __GLIBC_USE_IEC_60559_FUNCS_EXT = @as(c_int, 0);
pub const __GLIBC_USE_IEC_60559_FUNCS_EXT_C23 = @as(c_int, 0);
pub const __GLIBC_USE_IEC_60559_TYPES_EXT = @as(c_int, 0);
pub const _BITS_TYPES_LOCALE_T_H = @as(c_int, 1);
pub const _BITS_TYPES___LOCALE_T_H = @as(c_int, 1);
pub const _STRINGS_H = @as(c_int, 1);
pub inline fn STBTT_strlen(x: anytype) @TypeOf(strlen(x)) {
    _ = &x;
    return strlen(x);
}
pub const STBTT_memcpy = memcpy;
pub const STBTT_memset = memset;
pub const __STB_INCLUDE_STB_TRUETYPE_H__ = "";
pub const STBTT_DEF = @compileError("unable to translate C expr: unexpected token 'extern'"); // /home/ben/prog/ecksell/src/render/../include/stb_truetype.h:505:9
pub inline fn STBTT_POINT_SIZE(x: anytype) @TypeOf(-x) {
    _ = &x;
    return -x;
}
pub const stbtt_vertex_type = c_short;
pub const STBTT_MACSTYLE_DONTCARE = @as(c_int, 0);
pub const STBTT_MACSTYLE_BOLD = @as(c_int, 1);
pub const STBTT_MACSTYLE_ITALIC = @as(c_int, 2);
pub const STBTT_MACSTYLE_UNDERSCORE = @as(c_int, 4);
pub const STBTT_MACSTYLE_NONE = @as(c_int, 8);
pub const STBTT_MAX_OVERSAMPLE = @as(c_int, 8);
pub const STBTT_RASTERIZER_VERSION = @as(c_int, 2);
pub inline fn STBTT__NOTUSED(v: anytype) anyopaque {
    _ = &v;
    return __helpers.cast(anyopaque, __helpers.sizeof(v));
}
pub inline fn stbtt__buf_get16(b: anytype) @TypeOf(stbtt__buf_get(b, @as(c_int, 2))) {
    _ = &b;
    return stbtt__buf_get(b, @as(c_int, 2));
}
pub inline fn stbtt__buf_get32(b: anytype) @TypeOf(stbtt__buf_get(b, @as(c_int, 4))) {
    _ = &b;
    return stbtt__buf_get(b, @as(c_int, 4));
}
pub inline fn ttBYTE(p: anytype) @TypeOf(__helpers.cast([*c]stbtt_uint8, p).*) {
    _ = &p;
    return __helpers.cast([*c]stbtt_uint8, p).*;
}
pub inline fn ttCHAR(p: anytype) @TypeOf(__helpers.cast([*c]stbtt_int8, p).*) {
    _ = &p;
    return __helpers.cast([*c]stbtt_int8, p).*;
}
pub inline fn ttFixed(p: anytype) @TypeOf(ttLONG(p)) {
    _ = &p;
    return ttLONG(p);
}
pub inline fn stbtt_tag4(p: anytype, c0: anytype, c1: anytype, c2: anytype, c3: anytype) @TypeOf((((p[@as(usize, @intCast(@as(c_int, 0)))] == c0) and (p[@as(usize, @intCast(@as(c_int, 1)))] == c1)) and (p[@as(usize, @intCast(@as(c_int, 2)))] == c2)) and (p[@as(usize, @intCast(@as(c_int, 3)))] == c3)) {
    _ = &p;
    _ = &c0;
    _ = &c1;
    _ = &c2;
    _ = &c3;
    return (((p[@as(usize, @intCast(@as(c_int, 0)))] == c0) and (p[@as(usize, @intCast(@as(c_int, 1)))] == c1)) and (p[@as(usize, @intCast(@as(c_int, 2)))] == c2)) and (p[@as(usize, @intCast(@as(c_int, 3)))] == c3);
}
pub inline fn stbtt_tag(p: anytype, str: anytype) @TypeOf(stbtt_tag4(p, str[@as(usize, @intCast(@as(c_int, 0)))], str[@as(usize, @intCast(@as(c_int, 1)))], str[@as(usize, @intCast(@as(c_int, 2)))], str[@as(usize, @intCast(@as(c_int, 3)))])) {
    _ = &p;
    _ = &str;
    return stbtt_tag4(p, str[@as(usize, @intCast(@as(c_int, 0)))], str[@as(usize, @intCast(@as(c_int, 1)))], str[@as(usize, @intCast(@as(c_int, 2)))], str[@as(usize, @intCast(@as(c_int, 3)))]);
}
pub const STBTT__CSCTX_INIT = @compileError("unable to translate C expr: unexpected token '{'"); // /home/ben/prog/ecksell/src/render/../include/stb_truetype.h:1909:9
pub inline fn STBTT_GPOS_TODO_assert(x: anytype) void {
    _ = &x;
    return;
}
pub inline fn STBTT__COMPARE(a: anytype, b: anytype) @TypeOf(a.*.y0 < b.*.y0) {
    _ = &a;
    _ = &b;
    return a.*.y0 < b.*.y0;
}
pub const STBTT__OVER_MASK = STBTT_MAX_OVERSAMPLE - @as(c_int, 1);
pub inline fn STBTT_min(a: anytype, b: anytype) @TypeOf(if (__helpers.cast(bool, a < b)) a else b) {
    _ = &a;
    _ = &b;
    return if (__helpers.cast(bool, a < b)) a else b;
}
pub inline fn STBTT_max(a: anytype, b: anytype) @TypeOf(if (__helpers.cast(bool, a < b)) b else a) {
    _ = &a;
    _ = &b;
    return if (__helpers.cast(bool, a < b)) b else a;
}
pub const timeval = struct_timeval;
pub const timespec = struct_timespec;
pub const __pthread_internal_list = struct___pthread_internal_list;
pub const __pthread_internal_slist = struct___pthread_internal_slist;
pub const __pthread_mutex_s = struct___pthread_mutex_s;
pub const __pthread_rwlock_arch_t = struct___pthread_rwlock_arch_t;
pub const __pthread_cond_s = struct___pthread_cond_s;
pub const random_data = struct_random_data;
pub const drand48_data = struct_drand48_data;
pub const __locale_struct = struct___locale_struct;
