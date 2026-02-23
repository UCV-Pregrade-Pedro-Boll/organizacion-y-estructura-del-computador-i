#include <stdio.h>
#include <math.h>
int main()
{
	char Arr[256];
	int N2[64];
	int i, num=1, expo=0, c,j=-1;
	float mant=0,e,res;
	gets(Arr);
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

