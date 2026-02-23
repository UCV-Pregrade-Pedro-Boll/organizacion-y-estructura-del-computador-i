/*	Jueves 11-1 
	Profesor Teoria: Esther Rosario
	Preparador Lab: Jose Herrera
	Integrante: Pedro Luis Boll Lugo CI: 20173376
	
	Descripcion: 
	Programa que de un archivo de entrada realizara: 
	-Dado un numero entero en BASE DECIMAL convertirlo en 
	BASE HEXADECIMAL; 
	-Dado dos numeros enteros binarios A y B en CA2 16
	bits aplicar las operaciones logicas XOR,NOT y la operacion 
	aritmeticas RESTA; 
	-Dado un numero en formato estandar IEEE 754 en BASE BINARIA de 
	PRECISION DOBLE, convertirlo a BASE REAL (10). 
	
	Todos los resultados deberan mostrarse en el mismo archivo de salida 
*/


/* Archivos include */
#include <stdio.h>
#include <ctype.h>
#include <math.h>
#define TAM_LINEA 256 // Longitud máxima de una línea de entrada y de salida

void req1(char Arr[]) // accion que dado un numero entero decimal lo pasa a hexadecimal
{
	long int N1,con=0,i,num,x;	
	N1 = atoi(Arr);
	num = N1;
	while(num>0)
	{
		num = num / 16;
		con++;
	}
	char cad[con];
	i=con-1;
	while(N1>0)
	{	
		x=N1%16;
		switch(x)
		{
			case 0: cad[i] = '0'; break;
			case 1: cad[i] = '1'; break;
			case 2: cad[i] = '2'; break;
			case 3: cad[i] = '3'; break;
			case 4: cad[i] = '4'; break;
			case 5: cad[i] = '5'; break;
			case 6: cad[i] = '6'; break;
			case 7: cad[i] = '7'; break;
			case 8: cad[i] = '8'; break;
			case 9: cad[i] = '9'; break;
			case 10: cad[i] = 'A'; break;
			case 11: cad[i] = 'B'; break;
			case 12: cad[i] = 'C'; break;
			case 13: cad[i] = 'D'; break;
			case 14: cad[i] = 'E'; break;
			case 15: cad[i] = 'F'; break;
		}
		N1 = N1 / 16;
		i--;	
	}
	for(i=0;i<con;i++)
	{
		printf("%c", cad[i]);
	}
}

void req3(char Arr[])	// accion que dado un numero binario en formato IEEE-754 y lo convierte en real
{	
	int N2[64];
	int i, num=1, expo=0, c,j=-1;
	float mant=0,e,res;
	for(i=0;i<64;i++)		// Obtengo el numero binario para trabajar
	{
		if(Arr[i]=='0')
		{
			N2[i]=0;		
		}
		else
		{
			N2[i]=1;
		}
	}
	if(N2[0] == 1)		//	Verifico que signo tendra el numero
	{
		num = -(num);
	}
	for(i=11;i>0;i--) // calculo el exponente de manera polinomica
	{
		c=pow(2,(11-i));
		expo=expo+N2[i] * c;
	}
	expo = expo - 1023;	//	Calculamos la potencia
	for(i=12;i<64;i++) // Calculo el mantisa de manera polinomica
	{
		e=pow(2,j);
		mant=mant+N2[i]* e;
		j--;
	}
	mant++; // Sumo el bit implicito
	res=num*pow(2,expo)*mant;	// Obtengo el resultado final de cual es el numero
	printf("\n%f\n",res);
}

