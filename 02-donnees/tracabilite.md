# Atelier 8 - Matrice de traçabilité des contraintes

Projet : Portail ITSM SLD  
Base : PostgreSQL  
Sources : règles de gestion de `regles-de-gestion.md`, fiches UC01 et UC02, modèle relationnel de l'atelier 7.

| Règle | Énoncé | Table / colonne | Contrainte SQL ou mécanisme | Test |
|---|---|---|---|---|
| RG-01 | Tout ticket possède un demandeur identifié. | `ticket.demandeur_id` | `NOT NULL` + clé étrangère `fk_ticket_demandeur` avec `ON DELETE RESTRICT` | Test 1 : ticket sans demandeur refusé |
| RG-02 | Un ticket est un incident ou une demande avec les champs correspondants. | `ticket.type`, `symptome`, `justification` | `CHECK ck_ticket_type_details` | À compléter si l'équipe ajoute un test dédié |
| RG-03 | La priorité est calculée à partir de l'impact et de l'urgence selon la matrice de l'équipe. | `ticket.impact`, `urgence`, `priorite` | `CHECK ck_ticket_priorite_matrice` | Test 6 : priorité incohérente refusée |
| RG-04 | Seul le responsable du support peut modifier la priorité calculée. | Opération métier sur `ticket` | Contrôle applicatif / autorisations ; pas garanti par un simple `CHECK` de ligne | À garantir dans l'application |
| RG-05 | Un logiciel payant nécessite le manager puis le DSI. | `service_catalogue.validation_requise`, `validation` | Valeur enum + validations liées à la demande ; l'ordre séquentiel est contrôlé par l'application | À garantir dans l'application |
| RG-06 | Un accès à une application métier nécessite le manager. | `service_catalogue.validation_requise`, `validation` | Valeur enum + clé étrangère `fk_validation_validateur` | À garantir dans l'application |
| RG-07 | Une réinitialisation de mot de passe ne nécessite aucune validation. | `service_catalogue.validation_requise` | Enum `validation_requise` avec valeur `AUCUNE` | À garantir par la sélection du service |
| RG-08 | Au plus 3 pièces jointes image de 5 Mo maximum par ticket. | `piece_jointe.format`, `taille_ko`, `ticket_id` | `CHECK ck_piece_jointe_format_image`, `CHECK ck_piece_jointe_taille`, trigger `trg_max_trois_pieces_jointes`; FK `fk_piece_jointe_ticket` avec `ON DELETE CASCADE` | Tests 3, 4 et 7 : taille, format et nombre refusés ; test 9 : image conforme acceptée |
| RG-09 | Tout refus comporte un motif. | `validation.decision`, `motif` | `CHECK ck_validation_motif_refus` | Test 5 : refus sans motif refusé |
| RG-10 | Après 2 jours ouvrés sans réponse du manager, transmission au suppléant ; pas d'approbation automatique. | `utilisateur.manager_id`, `suppleant_id` | Clés étrangères ; délai et transmission contrôlés par l'application | À garantir dans l'application |
| RG-11 | Numéro unique et statut initial Nouveau. | `ticket.numero`, `statut` | `UNIQUE uq_ticket_numero` + `DEFAULT 'NOUVEAU'` | Test 8 vérifie une insertion valide ; unicité du numéro à tester si nécessaire |
| RG-12 | Alerte si le ticket dépasse le délai de prise en charge. | `ticket.priorite`, dates de suivi | Traitement temporel par l'application ou un traitement planifié | À garantir hors contrainte de colonne |
| Audit DSI | Conserver qui a changé le statut, quand et de quel statut à quel statut. | `historique_statut` | `ticket_id NOT NULL` + FK `fk_historique_ticket` avec `ON DELETE CASCADE`; `auteur_id NOT NULL` + FK vers `utilisateur` | À vérifier avec un test d'insertion d'historique |

## Résultats des tests

- Test 1 : refus attendu (demandeur obligatoire).
- Test 2 : refus attendu (e-mail unique).
- Test 3 : refus attendu (taille supérieure à 5 Mo).
- Test 4 : refus attendu (format vidéo).
- Test 5 : refus attendu (refus sans motif).
- Test 6 : refus attendu (priorité non conforme à la matrice).
- Test 7 : refus attendu (quatrième pièce jointe).
- Test 8 : insertion valide attendue.
- Test 9 : pièce jointe valide attendue.

**Important :** exécuter `schema.sql` avant `tests-contraintes.sql`. Les résultats doivent être vérifiés sur PostgreSQL ; ne pas déclarer un test réussi avant d'avoir observé le message correspondant.
