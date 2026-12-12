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
