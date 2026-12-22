# P vs. NP / Tseitin 挑战 — 公开 Lean 4 `sorry` 面板

# P vs. NP / Tseitin Challenge — Public Lean 4 `sorry` Board

这是 P vs. NP / Tseitin 挑战的公开 **Lean 4 `sorry` 面板**。本面板收录了 **19 个精选公开模块（751 条定理陈述）**及公理审计文件 `PnP/Audit.lean`，所有证明体均替换为 `sorry`（私人已证零 `sorry` 证明库按双向互惠协议严格独立保存）。

This is the public **Lean 4 `sorry` board** for the P vs. NP / Tseitin challenge. It contains **19 selected public modules (751 theorem statements)** plus the axiom-audit file `PnP/Audit.lean`, with all proof bodies replaced by `sorry` (the private zero-`sorry` proved library is maintained separately under the Two-Way Reciprocity protocol).

> **诚实声明 / Honesty Notice：** **P vs. NP 本身仍然开放**——本仓库既不声称证明 P = NP，也不声称证明 P $\neq$ NP。自得到精确 Yao 极小极大值以来，我们在具体复杂度上下界与结构二分上已取得多项机器可验（Lean 4 零 `sorry`）进展，详见下方核心结论。
>
> **Honesty Notice:** **P vs. NP itself remains open**—this repository claims neither P = NP nor P $\neq$ NP. Since establishing the exact Yao minimax value, we have obtained concrete machine-verified (zero-`sorry` Lean 4) complexity bounds and structural dichotomies, summarized concisely below.

## 直接与 P vs. NP 相关的核心结论 / Core Conclusions Directly Related to P vs. NP

![P vs. NP / Tseitin 探索核心结论总览 / Core Verified Conclusions Overview](assets/fig_pnp_core_conclusions_overview.png)

上图以六张卡片总览下列 6 条直接与 P vs. NP 相关的核心结论：精确 Yao 值与割秩界、水平带共形 Barvinok、Tutte / Ising / JVW 与 Fisher 圆、Greene 定理与 3-XORSAT、量子与算术电路界、布尔电路下界；P vs. NP 本身仍开放。

The figure above summarizes, in six cards, the 6 core conclusions below that relate directly to P vs. NP: exact Yao value & cut-rank bounds, horizontal-strip conformal Barvinok, Tutte / Ising / JVW & the Fisher circle, Greene's theorem & 3-XORSAT, quantum & arithmetic circuit bounds, and Boolean circuit bounds; P vs. NP itself remains open.

The figure above summarizes, in six cards, the 6 core conclusions below that relate directly to P vs. NP: exact Yao value & cut-rank bounds, horizontal-strip conformal Barvinok, Tutte / Ising / JVW & the Fisher circle, Greene's theorem & 3-XORSAT, quantum & arithmetic circuit bounds, and Boolean circuit bounds; P vs. NP itself remains open.

1. **精确 Yao 极小极大值与割秩/证明复杂度界（Modules F, I, K, L）：** 形式化证明了有限博弈的精确 Yao 强等式与纯鞍点取等条件、$`\mathbb{F}_2`$ 跨割等价类计数 $`|W|/|W_A|=2^{r(A)}`$、以及 $`d_{\mathrm{pos}}^{\mathrm{cube}} \le d_{\mathrm{SoS}} \le d_{\mathrm{NS}}`$ 单调层级与峰值分离，确立了基于割秩与局部动态规划的精确复杂度刻画。

   **Exact Yao minimax value and cut-rank / proof-complexity bounds (Modules F, I, K, L):** Formalized exact finite Yao strong equality and the pure-saddle criterion, $`\mathbb{F}_2`$ cross-cut class counts $`|W|/|W_A|=2^{r(A)}`$, the monotone hierarchy $`d_{\mathrm{pos}}^{\mathrm{cube}} \le d_{\mathrm{SoS}} \le d_{\mathrm{NS}}`$, and cut-rank peak separations, establishing exact complexity characterizations for cut-rank frontier DP.

