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

自本版起，七关题面统一改写为规范的竞赛题格式（题目描述、输入格式、输出格式、数据范围、样例与样例解释），并且每一段中文之后都紧跟对应的英文；折叠题解同样逐段中英交错。*Starting with this revision, all seven statements follow a standard contest format (problem statement, input, output, constraints, samples, and explanation), with every Chinese paragraph immediately followed by its English counterpart; the collapsed walkthroughs are interleaved Chinese–English paragraph by paragraph as well.*

---

### 关卡总览 / *Stage Index*

| Stage | 谜题名 / *Spoiler-Free Title* | 目录 / *Directory* | 进阶规模 / *Hard Frontier* |
| :---: | :--- | :--- | :--- |
| **1** | 静默回廊的铭印 / *Seals of the Silent Cloister* | [`algo-showcase/problems/stage-01-silent-cloister/`](algo-showcase/problems/stage-01-silent-cloister/) | $`n \le 10^{18}`$, `VAL` / `POS` |
| **2** | 古灵阁的双偶天平 / *The Even-Handed Balance of Gringotts* | [`algo-showcase/problems/stage-02-gringotts-balance/`](algo-showcase/problems/stage-02-gringotts-balance/) | Base $`2\text{–}36`$, repeating cycles |
| **3** | 潮汐星盘的残卷分量 / *Weights of the Tidal Astrolabe Scroll* | [`algo-showcase/problems/stage-03-tidal-astrolabe/`](algo-showcase/problems/stage-03-tidal-astrolabe/) | Arbitrary $`k`$-th power span weight |
| **4** | 抄经院的三重火漆秘匣 / *The Scriptorium's Threefold Wax-Seal Coffer* | [`algo-showcase/problems/stage-04-scriptorium-coffer/`](algo-showcase/problems/stage-04-scriptorium-coffer/) | $`d`$ congruences, $`n, l, r \le 10^{18}`$ |
| **5** | 偏心加隆的星纹卜盘 / *The Weighted Galleons of the Star-Etched Dish* | [`algo-showcase/problems/stage-05-weighted-galleons/`](algo-showcase/problems/stage-05-weighted-galleons/) | $`n \le 10^5`$, arbitrary $`[L, R]`$ |
| **6** | 折卷秘图的无声折痕 / *The Unfolded Creases of the Hidden Parchment* | [`algo-showcase/problems/stage-06-hidden-parchment/`](algo-showcase/problems/stage-06-hidden-parchment/) | $`m \le 10^{18}`$, $`\lvert P \rvert \le 10^5`$ |
| **7** | 青铜鹰环的不遇微光 / *The Bronze Eagle's Riddle of Uncrossing Lanterns* | [`algo-showcase/problems/stage-07-bronze-eagle/`](algo-showcase/problems/stage-07-bronze-eagle/) | $`H, W \le 10^{18}`$ (mod 2) vs. odd prime |

![Repository Language Loadout — RacerK/PNP-Challenge](algo-showcase/assets/algo-showcase-language-chart.png)

*仓库纯代码语言装备面板（按 GitHub Linguist 纯代码口径统计，不含文档与图片）。Repository code-only language loadout panel (GitHub Linguist code scope, excluding prose and images).*

#### 一键编译与全量验证 / *One-Command Build & Verification*

```bash
./algo-showcase/run_all_tests.sh
```

该脚本会编译全部 7 关 × 5 语（35 份实现）及存档原稿，并运行 `algo-showcase/tests/verify.py all` 对拍全部小规模暴力预言机与大规模 $`10^{18} / 10^5`$ 压力测试。*This script compiles all 7 stages × 5 languages (35 implementations) plus archived originals, and runs `algo-showcase/tests/verify.py all` against independent brute-force oracles and $`10^{18} / 10^5`$ stress tests.*

---
### Stage 1 · 静默回廊的铭印 / *Seals of the Silent Cloister*

> 传闻在失落档案馆的回廊深处，藏着 $`n`$ 格尚未苏醒的石龛，寻宝者唯有遵循古咒的次序，每次都在眼下最长的连续暗段正中（并列则取最左）点亮一枚徽记，秘门才会应声而开。
>
> *Deep within a lost archive's cloister lie $`n`$ slumbering stone alcoves, and an old spell decrees that a seeker must ignite each new sigil at the exact midpoint of the longest unbroken stretch of shadow—breaking ties to the left—before the hidden vault will stir.*
>
> 传至后世的秘卷里，回廊被法阵延展成绵延 $`10^{18}`$ 格的无尽石阶，提灯者再无法步步走完；你手中只握着总格数 $`n`$，必须在踏入迷廊之前，便从虚空里推知第 $`t`$ 道微光落在何处，又或第 $`p`$ 格究竟在第几步被唤醒。
>
> *In the later grimoire, an enchantment stretches the hall to $`10^{18}`$ alcoves far beyond any lantern's reach; holding only $`n`$, you must divine—before taking a single step—where the $`t`$-th spark awakens, or which turn once claimed alcove $`p`$.*

#### 题目描述 / *Problem Statement*

考虑一排编号为 $`1, 2, \dots, n`$ 的 $`n`$ 个格子，初始时全部为空。依次进行第 $`1, 2, \dots, n`$ 步：在第 $`i`$ 步，找出当前**最长**的连续空段 $`[l, r]`$（若有多个最长空段，取最左边的一个），并在它的中点 $`m = \lfloor (l + r) / 2 \rfloor`$ 写入数字 $`i`$。$`n`$ 步之后每个格子都恰好被写入一次，记最终数组为 $`A[1..n]`$，其中 $`A[p]`$ 是格子 $`p`$ 被写入的步数。

*Consider $`n`$ cells numbered $`1, 2, \dots, n`$, all initially empty. Perform steps $`1, 2, \dots, n`$ in order: at step $`i`$, find the **longest** contiguous segment of empty cells $`[l, r]`$ (if several segments tie for the longest, take the leftmost one) and write the number $`i`$ into its midpoint $`m = \lfloor (l + r) / 2 \rfloor`$. After $`n`$ steps every cell has been written exactly once; denote the final array by $`A[1..n]`$, so that $`A[p]`$ is the step at which cell $`p`$ was written.*

- **Level 1**：给定 $`n`$，输出完整数组 $`A[1..n]`$。
- *Level 1: given $`n`$, output the whole array $`A[1..n]`$.*
- **Level 2**：给定若干询问，每个询问为以下两种之一：`VAL n p` 要求输出 $`A[p]`$；`POS n t` 要求输出满足 $`A[p] = t`$ 的位置 $`p`$。由于 $`n`$ 可达 $`10^{18}`$，不能显式构造数组。
- *Level 2: given several queries, each of one of two kinds: `VAL n p` asks for $`A[p]`$, and `POS n t` asks for the position $`p`$ with $`A[p] = t`$. Since $`n`$ may reach $`10^{18}`$, the array cannot be built explicitly.*

#### 输入格式 / *Input Format*

输入的格式决定关卡：

*The format of the input selects the level:*

- 若整个输入只含一个整数 $`n`$，则为 **Level 1**。
- *If the whole input consists of a single integer $`n`$, it is **Level 1**.*
- 否则为 **Level 2**：输入包含若干询问，每个询问占一行，格式为 `VAL n p` 或 `POS n t`（也接受带前缀标记的 `2 VAL n p` 与 `2 POS n t`），询问一直持续到文件结束。
- *Otherwise it is **Level 2**: the input contains several queries, one per line, each of the form `VAL n p` or `POS n t` (the tagged forms `2 VAL n p` and `2 POS n t` are also accepted); queries continue until end of file.*

#### 输出格式 / *Output Format*

- **Level 1**：在一行内输出 $`A[1], A[2], \dots, A[n]`$，相邻两数之间用一个空格分隔。
- *Level 1: print $`A[1], A[2], \dots, A[n]`$ on one line, separated by single spaces.*
- **Level 2**：对每个询问输出一行一个整数，即该询问的答案。
- *Level 2: print one integer per line for each query, namely the answer to that query.*

#### 数据范围 / *Constraints*

- **Level 1**：$`1 \le n \le 10^6`$。
- *Level 1: $`1 \le n \le 10^6`$.*
- **Level 2**：$`1 \le n \le 10^{18}`$，$`1 \le p, t \le n`$。
- *Level 2: $`1 \le n \le 10^{18}`$ and $`1 \le p, t \le n`$.*

#### 样例 / *Samples*

**样例 1 输入（Level 1）/ *Sample 1 Input (Level 1)***

```
6
```

**样例 1 输出 / *Sample 1 Output***

```
3 4 1 5 2 6
```

**样例 2 输入（Level 2）/ *Sample 2 Input (Level 2)***

```
VAL 6 3
POS 6 1
VAL 1000000000000000000 500000000000000000
```

**样例 2 输出 / *Sample 2 Output***

```
1
3
1
```

#### 样例解释 / *Explanation*

样例 1 中 $`n = 6`$：第 1 步整段 $`[1, 6]`$ 为空，中点为 $`\lfloor 7/2 \rfloor = 3`$，写入 1；第 2 步最长空段为 $`[4, 6]`$，中点为 5，写入 2；第 3 步的空段 $`[1, 2]`$、$`[4, 4]`$、$`[6, 6]`$ 中最长的是 $`[1, 2]`$，中点为 1，写入 3；此后依次在第 2、4、6 格写入 4、5、6，得到 $`[3, 4, 1, 5, 2, 6]`$。

*In Sample 1, $`n = 6`$: at step 1 the whole segment $`[1, 6]`$ is empty and its midpoint is $`\lfloor 7/2 \rfloor = 3`$, so 1 is written there; at step 2 the longest empty segment is $`[4, 6]`$ with midpoint 5, so 2 is written there; at step 3 the longest among the empty segments $`[1, 2]`$, $`[4, 4]`$ and $`[6, 6]`$ is $`[1, 2]`$ with midpoint 1, so 3 is written there; afterwards 4, 5 and 6 are written into cells 2, 4 and 6, giving $`[3, 4, 1, 5, 2, 6]`$.*

样例 2 的前两个询问对应同一个数组：格子 3 在第 1 步被写入，而第 1 步写入的正是格子 3。第三个询问中 $`n = 10^{18}`$，第 1 步写入的仍是整段的中点 $`\lfloor (10^{18} + 1)/2 \rfloor = 5 \cdot 10^{17}`$，故答案为 1。

*The first two queries of Sample 2 refer to the same array: cell 3 was written at step 1, and step 1 wrote exactly cell 3. In the third query $`n = 10^{18}`$, and step 1 still writes the midpoint of the whole segment, $`\lfloor (10^{18} + 1)/2 \rfloor = 5 \cdot 10^{17}`$, so the answer is 1.*

<details>
<summary><strong>析出题解 / Walkthrough（展开查看数学模型与最优复杂度）</strong></summary>

##### 数学模型析出 / *Extracted Model*

每次在中点切开一个区间，整个过程等价于一棵隐式的**中点分裂区间二叉树（midpoint-split interval binary tree）**：根是 $`[1, n]`$，节点 $`[l, r]`$ 的中点 $`m`$ 被写入后，左右孩子分别是 $`[l, m-1]`$ 与 $`[m+1, r]`$。

*Splitting an interval at its midpoint each time makes the whole process equivalent to an implicit **midpoint-split interval binary tree**: the root is $`[1, n]`$, and once the midpoint $`m`$ of a node $`[l, r]`$ is written, its left and right children are $`[l, m-1]`$ and $`[m+1, r]`$.*

由于父区间总是严格长于它的孩子，且同一时刻所有极大空段恰好是树中尚未写入的最浅节点，写入顺序就是「按区间长度降序，长度相同的按位置从左到右」。

*Since a parent interval is always strictly longer than its children, and the maximal empty segments at any moment are exactly the shallowest unwritten nodes of the tree, the writing order is "decreasing interval length, and left to right by position among intervals of equal length".*

