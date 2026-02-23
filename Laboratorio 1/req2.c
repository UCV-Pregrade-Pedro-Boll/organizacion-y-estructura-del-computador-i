#include <stdio.h>
int main()
{
	char entrada[256];
	char log;
	int A[16], B[16], Rlog[16], Rres[16], Raux[16];
	int i,cont=0;
	gets(entrada);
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
	
	/*printf("\n");
	for(i=0;i<16;i++)
	{
		printf("%d",A[i]);
	}
	printf("\n");
	for(i=0;i<16;i++)
	{
		printf("%d",B[i]);
	}
	printf("\n");
	for(i=0;i<16;i++)
	{
		printf("%d",Rres[i]);
	}
	printf("\n");*/
	
	return 0;
}


