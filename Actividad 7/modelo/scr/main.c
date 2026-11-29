#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>     // para rand

#include "alu.h"        

#define NUM_VECTORES 1000
#define ARCHIVO_SALIDA "vectores_prueba.txt"            // Porque se llama de salida??



/*
Crea un numero binario de 32 bits que tendra en nbits a la izq ceros y a la derecha unos

*/
#define MASCARA_NBITS_U32(nbits) \
    (((uint32_t)1 << (uint32_t)(nbits)) - (uint32_t)1)




int rand_15bit(void) { return rand() & MASCARA_NBITS_U32(15); }  
    
    
// Parece que en c solo se genera 15 bits aleatorios por lo tanto hay q generarlos en pares    

uint32_t rand_32bit(void) {
    const uint32_t a = rand_15bit();  // bits 0 a 14
    const uint32_t b = rand_15bit();  // bits 15 a 29
    const uint32_t c = rand_15bit();  // bits 30 a 31
    return a | (b << 15U) | (c << 30U);
}

uint8_t rand_8bit (void){       // Para sel_fn

    return((uint8_t)((uint32_t)rand() & MASCARA_NBITS_U32(4)));
}


int main(void) {

FILE *archivo;                              //Puntero para usar el archivo
archivo = fopen(ARCHIVO_SALIDA, "wt");      //Abre un archivo para escribir y si no lo está lo crea


if (archivo == NULL) {
        perror("No se pudo abrir el archivo");
        return EXIT_FAILURE;
    }

uint32_t a = 0, b = 0, y = 0; 
uint8_t sel_fn =0;
bool z = true;


for (uint32_t i = 0; i < NUM_VECTORES; i++)
    {

a = rand_32bit();
b = rand_32bit();
sel_fn = rand_8bit();


Alu_calcular(a, b, sel_fn, &y, &z);

fprintf(archivo, "%08" PRIx32 " %08" PRIx32 " %01x %08" PRIx32 " %d\n", a, b, (unsigned int)sel_fn, y, z ? 1 : 0);

    }
    
if (fclose(archivo) != 0) {
        perror("Error para cerrar");
        return EXIT_FAILURE;
    }

return EXIT_SUCCESS;
}
