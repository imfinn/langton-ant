# Langton’s ant in Lean

**[Explore the illustrated collection](https://imfinn.github.io/langton-ant/)** · [Browse the proof projects](https://github.com/imfinn/langton-two-black/tree/09b7576aaf16819cc0595cb70ded8d3bd8789a4c) · [Check the new theorems](https://github.com/imfinn/langton-two-black/blob/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/positive_speed/GROWTH.md)

On white, turn right. On black, turn left. Flip the current square and advance one step. How long can the ant stay in a rectangle? When does its path start repeating? These guides pair exact examples with the corresponding Lean statements.

| [Five rows and the limit ½](https://imfinn.github.io/langton-ant/five-row-quadratic/) | [First exit from a square](https://imfinn.github.io/langton-ant/square-cubic/) |
|:---:|:---:|
| [<img src="https://raw.githubusercontent.com/imfinn/langton-two-black/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/docs/five-row-quadratic/circuits.svg" width="360" alt="The ant’s column through 1,321 updates">](https://imfinn.github.io/langton-ant/five-row-quadratic/) | [<img src="https://raw.githubusercontent.com/imfinn/langton-two-black/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/docs/square-cubic/stack.png" width="260" alt="Seven layers visited on a 46 by 46 square">](https://imfinn.github.io/langton-ant/square-cubic/) |
| The example family attains the leading coefficient ½. Counting crossings proves that no family does better. | Stack five-row passages for cubic delays. Trace the diagonal signs to see why the upper bound has base below 1.781. |

## Result index

| Illustrated guide | Result | Proof |
|---|---|---|
| [Five rows and the limit ½](https://imfinn.github.io/langton-ant/five-row-quadratic/) | The maximum first-exit time is N²/2 + Θ(N). | [Source](https://github.com/imfinn/langton-two-black/blob/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/positive_speed/Langton/FiveConstant.lean) |
| [First exit from a square](https://imfinn.github.io/langton-ant/square-cubic/) | First exit has a cubic lower bound and an exponential upper bound with base (3 + √17)/4. | [Source](https://github.com/imfinn/langton-two-black/blob/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/positive_speed/Langton/SquareCritical.lean) |
| [The first five-row example](https://imfinn.github.io/langton-ant/five-row-delay/) | The earlier Ω(N√N) construction answers Etse’s fixed-height question. | [Source](https://github.com/imfinn/langton-two-black/tree/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/five_row) |
| [Two black cells, anywhere](https://imfinn.github.io/langton-ant/two-black/) | At most two black cells always give the exact 104-step highway. | [Source](https://github.com/imfinn/langton-two-black/tree/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/exact_two_black) |
| [The shortest highway](https://imfinn.github.io/langton-ant/shortest-highway/) | The minimum translating period from a finite seed is 104. | [Source](https://github.com/imfinn/langton-two-black/tree/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/shortest_highway) |
| [Three cells, a long detour](https://imfinn.github.io/langton-ant/three-black/) | Three cells can force arbitrarily many temporary repeats of a primitive 2,752-turn word. | [Source](https://github.com/imfinn/langton-two-black/blob/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/positive_speed/WAVE.md) |
| [Positive speed and translation](https://imfinn.github.io/langton-ant/positive-speed/) | Positive upper escape speed is equivalent to eventual translation for finite seeds. | [Source](https://github.com/imfinn/langton-two-black/blob/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/positive_speed/Langton/Escape.lean) |
| [Rational velocity](https://imfinn.github.io/langton-ant/velocity/) | Every finite seed has a rational limiting average velocity. | [Source](https://github.com/imfinn/langton-two-black/blob/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/positive_speed/Langton/Velocity/Bridge.lean) |
| [Crossing square annuli](https://imfinn.github.io/langton-ant/annuli/) | A nontranslating finite seed must take superlinear time to cross doubling annuli. | [Source](https://github.com/imfinn/langton-two-black/blob/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/positive_speed/VELOCITY.md) |
| [Diagonal strip widths](https://imfinn.github.io/langton-ant/strips/) | Exact half-widths and a lower bound B(D) ≥ max(41, D + 3) among confined seeds. | [Source](https://github.com/imfinn/langton-two-black/blob/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/positive_speed/STRIPS.md) |
| [Discovering new squares](https://imfinn.github.io/langton-ant/discovery/) | A square-root deficit bounds discovery on a fixed finite seed. | [Source](https://github.com/imfinn/langton-two-black/blob/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/positive_speed/DISCOVERY.md) |
| [A 36-word test](https://imfinn.github.io/langton-ant/markers/) | 36 markers detect every nonstandard physical ten-turn window. | [Source](https://github.com/imfinn/langton-two-black/blob/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/positive_speed/MARKERS.md) |

## Verification

The [first-exit audit](https://github.com/imfinn/langton-two-black/blob/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/positive_speed/GrowthAudit.txt) verifies both new results using only the standard Lean axioms. The five-row proof checks 461,822 product rows by kernel reduction. Whether a cubic upper bound holds for squares remains open.

The [board](https://github.com/imfinn/langton-two-black/blob/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/positive_speed/BoardAudit.txt), [strip](https://github.com/imfinn/langton-two-black/blob/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/positive_speed/StripAudit.txt) and [velocity](https://github.com/imfinn/langton-two-black/blob/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/positive_speed/VelocityAudit.txt) audits cover 86 declarations. They report only the standard Lean axioms `propext`, `Classical.choice` and `Quot.sound`. The shorter highway periods are excluded by a [kernel-checked certificate](https://github.com/imfinn/langton-two-black/tree/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/shortest_highway). Other results, including the two- and three-cell constructions and some discovery estimates, also use native evaluation. Each guide identifies its own assumptions.

The general question remains open here. Does every finite seed eventually follow the standard highway? The speed equivalence leaves open whether every finite seed has positive upper escape speed. The square delays use a different initial pattern for each size.

## Check out the proofs

The [proofs](https://github.com/imfinn/langton-two-black/tree/09b7576aaf16819cc0595cb70ded8d3bd8789a4c) submodule pins the shared source and all illustrations to one revision. This retains the original project history and links. With Git, [elan](https://github.com/leanprover/elan), Python 3 and `shasum` installed, the following commands check the board, velocity, annulus and strip results.

```sh
git clone --recurse-submodules https://github.com/imfinn/langton-ant.git
cd langton-ant/proofs/positive_speed
./check-growth.sh
./check-extensions.sh
```

For a clone without submodules, run `git submodule update --init` in the root first. The [project directory](https://github.com/imfinn/langton-two-black/blob/09b7576aaf16819cc0595cb70ded8d3bd8789a4c/README.md) lists the other build commands. Run each from its own package to select the pinned toolchain.

## Maintaining the collection

The site publishes `proofs/docs` from the pinned commit. After reviewing a new proof revision on the original repository, run `./pin-proofs.sh <commit>` here. Check the changes to the submodule and links, then commit them together. Publishing the hub deploys the same guides with links to that revision. The original site also remains available at [its earlier address](https://imfinn.github.io/langton-two-black/).
