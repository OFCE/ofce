#' Installe les skills embarqués dans le package
#'
#' Copie les skills livrés avec le package (`inst/skills/`) dans le dossier où
#' l'assistant IA les charge automatiquement. Ils sont actifs dans les
#' nouvelles sessions : toutes (dossier utilisateur) ou celles du projet en
#' cours (dossier projet). Le format (un dossier `SKILL.md` avec frontmatter
#' `name`/`description`) est la spécification Agent Skills, commune à Posit
#' Assistant, Claude Code, Mistral Vibe, Codex et Antigravity.
#'
#' Pour un chercheur, le plus simple est `to = "all"` : les skills sont alors
#' lus par tous ces outils, quel que soit celui qu'il utilise.
#'
#' @param to Cible de l'installation : `"user"` (défaut) copie vers
#'   `~/.posit/assistant/skills/`, `"project"` vers
#'   `./.posit/assistant/skills/` du répertoire de travail, `"claude"` vers
#'   `./.claude/skills/` (Claude Code, dossier projet) et `"claude_user"`
#'   vers `~/.claude/skills/` (Claude Code, toutes les sessions),
#'   `"agents"` vers `~/.agents/skills/` (dossier commun lu par Posit
#'   Assistant, Mistral Vibe et Codex), `"gemini"` vers `~/.gemini/skills/`
#'   (Antigravity CLI) et `"all"` vers `"agents"`, `"claude_user"` et
#'   `"gemini"` à la fois (pas `"user"`, que Posit Assistant lirait en
#'   double avec `"agents"`).
#' @param overwrite Remplace un skill déjà installé de même nom (défaut
#'   `TRUE`).
#' @param dest Destination explicite (chemin complet). Prioritaire sur `to` ;
#'   sert principalement aux tests.
#'
#' @return Invisible : chemins des skills installés.
#' @export
#'
#' @examples
#' \dontrun{
#' # tous les projets de l'utilisateur (Posit Assistant) :
#' ofce::install_assistant_skills()
#' # le projet en cours seulement (à commiter) :
#' ofce::install_assistant_skills(to = "project")
#' # pour Claude Code, dans le projet :
#' ofce::install_assistant_skills(to = "claude")
#' # pour tous les assistants (Posit Assistant, Claude Code, Vibe, Codex,
#' # Antigravity) :
#' ofce::install_assistant_skills(to = "all")
#' }
install_assistant_skills <- function(
  to = c("user", "project", "claude", "claude_user", "agents", "gemini", "all"),
  overwrite = TRUE,
  dest = NULL
) {
  src <- system.file("skills", package = "ofce")
  if (!nzchar(src)) {
    cli::cli_abort("aucun dossier de skills dans le package installé.")
  }
  skills <- fs::dir_ls(src, type = "directory")
  if (length(skills) == 0) {
    cli::cli_abort("le dossier de skills du package est vide.")
  }
  if (is.null(dest)) {
    dest <- skills_dest(match.arg(to))
  }
  paths <- character()
  for (d in dest) {
    d <- fs::as_fs_path(d)
    fs::dir_create(d)
    for (skill in skills) {
      target <- fs::path(d, fs::path_file(skill))
      fs::dir_copy(skill, target, overwrite = overwrite)
      paths <- c(paths, target)
    }
    cli::cli_alert_success(
      "{length(skills)} skill{?s} install\u00e9{?s} dans {.path {d}} : {.val {fs::path_file(skills)}}"
    )
  }
  invisible(fs::as_fs_path(paths))
}

# Dossier(s) d'installation pour chaque cible de install_assistant_skills()
skills_dest <- function(to) {
  home <- fs::path_home()
  switch(
    to,
    user = fs::path(home, ".posit", "assistant", "skills"),
    project = fs::path(".posit", "assistant", "skills"),
    claude = fs::path(".claude", "skills"),
    claude_user = fs::path(home, ".claude", "skills"),
    agents = fs::path(home, ".agents", "skills"),
    gemini = fs::path(home, ".gemini", "skills"),
    all = fs::as_fs_path(c(skills_dest("agents"), skills_dest("claude_user"), skills_dest("gemini")))
  )
}
