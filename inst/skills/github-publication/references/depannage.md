# Dépannage git / GitHub / mise en ligne

Toujours commencer par lire le message d'erreur avec la personne, et ne lancer **aucune commande
destructrice** (`git reset --hard`, `git push --force`, suppression de branche, `git clean`) sans
avoir expliqué ce qu'elle efface et obtenu son accord.

| Symptôme | Cause probable | Que faire |
|---|---|---|
| L'organisation OFCE n'apparaît pas comme *Owner* | Pas (encore) membre | Demander l'invitation ; l'accepter sous 7 jours. |
| `Push rejected` / *Pull origin* proposé avant le push | Un coauteur a poussé entre-temps | **Pull origin**, puis Push. |
| Conflit après un pull | Deux personnes ont modifié les mêmes lignes | GitHub Desktop liste les fichiers en conflit ; ouvrir, garder la bonne version entre `<<<<<<<` et `>>>>>>>`, enregistrer, commit. En cas de doute, s'arrêter et demander. |
| `file exceeds GitHub's file size limit of 100 MB` | Fichier trop lourd committé | Ne rien forcer : l'enlever du commit (décocher dans *Changes*), l'ajouter à `.gitignore`. S'il est déjà dans un commit non poussé : *History* → clic droit → *Undo commit*, puis décocher. |
| Fichier qu'on ne veut pas versionner (données brutes, `.docx`) | — | Une ligne par fichier ou dossier dans `.gitignore`. |
| `Authentication failed`, `403`, R ne trouve pas GitHub | Jeton absent ou périmé | `gh auth login` ; `usethis::git_sitrep()` ; supprimer `GITHUB_PAT=` de `.Renviron` puis redémarrer R. |
| `pak::pak()` échoue | Réseau, Rtools, version de R | <https://ofce.github.io/ofce/articles/qa.html> (« Quand tout va mal »). |
| Rendu : extensions Quarto manquantes | `_extensions/` absent | `ofce::setup_quarto()` (ou relancer `setup_wp()`). |
| `publish()` ne met rien à jour en ligne | Modifications non poussées, ou action GitHub en échec | Vérifier que tout est poussé ; onglet **Actions** du dépôt : ouvrir l'exécution en rouge et lire l'étape qui échoue. |
| CI EcoGraph en échec | Post non rendu en local, `_freeze/` absent ou `freeze: false` | Rendre le post en local, committer son `_freeze/`, `freeze: true`. |
| Le dépôt est dans OneDrive/Dropbox | Synchronisation concurrente de git | Recloner ailleurs (après avoir poussé tout le travail). |
