/*
 * syscalls.c
 *
 *  Created on: Dec 9, 2025
 *      Author: adrien (juste pour enlever les warning)
 */

#include "stm32f4xx_hal.h"
#include <sys/stat.h>
#include <errno.h>

int _close(int file) { return -1; }
int _fstat(int file, struct stat *st) { st->st_mode = S_IFCHR; return 0; }
int _isatty(int file) { return 1; }
int _lseek(int file, int ptr, int dir) { return 0; }
int _read(int file, char *ptr, int len) { errno = ENOSYS; return -1; }
int _kill(int pid, int sig) { errno = EINVAL; return -1; }
int _getpid(void) { return 1; }

int _write(int file, char *ptr, int len)
{
    // Si tu veux envoyer printf() vers UART, remplace ici.
    // Sinon, ignore simplement :
    return len;
}
