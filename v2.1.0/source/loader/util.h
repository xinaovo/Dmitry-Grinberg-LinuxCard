/*
	(c) 2021 Dmitry Grinberg   https://dmitry.gr
	Non-commercial use only OR licensing@dmitry.gr
*/

#ifndef _UTIL_H_
#define _UTIL_H_

#include "printf.h"
#include "vfs.h"

bool copyWithProgress(void *dst, struct VfsFile *src, uint32_t len);
void zeroWithProgress(void *dst, uint32_t len);


#define fatal(...)		do { pr(__VA_ARGS__); while(1); } while (0)

#endif
