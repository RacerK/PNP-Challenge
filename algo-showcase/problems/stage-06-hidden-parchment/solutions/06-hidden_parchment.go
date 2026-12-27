// Stage 6 - The Unfolded Creases of the Hidden Parchment, Go.
// Level 1: O(1) trailing-zero lookup for the k-th crease ('M' or 'V').
// Level 2: O(|P| + log m) odd/even alternating halving recursion mod 10^9 + 7 (m <= 10^18).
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

const MOD uint64 = 1000000007

func foldChar(c byte) byte {
	if c == 'L' {
		return 'V'
	}
	return 'M'
}

func oppChar(c byte) byte {
	if c == 'V' {
		return 'M'
	}
	return 'V'
}

func modPow2(e uint64) uint64 {
	r, a := uint64(1), uint64(2)
	for e > 0 {
		if e&1 == 1 {
			r = r * a % MOD
		}
		a = a * a % MOD
		e >>= 1
	}
	return r
}

func level1Crease(seq string, k uint64) byte {
	m := len(seq)
	a := bits.TrailingZeros64(k)
	b := k >> uint(a+1)
	base := foldChar(seq[m-1-a])
	if b&1 == 1 {
		return oppChar(base)
	}
	return base
}

func level2Count(period string, m uint64, P []byte, parity int) uint64 {
	if m == 0 {
		return 0
	}
	T := uint64(len(period))
	s1 := foldChar(period[0])
	if len(P) == 1 {
		x := P[0]
		if m == 1 {
			if parity == 0 {
				return 0
			}
			if x == s1 {
				return 1
			}
			return 0
		}
		if parity == -1 {
			p2 := modPow2(m - 1)
			if x == s1 {
				return p2
			}
			return (p2 + MOD - 1) % MOD
		}
		if parity == 1 {
			return modPow2(m - 2)
		}
		p2 := modPow2(m - 2)
		if x == s1 {
			return p2
		}
		return (p2 + MOD - 1) % MOD
	}
	if m == 1 {
		return 0
	}

	ch := foldChar(period[(m-1)%T])
	var ans uint64

	if parity == -1 || parity == 1 {
		p0, op0 := P[0], oppChar(P[0])
		ok := true
		for i, idx := 0, 0; i < len(P); i, idx = i+2, idx+1 {
			exp := p0
			if idx&1 == 1 {
				exp = op0
			}
			if P[i] != exp {
				ok = false
				break
			}
		}
		if ok {
			reqJPar := 1
			if p0 == ch {
				reqJPar = 0
			}
			pEven := make([]byte, 0, len(P)/2)
			for i := 1; i < len(P); i += 2 {
				pEven = append(pEven, P[i])
			}
			ans = (ans + level2Count(period, m-1, pEven, 1-reqJPar)) % MOD
		}
	}

	if parity == -1 || parity == 0 {
		p1, op1 := P[1], oppChar(P[1])
		ok := true
		for i, idx := 1, 0; i < len(P); i, idx = i+2, idx+1 {
			exp := p1
			if idx&1 == 1 {
				exp = op1
			}
			if P[i] != exp {
				ok = false
				break
			}
		}
		if ok {
			reqJPar := 1
			if p1 == ch {
				reqJPar = 0
			}
			pOdd := make([]byte, 0, (len(P)+1)/2)
			for i := 0; i < len(P); i += 2 {
				pOdd = append(pOdd, P[i])
			}
			ans = (ans + level2Count(period, m-1, pOdd, reqJPar)) % MOD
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
		tag, _ := strconv.Atoi(tokens[pos])
		pos++
		if tag == 1 {
			seq := strings.ToUpper(tokens[pos])
			k, _ := strconv.ParseUint(tokens[pos+1], 10, 64)
			pos += 2
			fmt.Fprintf(out, "%c\n", level1Crease(seq, k))
		} else if tag == 2 {
			period := strings.ToUpper(tokens[pos])
			m, _ := strconv.ParseUint(tokens[pos+1], 10, 64)
			P := []byte(strings.ToUpper(tokens[pos+2]))
			pos += 3
			fmt.Fprintln(out, level2Count(period, m, P, -1))
		}
	}
}
