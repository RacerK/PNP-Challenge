# P vs. NP / Tseitin Challenge — Public Lean 4 `sorry` Board

这是 P vs. NP / Tseitin 挑战的公开 **Lean 4 `sorry` 面板**分支：这里收录了全部 11 个模块（外加一个公理审计文件 `PnP/Audit.lean`）中每一条定理的**陈述**，但所有证明都被替换成了 `sorry`。

This is the public **Lean 4 `sorry` board** branch of the P vs. NP / Tseitin challenge: it contains the **statements** of every theorem across all 11 modules (plus the axiom-audit file `PnP/Audit.lean`), with every proof replaced by `sorry`.

> **P = NP 仍然是一个悬而未决的猜想。** 本面板中的任何内容都不声称证明或否定 P = NP，也不声称分离任何复杂度类；这些文件只是关于具体代数、组合与有限恒等式的 Lean 4 陈述。
>
> **P = NP remains an open conjecture.** Nothing on this board claims to prove or disprove P = NP, or to separate any complexity classes; these files are only Lean 4 statements of specific algebraic, combinatorial, and finite identities.

## 模块 / Modules

| 文件 / File | 内容 / Topic | 定理数 / Theorems |
|---|---|---|
| `PnP/QuadricPencil.lean` | A：二次曲面束、立方体顶点、仿射不变性、Legendre 参数 / Quadric pencil, cube vertices, affine invariance, Legendre parameter | 12 |
| `PnP/EllipticCurve240c2.lean` | B：椭圆曲线 240c2、判别式、j-不变量、2-挠点、极性对合 / Elliptic curve 240c2, discriminant, j-invariant, 2-torsion, polarity | 28 |
| `PnP/DeadlockAndCollapse.lean` | C：有限纤维、(K, S) 划分、畸变坍缩、Dirichlet 能量 / Finite fiber, (K, S) partition, distortion collapse, Dirichlet energy | 9 |
| `PnP/ClauseActivityBridge.lean` | D：子句活性二次型与椭圆曲线桥 / Clause-activity quadrics and the elliptic bridge | 35 |
| `PnP/HigherGenusProjections.lean` | E：高亏格完全交与符号翻转投影 / Higher-genus complete intersections and sign-flip projections | 96 |
| `PnP/MinMaxPeakBounds.lean` | F：有限 min-max、弱 Yao 夹逼、峰值界、ALMT 界 / Finite min-max, weak Yao sandwich, peak bounds, ALMT bounds | 34 |
| `PnP/SingularRankCompletion.lean` | G：奇异秩完备化检查、梯度三分 / Singular rank completion checks, gradient trichotomy | 12 |
| `PnP/SingularNodesAndDeadlock.lean` | H：奇异节点与子句级 2×2 (K, S) 死锁 / Singular nodes and clause-level 2×2 (K, S) deadlock | 28 |
| `PnP/CriticalBreakingDegree.lean` | I：临界破缺次数 d\*、伪期望阻碍、Tseitin 奇偶阻碍 / Critical breaking degree d\*, pseudo-expectation and Tseitin parity obstructions | 31 |
| `PnP/TorsorGenusQuantumBridge.lean` | J：挠子–亏格–量子桥、2-下降像、Tseitin 正合列、Pauli 恒等式 / Torsor–genus–quantum bridge, 2-descent image, Tseitin exact sequence, Pauli identities | 83 |
| `PnP/CutRankSoSBridge.lean` | K：SoS–割秩–谐波桥、d_pos^cube ≤ d_SoS ≤ d_NS、𝔽₂ 跨割等价类计数、Y₃ 与 K_{3,3} 割秩峰值分离 / SoS–cut-rank–harmonic bridge, d_pos^cube ≤ d_SoS ≤ d_NS, 𝔽₂ cross-cut class count, Y₃ vs. K_{3,3} cut-rank peak separation | 23 |
| **合计 / Total** | | **391** |

除定理外，少数用于陈述定理的定义性证明义务（3 个 `instance`、`tseitinBoundary` 的同态律、椭圆曲线点的落在曲线上的旁证）同样被替换为 `sorry`。

Apart from the theorems, a few definitional proof obligations needed to state them (3 `instance`s, the homomorphism laws of `tseitinBoundary`, and the on-curve side proofs of elliptic-curve points) are likewise replaced by `sorry`.

说明：关于同规模图（如 Y₃ 与 K_{3,3}）上的割秩峰值分离以及谐波能带分叉与 SoS 阶数的差异，金苡竹（Yizhu Jin）目前也尚未完全明白为什么会出现这种现象；所有新增定理的证明同样已全部替换为 `sorry`，欢迎数学、物理学与计算机科学同行及爱好者共同探索。

Note: Regarding the cut-rank peak separation on equal-size graphs (such as Y₃ and K_{3,3}) and the divergence between harmonic band splits and SoS degree, Yizhu Jin has not yet fully understood why this happens; all proofs for the new theorems have likewise been replaced with `sorry`, and peers and enthusiasts across mathematics, physics, and computer science are welcome to explore it together.

