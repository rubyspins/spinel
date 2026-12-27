#ifndef SP_NEWLIB_SYS_UIO_H
#define SP_NEWLIB_SYS_UIO_H
#if __has_include_next(<sys/uio.h>)
#include_next <sys/uio.h>
#elif __has_include(<sys/_iovec.h>)
#include <sys/_iovec.h>   /* libnx: sys/socket.h takes it from here */
#else
#include <stddef.h>
struct iovec { void *iov_base; size_t iov_len; };
#endif
#endif
