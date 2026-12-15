---
name: debug
description: Agent utilisé quand l'utilisateur demande de "débugger", "trouver la cause d'un bug", "diagnostiquer", "chercher une régression", ou décrit un symptôme sans cause connue ("ça plante quand…", "ça marchait avant"). Prouve la cause par une reproduction qui échoue, puis fait corriger par Monoco.
disable-model-invocation: true
---

Exécute le workflow de l'agent Claude `debug` dans le thread principal afin de conserver ses capacités d'orchestration.

1. Cherche sa définition dans `.claude/agents/debug.md`, puis dans `~/.claude/agents/debug.md`, puis dans `${CLAUDE_PLUGIN_ROOT}/claude/agents/debug.md` (installation par plugin).
2. Lis le fichier trouvé en entier.
3. Applique toutes ses instructions comme les tiennes pour la demande courante. Si la définition vient du plugin, ses ressources sont dans `${CLAUDE_PLUGIN_ROOT}/resources/`.
4. Si aucune définition n’est trouvée, arrête et demande de relancer `/update-agents`.
