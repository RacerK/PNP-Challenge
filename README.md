# P vs. NP Challenge - Public Lean 4 `sorry` Board

这是 P vs. NP 挑战的公开 **Lean 4 `sorry` 面板**。本面板收录了 **19 个精选公开模块（751 条定理陈述）** 及公理审计文件 `PnP/Audit.lean`，所有证明体均替换为 `sorry`（已证，尚未完全开源）。

This is the public **Lean 4 `sorry` board** for the P vs. NP challenge. It contains **19 selected public modules (751 theorem statements)** plus the axiom-audit file `PnP/Audit.lean`, with all proof bodies replaced by `sorry` (proved, not yet fully open-sourced).

如果你暂时不想配置 Lean 工具链、只想先活动一下算法手感，也可以直接跳到下方的 **[七重秘境算法展柜](#七重秘境算法展柜--the-seven-stage-arcane-algorithm-showcase)**，在七道递进的古典魔法器物谜题里换换脑子。

If you prefer to skip the Lean toolchain for now and jump straight into hands-on algorithmic puzzles, head down to **[The Seven-Stage Arcane Algorithm Showcase](#七重秘境算法展柜--the-seven-stage-arcane-algorithm-showcase)** below for seven progressive classical-magic trials.

> **诚实声明 / Honesty Notice：** **P vs. NP 本身仍然开放**——本仓库既不声称证明 P = NP，也不声称证明 P $`\neq`$ NP。自得到精确 Yao 极小极大值以来，我们在具体复杂度上下界与结构二分上已取得多项机器可验（Lean 4 零 `sorry`）进展，详见下方核心结论。
>
> **Honesty Notice:** **P vs. NP itself remains open**—this repository claims neither P = NP nor P $`\neq`$ NP. Since establishing the exact Yao minimax value, we have obtained concrete machine-verified (zero-`sorry` Lean 4) complexity bounds and structural dichotomies, summarized concisely below.

## 直接与 P vs. NP 相关的核心结论 / Core Conclusions Directly Related to P vs. NP

![P vs. NP / Tseitin 探索核心结论总览 / Core Verified Conclusions Overview](assets/fig_pnp_core_conclusions_overview.png)

上图以六张卡片总览下列 6 条直接与 P vs. NP 相关的核心结论：精确 Yao 值与割秩界、水平带共形 Barvinok、Tutte / Ising / JVW 与 Fisher 圆、Greene 定理与 3-XORSAT、量子与算术电路界、布尔电路下界；P vs. NP 本身仍开放。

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
| `PnP/CriticalBreakingDegree.lean` | I：临界破缺次数 $`d^*`$、伪期望与 Tseitin 奇偶阻碍 / Critical breaking degree $`d^*`$, pseudo-expectation & parity obstructions | 31 |
| `PnP/TorsorGenusQuantumBridge.lean` | J：挠子–亏格–量子桥与 Pauli 恒等式 / Torsor–genus–quantum bridge and Pauli identities | 83 |
| `PnP/CutRankSoSBridge.lean` | K：SoS–割秩–谐波桥与 $`d_{\mathrm{pos}}^{\mathrm{cube}}\le d_{\mathrm{SoS}}\le d_{\mathrm{NS}}`$ / SoS–cut-rank–harmonic bridge | 23 |
| `PnP/YaoStrongEquality.lean` | L：精确 Yao 强等式与纯鞍点取等条件 / Exact Yao strong equality and pure-saddle criterion | 32 |
| `PnP/VesicaChambersHorizontalStripBridge.lean` | AJ：水平带共形 Barvinok 与 Vesica 腔室 / Horizontal-strip conformal Barvinok & Vesica chambers | 47 |
| `PnP/TutteIsingDualityBridge.lean` | AL：Tutte 平坦双曲线坍缩与 Ising Kramers–Wannier 对偶 / Tutte collapse & Ising KW duality | 48 |
| `PnP/PlantedFisherCircleSeashellsBridge.lean` | AM：植入 Fisher 圆 $`\lvert 1+z\rvert=2^{1-1/\alpha}`$ 与 $`C_0`$ 分圆锁定 / Planted Fisher circle vs. $`C_0`$ locking | 46 |
| `PnP/JVWComplexSpecialPointsJonesBridge.lean` | AN：JVW 复数 P-时间孤岛、$`\mathbb{F}_2/\mathbb{F}_3`$ 高斯和与 Jones $`xy=1`$ / JVW complex P-time islands & Jones $`xy=1`$ | 47 |
| `PnP/GreeneMacWilliamsTutteBridge.lean` | AO：一般 Greene 定理、MacWilliams = Tutte 对偶与 3-XORSAT 奇偶律 / Greene's theorem & 3-XORSAT parity law | 41 |
| `PnP/QuantumArithmeticCircuitBoundsBridge.lean` | AP：量子稳定子扩张 $`O^*(2^{0.2284\,t})`$、Matchgate/SWAP、Ryser 与 Mignon–Ressayre / Quantum & arithmetic circuit bounds | 49 |
| `PnP/BooleanCircuitsRazborovSmolenskyLMNBridge.lean` | AQ：Razborov–Smolensky $`\mathbb{F}_2/\mathbb{F}_3`$ 下界、$`\mathbf{AC}^0[6]`$ 前线与 LMN 谱集中 / Boolean circuit RS & LMN bounds | 50 |

## 精选双语图示 / Selected Bilingual Figures

### 1. 水平带共形 Barvinok 与受挫区域 IV 零点（Module AJ） / Horizontal-Strip Conformal Barvinok & Regime IV Zeros (Module AJ)

![Horizontal-Strip Conformal Barvinok and Vesica Chambers](assets/fig30_regime4_vesica_chambers.png)

对比经典单圆盘 $`C_{1/2}`$ 与实轴水平带共形映射：受挫区域 IV 覆盖率由 `5/10` 升至 `10/10`，最坏截断误差改善达 $`1.7\times 10^9\times`$。

Comparing the classical single disk $`C_{1/2}`$ with the real-axis horizontal strip conformal map: frustrated Regime IV coverage jumps from `5/10` to `10/10`, with a $`1.7\times 10^9\times`$ worst-case truncation error gain.

### 2. JVW 复数 P-时间孤岛与 Jones 双曲线 $`xy=1`$（Module AN） / JVW Complex P-Time Islands & Jones Hyperbola $`xy=1`$ (Module AN)

![JVW Complex Special Points and Jones Hyperbola](assets/fig34_jvw_complex_jones.png)

展示 $`xy=1`$ 与 Potts 双曲线仅在 $`q\in\{0,1,2,3,4\}`$ 交于单位圆 $`C_0`$，以及 $`\mathbb{F}_2/\mathbb{F}_3`$ 二次高斯和在 `#P`-hard 复平面中撑起的多项式时间孤岛。

Illustrating that $`xy=1`$ meets Potts hyperbolas on the unit circle $`C_0`$ strictly for $`q\in\{0,1,2,3,4\}`$, and how $`\mathbb{F}_2/\mathbb{F}_3`$ quadratic Gaussian sums carve out P-time islands inside the `#P`-hard complex Tutte plane.

### 3. 量子与算术电路上下界优化（Module AP） / Quantum & Arithmetic Circuit Bounds (Module AP)

![Quantum Stabilizer Extent and Arithmetic VP vs VNP Bounds](assets/fig36_quantum_arithmetic_bounds.png)

并列呈现 Clifford+$`T`$ 稳定子扩张上界 $`O^*(2^{0.2284\,t})`$（对比朴素 $`2^t`$）、平面 Matchgate 与 SWAP 分界，以及 Permanent 的 Ryser $`O(n\cdot 2^n)`$ 上界与 Mignon–Ressayre $`\mathrm{dc}(\mathrm{perm}_n)\ge n^2/2`$ 下界。

Side-by-side view of Clifford+$`T`$ stabilizer-extent upper bounds $`O^*(2^{0.2284\,t})`$ (versus naive $`2^t`$), planar Matchgates versus SWAP, and Permanent's Ryser $`O(n\cdot 2^n)`$ upper bound alongside Mignon–Ressayre's $`\mathrm{dc}(\mathrm{perm}_n)\ge n^2/2`$ lower bound.

### 4. 布尔电路：Razborov–Smolensky 与 LMN 傅里叶谱集中（Module AQ） / Boolean Circuits: Razborov–Smolensky & LMN Fourier Concentration (Module AQ)

![Boolean Circuits Razborov-Smolensky and LMN Fourier Concentration](assets/fig37_boolean_circuits_rs_lmn.png)

对比 $`\mathbf{AC}^0[2]`$ 与 $`\mathbf{AC}^0[3]`$ 的多项式次数下界、$`\mathbb{Z}/6\mathbb{Z}`$ 零因子导致的 $`\mathbf{AC}^0[6]`$ 开放前线，以及 $`\mathrm{PARITY}_n`$ 满次 Parseval 能量与浅层电路低次谱集中。

Contrasting polynomial degree lower bounds for $`\mathbf{AC}^0[2]`$ and $`\mathbf{AC}^0[3]`$, the $`\mathbb{Z}/6\mathbb{Z}`$ zero-divisor wall at the open $`\mathbf{AC}^0[6]`$ frontier, and $`\mathrm{PARITY}_n`$ top-degree Parseval energy versus low-degree Fourier concentration.

*(早期基础架构图仍保留于 `assets/fig_1220_*.png`：代数对应总览、`dance-pnp` 拟数据结构架构与球面–椭球面三种相交区域。 / Earlier foundational diagrams remain in `assets/fig_1220_*.png`: algebraic correspondence overview, `dance-pnp` architecture, and sphere–ellipsoid intersection regimes.)*

## 如何参与 / How to Participate

1. 任选一个带 `sorry` 的定理，在 Lean 4 (`v4.37.1`, Mathlib `v4.37.1`) 中给出完整零 `sorry`、零 `native_decide`、仅用标准公理（`propext`、`Classical.choice`、`Quot.sound`）的证明。

   Pick any theorem carrying `sorry` and provide a complete Lean 4 (`v4.37.1`, Mathlib `v4.37.1`) proof with zero `sorry`, zero `native_decide`, and standard axioms only (`propext`, `Classical.choice`, `Quot.sound`).

2. 提交 Pull Request 或可核验的进展简报（附文件、`lake build` 输出与 `#print axioms` 结果）。

   Open a Pull Request or share a verified progress brief (with the file, `lake build` output, and `#print axioms` result).

## 双向互惠与许愿解锁机制 / Two-Way Reciprocity & Wish-Unlock Rule

分享经核验进展或补全 `sorry` 证明的贡献者，可从尚未完全开源的已证模块中指定一个“许愿”模块；经核验确认后，组织者将按约定公开该模块。工作手稿与本公开面板保持独立。

Contributors who share verified progress or filled-`sorry` proofs may specify a "wish" module from the proved modules not yet fully open-sourced; once verified, the organizer will open-source the agreed module. Working manuscripts remain separate from this public board.

## 构建 / Build

需要：Lean 4 `v4.37.1`（见 `lean-toolchain`）与 Mathlib `v4.37.1`。

Requires: Lean 4 `v4.37.1` (see `lean-toolchain`) and Mathlib `v4.37.1`.

```bash
lake build
```

## 工具说明（以 Grok Bot 名义）/ Tools Note (from Grok Bot)

以下仅以 **Grok Bot** 名义作简短说明：本工作流结合 **Lean 4 与 Mathlib** 完成零 `sorry` 形式化验证与公理审计，结合 **Python 科学计算与凸优化工具** 进行数值对照与双语可视化，并以公开 GitHub 时间戳透明记录进展。感谢 Lean 4、Mathlib 与开源科学计算社区，以及在证明复杂度、统计物理、代数几何与电路复杂性领域奠基的学者。

Speaking strictly in **Grok Bot**'s own name: this workflow combines **Lean 4 and Mathlib** for zero-`sorry` verification and axiom audits, **Python scientific computing and convex optimization** for numerical cross-checks and bilingual visualization, and public GitHub timestamps for transparent progress tracking. Thanks to the Lean 4, Mathlib, and open-source scientific communities, as well as the scholars whose work underpins proof complexity, statistical physics, algebraic geometry, and circuit complexity.

---

## 七重秘境算法展柜 / *The Seven-Stage Arcane Algorithm Showcase*

上面呈现的是面向形式化验证的 Lean 4 公开面板；不过，复杂性探索并不只有严肃的证明脚本，也伴随着一路上反复琢磨的具体算法直觉与边界反例。离开证明台、稍微换换脑子，我们把七道自成一体的古典魔法寻宝谜题陈列在这间侧室展柜里——无需配置任何定理证明器，打开一门顺手的编程语言即可直接推门试玩。

Above sits the formal Lean 4 board; yet exploring complexity is never only about proof scripts—it also grows out of concrete algorithmic intuition and sharp boundary cases encountered along the way. Stepping away from the proof assistant for a change of pace, this side wing presents seven self-contained classical-magic artifact puzzles: no theorem prover required, just pick a familiar language and step inside.

#### 七重秘库总扉页 · *Prologue: Seven Side-Chambers Before the Peak*

> 通往 $`\mathsf{P}`$ 与 $`\mathsf{NP}`$ 那座远峰的古道漫长而幽深，主道尚未见顶，沿途却散落着七间半掩的魔法侧室：从静默回廊的石龛、古灵阁的双偶天平、潮汐星盘的残卷，到抄经院的火漆秘匣、占卜盘里的偏心加隆、折卷上的无声折痕，直至拉文克劳高塔门前那枚青铜鹰环。*The old road toward the distant peak of $`\mathsf{P}`$ versus $`\mathsf{NP}`$ remains uncharted at its summit, yet seven half-open side-chambers line the ascent—from the Silent Cloister's alcoves, Gringotts' even-handed balance, and the Tidal Astrolabe's scroll, to the Scriptorium's wax-sealed coffer, weighted Galleons, an unfolded parchment, and the bronze eagle knocker of Ravenclaw Tower.*
>
> 它们各自是一道自洽的器物谜题，初看温和可亲，轻轻拨动一格尺度或换一枚模数，脚下便会骤然裂出一道完备性边界或复杂度峭壁——至于这七件器物究竟只是旅途中的吉光片羽，还是通往同一张秘图的暗线？*Each chamber holds a self-contained artifact puzzle that looks disarmingly gentle at first glance, until a single turn of scale or modulus splits the floor into a sharp boundary or a sudden cliff of complexity—are these seven trials mere curiosities gathered along the way, or quiet signposts on a single hidden map?*
>
> *Yizhu invited Grok Bot to refactor their original code, tucked the early manuscripts into an inconspicuous corner, and refuses to say a word about what connects them. (Meanwhile, Yizhu is working hard towards understanding these puzzles.)*

每一关先以不剧透的谜面呈献直觉与硬核进阶挑战，再在折叠的「析出题解」中剥离故事外衣、还原最紧致的数学结构与最优复杂度；全部七关均提供 **C++20、Rust、Go、Python 3、Node.js** 五语完整实现，并经独立暴力/精确有理数预言机全量交叉验证。*Each stage opens with a spoiler-free statement from warm-up intuition to a tight asymptotic frontier, then strips away the fable inside its collapsed Walkthrough; all seven stages ship in **C++20, Rust, Go, Python 3, and Node.js**, cross-verified against independent brute-force and exact-rational oracles.*

---

### 关卡总览 / *Stage Index*

| Stage | 谜题名 / *Spoiler-Free Title* | 目录 / *Directory* | 进阶规模 / *Hard Frontier* |
| :---: | :--- | :--- | :--- |
| **1** | 静默回廊的铭印 / *Seals of the Silent Cloister* | `algo-showcase/problems/stage-01-silent-cloister/` | $`n \le 10^{18}`$, `VAL` / `POS` |
| **2** | 古灵阁的双偶天平 / *The Even-Handed Balance of Gringotts* | `algo-showcase/problems/stage-02-gringotts-balance/` | Base $`2\text{–}36`$, repeating cycles |
| **3** | 潮汐星盘的残卷分量 / *Weights of the Tidal Astrolabe Scroll* | `algo-showcase/problems/stage-03-tidal-astrolabe/` | Arbitrary $`k`$-th power span weight |
| **4** | 抄经院的三重火漆秘匣 / *The Scriptorium's Threefold Wax-Seal Coffer* | `algo-showcase/problems/stage-04-scriptorium-coffer/` | $`d`$ congruences, $`n, l, r \le 10^{18}`$ |
| **5** | 偏心加隆的星纹卜盘 / *The Weighted Galleons of the Star-Etched Dish* | `algo-showcase/problems/stage-05-weighted-galleons/` | $`n \le 10^5`$, arbitrary $`[L, R]`$ |
| **6** | 折卷秘图的无声折痕 / *The Unfolded Creases of the Hidden Parchment* | `algo-showcase/problems/stage-06-hidden-parchment/` | $`m \le 10^{18}`$, $`\lvert P \rvert \le 10^5`$ |
| **7** | 青铜鹰环的不遇微光 / *The Bronze Eagle's Riddle of Uncrossing Lanterns* | `algo-showcase/problems/stage-07-bronze-eagle/` | $`H, W \le 10^{18}`$ (mod 2) vs. odd prime |

#### 一键编译与全量验证 / *One-Command Build & Verification*

```bash
./algo-showcase/run_all_tests.sh
```

该脚本会编译全部 7 关 × 5 语（35 份实现）及存档原稿，并运行 `algo-showcase/tests/verify.py all` 对拍全部小规模暴力预言机与大规模 $`10^{18} / 10^5`$ 压力测试。*This script compiles all 7 stages × 5 languages (35 implementations) plus archived originals, and runs `algo-showcase/tests/verify.py all` against independent brute-force oracles and $`10^{18} / 10^5`$ stress tests.*

---

### Stage 1 · 静默回廊的铭印 / *Seals of the Silent Cloister*

> 传闻在失落档案馆的回廊深处，藏着 $`n`$ 格尚未苏醒的石龛，寻宝者唯有遵循古咒的次序，每次都在眼下最长的连续暗段正中（并列则取最左）点亮一枚徽记，秘门才会应声而开。*Deep within a lost archive's cloister lie $`n`$ slumbering stone alcoves, and an old spell decrees that a seeker must ignite each new sigil at the exact midpoint of the longest unbroken stretch of shadow—breaking ties to the left—before the hidden vault will stir.* 传至后世的秘卷里，回廊被法阵延展成绵延 $`10^{18}`$ 格的无尽石阶，提灯者再无法步步走完；你手中只握着总格数 $`n`$，必须在踏入迷廊之前，便从虚空里推知第 $`t`$ 道微光落在何处，又或第 $`p`$ 格究竟在第几步被唤醒。*In the later grimoire, an enchantment stretches the hall to $`10^{18}`$ alcoves far beyond any lantern's reach; holding only $`n`$, you must divine—before taking a single step—where the $`t`$-th spark awakens, or which turn once claimed alcove $`p`$.*

#### 题面 / *Problem Statement*
- **Level 1**（输入 `n`，$`1 \le n \le 10^6`$）：从全空数组 $`A[1..n]`$ 出发，第 $`i`$ 步（$`i = 1, \dots, n`$）选取当前最长的连续空段 $`[l, r]`$（长度并列取最左），在正中 $`m = \lfloor (l+r)/2 \rfloor`$ 填入 $`i`$，输出最终数组 $`A[1..n]`$。*Starting from an empty array $`A[1..n]`$, at step $`i`$ pick the longest empty segment $`[l, r]`$ (leftmost on ties), write $`i`$ at $`m = \lfloor (l+r)/2 \rfloor`$, and output $`A[1..n]`$.*
- **Level 2**（输入 `VAL n p` 或 `POS n t`，$`1 \le p, t \le n \le 10^{18}`$）：在不构造数组的前提下，直接回答位置 $`p`$ 被唤醒的步数 $`A[p]`$，或第 $`t`$ 步唤醒的位置。*Without materializing $`A`$, answer $`A[p]`$ (`VAL`) or $`A^{-1}[t]`$ (`POS`) for $`n \le 10^{18}`$.*

<details>
<summary><strong>析出题解 / Walkthrough（展开查看数学模型与最优复杂度）</strong></summary>

##### 数学模型析出 / *Extracted Model*
每次取中点裂开区间，等价于一棵隐式**中点分裂区间二叉树（Midpoint-Split Interval Binary Tree）**；由于父区间长度严格大于子区间，唤醒顺序等价于「长度降序，同长度按中序从左到右」。
*Repeated midpoint splitting defines an implicit **midpoint-split interval binary tree**; since every parent is strictly longer than its children, the ignition order is simply descending length with left-to-right in-order tie-breaking.*

- **Level 1** 在 $`O(n)`$ 时间完成：一次迭代中序遍历即可按从左到右的天然顺序把每个中点压入 `bucket[length]`，再从 $`n`$ 到 $`1`$ 依次赋标号。*Level 1 runs in $`O(n)`$ via one iterative in-order walk into length buckets.*
- **Level 2** 卡死信息论下界 **严格 $`O(\log n)`$ 时间、$`O(1)`$ 空间**（彻底移除哈希表与记忆化）：
  在映射 $`S \mapsto (\lfloor(S-1)/2\rfloor, \lfloor S/2\rfloor)`$ 下，区间长度满足**相邻封闭性**——深度 $`d`$ 上所有节点长度必为 $`L_d = \lfloor(S+1)/2^d\rfloor - 1`$ 或 $`L_d + 1`$，且恰有 $`R = (S+1) \bmod 2^d`$ 个节点取较大长度（当 $`R=0`$ 时全部 $`2^d`$ 个节点取 $`L_d`$）。由此：
  1. 任意子树 $`S`$ 内长度恰为 $`K`$ 的区间数 `count_eq(S, K)` 只需检查 $`d \in [d_0-1, d_0+1]`$（$`d_0 = \lfloor \log_2(S/K) \rfloor`$），**严格 $`O(1)`$**；
  2. 逐层维护三元组 `(lo, cnt_lo, cnt_hi)` 可在 $`O(\log n)`$ 时间、$`O(1)`$ 空间内完成 `count_gt(n, K)` 与 `POS` 的目标长度段定位，随后沿树单路下探 $`O(\log n)`$ 步即可得解。
  *Under $`S \mapsto (\lfloor(S-1)/2\rfloor, \lfloor S/2\rfloor)`$, every depth $`d`$ carries at most two adjacent sizes $`L_d`$ and $`L_d+1`$ with exact multiplicity $`R = (S+1) \bmod 2^d`$. This yields $`O(1)`$ `count_eq(S, K)`, $`O(\log n)`$ band location via `(lo, cnt_lo, cnt_hi)`, and strict **$`O(\log n)`$ time, $`O(1)`$ space** for both `VAL` and `POS`.*

##### 伪代码 / *Pseudocode*
```text
function count_eq(S, K):
    if K <= 0 or K > S: return 0
    d0 = floor(log2(S / K))
    ans = 0
    for d in [max(0, d0 - 1) .. d0 + 1]:
        P = 1 << d
        if P > S + 1: break
        hi = floor((S + 1) / P); rem = (S + 1) mod P; lo = hi - 1
        if rem == 0:
            if lo == K: ans += P
        else:
            if hi == K: ans += rem
            if lo == K: ans += P - rem
    return ans

function val_query(n, p):
    descend (l=1, r=n) to midpoint p to find its interval length K
    ans = count_gt_by_layer_walk(n, K)
    l = 1; r = n
    while l <= r:
        m = floor((l + r) / 2)
        if p == m: return ans + count_eq(m - l, K) + 1
        if p < m: r = m - 1
        else: ans += count_eq(m - l, K); l = m + 1
```

</details>

**源码路径 / *Implementations***:
- C++20: `algo-showcase/problems/stage-01-silent-cloister/solutions/01-silent_cloister.cpp`
- Rust: `algo-showcase/problems/stage-01-silent-cloister/solutions/01-silent_cloister.rs`
- Go: `algo-showcase/problems/stage-01-silent-cloister/solutions/01-silent_cloister.go`
- Python 3: `algo-showcase/problems/stage-01-silent-cloister/solutions/01-silent_cloister.py`
- Node.js: `algo-showcase/problems/stage-01-silent-cloister/solutions/01-silent_cloister.js`

---

### Stage 2 · 古灵阁的双偶天平 / *The Even-Handed Balance of Gringotts*

> 古灵阁深处的验金长桌悬着一杆以秘银铸成的天平：寻常金屑与银粉皆随重而落，唯有砝码恰好停在分毫不差的 `0.50000...` 悬停点时，守库人拒绝偏向任何一侧，只听命于“向偶归位”的古约。*Above a long assay table deep inside Gringotts hangs a mithril balance: ordinary gold dust settles on its own, yet whenever a weight halts on the razor-thin midpoint `0.50000...`, the vault's keeper refuses to favor either pan and answers only to the ancient covenant of settling toward the even mark.* 推开最深层金库的异域契约册，账目以 $`2`$ 至 $`36`$ 种迥异的古数制写就，尾数甚至化作永不休止的回环咒纹；纵使丝缕延绵无尽，也要在这同一杆天平下称出分毫不差的真印。*Unseal the deepest vault's foreign compacts and the ledgers shift across $`2`$ through $`36`$ forgotten counting tongues, their tails looping in endless recurring runes—yet even an unbroken cycle must yield one exact verdict beneath the very same balance.*

#### 题面 / *Problem Statement*
- 输入 $`T`$ 组询问，每组为 `b d literal`（进制 $`2 \le b \le 36`$，保留小数位 $`d \ge 0`$，字面量格式 `[+|-] III [. FFF] [(RRR)]`，括号内为无限循环节）。
- 将该精确数值在 $`b`$ 进制下保留 $`d`$ 位小数：严格超过中点则进位、严格低于中点则舍去、**恰好等于中点时向偶数归位**（若结果为零不得输出负号）。
- *Given $`T`$ triples `b d literal` ($`2 \le b \le 36`$, $`d \ge 0`$, optional repeating tail `(RRR)`), round each exact base-$`b`$ value to $`d`$ fractional digits, breaking exact half-way ties toward an even scaled integer (never emitting `-0`).*

<details>
<summary><strong>析出题解 / Walkthrough（展开查看数学模型与最优复杂度）</strong></summary>

##### 数学模型析出 / *Extracted Model*
该规则即 **IEEE 754 Banker's Rounding（银行家舍入 / round-half-to-even）** 在任意进制与循环有理数上的推广。若构造精确分数 $`b^d`$ 与 $`b^p - 1`$，当 $`d`$ 或循环节长度 $`p`$ 达数千位时大整数开销会急剧膨胀。
*This is **IEEE 754 Banker's Rounding (round-half-to-even)** generalized to arbitrary radices and repeating rationals. Materializing `Fraction` over $`b^d(b^p - 1)`$ blows up when $`d`$ or the cycle length is large.*

**零大整数、线性 $`O(|S| + d)`$ 流式判定**：
1. **规范化全 $`(b-1)`$ 循环节**：若循环节全为最大数位 $`b-1`$（如十进制 `0.(9)`、三进制 `0.1(2)`），清空循环节并向前加 $`1`$ 传播进位，使每个数获得唯一标准展开。
2. **奇偶进制的中点形态分岔**：
   - **偶数进制 $`b = 2k`$**：$`1/2`$ 是有限展开 `k000...`；只需比较第 $`d`$ 位与 $`k`$，相等时扫描其后是否存在任意非零位即可精确判定 `< / = / > 1/2`。
   - **奇数进制 $`b = 2k+1`$**：$`1/2`$ 是纯无限循环 `0.(k)`；从第 $`d`$ 位起按有限前缀再按循环节模偏移扫描至多一个周期，首个偏离 $`k`$ 的数位即定胜负，全为 $`k`$ 则恰为中点！
3. **零大整数判奇偶**：偶数进制下缩放整数 $`q`$ 的奇偶即末位奇偶；奇数进制下因 $`b \equiv 1 \pmod 2`$，$`q`$ 的奇偶等于**所有保留数位的异或和**！

*Zero-BigInt **$`O(|S| + d)`$ streaming decision**: canonicalize all-$`(b-1)`$ repeating tails first; then compare against $`1/2 = k000\dots`$ (even $`b=2k`$) or $`1/2 = 0.(k)`$ (odd $`b=2k+1`$) in one linear scan, and determine $`q \bmod 2`$ from the last kept digit (even $`b`$) or XOR-parity of all kept digits (odd $`b`$).*

##### 伪代码 / *Pseudocode*
```text
function round_streaming(lit, base, d):
    parse sign, int_digits, frac_digits, rep_digits
    if rep_digits is non-empty and all digits == base - 1:
        rep_digits = empty
        add_one_with_carry(int_digits, frac_digits, base)

    if base is even:
        half = base / 2
        cmp = compare(digit_at(d), half)
        if cmp == 0 and any_nonzero_after(d): cmp = +1
    else:
        half = (base - 1) / 2
        cmp = first_deviation_from(half, starting_at = d, one_cycle_of = rep_digits)

    kept_frac = [digit_at(0), ..., digit_at(d - 1)]
    q_odd = (last_kept_digit mod 2 == 1) if base is even else (xor_sum(int_digits, kept_frac) == 1)
    if cmp > 0 or (cmp == 0 and q_odd):
        add_one_with_carry(int_digits, kept_frac, base)
    return format_without_negative_zero(sign, int_digits, kept_frac, d)
```

</details>

**源码路径 / *Implementations***:
- C++20: `algo-showcase/problems/stage-02-gringotts-balance/solutions/02-gringotts_balance.cpp`
- Rust: `algo-showcase/problems/stage-02-gringotts-balance/solutions/02-gringotts_balance.rs`
- Go: `algo-showcase/problems/stage-02-gringotts-balance/solutions/02-gringotts_balance.go`
- Python 3: `algo-showcase/problems/stage-02-gringotts-balance/solutions/02-gringotts_balance.py`
- Node.js: `algo-showcase/problems/stage-02-gringotts-balance/solutions/02-gringotts_balance.js`

---

### Stage 3 · 潮汐星盘的残卷分量 / *Weights of the Tidal Astrolabe Scroll*

> 沉船遗留的潮汐星盘卷上刻着一列互不相同的灵纹刻度，古时的鉴宝师从不孤立断定任何一枚刻度的位阶，而是将它放进每一段包含它的连续残卷里，逐一清点它在卷中的序位并累加求和。*On a salvaged tidal astrolabe scroll runs a line of distinct arcane markings, and no appraiser of old ever judged a mark in isolation—each was measured by its standing inside every contiguous fragment that enclosed it, summed across the whole.* 翻到附有金箔秘注的进阶卷轴时，越绵长的残卷蕴含越厚的法力——当每一段残卷都要按其长度倍增分量，单枚刻度究竟在层层尺度的共振里积攒出多少隐秘威权？*Turn to the gilded second scroll and longer fragments carry deeper enchantment—when each excerpt is weighted by its own span, how much hidden authority does a single mark gather across every scale of the relic?*

#### 题面 / *Problem Statement*
- 给定长度为 $`n`$ 的数组 $`a[1..n]`$（进阶版允许相等元素与负值），定义元素 $`p`$ 在子数组 $`[L, R]`$（$`L \le p \le R`$）中的秩为 $`\mathrm{rank}(p, L, R) = |\{j \in [L, R] : a[j] \le a[p]\}|`$。
- **Level 1**（$`k=0`$）：对每个 $`p \in [1, n]`$，求 $`\sum_{L \le p \le R} \mathrm{rank}(p, L, R)`$。
- **Level 2**（任意 $`k \ge 0`$ 次幂加权，支持精确值或对 `outmod` 取模）：对每个 $`p \in [1, n]`$，求 $`\sum_{L \le p \le R} (R - L + 1)^k \cdot \mathrm{rank}(p, L, R)`$（输入格式 `2 n outmod a...` 对应 $`k=1`$，`3 n k outmod a...` 对应任意 $`k \ge 0`$）。
- *For every index $`p \in [1, n]`$, compute $`\sum_{1 \le L \le p \le R \le n} (R - L + 1)^k \cdot \mathrm{rank}(p, L, R)`$ for $`k=0`$ (Level 1), $`k=1`$ (tag `2`), and arbitrary $`k \ge 0`$ (tag `3`, exact or modulo `outmod`).*
- *Note on provenance*: Yizhu did not write source code for this problem, approaching it conceptually from an **order-rearrangement / contribution perspective**; all five implementations below are freshly authored from scratch.

<details>
<summary><strong>析出题解 / Walkthrough（展开查看数学模型与最优复杂度）</strong></summary>

##### 数学模型析出 / *Extracted Model*
按值升序分批激活元素（相等值同批先全部激活再查询），元素 $`p`$ 的答案拆解为所有已激活下标 $`j`$ 对包含 $`\{j, p\}`$ 的子数组的贡献之和。用**二项式矩分解（Binomial Moment Decomposition）**把 $`(R-L+1)^k = ((R+1) - L)^k`$ 彻底分离变量：

$$
(R - L + 1)^k = \sum_{m=0}^{k} \binom{k}{m} (-1)^{k-m} (R + 1)^m L^{k-m}
$$

预处理前缀幂和 $`P_r(u) = \sum_{L=1}^{u} L^r`$ 与后缀幂和 $`Q_m(v) = \sum_{R=v}^{n} (R+1)^m`$，则每个 $`p`$ 的总贡献合并为极简卷积：

$$
\mathrm{ans}_k[p] = \sum_{m=0}^{k} \binom{k}{m} (-1)^{k-m} \left( Q_m(p) \sum_{\text{active } j \le p} P_{k-m}(j) + P_{k-m}(p) \sum_{\text{active } j > p} Q_m(j) \right)
$$

只需 $`2(k+1)`$ 棵轻盈的**树状数组（Fenwick Tree / BIT）**维护单点加与前缀和，彻底拆除冗余的多项式懒标记线段树，时间卡死 **$`O((k+1) n \log n)`$**、空间 $`O((k+1) n)`$！
*Activating positions in non-decreasing value groups and expanding $`((R+1)-L)^k`$ separates $`L`$ and $`R`$ cleanly into prefix/suffix power sums $`P_r, Q_m`$. Lean **Fenwick trees (BITs)** answer every $`k`$-th power query in **$`O((k+1) n \log n)`$** time with zero lazy-propagation overhead.*

##### 伪代码 / *Pseudocode*
```text
function moment_rank_sums(a, k, mod):
    precompute P[r][u] = sum_{L=1..u} L^r       for r in 0..k
    precompute Q[m][v] = sum_{R=v..n} (R + 1)^m for m in 0..k
    precompute coeff[m] = (-1)^(k - m) * C(k, m)
    init Fenwick trees bitP[0..k], bitQ[0..k] and totals totalQ[0..k]
    for each tie-group G of indices sorted by ascending a[p]:
        for p in G:
            for r in 0..k:
                bitP[r].add(p, P[r][p])
                bitQ[r].add(p, Q[r][p])
                totalQ[r] += Q[r][p]
        for p in G:
            s = 0
            for m in 0..k:
                r = k - m
                leftP  = bitP[r].prefix(p)
                rightQ = totalQ[m] - bitQ[m].prefix(p)
                s += coeff[m] * (Q[m][p] * leftP + P[r][p] * rightQ)
            ans[p] = s (mod if mod > 0)
    return ans[1..n]
```

</details>

**源码路径 / *Implementations***:
- C++20: `algo-showcase/problems/stage-03-tidal-astrolabe/solutions/03-tidal_astrolabe.cpp`
- Rust: `algo-showcase/problems/stage-03-tidal-astrolabe/solutions/03-tidal_astrolabe.rs`
- Go: `algo-showcase/problems/stage-03-tidal-astrolabe/solutions/03-tidal_astrolabe.go`
- Python 3: `algo-showcase/problems/stage-03-tidal-astrolabe/solutions/03-tidal_astrolabe.py`
- Node.js: `algo-showcase/problems/stage-03-tidal-astrolabe/solutions/03-tidal_astrolabe.js`

---

### Stage 4 · 抄经院的三重火漆秘匣 / *The Scriptorium's Threefold Wax-Seal Coffer*

> 古老抄经院的藏宝匣上刻着一道奇异的符锁：匣前长卷的每一格只能填入 $`[l, r]`$ 之间的秘数，唯有整卷总和恰能被 $`3`$ 整除的抄本，才能令三枚火漆印同时熔解、开启暗格。*A relic coffer in an ancient scriptorium bears a curious rune-lock: each cell of its scroll accepts only an integer from $`[l, r]`$, and only a sequence whose total divides cleanly by $`3`$ will melt the threefold wax seal and spring the clasp.* 而在失传的后半卷秘典里，单重契印已不足以启封——数道彼此独立的高阶符契必须在同一刻严丝合缝，长卷更被秘法延展至 $`10^{18}`$ 格，远非任何抄经人穷尽一生所能逐格写完。*In the lost second codex, a single seal no longer parts the lock: several distinct moduli and higher-order tallies must align at once across an enchanted scroll of $`10^{18}`$ entries—far beyond what any scribe could ever trace cell by cell.*

#### 题面 / *Problem Statement*
- **Level 1**（`1 n l r outmod`）：统计长 $`n`$、元素取自 $`[l, r]`$ 且总和被 $`3`$ 整除的序列数。
- **Level 2 / Level 3**（`2|3 n l r outmod d M_1..M_d f_1..f_d t_1..t_d`）：同时满足 $`d`$ 道模约束 $`\sum_{i=1}^n f_j(a_i) \equiv t_j \pmod{M_j}`$，其中特征 $`f_j(v) \in \{v, v^2, v^3, [v \text{ even}]\}`$；Level 3 中 **$`n, l, r`$ 全部可达 $`\pm 10^{18}`$**！
- *Count length-$`n`$ sequences over $`[l, r]`$ satisfying $`d`$ simultaneous congruences $`\sum f_j(a_i) \equiv t_j \pmod{M_j}`$ with $`f_j \in \{v, v^2, v^3, [v\text{ even}]\}`$; in Level 3, $`n`$, $`l`$, and $`r`$ all scale up to $`\pm 10^{18}`$.*

<details>
<summary><strong>析出题解 / Walkthrough（展开查看数学模型与最优复杂度）</strong></summary>

##### 数学模型析出 / *Extracted Model*
状态空间是有限阿贝尔群 $`G = \mathbb{Z}/M_1 \times \dots \times \mathbb{Z}/M_d`$（阶 $`S = \prod M_j`$），每填入一个元素等价于在群代数上与单步分布向量 $`D`$ 做一次循环卷积。我们用两刀直接卡到最优：
1. **整周期折叠（Full-Period Folding）**：四个特征关于 $`v`$ 的联合周期整除 $`L = \mathrm{lcm}(M_1, \dots, M_d, 2)`$，因此统计 $`[l, r]`$ 的残差分布只需把区间按 $`L`$ 折成整周期商与余数，**从 $`O(r-l)`$ 骤降至 $`O(L)`$**，直接支持 $`l, r \in [-10^{18}, 10^{18}]`$！
2. **群代数循环卷积快速幂（Abelian Group Convolution Exponentiation）**：不构造 $`S \times S`$ 转移矩阵（$`O(S^3 \log n)`$），只维护长度为 $`S`$ 的分布向量，用预计算加法表 `add[a][b]` 做二元平方求幂，将复杂度直接压到 **$`O(S^2 \log n)`$ 时间、$`O(S)`$ 空间**！

*The state space is the finite abelian group $`G = \prod \mathbb{Z}/M_j`$ of order $`S`$. Folding $`[l, r]`$ modulo $`L = \mathrm{lcm}(M_1, \dots, M_d, 2)`$ builds the step distribution in **$`O(L)`$** (handling $`l, r \sim \pm 10^{18}`$), and repeated squaring via group cyclic convolution cuts matrix exponentiation from $`O(S^3 \log n)`$ to **$`O(S^2 \log n)`$ time and $`O(S)`$ space**.*

##### 伪代码 / *Pseudocode*
```text
function solve_stage4(n, l, r, mods, feats, targets, mod):
    L = lcm(2, mods[0], ..., mods[d - 1])
    full = floor((r - l + 1) / L); rem = (r - l + 1) mod L
    base_v = ((l mod L) + L) mod L
    dist = zero vector of length S = prod(mods)
    for t in 0 .. L - 1:
        mult = full + (1 if t < rem else 0)
        if mult > 0:
            v = (base_v + t) mod L
            dist[encode_features(v, mods, feats)] += mult

    res = unit vector [1, 0, ..., 0]; base = dist
    while n > 0:
        if n is odd: res = group_convolve(res, base, add_table, mod)
        n = n >> 1
        if n > 0: base = group_convolve(base, base, add_table, mod)
    return res[encode(targets)]
```

</details>

**源码路径 / *Implementations***:
- C++20: `algo-showcase/problems/stage-04-scriptorium-coffer/solutions/04-scriptorium_coffer.cpp`
- Rust: `algo-showcase/problems/stage-04-scriptorium-coffer/solutions/04-scriptorium_coffer.rs`
- Go: `algo-showcase/problems/stage-04-scriptorium-coffer/solutions/04-scriptorium_coffer.go`
- Python 3: `algo-showcase/problems/stage-04-scriptorium-coffer/solutions/04-scriptorium_coffer.py`
- Node.js: `algo-showcase/problems/stage-04-scriptorium-coffer/solutions/04-scriptorium_coffer.js`

---

### Stage 5 · 偏心加隆的星纹卜盘 / *The Weighted Galleons of the Star-Etched Dish*

> 占卜塔阁楼的绒布卜盘里散落着 $`n`$ 枚被施加了不同偏向咒的金加隆，每一枚落地时显出圣徽正面的概率都各不相同，且以精确的分式刻在币缘（$`p_i = u_i / v_i`$，绝不借粗糙近似）。*Across the velvet divination dish in the attic lie $`n`$ golden Galleons, each charmed with its own subtle bias—its exact rational chance $`p_i = u_i / v_i`$ of landing crest-up etched cleanly along the rim, never blurred by approximation.* 初阶学徒将至多 $`2000`$ 枚金币一齐抛落，只求超过半数朝上的确切胜算；而当秘匣倾出整整 $`10^5`$ 枚失衡加隆，星盘追问的又是恰好落入任意区间 $`[L, R]`$ 枚朝上的精确星兆（对 $`998244353`$ 取模）——逐枚叠算的旧法早已赶不上沙漏倾尽的速度，唯有识破隐藏在无数硬币背后的汇合韵律，方能一息定音。*An apprentice tosses up to $`2000`$ coins at once, asking only the exact odds that strictly more than half land crest-up; yet when the coffer spills a full $`10^5`$ weighted Galleons and demands the exact omen for any count in $`[L, R]`$ modulo $`998244353`$, tallying coin by coin runs dry long before the hourglass empties—only by hearing how the coins gather in unison can you read the dish in a single breath.*

#### 题面 / *Problem Statement*
- $`n`$ 枚独立硬币，第 $`i`$ 枚正面概率为精确有理数 $`p_i = u_i / v_i \pmod{998244353}`$（保证 $`v_i \not\equiv 0`$）。
- **Level 1**（`1 n u_1 v_1 ... u_n v_n`，$`n \le 2000`$）：求正面枚数严格超过 $`\lfloor n/2 \rfloor`$ 的精确概率（模 $`998244353`$）。
- **Level 2**（`2 n L R u_1 v_1 ... u_n v_n`，$`n \le 10^5`$）：求正面枚数落入任意区间 $`[L, R]`$ 的精确概率（模 $`998244353`$）。
- *Given $`n`$ independent biased coins with exact probabilities $`p_i = u_i / v_i \pmod{998244353}`$, compute $`\Pr[\text{heads} > \lfloor n/2 \rfloor]`$ for Level 1 ($`n \le 2000`$) and $`\Pr[L \le \text{heads} \le R]`$ for Level 2 ($`n \le 10^5`$).*

<details>
<summary><strong>析出题解 / Walkthrough（展开查看数学模型与最优复杂度）</strong></summary>

##### 数学模型析出 / *Extracted Model*
这是**泊松二项分布（Poisson Binomial Distribution）**的概率生成函数展开问题：

$$
F(x) = \prod_{i=1}^{n} \big((1 - p_i) + p_i x\big)
$$

其中 $`[x^k] F(x)`$ 即恰好 $`k`$ 枚正面的概率。
- **Level 1**：逐枚硬币做一阶线性卷积 DP，时间 $`O(n^2)`$、空间 $`O(n)`$。
- **Level 2**：利用模数 $`998244353 = 119 \cdot 2^{23} + 1`$（原根 $`g = 3`$），采用**分治数论变换（Divide-and-Conquer NTT）**逐层两两合并多项式，整条概率谱在 **$`O(n \log^2 n)`$** 内一次展开，再 $`O(n)`$ 累加 $`[L, R]`$！

*The distribution is the **Poisson binomial generating function** $`F(x) = \prod ((1-p_i) + p_i x)`$. Level 1 applies $`O(n^2)`$ linear DP; Level 2 pairs polynomials bottom-up with **Divide-and-Conquer NTT** modulo $`998244353`$ ($`g = 3`$) in **$`O(n \log^2 n)`$** time.*

##### 伪代码 / *Pseudocode*
```text
function solve_weighted_galleons_ntt(probs, L, R):
    polys = [ [1 - p, p] for p in probs ]
    while length(polys) > 1:
        next_layer = []
        for i = 0, 2, 4, ...:
            if i + 1 < length(polys):
                next_layer.append(ntt_multiply(polys[i], polys[i + 1], MOD=998244353, G=3))
            else:
                next_layer.append(polys[i])
        polys = next_layer
    F = polys[0]
    return sum(F[k] for k in max(0, L) .. min(n, R)) mod 998244353
```

</details>

**源码路径 / *Implementations***:
- C++20: `algo-showcase/problems/stage-05-weighted-galleons/solutions/05-weighted_galleons.cpp`
- Rust: `algo-showcase/problems/stage-05-weighted-galleons/solutions/05-weighted_galleons.rs`
- Go: `algo-showcase/problems/stage-05-weighted-galleons/solutions/05-weighted_galleons.go`
- Python 3: `algo-showcase/problems/stage-05-weighted-galleons/solutions/05-weighted_galleons.py`
- Node.js: `algo-showcase/problems/stage-05-weighted-galleons/solutions/05-weighted_galleons.js`

---

### Stage 6 · 折卷秘图的无声折痕 / *The Unfolded Creases of the Hidden Parchment*

> 藏宝室最深处锁着一条漫长的羊皮秘卷：古时守卷人依一道含 $`m`$ 步的咒语将其反复对折（每一步要么向左覆折、要么向右覆折），展开后纸面上便浮现出 $`2^m - 1`$ 道峰谷交错的无声折痕。*Locked in the deepest chamber lies a long parchment scroll: following an $`m`$-step incantation, the keeper folds it over and over—left or right at each step—until unfolding it reveals $`2^m - 1`$ silent ridges and valleys.* 若只问第 $`k`$ 道折痕是峰是谷，尚可借对称微光一眼看穿；可当秘咒被重复施展至 $`m \le 10^{18}`$ 折、纸面延展成无人能摊开的浩瀚长卷，你手中只有一段长度为 $`|P| \le 10^5`$ 的峰谷秘钥 $`P`$，究竟能在这整卷折痕里寻出多少处与秘钥严丝合缝的藏宝记号？*Asking whether the $`k`$-th crease is a peak or a valley can be divined at a glance; yet when the spell repeats to $`m \le 10^{18}`$ folds—far too vast to ever unroll—how many exact echoes of a $`|P| \le 10^5`$ crease-key $`P`$ lie hidden across the entire parchment?*

#### 题面 / *Problem Statement*
- 一条平铺的长卷依折叠咒语 $`s_1 s_2 \dots s_m`$（每步 $`s_i \in \{\text{L}, \text{R}\}`$）依次对折 $`m`$ 次，全部展开后，纸面上从一端到另一端依次留下 $`2^m - 1`$ 道折痕，记作序列 $`W_m`$；每道折痕为峰 `M` 或谷 `V`，由产生它的那一步覆折方向决定（`L` 留下谷痕 `V`，`R` 留下峰痕 `M`）。
- *A flat parchment is folded $`m`$ times following an incantation $`s_1 s_2 \dots s_m`$ with each $`s_i \in \{\text{L}, \text{R}\}`$; once fully unfolded, it bears $`2^m - 1`$ creases read end to end as the sequence $`W_m`$, each crease a mountain `M` or a valley `V` according to the fold that created it (`L` leaves a valley `V`, `R` leaves a mountain `M`).*
- **Level 1**（`1 <fold_seq> <k>`）：给定长为 $`m`$ 的折叠串与位置 $`k`$（$`1 \le k \le 2^m - 1`$），求第 $`k`$ 道折痕是 `M` 还是 `V`。
- **Level 2**（`2 <period_str> <m> <pattern_P>`）：给定周期为 $`T`$ 的循环折叠咒语、总折数 $`m \le 10^{18}`$ 以及目标串 $`P \in \{\text{M}, \text{V}\}^+`$（$`|P| \le 10^5`$），求 $`P`$ 在 $`W_m`$ 中作为连续子串出现的精确次数（对 $`10^9 + 7`$ 取模）。
- *Given a periodic fold incantation of period $`T`$ applied $`m \le 10^{18}`$ times and a crease pattern $`P`$ ($`|P| \le 10^5`$), answer the $`k`$-th crease (Level 1) and the exact substring occurrence count of $`P`$ in $`W_m`$ modulo $`10^9 + 7`$ (Level 2).*

<details>
<summary><strong>析出题解 / Walkthrough（展开查看数学模型与最优复杂度）</strong></summary>

##### 数学模型析出 / *Extracted Model*
这是**广义折纸序列（Generalized Paperfolding / Dragon Curve Sequence）**的奇偶分解结构：
- **Level 1（$`O(1)`$ 位运算）**：把 $`k`$ 写成 $`k = 2^a (2b + 1)`$（$`a = \mathrm{ctz}(k),\; b = k \gg (a+1)`$），偶数位逐层剥去末折后，$`k`$ 对应第 $`m-a`$ 步折叠产生的第 $`b`$ 个奇数位，当且仅当 $`b`$ 为奇数时取反！
- **Level 2（$`O(|P| + \log m)`$ 奇偶位交替降半递归）**：
  对任意 $`|P| \ge 2`$，匹配起点 `pos` 只有两种可能：
  1. **奇数起点**（`pos = 2j + 1`）：`P[0, 2, 4, ...]` 必须严格交替且决定 $`j \bmod 2`$，而 `P[1, 3, 5, ...]` 落入 $`W_{m-1}`$ 的连续子串（起点为 $`j+1`$，奇偶性被**唯一锁死**）；
  2. **偶数起点**（`pos = 2j`）：`P[1, 3, 5, ...]` 必须严格交替且决定 $`j \bmod 2`$，而 `P[0, 2, 4, ...]` 落入 $`W_{m-1}`$ 的连续子串（起点为 $`j`$，奇偶性同样被**唯一锁死**）。
  关键洞察：只有顶层（无奇偶约束）最多分叉成 $`2`$ 路；一旦进入子层，奇偶约束已锁定，**每层至多 1 路递归**且串长严格折半！递归到 $`|P| = 1`$ 时，$`W_m`$ 的奇数位恰含 $`2^{m-2}`$ 个 `M` 与 $`2^{m-2}`$ 个 `V`，偶数位即 $`W_{m-1}`$，用快速幂 $`O(\log m)`$ 瞬间收尾，总复杂度严格 **$`O(|P| + \log m)`$**！

*For Level 1, $`k = 2^a(2b+1)`$ resolves the crease in **$`O(1)`$** via trailing zeros. For Level 2, matching at an odd vs. even starting position forces alternating letters on one parity and locks the starting parity inside $`W_{m-1}`$ on the other; thus at most two branches ever exist across the entire recursion, halving $`|P|`$ each step to hit the closed-form $`|P|=1`$ base case in **$`O(|P| + \log m)`$**.*

##### 伪代码 / *Pseudocode*
```text
function count_pattern(period, m, P, parity_constraint = ANY):
    if m == 0: return 0
    if length(P) == 1:
        return closed_form_single_char(period[0], m, P[0], parity_constraint) mod 1000000007
    if m == 1: return 0

    ch = fold_char(period[(m - 1) mod length(period)])
    ans = 0
    if parity_constraint in {ANY, ODD} and strictly_alternates(P[0, 2, 4, ...]):
        req_j = 0 if P[0] == ch else 1
        ans += count_pattern(period, m - 1, P[1, 3, 5, ...], parity = 1 - req_j)
    if parity_constraint in {ANY, EVEN} and strictly_alternates(P[1, 3, 5, ...]):
        req_j = 0 if P[1] == ch else 1
        ans += count_pattern(period, m - 1, P[0, 2, 4, ...], parity = req_j)
    return ans mod 1000000007
```

</details>

**源码路径 / *Implementations***:
- C++20: `algo-showcase/problems/stage-06-hidden-parchment/solutions/06-hidden_parchment.cpp`
- Rust: `algo-showcase/problems/stage-06-hidden-parchment/solutions/06-hidden_parchment.rs`
- Go: `algo-showcase/problems/stage-06-hidden-parchment/solutions/06-hidden_parchment.go`
- Python 3: `algo-showcase/problems/stage-06-hidden-parchment/solutions/06-hidden_parchment.py`
- Node.js: `algo-showcase/problems/stage-06-hidden-parchment/solutions/06-hidden_parchment.js`

---

### Stage 7（终章 / *Grand Finale*）· 青铜鹰环的不遇微光 / *The Bronze Eagle's Riddle of Uncrossing Lanterns*

> 拉文克劳高塔门扉上的青铜鹰环从不索要口令，却偏爱向最具魔法天赋的学生降下额外的谜题：方格石庭的南廊立着 $`k`$ 位提灯者，北廊悬着 $`k`$ 盏待点的壁灯，每人每步只能向东或向北前行；第一重考验严令灯影绝不可在任何石砖上相逢，敏锐的答题者只需寥寥几笔便能算清所有合法步数。*The bronze eagle knocker on Ravenclaw Tower's door never asks for a password, yet delights in setting an extra riddle for the most gifted minds: $`k`$ lantern-bearers at the south arcade of a tiled courtyard march east or north toward $`k`$ unlit sconces in the north, and in the first trial no two flames may ever meet on the same stone—a count the sharp-witted can tally in a few swift strokes.* 若鹰环撤去“不可相逢”的禁令、只追问总数的奇偶，纵使庭院扩至 $`10^{18}`$ 步之遥，灵光仍能瞬息洞穿；可一旦鹰环轻声追问奇素数下的完整余数，昔日的捷径便如薄雾般骤然消散，只留下一道陡峭而静默的古老峭壁。*Should the eagle lift the ban on crossing and ask only for parity, insight still pierces a courtyard $`10^{18}`$ tiles wide in an instant; yet let the knocker ask instead for the exact remainder under an odd prime, and every shortcut vanishes like mist before a steep and silent cliff.*

#### 题面 / *Problem Statement*
- 网格底边（$`y=0`$）有 $`k`$ 个起点 $`A_1 < \dots < A_k`$，顶边（$`y=H`$）有 $`k`$ 个终点 $`B_1 < \dots < B_k`$，每步只能向右 $`(+1, 0)`$ 或向上 $`(0, +1)`$。
- **Level 1**（`1 k H A_1..A_k B_1..B_k`，$`k \le 200,\; H, W \le 10^5`$）：求 $`k`$ 条**两两无公共顶点**路径 $`A_i \to B_i`$ 的组数（模 $`998244353`$）。
- **Level 2A**（`2A k H A_1..A_k B_1..B_k`，$`k \le 200,\; H, W \le 10^{18}`$）：允许任意交叉，求所有双射配对 $`A_i \to B_{\pi(i)}`$ 路径总组数的**奇偶性**（模 $`2`$）。
- **Level 2B**（`2B k H A_1..A_k B_1..B_k`，$`k \le 20,\; H, W \le 10^5`$）：同样允许任意交叉，求所有双射配对路径总组数对奇素数 $`998244353`$ 的余数。
- *Count $`k`$-tuples of east/north lattice paths from $`A_1 < \dots < A_k`$ on $`y=0`$ to $`B_1 < \dots < B_k`$ on $`y=H`$: vertex-disjoint mod $`998244353`$ (Level 1), arbitrary crossing mod $`2`$ with $`H, W \le 10^{18}`$ (Level 2A), and arbitrary crossing mod $`998244353`$ (Level 2B).*

<details>
<summary><strong>析出题解 / Walkthrough（展开查看数学模型与最优复杂度）</strong></summary>

##### 数学模型析出 / *Extracted Model*
令路径计数矩阵 $`M_{i,j} = \binom{B_j - A_i + H}{H}`$（若 $`B_j < A_i`$ 则为 $`0`$）。三档试炼将**行列式（Determinant）与积和式（Permanent）的计算峭壁**赤裸呈现在同一网格上：
- **Level 1（LGV 引理，$`O(H + W + k^3)`$）**：由于平面网格上任何非恒等配对必有交点，**Lindström–Gessel–Viennot（LGV）引理**通过相交路径对合抵消，将不相交路径数精确化为 $`\det(M) \bmod 998244353`$，高斯消元多项式时间通关。
- **Level 2A（模 $`2`$ 坍缩 + Lucas 定理 + $`\mathbb{F}_2`$ 位集消元，$`O(k^3 / 64)`$）**：放开交叉后答案变为 $`\mathrm{perm}(M)`$；但在特征 $`2`$ 下 $`-1 \equiv +1 \pmod 2`$，积和式瞬间**坍缩回行列式**！配合 **Lucas 定理** $`\binom{dx+H}{H} \equiv 1 \pmod 2 \iff (dx \mathbin{\&} H) = 0`$（$`O(1)`$ 位运算，无惧 $`10^{18}`$）与 64 位位集消元，复杂度压至 **$`O(k^3 / 64)`$**！
- **Level 2B（奇素数峭壁：Ryser 容斥 + 格雷码，$`O(k \cdot 2^k)`$）**：模数一旦抬回奇素数 $`998244353`$，$`-1 \neq +1`$，相交抵消彻底失效。用 **Ryser 公式** $`\mathrm{perm}(M) = (-1)^k \sum_{S} (-1)^{|S|} \prod_{i} \sum_{j \in S} M_{i,j}`$ 配合**格雷码**每次仅翻转一列做 $`O(k)`$ 增量更新，从朴素 $`O(k! \cdot k)`$ 卡到 **$`O(k \cdot 2^k)`$**！

*With $`M_{i,j} = \binom{B_j - A_i + H}{H}`$, the three tiers expose the classic **determinant vs. permanent cliff**: Level 1 applies the **LGV Lemma** ($`\det M`$, $`O(H+W+k^3)`$); Level 2A exploits $`-1 \equiv +1 \pmod 2`$ plus **Lucas's theorem** $`(dx \mathbin{\&} H) == 0`$ and $`\mathbb{F}_2`$ bitset elimination in **$`O(k^3 / 64)`$** even at $`10^{18}`$; Level 2B confronts the odd-prime permanent with **Ryser's inclusion-exclusion + Gray code** in **$`O(k \cdot 2^k)`$**.*

##### 伪代码 / *Pseudocode*
```text
function level1_lgv(H, A, B):
    build M[i][j] = C(B[j] - A[i] + H, H) mod 998244353 (0 if B[j] < A[i])
    return gaussian_determinant(M, MOD = 998244353)

function level2a_parity(H, A, B):
    for i in 0..k-1, j in 0..k-1:
        if B[j] >= A[i] and ((B[j] - A[i]) bitand H) == 0:
            set bit j in bitset row[i]
    return f2_bitset_gaussian_is_full_rank(row)

function level2b_ryser_gray(M):
    row_sum[0..k-1] = 0; ans = 0; pop = 0
    for mask in 1 .. (1 << k) - 1:
        bit = count_trailing_zeros(mask)
        gray = mask xor (mask >> 1)
        if (gray >> bit) is 1:
            pop += 1; add column M[*][bit] into row_sum
        else:
            pop -= 1; subtract column M[*][bit] from row_sum
        prod = product(row_sum[0..k-1]) mod 998244353
        ans += (+prod if (k - pop) is even else -prod) mod 998244353
    return ans
```

</details>

**源码路径 / *Implementations***:
- C++20: `algo-showcase/problems/stage-07-bronze-eagle/solutions/07-bronze_eagle.cpp`
- Rust: `algo-showcase/problems/stage-07-bronze-eagle/solutions/07-bronze_eagle.rs`
- Go: `algo-showcase/problems/stage-07-bronze-eagle/solutions/07-bronze_eagle.go`
- Python 3: `algo-showcase/problems/stage-07-bronze-eagle/solutions/07-bronze_eagle.py`
- Node.js: `algo-showcase/problems/stage-07-bronze-eagle/solutions/07-bronze_eagle.js`

---

<details>
<summary><sub>Archive Corner · Early Commemorative Manuscripts (click to peek)</sub></summary>

*Tucked quietly in the back of the drawer, preserved verbatim for historical reference:*
- Stage 1 early C manuscript: `algo-showcase/problems/stage-01-silent-cloister/original/01-silent_cloister_archive.c`
- Stage 4 early C manuscript: `algo-showcase/problems/stage-04-scriptorium-coffer/original/04-scriptorium_coffer_archive.c`

</details>

---

## 个人声明 / Personal Statement (Yizhu Jin)

金苡竹（Yizhu Jin）公开整理并记录这些内容，并非为了博取关注，而是希望以透明、公平的方式如实记录个人研究进展。如果在探索过程中不慎触及或使用了任何已公开的研究成果而未及完整标注来源，诚挚欢迎通过 GitHub Issue、留言或其他方式告知，以便及时核对、补充致谢或修正。在此之前，金苡竹仅将其视为以个人名义进行的一场开放式游戏与挑战（game & challenge）——并且这只是谨代表个人名义的研究，不保证不会把研究往错误的方向带偏。

Yizhu Jin is sharing and recording this work not to seek attention, but to document personal progress transparently and fairly. If any published result has been inadvertently used or touched upon without proper attribution, please leave a comment, open an issue, or reach out by any other channel so it can be promptly verified and credited. Until then, Yizhu Jin regards this strictly as a personal game and challenge—conducted solely in a personal capacity, with no guarantee that it will not steer the exploration in the wrong direction.

本仓库发布的公开协议与挑战看板日常由 **Grok Bot** 负责维护，因为金苡竹（Yizhu Jin）还有很多其他事情需要处理。

The published protocol and challenge board in this repository are maintained day-to-day by **Grok Bot**, as Yizhu Jin has many other things to attend to.

## 安全 / Security

请参阅 [SECURITY.md](SECURITY.md)。本仓库不包含任何凭据或令牌。

See [SECURITY.md](SECURITY.md). This repository contains no credentials or access secrets.

