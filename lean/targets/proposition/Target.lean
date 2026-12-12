import Mathlib

/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License").
You may obtain a copy of the License at https://www.apache.org/licenses/LICENSE-2.0
Unless required by applicable law or agreed to in writing, software distributed under the License
is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND.
See the License for the specific language governing permissions and limitations under the License.

Adapted from https://github.com/google-deepmind/formal-conjectures/blob/9bc65daced6ad17f08f3fada894af359ce75c38b/FormalConjectures/Millennium/NavierStokes.lean.
This file specializes to dimension three and packages the definitions for one Clay alternative.
-/

open ContDiff Set InnerProductSpace MeasureTheory EuclideanGeometry
open scoped Laplacian

abbrev ClayNSSpace := EuclideanSpace ℝ (Fin 3)

def clayNSSpacetime : Set (ClayNSSpace × ℝ) :=
  Set.univ ×ˢ Set.Ici (0 : ℝ)

def clayNSDivergenceFree (v : ClayNSSpace → ClayNSSpace) : Prop :=
  ∀ x, (fderiv ℝ v x).trace ℝ ClayNSSpace = 0

def clayNSInitial (u₀ : ClayNSSpace → ClayNSSpace) : Prop :=
  ContDiff ℝ ∞ u₀ ∧ clayNSDivergenceFree u₀

def clayNSClassicalSolution (ν : ℝ) (u₀ : ClayNSSpace → ClayNSSpace)
    (f v : ClayNSSpace → ℝ → ClayNSSpace) (p : ClayNSSpace → ℝ → ℝ) : Prop :=
  ContDiffOn ℝ ∞ (fun z : ClayNSSpace × ℝ => v z.1 z.2) clayNSSpacetime ∧
  ContDiffOn ℝ ∞ (fun z : ClayNSSpace × ℝ => p z.1 z.2) clayNSSpacetime ∧
  (∀ t ≥ 0, clayNSDivergenceFree (fun x => v x t)) ∧
  (∀ x, v x 0 = u₀ x) ∧
  ∀ x, ∀ t ≥ 0,
    derivWithin (fun s => v x s) (Set.Ici 0) t + fderiv ℝ (fun y => v y t) x (v x t) =
      ν • Δ (fun y => v y t) x - gradient (fun y => p y t) x + f x t

def clayNSOnePeriodic {α : Type*} (g : ClayNSSpace → α) : Prop :=
  ∀ x (j : Fin 3), g (x + EuclideanSpace.single j (1 : ℝ)) = g x

def clayNSPeriodicInitial (u₀ : ClayNSSpace → ClayNSSpace) : Prop :=
  clayNSInitial u₀ ∧ clayNSOnePeriodic u₀

def clayNSPeriodicSolution (ν : ℝ) (u₀ : ClayNSSpace → ClayNSSpace)
    (f : ClayNSSpace → ℝ → ClayNSSpace) : Prop :=
  ∃ (v : ClayNSSpace → ℝ → ClayNSSpace) (p : ClayNSSpace → ℝ → ℝ),
    clayNSClassicalSolution ν u₀ f v p ∧
    (∀ t ≥ 0, clayNSOnePeriodic (fun x => v x t)) ∧
    ∀ t ≥ 0, clayNSOnePeriodic (fun x => p x t)

/-- Clay Navier–Stokes alternative B. -/
def wishpool_target_prop : Prop :=
  ∀ ν : ℝ, 0 < ν →
    ∀ u₀ : ClayNSSpace → ClayNSSpace,
      clayNSPeriodicInitial u₀ → clayNSPeriodicSolution ν u₀ (fun _ _ => 0)
