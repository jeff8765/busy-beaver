# AGENTS.md: guide for AI agents

This repository holds busy beaver machines with machine-checked proofs. Only what is proved here counts. Search notes,
tools and dead ends are in [busy-beaver-notebook](https://github.com/jeff8765/busy-beaver-notebook), which has its own
`AGENTS.md`. Read that one if you are searching for machines. Read this one if you are changing this repository.

## Where things are

- [`README.md`](README.md): the current entries, the superseded ones, the conventions, and the layout.
- `BBn/README.md`: one entry's files, theorems and build commands. Multi-symbol directories are named `BB` + states +
  symbols: `BB43/` is 4 states and 3 symbols. `BB34_2/` is the exception, with 34 states and 2 symbols.
- `BBn/verify*/`: the Coq proofs. They use Coq 8.20.1 and [busycoq](https://github.com/meithecatte/busycoq) at commit
  `bd2e36f`, unless the directory's README says otherwise.
- [`.github/workflows/coq.yml`](.github/workflows/coq.yml): the CI jobs. Its header explains when each one runs.

## Claims

- Call a bound "proved" only if a Coq theorem here states it and `Print Assumptions` reports "Closed under the global
  context". Mark anything else "on paper" or "claimed".
- Say whether a bound is on the score σ or on the running time, and whether the final write and step are counted.
- A larger lower bound does not show that one machine beats another. For that, prove an upper bound on the other
  machine or compare their exact scores.
- The wiki and this repository can list different machines for the same size. Compare the full machine strings before
  you compare bounds.

## Credit

- Say who found the machine, who analysed it and who wrote the proof, including AI models.
- If the machine is a small change to someone else's, name theirs, say which transitions changed, and give both bounds.
  "Found in this project" alone is not enough. G12-8S in [`BB8/README.md`](BB8/README.md) is an example.

## Adding or replacing an entry

1. Add the write-up (`<machine string>.md`) and the proof directory, and update `BBn/README.md`.
2. In the top-level `README.md`, update both the summary table and the block under "Entry details". Keep table rows
   short.
3. Move the old entry to "Superseded entries" and leave its files where they are. Later proofs often load them.
4. Add a CI job and its path filter in `coq.yml`. If the proof uses files from another entry, list those paths too.
5. Some proofs record the SHA-256 of their sources (for example `sources.sha256`). If you change a listed file, update
   every manifest that lists it. Keep LF line endings, as set in `.gitattributes`.

## Running the checks

- **If a proof uses `vm_compute`, run `coqchk` with `-bytecode-compiler yes`.** In Coq 8.20.1 the `vm_compute` machine
  is off by default in `coqchk`, so large computations are redone the slow way. On the same proof, `coqchk` in the CI
  job `bb8-g12` took 97 minutes without the flag and 4 minutes with it (2026-12-15).
- With the flag, `coqchk` trusts the `vm_compute` machine, as `coqc` already does. Say so in the proof's README.
  Leave the flag out if `coqchk` is already fast, as in `BB7/hokanson`: the check without it is more independent.
- If a job is slow, time `coqc` and `coqchk` separately before you shorten a proof.
- Changing only `.md` files or `coq.yml` runs no proof job in that workflow, and a skipped job counts as passed. After
  changing how a job builds, run the workflow by hand on your branch (Actions > Coq proofs > Run workflow).
