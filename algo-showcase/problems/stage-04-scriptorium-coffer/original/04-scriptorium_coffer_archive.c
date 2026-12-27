#include <stdio.h>
int t[105][3];
int n = 30, l = 3, r = 4, s;
int t0, t1, t2;

int cal_mod(int lc, int rc, int mod){
	while((lc % 3) != mod) lc++;
	while((rc % 3) != mod) rc--;
	return (rc - lc) / 3 + 1;	
}

void fc1(int x){
	int ts = r - l + 1;
	s = 1;
	if(r != l + 1){
		for(int i = 1; i < x; i++) s *= ts;
		if(ts % 3 == 0) s = s * t0;
		else if(ts % 3 == 1) s = (s / 3 + 1) * t0 + (s / 3) * (t1 + t2);
		else s = s / 3 * t0 + (s / 3 + 1) * (t1 + t2);
	}
	else{
		for(int i = 1; i < x; i++) s <<= 1;
		ts = r + l;
		s = s / 3 * t0 + (s / 3 + 1) * (t1 + t2);
		if((ts % 3 == 0) && (x & 1)) s -= 2;
		else if(ts % 3){
			if(x % 3 == 0) s -= 1;
			if(x % 6 == 0) s += 2;
		}
	}
}

void fc2(int x){
	for(int i = 2; i <= x; i++){
		t[i][0] = t[i - 1][0] * t[1][0] + t[i - 1][1] * t[1][2] + t[i - 1][2] * t[1][1];
		t[i][1] = t[i - 1][0] * t[1][1] + t[i - 1][1] * t[1][0] + t[i - 1][2] * t[1][2];
		t[i][2] = t[i - 1][0] * t[1][2] + t[i - 1][1] * t[1][1] + t[i - 1][2] * t[1][0];
	}	
	s = t[x][0];	
}

void deal_n(int x){
	if(x == 1) s = t0;
	else{
		fc1(x);
		//printf("%d :%d ", x, s);
		fc2(x);
		//printf("%d\n", s);
	}	
} 

int main(){
	t0 = t[1][0] = cal_mod(l, r, 0);
	t1 = t[1][1] = cal_mod(l, r, 1);
	t2 = t[1][2] = cal_mod(l, r, 2);
	for(int i = 1; i <= 29; i++) deal_n(i);
	return 0;
}