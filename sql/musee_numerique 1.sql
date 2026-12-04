-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : ven. 04 déc. 2026 à 04:59
-- Version du serveur : 8.4.7
-- Version de PHP : 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `musee_numerique`
--

-- --------------------------------------------------------

--
-- Structure de la table `annee`
--

DROP TABLE IF EXISTS `annee`;
CREATE TABLE IF NOT EXISTS `annee` (
  `id_annee` int NOT NULL AUTO_INCREMENT,
  `annee` smallint NOT NULL,
  `etage` tinyint NOT NULL,
  `id_couleur` int NOT NULL,
  PRIMARY KEY (`id_annee`),
  UNIQUE KEY `annee` (`annee`),
  UNIQUE KEY `etage` (`etage`),
  KEY `fk_annee_couleur` (`id_couleur`)
) ;

--
-- Déchargement des données de la table `annee`
--

INSERT INTO `annee` (`id_annee`, `annee`, `etage`, `id_couleur`) VALUES
(1, 2006, 1, 1),
(2, 2007, 2, 2),
(3, 2008, 3, 3),
(4, 2009, 4, 4),
(5, 2010, 5, 5),
(6, 2011, 6, 6),
(7, 2012, 7, 7),
(8, 2013, 8, 8),
(9, 2014, 9, 9),
(10, 2015, 10, 10),
(11, 2016, 11, 11),
(12, 2017, 12, 12),
(13, 2018, 13, 13),
(14, 2019, 14, 14),
(15, 2020, 15, 15),
(16, 2021, 16, 16),
(17, 2022, 17, 17),
(18, 2023, 18, 18),
(19, 2024, 19, 19),
(20, 2025, 20, 20),
(21, 2026, 21, 21),
(22, 2027, 22, 22),
(23, 2028, 23, 23),
(24, 2029, 24, 24),
(25, 2030, 25, 25),
(26, 2031, 26, 26),
(27, 2032, 27, 27),
(28, 2033, 28, 28),
(29, 2034, 29, 29),
(30, 2035, 30, 30),
(31, 2036, 31, 31),
(32, 2037, 32, 32),
(33, 2038, 33, 33),
(34, 2039, 34, 34),
(35, 2040, 35, 35),
(36, 2041, 36, 36),
(37, 2042, 37, 37),
(38, 2043, 38, 38),
(39, 2044, 39, 39),
(40, 2045, 40, 40),
(41, 2046, 41, 41);

-- --------------------------------------------------------

--
-- Structure de la table `avancee`
--

