# Langton’s ant in Lean

**[All 18 illustrated guides](https://imfinn.github.io/langton-ant/) · [By scope](https://imfinn.github.io/langton-ant/#scope) · [By topic](https://imfinn.github.io/langton-ant/#topics)** · [Browse the proof projects](https://github.com/imfinn/langton-two-black/tree/1c3d0391f78ce208cb78dcd87e18e6b162116dfd) · [Check the four-rank theorem](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/K4.md)

On white, turn right. On black, turn left. Flip the current square and advance one step. Does every finite seed eventually repeat its motion with a nonzero shift? That question is open. Two of our broadest theorems give different ways to approach it.

| [Positive speed and translation](https://imfinn.github.io/langton-ant/positive-speed/) | [B92 · Deeper nests and renewal grids](https://imfinn.github.io/langton-ant/paint-grids/) |
|:---:|:---:|
| [<img src="https://raw.githubusercontent.com/imfinn/langton-two-black/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/docs/positive-speed/assets/escaping-ant.png" width="360" alt="Distance reached over eight repeats of a highway">](https://imfinn.github.io/langton-ant/positive-speed/) | [<img src="https://raw.githubusercontent.com/imfinn/langton-two-black/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/docs/paint-grids/hero.svg" width="360" alt="Three nested marks with repeated blocks in their rows and columns">](https://imfinn.github.io/langton-ant/paint-grids/) |
| **Every finite seed.** Proving positive upper escape speed would give eventual translation, without guessing a direction or period. | **Every finite recording, even on an infinite initial pattern.** Choose any fixed path length and nesting depth. If few calls are unpaired, the record must contain many crossing paths, aligned nests or renewal grids. |

## Result index

The main results either reframe the translation question or give sharp answers. To compare hypotheses directly, [browse by scope](https://imfinn.github.io/langton-ant/#scope). The [four paint theorems](https://imfinn.github.io/langton-ant/#recordings) allow any initial board and recording length.

### Main results

| Illustrated guide | Result | Proof |
|---|---|---|
| [Positive speed and translation](https://imfinn.github.io/langton-ant/positive-speed/) | Positive upper escape speed is equivalent to eventual translation for finite seeds. | [Source](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/Langton/Escape.lean) |
| [B92 · Deeper nests and renewal grids](https://imfinn.github.io/langton-ant/paint-grids/) | For any fixed path length and nesting depth, uncovered calls, disjoint paths and disjoint patterns give a linear bound. The patterns can mix aligned nests and renewal grids. | [Source](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/Langton/B92.lean) |
| [Two black cells, anywhere](https://imfinn.github.io/langton-ant/two-black/) | At most two black cells always give the exact 104-step highway. | [Source](https://github.com/imfinn/langton-two-black/tree/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/exact_two_black) |
| [The shortest highway](https://imfinn.github.io/langton-ant/shortest-highway/) | The minimum translating period from a finite seed is 104. Equality forces the standard highway up to phase and orientation. | [Source](https://github.com/imfinn/langton-two-black/tree/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/shortest_highway) |
| [Five rows and the limit ½](https://imfinn.github.io/langton-ant/five-row-quadratic/) | The maximum first-exit time is N²/2 + Θ(N). | [Source](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/Langton/FiveConstant.lean) |

### Further advances

| Illustrated guide | Result | Proof |
|---|---|---|
| [Rational velocity](https://imfinn.github.io/langton-ant/velocity/) | Every finite seed has a rational limiting average velocity. | [Source](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/Langton/Velocity/Bridge.lean) |
| [Seven-row strips and the 5/16 lower bound](https://imfinn.github.io/langton-ant/square-stacks/) | For every N ≥ 26, some start lasts at least 5(N − 8)³/16 moves. The family’s normalized time tends to 5/16. | [Source](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/Langton/PackedLimit.lean) |
| [First exit from a square](https://imfinn.github.io/langton-ant/square-cubic/) | Five-row layers give cubic delays for both first exit and highway onset. The general first-exit upper bound is exponential with base (3 + √17)/4. | [Source](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/Langton/SquareCritical.lean) |
| [F63 · How long does paint last?](https://imfinn.github.io/langton-ant/paint-lifetimes/) | Enough low-paint observations force a crossing chain. A finite seed that never translates would need [arbitrarily late chains](https://imfinn.github.io/langton-ant/paint-lifetimes/#nontranslation) of every length. | [Source](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/Langton/F63Observable.lean) |
| [B91 · Crossings and nested pairs](https://imfinn.github.io/langton-ant/paint-pairs/) | At any fixed path length, uncovered calls, disjoint paths and aligned nested pairs give a linear bound on the recording length. | [Source](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/Langton/B91Max.lean) |
| [K4 · Five lifetimes, four arrows](https://imfinn.github.io/langton-ant/four-ranks/) | At four arrows, aligned nests suffice in place of B92’s grid alternative. A fixed cap on live marks in every row and column also removes the nests. | [Source](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/Langton/K4.lean) |

### Tools and examples

| Illustrated guide | Result | Proof |
|---|---|---|
| [Crossing square annuli](https://imfinn.github.io/langton-ant/annuli/) | A nontranslating finite seed must take superlinear time to cross doubling annuli. | [Source](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/VELOCITY.md) |
| [Three cells, a long detour](https://imfinn.github.io/langton-ant/three-black/) | Three cells can force arbitrarily many temporary repeats of a primitive 2,752-turn word. | [Source](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/WAVE.md) |
| [Discovering new squares](https://imfinn.github.io/langton-ant/discovery/) | A square-root deficit bounds discovery on a fixed finite seed. | [Source](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/DISCOVERY.md) |
| [C72 · Thirty moves on two rows](https://imfinn.github.io/langton-ant/two-rows/) | An explicit inequality bounds visits using width, entries and disjoint crossing paths. | [Source](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/Langton/F63C72.lean) |
| [Diagonal strip widths](https://imfinn.github.io/langton-ant/strips/) | For finite seeds, confinement to some strip along a chosen diagonal is equivalent to eventual translation along it. The blank run needs half-width 41. | [Source](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/STRIPS.md) |
| [A 36-word test](https://imfinn.github.io/langton-ant/markers/) | 36 markers detect every nonstandard physical ten-turn window. | [Source](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/MARKERS.md) |
| [The first five-row example](https://imfinn.github.io/langton-ant/five-row-delay/) | The earlier Ω(N√N) construction answers Etse’s fixed-height question. | [Source](https://github.com/imfinn/langton-two-black/tree/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/five_row) |

### What happens between visits?

Start with [F63](https://imfinn.github.io/langton-ant/paint-lifetimes/) for the definition of a paint lifetime. [B91](https://imfinn.github.io/langton-ant/paint-pairs/) counts nested pairs and [B92](https://imfinn.github.io/langton-ant/paint-grids/) allows deeper nests or grids of repeated motion. [K4](https://imfinn.github.io/langton-ant/four-ranks/) drops the grids for paths of four arrows. [C72](https://imfinn.github.io/langton-ant/two-rows/) bounds traffic in a pair of neighboring rows.

### How long can the ant stay inside?

| [Five rows and the limit ½](https://imfinn.github.io/langton-ant/five-row-quadratic/) | [Seven-row strips and the 5/16 lower bound](https://imfinn.github.io/langton-ant/square-stacks/) |
|:---:|:---:|
| [<img src="https://raw.githubusercontent.com/imfinn/langton-two-black/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/docs/five-row-quadratic/circuits.svg" width="360" alt="The ant’s column through 1,321 updates">](https://imfinn.github.io/langton-ant/five-row-quadratic/) | [<img src="https://raw.githubusercontent.com/imfinn/langton-two-black/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/docs/square-stacks/packed.svg" width="360" alt="Reflected seven-row strips in a square board">](https://imfinn.github.io/langton-ant/square-stacks/) |
| The five-row example attains the leading coefficient ½. Counting crossings proves that no family does better. | Replay 12,579 moves on a 39 × 39 board. The family gives a cubic lower bound. A cubic upper bound is still open. |

## Verification

The paint results have four axiom reports covering [observable paint and two-row traffic](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/F63Audit.txt), [pairs](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/B91Audit.txt), [grids](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/B92Audit.txt) and [four ranks](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/K4Audit.txt). All 343 checks use only standard Lean axioms. A separate [kernel replay](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/K4Replay.txt) rechecks 3,418 local declarations for the four-rank proof. The constants in the four-rank bounds are existential.

The [reflected-strip proof](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/PACKED.md) gives a lower bound for the maximum first-exit time on a square. A universal quadratic bound on visits to the main diagonal would prove a matching cubic upper bound. That step remains open. Two small boards show why a coefficient of one fails.

The [reflected strips and diagonals](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/PackedAudit.txt), [equal-color pairs](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/TwinAudit.txt) and [neighboring columns](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/PairAudit.txt) audits check 144 declarations using only standard Lean axioms. The [five-row and square upper bounds](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/GROWTH.md) have a [separate audit](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/GrowthAudit.txt). The five-row proof checks 461,822 product rows by kernel reduction.

The [board](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/BoardAudit.txt), [strip](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/StripAudit.txt) and [velocity](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/positive_speed/VelocityAudit.txt) audits cover 86 declarations. They report only the standard Lean axioms `propext`, `Classical.choice` and `Quot.sound`. The shorter highway periods are excluded by a [kernel-checked certificate](https://github.com/imfinn/langton-two-black/tree/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/shortest_highway). Other results, including the two- and three-cell constructions and some discovery estimates, also use native evaluation. Each guide identifies its own assumptions.

The general question remains open here. Does every finite seed eventually follow the standard highway? The speed equivalence leaves open whether every finite seed has positive upper escape speed. The square delays use a different initial pattern for each size.

## Check out the proofs

The [proofs](https://github.com/imfinn/langton-two-black/tree/1c3d0391f78ce208cb78dcd87e18e6b162116dfd) submodule pins the shared source and all illustrations to one revision. This retains the original project history and links. With Git, [elan](https://github.com/leanprover/elan), Python 3 and `shasum` installed, the following commands check the board, velocity, annulus and strip results.

```sh
git clone --recurse-submodules https://github.com/imfinn/langton-ant.git
cd langton-ant/proofs/positive_speed
./check-paint.sh
./check-packed.sh
./check-twins.sh
./check-pairs.sh
./check-growth.sh
./check-extensions.sh
```

For a clone without submodules, run `git submodule update --init` in the root first. The [project directory](https://github.com/imfinn/langton-two-black/blob/1c3d0391f78ce208cb78dcd87e18e6b162116dfd/README.md) lists the other build commands. Run each from its own package to select the pinned toolchain.

## Maintaining the collection

The site publishes `proofs/docs` from the pinned commit. After reviewing a new proof revision on the original repository, run `./pin-proofs.sh <commit>` here. Check the changes to the submodule and links, then commit them together. Publishing the hub deploys the same guides with links to that revision. The original site also remains available at [its earlier address](https://imfinn.github.io/langton-two-black/).
