// Stage 3 - Weights of the Tidal Astrolabe Scroll, Go.
// Binomial moment decomposition + lean Fenwick trees (BITs) in O((k + 1) n log n).
package main

import (
	"bufio"
	"fmt"
	"io"
	"math/big"
	"os"
	"sort"
	"strconv"
	"strings"
)

func normMod(x, mod int64) int64 {
	r := x % mod
	if r < 0 {
		r += mod
	}
	return r
}

type bitMod struct {
	n    int
	mod  int64
	tree []int64
}

func newBitMod(n int, mod int64) *bitMod {
	return &bitMod{n: n, mod: mod, tree: make([]int64, n+1)}
}

func (b *bitMod) add(i int, delta int64) {
	d := normMod(delta, b.mod)
	for ; i <= b.n; i += i & -i {
		b.tree[i] += d
		if b.tree[i] >= b.mod {
			b.tree[i] -= b.mod
		}
	}
}

func (b *bitMod) prefix(i int) int64 {
	var s int64
	for ; i > 0; i -= i & -i {
		s += b.tree[i]
		if s >= b.mod {
			s -= b.mod
		}
	}
	return s
}

func solveMod(a []int64, k int, mod int64) []string {
	n := len(a)
	P := make([][]int64, k+1)
	Q := make([][]int64, k+1)
	for r := 0; r <= k; r++ {
		P[r] = make([]int64, n+1)
		Q[r] = make([]int64, n+2)
	}
	for u := 1; u <= n; u++ {
		pw := int64(1)
		for r := 0; r <= k; r++ {
			P[r][u] = (P[r][u-1] + pw) % mod
			pw = (pw * int64(u)) % mod
		}
	}
	for v := n; v >= 1; v-- {
		base := int64(v + 1)
		pw := int64(1)
		for m := 0; m <= k; m++ {
			Q[m][v] = (Q[m][v+1] + pw) % mod
			pw = (pw * base) % mod
		}
	}
	C := make([][]int64, k+1)
	for i := 0; i <= k; i++ {
		C[i] = make([]int64, k+1)
		C[i][0], C[i][i] = 1, 1
		for j := 1; j < i; j++ {
			C[i][j] = (C[i-1][j-1] + C[i-1][j]) % mod
		}
	}
	coeff := make([]int64, k+1)
	for m := 0; m <= k; m++ {
		c := C[k][m]
		if (k-m)&1 == 1 {
			c = normMod(-c, mod)
		}
		coeff[m] = c
	}

	bitP := make([]*bitMod, k+1)
	bitQ := make([]*bitMod, k+1)
	totalQ := make([]int64, k+1)
	for r := 0; r <= k; r++ {
		bitP[r] = newBitMod(n, mod)
		bitQ[r] = newBitMod(n, mod)
	}

	order := make([]int, n)
	for i := 0; i < n; i++ {
		order[i] = i + 1
	}
	sort.Slice(order, func(i, j int) bool { return a[order[i]-1] < a[order[j]-1] })

	ans := make([]int64, n+1)
	for idx := 0; idx < n; {
		j := idx
		val := a[order[idx]-1]
		for j < n && a[order[j]-1] == val {
			j++
		}
		for t := idx; t < j; t++ {
			p := order[t]
			for r := 0; r <= k; r++ {
				bitP[r].add(p, P[r][p])
				bitQ[r].add(p, Q[r][p])
				totalQ[r] = (totalQ[r] + Q[r][p]) % mod
			}
		}
		for t := idx; t < j; t++ {
			p := order[t]
			var s int64
			for m := 0; m <= k; m++ {
				r := k - m
				lp := bitP[r].prefix(p)
				rq := normMod(totalQ[m]-bitQ[m].prefix(p), mod)
				term := (Q[m][p]*lp + P[r][p]*rq) % mod
				s = (s + coeff[m]*term) % mod
			}
			ans[p] = normMod(s, mod)
		}
		idx = j
	}
	res := make([]string, n)
	for i := 1; i <= n; i++ {
		res[i-1] = strconv.FormatInt(ans[i], 10)
	}
	return res
}

type bitBig struct {
	n    int
	tree []*big.Int
}

func newBitBig(n int) *bitBig {
	t := make([]*big.Int, n+1)
	for i := range t {
		t[i] = new(big.Int)
	}
	return &bitBig{n: n, tree: t}
}

func (b *bitBig) add(i int, delta *big.Int) {
	for ; i <= b.n; i += i & -i {
		b.tree[i].Add(b.tree[i], delta)
	}
}