DROP TABLE IF EXISTS `avancee`;
CREATE TABLE IF NOT EXISTS `avancee` (
  `id_avancee` int NOT NULL AUTO_INCREMENT,
  `titre` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_alt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_creation` date DEFAULT NULL,
  `source_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_section` int NOT NULL,
  PRIMARY KEY (`id_avancee`),
  KEY `fk_avancee_section` (`id_section`)
) ENGINE=InnoDB AUTO_INCREMENT=128 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `avancee`
--

INSERT INTO `avancee` (`id_avancee`, `titre`, `description`, `image_url`, `image_alt`, `date_creation`, `source_url`, `id_section`) VALUES
(5, 'Le premier vaccin contre les papillomavirus', 'Un vaccin pour prévenir le cancer du col de l\'utérus.', 'img/2006/le-premier-vaccin-contre-les-papillomavirus.jpg', 'Le premier vaccin contre les papillomavirus', NULL, NULL, 1),
(6, '« Une vérité qui dérange »', 'Un documentaire fait connaître le réchauffement au grand public.', 'img/2006/une-verite-qui-derange.jpg', '« Une vérité qui dérange »', NULL, NULL, 2),
(7, 'Le microcrédit reçoit le prix Nobel de la paix', 'Muhammad Yunus et la Grameen Bank sont récompensés.', 'img/2006/le-microcredit-recoit-le-prix-nobel-de-la-paix.jpg', 'Le microcrédit reçoit le prix Nobel de la paix', NULL, NULL, 3),
(8, 'L\'arrivée du smartphone à écran tactile', 'Internet tient désormais dans la poche.', 'img/2007/l-arrivee-du-smartphone-a-ecran-tactile.jpg', 'L\'arrivée du smartphone à écran tactile', NULL, NULL, 4),
(9, 'Le GIEC et Al Gore, prix Nobel de la paix', 'La science du climat récompensée.', 'img/2007/le-giec-et-al-gore-prix-nobel-de-la-paix.jpg', 'Le GIEC et Al Gore, prix Nobel de la paix', NULL, NULL, 5),
(10, 'La première Nuit de l\'Info', 'Des étudiants codent toute une nuit pour des projets utiles.', 'img/2007/la-premiere-nuit-de-l-info.jpg', 'La première Nuit de l\'Info', NULL, NULL, 6),
(11, 'Le LHC est mis en service au CERN', 'Le plus grand accélérateur de particules du monde.', 'img/2008/le-lhc-est-mis-en-service-au-cern.jpg', 'Le LHC est mis en service au CERN', NULL, NULL, 7),
(12, 'La réserve mondiale de semences du Svalbard', 'Une « arche de Noé » pour les plantes cultivées.', 'img/2008/la-reserve-mondiale-de-semences-du-svalbard.jpg', 'La réserve mondiale de semences du Svalbard', NULL, NULL, 8),
(13, 'Le Nobel pour la découverte du VIH', 'Françoise Barré-Sinoussi et Luc Montagnier récompensés.', 'img/2008/le-nobel-pour-la-decouverte-du-vih.jpg', 'Le Nobel pour la découverte du VIH', NULL, NULL, 9),
(14, 'Lancement du télescope spatial Kepler', 'À la recherche de planètes autour d\'autres étoiles.', 'img/2009/lancement-du-telescope-spatial-kepler.jpg', 'Lancement du télescope spatial Kepler', NULL, NULL, 10),
(15, 'Création de l\'IRENA', 'Une agence internationale pour les énergies renouvelables.', 'img/2009/creation-de-l-irena.jpg', 'Création de l\'IRENA', NULL, NULL, 11),
(16, 'Elinor Ostrom, Nobel d\'économie', 'La gestion des biens communs récompensée.', 'img/2009/elinor-ostrom-nobel-d-economie.jpg', 'Elinor Ostrom, Nobel d\'économie', NULL, NULL, 12),
(17, 'La première cellule à génome synthétique', 'Une bactérie pilotée par un ADN écrit par ordinateur.', 'img/2010/la-premiere-cellule-a-genome-synthetique.jpg', 'La première cellule à génome synthétique', NULL, NULL, 13),
(18, 'Le protocole de Nagoya', 'Partager équitablement les bienfaits de la nature.', 'img/2010/le-protocole-de-nagoya.jpg', 'Le protocole de Nagoya', NULL, NULL, 14),
(19, 'MenAfriVac, un vaccin conçu pour l\'Afrique', 'Contre la méningite A, à moins de 50 centimes la dose.', 'img/2010/menafrivac-un-vaccin-concu-pour-l-afrique.jpg', 'MenAfriVac, un vaccin conçu pour l\'Afrique', NULL, NULL, 15),
(20, 'Lancement du rover Curiosity', 'Un laboratoire roulant vers Mars.', 'img/2011/lancement-du-rover-curiosity.jpg', 'Lancement du rover Curiosity', NULL, NULL, 16),
(21, 'Gemasolar, le solaire qui brille la nuit', 'Une centrale solaire qui produit 24 h sur 24.', 'img/2011/gemasolar-le-solaire-qui-brille-la-nuit.jpg', 'Gemasolar, le solaire qui brille la nuit', NULL, NULL, 17),
(22, 'Le traitement du VIH comme prévention', 'L\'étude HPTN 052 change la lutte contre le sida.', 'img/2011/le-traitement-du-vih-comme-prevention.jpg', 'Le traitement du VIH comme prévention', NULL, NULL, 18),
(23, 'CRISPR, les ciseaux génétiques', 'Emmanuelle Charpentier et Jennifer Doudna publient leur méthode.', 'img/2012/crispr-les-ciseaux-genetiques.jpg', 'CRISPR, les ciseaux génétiques', NULL, NULL, 19),
(24, 'Création du parc national des Calanques', 'Le premier parc national périurbain d\'Europe.', 'img/2012/creation-du-parc-national-des-calanques.jpg', 'Création du parc national des Calanques', NULL, NULL, 20),
(25, 'La découverte du boson de Higgs', 'La pièce manquante du modèle standard.', 'img/2012/la-decouverte-du-boson-de-higgs.jpg', 'La découverte du boson de Higgs', NULL, NULL, 21),
(26, 'Le premier steak de viande cultivée', 'Une viande produite à partir de cellules.', 'img/2013/le-premier-steak-de-viande-cultivee.jpg', 'Le premier steak de viande cultivée', NULL, NULL, 22),
(27, 'La convention de Minamata sur le mercure', 'Protéger la santé contre un métal toxique.', 'img/2013/la-convention-de-minamata-sur-le-mercure.jpg', 'La convention de Minamata sur le mercure', NULL, NULL, 23),
(28, 'Voyager 1 dans l\'espace interstellaire', 'Premier objet humain à quitter l\'héliosphère.', 'img/2013/voyager-1-dans-l-espace-interstellaire.jpg', 'Voyager 1 dans l\'espace interstellaire', NULL, NULL, 24),
(29, 'Philae se pose sur une comète', 'Une première dans l\'histoire de l\'exploration.', 'img/2014/philae-se-pose-sur-une-comete.jpg', 'Philae se pose sur une comète', NULL, NULL, 25),
(30, 'La loi Labbé contre les pesticides', 'Zéro pesticide dans les espaces publics.', 'img/2014/la-loi-labbe-contre-les-pesticides.jpg', 'La loi Labbé contre les pesticides', NULL, NULL, 26),
(31, 'L\'Inde en orbite martienne dès le premier essai', 'La sonde Mangalyaan.', 'img/2014/l-inde-en-orbite-martienne-des-le-premier-essai.jpg', 'L\'Inde en orbite martienne dès le premier essai', NULL, NULL, 27),
(32, 'New Horizons survole Pluton', 'Le premier portrait détaillé de Pluton.', 'img/2015/new-horizons-survole-pluton.jpg', 'New Horizons survole Pluton', NULL, NULL, 28),
(33, 'L\'Accord de Paris est adopté', '195 pays s\'engagent pour le climat.', 'img/2015/l-accord-de-paris-est-adopte.jpg', 'L\'Accord de Paris est adopté', NULL, NULL, 29),
(34, 'Les 17 Objectifs de développement durable', 'Une feuille de route commune pour 2030.', 'img/2015/les-17-objectifs-de-developpement-durable.jpg', 'Les 17 Objectifs de développement durable', NULL, NULL, 30),
(35, 'Les ondes gravitationnelles détectées', 'LIGO capte la fusion de deux trous noirs.', 'img/2016/les-ondes-gravitationnelles-detectees.jpg', 'Les ondes gravitationnelles détectées', NULL, NULL, 31),
(36, 'L\'amendement de Kigali', 'Éliminer les gaz HFC des frigos et climatiseurs.', 'img/2016/l-amendement-de-kigali.jpg', 'L\'amendement de Kigali', NULL, NULL, 32),
(37, 'Solar Impulse boucle le tour du monde', 'Sans une goutte de carburant.', 'img/2016/solar-impulse-boucle-le-tour-du-monde.jpg', 'Solar Impulse boucle le tour du monde', NULL, NULL, 33),
(38, 'Une collision d\'étoiles vue et entendue', 'Première « astronomie multi-messagers ».', 'img/2017/une-collision-d-etoiles-vue-et-entendue.jpg', 'Une collision d\'étoiles vue et entendue', NULL, NULL, 34),
(39, 'La France renonce aux hydrocarbures', 'Fin programmée de l\'exploitation du pétrole et du gaz.', 'img/2017/la-france-renonce-aux-hydrocarbures.jpg', 'La France renonce aux hydrocarbures', NULL, NULL, 35),
(40, 'Le traité d\'interdiction des armes nucléaires', 'Adopté à l\'ONU ; l\'ICAN reçoit le Nobel.', 'img/2017/le-traite-d-interdiction-des-armes-nucleaires.jpg', 'Le traité d\'interdiction des armes nucléaires', NULL, NULL, 36),
(41, 'Lancement de Parker Solar Probe', 'La sonde qui « touche » le Soleil.', 'img/2018/lancement-de-parker-solar-probe.jpg', 'Lancement de Parker Solar Probe', NULL, NULL, 37),
(42, 'L\'accord d\'Escazú', 'Protéger les défenseurs de l\'environnement.', 'img/2018/l-accord-d-escazu.jpg', 'L\'accord d\'Escazú', NULL, NULL, 38),
(43, 'Denis Mukwege et Nadia Murad, Nobel de la paix', 'Contre les violences sexuelles dans les conflits.', 'img/2018/denis-mukwege-et-nadia-murad-nobel-de-la-paix.jpg', 'Denis Mukwege et Nadia Murad, Nobel de la paix', NULL, NULL, 39),
(44, 'La première image d\'un trou noir', 'Le télescope Event Horizon.', 'img/2019/la-premiere-image-d-un-trou-noir.jpg', 'La première image d\'un trou noir', NULL, NULL, 40),
(45, 'La Convention citoyenne pour le climat', '150 citoyens tirés au sort.', 'img/2019/la-convention-citoyenne-pour-le-climat.jpg', 'La Convention citoyenne pour le climat', NULL, NULL, 41),
(46, 'Chang\'e 4 sur la face cachée de la Lune', 'Une première mondiale.', 'img/2019/chang-e-4-sur-la-face-cachee-de-la-lune.jpg', 'Chang\'e 4 sur la face cachée de la Lune', NULL, NULL, 42),
(47, 'Les vaccins à ARN messager', 'Mis au point en moins d\'un an.', 'img/2020/les-vaccins-a-arn-messager.jpg', 'Les vaccins à ARN messager', NULL, NULL, 43),
(48, 'La loi anti-gaspillage', 'Vers une économie circulaire.', 'img/2020/la-loi-anti-gaspillage.jpg', 'La loi anti-gaspillage', NULL, NULL, 44),
(49, 'L\'Afrique libérée de la polio sauvage', 'Après des décennies de vaccination.', 'img/2020/l-afrique-liberee-de-la-polio-sauvage.jpg', 'L\'Afrique libérée de la polio sauvage', NULL, NULL, 45),
(50, 'Lancement du télescope James Webb', 'Le plus grand télescope spatial.', 'img/2021/lancement-du-telescope-james-webb.jpg', 'Lancement du télescope James Webb', NULL, NULL, 46),
(51, 'Le droit à un environnement sain', 'Reconnu par l\'ONU.', 'img/2021/le-droit-a-un-environnement-sain.jpg', 'Le droit à un environnement sain', NULL, NULL, 47),
(52, 'Le premier vaccin contre le paludisme', 'Recommandé par l\'OMS.', 'img/2021/le-premier-vaccin-contre-le-paludisme.jpg', 'Le premier vaccin contre le paludisme', NULL, NULL, 48),
(53, 'Ignition de la fusion au NIF', 'Plus d\'énergie sortie que reçue.', 'img/2022/ignition-de-la-fusion-au-nif.jpg', 'Ignition de la fusion au NIF', NULL, NULL, 49),
(54, 'L\'accord Kunming-Montréal', 'Protéger 30 % de la planète d\'ici 2030.', 'img/2022/l-accord-kunming-montreal.jpg', 'L\'accord Kunming-Montréal', NULL, NULL, 50),
(55, 'DART dévie un astéroïde', 'La défense planétaire testée.', 'img/2022/dart-devie-un-asteroide.jpg', 'DART dévie un astéroïde', NULL, NULL, 51),
(56, 'La première thérapie CRISPR autorisée', 'Contre la drépanocytose.', 'img/2023/la-premiere-therapie-crispr-autorisee.jpg', 'La première thérapie CRISPR autorisée', NULL, NULL, 52),
(57, 'Le traité sur la haute mer', 'Protéger les eaux internationales.', 'img/2023/le-traite-sur-la-haute-mer.jpg', 'Le traité sur la haute mer', NULL, NULL, 53),
(58, 'Chandrayaan-3 près du pôle sud lunaire', 'L\'Inde réussit son alunissage.', 'img/2023/chandrayaan-3-pres-du-pole-sud-lunaire.jpg', 'Chandrayaan-3 près du pôle sud lunaire', NULL, NULL, 54),
(59, 'Lenacapavir : protection contre le VIH', 'Une injection tous les six mois.', 'img/2024/lenacapavir-protection-contre-le-vih.jpg', 'Lenacapavir : protection contre le VIH', NULL, NULL, 55),
(60, 'Le droit à la réparation européen', 'Les fabricants doivent réparer.', 'img/2024/le-droit-a-la-reparation-europeen.jpg', 'Le droit à la réparation européen', NULL, NULL, 56),
(61, 'Chang\'e 6 rapporte des roches de la face cachée', 'Une première mondiale.', 'img/2024/chang-e-6-rapporte-des-roches-de-la-face-cachee.jpg', 'Chang\'e 6 rapporte des roches de la face cachée', NULL, NULL, 57),
(62, 'Lenacapavir autorisé contre le VIH', 'Une prévention à deux injections par an.', 'img/2025/lenacapavir-autorise-contre-le-vih.jpg', 'Lenacapavir autorisé contre le VIH', NULL, NULL, 58),
(63, 'La Cour internationale de justice et le climat', 'Un avis historique.', 'img/2025/la-cour-internationale-de-justice-et-le-climat.jpg', 'La Cour internationale de justice et le climat', NULL, NULL, 59),
(64, 'L\'accord de l\'OMS sur les pandémies', 'Mieux se préparer ensemble.', 'img/2025/l-accord-de-l-oms-sur-les-pandemies.jpg', 'L\'accord de l\'OMS sur les pandémies', NULL, NULL, 60),
(65, 'Artemis II : retour des humains autour de la Lune', 'Premier vol habité vers la Lune depuis 1972.', 'img/2026/artemis-ii-retour-des-humains-autour-de-la-lune.jpg', 'Artemis II : retour des humains autour de la Lune', NULL, NULL, 61),
(66, 'Le traité sur la haute mer entre en vigueur', 'Les océans mieux protégés.', 'img/2026/le-traite-sur-la-haute-mer-entre-en-vigueur.jpg', 'Le traité sur la haute mer entre en vigueur', NULL, NULL, 62),
(67, 'La 20ᵉ Nuit de l\'Info', 'Vingt ans de nuits blanches au service de projets utiles.', 'img/2026/la-20e-nuit-de-l-info.jpg', 'La 20ᵉ Nuit de l\'Info', NULL, NULL, 63),
(68, 'Passeport numérique des batteries', 'Chaque batterie vendue en Europe a une fiche ouverte : origine des matériaux, santé, recyclage.', 'img/2027/passeport-numerique-des-batteries.jpg', 'Passeport numérique des batteries', NULL, NULL, 64),
(69, 'Premières aires marines en haute mer', 'Le traité de 2023 permet de protéger les premières zones des eaux internationales.', 'img/2027/premieres-aires-marines-en-haute-mer.jpg', 'Premières aires marines en haute mer', NULL, NULL, 65),
(70, 'Prévention du VIH à grande échelle', 'Les injections semestrielles de lenacapavir sont distribuées dans les pays les plus touchés.', 'img/2027/prevention-du-vih-a-grande-echelle.jpg', 'Prévention du VIH à grande échelle', NULL, NULL, 66),
(71, 'Retour des humains sur la Lune', 'Un équipage international se pose près du pôle sud lunaire pour étudier la glace d\'eau.', 'img/2028/retour-des-humains-sur-la-lune.jpg', 'Retour des humains sur la Lune', NULL, NULL, 67),
(72, 'Le sodium remplace le lithium dans le stockage', 'Les batteries sodium-ion deviennent la norme pour stocker l\'électricité solaire et éolienne.', 'img/2028/le-sodium-remplace-le-lithium-dans-le-stockage.jpg', 'Le sodium remplace le lithium dans le stockage', NULL, NULL, 68),
(73, 'Logiciel libre par défaut', 'De grandes administrations publiques basculent sur des logiciels ouverts et mutualisés.', 'img/2028/logiciel-libre-par-defaut.jpg', 'Logiciel libre par défaut', NULL, NULL, 69),
(74, 'IA médicale frugale', 'Des modèles d\'aide au diagnostic tournent hors ligne sur une tablette dans les zones rurales.', 'img/2029/ia-medicale-frugale.jpg', 'IA médicale frugale', NULL, NULL, 70),
(75, 'Plus de la moitié de l\'électricité mondiale est renouvelable', 'Solaire, éolien et hydraulique dépassent ensemble les énergies fossiles.', 'img/2029/plus-de-la-moitie-de-l-electricite-mondiale-est-re.jpg', 'Plus de la moitié de l\'électricité mondiale est renouvelable', NULL, NULL, 71),
(76, 'Assemblées citoyennes permanentes', 'Plusieurs villes européennes confient des décisions locales à des citoyens tirés au sort.', 'img/2029/assemblees-citoyennes-permanentes.jpg', 'Assemblées citoyennes permanentes', NULL, NULL, 72),
(77, 'Nouveau vaccin contre la tuberculose', 'Le premier vaccin efficace chez l\'adulte depuis un siècle est autorisé.', 'img/2030/nouveau-vaccin-contre-la-tuberculose.jpg', 'Nouveau vaccin contre la tuberculose', NULL, NULL, 73),
(78, 'Bilan des Objectifs de développement durable', 'L\'accès à l\'électricité et à l\'eau potable a fortement progressé, malgré des retards.', 'img/2030/bilan-des-objectifs-de-developpement-durable.jpg', 'Bilan des Objectifs de développement durable', NULL, NULL, 74),
(79, 'La polio éradiquée', 'Plus aucun cas de poliovirus sauvage n\'est recensé dans le monde.', 'img/2030/la-polio-eradiquee.jpg', 'La polio éradiquée', NULL, NULL, 75),
(80, 'Géothermie profonde', 'Des forages avancés produisent une chaleur et une électricité propres et continues.', 'img/2031/geothermie-profonde.jpg', 'Géothermie profonde', NULL, NULL, 76),
(81, 'Zéro déforestation importée', 'L\'Europe n\'importe plus de soja, cacao ou bois issus de forêts récemment rasées.', 'img/2031/zero-deforestation-importee.jpg', 'Zéro déforestation importée', NULL, NULL, 77),
(82, 'Réparer devient un réflexe', 'Les Repair Cafés et services de réparation sont présents dans la plupart des communes.', 'img/2031/reparer-devient-un-reflexe.jpg', 'Réparer devient un réflexe', NULL, NULL, 78),
(83, 'Le très grand télescope européen', 'L\'ELT, au Chili, observe directement des planètes de type terrestre.', 'img/2032/le-tres-grand-telescope-europeen.jpg', 'Le très grand télescope européen', NULL, NULL, 79),
(84, 'Restauration des récifs à grande échelle', 'Des larves de coraux résistants à la chaleur sont réimplantées sur des milliers d\'hectares.', 'img/2032/restauration-des-recifs-a-grande-echelle.jpg', 'Restauration des récifs à grande échelle', NULL, NULL, 80),
(85, 'Connexion pour tous', 'Satellites et câbles sous-marins apportent Internet aux dernières régions isolées.', 'img/2032/connexion-pour-tous.jpg', 'Connexion pour tous', NULL, NULL, 81),
(86, 'Petits réacteurs modulaires', 'Les premiers réacteurs nucléaires compacts de série alimentent réseaux et chauffage urbain.', 'img/2033/petits-reacteurs-modulaires.jpg', 'Petits réacteurs modulaires', NULL, NULL, 82),
(87, 'La Grande Muraille verte à mi-parcours', 'La bande de végétation à travers le Sahel freine la désertification.', 'img/2033/la-grande-muraille-verte-a-mi-parcours.jpg', 'La Grande Muraille verte à mi-parcours', NULL, NULL, 83),
(88, 'Vaccins produits en Afrique', 'Des usines d\'ARN messager sur le continent fournissent une part croissante des doses.', 'img/2033/vaccins-produits-en-afrique.jpg', 'Vaccins produits en Afrique', NULL, NULL, 84),
(89, 'Acier sans charbon', 'L\'hydrogène vert remplace le coke dans les premières grandes aciéries européennes.', 'img/2034/acier-sans-charbon.jpg', 'Acier sans charbon', NULL, NULL, 85),
(90, 'Les rivières libérées', 'Des centaines de barrages obsolètes sont démantelés et les poissons migrateurs reviennent.', 'img/2034/les-rivieres-liberees.jpg', 'Les rivières libérées', NULL, NULL, 86),
(91, 'Dépistage génomique à la naissance', 'Des maladies rares sont détectées et traitées avant les premiers symptômes.', 'img/2034/depistage-genomique-a-la-naissance.jpg', 'Dépistage génomique à la naissance', NULL, NULL, 87),
(92, 'Ordinateurs quantiques utiles', 'Les premières machines corrigées d\'erreurs conçoivent de nouveaux catalyseurs et médicaments.', 'img/2035/ordinateurs-quantiques-utiles.jpg', 'Ordinateurs quantiques utiles', NULL, NULL, 88),
(93, 'Fin des voitures thermiques neuves en Europe', 'Toutes les voitures neuves vendues dans l\'Union européenne sont à zéro émission.', 'img/2035/fin-des-voitures-thermiques-neuves-en-europe.jpg', 'Fin des voitures thermiques neuves en Europe', NULL, NULL, 89),
(94, 'Le paludisme en net recul', 'Vaccins et moustiquaires de nouvelle génération éliminent la maladie dans de nombreux pays.', 'img/2035/le-paludisme-en-net-recul.jpg', 'Le paludisme en net recul', NULL, NULL, 90),
(95, 'Démonstrateur de fusion compacte', 'Un réacteur à aimants supraconducteurs produit plus d\'électricité qu\'il n\'en consomme.', 'img/2036/demonstrateur-de-fusion-compacte.jpg', 'Démonstrateur de fusion compacte', NULL, NULL, 91),
(96, 'Villes-canopées', 'Rues plantées et sols perméables réduisent de plusieurs degrés la chaleur urbaine en été.', 'img/2036/villes-canopees.jpg', 'Villes-canopées', NULL, NULL, 92),
(97, 'Traduction universelle ouverte', 'Des outils libres traduisent à l\'oral des centaines de langues, y compris les langues rares.', 'img/2036/traduction-universelle-ouverte.jpg', 'Traduction universelle ouverte', NULL, NULL, 93),
(98, 'Recyclage presque total des batteries', 'Plus de 90 % des métaux des batteries usées sont récupérés.', 'img/2037/recyclage-presque-total-des-batteries.jpg', 'Recyclage presque total des batteries', NULL, NULL, 94),
(99, 'Fuites de méthane traquées depuis l\'espace', 'Des satellites repèrent les fuites en temps réel ; la plupart sont colmatées en quelques jours.', 'img/2037/fuites-de-methane-traquees-depuis-l-espace.jpg', 'Fuites de méthane traquées depuis l\'espace', NULL, NULL, 95),
(100, 'Trains de nuit européens', 'Un réseau dense relie les capitales et remplace une grande partie des vols courts.', 'img/2037/trains-de-nuit-europeens.jpg', 'Trains de nuit européens', NULL, NULL, 96),
(101, 'Tissus bio-imprimés', 'Peau, cartilage et vaisseaux sanguins simples sont imprimés à partir des cellules du patient.', 'img/2038/tissus-bio-imprimes.jpg', 'Tissus bio-imprimés', NULL, NULL, 97),
(102, 'Agriculture régénérative', 'Un tiers des terres agricoles européennes pratique couverts permanents et agroforesterie.', 'img/2038/agriculture-regenerative.jpg', 'Agriculture régénérative', NULL, NULL, 98),
(103, 'Traité international sur l\'IA', 'Les États s\'accordent sur des règles communes d\'audit et de transparence.', 'img/2038/traite-international-sur-l-ia.jpg', 'Traité international sur l\'IA', NULL, NULL, 99),
(104, 'Expériences deutérium-tritium à ITER', 'Le grand réacteur international démontre la fusion à l\'échelle d\'une centrale.', 'img/2039/experiences-deuterium-tritium-a-iter.jpg', 'Expériences deutérium-tritium à ITER', NULL, NULL, 100),
(105, 'Retour des grands poissons', 'Thon rouge et cabillaud retrouvent des populations saines grâce aux quotas scientifiques.', 'img/2039/retour-des-grands-poissons.jpg', 'Retour des grands poissons', NULL, NULL, 101),
(106, 'La fin du sida comme menace de santé publique', 'Les nouvelles infections deviennent rares partout dans le monde.', 'img/2039/la-fin-du-sida-comme-menace-de-sante-publique.jpg', 'La fin du sida comme menace de santé publique', NULL, NULL, 102),
(107, 'Avions électriques régionaux', 'Des appareils électriques ou à hydrogène de 50 à 100 places desservent les lignes courtes.', 'img/2040/avions-electriques-regionaux.jpg', 'Avions électriques régionaux', NULL, NULL, 103),
(108, 'Électricité européenne presque décarbonée', 'Plus de 90 % de l\'électricité de l\'Union est produite sans énergie fossile.', 'img/2040/electricite-europeenne-presque-decarbonee.jpg', 'Électricité européenne presque décarbonée', NULL, NULL, 104),
(109, 'Éducation ouverte mondiale', 'Des cours de qualité, gratuits et dans la langue de chacun, sont accessibles partout.', 'img/2040/education-ouverte-mondiale.jpg', 'Éducation ouverte mondiale', NULL, NULL, 105),
(110, 'Dessalement solaire sans rejets', 'Des unités modulaires produisent de l\'eau douce et valorisent la saumure.', 'img/2041/dessalement-solaire-sans-rejets.jpg', 'Dessalement solaire sans rejets', NULL, NULL, 106),
(111, '30 % des océans protégés', 'L\'objectif fixé en 2022 est atteint en mer comme sur terre.', 'img/2041/30-des-oceans-proteges.jpg', '30 % des océans protégés', NULL, NULL, 107),
(112, 'Interfaces cerveau-machine', 'Des implants rendent la parole et le mouvement à des personnes paralysées.', 'img/2041/interfaces-cerveau-machine.jpg', 'Interfaces cerveau-machine', NULL, NULL, 108),
(113, 'Capture du CO₂ abordable', 'L\'extraction directe du carbone dans l\'air descend sous les 100 € la tonne.', 'img/2042/capture-du-co2-abordable.jpg', 'Capture du CO₂ abordable', NULL, NULL, 109),
(114, 'Le trou dans la couche d\'ozone se résorbe', 'L\'ozone retrouve presque son niveau d\'avant 1980 hors des pôles.', 'img/2042/le-trou-dans-la-couche-d-ozone-se-resorbe.jpg', 'Le trou dans la couche d\'ozone se résorbe', NULL, NULL, 110),
(115, 'Médicaments essentiels en accès libre', 'Des brevets clés sont mutualisés pour produire à bas coût dans le monde entier.', 'img/2042/medicaments-essentiels-en-acces-libre.jpg', 'Médicaments essentiels en accès libre', NULL, NULL, 111),
(116, 'Matériaux biosourcés', 'Bois d\'ingénierie et bétons bas carbone dominent la construction neuve.', 'img/2043/materiaux-biosources.jpg', 'Matériaux biosourcés', NULL, NULL, 112),
(117, 'Centres-villes sans voitures', 'La marche, le vélo et les transports publics deviennent la norme en cœur de ville.', 'img/2043/centres-villes-sans-voitures.jpg', 'Centres-villes sans voitures', NULL, NULL, 113),
(118, 'Démocratie numérique ouverte', 'Des plateformes libres permettent à chacun de suivre et d\'amender les lois.', 'img/2043/democratie-numerique-ouverte.jpg', 'Démocratie numérique ouverte', NULL, NULL, 114),
(119, 'Centrales de fusion pilotes', 'Les premières centrales de fusion raccordées au réseau fonctionnent en continu.', 'img/2044/centrales-de-fusion-pilotes.jpg', 'Centrales de fusion pilotes', NULL, NULL, 115),
(120, 'Sols puits de carbone', 'Les terres agricoles stockent chaque année plus de carbone qu\'elles n\'en rejettent.', 'img/2044/sols-puits-de-carbone.jpg', 'Sols puits de carbone', NULL, NULL, 116),
(121, 'Coopération climatique Nord-Sud', 'Un fonds mondial finance l\'adaptation des pays les plus exposés.', 'img/2044/cooperation-climatique-nord-sud.jpg', 'Coopération climatique Nord-Sud', NULL, NULL, 117),
(122, 'Exploration des lunes glacées', 'Après Europa Clipper, une sonde se prépare à étudier les geysers d\'Encelade.', 'img/2045/exploration-des-lunes-glacees.jpg', 'Exploration des lunes glacées', NULL, NULL, 118),
(123, 'Neutralité carbone dans plusieurs pays', 'La Suède, l\'Allemagne et d\'autres atteignent leur objectif fixé pour 2045.', 'img/2045/neutralite-carbone-dans-plusieurs-pays.jpg', 'Neutralité carbone dans plusieurs pays', NULL, NULL, 119),
(124, 'Espérance de vie en bonne santé', 'Les écarts entre régions du monde se réduisent nettement.', 'img/2045/esperance-de-vie-en-bonne-sante.jpg', 'Espérance de vie en bonne santé', NULL, NULL, 120),
(125, 'Le numérique sobre', 'Logiciels et services sont conçus pour durer et consommer le moins possible.', 'img/2046/le-numerique-sobre.jpg', 'Le numérique sobre', NULL, NULL, 121),
(126, 'La biodiversité repart', 'Pour la première fois depuis des décennies, les indices mondiaux du vivant remontent.', 'img/2046/la-biodiversite-repart.jpg', 'La biodiversité repart', NULL, NULL, 122),
(127, '40ᵉ Nuit de l\'Info', 'Des étudiants célèbrent quarante ans de défis au service de l\'intérêt général.', 'img/2046/40e-nuit-de-l-info.jpg', '40ᵉ Nuit de l\'Info', NULL, NULL, 123);

-- --------------------------------------------------------

--
-- Structure de la table `categorie`
--

DROP TABLE IF EXISTS `categorie`;
CREATE TABLE IF NOT EXISTS `categorie` (
  `id_categorie` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_categorie`),
  UNIQUE KEY `nom` (`nom`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `categorie`
--

INSERT INTO `categorie` (`id_categorie`, `nom`, `icone`) VALUES
(1, 'Invention & Tech', 'icons/invention-tech.svg'),
(2, 'Écologie & Société', 'icons/ecologie-societe.svg'),
(3, 'Solidarité & Coopération', 'icons/solidarite-cooperation.svg');

-- --------------------------------------------------------

--
-- Structure de la table `couleur`
--

DROP TABLE IF EXISTS `couleur`;
CREATE TABLE IF NOT EXISTS `couleur` (
  `id_couleur` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code_hex` char(7) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_couleur`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `couleur`
--

INSERT INTO `couleur` (`id_couleur`, `nom`, `code_hex`, `description`) VALUES
(1, 'Turquoise', '#59C0AB', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2006 ouvre le voyage.'),
(2, 'Turquoise', '#59C0BA', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2007 en est la 2ᵉ étape.'),
(3, 'Turquoise', '#59B6C0', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2008 en est la 3ᵉ étape.'),
(4, 'Turquoise', '#59A7C0', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2009 en est la 4ᵉ étape.'),
(5, 'Bleu ciel', '#5998C0', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2010 en est la 5ᵉ étape.'),
(6, 'Bleu ciel', '#5989C0', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2011 en est la 6ᵉ étape.'),
(7, 'Bleu ciel', '#597AC0', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2012 en est la 7ᵉ étape.'),
(8, 'Bleu', '#596BC0', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2013 en est la 8ᵉ étape.'),
(9, 'Bleu', '#595CC0', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2014 en est la 9ᵉ étape.'),
(10, 'Bleu', '#6559C0', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2015 en est la 10ᵉ étape.'),
(11, 'Violet', '#7459C0', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2016 en est la 11ᵉ étape.'),
(12, 'Violet', '#8359C0', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2017 en est la 12ᵉ étape.'),
(13, 'Violet', '#9259C0', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2018 en est la 13ᵉ étape.'),
(14, 'Violet', '#A159C0', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2019 en est la 14ᵉ étape.'),
(15, 'Prune', '#B059C0', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2020 en est la 15ᵉ étape.'),
(16, 'Prune', '#BF59C0', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2021 en est la 16ᵉ étape.'),
(17, 'Prune', '#C059B1', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2022 en est la 17ᵉ étape.'),
(18, 'Prune', '#C059A2', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2023 en est la 18ᵉ étape.'),
(19, 'Rose', '#C05993', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2024 en est la 19ᵉ étape.'),
(20, 'Rose', '#C05984', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2025 en est la 20ᵉ étape.'),
(21, 'Rose', '#C05975', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2026 en est la 21ᵉ étape.'),
(22, 'Rouge', '#C05966', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2027 en est la 22ᵉ étape.'),
(23, 'Rouge', '#C05B59', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2028 en est la 23ᵉ étape.'),
(24, 'Rouge', '#C06A59', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2029 en est la 24ᵉ étape.'),
(25, 'Orange', '#C07959', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2030 en est la 25ᵉ étape.'),
(26, 'Orange', '#C08859', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2031 en est la 26ᵉ étape.'),
(27, 'Orange', '#C09759', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2032 en est la 27ᵉ étape.'),
(28, 'Jaune d\'or', '#C0A659', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2033 en est la 28ᵉ étape.'),
(29, 'Jaune d\'or', '#C0B559', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2034 en est la 29ᵉ étape.'),
(30, 'Vert tilleul', '#BBC059', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2035 en est la 30ᵉ étape.'),
(31, 'Vert tilleul', '#ACC059', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2036 en est la 31ᵉ étape.'),
(32, 'Vert tilleul', '#9DC059', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2037 en est la 32ᵉ étape.'),
(33, 'Vert tilleul', '#8EC059', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2038 en est la 33ᵉ étape.'),
(34, 'Vert sauge', '#7FC059', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2039 en est la 34ᵉ étape.'),
(35, 'Vert sauge', '#70C059', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2040 en est la 35ᵉ étape.'),
(36, 'Vert sauge', '#61C059', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2041 en est la 36ᵉ étape.'),
(37, 'Vert sauge', '#59C060', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2042 en est la 37ᵉ étape.'),
(38, 'Vert sauge', '#59C06F', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2043 en est la 38ᵉ étape.'),
(39, 'Vert sauge', '#59C07E', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2044 en est la 39ᵉ étape.'),
(40, 'Vert sauge', '#59C08D', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2045 est l\'avant-dernière étape du voyage.'),
(41, 'Vert sauge', '#59C09C', 'Chaque année a sa couleur : les 41 étages font le tour complet du cercle des couleurs, de 2006 à 2046. 2046 le referme.');

-- --------------------------------------------------------

--
-- Structure de la table `log_consultation`
--

DROP TABLE IF EXISTS `log_consultation`;
CREATE TABLE IF NOT EXISTS `log_consultation` (
  `id_log` bigint NOT NULL AUTO_INCREMENT,
  `date_heure` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `duree_secondes` int UNSIGNED DEFAULT NULL,
  `id_utilisateur` int NOT NULL,
  `id_avancee` int NOT NULL,
  PRIMARY KEY (`id_log`),
  KEY `fk_log_avancee` (`id_avancee`),
  KEY `idx_log_user_date` (`id_utilisateur`,`date_heure`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `section`
--

DROP TABLE IF EXISTS `section`;
CREATE TABLE IF NOT EXISTS `section` (
  `id_section` int NOT NULL AUTO_INCREMENT,
  `id_annee` int NOT NULL,
  `id_categorie` int NOT NULL,
  PRIMARY KEY (`id_section`),
  UNIQUE KEY `id_annee` (`id_annee`,`id_categorie`),
  KEY `fk_section_categorie` (`id_categorie`)
) ENGINE=InnoDB AUTO_INCREMENT=124 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `section`
--

INSERT INTO `section` (`id_section`, `id_annee`, `id_categorie`) VALUES
(1, 1, 1),
(2, 1, 2),
(3, 1, 3),
(4, 2, 1),
(5, 2, 2),
(6, 2, 3),
(7, 3, 1),
(8, 3, 2),
(9, 3, 3),
(10, 4, 1),
(11, 4, 2),
(12, 4, 3),
(13, 5, 1),
(14, 5, 2),
(15, 5, 3),
(16, 6, 1),
(17, 6, 2),
(18, 6, 3),
(19, 7, 1),
(20, 7, 2),
(21, 7, 3),
(22, 8, 1),
(23, 8, 2),
(24, 8, 3),
(25, 9, 1),
(26, 9, 2),
(27, 9, 3),
(28, 10, 1),
(29, 10, 2),
(30, 10, 3),
(31, 11, 1),
(32, 11, 2),
(33, 11, 3),
(34, 12, 1),
(35, 12, 2),
(36, 12, 3),
(37, 13, 1),
(38, 13, 2),
(39, 13, 3),
(40, 14, 1),
(41, 14, 2),
(42, 14, 3),
(43, 15, 1),
(44, 15, 2),
(45, 15, 3),
(46, 16, 1),
(47, 16, 2),
(48, 16, 3),
(49, 17, 1),
(50, 17, 2),
(51, 17, 3),
(52, 18, 1),
(53, 18, 2),
(54, 18, 3),
(55, 19, 1),
(56, 19, 2),
(57, 19, 3),
(58, 20, 1),
(59, 20, 2),
(60, 20, 3),
(61, 21, 1),
(62, 21, 2),
(63, 21, 3),
(64, 22, 1),
(65, 22, 2),
(66, 22, 3),
(67, 23, 1),
(68, 23, 2),
(69, 23, 3),
(70, 24, 1),
(71, 24, 2),
(72, 24, 3),
(73, 25, 1),
(74, 25, 2),
(75, 25, 3),
(76, 26, 1),
(77, 26, 2),
(78, 26, 3),
(79, 27, 1),
(80, 27, 2),
(81, 27, 3),
(82, 28, 1),
(83, 28, 2),
(84, 28, 3),
(85, 29, 1),
(86, 29, 2),
(87, 29, 3),
(88, 30, 1),
(89, 30, 2),
(90, 30, 3),
(91, 31, 1),
(92, 31, 2),
(93, 31, 3),
(94, 32, 1),
(95, 32, 2),
(96, 32, 3),
(97, 33, 1),
(98, 33, 2),
(99, 33, 3),
(100, 34, 1),
(101, 34, 2),
(102, 34, 3),
(103, 35, 1),
(104, 35, 2),
(105, 35, 3),
(106, 36, 1),
(107, 36, 2),
(108, 36, 3),
(109, 37, 1),
(110, 37, 2),
(111, 37, 3),
(112, 38, 1),
(113, 38, 2),
(114, 38, 3),
(115, 39, 1),
(116, 39, 2),
(117, 39, 3),
(118, 40, 1),
(119, 40, 2),
(120, 40, 3),
(121, 41, 1),
(122, 41, 2),
(123, 41, 3);

-- --------------------------------------------------------

--
-- Structure de la table `utilisateur`
--

DROP TABLE IF EXISTS `utilisateur`;
CREATE TABLE IF NOT EXISTS `utilisateur` (
  `id_utilisateur` int NOT NULL AUTO_INCREMENT,
  `pseudo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mot_de_passe_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `age` tinyint UNSIGNED NOT NULL,
  `date_inscription` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_utilisateur`),
  UNIQUE KEY `pseudo` (`pseudo`),
  UNIQUE KEY `email` (`email`)
) ;

--
-- Déchargement des données de la table `utilisateur`
--

INSERT INTO `utilisateur` (`id_utilisateur`, `pseudo`, `email`, `mot_de_passe_hash`, `age`, `date_inscription`) VALUES
(1, 'demo', 'demo@example.com', '$2y$10$hashDeDemonstration', 20, '2026-12-04 02:30:43');

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `annee`
--
ALTER TABLE `annee`
  ADD CONSTRAINT `fk_annee_couleur` FOREIGN KEY (`id_couleur`) REFERENCES `couleur` (`id_couleur`);

--
-- Contraintes pour la table `avancee`
--
ALTER TABLE `avancee`
  ADD CONSTRAINT `fk_avancee_section` FOREIGN KEY (`id_section`) REFERENCES `section` (`id_section`) ON DELETE CASCADE;

--
-- Contraintes pour la table `log_consultation`
--
ALTER TABLE `log_consultation`
  ADD CONSTRAINT `fk_log_avancee` FOREIGN KEY (`id_avancee`) REFERENCES `avancee` (`id_avancee`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_log_utilisateur` FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateur` (`id_utilisateur`) ON DELETE CASCADE;

--
-- Contraintes pour la table `section`
--
ALTER TABLE `section`
  ADD CONSTRAINT `fk_section_annee` FOREIGN KEY (`id_annee`) REFERENCES `annee` (`id_annee`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_section_categorie` FOREIGN KEY (`id_categorie`) REFERENCES `categorie` (`id_categorie`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
