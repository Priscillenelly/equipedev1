# Règles de gestion - Portail ITSM SLD

Une règle de gestion est une contrainte du métier, vraie quelle que soit l'interface, et vérifiable.
Chaque règle est citée dans au moins une fiche de cas (UC01, UC02).
La mention **[HYPOTHÈSE]** signale un choix de l'équipe, pris parce que le dossier se contredit ou ne donne pas de chiffre.

## Règles

| Id | Règle | Source |
|---|---|---|
| RG-01 | Tout accès au portail exige une authentification avec le compte de l'annuaire d'entreprise (Active Directory). | Pièce 1, contraintes |
| RG-02 | Chaque ticket est de type « Incident » ou « Demande de service » et appartient à une catégorie du catalogue de services. | Pièce 1 (périmètre), pièce 3 |
| RG-03 | La priorité d'un ticket est calculée par le portail à partir de l'impact et de l'urgence indiqués par le demandeur, selon la matrice ci-dessous. Le demandeur ne choisit jamais la priorité. **[HYPOTHÈSE]** | Pièce 2 (Adjoua, Traoré, Kouassi, Bamba) |
| RG-04 | Seul le responsable du support peut modifier la priorité calculée d'un ticket. **[HYPOTHÈSE]** | Pièce 2 (Adjoua : « la priorité, c'est nous qui la fixons ») |
| RG-05 | Une demande d'installation de logiciel payant doit être validée par le manager du demandeur, puis par le DSI. | Pièce 3, pièce 2 (Yao) |
| RG-06 | Une demande d'accès à une application métier (ERP, CRM) doit être validée par le manager du demandeur avant d'être transmise au technicien N2 applications. | Pièce 3, pièce 2 (Bamba) |
| RG-07 | La réinitialisation d'un mot de passe ne requiert aucune validation. | Pièce 3, pièce 2 (Kouassi) |
| RG-08 | Un ticket accepte au plus 3 pièces jointes, de 5 Mo chacune au maximum, au format image ; les vidéos sont refusées. **[HYPOTHÈSE sur les chiffres]** | Pièce 2 (Kouassi : captures d'écran, pas de vidéos de 200 Mo) |
| RG-09 | Tout refus d'une demande par un valideur (manager ou DSI) comporte un motif, communiqué au demandeur. | Pièce 2 (Bamba) |
| RG-10 | Si le manager n'a pas répondu à une demande dans un délai de 2 jours ouvrés, elle est transmise à son suppléant ; une demande n'est jamais approuvée automatiquement. **[HYPOTHÈSE]** | Pièce 2 (Bamba : souvent en déplacement) |
| RG-11 | À sa création, un ticket reçoit un numéro unique et le statut « Nouveau » ; le demandeur est notifié par la messagerie d'entreprise à chaque changement de statut. | Pièce 1 (objectif 5), pièce 1 (contraintes) |
| RG-12 | Un ticket non pris en charge dans le délai associé à sa priorité déclenche une alerte au responsable du support. Délais : P1 = 30 minutes, P2 = 2 heures, P3 = 1 jour ouvré, P4 = 2 jours ouvrés. **[HYPOTHÈSE sur les délais]** | Pièce 2 (Adjoua), pièce 1 (objectif 4) |

### Matrice de la priorité (RG-03)

| Impact \ Urgence | Normale | Haute |
|---|---|---|
| Individuel (un seul collaborateur) | P4 | P3 |
| Équipe ou service | P3 | P2 |
| Agence ou site entier | P2 | P1 |

## Contradictions du dossier et décisions

| Contradiction | Décision | Statut |
|---|---|---|
| **Qui fixe la priorité ?** Adjoua : le support. Bamba : les commerciaux disent si c'est urgent. Kouassi : bouton « Urgent ». Traoré : une agence bloquée passe avant un problème individuel. | Le demandeur indique l'impact et l'urgence, le portail calcule la priorité, le support peut la corriger (RG-03, RG-04). | **[HYPOTHÈSE]**, bon candidat à un jeton question |
| **Que faire si le manager est absent ?** Bamba valide tout, mais est souvent en déplacement. | Transmission au suppléant après 2 jours ouvrés, jamais d'approbation automatique (RG-10). | **[HYPOTHÈSE]**, bon candidat à un jeton question |
| **Mot de passe : validation du manager ?** Kouassi : non. Bamba : elle valide tout ce que demande son équipe. | Le catalogue (pièce 3, source officielle) tranche : aucune validation pour un mot de passe, validation manager pour l'accès aux applications métier (RG-06, RG-07). | Tranché par le dossier |
| **Fermeture d'un ticket.** Kouassi : on ferme dès que c'est réparé. Adjoua : confirmation de l'utilisateur, mais beaucoup ne répondent jamais. Traoré : on ferme alors que ça ne marche pas, il veut rouvrir. | Après réparation le ticket passe à « Résolu ». Le demandeur a 3 jours ouvrés pour confirmer ou refuser. Sans réponse, clôture automatique. Le demandeur peut rouvrir un ticket clos pendant 5 jours ouvrés. | **[HYPOTHÈSE]** (à modéliser à l'atelier 4) |
| **Réseau coupé dans une agence.** Traoré : on ne pourra pas ouvrir le portail. | Le technicien enregistre l'appel pour le collaborateur (cas « Enregistrer un ticket pour un collaborateur »). Hors UC01. | Tranché par le dossier |
| **Stagiaires et prestataires sans compte dans l'annuaire** (Yao). | Version 1 : un technicien enregistre leurs tickets pour eux. | **[HYPOTHÈSE]** |
| **Souhaits hors sujet** : chatbot IA, mode sombre (Bamba), congés (Yao), bouton rouge « Urgent » (Kouassi). | Hors périmètre de la version 1 ; le bouton rouge est un choix d'interface, pas une règle. | Tranché par le dossier |