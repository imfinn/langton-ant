# Langton’s ant in Lean

**[Explore all 18 illustrated guides](https://imfinn.github.io/langton-ant/)** · [Browse the proof projects](https://github.com/imfinn/langton-two-black/tree/3140a921d72a2747ee5948c66b4e9b90ec7917f0) · [Check the four-rank theorem](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/K4.md)

On white, turn right. On black, turn left. Flip the current square and advance one step. How long can the ant stay in a rectangle? When does its path start repeating? These guides pair exact examples with the corresponding Lean statements.

## What happens between visits?

| [Five lifetimes, four arrows](https://imfinn.github.io/langton-ant/four-ranks/) | [Thirty moves on two rows](https://imfinn.github.io/langton-ant/two-rows/) |
|:---:|:---:|
| [<img src="https://raw.githubusercontent.com/imfinn/langton-two-black/3140a921d72a2747ee5948c66b4e9b90ec7917f0/docs/four-ranks/hero.svg" width="360" alt="Five overlapping lifetimes making a path of four arrows">](https://imfinn.github.io/langton-ant/four-ranks/) | [<img src="https://raw.githubusercontent.com/imfinn/langton-two-black/3140a921d72a2747ee5948c66b4e9b90ec7917f0/docs/two-rows/hero.svg" width="360" alt="The ant crosses and returns along two rows">](https://imfinn.github.io/langton-ant/two-rows/) |
| Change the distance threshold on a 195-move run. At four arrows, the proof eliminates the renewal grid from the counting bound. | Follow a complete visit to six columns and see how paint left on one pass shapes the next. |

Start with [paint lifetimes](https://imfinn.github.io/langton-ant/paint-lifetimes/), then compare [crossings and nested pairs](https://imfinn.github.io/langton-ant/paint-pairs/) and [deeper nests and renewal grids](https://imfinn.github.io/langton-ant/paint-grids/).

## How long can the ant stay inside?

| [Five rows and the limit ½](https://imfinn.github.io/langton-ant/five-row-quadratic/) | [Seven-row strips and the 5/16 lower bound](https://imfinn.github.io/langton-ant/square-stacks/) |
|:---:|:---:|
| [<img src="https://raw.githubusercontent.com/imfinn/langton-two-black/3140a921d72a2747ee5948c66b4e9b90ec7917f0/docs/five-row-quadratic/circuits.svg" width="360" alt="The ant’s column through 1,321 updates">](https://imfinn.github.io/langton-ant/five-row-quadratic/) | [<img src="https://raw.githubusercontent.com/imfinn/langton-two-black/3140a921d72a2747ee5948c66b4e9b90ec7917f0/docs/square-stacks/packed.svg" width="260" alt="Five strips joined by four zigzags on a square of side 39">](https://imfinn.github.io/langton-ant/square-stacks/) |
| The example family attains the leading coefficient ½. Counting crossings proves that no family does better. | Replay 12,579 moves on a 39 × 39 board. Reflected strips fit every eight rows and give the coefficient 5/16. |

## Result index

| Illustrated guide | Result | Proof |
|---|---|---|
| [Five lifetimes, four arrows](https://imfinn.github.io/langton-ant/four-ranks/) | With a fixed cap on each line, holes and disjoint four-arrow paths suffice. Without the cap, add aligned nests. | [Source](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/Langton/K4.lean) |
| [How long does paint last?](https://imfinn.github.io/langton-ant/paint-lifetimes/) | An effective bound turns enough low-paint observations into a path of completed lifetimes. | [Source](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/Langton/F63Observable.lean) |
| [Crossings and nested pairs](https://imfinn.github.io/langton-ant/paint-pairs/) | Holes, paths and aligned nested pairs give a linear bound for every recording. | [Source](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/Langton/B91Max.lean) |
| [Deeper nests and renewal grids](https://imfinn.github.io/langton-ant/paint-grids/) | At any fixed depth the alternative allows aligned nests or renewal grids. | [Source](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/Langton/B92.lean) |
| [Thirty moves on two rows](https://imfinn.github.io/langton-ant/two-rows/) | An explicit inequality bounds visits using width, entries and disjoint crossing paths. | [Source](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/Langton/F63C72.lean) |
| [Five rows and the limit ½](https://imfinn.github.io/langton-ant/five-row-quadratic/) | The maximum first-exit time is N²/2 + Θ(N). | [Source](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/Langton/FiveConstant.lean) |
| [Seven-row strips and the 5/16 lower bound](https://imfinn.github.io/langton-ant/square-stacks/) | For every N ≥ 26, some start lasts at least 5(N − 8)³/16 moves. The family’s normalized time tends to 5/16. | [Source](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/Langton/PackedLimit.lean) |
| [First exit from a square](https://imfinn.github.io/langton-ant/square-cubic/) | First exit has a cubic lower bound and an exponential upper bound with base (3 + √17)/4. | [Source](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/Langton/SquareCritical.lean) |
| [The first five-row example](https://imfinn.github.io/langton-ant/five-row-delay/) | The earlier Ω(N√N) construction answers Etse’s fixed-height question. | [Source](https://github.com/imfinn/langton-two-black/tree/3140a921d72a2747ee5948c66b4e9b90ec7917f0/five_row) |
| [Two black cells, anywhere](https://imfinn.github.io/langton-ant/two-black/) | At most two black cells always give the exact 104-step highway. | [Source](https://github.com/imfinn/langton-two-black/tree/3140a921d72a2747ee5948c66b4e9b90ec7917f0/exact_two_black) |
| [The shortest highway](https://imfinn.github.io/langton-ant/shortest-highway/) | The minimum translating period from a finite seed is 104. | [Source](https://github.com/imfinn/langton-two-black/tree/3140a921d72a2747ee5948c66b4e9b90ec7917f0/shortest_highway) |
| [Three cells, a long detour](https://imfinn.github.io/langton-ant/three-black/) | Three cells can force arbitrarily many temporary repeats of a primitive 2,752-turn word. | [Source](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/WAVE.md) |
| [Positive speed and translation](https://imfinn.github.io/langton-ant/positive-speed/) | Positive upper escape speed is equivalent to eventual translation for finite seeds. | [Source](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/Langton/Escape.lean) |
| [Rational velocity](https://imfinn.github.io/langton-ant/velocity/) | Every finite seed has a rational limiting average velocity. | [Source](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/Langton/Velocity/Bridge.lean) |
| [Crossing square annuli](https://imfinn.github.io/langton-ant/annuli/) | A nontranslating finite seed must take superlinear time to cross doubling annuli. | [Source](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/VELOCITY.md) |
| [Diagonal strip widths](https://imfinn.github.io/langton-ant/strips/) | Exact half-widths and a lower bound B(D) ≥ max(41, D + 3) among confined seeds. | [Source](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/STRIPS.md) |
| [Discovering new squares](https://imfinn.github.io/langton-ant/discovery/) | A square-root deficit bounds discovery on a fixed finite seed. | [Source](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/DISCOVERY.md) |
| [A 36-word test](https://imfinn.github.io/langton-ant/markers/) | 36 markers detect every nonstandard physical ten-turn window. | [Source](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/MARKERS.md) |

## Verification

The paint results have four axiom reports covering [observable paint and two-row traffic](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/F63Audit.txt), [pairs](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/B91Audit.txt), [grids](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/B92Audit.txt) and [four ranks](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/K4Audit.txt). All 343 checks use only standard Lean axioms. A separate [kernel replay](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/K4Replay.txt) rechecks 3,418 local declarations for the four-rank proof. The constants in the four-rank bounds are existential.

The [reflected-strip proof](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/PACKED.md) gives a lower bound for the maximum first-exit time on a square. A universal quadratic bound on visits to the main diagonal would prove a matching cubic upper bound. That step remains open. Two small boards show why a coefficient of one fails.

The [reflected strips and diagonals](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/PackedAudit.txt), [equal-color pairs](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/TwinAudit.txt) and [neighboring columns](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/PairAudit.txt) audits check 144 declarations using only standard Lean axioms. The [five-row and square upper bounds](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/GROWTH.md) have a [separate audit](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/GrowthAudit.txt). The five-row proof checks 461,822 product rows by kernel reduction.

The [board](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/BoardAudit.txt), [strip](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/StripAudit.txt) and [velocity](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/positive_speed/VelocityAudit.txt) audits cover 86 declarations. They report only the standard Lean axioms `propext`, `Classical.choice` and `Quot.sound`. The shorter highway periods are excluded by a [kernel-checked certificate](https://github.com/imfinn/langton-two-black/tree/3140a921d72a2747ee5948c66b4e9b90ec7917f0/shortest_highway). Other results, including the two- and three-cell constructions and some discovery estimates, also use native evaluation. Each guide identifies its own assumptions.

The general question remains open here. Does every finite seed eventually follow the standard highway? The speed equivalence leaves open whether every finite seed has positive upper escape speed. The square delays use a different initial pattern for each size.

## Check out the proofs

The [proofs](https://github.com/imfinn/langton-two-black/tree/3140a921d72a2747ee5948c66b4e9b90ec7917f0) submodule pins the shared source and all illustrations to one revision. This retains the original project history and links. With Git, [elan](https://github.com/leanprover/elan), Python 3 and `shasum` installed, the following commands check the board, velocity, annulus and strip results.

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

For a clone without submodules, run `git submodule update --init` in the root first. The [project directory](https://github.com/imfinn/langton-two-black/blob/3140a921d72a2747ee5948c66b4e9b90ec7917f0/README.md) lists the other build commands. Run each from its own package to select the pinned toolchain.

## Maintaining the collection

The site publishes `proofs/docs` from the pinned commit. After reviewing a new proof revision on the original repository, run `./pin-proofs.sh <commit>` here. Check the changes to the submodule and links, then commit them together. Publishing the hub deploys the same guides with links to that revision. The original site also remains available at [its earlier address](https://imfinn.github.io/langton-two-black/).
