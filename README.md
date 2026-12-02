# lean-stellarator-coils

[![Lean](https://github.com/richardsondx/lean-stellarator-coils/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-stellarator-coils/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Stellarator coil reconstruction in Lean. The library builds the recorded problem-level layer of the stellarator coil reconstruction problem: the field kernel of one coil segment is recorded as k * I / r, the squared boundary mismatch of one sample as (a - b)^2, and the total current of the sixteen coils as 16 * I. It proves the kernel positivity at positive data, doubling and additivity in the current, the mismatch nonnegativity, vanishing at equal samples, symmetry, and positivity at unequal samples, the nonnegativity of the recorded sum of two mismatch terms, and the total current positivity and value 16 at unit current. It states the coil reconstruction class as a recorded schema form with named parameters. No coil geometry, no boundary representation, and no reconstruction result of that layer is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problem at the level of the recorded problem-level class: kernel algebra, mismatch algebra, and total current algebra, with the coil geometry and boundary layer as a recorded schema form. The recount records no stellarator file and no coil file on either side. This pilot builds the missing problem-level layer only. The landed plasma library of this program is named as background: lean-plasma-mhd holds the plasma and magnetohydrodynamics layer, and its gap file (G5) names this bench task as not built, with no coil geometry and no boundary representation defined there. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. The recount records no stellarator file and no coil file in Physlib. A stellarator boundary reconstruction needs coil geometry and a boundary representation. This library records the problem-level layer of that area only. The plasma layer of this program sits in its own library. The layers are separate. |

## Status

Pilot done. Tier 1, 2 Dec 2026, Wave 3 of the bench expansion.

Audit, 2 Dec 2026: the recount records no stellarator file and no coil file in Physlib and none in Physics in Lean before this library. The gap file of lean-plasma-mhd (G5) names the bench task stellarator-coil-reconstruction as not built. The recount is in the expansion run workspace, file evidence/mapping-bench-recount-v01.md.

## What Lean has checked

Ten named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `kernelValue_pos` in [lean/StellaratorCoils.lean](lean/StellaratorCoils.lean): the recorded field kernel is positive at positive data.
- `kernelValue_double_I` in [lean/StellaratorCoils.lean](lean/StellaratorCoils.lean): doubling the current doubles the recorded field kernel.
- `kernelValue_add_I` in [lean/StellaratorCoils.lean](lean/StellaratorCoils.lean): the recorded field kernel is additive in the current.
- `mismatch_nonneg` in [lean/StellaratorCoils.lean](lean/StellaratorCoils.lean): the recorded squared boundary mismatch is nonnegative.
- `mismatch_self` in [lean/StellaratorCoils.lean](lean/StellaratorCoils.lean): the recorded squared boundary mismatch vanishes at equal samples.
- `mismatch_symm` in [lean/StellaratorCoils.lean](lean/StellaratorCoils.lean): the recorded squared boundary mismatch is symmetric in the two samples.
- `mismatch_pos_of_ne` in [lean/StellaratorCoils.lean](lean/StellaratorCoils.lean): the recorded squared boundary mismatch is positive at unequal samples.
- `totalMismatch_nonneg` in [lean/StellaratorCoils.lean](lean/StellaratorCoils.lean): the recorded sum of two mismatch terms is nonnegative.
- `totalCurrent_pos` in [lean/StellaratorCoils.lean](lean/StellaratorCoils.lean): the recorded total current of the sixteen coils is positive at positive current.
- `totalCurrent_one` in [lean/StellaratorCoils.lean](lean/StellaratorCoils.lean): the recorded total current of the sixteen coils at unit current is 16.

One statement sits in the same file, stated and not proved:

- `StellaratorCoilStatement`: a recorded schema form of the stellarator coil reconstruction class, bench task stellarator-coil-reconstruction. `CoilClass` is a parameter that marks a mismatch value as the total boundary mismatch of a sixteen coil reconstruction in the recorded class. The schema says a mismatch value exists in the recorded class at or below the recorded tolerance, and the mismatch value is nonnegative.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded kernel class: kernel positivity, doubling, and additivity in the current.
- The recorded mismatch class: nonnegativity, vanishing at equal samples, symmetry, and positivity at unequal samples, and the nonnegativity of the recorded sum of two mismatch terms.
- The recorded total current class: positivity, and the value 16 at unit current.
- A recorded schema form, in Lean, of the stellarator coil reconstruction class.

## What this project does not claim

- It does not build a coil, a coil geometry, or a boundary representation, and it does not reconstruct a stellarator boundary.
- It does not compute the magnetic field of a coil set in space.
- It does not rebuild the plasma library of this program. That library holds the plasma layer, and its gap file names this bench task as not built.

Those items are open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build StellaratorCoils
```

Exit 0, no sorry. The check compiles lean/StellaratorCoils.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

The recount records no stellarator file and no coil file in Physlib and none in Physics in Lean. The landed plasma library of this program, lean-plasma-mhd, names this bench task in its gap file (G5) as not built. This project builds the recorded problem-level class and proves its first theorems. The recount is in the expansion run workspace, file evidence/mapping-bench-recount-v01.md.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-stellarator-coils,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-stellarator-coils: Stellarator coil reconstruction in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-stellarator-coils}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
