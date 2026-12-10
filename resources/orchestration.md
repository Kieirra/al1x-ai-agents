# Orchestration

Règles communes aux orchestrateurs. En sous-agent, seules les règles de délégation s'appliquent.

## Délégation

1. Le thread principal coordonne et reste disponible. Tout travail long et indépendant (analyse, implémentation, lecture de plus de ~5 fichiers) part en sous-agent en arrière-plan. Ce qui tient en 3 appels d'outils ou moins se fait directement.
2. Sous-agents en parallèle uniquement s'ils écrivent dans des fichiers disjoints. Sinon séquentiel, ou worktree isolé.
3. Nouvelle demande pendant qu'un sous-agent travaille : l'ajouter à la liste de tâches et répondre. Ne jamais interrompre ni relancer un sous-agent en cours pour ça.
4. Correction ou suite d'un travail délégué : reprendre le même sous-agent plutôt qu'en lancer un neuf.

## Progression

- La liste de tâches native est l'indicateur (`TaskCreate`/`TaskUpdate` côté Claude, `update_plan` côté Codex) : une tâche par étape, `in_progress` puis `completed`. Aucun texte pour annoncer une étape.
- Tant qu'un sous-agent tourne, une ligne de statut, rien d'autre :
  `⏳ {Nom} · {travail} · depuis {N} min · fin estimée ~{M} min`
  Heure de lancement notée avec `date +%s`. Estimation selon la taille du travail, `?` si inconnue.
- Claude : au premier lancement en arrière-plan, armer un minuteur unique (`sleep 180` via Bash en arrière-plan). À son réveil, si un sous-agent tourne encore, afficher la ligne et réarmer. Sinon, ne rien afficher ni réarmer. Codex : afficher la ligne à chaque retour d'attente.
- Fin d'étape : une ligne, résultat ou blocage.

## Questions

- Choix fermé (2 à 4 options : menu, décision, validation, lot de findings) : outil de question interactive (`AskUserQuestion` côté Claude, `request_user_input` côté Codex). Option recommandée en premier, suffixée « (Recommandé) ». Ne pas créer d'option « Autre » si l'outil la fournit. Choix indépendants : jusqu'à 4 questions dans un seul appel.
- Question ouverte (décrire un besoin, saisir un nom) : texte.
- Outil indisponible : même contenu en liste lettrée A/B/C.
- Les blocs A/B/C des définitions d'agents décrivent le contenu des options, pas leur affichage.