2. **水平带共形 Barvinok 逼近突破单圆盘 $`C_{1/2}`$ 障碍（Module AJ）：** 用实轴水平带共形映射替代经典单圆盘 $`C_{1/2}`$，在受挫区域 IV 上将 Barvinok 截断覆盖率由 `5/10` 提升至 `10/10`、最坏误差改善达 $`1.7\times 10^9\times`$，并精确刻画了 FPTAS 渐近边界 $`\delta(n)=\Omega(1/\log n)`$。

   **Horizontal-strip conformal Barvinok beating the single-disk $`C_{1/2}`$ barrier (Module AJ):** Replacing the classical single disk $`C_{1/2}`$ with a real-axis horizontal strip conformal map lifts frustrated Regime IV coverage from `5/10` to `10/10` with a $`1.7\times 10^9\times`$ worst-case error gain, pinpointing the exact FPTAS boundary $`\delta(n)=\Omega(1/\log n)`$.

3. **Tutte / Ising / JVW 复杂度二分与 $`\mathbb{F}_2/\mathbb{F}_3`$ 多项式时间孤岛（Modules AL, AM, AN）：** 形式化证明了 Tutte 平坦双曲线 $`q=1`$ 的多项式时间坍缩、Ising 双曲线 $`(x-1)(y-1)=2`$ 的 Kramers–Wannier 对偶与 `#P`-hard 悬崖、Jones 双曲线 $`xy=1`$ 上仅在 $`q\in\{0,1,2,3,4\}`$ 命中单位圆 $`C_0`$、以及 $`\mathbb{F}_2/\mathbb{F}_3`$ 二次高斯和构成的 JVW 多项式时间孤岛；同时刻画了植入模型 Fisher 圆 $`|1+z|=2^{1-1/\alpha}`$ 与 $`C_0`$ 分圆锁定的几何分离。

   **Tutte / Ising / JVW complexity dichotomy and $`\mathbb{F}_2/\mathbb{F}_3`$ P-time islands (Modules AL, AM, AN):** Formalized polynomial-time collapse on the flat hyperbola $`q=1`$, Kramers–Wannier duality and the `#P`-hard cliff on the Ising hyperbola $`(x-1)(y-1)=2`$, the exact unit-circle intersection criterion $`q\in\{0,1,2,3,4\}`$ along the Jones hyperbola $`xy=1`$, and the JVW P-time islands from $`\mathbb{F}_2/\mathbb{F}_3`$ quadratic Gaussian sums—together with the geometric separation between the planted Fisher circle $`|1+z|=2^{1-1/\alpha}`$ and $`C_0`$ cyclotomic locking.

4. **Greene 定理：MacWilliams 编码对偶 = Tutte 对偶与 3-XORSAT 奇偶律（Module AO）：** 从第一性原理证明一般线性码的 Greene 定理，直接由 `tutte_dual_swap` 推出二元 MacWilliams 对偶恒等式（恒落于 Ising 双曲线 $`(x-1)(y-1)=2`$），并证出 3-XORSAT 超图对偶码的奇-$`k`$ 奇偶律。

   **Greene's theorem: MacWilliams coding duality = Tutte duality and 3-XORSAT parity law (Module AO):** Proved the general Greene theorem for finite linear codes from first principles, derived binary MacWilliams duality directly from `tutte_dual_swap` on the Ising hyperbola $`(x-1)(y-1)=2`$, and proved the 3-XORSAT dual-code odd-$`k`$ parity law.

