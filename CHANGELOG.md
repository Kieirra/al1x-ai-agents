# Changelog

## 2026-12-15 · Gustave, le bug hunter

- Nouvel agent Gustave (`/debug`) : il reproduit le bug avec la boucle la moins chère (test, script, puis navigateur ou app Tauri), prouve la cause (bisect pour les régressions), écrit un test de régression, puis fait corriger par Monoco.
- Monoco délègue à Gustave quand on lui décrit un symptôme sans cause identifiée.
- Aline pose ses questions par tours (jusqu'à 4 à la fois) et ne demande plus ce que le code peut lui apprendre. Les estimations passent en tailles de t-shirt (XS à XL).
- Verso et Esquie notent le risque en faible, moyen ou élevé au lieu de pourcentages. Verso n'invente plus de point positif obligatoire.

## 2026-12-15 · Vérification des prémisses

- Monoco, Alicia, Aline, Renoir et Sirene vérifient dans le code les affirmations factuelles de ta demande avant d'agir dessus, et te signalent en une ligne (avec `fichier:ligne`) celles qui sont fausses. Rien ne s'affiche si tout est juste.

## 2026-12-10 · Questions interactives et suivi des sous-agents

- Nouvelle ressource `orchestration.md`, lue par Aline, Alicia, Esquie, Clea, Verso et Sirene : délégation en arrière-plan, liste de tâches native, ligne de statut `⏳` pendant qu'un sous-agent travaille.
- Les choix fermés (menus, QCM d'Aline, lots de findings, récaps, choix de son) passent par les questions interactives (`AskUserQuestion` / `request_user_input`), avec repli en texte.
- Renoir saute son menu quand la demande est déjà explicite, menu réduit à 4 options.

## 2026-12-04 · dev-godot : vraie validation de compilation

- Sciel ne lance plus `--check-only`, qui ne vérifiait rien : il charge chaque script du projet (autoloads et `class_name` compris) via la nouvelle ressource `godot/godot-check-scripts.gd`, ou utilise la commande de compilation documentée dans le projet.
- Le rapport affiche `Compilation ✅/❌ (N scripts)`.

## 2026-11-23 · team : autonomie complète et rapport final

- `/team` ne relance plus Aline si l'US est déjà prête (rédigée dans la session ou présente pour la branche) : il passe directement au dev.
- Après une discussion avec Aline ou Renoir dans la session, `/team` reprend tes décisions sans les reposer ni les remettre en cause.
- Plus aucune question pendant le pipeline : Esquie applique seul ses refactorings recommandés ⭐ (Phase 2).
- `/team` reste sur la branche courante, sans `git checkout`.
- Rapport final au format de `/dev` : ce qui a été fait, étapes pour tester, contrôles et verdict de la review.

## 2026-11-20 · team : délégation sur deux niveaux

- `/team` exécute les workflows d'Aline, Alicia, Esquie, Clea et Verso dans le thread principal : leurs propres sous-agents (`dev-react`, analyses et reviews parallèles, Monoco) sont de nouveau lancés, comme avec `/dev` ou `/reviewer`.
- Esquie peut désormais lancer l'auto-fix et te poser ses questions de Phase 2 pendant le pipeline.

## 2026-11-13 · audio : nouvel agent Sirene

- Nouveau `/audio` (Sirene) : trouve, prépare et intègre les effets sonores et la musique d'un projet (Godot en priorité), et tient les crédits à jour.
- Réponses courtes par défaut, propositions argumentées (2 à 3 directions) quand tu demandes un brainstorm.
- Licences sans crédit en priorité, CC BY en secours, tout le reste refusé.
- Téléchargement automatique depuis OpenGameArt (packs Kenney compris) ; liens de recherche Pixabay pré-remplis, à déposer dans `~/sfx-inbox/`.
- Outil `sfx.py` (Python + ffmpeg) : mesures, images forme d'onde et spectrogramme, coupe, fondus, normalisation par catégorie, réencodage sans métadonnées.
- Bibliothèque de sons locale demandée une seule fois, puis mémorisée dans ton CLAUDE.md/AGENTS.md global.
- `/workflow` cite Sirene parmi les agents appelables à tout moment.

## 2026-11-10 · dev : rapport centré sur le test

- Rapport de `dev` : la section « Vérifié » devient « À tester », le happy flow en étapes numérotées (action → résultat attendu). Les tests exécutés tiennent en une ligne « Contrôles ».
- « Fait » sans sous-puces ni détails de process (reprise de session, corrections de l'US) ; « En bref » ne résume plus que ce qui a été fait.

## 2026-11-09 · commit unique par défaut, /commit-mine, plugin Claude Code

- `/commit` commite tout en un seul commit, sauf si tu demandes explicitement un découpage.
- Nouveau `/commit-mine` : commite seulement les fichiers modifiés par l'agent en cours (en entier) et signale ceux qui contiennent peut-être les changements d'un autre agent.
- `/commit` et `/commit-mine` ne suppriment ni ne restaurent jamais un fichier : les changements des autres agents restent intacts.
- Installation Claude Code par plugin, sans script : `/plugin marketplace add Kieirra/al1x-ai-agents` puis `/plugin install al@al1x-ai-agents`. Les commandes deviennent `/al:dev`, `/al:commit`, etc.

## 2026-11-02 · dev : rapport court, réutilisation, SRP, mode rapide

- `dev` livre toujours d'un trait : mode étape par étape supprimé, `architecte` ne pose plus la question.
- Rapport de `dev` en checklist d'une demi-page max (Fait, Vérifié), terminé par un « En bref » : ce qui a été fait + happy flow (attesté ou à tester).
- Les sous-agents d'implémentation (React, Tauri, Godot, NestJS) réutilisent un composant existant avant d'en créer un, quitte à l'adapter légèrement s'il colle presque (sans flag argument).
- Règle SRP dans ces mêmes sous-agents et dans `react-guidelines.md` (donc aussi vérifiée par `reviewer` et `refactor` en React) : pas de flag argument, un organisme délègue au lieu d'implémenter le détail.
- Mode rapide (désactivé par défaut) : écrire « rapide » ou « sans tests » pour que `dev` code sans lancer les tests. Un projet aux tests longs peut l'activer en permanence via `dev : mode rapide par défaut` dans son CLAUDE.md/AGENTS.md.
- `/update-agents` affiche les nouveautés de la dernière version.
