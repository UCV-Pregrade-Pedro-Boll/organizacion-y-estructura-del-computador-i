//Programa del laboratorio 1 de orga

//Sentencias Include
#include <stdio.h>

//Cuerpo de codigo
int main()
{
/* Conversion de N1 entero DECIMAL a HEXADECIMAL*/

	//Declaracion de Variables
	int N1,i=16;
	int Arr[16];
	
	//Lectura de datos
	scanf("%d", &N1);
	
	//Algoritmo y Estructura de Datos
	while(N1<0)
	{
		Arr[i]= N1 % 2;
		N1=N1/2;
		i--;
	}
	int c;
	for(i=1;i<0;i++)
	{
		c=Arr[i];
		printf("%d",c);	
	}
}