- **Level 1** 可以在 $`O(n)`$ 时间内完成：对这棵树做一次迭代式中序遍历，把每个中点按从左到右的顺序放入按长度分的桶 `bucket[length]`，再让长度从 $`n`$ 递减到 $`1`$，依次给桶中的位置赋标号。
- *Level 1 can be solved in $`O(n)`$ time: perform one iterative in-order traversal of this tree, place each midpoint into a length bucket `bucket[length]` in left-to-right order, then let the length decrease from $`n`$ down to $`1`$ and assign labels to the positions in each bucket in turn.*
- **Level 2** 达到严格的 $`O(\log n)`$ 时间与 $`O(1)`$ 空间，完全不使用哈希表或记忆化。
- *Level 2 achieves strictly $`O(\log n)`$ time and $`O(1)`$ space, with no hash tables or memoization at all.*

关键观察是**相邻封闭性**：长度为 $`S`$ 的区间被中点分成左右两段，长度分别为 $`\lfloor (S-1)/2 \rfloor`$ 与 $`\lfloor S/2 \rfloor`$，二者至多相差 1。因此在长度为 $`S`$ 的区间对应的子树中，深度 $`d`$ 上的全部 $`2^d`$ 个节点只有两种可能长度 $`L_d = \lfloor (S+1)/2^d \rfloor - 1`$ 与 $`L_d + 1`$，其中恰有 $`R = (S+1) \bmod 2^d`$ 个节点取较大长度（$`R = 0`$ 时全部取 $`L_d`$）。

*The key observation is **adjacency closure**: an interval of length $`S`$ is split by its midpoint into a left and a right part of lengths $`\lfloor (S-1)/2 \rfloor`$ and $`\lfloor S/2 \rfloor`$, which differ by at most 1. Hence, in the subtree of an interval of length $`S`$, the $`2^d`$ nodes at depth $`d`$ have only two possible lengths, $`L_d = \lfloor (S+1)/2^d \rfloor - 1`$ and $`L_d + 1`$, and exactly $`R = (S+1) \bmod 2^d`$ of them take the larger length (when $`R = 0`$, all of them take $`L_d`$).*

由此可得两点：

*Two consequences follow:*

1. 子树 $`S`$ 中长度恰为 $`K`$ 的区间个数 `count_eq(S, K)` 只需检查 $`d \in [d_0 - 1,\, d_0 + 1]`$ 这至多三层，其中 $`d_0 = \lfloor \log_2 (S / K) \rfloor`$，因此是严格的 $`O(1)`$。
1. *The number `count_eq(S, K)` of intervals of length exactly $`K`$ in the subtree $`S`$ only requires inspecting at most the three depths $`d \in [d_0 - 1,\, d_0 + 1]`$, where $`d_0 = \lfloor \log_2 (S / K) \rfloor`$, so it is strictly $`O(1)`$.*
2. 逐层维护三元组 $`(L_d,\ \mathrm{cnt}_{L_d},\ \mathrm{cnt}_{L_d+1})`$，即可在 $`O(\log n)`$ 时间、$`O(1)`$ 空间内求出长度大于 $`K`$ 的区间总数，并定位 `POS` 询问的目标长度所在的层；之后沿树向下走 $`O(\log n)`$ 步，就能得到 `VAL` 或 `POS` 的答案。
2. *Maintaining the triple $`(L_d,\ \mathrm{cnt}_{L_d},\ \mathrm{cnt}_{L_d+1})`$ depth by depth gives, in $`O(\log n)`$ time and $`O(1)`$ space, the number of intervals longer than $`K`$ and the depth band containing the target length of a `POS` query; then walking $`O(\log n)`$ steps down the tree yields the answer to `VAL` or `POS`.*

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
- C++20: [`algo-showcase/problems/stage-01-silent-cloister/solutions/01-silent_cloister.cpp`](algo-showcase/problems/stage-01-silent-cloister/solutions/01-silent_cloister.cpp)
- Rust: [`algo-showcase/problems/stage-01-silent-cloister/solutions/01-silent_cloister.rs`](algo-showcase/problems/stage-01-silent-cloister/solutions/01-silent_cloister.rs)
- Go: [`algo-showcase/problems/stage-01-silent-cloister/solutions/01-silent_cloister.go`](algo-showcase/problems/stage-01-silent-cloister/solutions/01-silent_cloister.go)
- Python 3: [`algo-showcase/problems/stage-01-silent-cloister/solutions/01-silent_cloister.py`](algo-showcase/problems/stage-01-silent-cloister/solutions/01-silent_cloister.py)
- Node.js: [`algo-showcase/problems/stage-01-silent-cloister/solutions/01-silent_cloister.js`](algo-showcase/problems/stage-01-silent-cloister/solutions/01-silent_cloister.js)

---
### Stage 2 · 古灵阁的双偶天平 / *The Even-Handed Balance of Gringotts*

> 古灵阁深处的验金长桌悬着一杆以秘银铸成的天平：寻常金屑与银粉皆随重而落，唯有砝码恰好停在分毫不差的 `0.50000...` 悬停点时，守库人拒绝偏向任何一侧，只听命于“向偶归位”的古约。
>
> *Above a long assay table deep inside Gringotts hangs a mithril balance: ordinary gold dust settles on its own, yet whenever a weight halts on the razor-thin midpoint `0.50000...`, the vault's keeper refuses to favor either pan and answers only to the ancient covenant of settling toward the even mark.*
>
> 推开最深层金库的异域契约册，账目以 $`2`$ 至 $`36`$ 种迥异的古数制写就，尾数甚至化作永不休止的回环咒纹；纵使丝缕延绵无尽，也要在这同一杆天平下称出分毫不差的真印。
>
> *Unseal the deepest vault's foreign compacts and the ledgers shift across $`2`$ through $`36`$ forgotten counting tongues, their tails looping in endless recurring runes—yet even an unbroken cycle must yield one exact verdict beneath the very same balance.*

#### 题目描述 / *Problem Statement*

给定 $`T`$ 组数据，每组给出一个进制 $`b`$、一个保留位数 $`d`$，以及一个用 $`b`$ 进制书写的精确数值 $`x`$ 的字面量。字面量可以带正负号，可以含有限小数部分，也可以在末尾用括号给出无限循环的循环节。请把 $`x`$ 舍入到小数点后恰好 $`d`$ 位，并按 $`b`$ 进制输出结果。

*You are given $`T`$ test cases. Each case gives a base $`b`$, a number of retained digits $`d`$, and a literal that writes an exact value $`x`$ in base $`b`$. The literal may carry a sign, may have a finite fractional part, and may end with a parenthesized block that repeats forever. Round $`x`$ to exactly $`d`$ digits after the radix point and print the result in base $`b`$.*

舍入规则如下。记 $`u = b^{-d}`$ 为最后保留位的单位，令 $`q`$ 为满足 $`q \cdot u \le \lvert x \rvert < (q+1) \cdot u`$ 的非负整数，并记余量 $`\delta = \lvert x \rvert - q \cdot u`$。

*The rounding rule is as follows. Let $`u = b^{-d}`$ be the unit of the last retained place, let $`q`$ be the non-negative integer satisfying $`q \cdot u \le \lvert x \rvert < (q+1) \cdot u`$, and let $`\delta = \lvert x \rvert - q \cdot u`$ be the remainder.*

- 若 $`\delta < u/2`$，结果的绝对值为 $`q \cdot u`$（舍去余量）。
- *If $`\delta < u/2`$, the absolute value of the result is $`q \cdot u`$ (the remainder is discarded).*
- 若 $`\delta > u/2`$，结果的绝对值为 $`(q+1) \cdot u`$（向上进一位）。
- *If $`\delta > u/2`$, the absolute value of the result is $`(q+1) \cdot u`$ (round up by one unit).*
- 若 $`\delta = u/2`$，则在 $`q`$ 与 $`q+1`$ 中选择**偶数**的那一个作为结果的绝对值。
- *If $`\delta = u/2`$, choose whichever of $`q`$ and $`q+1`$ is **even** as the absolute value of the result.*

最后恢复 $`x`$ 的符号；若结果为零，则不输出负号。

*Finally restore the sign of $`x`$; if the result is zero, no minus sign is printed.*

#### 输入格式 / *Input Format*

第一行一个整数 $`T`$。接下来 $`T`$ 行，每行三个以空格分隔的记号 `b d literal`。

*The first line contains one integer $`T`$. Each of the next $`T`$ lines contains three space-separated tokens `b d literal`.*

`literal` 的格式为 `[+|-] III [. FFF] [(RRR)]`：可选的符号，整数部分 `III`，可选的小数点与有限小数部分 `FFF`，以及可选的括号循环节 `(RRR)`（表示 `RRR` 无限重复）。整数部分与有限小数部分都可以为空，但整个字面量至少含有一位数字。数字使用 `0`–`9` 与 `A`–`Z`（不区分大小写），且每个数字的值都小于 $`b`$。

*The `literal` has the form `[+|-] III [. FFF] [(RRR)]`: an optional sign, an integer part `III`, an optional radix point with a finite fractional part `FFF`, and an optional parenthesized repeating block `(RRR)` (meaning that `RRR` repeats forever). The integer part and the finite fractional part may each be empty, but the literal as a whole contains at least one digit. Digits are `0`–`9` and `A`–`Z` (case-insensitive), and every digit has value less than $`b`$.*

#### 输出格式 / *Output Format*

对每组数据输出一行：舍入后的 $`b`$ 进制结果。若 $`d \ge 1`$，输出必须恰好含有 $`d`$ 位小数（不足补 `0`）；若 $`d = 0`$，输出不含小数点。整数部分不保留多余的前导零，大于 $`9`$ 的数字用大写字母 `A`–`Z` 表示。

*For each test case print one line: the rounded result in base $`b`$. If $`d \ge 1`$, the output must contain exactly $`d`$ fractional digits (padded with `0` if needed); if $`d = 0`$, the output contains no radix point. The integer part has no redundant leading zeros, and digits greater than $`9`$ are written with uppercase letters `A`–`Z`.*

#### 数据范围 / *Constraints*

- $`1 \le T`$，$`2 \le b \le 36`$，$`d \ge 0`$。
- *$`1 \le T`$, $`2 \le b \le 36`$, and $`d \ge 0`$.*
- 字面量的总长度与 $`d`$ 都可以达到数千，需要能处理很长的循环节。
- *Both the total length of a literal and $`d`$ may reach several thousand, so long repeating blocks must be handled.*

#### 样例 / *Samples*

**样例输入 / *Sample Input***

```
6
10 1 1.25
10 0 2.5
10 0 -2.5
2 2 1.1
3 1 0.(1)
16 0 A.(8)
```

**样例输出 / *Sample Output***

```
1.2
2
-2
1.10
0.2
B
```

#### 样例解释 / *Explanation*

- `10 1 1.25`：保留 1 位小数时余量恰为半个单位，截断后最后一位是 2（偶数），因此保持为 `1.2`。
- *`10 1 1.25`: with 1 retained fractional digit the remainder is exactly half a unit, and the last retained digit of the truncated value is 2 (even), so the result stays `1.2`.*
- `10 0 2.5` 与 `10 0 -2.5`：舍入到整数时恰在中点，2 是偶数，所以绝对值取 2，得到 `2` 与 `-2`。
- *`10 0 2.5` and `10 0 -2.5`: rounding to an integer lands exactly on the midpoint, and 2 is even, so the absolute value is 2, giving `2` and `-2`.*
- `2 2 1.1`：二进制 $`1.1`$ 等于十进制 $`1.5`$，保留 2 位后截断值为 $`1.10_2`$，其余量为零，输出 `1.10`。
- *`2 2 1.1`: binary $`1.1`$ equals decimal $`1.5`$; truncated to 2 fractional digits it is $`1.10_2`$ with zero remainder, so the output is `1.10`.*
- `3 1 0.(1)`：三进制 $`0.(1) = \tfrac13 + \tfrac19 + \cdots = \tfrac12`$。保留 1 位小数时单位是 $`u = 1/3`$，截断值为 $`0.1_3 = 1/3`$，余量 $`1/2 - 1/3 = 1/6`$ 恰好等于 $`u/2`$，而 $`q = 1`$ 为奇数，因此进位到 $`0.2_3`$，输出 `0.2`。
- *`3 1 0.(1)`: in base 3, $`0.(1) = \tfrac13 + \tfrac19 + \cdots = \tfrac12`$. With 1 retained fractional digit the unit is $`u = 1/3`$, the truncated value is $`0.1_3 = 1/3`$, and the remainder $`1/2 - 1/3 = 1/6`$ is exactly $`u/2`$; since $`q = 1`$ is odd, the value rounds up to $`0.2_3`$, and the output is `0.2`.*
- `16 0 A.(8)`：十六进制 $`\mathtt{A.(8)} = 10 + \sum_{i \ge 1} 8 \cdot 16^{-i} = 10 + \tfrac{8}{15}`$，超过 $`10.5`$，因此进位到 11，输出 `B`。
- *`16 0 A.(8)`: in base 16, $`\mathtt{A.(8)} = 10 + \sum_{i \ge 1} 8 \cdot 16^{-i} = 10 + \tfrac{8}{15}`$, which is greater than $`10.5`$, so it rounds up to 11 and the output is `B`.*

