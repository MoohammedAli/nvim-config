#include <iostream>
#include <vector>
#include <string>
#include <algorithm>
#include <map>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <queue>
#include <stack>
#include <cmath>
#include <climits>
#include <numeric>
#define ll long long
#define ln "\n"
#define all(x) begin(x), end(x)
using namespace std;
static constexpr int MOD = 1e9 + 7;

void takeIn(string s) {
  ios::sync_with_stdio(false); cin.tie(NULL);
  if (!s.empty()) {
    freopen((s + ".in").c_str(), "r", stdin);
    freopen((s + ".out").c_str(), "w", stdout);
  }
}

void solve() {

}

int main() {
  takeIn("");
  int t = 1;
  // cin >> t;
  while (t--) solve();
  return 0;
}