int req2(char entrada[])
{
	char log;
	int A[16], B[16], Rlog[16], Rres[16], Raux[16];
	int i,cont=0;
	for(i=0;i<16;i++)			// Inicializo los arreglos de numeros
	{
		A[i]=0;
		B[i]=0;
	}
	for(i=0;i<16;i++)			// Ciclo para obtener el numero A
	{
		if(entrada[i]=='1')
		{
			A[i]=1;
		}
		else if(entrada[i]=='0')
		{
			A[i]=0;
		}
	}
	for(i=0;i<16;i++)			// Ciclo para obtener el numero B
	{
		if(entrada[i+17]=='1')
		{
			B[i]=1;
		}
		else if(entrada[i+17]=='0')
		{
			B[i]=0;
		}
	}
	log=entrada[35];
	if(log=='x')
	{
		for(i=0;i<16;i++)			//	Operacion Binaria de XOR
		{
			Rlog[i]= A[i] ^ B[i];
		}
	}
	else
	{
		for(i=0;i<16;i++)			//	Operacion Binaria de NOT
		{
			Rlog[i]=-(A[i]);
			Raux[i]=-(B[i]);
		}
	}
	for(i=15;i>-1;i--)			//	Operacion Binaria Resta
	{
		if(cont==0)
		{
			if(A[i]==1)			
			{			
				if(B[i]==1)				// Caso 1+1
				{
					Rres[i]=0;
					cont++;				// Acarreo 1
					printf("\npase por %d ves en el caso 1+1 y acarreo",i);
				}		
				else                   	// Caso 1+0
				{
					Rres[i]=1;
					printf("\npase por %d ves en el caso 1+0",i);
				}
			}
			else						
			{
				if(B[i]==1)				//	Caso 0+1
				{
					Rres[i]=1;
					printf("\npase por %d ves en el caso 1+0",i);
				}
				else                  	//	Caso 0+0
				{
					Rres[i]=0;
					printf("\npase por %d ves en el caso 0+0",i);
				}
			}
		}
		else            	//	Caso del acarreo
		{
			if(A[i]==1)			
			{			
				if(B[i]==1)				// Caso 1+1+1
				{						//	Sumo Acarreo
					Rres[i]=1;
					printf("\npase por %d ves en el caso 1+1+1",i);
				}		
				else                   	// Caso 1+0+1
				{
					Rres[i]=0;
					printf("\npase por %d ves en el caso 1+0+1",i);
				}
			}
			else						
			{
				if(B[i]==1)				//	Caso 0+1+1
				{
					Rres[i]=0;
					printf("\npase por %d ves en el caso 0+1+1",i);
				}
				else                  	//	Caso 0+0+1
				{
					Rres[i]=1;
					cont--;				//	No poseo mas acarreo
					printf("\npase por %d ves en el caso 0+0+1",i);
				}
			}
		}
	}

int main() 
{ // Comienzo de programa
	char linea_entrada[TAM_LINEA];
	char linea_salida[TAM_LINEA];
	char *primer_caracter_linea_entrada;
	
	/* Declara apuntadores a los archivos de entrada de datos y salida de resultados */
	FILE *archivo_entrada;
	FILE *archivo_salida;

	/* Apertura del archivo de entrada */
	archivo_entrada = fopen("./entrada.txt", "r");//Leyendo desde un archivo de entrada
	if(archivo_entrada == NULL) 
	{
		printf("No se pudo abrir el archivo de entrada\n");
		exit(1);
	}
	/* Apertura del archivo de salida */
	archivo_salida = fopen("./salida.txt", "w"); // Escribiendo a un archivo de salida
	if(archivo_salida == NULL) 
	{
		printf("No se pudo crear el archivo de salida\n");
		exit(1);
	}
	for(;;) 
	{// Loop infinito
		/* Se lee una linea de entrada hasta fin de archivo o carácter numérico 0*/
		if(feof(archivo_entrada)) return 0; //Chequeo fin de archivo antes de comenzar,
											// puede estar vacio!
		fgets(linea_entrada, TAM_LINEA, archivo_entrada);//Se lee una línea de datos
														// de entrada.
		primer_caracter_linea_entrada = linea_entrada;	// Se toma de la línea de
														//entrada el 1er elemento
		if(*primer_caracter_linea_entrada != '0') 
		{ // Chequeo de marca de fin de datos de entrada
		
		req1(linea_entrada);
		req2(linea_entrada);
		req3(linea_entrada);
		
		}
		fputs(linea_entrada, archivo_salida); // Se escribe en la salida los result.
	} // fin for

/* Cerrando los archivos de entrada y salida */
fclose(archivo_entrada);
fclose(archivo_salida);
} // fin programa
