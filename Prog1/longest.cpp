#include <iostream>
#include <fstream>
#include <algorithm>
#include <vector>
using namespace std;
int a[500000];

bool compare(const pair<int, int>& a, const pair<int, int>& b) {

    if (a.first == b.first)
        return a.second < b.second;

    return a.first < b.first;
}

/*
function that performs binary search in the sorted vector in order to find
the index left of which all prefixsums are less than or equal to some value
*/
int findInd(vector<pair<int, int> >& preSum, int n,int val) {


    int l = 0;
    int r = n - 1;
    int mid;
    int index = -1;

    while (l <= r) {
        mid = (l + r) / 2;
        if (preSum[mid].first == val) {
            index = mid;
            return index;
        }
        if (preSum[mid].first < val)  {
          l = mid + 1;
        }
        else
            r = mid - 1;
    }

    return index;
}

int Longest(int arr[], int n, int x){
    int i;
/* abs(Σ (arr[i..j]) / hospitals*l ) ≥ 1
==> abs(Σ (arr[i..j]) / l)  ≥ hospitals
we want sum<=0 so abs(sum) = -sum
==> -(Σ (arr[i..j]) / l) – hospitals ≥ 0
we multiply the data of arr with -1 and we get the arr1
==> (Σ (arr1[i..j]) – hospitals*l) / l ≥ 0
we then substruct from each element of arr1 the number hospitals and we get arr2
==> Σ (arr2[i..j]) / l ≥ 0
==> Σ (arr2[i..j]) ≥ 0
*/
    for (i = 0; i < n; i++)
        arr[i] = -arr[i];
    for (i = 0; i < n; i++)
        arr[i] -= x;


    int maxlength = 0;

    // Vector to store pair of prefix sum
    // and corresponding index value.
    vector<pair<int, int> > prefixSum;

    int sum = 0;

    // To store minimum index of array in range
    // 0..i of preSum vector.
    int minInd[n];

    // compute prefix sums
    for (i = 0; i < n; i++) {
        sum = sum + arr[i];
        prefixSum.push_back({ sum, i });
    }

    sort(prefixSum.begin(), prefixSum.end(), compare);

    // fix minInd array.
    minInd[0] = prefixSum[0].second;

    for (i = 1; i < n; i++) {
        minInd[i] = min(minInd[i - 1], prefixSum[i].second);
    }

    sum = 0;
    for (i = 0; i < n; i++) {
        sum = sum + arr[i];
        if (sum >= 0)
            maxlength = i + 1;

        // if sum<0 we need to search for a minimum length subarray that has
        // Sum = x at most equal with sum, then sum -(x) will be >=0 for sure
        // and the remaining subarray is the result
        else {
            int idx = findInd(prefixSum, n, sum);
            if (idx != -1 && minInd[idx] < i)
                maxlength = max(maxlength, i - minInd[idx]);
        }
    }

    return maxlength;
}



int main (int argc, char **argv) {
    int days,hospitals,longest;
    int idx = -2;
    ifstream inputfile;
    inputfile.open(argv[1]);
    while(!inputfile.eof()){
        if (idx==-2) {
            inputfile >> days;
        }
        else if (idx==-1){
            inputfile >> hospitals;
        }
        else {
        inputfile >> a[idx];
        }
        idx++;
    }
    inputfile.close();
    longest = Longest(a,days,hospitals);
    cout << longest << endl;
}
