//o algorithmos mas vasistike se afton https://www.geeksforgeeks.org/largest-subarray-having-sum-greater-than-k/

#include <iostream>
#include <fstream>
#include <vector>
using namespace std;
int result;
int main(int argc, char *argv[]){
	int N,M;
	vector<vector<char>> a;
	int idx = -2;
	ifstream inputfile;
	inputfile.open(argv[1]);
	while(!inputfile.eof()){
		if (idx==-2) {
			inputfile >> N;
		}
		else if (idx==-1){
			inputfile >> M;
		}
		else {
			for(int i = 0; i<N;i++){
				char x;
				vector<char> temp;
				for(int j=0; j<M;j++){
					inputfile >> x;
					temp.push_back(x);
				}
			   a.push_back(temp);
			}
		}
		idx++;
	}
	inputfile.close();

	int size = N*M;
	int xcordinates[size];
	int ycordinates[size];
	int ptr;
	ptr = -1;
	//elegxos prwtis kai teleftaias grammis
	for(int i = 0; i<M;i++) {
		if(a[0][i]=='U') {
			ptr++;
			xcordinates[ptr]=0;
			ycordinates[ptr]=i;
		}
		if(a[N-1][i]=='D'){
			ptr++;
			xcordinates[ptr]=N-1;
			ycordinates[ptr]=i;
		}
	}
	//elegxos prwtis kai teleftaias stilis 
	for(int j = 0; j<N;j++) {
		if(a[j][0]=='L'){
			ptr++;
			xcordinates[ptr]=j;
			ycordinates[ptr]=0;
		}
		if(a[j][M-1]=='R'){
			ptr++;
			xcordinates[ptr]=j;
			ycordinates[ptr]=M-1;
		}
	}

	int good_rooms = ptr+1;

	int line;
	int column;
	while(ptr>-1){
		line = xcordinates[ptr];
		column = ycordinates[ptr];
		ptr--;
		//koitaw deksia mou ti leei to keli
		if(column<=M-2 && a[line][column+1]=='L'){
			ptr++;
			good_rooms++;
			//antikatastasi dwmatiou sta coordinates
			xcordinates[ptr]=line;
			ycordinates[ptr] = column+1;
		}
		//koitaw aristera mou ti leei to keli
		if(column>=1 && a[line][column-1]=='R'){
			ptr++;
			good_rooms++;
			//i grammi menei idia
			xcordinates[ptr]=line;
			ycordinates[ptr] = column-1;
		}
		//koitaw panw mou ti leei to keli
		if(line>=1 && a[line-1][column]=='D'){
			ptr++;
			good_rooms++;
			ycordinates[ptr]=column;
			xcordinates[ptr] = line-1;
		}
		//koitaw katw mou ti leei to keli
		if(line<=N-2 && a[line+1][column]=='U'){
			ptr++;
			good_rooms++;
			//i stili menei idia
			ycordinates[ptr]=column;
			xcordinates[ptr] = line+1;
		}
	}

	result = size-good_rooms;
	cout<<result<<endl;

}
