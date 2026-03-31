#!/bin/bash

#loader
SZ=$(stat -c%s "loader/loader.bin")
echo size is $SZ

if [ "$SZ" -ge "8192" ]; then
	echo "too big at $SZ bytes"
	exit -1;
else

	dd if=loader/loader.bin of=disk bs=8192 count=1 conv=notrunc 2>/dev/null
	echo "$SZ bytes integrated"
fi

sync
echo done
