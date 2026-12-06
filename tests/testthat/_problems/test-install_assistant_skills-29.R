# Extracted from test-install_assistant_skills.R:29

# setup ------------------------------------------------------------------------
library(testthat)
test_env <- simulate_test_env(package = "ofce", path = "..")
attach(test_env, warn.conflicts = FALSE)

# test -------------------------------------------------------------------------
home <- fs::path_home()
expect_equal(skills_dest("agents"), fs::path(home, ".agents", "skills"))
expect_equal(skills_dest("gemini"), fs::path(home, ".gemini", "skills"))
expect_equal(
    skills_dest("all"),
    fs::path(home, c(".agents", ".claude", ".gemini"), "skills")
  )
