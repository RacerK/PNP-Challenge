// Stage 2 - The Even-Handed Balance of Gringotts, Go.
// Zero BigInt / Fraction; linear O(|S| + d) streaming midpoint comparison.
package main

import (
	"bufio"
	"fmt"
	"io"
	"os"
	"strconv"
	"strings"
)

const digits = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"

func charVal(c byte, base int) int {
	if c >= 'a' && c <= 'z' {
		c = c - 'a' + 'A'
	}
	v := -1
	if c >= '0' && c <= '9' {
		v = int(c - '0')
	} else if c >= 'A' && c <= 'Z' {
		v = int(c-'A') + 10
	}
	if v < 0 || v >= base {
		panic("invalid digit")
	}
	return v
}

func addOne(intD []int, fracD []int, base int) []int {
	carry := 1
	for i := len(fracD) - 1; i >= 0 && carry > 0; i-- {
		s := fracD[i] + carry
		if s >= base {
			fracD[i] = s - base
			carry = 1
		} else {
			fracD[i] = s
			carry = 0
		}
	}
	for i := len(intD) - 1; i >= 0 && carry > 0; i-- {
		s := intD[i] + carry
		if s >= base {
			intD[i] = s - base
			carry = 1
		} else {
			intD[i] = s
			carry = 0
		}
	}
	if carry > 0 {
		intD = append([]int{1}, intD...)
	}
	return intD
}

func roundStreaming(lit string, base, d int) string {
	s := strings.TrimSpace(lit)
	negative := false
	if len(s) > 0 && (s[0] == '+' || s[0] == '-') {
		negative = s[0] == '-'
		s = s[1:]
	}
	repStr := ""
	if strings.HasSuffix(s, ")") {
		open := strings.IndexByte(s, '(')
		repStr = s[open+1 : len(s)-1]
		s = s[:open]
	}
	ipStr, fpStr := s, ""
	if dot := strings.IndexByte(s, '.'); dot >= 0 {
		ipStr = s[:dot]
		fpStr = s[dot+1:]
	}

	intD := make([]int, 0, len(ipStr)+1)
	for i := 0; i < len(ipStr); i++ {
		intD = append(intD, charVal(ipStr[i], base))
	}
	if len(intD) == 0 {
		intD = append(intD, 0)
	}
	fracD := make([]int, len(fpStr))
	for i := 0; i < len(fpStr); i++ {
		fracD[i] = charVal(fpStr[i], base)
	}
	repD := make([]int, len(repStr))
	for i := 0; i < len(repStr); i++ {
		repD[i] = charVal(repStr[i], base)
	}

	if len(repD) > 0 {
		allMax := true
		for _, v := range repD {
			if v != base-1 {
				allMax = false
				break
			}
		}
		if allMax {
			repD = nil
			intD = addOne(intD, fracD, base)
		}
	}

	flen, rlen := len(fracD), len(repD)
	digitAt := func(idx int) int {
		if idx < flen {
			return fracD[idx]
		}
		if rlen > 0 {
			return repD[(idx-flen)%rlen]
		}
		return 0
	}

	cmp := 0
	if base%2 == 0 {
		half := base / 2
		first := digitAt(d)
		if first < half {
			cmp = -1
		} else if first > half {
			cmp = 1
		} else {
			nonzero := false
			for idx := d + 1; idx < flen; idx++ {
				if fracD[idx] != 0 {
					nonzero = true
					break
				}
			}
			if !nonzero && rlen > 0 {
				for _, v := range repD {
					if v != 0 {
						nonzero = true
						break
					}
				}
			}
			if nonzero {
				cmp = 1
			}
		}
	} else {
		half := (base - 1) / 2
		for idx := d; idx < flen; idx++ {
			if fracD[idx] != half {
				if fracD[idx] < half {
					cmp = -1
				} else {
					cmp = 1
				}
				break
			}
		}
		if cmp == 0 {
			if rlen == 0 {
				cmp = -1
			} else {
				start := d
				if flen > start {
					start = flen
				}
				off := (start - flen) % rlen
				for t := 0; t < rlen; t++ {
					v := repD[(off+t)%rlen]
					if v != half {
						if v < half {
							cmp = -1
						} else {
							cmp = 1
						}
						break
					}
				}
			}
		}
	}

	keptFrac := make([]int, d)
	for i := 0; i < d; i++ {
		keptFrac[i] = digitAt(i)
	}

	qOdd := false
	if base%2 == 0 {
		last := intD[len(intD)-1]
		if d > 0 {
			last = keptFrac[d-1]
		}
		qOdd = (last & 1) == 1
	} else {
		parity := 0
		for _, v := range intD {
			parity ^= v & 1
		}
		for _, v := range keptFrac {
			parity ^= v & 1
		}
		qOdd = parity == 1
	}

	if cmp > 0 || (cmp == 0 && qOdd) {
		intD = addOne(intD, keptFrac, base)
	}

	firstNZ := 0
	for firstNZ+1 < len(intD) && intD[firstNZ] == 0 {
		firstNZ++
	}
	intD = intD[firstNZ:]

	isZero := true
	for _, v := range intD {
		if v != 0 {
			isZero = false
			break
		}
	}
	if isZero {
		for _, v := range keptFrac {
			if v != 0 {
				isZero = false
				break
			}
		}
	}

	var sb strings.Builder
	if negative && !isZero {
		sb.WriteByte('-')
	}
	for _, v := range intD {
		sb.WriteByte(digits[v])
	}
	if d > 0 {
		sb.WriteByte('.')
		for _, v := range keptFrac {
			sb.WriteByte(digits[v])
		}
	}
	return sb.String()
}

func main() {
	data, _ := io.ReadAll(os.Stdin)
	tokens := strings.Fields(string(data))
	if len(tokens) == 0 {
		return
	}
	t, _ := strconv.Atoi(tokens[0])
	out := bufio.NewWriter(os.Stdout)
	defer out.Flush()
	idx := 1
	for i := 0; i < t; i++ {
		base, _ := strconv.Atoi(tokens[idx])
		d, _ := strconv.Atoi(tokens[idx+1])
		lit := tokens[idx+2]
		idx += 3
		fmt.Fprintln(out, roundStreaming(lit, base, d))
	}
}