<details>
<summary><strong>析出题解 / Walkthrough（展开查看数学模型与最优复杂度）</strong></summary>

##### 数学模型析出 / *Extracted Model*

上述规则正是 **IEEE 754 `round-half-to-even`（向偶舍入 / 四舍六入五成双）** 在任意进制与循环有理数上的推广。若把 $`x`$ 化为以 $`b^d (b^p - 1)`$ 为分母的精确分数，当保留位数 $`d`$ 或循环节长度 $`p`$ 达到数千位时，大整数运算的开销会急剧膨胀。

*The rule above is exactly **IEEE 754 `round-half-to-even`**, generalized to arbitrary bases and to repeating rationals. If $`x`$ is converted into an exact fraction with denominator $`b^d (b^p - 1)`$, the cost of big-integer arithmetic grows sharply once the number of retained digits $`d`$ or the repeating-block length $`p`$ reaches several thousand.*

**零大整数、线性 $`O(\lvert S \rvert + d)`$ 流式判定**（$`S`$ 为字面量）分为三步：

*A **zero-big-integer, linear $`O(\lvert S \rvert + d)`$ streaming decision** (where $`S`$ is the literal) has three steps:*

1. **规范化全 $`(b-1)`$ 循环节**：若循环节非空且全为最大数字 $`b-1`$（如十进制 `0.(9)`、三进制 `0.1(2)`），就清空循环节并向前加 1 传播进位，使每个数都有唯一的标准展开。
1. *Normalize an all-$`(b-1)`$ repeating block: if the repeating block is non-empty and consists entirely of the largest digit $`b-1`$ (such as decimal `0.(9)` or base-3 `0.1(2)`), clear the block and propagate a carry of 1 to the left, so that every number has a unique canonical expansion.*
2. **按进制奇偶区分中点的形态**：
2. *Distinguish the shape of the midpoint by the parity of the base:*
   - 偶数进制 $`b = 2k`$：$`1/2`$ 的展开是有限的 `k000...`，只需比较第 $`d+1`$ 位小数与 $`k`$，相等时再检查其后是否存在非零位，即可判定余量与 $`u/2`$ 的大小关系。
   - *Even base $`b = 2k`$: the expansion of $`1/2`$ is the finite `k000...`, so compare fractional digit $`d+1`$ with $`k`$ and, if they are equal, check whether any later digit is nonzero; this decides how the remainder compares with $`u/2`$.*
   - 奇数进制 $`b = 2k+1`$：$`1/2`$ 的展开是纯循环的 `0.(k)`，从第 $`d+1`$ 位小数开始，先扫有限部分、再按循环节取模扫描至多一个周期；第一个不等于 $`k`$ 的数字决定大小关系，若全部等于 $`k`$ 则余量恰为 $`u/2`$。
   - *Odd base $`b = 2k+1`$: the expansion of $`1/2`$ is the purely periodic `0.(k)`; scan from fractional digit $`d+1`$, first through the finite part and then through at most one period of the repeating block, and the first digit different from $`k`$ decides the comparison; if every digit equals $`k`$, the remainder is exactly $`u/2`$.*
3. **不用大整数判断 $`q`$ 的奇偶**：偶数进制下，$`q`$ 的奇偶就是最后一个保留数字的奇偶；奇数进制下，因为 $`b \equiv 1 \pmod 2`$，$`q`$ 的奇偶等于**所有保留数字（含整数部分）的奇偶之和**。
3. *Decide the parity of $`q`$ without big integers: for an even base, the parity of $`q`$ is the parity of the last retained digit; for an odd base, since $`b \equiv 1 \pmod 2`$, the parity of $`q`$ equals the **parity of the sum of all retained digits, including the integer part**.*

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
- C++20: [`algo-showcase/problems/stage-02-gringotts-balance/solutions/02-gringotts_balance.cpp`](algo-showcase/problems/stage-02-gringotts-balance/solutions/02-gringotts_balance.cpp)
- Rust: [`algo-showcase/problems/stage-02-gringotts-balance/solutions/02-gringotts_balance.rs`](algo-showcase/problems/stage-02-gringotts-balance/solutions/02-gringotts_balance.rs)
- Go: [`algo-showcase/problems/stage-02-gringotts-balance/solutions/02-gringotts_balance.go`](algo-showcase/problems/stage-02-gringotts-balance/solutions/02-gringotts_balance.go)
- Python 3: [`algo-showcase/problems/stage-02-gringotts-balance/solutions/02-gringotts_balance.py`](algo-showcase/problems/stage-02-gringotts-balance/solutions/02-gringotts_balance.py)
- Node.js: [`algo-showcase/problems/stage-02-gringotts-balance/solutions/02-gringotts_balance.js`](algo-showcase/problems/stage-02-gringotts-balance/solutions/02-gringotts_balance.js)

---
### Stage 3 · 潮汐星盘的残卷分量 / *Weights of the Tidal Astrolabe Scroll*

> 沉船遗留的潮汐星盘卷上刻着一列灵纹刻度，古时的鉴宝师从不孤立断定任何一枚刻度的分量，而是将它放进每一段包含它的连续残卷里，逐一校准并累加求和。
>
> *On a salvaged tidal astrolabe scroll runs a line of arcane markings, and no appraiser of old ever judged a mark in isolation—each was calibrated inside every contiguous fragment that enclosed it, and the results were summed across the whole.*
>
> 翻到附有金箔秘注的进阶卷轴时，越绵长的残卷蕴含越厚的法力——当每一段残卷都要按其长度的幂次倍增分量，单枚刻度究竟在层层尺度的共振里积攒出多少隐秘威权？
>
> *Turn to the gilded second scroll and longer fragments carry deeper enchantment—when each excerpt is weighted by a power of its own span, how much hidden authority does a single mark gather across every scale of the scroll?*

#### 题目描述 / *Problem Statement*

潮汐星盘卷上依次刻着 $`n`$ 个读数 $`a[1], a[2], \dots, a[n]`$，读数可以相等，也可以为负。另给定一个非负整数 $`k`$。

*A tidal astrolabe scroll carries $`n`$ readings $`a[1], a[2], \dots, a[n]`$ in order; readings may be equal and may be negative. A non-negative integer $`k`$ is also given.*

对每个位置 $`p`$（$`1 \le p \le n`$），按下面的校准仪式计算它的**分量**。考虑每一段包含位置 $`p`$ 的连续残卷 $`[L, R]`$，即满足 $`1 \le L \le p \le R \le n`$ 的所有 $`(L, R)`$：

*For every position $`p`$ ($`1 \le p \le n`$), compute its **weight** by the following calibration ritual. Consider every contiguous fragment $`[L, R]`$ that contains position $`p`$, that is, all pairs $`(L, R)`$ with $`1 \le L \le p \le R \le n`$:*

1. 把残卷 $`[L, R]`$ 上的 $`R - L + 1`$ 枚读数砝码放到校准架上，按读数从小到大排成一行；读数相同的砝码中，位置 $`p`$ 的那一枚放在这些相同砝码的**最右端**，其余相同砝码之间的先后次序不影响结果。
1. *Place the $`R - L + 1`$ reading weights of the fragment $`[L, R]`$ on a calibration rack in one row, ordered by non-decreasing reading; among weights with equal readings, the weight from position $`p`$ is placed at the **rightmost** end of that equal group, and the order among the other equal weights does not affect the result.*
2. 记位置 $`p`$ 的砝码在这一行中从左数起的位置（从 1 开始计数）为 $`\mathrm{pos}(p, L, R)`$。
2. *Let $`\mathrm{pos}(p, L, R)`$ be the 1-based position, counted from the left, of the weight from position $`p`$ in this row.*
3. 这段残卷对 $`p`$ 的贡献为 $`\mathrm{pos}(p, L, R) \cdot (R - L + 1)^k`$。
3. *The contribution of this fragment to $`p`$ is $`\mathrm{pos}(p, L, R) \cdot (R - L + 1)^k`$.*

位置 $`p`$ 的分量就是所有这样的残卷贡献之和。请对每个 $`p = 1, 2, \dots, n`$ 输出这个分量；若给定的输出模数 `outmod` 不为 0，则输出分量对 `outmod` 取模的结果。

*The weight of position $`p`$ is the sum of these contributions over all such fragments. For every $`p = 1, 2, \dots, n`$, print this weight; if the given output modulus `outmod` is not 0, print the weight modulo `outmod`.*

#### 输入格式 / *Input Format*

输入由一组或多组数据组成，每组数据的第一个记号决定它的格式：

*The input consists of one or more test cases, and the first token of each case determines its format:*

- **Level 1**（$`k = 0`$，精确输出）：若整个输入的第一个整数为 $`n`$，且输入中恰好还有 $`n`$ 个整数，则输入格式为 `n a[1] a[2] ... a[n]`。带标记的写法 `1 n a[1] ... a[n]` 也被接受。
- *Level 1 ($`k = 0`$, exact output): if the first integer of the whole input is $`n`$ and the input contains exactly $`n`$ further integers, the format is `n a[1] a[2] ... a[n]`. The tagged form `1 n a[1] ... a[n]` is also accepted.*
- **Level 2，长度加权**（$`k = 1`$）：`2 n outmod a[1] a[2] ... a[n]`。
- *Level 2, weighted by length ($`k = 1`$): `2 n outmod a[1] a[2] ... a[n]`.*
- **Level 2，任意幂次**（$`k \ge 0`$）：`3 n k outmod a[1] a[2] ... a[n]`。
- *Level 2, arbitrary power ($`k \ge 0`$): `3 n k outmod a[1] a[2] ... a[n]`.*

带标记的数据可以连续出现多组，直到文件结束。`outmod = 0` 表示输出精确值。

*Tagged cases may follow one another until end of file. `outmod = 0` means that the exact value is printed.*

#### 输出格式 / *Output Format*

对每组数据，按 $`p = 1, 2, \dots, n`$ 的顺序输出 $`n`$ 行，每行一个整数，即位置 $`p`$ 的分量（或其对 `outmod` 取模的结果）。

*For each test case, print $`n`$ lines in the order $`p = 1, 2, \dots, n`$, each containing one integer: the weight of position $`p`$ (or that weight modulo `outmod`).*

#### 数据范围 / *Constraints*

- **Level 1**：$`1 \le n \le 2000`$，$`k = 0`$，$`\lvert a[i] \rvert \le 10^9`$；所有读数互不相同。
- *Level 1: $`1 \le n \le 2000`$, $`k = 0`$, $`\lvert a[i] \rvert \le 10^9`$; all readings are distinct.*
- **Level 2**：$`1 \le n \le 2000`$，$`0 \le k`$，$`\lvert a[i] \rvert \le 10^9`$，读数允许相等或为负；`outmod = 0`，或 `outmod` 为不超过 $`10^9+7`$ 的正整数。参考实现的复杂度随 $`k`$ 线性增长，随附测试覆盖 $`k \le 5`$。
- *Level 2: $`1 \le n \le 2000`$, $`0 \le k`$, $`\lvert a[i] \rvert \le 10^9`$, and readings may be equal or negative; `outmod = 0`, or `outmod` is a positive integer at most $`10^9+7`$. The reference implementations scale linearly with $`k`$, and the shipped tests cover $`k \le 5`$.*

