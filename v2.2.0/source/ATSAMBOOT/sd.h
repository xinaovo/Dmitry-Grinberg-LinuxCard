#ifndef _SD_H_
#define _SD_H_


bool sdCardInit(void);

bool sdSecRead(uint32_t sec, uint8_t *dst);

#endif
