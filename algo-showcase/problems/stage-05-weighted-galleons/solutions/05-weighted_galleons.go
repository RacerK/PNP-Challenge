// Stage 5 - The Weighted Galleons of the Star-Etched Dish, Go.
// Level 1: O(n^2) DP.
// Level 2: O(n log^2 n) Divide-and-Conquer NTT mod 998244353.
package main

import (
	"bufio"
	"fmt"
	"io"
	"os"
	"strconv"
	"strings"
)

const (
	MOD uint64 = 998244353
	G   uint64 = 3
)

func modPow(a, e uint64) uint64 {
	r := uint64(1)
	a %= MOD
	for e > 0 {
		if e&1 == 1 {
			r = r * a % MOD
		}
		a = a * a % MOD
		e >>= 1
	}
	return r
}

func ntt(a []uint64, invert bool) {
	n := len(a)
	for i, j := 1, 0; i < n; i++ {
		bit := n >> 1
		for ; j&bit != 0; bit >>= 1 {
			j ^= bit
		}
		j ^= bit
		if i < j {
			a[i], a[j] = a[j], a[i]
		}
	}
	for length := 2; length <= n; length <<= 1 {
		wlen := modPow(G, (MOD-1)/uint64(length))
		if invert {
			wlen = modPow(wlen, MOD-2)
		}
		half := length >> 1
		for i := 0; i < n; i += length {
			w := uint64(1)
			for k := 0; k < half; k++ {
				u := a[i+k]
				v := a[i+k+half] * w % MOD
				s := u + v
				if s >= MOD {
					s -= MOD
				}
				a[i+k] = s
				if u >= v {
					a[i+k+half] = u - v
				} else {
					a[i+k+half] = u + MOD - v
				}
				w = w * wlen % MOD
			}
		}
	}
	if invert {
		invN := modPow(uint64(n), MOD-2)
		for i := range a {
			a[i] = a[i] * invN % MOD
		}
	}
}

func polyMul(a, b []uint64) []uint64 {
	na, nb := len(a), len(b)
	need := na + nb - 1
	minAB := na
	if nb < minAB {
		minAB = nb
	}
	if minAB <= 32 {
		res := make([]uint64, need)
		for i, ai := range a {
			if ai == 0 {
				continue
			}
			for j, bj := range b {
				res[i+j] = (res[i+j] + ai*bj) % MOD
			}
		}
		return res
	}
	sz := 1
	for sz < need {
		sz <<= 1
	}
	fa := make([]uint64, sz)
	fb := make([]uint64, sz)
	copy(fa, a)
	copy(fb, b)
	ntt(fa, false)
	ntt(fb, false)
	for i := 0; i < sz; i++ {
		fa[i] = fa[i] * fb[i] % MOD
	}
	ntt(fa, true)
	return fa[:need]
}

func solveDP(probs []uint64, L, R int) uint64 {
	n := len(probs)
	dp := make([]uint64, n+1)
	dp[0] = 1
	for i, p := range probs {
		q := (MOD + 1 - p) % MOD
		for j := i + 1; j >= 1; j-- {
			dp[j] = (dp[j]*q + dp[j-1]*p) % MOD
		}
		dp[0] = dp[0] * q % MOD
	}
	if L < 0 {
		L = 0
	}
	if R > n {
		R = n
	}
	var ans uint64
	for k := L; k <= R; k++ {
		ans = (ans + dp[k]) % MOD
	}
	return ans
}

func solveDCNTT(probs []uint64, L, R int) uint64 {
	n := len(probs)
	if n == 0 {
		if L <= 0 && 0 <= R {
			return 1
		}
		return 0
	}
	polys := make([][]uint64, n)
	for i, p := range probs {
		polys[i] = []uint64{(MOD + 1 - p) % MOD, p}
	}
	for len(polys) > 1 {
		nxt := make([][]uint64, 0, (len(polys)+1)/2)
		for i := 0; i < len(polys); i += 2 {
			if i+1 < len(polys) {
				nxt = append(nxt, polyMul(polys[i], polys[i+1]))
			} else {
				nxt = append(nxt, polys[i])
			}
		}
		polys = nxt
	}
	F := polys[0]
	if L < 0 {
		L = 0
	}
	if R > n {
		R = n
	}
	var ans uint64
	for k := L; k <= R; k++ {
		ans = (ans + F[k]) % MOD
	}
	return ans
}

func main() {
	raw, _ := io.ReadAll(os.Stdin)
	tokens := strings.Fields(string(raw))
	out := bufio.NewWriter(os.Stdout)
	defer out.Flush()

	pos := 0
	for pos < len(tokens) {
		tag, _ := strconv.Atoi(tokens[pos])
		pos++
		var n, L, R int
		if tag == 1 {
			n, _ = strconv.Atoi(tokens[pos])
			pos++
			L, R = n/2+1, n
		} else {
			n, _ = strconv.Atoi(tokens[pos])
			L, _ = strconv.Atoi(tokens[pos+1])
			R, _ = strconv.Atoi(tokens[pos+2])
			pos += 3
		}
		probs := make([]uint64, n)
		for i := 0; i < n; i++ {
			uRaw, _ := strconv.ParseInt(tokens[pos], 10, 64)
			vRaw, _ := strconv.ParseInt(tokens[pos+1], 10, 64)
			pos += 2
			u := uint64(((uRaw % int64(MOD)) + int64(MOD)) % int64(MOD))
			v := uint64(((vRaw % int64(MOD)) + int64(MOD)) % int64(MOD))
			probs[i] = u * modPow(v, MOD-2) % MOD
		}
		if tag == 1 {
			fmt.Fprintln(out, solveDP(probs, L, R))
		} else {
			fmt.Fprintln(out, solveDCNTT(probs, L, R))
		}
	}
}
