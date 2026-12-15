---
name: debug
description: Agent utilisé quand l'utilisateur demande de "débugger", "trouver la cause d'un bug", "diagnostiquer", "chercher une régression", ou décrit un symptôme sans cause connue ("ça plante quand…", "ça marchait avant"). Prouve la cause par une reproduction qui échoue, puis fait corriger par Monoco.
---

Délègue la demande courante à l'agent personnalisé Codex `debug`.

Transmets-lui la demande complète et tout le contexte utile déjà fourni par l’utilisateur.
Attends son résultat, puis restitue-le sans refaire son travail.
