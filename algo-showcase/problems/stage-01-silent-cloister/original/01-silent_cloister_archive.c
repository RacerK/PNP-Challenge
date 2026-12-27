#include <stdio.h>
#include <stdlib.h>

static int n, M = 1, T, k;
typedef struct node{
	int left, right, len, od;
}node;
node t[5050];
int res[1005];

void build_tree(int index, int num, int l, int r){
	if(index >= M) return;
	t[index].len = num;
	t[index].left = l;
	t[index].right = r;
	if(num == 1 || num == 0) return;
	
	build_tree(index << 1, num >> 1, ((l + r) >> 1) + 1, r);
	build_tree((index << 1) + 1, (num - 1) >> 1, l, ((l + r) >> 1) - 1);
}

void predeal_1(int index){
	if(index >= M) return;
	if(t[index].len == 1){
		//t[index].od = T--;
		res[t[index].left] = T--;
		return;
	}
	predeal_1(index << 1);
	predeal_1((index << 1) + 1);
}

void deal_k(int left, int right, int x){
	for(int i = left; i <= right; i++){
		if(t[i].len == x){
			//t[i].od = T--;
			res[(t[i].left + t[i].right) >> 1] = T--;
		}
	}	
}

int main(){
	scanf("%d", &n);
	//n = 1000;
	while(M <= n) M <<= 1, k++;
	T = n;
	build_tree(1, n, 1, n);
	predeal_1(1);
	//for(int i = 1; i <= n; i++) printf("%d ", res[i]);	
	//printf("\n");
	if(!k) res[1] = 1;
	else if(k == 1){
		res[1] = 1;
	}
	else{
		k--;
		int left = 1 << (k - 1), right = (1 << k) - 1;
		int min = t[right].len, max = t[left].len;
/*
		if(min == 1 && max == 2) deal_k(left, right, max);
		else if(min == 2 && max == 2) deal_k(left, right, min);
		else if(min == 2 && max == 3){
			deal_k(left, right, min);
			deal_k(left, right, max);
		}
*/
		if(min != 1 && min != max) deal_k(left, right, min);
		deal_k(left, right, max);
		k--;
		while(k){
			int left = 1 << (k - 1), right = (1 << k) - 1;
			int min = t[right].len, max = t[left].len;
			if(max == min) deal_k(left, right, min);
			else{
				deal_k(left, right, min);
				deal_k(left, right, max);
			}
			k--;
		}
		//for(int i = 1; i < M; i++) printf("%d:%d %d\n", i, t[i].len, t[i].od);
	}
	for(int i = 1; i <= n; i++) printf("%d ", res[i]);	
	return 0;
}
/*
          1
       2
	      0
	4
	      0
	   1 
	      0
   _ _ _ _
   3 1 2 4
   
   
   
          1
      3 
          1 
   
   7 
   
          1
      3
          1
*/