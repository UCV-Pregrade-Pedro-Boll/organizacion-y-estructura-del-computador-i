#include <stdio.h>

int main()
{
	int numero,contador=0,i=1,resto,j;
	scanf("%d",&numero);
	do
	{
		resto=numero%i;
		if(resto==0)
		{
			contador++;
		}
		i++;
	}while(i<=numero);
	if(contador==2)
	{
		printf("%d es primo\n",numero);
	}
	else
	{
		printf("%d no es primo\n",numero);
		for(j=1;j<=numero;j++)
		{
			if(numero%j==0 && contador>2)
			{
				printf("%d\n",j);
			}
		}
	}
	return 0;
}