func (b *bitBig) prefix(i int) *big.Int {
	s := new(big.Int)
	for ; i > 0; i -= i & -i {
		s.Add(s, b.tree[i])
	}
	return s
}

func solveExact(a []int64, k int) []string {
	n := len(a)
	P := make([][]*big.Int, k+1)
	Q := make([][]*big.Int, k+1)
	for r := 0; r <= k; r++ {
		P[r] = make([]*big.Int, n+1)
		Q[r] = make([]*big.Int, n+2)
		P[r][0] = new(big.Int)
		Q[r][n+1] = new(big.Int)
	}
	for u := 1; u <= n; u++ {
		pw := big.NewInt(1)
		bu := big.NewInt(int64(u))
		for r := 0; r <= k; r++ {
			P[r][u] = new(big.Int).Add(P[r][u-1], pw)
			pw = new(big.Int).Mul(pw, bu)
		}
	}
	for v := n; v >= 1; v-- {
		pw := big.NewInt(1)
		bv := big.NewInt(int64(v + 1))
		for m := 0; m <= k; m++ {
			Q[m][v] = new(big.Int).Add(Q[m][v+1], pw)
			pw = new(big.Int).Mul(pw, bv)
		}
	}
	coeff := make([]*big.Int, k+1)
	for m := 0; m <= k; m++ {
		c := new(big.Int).Binomial(int64(k), int64(m))
		if (k-m)&1 == 1 {
			c.Neg(c)
		}
		coeff[m] = c
	}

	bitP := make([]*bitBig, k+1)
	bitQ := make([]*bitBig, k+1)
	totalQ := make([]*big.Int, k+1)
	for r := 0; r <= k; r++ {
		bitP[r] = newBitBig(n)
		bitQ[r] = newBitBig(n)
		totalQ[r] = new(big.Int)
	}

	order := make([]int, n)
	for i := 0; i < n; i++ {
		order[i] = i + 1
	}
	sort.Slice(order, func(i, j int) bool { return a[order[i]-1] < a[order[j]-1] })

	ans := make([]*big.Int, n+1)
	tmp1, tmp2 := new(big.Int), new(big.Int)
	for idx := 0; idx < n; {
		j := idx
		val := a[order[idx]-1]
		for j < n && a[order[j]-1] == val {
			j++
		}
		for t := idx; t < j; t++ {
			p := order[t]
			for r := 0; r <= k; r++ {
				bitP[r].add(p, P[r][p])
				bitQ[r].add(p, Q[r][p])
				totalQ[r].Add(totalQ[r], Q[r][p])
			}
		}
		for t := idx; t < j; t++ {
			p := order[t]
			s := new(big.Int)
			for m := 0; m <= k; m++ {
				r := k - m
				lp := bitP[r].prefix(p)
				rq := new(big.Int).Sub(totalQ[m], bitQ[m].prefix(p))
				tmp1.Mul(Q[m][p], lp)
				tmp2.Mul(P[r][p], rq)
				tmp1.Add(tmp1, tmp2)
				tmp1.Mul(tmp1, coeff[m])
				s.Add(s, tmp1)
			}
			ans[p] = s
		}
		idx = j
	}
	res := make([]string, n)
	for i := 1; i <= n; i++ {
		res[i-1] = ans[i].String()
	}
	return res
}

func main() {
	raw, _ := io.ReadAll(os.Stdin)
	fields := strings.Fields(string(raw))
	if len(fields) == 0 {
		return
	}
	data := make([]int64, len(fields))
	for i, f := range fields {
		data[i], _ = strconv.ParseInt(f, 10, 64)
	}
	out := bufio.NewWriter(os.Stdout)
	defer out.Flush()

	if data[0] >= 1 && int(1+data[0]) == len(data) {
		n := int(data[0])
		for _, s := range solveExact(data[1:1+n], 0) {
			fmt.Fprintln(out, s)
		}
		return
	}

	pos := 0
	for pos < len(data) {
		tag := data[pos]
		var n, k int
		var outmod int64
		switch tag {
		case 1:
			n = int(data[pos+1])
			pos += 2
		case 2:
			n = int(data[pos+1])
			outmod = data[pos+2]
			k = 1
			pos += 3
		case 3:
			n = int(data[pos+1])
			k = int(data[pos+2])
			outmod = data[pos+3]
			pos += 4
		default:
			panic("unknown tag")
		}
		a := data[pos : pos+n]
		pos += n
		var res []string
		if outmod > 0 {
			res = solveMod(a, k, outmod)
		} else {
			res = solveExact(a, k)
		}
		for _, s := range res {
			fmt.Fprintln(out, s)
		}
	}
}