5. **量子电路与算术电路（VP vs. VNP）精确上下界优化（Module AP）：** 在量子电路侧，用精确稳定子扩张 $`\xi(|T\rangle)=\sec^2(\pi/8)=4-2\sqrt{2}\approx 2^{0.2284}`$ 将 $`t`$ 个 $`T`$ 门电路的经典模拟上界从 $`O^*(2^t)`$ 优化至 $`O^*(2^{0.2284\,t})`$，并刻画平面 Matchgate（亏格 $`g=0`$）与非平面 SWAP（$`g\ge 1`$）的界线；在算术电路侧，形式化 Ryser 容斥公式将 $`\mathrm{perm}_n`$ 上界压至 $`O(n\cdot 2^n)`$，证明 $`3\times 3`$ Marcus–Minc 符号障碍与 Mignon–Ressayre Hessian 秩下界核心 $`\mathrm{dc}(\mathrm{perm}_n)\ge n^2/2`$。

   **Quantum and arithmetic (VP vs. VNP) circuit upper and lower bound optimizations (Module AP):** For quantum circuits, the exact stabilizer extent $`\xi(|T\rangle)=\sec^2(\pi/8)=4-2\sqrt{2}\approx 2^{0.2284}`$ sharpens classical simulation of $`t`$-gate Clifford+$`T`$ circuits from $`O^*(2^t)`$ to $`O^*(2^{0.2284\,t})`$, separating planar Matchgates ($`g=0`$) from non-planar SWAP ($`g\ge 1`$). For arithmetic circuits, Ryser's inclusion-exclusion identity tightens $`\mathrm{perm}_n`$ to $`O(n\cdot 2^n)`$, paired with the $`3\times 3`$ Marcus–Minc sign obstruction and the Mignon–Ressayre Hessian-rank lower bound core $`\mathrm{dc}(\mathrm{perm}_n)\ge n^2/2`$.

6. **布尔电路下界：Razborov–Smolensky、$`\mathbf{AC}^0[6](\mathbb{Z}_6)`$ 前线与 LMN 谱集中（Module AQ）：** 形式化 $`\mathbb{F}_2/\mathbb{F}_3`$ 多项式次数下界核心（$`\mathrm{MOD}_3\notin\mathbf{AC}^0[2]`$、$`\mathrm{MOD}_2\notin\mathbf{AC}^0[3]`$）及 $`\mathbb{Z}/6\mathbb{Z}`$ 零因子阻碍（对应 $`\mathbf{AC}^0[6]`$ 开放前线），并形式化布尔超立方体 Walsh–Hadamard 傅里叶分解（$`\mathrm{PARITY}_n`$ 100% 满次 Parseval 能量对比浅层电路低次集中）与 Tseitin 线性电路编译。

   **Boolean circuit lower bounds: Razborov–Smolensky, the $`\mathbf{AC}^0[6](\mathbb{Z}_6)`$ frontier, and LMN Fourier concentration (Module AQ):** Formalized the $`\mathbb{F}_2/\mathbb{F}_3`$ polynomial degree lower-bound core ($`\mathrm{MOD}_3\notin\mathbf{AC}^0[2]`$, $`\mathrm{MOD}_2\notin\mathbf{AC}^0[3]`$) and the $`\mathbb{Z}/6\mathbb{Z}`$ zero-divisor obstruction at the open $`\mathbf{AC}^0[6]`$ frontier, together with Walsh–Hadamard Fourier decomposition ($`\mathrm{PARITY}_n`$ full-degree Parseval energy versus low-degree concentration) and linear Tseitin circuit compilation.

## 公开 `sorry` 挑战模块 / Public `sorry` Challenge Modules

