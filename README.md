# R + VS Code Research Demo

A small demo repository showing a clean R workflow in **VS Code** using:

- [`radian`](https://github.com/randy3k/radian) as a modern R console
- `httpgd` for interactive plots inside VS Code
- `languageserver` for code completion, hover documentation, and diagnostics
- reproducible R scripts for simple data analysis

This repo is meant as a lightweight example for researchers who want an alternative to RStudio.

## What this demo shows

The script creates a small simulated experimental dataset and demonstrates:

1. Creating tidy data
2. Exploring data with `dplyr`
3. Plotting with `ggplot2`
4. Fitting a simple linear model
5. Saving clean outputs to `figures/` and `data/`
6. Using VS Code as the main R environment (fuck RStudio it's ugly af)

The example is framed as a small psycholinguistic / experimental dataset, but the structure is general enough for many research workflows.

### This is part of the tracking system i told you about, if you were to download this set up, at the same time you'd be downloading the older version of this repository which lacks this exact line that i am writing atm.

## Recommended VS Code setup

Install the main R extension:

```bash
code --install-extension REditorSupport.r
```

Install radian:

```bash
pipx install radian
```

Install the R packages used by this demo:

```r
install.packages(c(
  "languageserver",
  "httpgd",
  "tidyverse",
  "here",
  "broom"
))
```

Recommended VS Code `settings.json` entries:

```json
{
  "r.rterm.linux": "/home/jesus/.local/bin/radian",
  "r.bracketedPaste": true,
  "r.alwaysUseActiveTerminal": true,
  "r.sessionWatcher": true,
  "r.plot.useHttpgd": true,
  "r.removeLeadingComments": true,
  "r.lsp.enabled": true
}
```

Change the `r.rterm.linux` path if your `radian` executable is somewhere else. You can check it with:

```bash
which radian
```

## How to run

Open this folder in VS Code.

Then run:

```r
source("R/01_demo_analysis.R")
```

Or execute the script line by line with `Ctrl + Enter`.

The script will:

- create simulated data
- save it to `data/demo_experiment_data.csv`
- create a plot
- save it to `figures/condition_rt_plot.png`
- print a model summary

## Suggested workflow in VS Code

1. Open `R/01_demo_analysis.R`
2. Start an R terminal:
   - `Ctrl + Shift + P`
   - `R: Create R Terminal`
3. Run lines or chunks with `Ctrl + Enter`
4. Inspect objects in the workspace viewer
5. View plots through the VS Code plot panel using `httpgd`

## Why this setup is useful

This setup keeps everything in one editor:

- R scripts
- Markdown / Quarto notes
- Git
- terminal
- plots
- data files
- Python or shell scripts, if needed later

It is particularly useful for computational linguistics, psycholinguistics, data analysis, and reproducible research projects.

## Repository structure

```text
.
├── R/
│   └── 01_demo_analysis.R
├── data/
│   └── README.md
├── figures/
│   └── README.md
├── .gitignore
└── README.md
```

## License

MIT License. Feel free to reuse or adapt.
