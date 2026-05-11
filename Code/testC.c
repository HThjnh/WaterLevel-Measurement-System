#include <REGX51.H>

#define CS P3_0
#define RD P3_1
#define WR P3_2
#define INTR P3_3
#define DATA P1
#define LED P2

int kq;

unsigned char ADC_Read();

void delay(unsigned int ms)
{
	unsigned int i, j;
	for (i = 0; i < ms; i++)
		for (j = 0; j < 123; j++);
}

void main()
{
	unsigned char value;
	while (1)
	{
		value = ADC_Read();
		value = value / 0.512;
		LED = value;
	}
}

unsigned char ADC_Read()
{
	unsigned char ketqua;
	
	CS = 0;
	WR = 0;
	WR = 1;
	while (INTR);
	
	RD = 0;
	ketqua = DATA;
	RD = 1;
	
	return ketqua;
}