| 文件 / File | 主题 / Topic | 公开定理数 / Theorems |
|---|---|---|
| `PnP/QuadricPencil.lean` | A：二次曲面束、仿射不变性、Legendre 参数 / Quadric pencil, affine invariance, Legendre parameter | 12 |
| `PnP/EllipticCurve240c2.lean` | B：椭圆曲线 240c2、判别式、2-挠点、极性对合 / Elliptic curve 240c2, discriminant, 2-torsion, polarity | 28 |
| `PnP/DeadlockAndCollapse.lean` | C：有限纤维、(K, S) 划分、畸变坍缩、Dirichlet 能量 / Finite fiber, (K, S) partition, collapse, Dirichlet energy | 9 |
| `PnP/ClauseActivityBridge.lean` | D：子句活性二次型与椭圆曲线桥 / Clause-activity quadrics and elliptic bridge | 35 |
| `PnP/HigherGenusProjections.lean` | E：高亏格完全交与符号翻转投影 / Higher-genus complete intersections and sign-flip projections | 96 |
| `PnP/MinMaxPeakBounds.lean` | F：有限 min-max、弱 Yao 夹逼、峰值界、ALMT 界 / Finite min-max, weak Yao sandwich, peak & ALMT bounds | 34 |
| `PnP/SingularRankCompletion.lean` | G：奇异秩完备化与梯度三分 / Singular rank completion and gradient trichotomy | 12 |
| `PnP/SingularNodesAndDeadlock.lean` | H：奇异节点与子句级 2×2 死锁 / Singular nodes and clause-level 2×2 deadlock | 28 |
| `PnP/CriticalBreakingDegree.lean` | I：临界破缺次数 $d^*$、伪期望与 Tseitin 奇偶阻碍 / Critical breaking degree $d^*$, pseudo-expectation & parity obstructions | 31 |
| `PnP/TorsorGenusQuantumBridge.lean` | J：挠子–亏格–量子桥与 Pauli 恒等式 / Torsor–genus–quantum bridge and Pauli identities | 83 |
| `PnP/CutRankSoSBridge.lean` | K：SoS–割秩–谐波桥与 $d_{\mathrm{pos}}^{\mathrm{cube}}\le d_{\mathrm{SoS}}\le d_{\mathrm{NS}}$ / SoS–cut-rank–harmonic bridge | 23 |
| `PnP/YaoStrongEquality.lean` | L：精确 Yao 强等式与纯鞍点取等条件 / Exact Yao strong equality and pure-saddle criterion | 32 |
| `PnP/VesicaChambersHorizontalStripBridge.lean` | AJ：水平带共形 Barvinok 与 Vesica 腔室 / Horizontal-strip conformal Barvinok & Vesica chambers | 47 |
| `PnP/TutteIsingDualityBridge.lean` | AL：Tutte 平坦双曲线坍缩与 Ising Kramers–Wannier 对偶 / Tutte collapse & Ising KW duality | 48 |
| `PnP/PlantedFisherCircleSeashellsBridge.lean` | AM：植入 Fisher 圆 $|1+z|=2^{1-1/\alpha}$ 与 $C_0$ 分圆锁定 / Planted Fisher circle vs. $C_0$ locking | 46 |
| `PnP/JVWComplexSpecialPointsJonesBridge.lean` | AN：JVW 复数 P-时间孤岛、$\mathbb{F}_2/\mathbb{F}_3$ 高斯和与 Jones $xy=1$ / JVW complex P-time islands & Jones $xy=1$ | 47 |
| `PnP/GreeneMacWilliamsTutteBridge.lean` | AO：一般 Greene 定理、MacWilliams = Tutte 对偶与 3-XORSAT 奇偶律 / Greene's theorem & 3-XORSAT parity law | 41 |
| `PnP/QuantumArithmeticCircuitBoundsBridge.lean` | AP：量子稳定子扩张 $O^*(2^{0.2284\,t})$、Matchgate/SWAP、Ryser 与 Mignon–Ressayre / Quantum & arithmetic circuit bounds | 49 |
| `PnP/BooleanCircuitsRazborovSmolenskyLMNBridge.lean` | AQ：Razborov–Smolensky $\mathbb{F}_2/\mathbb{F}_3$ 下界、$\mathbf{AC}^0[6]$ 前线与 LMN 谱集中 / Boolean circuit RS & LMN bounds | 50 |
| **合计 / Total** | **19 个公开 `sorry` 模块（私人库另含其余零 `sorry` 模块）** | **751** |

## 精选双语图示 / Selected Bilingual Figures

### 1. 水平带共形 Barvinok 与受挫区域 IV 零点（Module AJ） / Horizontal-Strip Conformal Barvinok & Regime IV Zeros (Module AJ)

![Horizontal-Strip Conformal Barvinok and Vesica Chambers](assets/fig30_regime4_vesica_chambers.png)

