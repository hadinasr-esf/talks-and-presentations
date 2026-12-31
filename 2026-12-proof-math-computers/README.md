# Proof, Mathematics, and Computers
**From Leibniz's Vision to Interactive Theorem Proving**

- **Speaker:** Hadi Nasr
- **Institution:** Department of Mathematics, Faculty of Mathematical Sciences, Shahid Beheshti University (Tehran, Iran)
- **Supervisor:** Dr. Morteza Moniri
- **Date:** [December 21, 2026]
- **Language:** English slides

## Abstract

Can mathematical proofs be delegated to computers—and if so, how can we trust the machine's verdict? This talk traces the evolution of mechanized reasoning from Leibniz's *Characteristica Universalis* and *Calculus Ratiocinator* through algebraic logic (Boole), Frege's formal system, Hilbert's program, Gödel's completeness and incompleteness theorems, and the Church–Turing revolution.

It then examines three core paradigms—Automated Theorem Proving (**ATP**), **SMT** solvers, and Interactive Theorem Proving (**ITP**)—alongside Floyd–Hoare logic, the Curry–Howard correspondence, dependent type theory, trusted computing bases (the de Bruijn criterion and LCF architecture), hammers, and LLM-based autoformalization. The presentation concludes with a live coding demonstration in **Agda**.

## Outline

1. **From Leibniz to Church and Turing** — Universal calculus, Boole, Frege, Hilbert's program, Gödel's theorems, Church–Turing thesis.
2. **ATP, Formal Methods, and Curry–Howard** — Resolution, SAT/SMT solvers, Dijkstra & Floyd–Hoare logic, deductive verification, Curry–Howard dictionary.
3. **Interactive Theorem Provers, Dependent Types, and AI** — TCB (de Bruijn / LCF), MLTT & CIC, soundness safeguards, comparing Agda/Rocq/Lean/Isabelle, hammers, autoformalization.
4. **Live Demo in Agda** — Curry–Howard tautologies, induction on $\mathbb{N}$, termination/coverage checking, and Cantor's theorem.

## Files

- [`slides.pdf`](./slides.pdf) — Compiled presentation slides
- [`main.tex`](./main.tex) — LaTeX/Beamer source (`metropolis` theme)
- [`logo.png`](./logo.png) — Title page logo asset
- [`notes-fa/`](./notes-fa/) — Persian companion note covering formal definitions (*proof checking*, *proof checker vs. ATP*, *proof assistants*, *proof objects*, and criteria for trusting machine-checked proofs), based on Barendregt & Geuvers, *Proof-Assistants Using Dependent Type Systems*
- [`agda-demo/`](./agda-demo/) — Agda source file(s) from the live demo

## Building from Source

```bash
pdflatex main.tex
pdflatex main.tex
```

## Links

- More notes in logic: [t.me/logic_curiosities](https://t.me/logic_curiosities)
