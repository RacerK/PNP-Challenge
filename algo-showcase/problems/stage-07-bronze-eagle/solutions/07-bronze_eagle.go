// Stage 7 - The Bronze Eagle's Riddle of Uncrossing Lanterns, Go.
// Level 1  (1 ): LGV determinant mod 998244353, O(H + W + k^3).
// Level 2A (2A): Lucas ((dx & H) == 0) + u64 bitset F_2 elimination, O(k^3 / 64), H,W <= 10^18.
// Level 2B (2B): Ryser inclusion-exclusion + Gray code permanent mod 998244353, O(k * 2^k).
package main

import (
	"bufio"
	"fmt"
	"io"
	"math/bits"
	"os"
	"strconv"
	"strings"
)

const MOD uint64 = 998244353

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

func buildMatrixMod(H int, A, B []int64) [][]uint64 {
	k := len(A)
	var maxDx int64
	for _, a := range A {
		for _, b := range B {
			if b-a > maxDx {
				maxDx = b - a
			}
		}
	}
	maxN := H + int(maxDx)
	fact := make([]uint64, maxN+1)
	invFact := make([]uint64, maxN+1)
	fact[0] = 1
	for i := 1; i <= maxN; i++ {
		fact[i] = fact[i-1] * uint64(i) % MOD
	}
	invFact[maxN] = modPow(fact[maxN], MOD-2)
	for i := maxN; i >= 1; i-- {
		invFact[i-1] = invFact[i] * uint64(i) % MOD
	}
	invH := invFact[H]
	M := make([][]uint64, k)
	for i := 0; i < k; i++ {
		M[i] = make([]uint64, k)
		for j := 0; j < k; j++ {
			if B[j] >= A[i] {
				dx := int(B[j] - A[i])
				M[i][j] = fact[dx+H] * invH % MOD * invFact[dx] % MOD
			}
		}
	}
	return M
}

func detMod(M [][]uint64) uint64 {
	k := len(M)
	det := uint64(1)
	for col := 0; col < k; col++ {
		piv := -1
		for r := col; r < k; r++ {
			if M[r][col] != 0 {
				piv = r
				break
			}
		}
		if piv == -1 {
			return 0
		}
		if piv != col {
			M[col], M[piv] = M[piv], M[col]
			det = (MOD - det) % MOD
		}
		pv := M[col][col]
		det = det * pv % MOD
		invPv := modPow(pv, MOD-2)
		for r := col + 1; r < k; r++ {
			if M[r][col] != 0 {
				factor := M[r][col] * invPv % MOD
				for c := col; c < k; c++ {
					sub := factor * M[col][c] % MOD
					if M[r][c] >= sub {
						M[r][c] -= sub
					} else {
						M[r][c] = M[r][c] + MOD - sub
					}
				}
			}
		}
	}
	return det
}

func detF2Lucas(H uint64, A, B []int64) uint64 {
	k := len(A)
	words := (k + 63) / 64
	rows := make([][]uint64, k)
	for i := 0; i < k; i++ {
		rows[i] = make([]uint64, words)
		for j := 0; j < k; j++ {
			if B[j] >= A[i] {
				dx := uint64(B[j] - A[i])
				if (dx & H) == 0 {
					rows[i][j>>6] |= uint64(1) << uint(j&63)
				}
			}
		}
	}
	for col := 0; col < k; col++ {
		w := col >> 6
		bit := uint64(1) << uint(col&63)
		piv := -1
		for r := col; r < k; r++ {
			if rows[r][w]&bit != 0 {
				piv = r
				break
			}
		}
		if piv == -1 {
			return 0
		}
		if piv != col {
			rows[col], rows[piv] = rows[piv], rows[col]
		}
		for r := col + 1; r < k; r++ {
			if rows[r][w]&bit != 0 {
				for t := w; t < words; t++ {
					rows[r][t] ^= rows[col][t]
				}
			}
		}
	}
	return 1
}

func permRyserGray(M [][]uint64) uint64 {
	k := len(M)
	if k == 0 {
		return 1
	}
	rowSum := make([]uint64, k)
	var ans uint64
	pop := 0
	total := uint32(1) << uint(k)
	for mask := uint32(1); mask < total; mask++ {
		bit := bits.TrailingZeros32(mask)
		gray := mask ^ (mask >> 1)
		if (gray>>uint(bit))&1 == 1 {
			pop++
			for i := 0; i < k; i++ {
				rowSum[i] += M[i][bit]
				if rowSum[i] >= MOD {
					rowSum[i] -= MOD
				}
			}
		} else {
			pop--
			for i := 0; i < k; i++ {
				sub := M[i][bit]
				if rowSum[i] >= sub {
					rowSum[i] -= sub
				} else {
					rowSum[i] = rowSum[i] + MOD - sub
				}
			}
		}
		prod := uint64(1)
		for i := 0; i < k; i++ {
			prod = prod * rowSum[i] % MOD
		}
		if (k-pop)&1 == 0 {
			ans += prod
			if ans >= MOD {
				ans -= MOD
			}
		} else {
			if ans >= prod {
				ans -= prod
			} else {
				ans = ans + MOD - prod
			}
		}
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
		tag := strings.ToUpper(tokens[pos])
		k, _ := strconv.Atoi(tokens[pos+1])
		H, _ := strconv.ParseUint(tokens[pos+2], 10, 64)
		pos += 3
		A := make([]int64, k)
		B := make([]int64, k)
		for i := 0; i < k; i++ {
			A[i], _ = strconv.ParseInt(tokens[pos+i], 10, 64)
		}
		pos += k
		for i := 0; i < k; i++ {
			B[i], _ = strconv.ParseInt(tokens[pos+i], 10, 64)
		}
		pos += k

		switch tag {
		case "1":
			fmt.Fprintln(out, detMod(buildMatrixMod(int(H), A, B)))
		case "2A":
			fmt.Fprintln(out, detF2Lucas(H, A, B))
		case "2B":
			fmt.Fprintln(out, permRyserGray(buildMatrixMod(int(H), A, B)))
		}
	}
}
