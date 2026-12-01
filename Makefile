LIB=            noreuseport.so
SRCS=           noreuseport.c

TARGET?=        x86_64-linux-gnu

all: 
	${CC} ${CFLAGS} -shared -fPIC -o ${LIB} ${SRCS} 

clean:
	rm -f ${LIB}