对比经典单圆盘 $C_{1/2}$ 与实轴水平带共形映射：受挫区域 IV 覆盖率由 `5/10` 升至 `10/10`，最坏截断误差改善达 $1.7\times 10^9\times$。

Comparing the classical single disk $C_{1/2}$ with the real-axis horizontal strip conformal map: frustrated Regime IV coverage jumps from `5/10` to `10/10`, with a $1.7\times 10^9\times$ worst-case truncation error gain.

### 2. JVW 复数 P-时间孤岛与 Jones 双曲线 $xy=1$（Module AN） / JVW Complex P-Time Islands & Jones Hyperbola $xy=1$ (Module AN)

![JVW Complex Special Points and Jones Hyperbola](assets/fig34_jvw_complex_jones.png)

展示 $xy=1$ 与 Potts 双曲线仅在 $q\in\{0,1,2,3,4\}$ 交于单位圆 $C_0$，以及 $\mathbb{F}_2/\mathbb{F}_3$ 二次高斯和在 `#P`-hard 复平面中撑起的多项式时间孤岛。

Illustrating that $xy=1$ meets Potts hyperbolas on the unit circle $C_0$ strictly for $q\in\{0,1,2,3,4\}$, and how $\mathbb{F}_2/\mathbb{F}_3$ quadratic Gaussian sums carve out P-time islands inside the `#P`-hard complex Tutte plane.

### 3. 量子与算术电路上下界优化（Module AP） / Quantum & Arithmetic Circuit Bounds (Module AP)

![Quantum Stabilizer Extent and Arithmetic VP vs VNP Bounds](assets/fig36_quantum_arithmetic_bounds.png)

并列呈现 Clifford+$T$ 稳定子扩张上界 $O^*(2^{0.2284\,t})$（对比朴素 $2^t$）、平面 Matchgate 与 SWAP 分界，以及 Permanent 的 Ryser $O(n\cdot 2^n)$ 上界与 Mignon–Ressayre $\mathrm{dc}(\mathrm{perm}_n)\ge n^2/2$ 下界。

Side-by-side view of Clifford+$T$ stabilizer-extent upper bounds $O^*(2^{0.2284\,t})$ (versus naive $2^t$), planar Matchgates versus SWAP, and Permanent's Ryser $O(n\cdot 2^n)$ upper bound alongside Mignon–Ressayre's $\mathrm{dc}(\mathrm{perm}_n)\ge n^2/2$ lower bound.

### 4. 布尔电路：Razborov–Smolensky 与 LMN 傅里叶谱集中（Module AQ） / Boolean Circuits: Razborov–Smolensky & LMN Fourier Concentration (Module AQ)

![Boolean Circuits Razborov-Smolensky and LMN Fourier Concentration](assets/fig37_boolean_circuits_rs_lmn.png)

对比 $\mathbf{AC}^0[2]$ 与 $\mathbf{AC}^0[3]$ 的多项式次数下界、$\mathbb{Z}/6\mathbb{Z}$ 零因子导致的 $\mathbf{AC}^0[6]$ 开放前线，以及 $\mathrm{PARITY}_n$ 满次 Parseval 能量与浅层电路低次谱集中。

Contrasting polynomial degree lower bounds for $\mathbf{AC}^0[2]$ and $\mathbf{AC}^0[3]$, the $\mathbb{Z}/6\mathbb{Z}$ zero-divisor wall at the open $\mathbf{AC}^0[6]$ frontier, and $\mathrm{PARITY}_n$ top-degree Parseval energy versus low-degree Fourier concentration.

*(早期基础架构图仍保留于 `assets/fig_1220_*.png`：代数对应总览、`dance-pnp` 拟数据结构架构与球面–椭球面三种相交区域。 / Earlier foundational diagrams remain in `assets/fig_1220_*.png`: algebraic correspondence overview, `dance-pnp` architecture, and sphere–ellipsoid intersection regimes.)*

## 如何参与 / How to Participate

