/*
	(c) 2021 Dmitry Grinberg   https://dmitry.gr
	Non-commercial use only OR licensing@dmitry.gr
*/

#ifndef _PARTITIONS_H_
#define _PARTITIONS_H_

#include <stdbool.h>
#include <stdint.h>

typedef bool (*PartMgrDiskBlockRead)(void *userData, void *dst, uint32_t sector);


bool partMgrFindBootPartition(PartMgrDiskBlockRead readF, void *readD, void *buf512, uint32_t *startSecP, uint32_t *numSecP);





#endif
