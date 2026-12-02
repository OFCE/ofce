# Installe les skills embarqués dans le package

Copie les skills livrés avec le package (`inst/skills/`) dans le dossier
où l'assistant IA les charge automatiquement. Ils sont actifs dans les
nouvelles sessions : toutes (dossier utilisateur) ou celles du projet en
cours (dossier projet). Le format (un dossier `SKILL.md` avec
frontmatter `name`/`description`) est la spécification Agent Skills,
commune à Posit Assistant et Claude Code.

## Usage

``` r
install_assistant_skills(
  to = c("user", "project", "claude", "claude_user"),
  overwrite = TRUE,
  dest = NULL
)
```

## Arguments

- to:

  Cible de l'installation : `"user"` (défaut) copie vers
  `~/.posit/assistant/skills/`, `"project"` vers
  `./.posit/assistant/skills/` du répertoire de travail, `"claude"` vers
  `./.claude/skills/` (Claude Code, dossier projet) et `"claude_user"`
  vers `~/.claude/skills/` (Claude Code, toutes les sessions).

- overwrite:

  Remplace un skill déjà installé de même nom (défaut `TRUE`).

- dest:

  Destination explicite (chemin complet). Prioritaire sur `to` ; sert
  principalement aux tests.

## Value

Invisible : chemins des skills installés.

## Examples

``` r
if (FALSE) { # \dontrun{
# tous les projets de l'utilisateur (Posit Assistant) :
ofce::install_assistant_skills()
# le projet en cours seulement (à commiter) :
ofce::install_assistant_skills(to = "project")
# pour Claude Code, dans le projet :
ofce::install_assistant_skills(to = "claude")
} # }
```
