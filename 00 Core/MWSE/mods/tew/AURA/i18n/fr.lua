-- DO NOT MODIFY THIS --
local this = {}
------------------------

--[[
							!!! IMPORTANT !!! --
	Translate ONLY the designated strings in the following tables.
	When translating, please make sure that punctuation, case, and spacing is preserved. --
	Don't worry about missing strings, they will be filled in with default (English) values. --
--]]

------------------------------------------------------------------------------------------------

-- MESSAGES --
-- This table contains strings used mainly in MCM and initial messages sent to MWSE log --
-- Translate ONLY the values on the right hand side of the = signs. --

this.messages = {
	audioWarning =
	"Le volume général et celui des effets sonores doit être à son maximum pour que le mod fonctionne correctement.",
	buildingSoundsStarted = "Construction d'objet sonore en cours.",
	buildingSoundsFinished = "Construction d'objet sonore terminée.",
	loadingFile = "Chargement du fichier :",
	oldFolderDeleted = "Ancienne version du mod détectée et supprimée.",
	oldFileDeleted = "Ancienne version d'un fichier du mod détecté et supprimé.",

	manifestConfirm = "Etes-vous sûr de vouloir retirer le fichier manifeste ?",
	manifestRemoved = "Fichier manifeste retiré.",

	initialised = "initialisé.",
	mainSettings = "Paramètres généraux",
	mainLabel = "Amélioration audio utilisant MWSE-Lua.",

	WtS = "Nécessite Watch the Skies.",

	by = "par",
	settings = "Paramètres",
	current = "Actuel",
	default = "Par défaut",
	volume = "Volume",
	toggle = "Changer",
	chance = "Chances",
	version = "Version",

	modLanguage = "Langue du mod.",

	enableDebug = "Activer le mode débug ?",
	enableOutdoor = "Activer le module Ambiance Extérieure ?",
	enableInterior = "Activer le module Ambiance Intérieure ?",
	enablePopulated = "Activer le module Ambiance Population ?",
	enableInteriorWeather = "Activer le module Météo Intérieure ?",
	enableSoundsOnStatics = "Activer le module Sons sur les Objets ?",
	enableServiceVoices = "Activer le module Commentaires Services ?",
	enableUI = "Activer le module Interface ?",
	enableContainers = "Activer le module Conteneurs ?",
	enablePC = "Activer le module PJ ?",
	enableMisc = "Activer le module Divers ?",

	volumeSave =
	"Shift + cette touche affichera un menu dans lequel vous pourrez régler le volume des pistes AURA en cours de lecture.",
	undo = "Annuler",
	restoreDefaults = "Réinitialiser",
	defaultsRestored = "Paramètres par défaut restaurés",
	track = "Piste",
	noTracksPlaying = "Aucune piste en cours de lecture",
	tracksPlaying = "Pistes en cours de lecture",
	door = "Porte",
	doorDestinationCell = "Cellule de destination de la porte",
	findOutdoorShelter = "Trouvez un abri extérieur pour régler ce volume. [?]",
	findOutdoorShelterTooltip =
	"Les statiques d'abri prises en charge sont: les tentes\nportables (telles que les tentes modulaires Ashfall), les\nsurplombs, les auvents et les remises.",
	fadeInProgress = "L'effet fondu en cours. Essayer plus tard.",
	adjustForInterior = "Ajuster pour l'intérieur",
	adjustForExterior = "Ajuster pour l'extérieur",
	adjustForUnderwater = "Ajuster pour sous l'eau",
	big = "grand",
	small = "petit",
	baseVolume = "Volume de base",
	currentVolume = "Volume actuel",
	formulaTip = "La formule de calcul du volume intérieur ou sous l'eau peut inclure des multiplicateurs pour les conditions météorologiques, le type d'intérieur ou le nombre de portes et de fenêtres.",
	altitude = "Altitude",
	altitudeBaseline = "Altitude de référence",
	underwater = "sous l'eau",
	adjustingAuto = "Ajustement automatique",
	rainNotAdjustable = "Impossible de régler le volume ici : il n'y a pas de son de pluie variable pour ce temps. Vérifiez que les sons de pluie variables sont activés dans le MCM.",
	module = "Module",
	configOption = "Option de configuration",
	mcmTab = "Onglet dans la configuration du mod",
	description = "Description",

	refreshManifest = "Actualiser le fichier manifeste",

	OA = "Ambiance Extérieure",
	OADesc =
	"Joue des sons d'ambiance en fonction du climat, de la météo, de la position du joueur et de l'heure de la journée.",
	OAVol = "Changer le % de volume des sons du module Ambiance Extérieure.",
	playInteriorAmbient =
	"Activer les sons ambiants extérieurs dans les intérieurs ? Cela signifie que la dernière boucle extérieure en date sera jouée au niveau de chaque porte ou fenêtre menant à l'extérieur.",

	IA = "Ambiance Intérieure",
	IADesc =
	"Joue des sons d'ambiance en fonction du type d'intérieur. Inclut les tavernes, les guildes, les boutiques, les bibliothèques, les tombeaux, les grottes et les ruines.",
	IAVol = "Changer le % de volume des sons du module Ambiance Intérieure.",

	SS = "Sons sur les Objets",
	SSDesc = "Joue des sons appropriés en fonction de la météo actuelle à proximité de divers objets du monde du jeu.",
	rainOnStaticsSounds =
	"Activer les sons de la pluie pour certains objets à l'extérieur ? Nécessite des sons variables de la pluie.",
	shelterRain =
	"Activer les sons de pluie atmosphériques lorsque vous êtes à l'abri à l'extérieur ? Les abris pris en charge comprennent des tentes portables (telles que les tentes modulaires Ashfall), des surplombs, des auvents et des hangars. Nécessite des sons variables de la pluie.",
	shelterWind = "Activer les sons atmosphériques du vent lorsque vous êtes à l'intérieur de tentes portables ?",
	shelterWeather =
	"Activer l'ajustement dynamique du volume météo lorsque vous êtes à l'abri à l'extérieur ? Cela signifie que le volume météorologique diminuera légèrement lorsque vous serez à l'abri et reviendra à sa valeur précédente lorsque vous ne serez plus abrité. Nécessite des sons variables de la pluie.",
	photodragons = "Activer les sons d'insectes volants appropriés aux essaims de libellules que l'on trouve couramment autour de la région de Côte de la Mélancolie ?",
	ropeBridge = "Activer des sons appropriés sur les ponts de singe à l'extérieur ?",
	bannerFlap = "Activer les sons de battement en fonction du type de temps sur les bannières et les drapeaux à l'extérieur ?",

	enableInteriorToExterior =
	"Relier les sons ambiants intérieurs aux portes/entrées extérieures ? Cela signifie que des boucles spécifiques à l'intérieur joueront sur les portes menant à une cellule intérieure.",

	PA = "Ambiance Population",
	PADesc = "Joue des sons d'ambiance dans les lieux peuplés commes les villes et les villages.",
	PAVol = "Changer le % de volume des sons du module Ambiance Population.",

	IW = "Météo Intérieure",
	IWDesc = "Joue des sons liés à la météo dans les cellules intérieures.",
	IWVol = "Changer le % de volume des sons du module Météo Intérieure.",

	SV = "Commentaires Services",
	SVDesc = "Joue des commentaires audio appropriés lorsqu'un PNJ vous rend un service.",
	SVVol = "Changer le % de volume des sons du module Commentaires Services.",
	enableRepair = "Activer les commentaires audio sur les services de réparation ?",
	enableSpells = "Activer les commentaires audio sur les services de vente de sorts ?",
	enableTraining = "Activer les commentaires audio sur les services d'entraînement ?",
	enableSpellmaking = "Activer les commentaires audio sur les services de création de sort ?",
	enableEnchantment = "Activer les commentaires audio sur les services d'enchantement ?",
	enableTravel = "Activer les commentaires audio sur les services de voyage ?",
	enableBarter = "Activer les commentaires audio sur les services de marchandage ?",
	serviceChance = "Changer le % de chances qu'une commentaire audio sur les services soit lancée.",

	PC = "PJ",
	PCDesc = "Joue des sons en fonction du statut du PJ.",
	enableHealth = "Activer les sons lorsque la santé est basse ?",
	enableFatigue = "Activer les sons lorsque la fatigue est basse ?",
	enableMagicka = "Activer les sons lorsque la magie est basse ?",
	enableDisease = "Activer les sons lorsque le PJ souffre d'une maladie commune ?",
	enableBlight = "Activer les sons lorsque le PJ souffre du Fléau ?",
	vsVol = "Changer le % de volume des sons des signes vitaux (santé, fatigue, magie, maladie, Fléau).",
	enableTaunts = "Activer les sons de provocation lorsque le PJ est en combat ?",
	tauntChance = "Changer le % de chances qu'une provocation de combat soit lancée.",
	tVol = "Changer le % de volume des provocations du PJ.",

	containers = "Conteneurs",
	containersDesc = "Joue des sons à l'ouverture et à la fermeture des conteneurs.",
	CVol = "Changer le % de volume des sons du module Conteneurs.",

	UI = "Interface",
	UIDesc = "Joue des sons immersifs additionnels lors de l'utilisation de l'interface.",
	UITraining = "Activer les sons du menu d'entraînement ?",
	UITravel = "Activer les sons du menu de voyage ?",
	UISpells = "Activer les sons du menu des sorts ?",
	UIBarter = "Activer les sons du menu de marchandage ?",
	UIEating = "Activer les sons de restauration lors de la consommation de nourriture dans l'inventaire ?",
	UIVol = "Changer le % de volume des sons du module Interface.",

	misc = "Divers",
	miscDesc = "Joue des sons additionnels divers.",
	rainSounds = "Activer les sons variables de la pluie en fonction du nombre de particules ?",
	windSounds = "Activer les sons variables du vent en fonction de la vitesse des nuages ?",
	playInteriorWind =
	"Activer les sons de vent en intérieur ? Cela signifie que la dernière boucle extérieure en date sera jouée au niveau de chaque porte ou fenêtre menant à l'extérieur.",
	windVol = "Changer le % volume des sons de vent.",
	altitudeWind = "Activer le réglage automatique du volume des sons du vent en fonction de l'altitude actuelle ? Nécessite des sons de vent variables.",
	altitudeWindVolMin = "Le volume de vent minimum à l'altitude la plus basse (niveau de la mer).",
	altitudeWindVolMax = "Le volume de vent maximum à l'altitude la plus élevée.",
	altitudeAmbient = "Activer la réduction automatique du volume des sons d'extérieur et de lieux peuplés en altitude ?",
	altitudeAmbientRelative = "Mesurer l'altitude des sons d'extérieur et de lieux peuplés à partir de la hauteur des objets de la cellule plutôt que du niveau de la mer ? Les villes et biomes en hauteur gardent leur plein volume.",
	altitudeAmbientVolMin = "Volume des sons d'extérieur et de lieux peuplés à l'altitude la plus élevée, par rapport au niveau de la mer.",
	playSplash = "Activer les sons d'éclaboussures en entrant et sortant de l'eau ?",
	splashVol = "Changer le % de volume des sons d'éclaboussures.",
	playYurtFlap = "Activer les sons des portes de yourte ou en peau d'ours ?",
	yurtVol = "Changer le % de volume des sons des portes de yourte ou en peau d'ours.",
	underwaterRain = "Activer la mise à l'échelle du volume des effets de la météo sous l'eau ?",
	thunderSounds = "Activer de nouveaux sons de tonnerre à intensité variable ?",
	thunderSoundsDelay = "Ajouter un petit délai aléatoire avant la diffusion du son du tonnerre ?",
	thunderVolMin = "Le volume minimum auquel les sons du tonnerre seront joués.",
	thunderVolMax = "Le volume maximum auquel les sons du tonnerre seront joués.",
	floraSounds = "Activer les bruissements/sifflements lorsque vous marchez à travers des objets de flore/végétation comme l'herbe et les plantes ?",
	floraVol = "Changer le % de volume pour les sons de bruissement de la flore.",

}

