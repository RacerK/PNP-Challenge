// Stage 1 - Seals of the Silent Cloister (Interval Binary Tree), Go.
// Level 1: O(n) in-order bucket sort.
// Level 2: strict O(log n) time, O(1) space (zero hash maps / memoization).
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

func fillIn(n int) []int {
	bucket := make([][]int, n+1)
	type frame struct {
		l, r int
		seen bool
	}
	stack := []frame{{1, n, false}}
	for len(stack) > 0 {
		f := stack[len(stack)-1]
		stack = stack[:len(stack)-1]
		if f.l > f.r {
			continue
		}
		m := f.l + (f.r-f.l)/2
		if !f.seen {
			stack = append(stack, frame{f.l, f.r, true})
			stack = append(stack, frame{f.l, m - 1, false})
		} else {
			bucket[f.r-f.l+1] = append(bucket[f.r-f.l+1], m)
			stack = append(stack, frame{m + 1, f.r, false})
		}
	}
	res := make([]int, n+1)
	label := 1
	for length := n; length >= 1; length-- {
		for _, m := range bucket[length] {
			res[m] = label
			label++
		}
	}
	return res[1:]
}

func countEq(s, k uint64) uint64 {
	if k == 0 || k > s {
		return 0
	}
	q := s / k
	d0 := bits.Len64(q) - 1
	var ans uint64
	start := d0 - 1
	if start < 0 {
		start = 0
	}
	for d := start; d <= d0+1; d++ {
		if d >= 63 {
			break
		}
		p := uint64(1) << uint(d)
		if p > s+1 {
			break
		}
		hi := (s + 1) / p
		rem := (s + 1) % p
		lo := hi - 1
		if rem == 0 {
			if lo == k {
				ans += p
			}
		} else {
			if hi == k {
				ans += rem
			}
			if lo == k {
				ans += p - rem
			}
		}
	}
	return ans
}

func countGt(s, k uint64) uint64 {
	lo, c0, c1 := s, uint64(1), uint64(0)
	var total uint64
	for lo >= 1 || c1 > 0 {
		if lo+1 <= k {
			break
		}
		if lo+1 > k {
			total += c1
		}
		if lo > k {
			total += c0
		}
		if lo == 0 {
			break
		}
		if lo%2 == 0 {
			lo = lo/2 - 1
			c1 = c0 + 2*c1
		} else {
			lo /= 2
			c0 = 2*c0 + c1
		}
	}
	return total
}

func valQuery(n, p uint64) uint64 {
	l, r, k := uint64(1), n, uint64(0)
	for l <= r {
		m := l + (r-l)/2
		if p == m {
			k = r - l + 1
			break
		} else if p < m {
			r = m - 1
		} else {
			l = m + 1
		}
	}
	ans := countGt(n, k)
	l, r = 1, n
	for l <= r {
		m := l + (r-l)/2
		leftLen := m - l
		if p == m {
			ans += countEq(leftLen, k) + 1
			break
		} else if p < m {
			r = m - 1
		} else {
			ans += countEq(leftLen, k)
			l = m + 1
		}
	}
	return ans
}

func posQuery(n, t uint64) uint64 {
	lo, c0, c1, rem, k := n, uint64(1), uint64(0), t, uint64(1)
	for lo >= 1 || c1 > 0 {
		if c1 > 0 {
			if rem <= c1 {
				k = lo + 1
				break
			}
			rem -= c1
		}
		if lo >= 2 {
			if c0 > 0 {
				if rem <= c0 {
					k = lo
					break
				}
				rem -= c0
			}
		} else {
			k = 1
			break
		}
		if lo%2 == 0 {
			lo = lo/2 - 1
			c1 = c0 + 2*c1
		} else {
			lo /= 2
			c0 = 2*c0 + c1
		}
	}
	l, r := uint64(1), n
	for l <= r {
		m := l + (r-l)/2
		leftCnt := countEq(m-l, k)
		if rem <= leftCnt {
			r = m - 1
		} else {
			rem -= leftCnt
			if r-l+1 == k && rem == 1 {
				return m
			}
			l = m + 1
		}
	}
	return 0
}

func main() {
	data, _ := io.ReadAll(os.Stdin)
	tokens := strings.Fields(string(data))
	if len(tokens) == 0 {
		return
	}
	out := bufio.NewWriter(os.Stdout)
	defer out.Flush()

	if len(tokens) == 1 {
		if n, err := strconv.Atoi(tokens[0]); err == nil {
			res := fillIn(n)
			for i, v := range res {
				if i > 0 {
					out.WriteByte(' ')
				}
				fmt.Fprint(out, v)
			}
			out.WriteByte('\n')
			return
		}
	}

	for i := 0; i < len(tokens); {
		if tokens[i] == "2" {
			i++
		}
		cmd := strings.ToUpper(tokens[i])
		n, _ := strconv.ParseUint(tokens[i+1], 10, 64)
		x, _ := strconv.ParseUint(tokens[i+2], 10, 64)
		i += 3
		if cmd == "VAL" {
			fmt.Fprintln(out, valQuery(n, x))
		} else if cmd == "POS" {
			fmt.Fprintln(out, posQuery(n, x))
		}
	}
}