#### 样例 / *Samples*

**样例 1 输入（Level 1）/ *Sample 1 Input (Level 1)***

```
3
2 1 3
```

**样例 1 输出 / *Sample 1 Output***

```
5
4
6
```

**样例 2 输入（Level 2）/ *Sample 2 Input (Level 2)***

```
2 3 0
2 1 3
3 4 2 1000000007
5 3 5 1
```

**样例 2 输出 / *Sample 2 Output***

```
11
8
14
100
68
135
30
```

#### 样例解释 / *Explanation*

样例 1 中 $`k = 0`$，每段残卷的贡献就是 $`\mathrm{pos}(p, L, R)`$。对 $`p = 1`$：残卷 $`[1,1]`$ 上只有读数 2，位置为 1；残卷 $`[1,2]`$ 排序后为 $`(1, 2)`$，位置 1 的砝码排在第 2 位；残卷 $`[1,3]`$ 排序后为 $`(1, 2, 3)`$，位置 1 的砝码排在第 2 位。总和为 $`1 + 2 + 2 = 5`$。

*In Sample 1, $`k = 0`$, so the contribution of each fragment is simply $`\mathrm{pos}(p, L, R)`$. For $`p = 1`$: fragment $`[1,1]`$ holds only the reading 2, at position 1; fragment $`[1,2]`$ sorts to $`(1, 2)`$, and the weight from position 1 stands 2nd; fragment $`[1,3]`$ sorts to $`(1, 2, 3)`$, and the weight from position 1 stands 2nd. The total is $`1 + 2 + 2 = 5`$.*

对 $`p = 2`$：包含它的残卷为 $`[1,2]`$、$`[1,3]`$、$`[2,2]`$、$`[2,3]`$，位置 2 的砝码（读数 1）分别排在第 1、1、1、1 位，总和为 4。对 $`p = 3`$：残卷 $`[1,3]`$、$`[2,3]`$、$`[3,3]`$ 中它分别排在第 3、2、1 位，总和为 6。

*For $`p = 2`$: the fragments containing it are $`[1,2]`$, $`[1,3]`$, $`[2,2]`$ and $`[2,3]`$, and the weight from position 2 (reading 1) stands 1st in each of them, for a total of 4. For $`p = 3`$: in fragments $`[1,3]`$, $`[2,3]`$ and $`[3,3]`$ it stands 3rd, 2nd and 1st, for a total of 6.*

样例 2 的第一组数据是同一卷轴在 $`k = 1`$ 下的结果，此时每段残卷的贡献要再乘以它的长度；第二组数据使用 $`k = 2`$，并将结果对 $`10^9 + 7`$ 取模。

*The first case of Sample 2 is the same scroll with $`k = 1`$, where each fragment's contribution is multiplied by its length; the second case uses $`k = 2`$ and reports the results modulo $`10^9 + 7`$.*

*Note on provenance / 来源说明*：Yizhu did not write source code for this problem, approaching it conceptually from an **order-rearrangement / contribution perspective**; all five implementations below are freshly authored from scratch.

<details>
<summary><strong>析出题解 / Walkthrough（展开查看数学模型与最优复杂度）</strong></summary>

##### 数学模型析出 / *Extracted Model*

把校准架上的位置翻译成计数：砝码排在位置 $`p`$ 的砝码之前或与它同一位置，当且仅当其读数不超过 $`a[p]`$（相同读数中 $`p`$ 被放在最右端，所以所有相同读数都算在内）。因此

*Translating the position on the calibration rack into a count: a weight stands before the weight from position $`p`$, or at its place, if and only if its reading does not exceed $`a[p]`$ (since $`p`$ is placed rightmost among equal readings, every equal reading is included). Hence*

> $`\displaystyle \mathrm{pos}(p, L, R) = \mathrm{rank}(p, L, R) := \lvert \{ j \in [L, R] : a[j] \le a[p] \} \rvert,`$

于是位置 $`p`$ 的分量为 $`\sum_{L \le p \le R} (R - L + 1)^k \cdot \mathrm{rank}(p, L, R)`$。

*and the weight of position $`p`$ is $`\sum_{L \le p \le R} (R - L + 1)^k \cdot \mathrm{rank}(p, L, R)`$.*

按读数升序分批激活位置（读数相等的位置作为同一批，先全部激活再统一查询），则 $`\mathrm{rank}(p, L, R)`$ 等于已激活位置 $`j`$ 中落在 $`[L, R]`$ 内的个数。于是 $`p`$ 的答案可以拆成所有已激活下标 $`j`$ 对同时包含 $`j`$ 与 $`p`$ 的残卷的贡献之和。

*Activate positions in batches of increasing reading (positions with equal readings form one batch, which is fully activated before any of its members is queried); then $`\mathrm{rank}(p, L, R)`$ equals the number of activated positions $`j`$ that lie in $`[L, R]`$. The answer for $`p`$ therefore splits into the sum, over all activated indices $`j`$, of the contributions of fragments containing both $`j`$ and $`p`$.*

用**二项式矩分解（binomial moment decomposition）**把 $`(R - L + 1)^k = ((R+1) - L)^k`$ 中的 $`L`$ 与 $`R`$ 彻底分离：

*The **binomial moment decomposition** separates $`L`$ and $`R`$ completely in $`(R - L + 1)^k = ((R+1) - L)^k`$:*

> $`\displaystyle (R - L + 1)^k = \sum_{m=0}^{k} \binom{k}{m} (-1)^{k-m} (R + 1)^m L^{k-m}`$

预处理前缀幂和 $`P_r(u) = \sum_{L=1}^{u} L^r`$ 与后缀幂和 $`Q_m(v) = \sum_{R=v}^{n} (R+1)^m`$。对固定的已激活 $`j \le p`$，左端点取遍 $`1 \le L \le j`$、右端点取遍 $`p \le R \le n`$；对 $`j > p`$，左端点取遍 $`1 \le L \le p`$、右端点取遍 $`j \le R \le n`$。合并后每个 $`p`$ 的总贡献成为如下卷积：

*Precompute the prefix power sums $`P_r(u) = \sum_{L=1}^{u} L^r`$ and the suffix power sums $`Q_m(v) = \sum_{R=v}^{n} (R+1)^m`$. For a fixed activated $`j \le p`$, the left endpoint ranges over $`1 \le L \le j`$ and the right endpoint over $`p \le R \le n`$; for $`j > p`$, the left endpoint ranges over $`1 \le L \le p`$ and the right endpoint over $`j \le R \le n`$. Collecting terms, the total contribution for each $`p`$ becomes the following convolution:*

> $`\displaystyle \mathrm{ans}_k[p] = \sum_{m=0}^{k} \binom{k}{m} (-1)^{k-m} \left( Q_m(p) \sum_{\text{active } j \le p} P_{k-m}(j) + P_{k-m}(p) \sum_{\text{active } j > p} Q_m(j) \right)`$

只需 $`2(k+1)`$ 棵**树状数组（Fenwick tree / BIT）**维护单点加与前缀和，无需带多项式懒标记的线段树。总时间复杂度为 $`O((k+1)\, n \log n)`$，空间复杂度为 $`O((k+1)\, n)`$。

*Only $`2(k+1)`$ **Fenwick trees (BIT)** are needed, supporting point updates and prefix sums, with no segment tree carrying polynomial lazy tags. The total time complexity is $`O((k+1)\, n \log n)`$ and the space complexity is $`O((k+1)\, n)`$.*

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
- C++20: [`algo-showcase/problems/stage-03-tidal-astrolabe/solutions/03-tidal_astrolabe.cpp`](algo-showcase/problems/stage-03-tidal-astrolabe/solutions/03-tidal_astrolabe.cpp)
- Rust: [`algo-showcase/problems/stage-03-tidal-astrolabe/solutions/03-tidal_astrolabe.rs`](algo-showcase/problems/stage-03-tidal-astrolabe/solutions/03-tidal_astrolabe.rs)
- Go: [`algo-showcase/problems/stage-03-tidal-astrolabe/solutions/03-tidal_astrolabe.go`](algo-showcase/problems/stage-03-tidal-astrolabe/solutions/03-tidal_astrolabe.go)
- Python 3: [`algo-showcase/problems/stage-03-tidal-astrolabe/solutions/03-tidal_astrolabe.py`](algo-showcase/problems/stage-03-tidal-astrolabe/solutions/03-tidal_astrolabe.py)
- Node.js: [`algo-showcase/problems/stage-03-tidal-astrolabe/solutions/03-tidal_astrolabe.js`](algo-showcase/problems/stage-03-tidal-astrolabe/solutions/03-tidal_astrolabe.js)

---
### Stage 4 · 抄经院的三重火漆秘匣 / *The Scriptorium's Threefold Wax-Seal Coffer*

> 古老抄经院的藏宝匣上刻着一道奇异的符锁：匣前长卷的每一格只能填入 $`[l, r]`$ 之间的秘数，唯有整卷总和恰能被 $`3`$ 整除的抄本，才能令三枚火漆印同时熔解、开启暗格。
>
> *A sealed coffer in an ancient scriptorium bears a curious rune-lock: each cell of its scroll accepts only an integer from $`[l, r]`$, and only a sequence whose total divides cleanly by $`3`$ will melt the threefold wax seal and spring the clasp.*
>
> 而在失传的后半卷秘典里，单重契印已不足以启封——数道彼此独立的高阶符契必须在同一刻严丝合缝，长卷更被秘法延展至 $`10^{18}`$ 格，远非任何抄经人穷尽一生所能逐格写完。
>
> *In the lost second codex, a single seal no longer parts the lock: several distinct moduli and higher-order tallies must align at once across an enchanted scroll of $`10^{18}`$ entries—far beyond what any scribe could ever trace cell by cell.*

#### 题目描述 / *Problem Statement*

一份抄本是一个长度为 $`n`$ 的序列 $`(a_1, a_2, \dots, a_n)`$，其中每个 $`a_i`$ 都是闭区间 $`[l, r]`$ 内的整数。不同位置上的取值相互独立，因此两个序列只要有某一位置不同，就算作不同的抄本。请统计满足给定符契条件的抄本数量。

*A manuscript is a sequence $`(a_1, a_2, \dots, a_n)`$ of length $`n`$, where every $`a_i`$ is an integer in the closed interval $`[l, r]`$. The entries at different positions are chosen independently, so two sequences count as different manuscripts whenever they differ in at least one position. Count the manuscripts that satisfy the given seal conditions.*

- **Level 1**：统计满足 $`a_1 + a_2 + \dots + a_n`$ 能被 $`3`$ 整除的抄本数量。
- *Level 1: count the manuscripts for which $`a_1 + a_2 + \dots + a_n`$ is divisible by $`3`$.*
- **Level 2 与 Level 3**：给定 $`d`$ 道符契。第 $`j`$ 道符契由模数 $`M_j`$、特征编号 $`f_j`$ 与目标余数 $`t_j`$ 描述，要求

*Levels 2 and 3: $`d`$ seals are given. Seal $`j`$ is described by a modulus $`M_j`$, a feature code $`f_j`$ and a target residue $`t_j`$, and requires*

```math
\sum_{i=1}^{n} f_j(a_i) \equiv t_j \pmod{M_j}, \qquad j = 1, 2, \dots, d.
```

特征编号的含义为：$`f_j = 1`$ 表示 $`f_j(v) = v`$；$`f_j = 2`$ 表示 $`f_j(v) = v^2`$；$`f_j = 3`$ 表示 $`f_j(v) = v^3`$；$`f_j = 4`$ 表示当 $`v`$ 为偶数时 $`f_j(v) = 1`$，当 $`v`$ 为奇数时 $`f_j(v) = 0`$。一份抄本必须同时满足全部 $`d`$ 道符契才被计入。Level 3 与 Level 2 的题意相同，但 $`n, l, r`$ 的规模更大。

