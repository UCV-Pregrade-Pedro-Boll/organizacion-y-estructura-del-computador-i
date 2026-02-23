#include <stdio.h>
int main()
{
	int N1,con=0,i,num,x;	
	scanf("%d", &N1);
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
	/*for(i=0;i<con;i++)
	{
		printf("%c", cad[i]);
	}*/	
	return 0;
}



