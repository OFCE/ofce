# Français et anglais

Un document est en français par défaut. Une version anglaise (`lang: en` ; `french: false` dans
les projets qui l'utilisent, comme EcoGraph) n'est **pas une copie du français avec le YAML
changé** : tout ce que le lecteur voit doit passer en anglais.

## Ce qui change

| Élément | Français | Anglais |
|---|---|---|
| Séparateur décimal | virgule : `3,8` | point : `3.8` |
| Milliers | espace (insécable) : `1 250` | virgule : `1,250` |
| Pourcentage | espace avant : `3,8 %` | collé : `3.8%` |
| Signe moins | `−` (U+2212) | `−` (U+2212) |
| Dates | `12 mai 2026`, `T3 2026` | `12 May 2026`, `Q3 2026` |
| Monnaie | `12 Md€`, `5 Md$` | `€12bn`, `$5bn` |
| Guillemets | « … » | “…” |
| Intitulés de caption | Lecture, Note, Source | Reading, Note, Source (automatique si `ofce.caption.lang = "en"`) |
| Mots-clés | colonne `FR` de `ofce::keywords` | colonne `EN` |

## Dans le code

- **`fmt_val()`, `fmt_pct()`, `ofce_fmt_decimal()`, `ofce_align_decimal()` forcent la virgule**
  (pas de paramètre de langue à ce jour) : ne pas les utiliser dans une version anglaise.
  À la place :

  ```r
  en <- identical(rmarkdown::metadata$lang, "en")
  dec <- if (en) "." else ","
  big <- if (en) "," else " "
  num <- function(x, d = 1) formatC(x, format = "f", digits = d, big.mark = big, decimal.mark = dec)
  pct_suffix <- if (en) "%" else " %"

  scale_y_continuous(labels = scales::label_number(decimal.mark = dec, big.mark = big,
                                                   suffix = pct_suffix))
  ## gt : fmt_number(dec_mark = dec, sep_mark = big)
  ```

- Repérer **toutes** les chaînes visibles : `labs()`, `annotate()`, `geom_text()` / étiquettes
  calculées, colonnes `tooltip`, `ofce_caption()` (lecture, note, source), `licence_auteur()`
  (« Réalisé par » → « By »), libellés de facteurs et de légende (`scale_*(labels = )`), noms de
  pays (`scale_color_pays(lang = "en")`), mois et trimestres (`format()`/`stamp()` après
  `Sys.setlocale("LC_TIME", "en_US.UTF-8")`).
- `decimal.mark = ","` codé en dur dans un `label_number()` est l'erreur la plus fréquente : la
  chercher (`grep`).
- Le texte d'analyse, la description, le titre et le texte alternatif (`fig-alt`) se traduisent
  aussi. Si la traduction n'est pas fournie par l'auteur, le signaler plutôt que livrer du
  français sous `lang: en` ; une traduction proposée par l'assistant doit être relue par l'auteur.