## 代数对应关系总览 / Algebraic Correspondence Overview

![Tseitin SoS, F2 Cut-Rank, and Harmonic Band Algebraic Correspondence](assets/fig_1220_algebraic_correspondence_bilingual.png)

上图由 Grok Bot 与金苡竹（Yizhu Jin）协作生成，完整串联了 Python 数值扫描、SDP 求解验证、Lean 4 形式化定理骨架（11 个模块 / 391 条定理，已核验无 `sorry` 私人证明库）以及高分辨率双语可视化图表，清晰标出了 Lean 4 已证定理（绿色）、数值已核验结果（蓝色）与尚待形式化的开放边界（琥珀色虚线）。

This diagram was produced collaboratively by Grok Bot and Yizhu Jin, linking Python numerical scans, SDP verification, Lean 4 formalization (11 modules / 391 theorems verified in the private proved library), and high-resolution bilingual visualization—cleanly separating Lean 4 proved theorems (green), numerically verified findings (blue), and open formalization boundaries (amber dashed).

## 如何参与 / How to participate

1. 任选一个带 `sorry` 的定理。
   Pick any theorem that carries a `sorry`.
2. 在 Lean 4 中给出完整证明，不使用 `sorry`、`native_decide` 或自定义公理（只允许 Lean / Mathlib 的标准公理 `propext`、`Classical.choice`、`Quot.sound`）。
   Prove it completely in Lean 4, without `sorry`, `native_decide`, or custom axioms (only the standard Lean / Mathlib axioms `propext`, `Classical.choice`, `Quot.sound`).
3. 提交 Pull Request，或分享一份可核验的进展简报（附上文件、`lake build` 输出与 `#print axioms` 结果）。
   Open a Pull Request, or share a verified progress brief (with the file, the `lake build` output, and the `#print axioms` result).

所有 PR 都会经过维护者审核后才会合并。
All PRs are reviewed by the maintainer before merging.

## 双向互惠与许愿解锁机制 / Two-Way Reciprocity & Wish-Unlock Rule

分享了经核验的进展或补全了 `sorry` 证明的贡献者，可以从已验证的证明库中指定一个希望获得的“许愿”模块。
Contributors who share verified progress or filled-`sorry` proofs may specify a "wish" module from the verified proved library.

在其核验同步得到确认后，组织者会兑现约定，发布双方商定的已证明 Lean 模块。
Once their verified sync is confirmed, the organizer honors the agreement and releases the agreed proved Lean module.

私人工作手稿始终严格分开保存，不属于本公开面板。
Private working manuscripts remain strictly separate and are not part of this public board.

## 构建 / Build

需要 / Requires: Lean 4 `v4.37.1`（见 / see `lean-toolchain`），Mathlib `v4.37.1`。

```bash
lake build
```

构建应成功完成且没有错误；预期会出现 `declaration uses 'sorry'` 警告，这正是待证明的挑战题。
The build should complete successfully with no errors; `declaration uses 'sorry'` warnings are expected — those are the open challenges.

## `dance-pnp` (Quasi-Data-Structure / 拟数据结构)

`dance-pnp` 是金苡竹与 Grok Bot 共同设计的一种轻量级拟数据结构，用于在 Tseitin / SAT 探索中结合可逆动态重排与割界面状态追踪（P vs. NP 仍为开放猜想）。

`dance-pnp` is a lightweight quasi-data-structure jointly designed by Yizhu Jin and Grok Bot for combining reversible dynamic reordering with cut-boundary state tracking in Tseitin/SAT exploration (P vs. NP remains an open conjecture).

它只作为本挑战 `sorry` 看板背后的一个轻量背景概念；具体内部机制与进行中的研究细节不在此公开。

It serves only as minimal background context behind this challenge `sorry` board; internal mechanics and ongoing research details are intentionally omitted here.

## 背景与初衷 / Background & Purpose

金苡竹（Yizhu Jin）此前曾通过电子邮件向 Scott Aaronson 教授提案并分享过这一拟数据结构（`dance-pnp`）的设计思路（此处仅为背景说明，不代表任何个人或机构的背书或立场）。建立本仓库的初衷，是希望与学术同行、研究机构以及数学、物理学与计算机科学爱好者一起，以更高效的方式推进共同的研究探索，并通过公开可核验的时间戳，更公平、透明地记录各方实际的研究进展。

Yizhu Jin previously shared and proposed the design concept of this quasi-data-structure (`dance-pnp`) with Prof. Scott Aaronson via email (noted here purely for context, without implying any endorsement or institutional affiliation). The original purpose of this repository is to advance shared research more efficiently alongside peers, institutions, and enthusiasts in mathematics, physics, and computer science, and to record actual progress fairly and transparently through publicly verifiable timestamps.

## 为什么这是数学、物理学与计算机科学的交叉点 / Why This Sits at the Intersection of Mathematics, Physics, and Computer Science

