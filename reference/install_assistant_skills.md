# Installe les skills embarqués dans le package

Copie les skills livrés avec le package (`inst/skills/`) dans le dossier
où l'assistant IA les charge automatiquement. Ils sont actifs dans les
nouvelles sessions : toutes (dossier utilisateur) ou celles du projet en
cours (dossier projet). Le format (un dossier `SKILL.md` avec
frontmatter `name`/`description`) est la spécification Agent Skills,
commune à Posit Assistant, Claude Code, Mistral Vibe, Codex et
Antigravity.

## Usage

``` r
install_assistant_skills(
  to = c("user", "project", "claude", "claude_user", "agents", "gemini", "all"),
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
  vers `~/.claude/skills/` (Claude Code, toutes les sessions),
  `"agents"` vers `~/.agents/skills/` (dossier commun lu par Posit
  Assistant, Mistral Vibe et Codex), `"gemini"` vers `~/.gemini/skills/`
  (Antigravity CLI) et `"all"` vers `"agents"`, `"claude_user"` et
  `"gemini"` à la fois (pas `"user"`, que Posit Assistant lirait en
  double avec `"agents"`).

- overwrite:

  Remplace un skill déjà installé de même nom (défaut `TRUE`).

- dest:

  Destination explicite (chemin complet). Prioritaire sur `to` ; sert
  principalement aux tests.

## Value

Invisible : chemins des skills installés.

## Details

Pour un chercheur, le plus simple est `to = "all"` : les skills sont
alors lus par tous ces outils, quel que soit celui qu'il utilise.

## Examples

``` r
if (FALSE) { # \dontrun{
# tous les projets de l'utilisateur (Posit Assistant) :
ofce::install_assistant_skills()
# le projet en cours seulement (à commiter) :
ofce::install_assistant_skills(to = "project")
# pour Claude Code, dans le projet :
ofce::install_assistant_skills(to = "claude")
# pour tous les assistants (Posit Assistant, Claude Code, Vibe, Codex,
# Antigravity) :
ofce::install_assistant_skills(to = "all")
} # }
```
