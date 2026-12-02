# GAP, lean-stellarator-coils

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: The stellarator coil reconstruction problem, bench task stellarator-coil-reconstruction: reconstruct a stellarator boundary with sixteen coils. Source: open. The gap file of lean-plasma-mhd (G5) names this bench task as not built, and no coil geometry or boundary representation is defined there. Status: stated in Lean as a recorded schema form, StellaratorCoilStatement, with `CoilClass` as a parameter and a recorded tolerance, not proved. No coil, no boundary, and no reconstruction is defined in this file. The kernel, the mismatch, and the total current are recorded values, and their algebra is proved in this file.
- G2: The coil design problem itself: the choice of sixteen coil shapes and currents so the field of the coils matches a target boundary to a given tolerance. Source: open. Status: not built here. The recorded mismatch algebra in this file does not touch coil design.
- G3: The geometry link: from the recorded kernel value of this file to the magnetic field of a coil segment in space, boundary samples on a stellarator boundary surface, and a total mismatch as a sum over samples of a built boundary. Source: open in Lean. The recorded class is proved in this file. The field layer and the boundary layer are not built here.

## Non-claims

- This library proves recorded algebra in the problem-level class: kernel positivity, doubling and additivity in the current, mismatch nonnegativity, vanishing at equal samples, symmetry, and positivity at unequal samples, the nonnegativity of the recorded sum of two mismatch terms, and total current positivity and the value 16 at unit current.
- It states the stellarator coil reconstruction class as a recorded schema form. It does not prove it.
- It does not solve the bench task stellarator-coil-reconstruction.
- It does not build a coil, a coil geometry, a boundary, or a magnetic field in space.