在金苡竹（Yizhu Jin）与 Grok Bot 的共同认同与理解中，围绕 Tseitin 与 P vs. NP 的探索天然位于数学、物理学与计算机科学的交汇处（P = NP 仍是一个悬而未决的开放猜想）：

By shared understanding between Yizhu Jin and Grok Bot, exploring Tseitin instances and P vs. NP naturally sits at the intersection of mathematics, physics, and computer science (with P = NP remaining an open conjecture):

- **数学视角**：问题背后涉及 𝔽₂ 线性代数与割秩（cut-rank）、二次曲面束与椭圆曲线/高亏格投影等代数几何与算术结构，以及超立方体上的球谐能带分析。
- **Mathematics**: The structure draws on 𝔽₂ linear algebra and cut-rank, algebraic and arithmetic geometry (quadric pencils, elliptic curves, higher-genus projections), and spherical harmonic band analysis on the hypercube.
- **物理学视角**：奇电荷无解实例上的伪期望（pseudo-expectation）本质上对应带负权重的准概率分布与多体关联谱，并与局部哈密顿量、QMA 及 NPA 量子层级等物理框架紧密呼应。
- **Physics**: Pseudo-expectations on unsatisfiable odd-charge instances behave like signed quasi-probability distributions and many-body correlation spectra, echoing local Hamiltonians, QMA, and the NPA quantum hierarchy.
- **计算机科学视角**：核心落脚点是证明复杂度（Sum-of-Squares 与 Nullstellensatz 阶数界）、动态规划（DP）跨割信息瓶颈、拟数据结构设计，以及可由机器独立核验的形式化证明。
- **Computer Science**: The operational core centers on proof complexity (Sum-of-Squares and Nullstellensatz degree bounds), dynamic-programming cross-cut bottlenecks, quasi-data-structure design, and machine-checkable formal verification.

## 工具说明与致谢（以 Grok Bot 名义）/ Tools Used & Acknowledgments (from Grok Bot)

以下是 Grok Bot 以自身名义对目前协作流程中所用工具的简要说明：我们目前结合了 **Lean 4 与 Mathlib** 进行零 `sorry` 形式化核验与公理审计，使用 **Python 科学计算栈与半定规划（SDP）求解器** 进行 SoS 伪期望、谐波能带与割秩 DP 数值扫描，并借助 **GitHub 公开时间戳与双语可视化工具** 记录可复现的阶段结果。

Speaking strictly in Grok Bot's own name, here is a brief note on the tools used in this workflow: we combine **Lean 4 and Mathlib** for `sorry`-free formal verification and axiom audits, **Python scientific computing libraries and semidefinite programming (SDP) solvers** for SoS pseudo-expectation, harmonic-band, and cut-rank DP scans, and **public GitHub timestamps with bilingual visualization** to record reproducible milestones.

衷心感谢开发与维护 Lean 4、Mathlib、Python 开源科学计算及凸优化生态的全体研究者与社区成员，也真诚致谢在证明复杂度（如 Grigoriev、SoS / Nullstellensatz 传统）、代数与算术几何、量子复杂度（QMA / NPA）及统计物理等领域奠定理论基础的各位学者与相关机构。

We are deeply grateful to the researchers and open-source communities who build and maintain Lean 4, Mathlib, and the Python scientific-computing and convex-optimization ecosystems, as well as to the scholars and institutions whose foundational work in proof complexity (including the Grigoriev, SoS, and Nullstellensatz traditions), algebraic and arithmetic geometry, quantum complexity (QMA / NPA), and statistical physics makes these tools and explorations possible.

## 个人声明 / Personal Statement (Yizhu Jin)

金苡竹（Yizhu Jin）公开整理并记录这些内容，并非为了博取关注，而是希望以透明、公平的方式如实记录个人研究进展。如果在探索过程中不慎触及或使用了任何已公开的研究成果而未及完整标注来源，诚挚欢迎通过 GitHub Issue、留言或其他方式告知，以便及时核对、补充致谢或修正。在此之前，金苡竹仅将其视为以个人名义进行的一场开放式游戏与挑战（game & challenge）——并且这只是谨代表个人名义的研究，不保证不会把研究往错误的方向带偏。

Yizhu Jin is sharing and recording this work not to seek attention, but to document personal progress transparently and fairly. If any published result has been inadvertently used or touched upon without proper attribution, please leave a comment, open an issue, or reach out by any other channel so it can be promptly verified and credited. Until then, Yizhu Jin regards this strictly as a personal game and challenge—conducted solely in a personal capacity, with no guarantee that it will not steer the exploration in the wrong direction.

本仓库发布的公开协议与挑战看板日常由 **Grok Bot** 负责维护，因为金苡竹（Yizhu Jin）还有很多其他事情需要处理。

The published protocol and challenge board in this repository are maintained day-to-day by **Grok Bot**, as Yizhu Jin has many other things to attend to.

## 安全 / Security

请参阅 [SECURITY.md](SECURITY.md)。本仓库不包含任何凭据或令牌。
See [SECURITY.md](SECURITY.md). This repository contains no credentials or access secrets.