*The feature codes mean: $`f_j = 1`$ stands for $`f_j(v) = v`$; $`f_j = 2`$ stands for $`f_j(v) = v^2`$; $`f_j = 3`$ stands for $`f_j(v) = v^3`$; and $`f_j = 4`$ stands for $`f_j(v) = 1`$ when $`v`$ is even and $`f_j(v) = 0`$ when $`v`$ is odd. A manuscript is counted only if it satisfies all $`d`$ seals simultaneously. Level 3 asks the same question as Level 2, but $`n, l, r`$ may be much larger.*

当 $`n = 0`$ 时，只有一个空抄本，所有和都视为 0。

*When $`n = 0`$, there is a single empty manuscript, and every sum is regarded as 0.*

#### 输入格式 / *Input Format*

输入包含一组或多组询问，每组询问的第一个整数 `level` 表示关卡，询问一直持续到文件结束。

*The input contains one or more queries; the first integer `level` of each query indicates the level, and queries continue until end of file.*

- **Level 1**：`1 n l r outmod`
- *Level 1: `1 n l r outmod`*
- **Level 2**：`2 n l r outmod d M_1 M_2 ... M_d f_1 f_2 ... f_d t_1 t_2 ... t_d`
- *Level 2: `2 n l r outmod d M_1 M_2 ... M_d f_1 f_2 ... f_d t_1 t_2 ... t_d`*
- **Level 3**：`3 n l r outmod d M_1 M_2 ... M_d f_1 f_2 ... f_d t_1 t_2 ... t_d`
- *Level 3: `3 n l r outmod d M_1 M_2 ... M_d f_1 f_2 ... f_d t_1 t_2 ... t_d`*

`outmod = 0` 表示输出精确数量；否则输出数量对 `outmod` 取模的结果。

*`outmod = 0` means that the exact count is printed; otherwise the count is printed modulo `outmod`.*

#### 输出格式 / *Output Format*

对每组询问输出一行一个整数，即满足条件的抄本数量（或其对 `outmod` 取模的结果）。

*For each query print one line containing one integer: the number of manuscripts satisfying the conditions (or that number modulo `outmod`).*

#### 数据范围 / *Constraints*

- **Level 1 与 Level 2**：$`0 \le n`$，$`l \le r`$，规模适合逐项递推。
- *Levels 1 and 2: $`0 \le n`$, $`l \le r`$, at scales suited to step-by-step transitions.*
- **Level 3**：$`0 \le n \le 10^{18}`$，$`-10^{18} \le l \le r \le 10^{18}`$。
- *Level 3: $`0 \le n \le 10^{18}`$ and $`-10^{18} \le l \le r \le 10^{18}`$.*
- **Level 2 与 Level 3**：$`1 \le d \le 3`$，$`1 \le M_j \le 6`$，$`f_j \in \{1, 2, 3, 4\}`$，$`t_j`$ 为任意整数（按模 $`M_j`$ 理解）；`outmod = 0` 或 `outmod` 为正整数。
- *Levels 2 and 3: $`1 \le d \le 3`$, $`1 \le M_j \le 6`$, $`f_j \in \{1, 2, 3, 4\}`$, and $`t_j`$ is any integer (interpreted modulo $`M_j`$); `outmod = 0` or `outmod` is a positive integer.*

#### 样例 / *Samples*

**样例输入 / *Sample Input***

```
1 2 1 3 0
2 3 -2 3 0 2 2 5 1 4 1 0
3 1000000000000000000 -1000000000000000000 1000000000000000000 998244353 1 7 2 3
```

**样例输出 / *Sample Output***

```
3
27
318290496
```

#### 样例解释 / *Explanation*

第一组询问是 Level 1：$`n = 2`$，每格取 $`1, 2, 3`$ 之一。总和能被 3 整除的抄本恰有 $`(1, 2)`$、$`(2, 1)`$、$`(3, 3)`$ 三个。

*The first query is Level 1: $`n = 2`$, and each cell is one of $`1, 2, 3`$. Exactly three manuscripts have a total divisible by 3, namely $`(1, 2)`$, $`(2, 1)`$ and $`(3, 3)`$.*

第二组询问是 Level 2：$`n = 3`$，每格取 $`-2`$ 到 $`3`$ 之间的整数，共有 $`6^3 = 216`$ 份抄本。两道符契分别要求 $`a_1 + a_2 + a_3 \equiv 1 \pmod 2`$，以及偶数元素的个数 $`\equiv 0 \pmod 5`$。由于偶数元素至多 3 个，第二个条件等价于三个元素全为奇数；在所有元素都是奇数的抄本中，总和为奇数，恰好满足第一个条件。奇数为 $`-1, 1, 3`$，共 $`3^3 = 27`$ 份。

*The second query is Level 2: $`n = 3`$, each cell is an integer from $`-2`$ to $`3`$, and there are $`6^3 = 216`$ manuscripts in total. The two seals require $`a_1 + a_2 + a_3 \equiv 1 \pmod 2`$ and that the number of even entries is $`\equiv 0 \pmod 5`$. Since there are at most 3 even entries, the second condition means that all three entries are odd; in every such manuscript the total is odd, which satisfies the first condition. The odd values are $`-1, 1, 3`$, giving $`3^3 = 27`$ manuscripts.*

第三组询问是 Level 3：$`n = 10^{18}`$，取值范围是 $`[-10^{18}, 10^{18}]`$，唯一的符契要求 $`\sum_i a_i^2 \equiv 3 \pmod 7`$，结果对 $`998244353`$ 取模。

*The third query is Level 3: $`n = 10^{18}`$, the values range over $`[-10^{18}, 10^{18}]`$, the single seal requires $`\sum_i a_i^2 \equiv 3 \pmod 7`$, and the result is reported modulo $`998244353`$.*

<details>
<summary><strong>析出题解 / Walkthrough（展开查看数学模型与最优复杂度）</strong></summary>

##### 数学模型析出 / *Extracted Model*

把每份抄本的 $`d`$ 个累计余数看作有限阿贝尔群 $`G = \mathbb{Z}/M_1 \times \dots \times \mathbb{Z}/M_d`$ 中的一个元素，群的阶为 $`S = \prod_{j=1}^{d} M_j`$。每填入一个元素，就相当于把当前的分布向量与单步分布向量 $`D`$ 做一次群上的循环卷积；答案是 $`D`$ 的 $`n`$ 重卷积在目标余数组 $`(t_1, \dots, t_d)`$ 处的值。

*View the $`d`$ accumulated residues of a manuscript as one element of the finite abelian group $`G = \mathbb{Z}/M_1 \times \dots \times \mathbb{Z}/M_d`$ of order $`S = \prod_{j=1}^{d} M_j`$. Writing one more entry convolves the current distribution vector with the one-step distribution vector $`D`$ over the group, and the answer is the value of the $`n`$-fold convolution of $`D`$ at the target residue tuple $`(t_1, \dots, t_d)`$.*

两步优化直接达到最优复杂度：

*Two optimizations reach the optimal complexity directly:*

1. **整周期折叠（full-period folding）**：四个特征关于 $`v`$ 的联合取值以 $`L = \mathrm{lcm}(M_1, \dots, M_d, 2)`$ 的某个因子为周期，因此统计 $`[l, r]`$ 中各余数组出现的次数时，只需把区间长度按 $`L`$ 分成整周期的商与余数，代价从 $`O(r - l)`$ 降为 $`O(L)`$，从而支持 $`l, r \in [-10^{18}, 10^{18}]`$。
1. *Full-period folding: the joint values of the four features are periodic in $`v`$ with a period dividing $`L = \mathrm{lcm}(M_1, \dots, M_d, 2)`$, so counting how often each residue tuple occurs in $`[l, r]`$ only requires splitting the interval length by $`L`$ into a quotient of full periods and a remainder. The cost drops from $`O(r - l)`$ to $`O(L)`$, which supports $`l, r \in [-10^{18}, 10^{18}]`$.*
2. **群上循环卷积的快速幂（convolution exponentiation over the group）**：不构造 $`S \times S`$ 的转移矩阵（那样需要 $`O(S^3 \log n)`$），而是只维护长度为 $`S`$ 的分布向量，借助预计算的加法表 `add[a][b]` 做二分幂。这样时间复杂度为 $`O(S^2 \log n)`$，空间复杂度为 $`O(S)`$。Level 1 与 Level 2 也可以用按位置逐项推进的动态规划完成。
2. *Convolution exponentiation over the group: instead of building an $`S \times S`$ transition matrix (which would cost $`O(S^3 \log n)`$), keep only a distribution vector of length $`S`$ and exponentiate by squaring with a precomputed addition table `add[a][b]`. This takes $`O(S^2 \log n)`$ time and $`O(S)`$ space. Levels 1 and 2 can also be solved by a dynamic program that advances one position at a time.*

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
- C++20: [`algo-showcase/problems/stage-04-scriptorium-coffer/solutions/04-scriptorium_coffer.cpp`](algo-showcase/problems/stage-04-scriptorium-coffer/solutions/04-scriptorium_coffer.cpp)
- Rust: [`algo-showcase/problems/stage-04-scriptorium-coffer/solutions/04-scriptorium_coffer.rs`](algo-showcase/problems/stage-04-scriptorium-coffer/solutions/04-scriptorium_coffer.rs)
- Go: [`algo-showcase/problems/stage-04-scriptorium-coffer/solutions/04-scriptorium_coffer.go`](algo-showcase/problems/stage-04-scriptorium-coffer/solutions/04-scriptorium_coffer.go)
- Python 3: [`algo-showcase/problems/stage-04-scriptorium-coffer/solutions/04-scriptorium_coffer.py`](algo-showcase/problems/stage-04-scriptorium-coffer/solutions/04-scriptorium_coffer.py)
- Node.js: [`algo-showcase/problems/stage-04-scriptorium-coffer/solutions/04-scriptorium_coffer.js`](algo-showcase/problems/stage-04-scriptorium-coffer/solutions/04-scriptorium_coffer.js)

---
### Stage 5 · 偏心加隆的星纹卜盘 / *The Weighted Galleons of the Star-Etched Dish*

> 占卜塔阁楼的绒布卜盘里散落着 $`n`$ 枚被施加了不同偏向咒的金加隆，每一枚落地时显出圣徽正面的概率都各不相同，且以精确的分式刻在币缘（$`p_i = u_i / v_i`$，绝不借粗糙近似）。
>
> *Across the velvet divination dish in the attic lie $`n`$ golden Galleons, each charmed with its own subtle bias—its exact rational chance $`p_i = u_i / v_i`$ of landing crest-up etched cleanly along the rim, never blurred by approximation.*
>
> 初阶学徒将至多 $`2000`$ 枚金币一齐抛落，只求超过半数朝上的确切胜算；而当秘匣倾出整整 $`10^5`$ 枚失衡加隆，星盘追问的又是恰好落入任意区间 $`[L, R]`$ 枚朝上的精确星兆（对 $`998244353`$ 取模）——逐枚叠算的旧法早已赶不上沙漏倾尽的速度，唯有识破隐藏在无数硬币背后的汇合韵律，方能一息定音。
>
> *An apprentice tosses up to $`2000`$ coins at once, asking only the exact odds that strictly more than half land crest-up; yet when the coffer spills a full $`10^5`$ weighted Galleons and demands the exact omen for any count in $`[L, R]`$ modulo $`998244353`$, tallying coin by coin runs dry long before the hourglass empties—only by hearing how the coins gather in unison can you read the dish in a single breath.*

#### 题目描述 / *Problem Statement*

有 $`n`$ 枚硬币，所有硬币同时抛出，且各枚硬币的结果相互独立。第 $`i`$ 枚硬币正面朝上的概率是有理数 $`u_i / v_i`$。记 $`X`$ 为正面朝上的硬币枚数。

*There are $`n`$ coins, all tossed at once, and the outcomes of different coins are independent. Coin $`i`$ lands heads with probability $`u_i / v_i`$. Let $`X`$ be the number of coins that land heads.*

- **Level 1**：求 $`X > \lfloor n/2 \rfloor`$ 的概率，即正面朝上的枚数严格超过半数的概率。
- *Level 1: compute the probability that $`X > \lfloor n/2 \rfloor`$, that is, that strictly more than half of the coins land heads.*
- **Level 2**：另给定两个整数 $`L, R`$，求 $`L \le X \le R`$ 的概率。
- *Level 2: two further integers $`L, R`$ are given; compute the probability that $`L \le X \le R`$.*

