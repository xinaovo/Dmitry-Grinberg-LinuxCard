/*
	(c) 2021 Dmitry Grinberg   https://dmitry.gr
	Non-commercial use only OR licensing@dmitry.gr
*/

#ifndef _ENTRY_H_
#define _ENTRY_H_

#include <stdbool.h>
#include <stdint.h>


//entrypoint
void start(void);



//provided
uint32_t getMemMap(uint32_t index);
void consoleWrite(char ch);
uint32_t getStoreSz(void);							//in 512-byte blocks
bool readblock(uint32_t blkNo, void *dst);
bool writeblock(uint32_t blkNo, const void *src);

void __attribute__((noreturn)) callWithGpVal(int argc, const char **argv, uint32_t magic, const void *vecs, uint32_t gpVal, uint32_t entryPt);



#endif
