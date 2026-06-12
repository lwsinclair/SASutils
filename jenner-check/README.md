# Jenner compatibility tests

This directory was added by a pull request from the
[Jenner](https://jenneranalytics.com) project. Each `tNNN_*` subdirectory
is a small, self-contained test built from code in this repository, so you
can see your own SAS programs run on Jenner — a SAS-compatible engine.

## What's in here

```
jenner-check/
├── README.md            # this file
├── run_jenner.sh        # mac/linux runner (curl + the hosted Jenner API)
├── run_jenner.bat       # windows runner
├── run_jenner.sas       # runner for a local SAS or Jenner CLI
└── tNNN_<name>/
    ├── script.sas       # the SAS under test, adapted from this repo
    ├── autoexec.sas     # options + any setup the script needs
    ├── input/           # sample data the script reads (only if needed)
    ├── expected.json    # the stable fields a passing run reproduces
    ├── expected/        # a snapshot of what the script produced
    │   ├── log.txt
    │   ├── output.txt
    │   └── files.md     # links to the captured artifacts
    └── meta.json        # which file in this repo it came from
```

## How to run it

From inside `jenner-check/`, against the hosted Jenner API (no install —
just `bash` and `curl`):

```bash
cd jenner-check
./run_jenner.sh --all        # run every bundle, print a pass/fail summary
./run_jenner.sh t005_phreg_casecohort_nickel20   # run just one
```

On Windows use `run_jenner.bat`; with a local SAS or Jenner CLI use
`run_jenner.sas`. You can also paste any `script.sas` straight into the
workspace at [jenneranalytics.com](https://jenneranalytics.com).

## The bundles

| Bundle | From | What it exercises |
|--------|------|-------------------|
| `t001_create_testdata` | `01create_testdata.sas` | DATA step from `sashelp.class`; `SELECT`/`WHEN`; multi-event `do` loop |
| `t002_metadata_macros` | `10create_metadata.sas`, `macros/create_lib_vdata.sas` | the `lib_vtable` / `lib_vcolumn` metadata macros over a library |
| `t004_logistic_scoring` | `20score_logistic.sas` | PROC LOGISTIC fit + `SCORE` of a validation set |
| `t005_phreg_casecohort_nickel20` | `101-nickel20.sas`, `exampledata/nickel20.sas` | counting-process PROC PHREG with the robust sandwich variance |
| `t006_phreg_riskset_nickel` | `102-nickel.sas`, `exampledata/nickel.sas` | PROC MEANS/FREQ + explicit risk-set, stratified weighted PROC PHREG |

Each `meta.json` notes exactly which file it was adapted from and any
substitution (for example, an inline sample standing in for a library that
an earlier pipeline step would have built).

## Optional: Jenner Compatible badge

```markdown
[![Jenner Compatible](https://jenneranalytics.com/badges/jenner-compatible.svg)](https://jenneranalytics.com)
```

Entirely optional — merging this PR is not a commitment to display
anything.

## Don't want future PRs from us?

Reply with `no-more-prs` (case-insensitive) anywhere in a comment, or open
an issue titled `jenner-check: opt out`, and we'll stop.

## About this project

Jenner is a SAS-compatible engine; full context is at
[jenneranalytics.com](https://jenneranalytics.com).
