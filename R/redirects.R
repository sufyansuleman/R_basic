# Runs after the book is rendered.
# Pages that moved to the other courses get a small page at their old address
# that sends the reader on. The part after # in the address is kept.

out_dir <- Sys.getenv("QUARTO_PROJECT_OUTPUT_DIR", "_book")
site <- "https://sufyansuleman.github.io/"

analysis <- c(
  "sessions/research-data.html", "sessions/reshape-join.html",
  "sessions/paper-plots.html", "sessions/stats-design.html",
  "sessions/stats-tests.html", "sessions/regression.html",
  "sessions/functions-loops.html", "sessions/reproducible.html",
  "reference/which-test.html", "reference/cheat-sheet.html",
  "reference/writing-results.html"
)

moved <- c(
  setNames(paste0(site, "R_analysis/", analysis), analysis),
  "case-studies/epidemiology.html" =
    paste0(site, "R_research/case-studies/epidemiology.html"),
  "LICENSE.html" = paste0(site, "R_basic/appendix/license.html")
)

for (old in names(moved)) {
  new <- moved[[old]]
  file <- file.path(out_dir, old)
  dir.create(dirname(file), recursive = TRUE, showWarnings = FALSE)
  writeLines(c(
    "<!DOCTYPE html>",
    "<html lang=\"en\">",
    "<head>",
    "<meta charset=\"utf-8\">",
    "<title>This page has moved</title>",
    sprintf("<link rel=\"canonical\" href=\"%s\">", new),
    sprintf("<script>location.replace(\"%s\" + location.hash);</script>", new),
    sprintf("<meta http-equiv=\"refresh\" content=\"1; url=%s\">", new),
    "</head>",
    sprintf("<body><p>This page has moved to <a href=\"%s\">%s</a>.</p></body>", new, new),
    "</html>"
  ), file)
}

cat(length(moved), "redirects written\n")