所求概率是一个有理数。请输出它对 $`998244353`$ 取模的结果：若概率为 $`a/b`$（$`a, b`$ 为整数且 $`b`$ 不被 $`998244353`$ 整除），输出 $`a \cdot b^{-1} \bmod 998244353`$，其中 $`b^{-1}`$ 是 $`b`$ 在模 $`998244353`$ 意义下的逆元。

*The required probability is a rational number. Print it modulo $`998244353`$: if the probability equals $`a/b`$ (with $`a, b`$ integers and $`b`$ not divisible by $`998244353`$), print $`a \cdot b^{-1} \bmod 998244353`$, where $`b^{-1}`$ is the inverse of $`b`$ modulo $`998244353`$.*

#### 输入格式 / *Input Format*

输入包含一组或多组询问，直到文件结束。每组询问的第一个整数是关卡标记：

*The input contains one or more queries, until end of file. The first integer of each query is the level tag:*

- **Level 1**：`1 n u_1 v_1 u_2 v_2 ... u_n v_n`
- *Level 1: `1 n u_1 v_1 u_2 v_2 ... u_n v_n`*
- **Level 2**：`2 n L R u_1 v_1 u_2 v_2 ... u_n v_n`
- *Level 2: `2 n L R u_1 v_1 u_2 v_2 ... u_n v_n`*

#### 输出格式 / *Output Format*

对每组询问输出一行一个整数，即所求概率对 $`998244353`$ 取模的结果。

*For each query print one line containing one integer: the required probability modulo $`998244353`$.*

#### 数据范围 / *Constraints*

- **Level 1**：$`1 \le n \le 2000`$。
- *Level 1: $`1 \le n \le 2000`$.*
- **Level 2**：$`1 \le n \le 10^5`$，$`0 \le L \le R \le n`$。
- *Level 2: $`1 \le n \le 10^5`$ and $`0 \le L \le R \le n`$.*
- $`0 \le u_i`$，$`1 \le v_i`$，$`u_i / v_i \le 1`$，且 $`v_i`$ 不被 $`998244353`$ 整除。
- *$`0 \le u_i`$, $`1 \le v_i`$, $`u_i / v_i \le 1`$, and $`v_i`$ is not divisible by $`998244353`$.*

#### 样例 / *Samples*

**样例输入 / *Sample Input***

```
1 3 1 2 1 2 1 2
2 3 1 2 1 2 1 2 1 2
2 2 0 0 1 3 2 5
```

**样例输出 / *Sample Output***

```
499122177
249561089
199648871
```

#### 样例解释 / *Explanation*

第一组询问是 Level 1：3 枚公平硬币，$`\lfloor 3/2 \rfloor = 1`$，所以要求正面枚数为 2 或 3 的概率，即 $`3/8 + 1/8 = 1/2`$。$`1/2`$ 对 $`998244353`$ 取模为 $`499122177`$。

*The first query is Level 1: 3 fair coins, and $`\lfloor 3/2 \rfloor = 1`$, so the probability that 2 or 3 coins land heads is required, which is $`3/8 + 1/8 = 1/2`$. Modulo $`998244353`$, $`1/2`$ equals $`499122177`$.*

第二组询问是 Level 2：同样的 3 枚公平硬币，要求正面枚数在 $`[1, 2]`$ 内，概率为 $`3/8 + 3/8 = 3/4`$，对 $`998244353`$ 取模为 $`249561089`$。

*The second query is Level 2: the same 3 fair coins, asking for the probability that the number of heads lies in $`[1, 2]`$, which is $`3/8 + 3/8 = 3/4`$; modulo $`998244353`$ this equals $`249561089`$.*

第三组询问要求两枚硬币都反面朝上，概率为 $`(1 - 1/3)(1 - 2/5) = \tfrac23 \cdot \tfrac35 = \tfrac25`$，对 $`998244353`$ 取模为 $`199648871`$。

*The third query asks for both coins to land tails, which has probability $`(1 - 1/3)(1 - 2/5) = \tfrac23 \cdot \tfrac35 = \tfrac25`$; modulo $`998244353`$ this equals $`199648871`$.*

<details>
<summary><strong>析出题解 / Walkthrough（展开查看数学模型与最优复杂度）</strong></summary>

##### 数学模型析出 / *Extracted Model*

$`X`$ 服从**泊松二项分布（Poisson binomial distribution）**，其概率生成函数为

*$`X`$ follows the **Poisson binomial distribution**, whose probability generating function is*

> $`\displaystyle F(x) = \prod_{i=1}^{n} \big((1 - p_i) + p_i x\big)`$

其中 $`[x^k] F(x)`$ 就是 $`X = k`$ 的概率，所有运算都在模 $`998244353`$ 下进行。

*where $`[x^k] F(x)`$ is the probability that $`X = k`$, and all arithmetic is performed modulo $`998244353`$.*

- **Level 1**：逐枚硬币做一次线性卷积式的动态规划，令 $`\mathrm{dp}[j]`$ 为当前正面恰有 $`j`$ 枚的概率，时间复杂度 $`O(n^2)`$，空间复杂度 $`O(n)`$。
- *Level 1: process the coins one by one with a dynamic program in the style of linear convolution, where $`\mathrm{dp}[j]`$ is the probability of exactly $`j`$ heads so far; this takes $`O(n^2)`$ time and $`O(n)`$ space.*
- **Level 2**：模数 $`998244353 = 119 \cdot 2^{23} + 1`$ 是适合数论变换的素数，原根为 $`g = 3`$。用**分治数论变换（divide-and-conquer NTT）**把 $`n`$ 个一次多项式自底向上两两相乘，每层的总代价为 $`O(n \log n)`$，共 $`O(\log n)`$ 层，因此整条概率分布在 $`O(n \log^2 n)`$ 时间内得到；最后再用 $`O(n)`$ 时间把下标在 $`[L, R]`$ 内的系数相加。
- *Level 2: the modulus $`998244353 = 119 \cdot 2^{23} + 1`$ is a prime suitable for number-theoretic transforms, with primitive root $`g = 3`$. **Divide-and-conquer NTT** multiplies the $`n`$ linear polynomials pairwise from the bottom up; each layer costs $`O(n \log n)`$ and there are $`O(\log n)`$ layers, so the whole distribution is obtained in $`O(n \log^2 n)`$ time; finally the coefficients with indices in $`[L, R]`$ are summed in $`O(n)`$ time.*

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
- C++20: [`algo-showcase/problems/stage-05-weighted-galleons/solutions/05-weighted_galleons.cpp`](algo-showcase/problems/stage-05-weighted-galleons/solutions/05-weighted_galleons.cpp)
- Rust: [`algo-showcase/problems/stage-05-weighted-galleons/solutions/05-weighted_galleons.rs`](algo-showcase/problems/stage-05-weighted-galleons/solutions/05-weighted_galleons.rs)
- Go: [`algo-showcase/problems/stage-05-weighted-galleons/solutions/05-weighted_galleons.go`](algo-showcase/problems/stage-05-weighted-galleons/solutions/05-weighted_galleons.go)
- Python 3: [`algo-showcase/problems/stage-05-weighted-galleons/solutions/05-weighted_galleons.py`](algo-showcase/problems/stage-05-weighted-galleons/solutions/05-weighted_galleons.py)
- Node.js: [`algo-showcase/problems/stage-05-weighted-galleons/solutions/05-weighted_galleons.js`](algo-showcase/problems/stage-05-weighted-galleons/solutions/05-weighted_galleons.js)

---
### Stage 6 · 折卷秘图的无声折痕 / *The Unfolded Creases of the Hidden Parchment*

> 藏宝室最深处锁着一条漫长的羊皮秘卷：古时守卷人依一道含 $`m`$ 步的咒语将其反复对折（每一步要么向左覆折、要么向右覆折），展开后纸面上便浮现出 $`2^m - 1`$ 道峰谷交错的无声折痕。
>
> *Locked in the deepest chamber lies a long parchment scroll: following an $`m`$-step incantation, the keeper folds it over and over—left or right at each step—until unfolding it reveals $`2^m - 1`$ silent ridges and valleys.*
>
> 若只问第 $`k`$ 道折痕是峰是谷，尚可借对称微光一眼看穿；可当秘咒被重复施展至 $`m \le 10^{18}`$ 折、纸面延展成无人能摊开的浩瀚长卷，你手中只有一段长度为 $`\lvert P \rvert \le 10^5`$ 的峰谷秘钥 $`P`$，究竟能在这整卷折痕里寻出多少处与秘钥严丝合缝的藏宝记号？
>
> *Asking whether the $`k`$-th crease is a peak or a valley can be divined at a glance; yet when the spell repeats to $`m \le 10^{18}`$ folds—far too vast to ever unroll—how many exact echoes of a $`\lvert P \rvert \le 10^5`$ crease-key $`P`$ lie hidden across the entire parchment?*

#### 题目描述 / *Problem Statement*

一条平铺的长卷按照折叠咒语依次对折 $`m`$ 次。折叠咒语是一个由字母 `L` 与 `R` 组成的序列 $`s_1 s_2 \dots s_m`$：`L` 表示向左覆折，`R` 表示向右覆折。全部展开后，纸面上从一端到另一端依次留下 $`2^m - 1`$ 道折痕，记这个折痕序列为 $`W_m`$，其中每道折痕是峰 `M` 或谷 `V`。

*A flat parchment is folded in half $`m`$ times, following a folding incantation. The incantation is a sequence $`s_1 s_2 \dots s_m`$ of letters `L` and `R`, where `L` means folding over to the left and `R` means folding over to the right. Once fully unfolded, the parchment bears $`2^m - 1`$ creases from one end to the other; denote this crease sequence by $`W_m`$, where each crease is a mountain `M` or a valley `V`.*

$`W_m`$ 按如下规则递归确定。记 $`W_0`$ 为空序列。对 $`i \ge 1`$，设 $`c_i = \texttt{V}`$（若 $`s_i = \texttt{L}`$）或 $`c_i = \texttt{M}`$（若 $`s_i = \texttt{R}`$），则

*$`W_m`$ is determined recursively as follows. Let $`W_0`$ be the empty sequence. For $`i \ge 1`$, set $`c_i = \texttt{V}`$ if $`s_i = \texttt{L}`$ and $`c_i = \texttt{M}`$ if $`s_i = \texttt{R}`$; then*

```math
W_i = W_{i-1} \;+\; c_i \;+\; \overline{\mathrm{rev}(W_{i-1})},
```

其中 $`+`$ 表示序列拼接，$`\mathrm{rev}`$ 表示逆序，$`\overline{W}`$ 表示把每个 `M` 换成 `V`、每个 `V` 换成 `M`。

*where $`+`$ denotes concatenation, $`\mathrm{rev}`$ denotes reversal, and $`\overline{W}`$ denotes replacing every `M` by `V` and every `V` by `M`.*

- **Level 1**：给定折叠咒语与位置 $`k`$，输出 $`W_m`$ 的第 $`k`$ 道折痕。
- *Level 1: given the folding incantation and a position $`k`$, print the $`k`$-th crease of $`W_m`$.*
- **Level 2**：折叠咒语由一个周期串循环生成：第 $`i`$ 步的方向是周期串的第 $`((i-1) \bmod T) + 1`$ 个字符，其中 $`T`$ 是周期串的长度。给定周期串、折叠次数 $`m`$ 与一个由 `M`、`V` 组成的模式串 $`P`$，求 $`P`$ 在 $`W_m`$ 中作为连续子串出现的次数（不同的起始位置分别计数，允许重叠），并对 $`10^9 + 7`$ 取模。
- *Level 2: the folding incantation is generated cyclically from a period string: the direction of step $`i`$ is the $`((i-1) \bmod T) + 1`$-th character of the period string, where $`T`$ is its length. Given the period string, the number of folds $`m`$ and a pattern $`P`$ consisting of `M` and `V`, count the occurrences of $`P`$ as a contiguous substring of $`W_m`$ (different starting positions are counted separately, and overlaps are allowed), modulo $`10^9 + 7`$.*

