#include <immintrin.h>

#define NOINLINE __attribute__((noinline))

NOINLINE double bar2(__m256d a, __m256d b)
{
    auto x = _mm256_mul_pd(a, b);
    return _mm256_cvtsd_f64(x);
}

NOINLINE double foo2(double a, double b)
{
    auto aa = _mm256_set1_pd(a + b);
    auto bb = _mm256_set1_pd(a - b);
    // here the compiler saves aa and bb on the stack
    // using a movapd instruction, but the stack pointer is not
    // aligned on a 32 byte boundary
    return bar2(aa, bb);
}

NOINLINE double caller1(double a, double b)
{
    a = a + 1;
    return foo2(a, b);
}


int main()
{
    double a = caller1(5.0, 4.0);
    return (int) a;
}
