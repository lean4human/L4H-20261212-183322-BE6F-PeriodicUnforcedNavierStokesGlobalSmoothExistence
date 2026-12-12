# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Three-dimensional Navier–Stokes equations on the torus with zero force and global smooth existence

## Original statement

    For every viscosity $\nu>0$ and every admissible periodic initial velocity $u_0$, prove that for $f\equiv 0$ there is a global smooth periodic solution on the three-dimensional torus.
    
    Write $u_0(x)$ for the initial velocity, $f(x,t)$ for the external force, $u(x,t)\in\mathbb{R}^3$ for the velocity and $p(x,t)\in\mathbb{R}$ for the pressure. For $x\in\mathbb{R}^3$ and $t\ge 0$, the equations and initial condition are
    
    $$
    \partial_t u+(u\cdot\nabla_x)u=\nu\Delta_x u-\nabla_x p+f,\qquad
    \nabla_x\cdot u=0,\qquad u(x,0)=u_0(x).
    $$
    
    Here $\Delta_x$ is the spatial Laplacian applied to each velocity component. A global smooth solution has $u,p\in C^\infty(\mathbb{R}^3\times[0,\infty))$, with smoothness up to $t=0$.
    
    In the periodic setting $u$ and $p$ are both one-periodic in each spatial coordinate for every $t\ge 0$. The equations use their lifts from the torus $\mathbb{R}^3/\mathbb{Z}^3$.
    
    This statement is alternative B of the four alternatives in the Clay problem.

## Source or original work

    Charles L. Fefferman, Existence and Smoothness of the Navier–Stokes Equation, Clay Mathematics Institute, official problem description, alternative B, page 2.

## Definitions and assumptions

    The viscosity $\nu$ is a positive real number.
    
    The initial velocity $u_0:\mathbb{R}^3\to\mathbb{R}^3$ is smooth, divergence-free and one-periodic in each spatial coordinate. One-periodicity means invariance under each shift $x\mapsto x+e_j$ for $j=1,2,3$, where $e_j$ is the corresponding coordinate unit vector.
    
    The external force is identically zero, $f(x,t)=0$.

## Source attribution

Authors: Charles L. Fefferman

Location: Page 2, alternative B, equations 1–3, 8, 10 and 11, with the pressure erratum on PDF page 6.

Charles L. Fefferman prepared the official Clay problem description. The Formal Conjectures Authors supplied the corresponding formal statement.

Previous manuscript commit: `843117ab2e780e42e62a2bbe2c16afc1b010948c`

## 中文题名

三维 Navier–Stokes 方程的周期无外力全局光滑解

## 中文题面

证明对每个黏性系数 $\nu>0$ 和每个满足下述条件的周期初始速度 $u_0$，当 $f\equiv 0$ 时，三维环面上存在全局光滑周期解。

记 $u_0(x)$ 为初始速度，$f(x,t)$ 为外力，$u(x,t)\in\mathbb{R}^3$ 为速度，$p(x,t)\in\mathbb{R}$ 为压力。对 $x\in\mathbb{R}^3$ 和 $t\ge 0$，方程与初始条件为

$$
\partial_t u+(u\cdot\nabla_x)u=\nu\Delta_x u-\nabla_x p+f,\qquad
\nabla_x\cdot u=0,\qquad u(x,0)=u_0(x).
$$

其中 $\Delta_x$ 对速度的各分量施加空间拉普拉斯算子。全局光滑解满足 $u,p\in C^\infty(\mathbb{R}^3\times[0,\infty))$，光滑性包括 $t=0$。

周期情形要求 $u$ 与 $p$ 在每个 $t\ge 0$ 都对各空间坐标以一为周期。方程以它们从三维环面 $\mathbb{R}^3/\mathbb{Z}^3$ 提升到全空间后的函数书写。

这是克雷原题四个选项中的分支 B。

## 中文假设

黏性系数 $\nu$ 为正实数。

初始速度 $u_0:\mathbb{R}^3\to\mathbb{R}^3$ 光滑、无散，且对每个空间坐标以一为周期。这里的周期性是指对每个平移 $x\mapsto x+e_j$ 保持不变，其中 $j=1,2,3$，$e_j$ 是相应的坐标单位向量。

外力恒为零，即 $f(x,t)=0$。

## 中文来源说明

Charles L. Fefferman，《Navier–Stokes 方程的存在性与光滑性》，克雷数学研究所正式题目说明，第 2 页分支 B。
