# Identify the main research project root
project_root <- normalizePath(
  file.path(getwd(), "..", ".."),
  winslash = "/",
  mustWork = TRUE
)

# Explicitly tell renv which project to activate
Sys.setenv(RENV_PROJECT = project_root)

# Activate the root project's renv environment
source(
  file.path(project_root, "renv", "activate.R")
)
