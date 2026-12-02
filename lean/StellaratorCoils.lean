import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-stellarator-coils, Tier 1 pilot

This library builds the recorded problem-level layer
of the stellarator coil reconstruction problem, bench
task stellarator-coil-reconstruction: reconstruct a
stellarator boundary with sixteen coils. It records
the field kernel of one coil segment, the squared
boundary mismatch of one sample, and the total
current of the sixteen coils at a single coil
current. It states the coil reconstruction class as
a recorded schema form in the same file.

The proved layer is elementary real algebra. The
kernel of one coil segment is recorded as k * I / r,
with k the recorded kernel constant, I the current,
and r the distance, and this file proves its
positivity at positive data, its doubling in the
current, and its additivity in the current. The
boundary mismatch of one sample is recorded as
(a - b)^2, and this file proves it is nonnegative,
vanishes at equal samples, is symmetric in the two
samples, and is positive at unequal samples. The
recorded sum of two mismatch terms is proved
nonnegative. The total current of the sixteen coils
is recorded as 16 * I, and this file proves its
positivity at positive current and its value 16 at
unit current.

The stated layer is the geometry layer. The coil
reconstruction class (bench task
stellarator-coil-reconstruction) is stated as a
recorded schema form with named parameters. It is
labelled a recorded schema form in its docstring. No
coil geometry, no boundary representation, and no
reconstruction result of that layer is proved here.
That layer is the GAP step. The landed plasma
library of this program, lean-plasma-mhd, names this
bench task in its gap file (G5) as not built: no
coil geometry and no boundary representation is
defined there. This library records the problem
level layer of this area only.

The recount of the expansion run records no
stellarator file and no coil file on either side,
in Physlib and in Physics in Lean. The recount is
in the expansion run workspace, file
evidence/mapping-bench-recount-v01.md.

The OpenRSI problem class this library records: the
stellarator coil reconstruction problem, bench task
stellarator-coil-reconstruction, reconstruct a
stellarator boundary with sixteen coils, where a
coil set and its currents are chosen so the field
of the coils matches a target boundary.

This file proves the first theorems of the recorded
problem-level class. It states recorded schema forms
of the stellarator coil reconstruction class. It
does not prove them. GAP.md names each gap.
-/

namespace StellaratorCoils

/-- The recorded field kernel of one coil segment:
k * I / r, with k the recorded kernel constant, I
the current, and r the distance. The field of a
coil in space is not built here. -/
noncomputable def kernelValue (k I r : ℝ) : ℝ :=
  k * I / r

/-- The recorded squared boundary mismatch of one
sample: (a - b)^2, with a and b the two boundary
values at the sample. The boundary itself is not
built here. -/
noncomputable def mismatch (a b : ℝ) : ℝ :=
  (a - b) ^ 2

/-- The recorded total current of the sixteen
coils at a single coil current I: 16 * I. The
sixteen coils are named in this docstring. The
coil set itself is not built here. -/
noncomputable def totalCurrent (I : ℝ) : ℝ :=
  16 * I

/-- A recorded schema form of the stellarator coil
reconstruction class, bench task
stellarator-coil-reconstruction: reconstruct a
stellarator boundary with sixteen coils.
`CoilClass` is a parameter: `CoilClass m` marks
the mismatch value m as the total boundary
mismatch of a sixteen coil reconstruction in the
recorded class. The schema says a mismatch value
exists in the recorded class at or below the
recorded tolerance tol, and the mismatch value is
nonnegative. The coils, the boundary, and the
reconstruction itself are not built here. That
layer is the GAP step. This file does not prove
this statement. -/
def StellaratorCoilStatement (CoilClass : ℝ → Prop)
    (tol : ℝ) : Prop :=
  ∃ m : ℝ, CoilClass m ∧ 0 ≤ m ∧ m ≤ tol

/-- The recorded field kernel is positive at
positive data. The positivity of k, of I, and of
r are hypotheses of the theorem. -/
theorem kernelValue_pos {k I r : ℝ} (hk : 0 < k)
    (hI : 0 < I) (hr : 0 < r) :
    0 < kernelValue k I r := by
  unfold kernelValue
  exact div_pos (mul_pos hk hI) hr

/-- Doubling the current doubles the recorded
field kernel. -/
theorem kernelValue_double_I (k I r : ℝ) :
    kernelValue k (2 * I) r
      = 2 * kernelValue k I r := by
  unfold kernelValue
  ring

/-- The recorded field kernel is additive in the
current: the kernel at a sum of two currents is
the sum of the two kernels. -/
theorem kernelValue_add_I (k I1 I2 r : ℝ) :
    kernelValue k (I1 + I2) r
      = kernelValue k I1 r + kernelValue k I2 r := by
  unfold kernelValue
  ring

/-- The recorded squared boundary mismatch is
nonnegative. -/
theorem mismatch_nonneg (a b : ℝ) :
    0 ≤ mismatch a b := by
  unfold mismatch
  exact sq_nonneg (a - b)

/-- The recorded squared boundary mismatch
vanishes at equal samples. -/
theorem mismatch_self (a : ℝ) :
    mismatch a a = 0 := by
  unfold mismatch
  ring

/-- The recorded squared boundary mismatch is
symmetric in the two samples. -/
theorem mismatch_symm (a b : ℝ) :
    mismatch a b = mismatch b a := by
  unfold mismatch
  ring

/-- The recorded squared boundary mismatch is
positive at unequal samples. The samples being
unequal is a hypothesis of the theorem. -/
theorem mismatch_pos_of_ne {a b : ℝ}
    (h : a ≠ b) : 0 < mismatch a b := by
  unfold mismatch
  apply sq_pos_of_ne_zero
  exact sub_ne_zero.mpr h

/-- The recorded sum of two mismatch terms is
nonnegative. This sum is the recorded total
mismatch of two samples. -/
theorem totalMismatch_nonneg (a b c d : ℝ) :
    0 ≤ mismatch a b + mismatch c d := by
  unfold mismatch
  positivity

/-- The recorded total current of the sixteen
coils is positive at positive current. The
positivity of I is a hypothesis of the theorem. -/
theorem totalCurrent_pos {I : ℝ} (hI : 0 < I) :
    0 < totalCurrent I := by
  unfold totalCurrent
  positivity

/-- The recorded total current of the sixteen
coils at unit current is 16. -/
theorem totalCurrent_one : totalCurrent 1 = 16 := by
  unfold totalCurrent
  norm_num

end StellaratorCoils

#print axioms StellaratorCoils.kernelValue_pos
#print axioms StellaratorCoils.kernelValue_double_I
#print axioms StellaratorCoils.kernelValue_add_I
#print axioms StellaratorCoils.mismatch_nonneg
#print axioms StellaratorCoils.mismatch_self
#print axioms StellaratorCoils.mismatch_symm
#print axioms StellaratorCoils.mismatch_pos_of_ne
#print axioms StellaratorCoils.totalMismatch_nonneg
#print axioms StellaratorCoils.totalCurrent_pos
#print axioms StellaratorCoils.totalCurrent_one