#### 输入格式 / *Input Format*

输入包含一组或多组询问，直到文件结束。每组询问的第一个整数是关卡标记：

*The input contains one or more queries, until end of file. The first integer of each query is the level tag:*

- **Level 1**：`1 <fold_seq> <k>`，其中 `<fold_seq>` 是长度为 $`m`$ 的折叠咒语。
- *Level 1: `1 <fold_seq> <k>`, where `<fold_seq>` is the folding incantation of length $`m`$.*
- **Level 2**：`2 <period_str> <m> <pattern_P>`。
- *Level 2: `2 <period_str> <m> <pattern_P>`.*

字母大小写不敏感。

*Letters are case-insensitive.*

#### 输出格式 / *Output Format*

- **Level 1**：每组询问输出一行，为 `M` 或 `V`。
- *Level 1: for each query print one line, either `M` or `V`.*
- **Level 2**：每组询问输出一行一个整数，即出现次数对 $`10^9 + 7`$ 取模的结果。
- *Level 2: for each query print one line containing one integer, the number of occurrences modulo $`10^9 + 7`$.*

#### 数据范围 / *Constraints*

- **Level 1**：$`1 \le m`$，$`1 \le k \le 2^m - 1`$，且 $`k`$ 在 64 位无符号整数范围内。
- *Level 1: $`1 \le m`$, $`1 \le k \le 2^m - 1`$, and $`k`$ fits in a 64-bit unsigned integer.*
- **Level 2**：$`0 \le m \le 10^{18}`$，$`1 \le \lvert P \rvert \le 10^5`$，周期串非空且由 `L`、`R` 组成。当 $`m = 0`$ 时 $`W_0`$ 为空，出现次数为 0。
- *Level 2: $`0 \le m \le 10^{18}`$, $`1 \le \lvert P \rvert \le 10^5`$, and the period string is non-empty and consists of `L` and `R`. When $`m = 0`$, $`W_0`$ is empty and the count is 0.*

#### 样例 / *Samples*

**样例输入 / *Sample Input***

```
1 LRL 3
1 LRL 4
2 LR 3 MV
2 L 4 V
```

**样例输出 / *Sample Output***

```
M
V
1
8
```

#### 样例解释 / *Explanation*

折叠咒语 `LRL` 生成的折痕序列为 $`W_3 = \texttt{VMMVVVM}`$：第一次向左覆折得到 `V`；第二次向右覆折得到 `V` + `M` + `M` = `VMM`；第三次向左覆折得到 `VMM` + `V` + `VVM` = `VMMVVVM`。因此第 3 道折痕是 `M`，第 4 道折痕是 `V`。

*The folding incantation `LRL` produces the crease sequence $`W_3 = \texttt{VMMVVVM}`$: the first fold, to the left, gives `V`; the second fold, to the right, gives `V` + `M` + `M` = `VMM`; the third fold, to the left, gives `VMM` + `V` + `VVM` = `VMMVVVM`. Hence the 3rd crease is `M` and the 4th crease is `V`.*

第三组询问的周期串为 `LR`、折叠 3 次，咒语同样是 `LRL`，所以 $`W_3 = \texttt{VMMVVVM}`$。模式 `MV` 只在第 2–3 道折痕处出现一次。

*In the third query the period string is `LR` and there are 3 folds, so the incantation is again `LRL` and $`W_3 = \texttt{VMMVVVM}`$. The pattern `MV` occurs only once, at creases 2–3.*

第四组询问的咒语为 `LLLL`，$`W_4 = \texttt{VVMVVMMVVVMMVMM}`$，其中字母 `V` 共出现 8 次。

*In the fourth query the incantation is `LLLL`, and $`W_4 = \texttt{VVMVVMMVVVMMVMM}`$, in which the letter `V` occurs 8 times.*

<details>
<summary><strong>析出题解 / Walkthrough（展开查看数学模型与最优复杂度）</strong></summary>

##### 数学模型析出 / *Extracted Model*

$`W_m`$ 是**广义折纸序列（generalized paperfolding sequence）**，也就是龙曲线折痕序列在任意折叠方向下的推广。由递归定义可知，$`W_m`$ 的一类位置（按 1 起标号的奇数位置或偶数位置，取决于拼接顺序）上的字母是 $`c_m, \overline{c_m}, c_m, \overline{c_m}, \dots`$ 这样的交替序列，另一类位置则完整地保留了前 $`m-1`$ 次折叠的折痕结构。

*$`W_m`$ is a **generalized paperfolding sequence**, the extension of the dragon-curve crease sequence to arbitrary folding directions. The recursive definition shows that the letters on one parity class of positions of $`W_m`$ (the odd or the even 1-based positions, depending on the concatenation order) form the alternating sequence $`c_m, \overline{c_m}, c_m, \overline{c_m}, \dots`$, while the other parity class retains the full crease structure of the first $`m-1`$ folds.*

- **Level 1（$`O(1)`$ 位运算）**：把 $`k`$ 写成 $`k = 2^a (2b + 1)`$，其中 $`a`$ 是 $`k`$ 末尾零的个数，$`b = k \gg (a+1)`$。反复去掉因子 2 相当于沿偶数位置回到更早的折痕序列，最终 $`k`$ 对应第 $`m - a`$ 次折叠产生的折痕，并且当 $`b`$ 为奇数时取反。
- *Level 1 ($`O(1)`$ bit operations): write $`k = 2^a (2b + 1)`$, where $`a`$ is the number of trailing zeros of $`k`$ and $`b = k \gg (a+1)`$. Repeatedly removing a factor of 2 corresponds to following even positions back to an earlier crease sequence; in the end $`k`$ corresponds to the crease created by fold $`m - a`$, flipped when $`b`$ is odd.*
- **Level 2（$`O(\lvert P \rvert + \log m)`$）**：对 $`\lvert P \rvert \ge 2`$，匹配的起始位置 `pos` 按奇偶分为两类。
- *Level 2 ($`O(\lvert P \rvert + \log m)`$): for $`\lvert P \rvert \ge 2`$, a starting position `pos` of a match falls into one of two parity classes.*

1. **奇数起点**（`pos = 2j + 1`）：$`P`$ 的第 1、3、5、…… 个字符必须严格交替，并且它们共同决定 $`j`$ 的奇偶；而 $`P`$ 的第 2、4、6、…… 个字符必须作为连续子串出现在 $`W_{m-1}`$ 中，其起始位置的奇偶也被唯一确定。
1. *Odd start (`pos = 2j + 1`): characters 1, 3, 5, … of $`P`$ must strictly alternate, and together they determine the parity of $`j`$; characters 2, 4, 6, … of $`P`$ must occur as a contiguous substring of $`W_{m-1}`$, and the parity of that starting position is also uniquely determined.*
2. **偶数起点**（`pos = 2j`）：$`P`$ 的第 2、4、6、…… 个字符必须严格交替并决定 $`j`$ 的奇偶；而 $`P`$ 的第 1、3、5、…… 个字符必须作为连续子串出现在 $`W_{m-1}`$ 中，起始位置的奇偶同样被唯一确定。
2. *Even start (`pos = 2j`): characters 2, 4, 6, … of $`P`$ must strictly alternate and determine the parity of $`j`$; characters 1, 3, 5, … of $`P`$ must occur as a contiguous substring of $`W_{m-1}`$, and the parity of that starting position is likewise uniquely determined.*

关键在于：只有最顶层（没有奇偶约束时）最多分成两条递归分支；一旦进入子问题，奇偶约束已经固定，每层至多只有一条可行分支，并且模式长度每次严格减半。递归到 $`\lvert P \rvert = 1`$ 时，利用 $`W_m`$ 中单个字母在奇数位置与偶数位置上的出现次数有闭式（可用 $`O(\log m)`$ 的快速幂求出），即可结束。因此总复杂度为 $`O(\lvert P \rvert + \log m)`$。

*The key point is that only the top level (where there is no parity constraint) can split into two recursive branches; once a subproblem is entered, the parity constraint is fixed, so each level has at most one feasible branch, and the pattern length is strictly halved each time. When the recursion reaches $`\lvert P \rvert = 1`$, it finishes with the closed-form counts of a single letter among the odd and even positions of $`W_m`$, computable by fast exponentiation in $`O(\log m)`$. The total complexity is therefore $`O(\lvert P \rvert + \log m)`$.*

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
- C++20: [`algo-showcase/problems/stage-06-hidden-parchment/solutions/06-hidden_parchment.cpp`](algo-showcase/problems/stage-06-hidden-parchment/solutions/06-hidden_parchment.cpp)
- Rust: [`algo-showcase/problems/stage-06-hidden-parchment/solutions/06-hidden_parchment.rs`](algo-showcase/problems/stage-06-hidden-parchment/solutions/06-hidden_parchment.rs)
- Go: [`algo-showcase/problems/stage-06-hidden-parchment/solutions/06-hidden_parchment.go`](algo-showcase/problems/stage-06-hidden-parchment/solutions/06-hidden_parchment.go)
- Python 3: [`algo-showcase/problems/stage-06-hidden-parchment/solutions/06-hidden_parchment.py`](algo-showcase/problems/stage-06-hidden-parchment/solutions/06-hidden_parchment.py)
- Node.js: [`algo-showcase/problems/stage-06-hidden-parchment/solutions/06-hidden_parchment.js`](algo-showcase/problems/stage-06-hidden-parchment/solutions/06-hidden_parchment.js)

---
### Stage 7（终章 / *Grand Finale*）· 青铜鹰环的不遇微光 / *The Bronze Eagle's Riddle of Uncrossing Lanterns*

> 拉文克劳高塔门扉上的青铜鹰环从不索要口令，却偏爱向最具魔法天赋的学生降下额外的谜题：方格石庭的南廊立着 $`k`$ 位提灯者，北廊悬着 $`k`$ 盏待点的壁灯，每人每步只能向东或向北前行；第一重考验严令灯影绝不可在任何石砖上相逢，敏锐的答题者只需寥寥几笔便能算清所有合法步数。
>
> *The bronze eagle knocker on Ravenclaw Tower's door never asks for a password, yet delights in setting an extra riddle for the most gifted minds: $`k`$ lantern-bearers at the south arcade of a tiled courtyard march east or north toward $`k`$ unlit sconces in the north, and in the first trial no two flames may ever meet on the same stone—a count the sharp-witted can tally in a few swift strokes.*
>
> 若鹰环撤去“不可相逢”的禁令、只追问总数的奇偶，纵使庭院扩至 $`10^{18}`$ 步之遥，灵光仍能瞬息洞穿；可一旦鹰环轻声追问奇素数下的完整余数，昔日的捷径便如薄雾般骤然消散，只留下一道陡峭而静默的古老峭壁。
>
> *Should the eagle lift the ban on crossing and ask only for parity, insight still pierces a courtyard $`10^{18}`$ tiles wide in an instant; yet let the knocker ask instead for the exact remainder under an odd prime, and every shortcut vanishes like mist before a steep and silent cliff.*

#### 题目描述 / *Problem Statement*

考虑平面整数网格。在水平线 $`y = 0`$ 上有 $`k`$ 个起点，横坐标为 $`A_1 < A_2 < \dots < A_k`$；在水平线 $`y = H`$ 上有 $`k`$ 个终点，横坐标为 $`B_1 < B_2 < \dots < B_k`$。一条路径从某个起点出发、到达某个终点，每一步只能向右 $`(+1, 0)`$ 或向上 $`(0, +1)`$。

*Consider the integer grid in the plane. On the horizontal line $`y = 0`$ there are $`k`$ starting points with x-coordinates $`A_1 < A_2 < \dots < A_k`$; on the horizontal line $`y = H`$ there are $`k`$ finishing points with x-coordinates $`B_1 < B_2 < \dots < B_k`$. A path starts at one starting point and ends at one finishing point, and every step goes either right $`(+1, 0)`$ or up $`(0, +1)`$.*

