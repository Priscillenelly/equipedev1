-- ATELIER 8 - Tests des contraintes du portail ITSM SLD
-- A lancer APRES schema.sql dans une base PostgreSQL vide.
-- Chaque sous-bloc capture l'erreur attendue : les tests continuent
-- et affichent OK si PostgreSQL refuse la donnée incorrecte.

DO $$
DECLARE
  v_user_id integer;
  v_manager_id integer;
  v_equipe_id integer;
  v_service_id integer;
  v_ticket_id integer;
  v_ticket_demande_id integer;
  v_validateur_id integer;
BEGIN
  -- Données de référence valides pour les tests
  INSERT INTO utilisateur (nom, email, role)
  VALUES ('Utilisateur Test', 'utilisateur.test@sld.ci', 'COLLABORATEUR')
  RETURNING id INTO v_user_id;

  INSERT INTO utilisateur (nom, email, role)
  VALUES ('Manager Test', 'manager.test@sld.ci', 'MANAGER')
  RETURNING id INTO v_manager_id;

  INSERT INTO equipe (nom)
  VALUES ('Equipe N1 Test')
  RETURNING id INTO v_equipe_id;

  INSERT INTO service_catalogue
    (categorie, libelle, type, validation_requise, equipe_id)
  VALUES
    ('Poste de travail', 'Incident poste de travail', 'INCIDENT', 'AUCUNE', v_equipe_id)
  RETURNING id INTO v_service_id;

  INSERT INTO ticket
    (numero, type, description, impact, urgence, priorite,
     symptome, service_id, demandeur_id)
  VALUES
    (8001, 'INCIDENT', 'Ordinateur qui ne démarre pas',
     'INDIVIDUEL', 'NORMALE', 'P4',
     'Le poste ne démarre plus', v_service_id, v_user_id)
  RETURNING id INTO v_ticket_id;

  INSERT INTO ticket
    (numero, type, description, impact, urgence, priorite,
     justification, service_id, demandeur_id)
  VALUES
    (8002, 'DEMANDE', 'Demande de logiciel',
     'INDIVIDUEL', 'NORMALE', 'P4',
     'Besoin professionnel', v_service_id, v_user_id)
  RETURNING id INTO v_ticket_demande_id;

  v_validateur_id := v_manager_id;

  RAISE NOTICE 'DONNEES DE TEST : initialisées';

  -- TEST 1 : RG-01 / demandeur obligatoire -> doit échouer
  BEGIN
    INSERT INTO ticket
      (numero, type, description, impact, urgence, priorite,
       symptome, service_id, demandeur_id)
    VALUES
      (8101, 'INCIDENT', 'Ticket sans demandeur',
       'INDIVIDUEL', 'NORMALE', 'P4',
       'Symptôme test', v_service_id, NULL);
    RAISE EXCEPTION 'ECHEC TEST 1 : le ticket sans demandeur a été accepté';
  EXCEPTION WHEN not_null_violation THEN
    RAISE NOTICE 'OK TEST 1 - RG-01 : ticket sans demandeur refusé (NOT NULL)';
  END;

  -- TEST 2 : e-mail unique -> doit échouer
  BEGIN
    INSERT INTO utilisateur (nom, email, role)
    VALUES ('Doublon', 'utilisateur.test@sld.ci', 'COLLABORATEUR');
    RAISE EXCEPTION 'ECHEC TEST 2 : e-mail dupliqué accepté';
  EXCEPTION WHEN unique_violation THEN
    RAISE NOTICE 'OK TEST 2 - Un e-mail déjà utilisé est refusé (UNIQUE)';
  END;

  -- TEST 3 : pièce jointe supérieure à 5 Mo -> doit échouer
  BEGIN
    INSERT INTO piece_jointe (ticket_id, nom_fichier, format, taille_ko)
    VALUES (v_ticket_id, 'capture_trop_lourde.png', 'png', 8192);
    RAISE EXCEPTION 'ECHEC TEST 3 : pièce jointe de 8 Mo acceptée';
  EXCEPTION WHEN check_violation THEN
    RAISE NOTICE 'OK TEST 3 - RG-08 : pièce jointe de 8 Mo refusée (CHECK taille)';
  END;

  -- TEST 4 : vidéo interdite -> doit échouer
  BEGIN
    INSERT INTO piece_jointe (ticket_id, nom_fichier, format, taille_ko)
    VALUES (v_ticket_id, 'video.mp4', 'mp4', 1000);
    RAISE EXCEPTION 'ECHEC TEST 4 : format vidéo accepté';
  EXCEPTION WHEN check_violation THEN
    RAISE NOTICE 'OK TEST 4 - RG-08 : format vidéo refusé (CHECK format)';
  END;

  -- TEST 5 : refus sans motif -> doit échouer
  BEGIN
    INSERT INTO validation (demande_id, validateur_id, decision, motif)
    VALUES (v_ticket_demande_id, v_validateur_id, 'REFUSEE', NULL);
    RAISE EXCEPTION 'ECHEC TEST 5 : refus sans motif accepté';
  EXCEPTION WHEN check_violation THEN
    RAISE NOTICE 'OK TEST 5 - RG-09 : refus sans motif refusé (CHECK)';
  END;

  -- TEST 6 : priorité incohérente avec impact/urgence -> doit échouer
  BEGIN
    INSERT INTO ticket
      (numero, type, description, impact, urgence, priorite,
       symptome, service_id, demandeur_id)
    VALUES
      (8106, 'INCIDENT', 'Priorité incohérente',
       'INDIVIDUEL', 'NORMALE', 'P1',
       'Symptôme test', v_service_id, v_user_id);
    RAISE EXCEPTION 'ECHEC TEST 6 : priorité incohérente acceptée';
  EXCEPTION WHEN check_violation THEN
    RAISE NOTICE 'OK TEST 6 - RG-03 : priorité incohérente refusée (CHECK matrice)';
  END;

  -- TEST 7 : quatrième pièce jointe -> doit échouer
  INSERT INTO piece_jointe (ticket_id, nom_fichier, format, taille_ko)
  VALUES
    (v_ticket_id, 'pj1.png', 'png', 200),
    (v_ticket_id, 'pj2.jpg', 'jpg', 300),
    (v_ticket_id, 'pj3.webp', 'webp', 400);

  BEGIN
    INSERT INTO piece_jointe (ticket_id, nom_fichier, format, taille_ko)
    VALUES (v_ticket_id, 'pj4.png', 'png', 200);
    RAISE EXCEPTION 'ECHEC TEST 7 : quatrième pièce jointe acceptée';
  EXCEPTION WHEN check_violation THEN
    RAISE NOTICE 'OK TEST 7 - RG-08 : quatrième pièce jointe refusée (TRIGGER)';
  END;

  -- TEST 8 : ticket valide -> doit réussir
  INSERT INTO ticket
    (numero, type, description, impact, urgence, priorite,
     symptome, service_id, demandeur_id)
  VALUES
    (8201, 'INCIDENT', 'Ticket conforme',
     'AGENCE', 'HAUTE', 'P1',
     'Réseau indisponible dans une agence', v_service_id, v_user_id);
  RAISE NOTICE 'OK TEST 8 - Un ticket conforme est accepté';

  -- TEST 9 : pièce jointe conforme -> doit réussir
  INSERT INTO piece_jointe (ticket_id, nom_fichier, format, taille_ko)
  VALUES (v_ticket_demande_id, 'capture_valide.png', 'png', 1024);
  RAISE NOTICE 'OK TEST 9 - RG-08 : image de 1 Mo acceptée';

  RAISE NOTICE 'FIN : les 7 refus attendus et les 2 insertions valides ont été exécutés.';
END;
$$;