------------------------------------------------------------------------------------------------

-- INTERIOR CELL NAMES --
-- This table contains cell names that interior module matches (matching the whole string as one word) --
-- Translate ONLY the values in the lists, DO NOT modify the list index --
-- For instance ["alc"] or ["mag"] should be preserved as they are, while names such as "Alchemist" or "Mages Guild" should be replaced with translation --
-- There might be some differences between language versions of course, so please try and verify whether the current translation makes sense for you locale --

this.interiorNames = {
	["alc"] = {
		"alchimiste", -- [[There is often less capital letters in the French version, this is not an oversight]]
		"apothicaire",
		"Tel Uvirith, maison d'Omavel",
		"guérisseur",
	},
	["cou"] = {
		"palais du Conseil telvanni",
		"palais du Conseil rédoran",
		"quartier des Manoirs",
		"siège",
		"Morag Tong",
		"zone dissimulée",
		"Grand conseil",
		"place",
		"complexes",
	},
	["mag"] = {
		"guilde des Mages", -- [[The names are the same in every city in the French version]]
	},
	["fig"] = {
		"guilde des Guerriers", -- [[Same here]]
	},
	["tem"] = {
		"Temple",
		"Maar Gan, sanctuaire",
		"chapelle de Vos",
		"Grand Sanctuaire",
		"Fane of the Ancestors", -- [[Doesn't exist in the base French version for some reason, maybe it's from a mod]]
		"Tiriramannu",     -- [[Same here]]
	},
	["lib"] = {
		"bibliothèque",
		"bouquiniste",
		"livres",
	},
	["smi"] = {
		"forgeron",
		"armurier",
		"Weapons", -- [['weaponsmith' has the same translation as 'smith' in the French version]]
		"armurerie",
		"Smithy", -- [['smithy', 'armors' and 'blacksmith' don't appear in the base French version]]
		"Weapon",
		"Armors",
		"Blacksmith",
		"Weaponsmith",
	},
	["tra"] = {
		"marchand",
		"prêteur sur gages",
		"quincailler",
		"Merchant", -- [[Doesn't appear in the base French version]]
		"Goods", -- [[Same translation for 'general goods' and 'general merchandise']]
		"ouvriers",
		"brasseurs",
		"auberge",
		"hôtel",
		"hostellerie", -- [[Two different translations for 'hostel' in the French version]]
	},
	["clo"] = {
		"tailleur", -- [['outfitter' has the same translation as 'clothier' and 'tailor' in the French version]]
	},
	["tom"] = {
		"tombeau",
		"sépulture",
		"crypte",
		"tertre",
		"catacombes",
	},
}

------------------------------------------------------------------------------------------------

-- TAVERN NAMES --
-- This is an additional table to bypass the regular, language-agnostic logic of matching taverns with publican's race --
-- Some places that should be taverns do not have any Publican NPC, hence the need to do additional cell name match as well --
-- Please see above for details about what and how to translate here --
this.tavernNames = {
	["dar"] = {
		"Marmite du Rat",
		"Maison des Plaisirs Terrestres",
		"Nation elfique",
	},
	["imp"] = {
		"Coeurébène, les Six Poissons",
		"Arrile",
	},
	["nor"] = {
		"Village Skaal, grande salle",
		"Solstheim, Thirsk", -- [[actually the same name in the French version, for obvious reasons]]
	},
}

------------------------------------------------------------------------------------------------


-- DO NOT MODIFY BELOW THIS LINE --
return this
