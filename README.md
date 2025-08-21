This demo file demonstrate a possible bug in mingw-g++

The function foo2 pass arguments or type __m256d to bar2 using the stack using movapd.
However the stack pointer is guaranteed to be only 16 byte aligned, which causes a misaligned write and a segfault.


