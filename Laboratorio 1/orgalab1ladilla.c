#include <stdio.h>
#include <ctype.h>
#include <stdlib.h>
#include <math.h>
#define TAM_LINEA 256 // Longitud máxima de una línea de entrada y de salida
int  main() { // Comienzo de programa
      char linea_entrada[TAM_LINEA];
      char linea_salida[TAM_LINEA];
      char *primer_caracter_linea_entrada;
      /* Declara apuntadores a los archivos de entrada de datos y salida de resultados */
      FILE *archivo_entrada;
      FILE *archivo_salida;
      /* Apertura del archivo de entrada */
      archivo_entrada = fopen("./entrada.txt", "r");//Leyendo desde un archivo de entrada
      if(archivo_entrada == NULL) {
            printf("No se pudo abrir el archivo de entrada\n");
            exit(1);
      }
      /* Apertura del archivo de salida */
      archivo_salida = fopen("./salida.txt", "w"); // Escribiendo a un archivo de salida
      if(archivo_salida == NULL) {
            printf("No se pudo crear el archivo de salida\n");
            exit(1);
      }
      for(;;) {    // Loop infinito
            /* Se lee una linea de entrada hasta fin de archivo o carácter numérico 0*/
            if(feof(archivo_entrada)) return 0; //Chequeo fin de archivo antes de comenzar,
                                                // puede estar vacio!
            fgets(linea_entrada, TAM_LINEA, archivo_entrada);//Se lee una línea de datos
                                                             // de entrada.
            primer_caracter_linea_entrada = linea_entrada;   // Se toma de la línea de
                                                             //entrada el 1er elemento
            if(*primer_caracter_linea_entrada != '0') { // Chequeo de marca de fin de
                                                        //datos de entrada
                  int espa=0; 
				  for (int i = 0; linea_entrada[i] !='\0' ; i++)
					  if (linea_entrada[i]==32)
						espa++;
				  if (espa==3) // es el caso con los binarios
				  {
					int j=0;
					char bin1[8];
					for (j=j;linea_entrada[j]!=32;j++) // separo el primer binario
						bin1[j]=linea_entrada[j];
					j++;
					int cont=0;
					char bin2[9];
					for (j=j;linea_entrada[j]!=32;j++) // saco el segundo binario
					{
						bin2[cont]=linea_entrada[j];
						cont++;	
					}
					j++;
					cont=0;
					if ((linea_entrada[j]=='N' || linea_entrada[j]=='n') && (linea_entrada[j+2]=='<' && linea_entrada[j+3]=='<' )){
						printf("NOT ");
						printf("%s %s\n",bin1,bin2);
						}
					else if ((linea_entrada[j]=='O' || linea_entrada[j]=='o') && (linea_entrada[j+2]=='<' && linea_entrada[j+3]=='<' )){
						printf("OR ");
						printf("%s %s\n",bin1,bin2);
						}
				  }
				  else 
				  {
						int n1=0,i=0;
						for (i=0;linea_entrada[i]!=32;i++){}
						i++;
						if ((linea_entrada[i]=='1' && linea_entrada[i+1]=='0' && linea_entrada[i+3]=='8'))
						{
							n1=atoi(linea_entrada);
							printf("trans forman el numero a octal con n1\n");
						}
						else if ((linea_entrada[i]=='2' && linea_entrada[i+2]=='6' && linea_entrada[i+3]=='4'))
						{
							int coma=0,tico=0;
							float numbin=0.0;
							for (int g=0; g<i; g++){
								if (linea_entrada[g]=='.'){
									coma=g;
									tico=1;}};
							if (tico==1)
							{
									int conta=0;
									for (int e=coma-1;e>=0;e--,conta++)
										if (linea_entrada[e]=='1')
											numbin=numbin+pow(2,conta);
									conta=1;
									for (int e=coma+1;e<i;e++,conta++)
										if (linea_entrada[e]=='1')
											numbin=numbin+pow(2,(conta*-1));
								printf("%f",numbin);
							}
							else
							{
									int conta=0;
									for (int e=i-1;e>=0;e--,conta++)
										if (linea_entrada[e]=='1')
											numbin=numbin+pow(2,conta);
									printf("%f",numbin);
							}
								
							printf(" el IEEE\n");
						}
						else {
							printf("ERROR");
							}	
							
				  }
			scanf("%d",&espa);		
            }
            fputs(linea_entrada, archivo_salida); // Se escribe en la salida los result.
      } // fin for
      /* Cerrando los archivos de entrada y salida */
      fclose(archivo_entrada);
      fclose(archivo_salida);
} // fin programa
