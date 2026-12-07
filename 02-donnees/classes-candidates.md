# Classes candidates

## 1. Classer chaque nom : classe, attribut ou rejeté

  -----------------------------------------------------------------------
  Nom                     Classe / Attribut /     Justification
                          Rejeté                  
  ----------------------- ----------------------- -----------------------
  Collaborateur           Classe                  C'est la personne qui
                                                  déclare un incident ou
                                                  demande un accès.

  Manager                 Classe                  Il peut déclarer un
                                                  incident et valider les
                                                  demandes de service.

  Technicien              Classe                  Il prend en charge et
                                                  traite les tickets.

  Ticket                  Classe                  Il représente un
                                                  incident ou une demande
                                                  de service (RG-02).

  Incident                Classe                  Il représente un
                                                  problème rencontré par
                                                  un collaborateur.

  DemandeService          Classe                  Elle représente une
                                                  demande d'accès à un
                                                  logiciel ou à un
                                                  service.

  Logiciel                Classe                  Il représente le
                                                  logiciel auquel le
                                                  collaborateur souhaite
                                                  accéder.

  Service                 Classe                  Il représente un
                                                  service proposé dans le
                                                  catalogue.

  CatalogueService        Classe                  Il regroupe les
                                                  différents services
                                                  disponibles.

  Validation              Classe                  Elle permet de gérer
                                                  les décisions du
                                                  manager ou du DSI.

  PièceJointe             Classe                  Elle permet de
                                                  conserver les fichiers
                                                  associés à un ticket.

  Notification            Classe                  Elle permet de gérer
                                                  les notifications
                                                  envoyées au
                                                  collaborateur.

  Numéro                  Attribut                Il permet d'identifier
                                                  chaque ticket de
                                                  manière unique (RG-11).

  Statut                  Attribut                Il indique l'état du
                                                  ticket (Nouveau,
                                                  Résolu, etc.).

  Description             Attribut                Elle permet de décrire
                                                  le problème rencontré.

  Catégorie               Attribut                Elle indique la
                                                  catégorie du service
                                                  concerné.

  Impact                  Attribut                Il permet d'évaluer les
                                                  conséquences de
                                                  l'incident.

  Urgence                 Attribut                Elle permet de
                                                  déterminer le niveau
                                                  d'urgence.

  Priorité                Attribut                Elle est calculée à
                                                  partir de l'impact et
                                                  de l'urgence (RG-03).

  Motif                   Attribut                Il permet de justifier
                                                  le refus d'une demande
                                                  (RG-09).

  Justification           Attribut                Elle explique pourquoi
                                                  le collaborateur
                                                  demande un accès.

  TailleFichier           Attribut                Elle permet de vérifier
                                                  la limite de 5 Mo
                                                  (RG-08).

  DateCréation            Attribut                Elle permet de
                                                  connaître la date de
                                                  création du ticket.

  AnnuaireEntreprise      Rejeté                  C'est un système
                                                  externe utilisé pour
                                                  l'authentification.

  MessagerieEntreprise    Rejeté                  C'est un système
                                                  externe utilisé pour
                                                  envoyer les
                                                  notifications.

  Portail                 Rejeté                  C'est l'interface
                                                  utilisée pour accéder
                                                  au système.

  ERP                     Rejeté                  C'est un exemple de
                                                  logiciel métier.

  CRM                     Rejeté                  C'est également un
                                                  exemple de logiciel
                                                  métier.

  Connexion               Rejeté                  C'est un élément
                                                  technique et non une
                                                  donnée métier.

  JourOuvré               Rejeté                  Il représente une unité
                                                  de calcul du délai.

  Compte                  Rejeté                  Il est géré par
                                                  l'annuaire d'entreprise
                                                  dans le périmètre
                                                  décrit.
  -----------------------------------------------------------------------

## 2. Rattacher chaque verbe à une classe comme opération

  Verbe          Classe concernée   Opération
  -------------- ------------------ -------------------------------
  Déclarer       Ticket             `declarerIncident()`
  Authentifier   Collaborateur      `authentifier()`
  Indiquer       Ticket             `renseignerImpactUrgence()`
  Décrire        Ticket             `decrireProbleme()`
  Vérifier       Ticket             `verifierInformations()`
  Calculer       Ticket             `calculerPriorite()`
  Modifier       Ticket             `modifierPriorite()`
  Enregistrer    Ticket             `enregistrer()`
  Joindre        PièceJointe        `ajouterPieceJointe()`
  Refuser        PièceJointe        `verifierConformite()`
  Notifier       Notification       `envoyerNotification()`
  Déclencher     Ticket             `declencherAlerte()`
  Demander       DemandeService     `demanderAcces()`
  Choisir        DemandeService     `choisirService()`
  Justifier      DemandeService     `justifierBesoin()`
  Déterminer     DemandeService     `determinerValidations()`
  Identifier     Collaborateur      `identifierManager()`
  Valider        Validation         `valider()`
  Refuser        Validation         `refuser(motif)`
  Transmettre    DemandeService     `transmettreAuTechnicien()`
  Traiter        Technicien         `traiterTicket()`
  Remplacer      Validation         `transmettreAuSuppleant()`
  Changer        Ticket             `changerStatut()`
  Alerter        Ticket             `alerterResponsableSupport()`

## 3. Ajouter la classe exigée par l'audit du DSI et faire le commit

### JournalAudit

**Attributs** - `idAudit` - `dateAction` - `actionEffectuee` -
`utilisateur` - `elementConcerne`

**Opérations** - `EnregistrerAction()` - `consulterHistorique()`
