# BSD make(1) Makefile: build a *Linux* shared object for LD_PRELOAD
# into Linux binaries run under the Linuxulator.
#
#   make            build noreuseport.so
#   make install    install to ${PREFIX}/lib/linux
#   make clean
#
# Usage: LD_PRELOAD=/usr/local/lib/linux/noreuseport.so rustdesk

LIB=		noreuseport.so
SRCS=		noreuseport.c
OBJS=		${SRCS:.c=.o}

LINUX_ROOT?=	/compat/linux
TARGET?=	x86_64-linux-gnu
PREFIX?=	/usr/local
LIBDIR?=	${PREFIX}/lib/linux

# FreeBSD's base clang ships without stddef.h & co in its resource dir,
# so use the GCC builtin headers from the Linux sysroot.
GCC_INC!=	ls -d ${LINUX_ROOT}/usr/lib/gcc/*-linux/*/include 2>/dev/null | tail -1

CC=		clang
CFLAGS=		--target=${TARGET} --sysroot=${LINUX_ROOT} \
		-isystem ${GCC_INC} -O2 -fPIC -Wall -Wextra
# No crt files or -ldl at link time: dlsym() is resolved at load time
# from the glibc already mapped into the target process.
LDFLAGS+=	--target=${TARGET} -fuse-ld=lld -shared -nostdlib \
		-Wl,-soname,${LIB} -Wl,--allow-shlib-undefined

.PHONY: all install clean

all: ${LIB}

${LIB}: ${OBJS}
	${CC} ${LDFLAGS} -o ${.TARGET} ${OBJS}

.c.o:
	${CC} ${CFLAGS} -c ${.IMPSRC} -o ${.TARGET}

install: ${LIB}
	install -d ${DESTDIR}${LIBDIR}
	install -m 0755 ${LIB} ${DESTDIR}${LIBDIR}/${LIB}

clean:
	rm -f ${LIB} ${OBJS}