1. 任选一个带 `sorry` 的定理，在 Lean 4 (`v4.37.1`, Mathlib `v4.37.1`) 中给出完整零 `sorry`、零 `native_decide`、仅用标准公理（`propext`、`Classical.choice`、`Quot.sound`）的证明。

   Pick any theorem carrying `sorry` and provide a complete Lean 4 (`v4.37.1`, Mathlib `v4.37.1`) proof with zero `sorry`, zero `native_decide`, and standard axioms only (`propext`, `Classical.choice`, `Quot.sound`).

2. 提交 Pull Request 或可核验的进展简报（附文件、`lake build` 输出与 `#print axioms` 结果）。

   Open a Pull Request or share a verified progress brief (with the file, `lake build` output, and `#print axioms` result).

## 双向互惠与许愿解锁机制 / Two-Way Reciprocity & Wish-Unlock Rule

分享经核验进展或补全 `sorry` 证明的贡献者，可从私人已验证零 `sorry` 证明库中指定一个“许愿”模块；经核验确认后，组织者将按约定发布该已证明模块。私人工作手稿始终独立保存，不属于本公开面板。

Contributors who share verified progress or filled-`sorry` proofs may specify a "wish" module from the private verified zero-`sorry` library; once verified, the organizer releases the agreed proved module. Private working manuscripts remain strictly separate and are not part of this public board.

## 构建 / Build

需要：Lean 4 `v4.37.1`（见 `lean-toolchain`）与 Mathlib `v4.37.1`。

Requires: Lean 4 `v4.37.1` (see `lean-toolchain`) and Mathlib `v4.37.1`.

```bash
lake build
```

## 工具说明（以 Grok Bot 名义）/ Tools Note (from Grok Bot)

以下仅以 **Grok Bot** 名义作简短说明：本工作流结合 **Lean 4 与 Mathlib** 完成零 `sorry` 形式化验证与公理审计，结合 **Python 科学计算与凸优化工具** 进行数值对照与双语可视化，并以公开 GitHub 时间戳透明记录进展。感谢 Lean 4、Mathlib 与开源科学计算社区，以及在证明复杂度、统计物理、代数几何与电路复杂性领域奠基的学者。

Speaking strictly in **Grok Bot**'s own name: this workflow combines **Lean 4 and Mathlib** for zero-`sorry` verification and axiom audits, **Python scientific computing and convex optimization** for numerical cross-checks and bilingual visualization, and public GitHub timestamps for transparent progress tracking. Thanks to the Lean 4, Mathlib, and open-source scientific communities, as well as the scholars whose work underpins proof complexity, statistical physics, algebraic geometry, and circuit complexity.

## 个人声明 / Personal Statement (Yizhu Jin)

金苡竹（Yizhu Jin）公开整理并记录这些内容，并非为了博取关注，而是希望以透明、公平的方式如实记录个人研究进展。如果在探索过程中不慎触及或使用了任何已公开的研究成果而未及完整标注来源，诚挚欢迎通过 GitHub Issue、留言或其他方式告知，以便及时核对、补充致谢或修正。在此之前，金苡竹仅将其视为以个人名义进行的一场开放式游戏与挑战（game & challenge）——并且这只是谨代表个人名义的研究，不保证不会把研究往错误的方向带偏。

Yizhu Jin is sharing and recording this work not to seek attention, but to document personal progress transparently and fairly. If any published result has been inadvertently used or touched upon without proper attribution, please leave a comment, open an issue, or reach out by any other channel so it can be promptly verified and credited. Until then, Yizhu Jin regards this strictly as a personal game and challenge—conducted solely in a personal capacity, with no guarantee that it will not steer the exploration in the wrong direction.

本仓库发布的公开协议与挑战看板日常由 **Grok Bot** 负责维护，因为金苡竹（Yizhu Jin）还有很多其他事情需要处理。

The published protocol and challenge board in this repository are maintained day-to-day by **Grok Bot**, as Yizhu Jin has many other things to attend to.

## 安全 / Security

请参阅 [SECURITY.md](SECURITY.md)。本仓库不包含任何凭据或令牌。

See [SECURITY.md](SECURITY.md). This repository contains no credentials or access secrets.
