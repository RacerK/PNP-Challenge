// Stage 4 - The Scriptorium's Threefold Wax-Seal Coffer, Go.
// Optimal Level 3: O(L) full-period folding modulo L = lcm(M_1, ..., M_d, 2) +
// O(S^2 log n) finite abelian group cyclic convolution exponentiation (n, l, r <= 10^18).
package main

import (
	"bufio"
	"fmt"
	"io"
	"math/big"
	"os"
	"strconv"
	"strings"
)

func gcd(a, b int64) int64 {
	for b != 0 {
		a, b = b, a%b
	}
	return a
}

func lcm(a, b int64) int64 { return a / gcd(a, b) * b }

func featMod(f int, v int64, m int) int {
	if m == 1 {
		return 0
	}
	m64 := int64(m)
	switch f {
	case 1:
		return int(v % m64)
	case 2:
		vm := v % m64
		return int((vm * vm) % m64)
	case 3:
		vm := v % m64
		return int(((vm * vm % m64) * vm) % m64)
	case 4:
		if v%2 == 0 {
			return 1
		}
		return 0
	}
	return 0
}

func computeStrides(mods []int) []int {
	d := len(mods)
	st := make([]int, d)
	st[d-1] = 1
	for j := d - 2; j >= 0; j-- {
		st[j] = st[j+1] * mods[j+1]
	}
	return st
}

func buildAddTable(mods, st []int, S int) [][]int {
	d := len(mods)
	coords := make([][]int, S)
	for s := 0; s < S; s++ {
		coords[s] = make([]int, d)
		for j := 0; j < d; j++ {
			coords[s][j] = (s / st[j]) % mods[j]
		}
	}
	tbl := make([][]int, S)
	for a := 0; a < S; a++ {
		tbl[a] = make([]int, S)
		for b := 0; b < S; b++ {
			idx := 0
			for j := 0; j < d; j++ {
				idx += ((coords[a][j] + coords[b][j]) % mods[j]) * st[j]
			}
			tbl[a][b] = idx
		}
	}
	return tbl
}

func foldedDistBig(l, r *big.Int, mods, feats, st []int, mod *big.Int) []*big.Int {
	S := st[0] * mods[0]
	dist := make([]*big.Int, S)
	for i := range dist {
		dist[i] = new(big.Int)
	}
	if r.Cmp(l) < 0 {
		return dist
	}
	period := int64(2)
	for _, m := range mods {
		period = lcm(period, int64(m))
	}
	bigL := big.NewInt(period)
	length := new(big.Int).Sub(r, l)
	length.Add(length, big.NewInt(1))
	full := new(big.Int)
	rem := new(big.Int)
	full.QuoRem(length, bigL, rem)
	rem64 := rem.Int64()

	baseV := new(big.Int).Mod(l, bigL).Int64()
	if baseV < 0 {
		baseV += period
	}
	one := big.NewInt(1)
	for t := int64(0); t < period; t++ {
		mult := new(big.Int).Set(full)
		if t < rem64 {
			mult.Add(mult, one)
		}
		if mult.Sign() == 0 {
			continue
		}
		v := (baseV + t) % period
		idx := 0
		for j := range mods {
			idx += featMod(feats[j], v, mods[j]) * st[j]
		}
		dist[idx].Add(dist[idx], mult)
	}
	if mod.Sign() > 0 {
		for i := range dist {
			dist[i].Mod(dist[i], mod)
		}
	}
	return dist
}

func convolveBig(u, v []*big.Int, addTbl [][]int, mod *big.Int) []*big.Int {
	S := len(u)
	w := make([]*big.Int, S)
	for i := range w {
		w[i] = new(big.Int)
	}
	prod := new(big.Int)
	for a := 0; a < S; a++ {
		if u[a].Sign() == 0 {
			continue
		}
		for b := 0; b < S; b++ {
			if v[b].Sign() == 0 {
				continue
			}
			prod.Mul(u[a], v[b])
			w[addTbl[a][b]].Add(w[addTbl[a][b]], prod)
		}
	}
	if mod.Sign() > 0 {
		for i := range w {
			w[i].Mod(w[i], mod)
		}
	}
	return w
}

func main() {
	raw, _ := io.ReadAll(os.Stdin)
	tokens := strings.Fields(string(raw))
	out := bufio.NewWriter(os.Stdout)
	defer out.Flush()

	pos := 0
	for pos < len(tokens) {
		level, _ := strconv.Atoi(tokens[pos])
		n, _ := strconv.ParseUint(tokens[pos+1], 10, 64)
		l, _ := new(big.Int).SetString(tokens[pos+2], 10)
		r, _ := new(big.Int).SetString(tokens[pos+3], 10)
		outmod, _ := new(big.Int).SetString(tokens[pos+4], 10)
		pos += 5

		var mods, feats, targets []int
		if level == 1 {
			mods, feats, targets = []int{3}, []int{1}, []int{0}
		} else {
			d, _ := strconv.Atoi(tokens[pos])
			pos++
			mods = make([]int, d)
			feats = make([]int, d)
			targets = make([]int, d)
			for i := 0; i < d; i++ {
				mods[i], _ = strconv.Atoi(tokens[pos])
				pos++
			}
			for i := 0; i < d; i++ {
				feats[i], _ = strconv.Atoi(tokens[pos])
				pos++
			}
			for i := 0; i < d; i++ {
				t, _ := strconv.ParseInt(tokens[pos], 10, 64)
				pos++
				m := int64(mods[i])
				targets[i] = int(((t % m) + m) % m)
			}
		}

		st := computeStrides(mods)
		S := st[0] * mods[0]
		dist := foldedDistBig(l, r, mods, feats, st, outmod)
		addTbl := buildAddTable(mods, st, S)

		res := make([]*big.Int, S)
		for i := range res {
			res[i] = new(big.Int)
		}
		res[0].SetInt64(1)
		if outmod.Sign() > 0 {
			res[0].Mod(res[0], outmod)
		}

		if level == 1 || level == 2 {
			for step := uint64(0); step < n; step++ {
				res = convolveBig(res, dist, addTbl, outmod)
			}
		} else {
			base := dist
			e := n
			for e > 0 {
				if e&1 == 1 {
					res = convolveBig(res, base, addTbl, outmod)
				}
				e >>= 1
				if e > 0 {
					base = convolveBig(base, base, addTbl, outmod)
				}
			}
		}

		tgt := 0
		for j := range mods {
			tgt += targets[j] * st[j]
		}
		ans := res[tgt]
		if outmod.Sign() > 0 {
			ans = new(big.Int).Mod(ans, outmod)
		}
		fmt.Fprintln(out, ans.String())
	}
}
