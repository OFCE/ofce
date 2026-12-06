test_that("install_assistant_skills copies skills to an explicit destination", {
  dest <- fs::file_temp("posit-skills-")
  paths <- install_assistant_skills(dest = dest)

  src <- system.file("skills", package = "ofce")
  skills <- fs::path_file(fs::dir_ls(src, type = "directory"))
  expect_setequal(fs::path_file(paths), skills)
  for (skill in skills) {
    expect_true(
      fs::file_exists(fs::path(dest, skill, "SKILL.md")),
      label = paste0(dest, "/", skill, "/SKILL.md")
    )
  }
})

test_that("install_assistant_skills is idempotent with overwrite = TRUE", {
  dest <- fs::file_temp("posit-skills-")
  install_assistant_skills(dest = dest)
  expect_no_error(install_assistant_skills(dest = dest, overwrite = TRUE))
})

test_that("skills_dest maps targets to the folders each assistant reads", {
  home <- fs::path_home()
  expect_equal(skills_dest("agents"), fs::path(home, ".agents", "skills"))
  expect_equal(skills_dest("gemini"), fs::path(home, ".gemini", "skills"))
  expect_equal(
    skills_dest("all"),
    fs::path(home, c(".agents", ".claude", ".gemini"), "skills")
  )
  expect_false(skills_dest("user") %in% skills_dest("all"))
})

test_that("install_assistant_skills installs to several destinations", {
  dests <- fs::file_temp(c("a-", "b-"))
  paths <- install_assistant_skills(dest = dests)
  n <- length(fs::dir_ls(system.file("skills", package = "ofce"), type = "directory"))
  expect_length(paths, 2 * n)
  expect_true(all(fs::file_exists(fs::path(paths, "SKILL.md"))))
})
