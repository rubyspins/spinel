/* spinel --int64: a 64-bit Integer on a 32-bit target (docs/int-overflow.md). Force-included (-include) before
   everything else in the runtime and in the program's C, so sp_int, which is intptr_t, and what the runtime
   derives from its width are 64 bits. Pointers stay 32 bits: sizeof(void *) is still 4, and a pointer kept in
   an sp_int widens and narrows back without loss. The system headers that declare functions of intptr_t come
   first, since those keep the width the C library was built with. */
#ifndef SP_INT64_H
#define SP_INT64_H
#include <stdint.h>
#include <inttypes.h>
#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <pthread.h>
#include <signal.h>
#define SP_INT64 1
#define intptr_t int64_t
#define uintptr_t uint64_t
#undef INTPTR_MAX
#undef INTPTR_MIN
#undef UINTPTR_MAX
#define INTPTR_MAX INT64_MAX
#define INTPTR_MIN INT64_MIN
#define UINTPTR_MAX UINT64_MAX
#undef PRIdPTR
#undef PRIuPTR
#undef PRIxPTR
#undef PRIiPTR
#undef PRIoPTR
#undef PRIXPTR
#define PRIdPTR PRId64
#define PRIiPTR PRIi64
#define PRIuPTR PRIu64
#define PRIxPTR PRIx64
#define PRIoPTR PRIo64
#define PRIXPTR PRIX64
#endif
