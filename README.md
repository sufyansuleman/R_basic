# Getting Started with R

[![DOI](https://zenodo.org/badge/712380574.svg)](https://doi.org/10.5281/zenodo.20657622)

**An Introduction to R and RStudio for beginners**

A free, self-paced Quarto book for master's students, PhD students and other
researchers in biology and health. It takes complete beginners from installing R to cleaning their own data,
making figures for papers and choosing a statistical test.

**Live site** https://sufyansuleman.github.io/R_basic/

## About

Part 1 is organised into **3 modules** made up of **10 sessions**,
designed to be worked through independently at your own pace (roughly
8-11 hours in total). Each session follows the same pattern, with a short
"Session Overview" with learning goals and a time estimate, worked
examples, hands-on exercises, and a "Summary & Self-Check" with
interactive quiz questions.

See the [Course Roadmap](programme/roadmap.qmd) for a visual overview
and suggested pacing options.

| Module | Sessions |
| --- | --- |
| **1 - Getting Started** | [Overview of R and RStudio](sessions/introduction.qmd), [Projects and Quarto](sessions/projects-quarto.qmd), [Basic R Syntax and Operations](sessions/basic-syntax.qmd) |
| **2 - Working with Data** | [Vectors and Factors](sessions/vectors.qmd), [Data Frames and Lists](sessions/df-lists.qmd), [Packages and Getting Help](sessions/packages-libraries.qmd) |
| **3 - Data in Action** | [Importing Data](sessions/basic-import.qmd), [Data Wrangling with dplyr](sessions/data-wrangling.qmd), [Data Visualization](sessions/basic-visualization.qmd), [Mini Project](sessions/mini-project.qmd) |
| **Part 2 - R for Your Research** | [Organising Research Data](sessions/research-data.qmd), [Reshaping and Joining Data](sessions/reshape-join.qmd), [Plots for Papers](sessions/paper-plots.qmd), [Statistics 1, Design and Estimates](sessions/stats-design.qmd), [Statistics 2, Choosing and Running Tests](sessions/stats-tests.qmd), [Regression](sessions/regression.qmd), [Functions and Repeated Work](sessions/functions-loops.qmd), [Reproducible Research](sessions/reproducible.qmd) |
| **Part 3 - R in Real Research** (in progress) | [Epidemiology](case-studies/epidemiology.qmd), [Clinical Trial](case-studies/clinical-trial.qmd), [Cancer Research](case-studies/cancer-survival.qmd), [Infectious Disease](case-studies/tuberculosis.qmd) |

The reference pages are [Which Test Should I Use?](reference/which-test.qmd),
[Cheat Sheet](reference/cheat-sheet.qmd) and
[Write Up Your Results](reference/writing-results.qmd).

Additional reference material is available in the appendices.
[Glossary](appendix/glossary.qmd),
[Troubleshooting & FAQ](appendix/troubleshooting.qmd),
[Pause & Reflect](appendix/reflection.qmd), and
[References](appendix/references.qmd).

## Running the Book Locally

1. Clone this repository and open `R_basic.Rproj` in RStudio.
2. Install the required packages.

   ```r
   install.packages(c(
     "here", "tidyverse", "dplyr", "ggplot2", "readr",
     "usethis", "webexercises", "plotly", "knitr", "rmarkdown",
     "readxl", "janitor", "patchwork",
     "gtsummary", "survey", "medicaldata"
   ))
   ```

3. Make sure you have [Quarto](https://quarto.org/docs/get-started/)
   installed, then render or preview the book.

   ```sh
   quarto render
   # or, for a live-reloading preview:
   quarto preview
   ```

The rendered site is written to `_book/`.

## Project Structure

| Path | Description |
| --- | --- |
| `sessions/` | The course session files (`.qmd`) |
| `case-studies/` | Whole projects with real data |
| `reference/` | Test guide, cheat sheet and help with writing up results |
| `programme/` | Course roadmap |
| `appendix/` | Glossary, troubleshooting, reflection, references, acknowledgements |
| `includes/` | Shared assets (bibliography, CSL style, webexercises CSS/JS) |
| `data/` | Sample datasets used in the sessions |
| `R/` | Helper scripts (package loading, custom functions) |
| `images/` | Screenshots and figures used in the book |
| `slides/` | Standalone RevealJS slide deck |

## License

This work is licensed under a
[Creative Commons Attribution 4.0 International License](LICENSE.md)
(CC BY 4.0).

## Authors

- **Sufyan Suleman** - Novo Nordisk Foundation Center for Basic
  Metabolic Research, University of Copenhagen, Denmark
- **Asmat Ullah** - Department of Biomedicine, Faculty of Health,
  Aarhus University, Denmark

## Citation

If you use this course, please cite it as below.

> Suleman, S., & Ullah, A. (2026). *Getting Started with R: An
> Introduction to R and RStudio for beginners*.
> <https://doi.org/10.5281/zenodo.20657622>

```bibtex
@misc{suleman_getting_started_with_r,
  author = {Suleman, Sufyan and Ullah, Asmat},
  title  = {Getting Started with R: An Introduction to R and RStudio for beginners},
  year   = {2026},
  doi    = {10.5281/zenodo.20657622},
  url    = {https://doi.org/10.5281/zenodo.20657622}
}
```