- **Level 1**：统计 $`k`$ 条路径 $`(P_1, P_2, \dots, P_k)`$ 的组数，其中 $`P_i`$ 从起点 $`A_i`$ 走到终点 $`B_i`$，并且任意两条路径都没有公共格点。输出组数对 $`998244353`$ 取模的结果。
- *Level 1: count the tuples of $`k`$ paths $`(P_1, P_2, \dots, P_k)`$ in which $`P_i`$ goes from starting point $`A_i`$ to finishing point $`B_i`$ and no two paths share a grid point. Print the count modulo $`998244353`$.*
- **Level 2A 与 Level 2B**：考虑所有配对方案。一个配对方案由 $`\{1, 2, \dots, k\}`$ 的一个排列 $`\pi`$ 与 $`k`$ 条路径组成，其中第 $`i`$ 条路径从起点 $`A_i`$ 走到终点 $`B_{\pi(i)}`$；路径之间允许相交或共用格点。统计所有配对方案的总数。Level 2A 输出这个总数对 $`2`$ 取模的结果；Level 2B 输出这个总数对 $`998244353`$ 取模的结果。
- *Levels 2A and 2B: consider all pairings. A pairing consists of a permutation $`\pi`$ of $`\{1, 2, \dots, k\}`$ together with $`k`$ paths, where the $`i`$-th path goes from starting point $`A_i`$ to finishing point $`B_{\pi(i)}`$; paths may cross or share grid points. Count all pairings. Level 2A prints this total modulo $`2`$, and Level 2B prints this total modulo $`998244353`$.*

#### 输入格式 / *Input Format*

输入包含一组或多组询问，直到文件结束。每组询问的格式为

*The input contains one or more queries, until end of file. Each query has the form*

```
<tag> k H A_1 A_2 ... A_k B_1 B_2 ... B_k
```

其中 `<tag>` 为 `1`、`2A` 或 `2B`（`2A`、`2B` 大小写不敏感），分别对应 Level 1、Level 2A 与 Level 2B。

*where `<tag>` is `1`, `2A` or `2B` (`2A` and `2B` are case-insensitive), corresponding to Level 1, Level 2A and Level 2B respectively.*

#### 输出格式 / *Output Format*

对每组询问输出一行一个整数，即该询问所要求的结果。

*For each query print one line containing one integer: the result required by that query.*

#### 数据范围 / *Constraints*

- **Level 1**：$`1 \le k \le 200`$，$`1 \le H \le 10^5`$，横坐标的跨度不超过 $`10^5`$。
- *Level 1: $`1 \le k \le 200`$, $`1 \le H \le 10^5`$, and the x-coordinates span at most $`10^5`$.*
- **Level 2A**：$`1 \le k \le 200`$，$`1 \le H \le 10^{18}`$，横坐标的跨度不超过 $`10^{18}`$。
- *Level 2A: $`1 \le k \le 200`$, $`1 \le H \le 10^{18}`$, and the x-coordinates span at most $`10^{18}`$.*
- **Level 2B**：$`1 \le k \le 20`$，$`1 \le H \le 10^5`$，横坐标的跨度不超过 $`10^5`$。
- *Level 2B: $`1 \le k \le 20`$, $`1 \le H \le 10^5`$, and the x-coordinates span at most $`10^5`$.*
- 所有坐标均为非负整数，且 $`A_1 < A_2 < \dots < A_k`$，$`B_1 < B_2 < \dots < B_k`$。
- *All coordinates are non-negative integers, with $`A_1 < A_2 < \dots < A_k`$ and $`B_1 < B_2 < \dots < B_k`$.*

#### 样例 / *Samples*

**样例输入 / *Sample Input***

```
1 2 2 0 1 1 2
2A 2 2 0 1 1 2
2B 2 2 0 1 1 2
```

**样例输出 / *Sample Output***

```
3
1
15
```

#### 样例解释 / *Explanation*

三组询问使用同一张网格：$`k = 2`$，$`H = 2`$，起点横坐标为 $`0, 1`$，终点横坐标为 $`1, 2`$。从横坐标 $`x`$ 的起点到横坐标 $`x + d`$ 的终点（$`d \ge 0`$）的路径数是 $`\binom{d + H}{H}`$。因此从 $`A_1`$ 到 $`B_1`$ 有 $`\binom{3}{2} = 3`$ 条，从 $`A_1`$ 到 $`B_2`$ 有 $`\binom{4}{2} = 6`$ 条，从 $`A_2`$ 到 $`B_1`$ 有 $`\binom{2}{2} = 1`$ 条，从 $`A_2`$ 到 $`B_2`$ 有 $`\binom{3}{2} = 3`$ 条。

*All three queries use the same grid: $`k = 2`$, $`H = 2`$, starting x-coordinates $`0, 1`$ and finishing x-coordinates $`1, 2`$. The number of paths from a starting point with x-coordinate $`x`$ to a finishing point with x-coordinate $`x + d`$ ($`d \ge 0`$) is $`\binom{d + H}{H}`$. Thus there are $`\binom{3}{2} = 3`$ paths from $`A_1`$ to $`B_1`$, $`\binom{4}{2} = 6`$ from $`A_1`$ to $`B_2`$, $`\binom{2}{2} = 1`$ from $`A_2`$ to $`B_1`$, and $`\binom{3}{2} = 3`$ from $`A_2`$ to $`B_2`$.*

Level 1 中，两条路径分别从 $`A_1`$ 到 $`B_1`$、从 $`A_2`$ 到 $`B_2`$，且不能共用格点，符合条件的路径组共有 3 组。Level 2B 允许任意配对：保持顺序的配对有 $`3 \cdot 3 = 9`$ 种，交换终点的配对有 $`6 \cdot 1 = 6`$ 种，共 15 种；Level 2A 输出 $`15 \bmod 2 = 1`$。

*In Level 1, the two paths go from $`A_1`$ to $`B_1`$ and from $`A_2`$ to $`B_2`$ and may not share a grid point; there are 3 such tuples. Level 2B allows any pairing: the order-preserving pairing gives $`3 \cdot 3 = 9`$ tuples and the swapped pairing gives $`6 \cdot 1 = 6`$ tuples, for a total of 15; Level 2A prints $`15 \bmod 2 = 1`$.*

<details>
<summary><strong>析出题解 / Walkthrough（展开查看数学模型与最优复杂度）</strong></summary>

##### 数学模型析出 / *Extracted Model*

定义路径计数矩阵 $`M_{i,j} = \binom{B_j - A_i + H}{H}`$（若 $`B_j < A_i`$ 则为 0）。三个关卡把**行列式（determinant）与积和式（permanent）的计算难度差异**放在同一张网格上：

*Define the path-count matrix $`M_{i,j} = \binom{B_j - A_i + H}{H}`$ (or 0 if $`B_j < A_i`$). The three levels place the **difference in computational difficulty between the determinant and the permanent** on one and the same grid:*

- **Level 1（LGV 引理，$`O(H + W + k^3)`$）**：在这种只能向右、向上的网格上，任何非恒等的配对都会产生相交的路径。**Lindström–Gessel–Viennot（LGV）引理**通过交换相交路径的尾段构成对合，使相交的贡献两两抵消，因此不相交路径组数恰好等于 $`\det(M) \bmod 998244353`$，用高斯消元即可在多项式时间内求出。
- *Level 1 (LGV lemma, $`O(H + W + k^3)`$): on this grid, where steps go only right or up, every pairing other than the identity produces crossing paths. The **Lindström–Gessel–Viennot (LGV) lemma** swaps the tails of crossing paths to form an involution, so the contributions of crossing tuples cancel in pairs, and the number of non-intersecting tuples equals exactly $`\det(M) \bmod 998244353`$, which Gaussian elimination computes in polynomial time.*
- **Level 2A（模 2 下的转化、Lucas 定理与 $`\mathbb{F}_2`$ 位集消元，$`O(k^3 / 64)`$）**：允许任意配对后，答案变为 $`\mathrm{perm}(M)`$。在特征 2 下 $`-1 \equiv +1 \pmod 2`$，积和式与行列式相等。由 **Lucas 定理**，$`\binom{d + H}{H} \equiv 1 \pmod 2`$ 当且仅当 $`(d \mathbin{\&} H) = 0`$，这是 $`O(1)`$ 的位运算，即使 $`H, d \le 10^{18}`$ 也能直接判定。再用 64 位位集做 $`\mathbb{F}_2`$ 上的高斯消元，判断矩阵是否满秩，复杂度为 $`O(k^3 / 64)`$。
- *Level 2A (reduction modulo 2, Lucas's theorem and $`\mathbb{F}_2`$ bitset elimination, $`O(k^3 / 64)`$): once arbitrary pairings are allowed, the answer becomes $`\mathrm{perm}(M)`$. In characteristic 2, $`-1 \equiv +1 \pmod 2`$, so the permanent equals the determinant. By **Lucas's theorem**, $`\binom{d + H}{H} \equiv 1 \pmod 2`$ if and only if $`(d \mathbin{\&} H) = 0`$, an $`O(1)`$ bit operation that works directly even for $`H, d \le 10^{18}`$. Gaussian elimination over $`\mathbb{F}_2`$ with 64-bit bitsets then decides whether the matrix has full rank, in $`O(k^3 / 64)`$ time.*
- **Level 2B（奇素数下的积和式：Ryser 容斥与格雷码，$`O(k \cdot 2^k)`$）**：模数换成奇素数 $`998244353`$ 后，$`-1 \neq +1`$，相交抵消不再成立。使用 **Ryser 公式**
- *Level 2B (permanent modulo an odd prime: Ryser inclusion-exclusion and Gray code, $`O(k \cdot 2^k)`$): once the modulus is the odd prime $`998244353`$, $`-1 \neq +1`$ and the cancellation of crossings no longer holds. Use **Ryser's formula***

> $`\displaystyle \mathrm{perm}(M) = (-1)^k \sum_{S \subseteq \{1, \dots, k\}} (-1)^{\lvert S \rvert} \prod_{i=1}^{k} \sum_{j \in S} M_{i,j}`$

并按格雷码顺序枚举子集 $`S`$，每次只改变一列，从而用 $`O(k)`$ 时间完成一次增量更新。这样就把朴素的 $`O(k! \cdot k)`$ 枚举降为 $`O(k \cdot 2^k)`$。

*and enumerate the subsets $`S`$ in Gray-code order, so that consecutive subsets differ in only one column and each incremental update takes $`O(k)`$ time. This reduces the naive $`O(k! \cdot k)`$ enumeration to $`O(k \cdot 2^k)`$.*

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
- C++20: [`algo-showcase/problems/stage-07-bronze-eagle/solutions/07-bronze_eagle.cpp`](algo-showcase/problems/stage-07-bronze-eagle/solutions/07-bronze_eagle.cpp)
- Rust: [`algo-showcase/problems/stage-07-bronze-eagle/solutions/07-bronze_eagle.rs`](algo-showcase/problems/stage-07-bronze-eagle/solutions/07-bronze_eagle.rs)
- Go: [`algo-showcase/problems/stage-07-bronze-eagle/solutions/07-bronze_eagle.go`](algo-showcase/problems/stage-07-bronze-eagle/solutions/07-bronze_eagle.go)
- Python 3: [`algo-showcase/problems/stage-07-bronze-eagle/solutions/07-bronze_eagle.py`](algo-showcase/problems/stage-07-bronze-eagle/solutions/07-bronze_eagle.py)
- Node.js: [`algo-showcase/problems/stage-07-bronze-eagle/solutions/07-bronze_eagle.js`](algo-showcase/problems/stage-07-bronze-eagle/solutions/07-bronze_eagle.js)

---

<details>
<summary><sub>Archive Corner · Early Commemorative Manuscripts (click to peek)</sub></summary>

*Tucked quietly in the back of the drawer, preserved verbatim for historical reference:*
- Stage 1 early C manuscript: [`algo-showcase/problems/stage-01-silent-cloister/original/01-silent_cloister_archive.c`](algo-showcase/problems/stage-01-silent-cloister/original/01-silent_cloister_archive.c)
- Stage 4 early C manuscript: [`algo-showcase/problems/stage-04-scriptorium-coffer/original/04-scriptorium_coffer_archive.c`](algo-showcase/problems/stage-04-scriptorium-coffer/original/04-scriptorium_coffer_archive.c)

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

