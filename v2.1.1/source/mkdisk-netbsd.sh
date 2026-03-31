#!/bin/bash

#loader
SZ=$(stat -c%s "loader/loader.bin")
echo size is $SZ

if [ "$SZ" -ge "8192" ]; then
	echo "too big at $SZ bytes"
	exit -1;
else

	dd if=loader/loader.bin of=disk bs=64 count=1 conv=notrunc 2>/dev/null
	dd if=loader/loader.bin of=disk bs=512 skip=1 seek=1 conv=notrunc 2>/dev/null
	echo "$SZ bytes integrated"
fi

sync
echo done
