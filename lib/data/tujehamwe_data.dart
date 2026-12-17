class DialogueTopic {
  final String id;
  final String titleFr;
  final String titleRn;
  final String descriptionFr;
  final String descriptionRn;
  final String categoryFr;
  final String categoryRn;
  final int participants;

  const DialogueTopic({
    required this.id,
    required this.titleFr,
    required this.titleRn,
    required this.descriptionFr,
    required this.descriptionRn,
    required this.categoryFr,
    required this.categoryRn,
    required this.participants,
  });
}

class YouthOpportunity {
  final String id;
  final String titleFr;
  final String titleRn;
  final String org;
  final String typeFr; // Emploi, Stage, Bourse, Formation, Projet
  final String typeRn;
  final String location;
  final String deadline;
  final String descriptionFr;
  final String descriptionRn;

  const YouthOpportunity({
    required this.id,
    required this.titleFr,
    required this.titleRn,
    required this.org,
    required this.typeFr,
    required this.typeRn,
    required this.location,
    required this.deadline,
    required this.descriptionFr,
    required this.descriptionRn,
  });
}

class CommunityInitiative {
  final String id;
  final String titleFr;
  final String titleRn;
  final String location;
  final String date;
  final String org;
  final String descriptionFr;
  final String descriptionRn;
  final int spotsLeft;

  const CommunityInitiative({
    required this.id,
    required this.titleFr,
    required this.titleRn,
    required this.date,
    required this.location,
    required this.org,
    required this.descriptionFr,
    required this.descriptionRn,
    required this.spotsLeft,
  });
}

class SkillCourse {
  final int number;
  final String titleFr;
  final String titleRn;
  final String duration;
  final List<String> lessonsFr;
  final List<String> lessonsRn;

  const SkillCourse({
    required this.number,
    required this.titleFr,
    required this.titleRn,
    required this.duration,
    required this.lessonsFr,
    required this.lessonsRn,
  });
}

const List<DialogueTopic> initialDialogueTopics = [
  DialogueTopic(
    id: 'D1',
    titleFr: 'Préserver la cohésion sociale malgré nos différences',
    titleRn: 'Kubungabunga ubumwe n’amahoro n’aho tudahuje ivyiyumviro',
    descriptionFr: 'Comment les jeunes peuvent-ils dialoguer avec respect et éviter les tensions dans leurs quartiers ?',
    descriptionRn: 'Mbega urwaruka rwoganira gute mu cubahiro rukirinda amatati mu makaritiye ?',
    categoryFr: 'Paix & Cohésion',
    categoryRn: 'Amahoro n’Ubumwe',
    participants: 42,
  ),
  DialogueTopic(
    id: 'D2',
    titleFr: 'Lutter ensemble contre le chômage des jeunes',
    titleRn: 'Kurwanya ubushomeri bw’urwaruka turi hamwe',
    descriptionFr: 'Partageons des idées de coopératives, de métiers techniques et d’entrepreneuriat local.',
    descriptionRn: 'Dusangire ivyiyumviro vy’amakoperative n’imyuga y’iterambere.',
    categoryFr: 'Opportunités',
    categoryRn: 'Iterambere',
    participants: 68,
  ),
  DialogueTopic(
    id: 'D3',
    titleFr: 'Entrepreneuriat rural dans les collines',
    titleRn: 'Kwishinga imigambi y’iterambere mu mitumba',
    descriptionFr: 'Comment valoriser les produits agricoles locaux grâce au travail collectif des jeunes ?',
    descriptionRn: 'Twoteza imbere gute uburimyi n’ubworozi biciye mu mashirahamwe y’urwaruka ?',
    categoryFr: 'Entrepreneuriat',
    categoryRn: 'Imigambi',
    participants: 35,
  ),
];

const List<YouthOpportunity> youthOpportunitiesList = [
  YouthOpportunity(
    id: 'O1',
    titleFr: 'Stage en développement communautaire',
    titleRn: 'Staje mu vy’iterambere ry’ibibano',
    org: 'Organisation partenaire vérifiée',
    typeFr: 'Stage',
    typeRn: 'Staje',
    location: 'Gitega',
    deadline: '15 janv. 2027',
    descriptionFr: 'Accompagnement des groupes de jeunes et animation d’ateliers locaux. Aucun frais de candidature.',
    descriptionRn: 'Gufasha imirwi y’urwaruka. Nta mahera yo gusaba akazi asabwa.',
  ),
  YouthOpportunity(
    id: 'O2',
    titleFr: 'Formation gratuite en compétences numériques',
    titleRn: 'Inyigisho z’ubuntu mu buhinga bwa none',
    org: 'Centre de Formation Jeunesse',
    typeFr: 'Formation',
    typeRn: 'Inyigisho',
    location: 'Bujumbura Mairie',
    deadline: '30 janv. 2027',
    descriptionFr: 'Bureautique, recherche d’emploi en ligne, création de CV numérique et sécurité sur Internet.',
    descriptionRn: 'Gukoresha orodinateri, gukora CV no kwirinda ibinyoma kuri interineti.',
  ),
  YouthOpportunity(
    id: 'O3',
    titleFr: 'Appel à projets — Jeunes Entrepreneurs Verts',
    titleRn: 'Guhamagarira imigambi y’urwaruka mu bidukikije',
    org: 'Programme Jeunesse Burundi',
    typeFr: 'Projet / Subvention',
    typeRn: 'Imigambi',
    location: 'National (Toutes provinces)',
    deadline: '10 févr. 2027',
    descriptionFr: 'Soutien technique et accompagnement pour les projets de recyclage, agriculture durable et énergies propres.',
    descriptionRn: 'Gufasha imigambi yo gukingira ibidukikije n’uburimyi burama.',
  ),
  YouthOpportunity(
    id: 'O4',
    titleFr: 'Programme de volontariat pour la paix',
    titleRn: 'Ubukorera-bushake ku mahoro n’ubumwe',
    org: 'Réseau des Animateurs Communautaires',
    typeFr: 'Volontariat',
    typeRn: 'Ubukorera-bushake',
    location: 'Ngozi & Muyinga',
    deadline: '25 janv. 2027',
    descriptionFr: 'Participation à des journées de dialogue, activités sportives et sensibilisation communautaire.',
    descriptionRn: 'Kwitabira ibiyago vy’amahoro, inkino n’ibikorwa vy’ukwiyubaka.',
  ),
];

const List<CommunityInitiative> communityInitiativesList = [
  CommunityInitiative(
    id: 'I1',
    titleFr: 'Journée de nettoyage et de solidarité',
    titleRn: 'Umunsi w’isuku n’ugufashanya',
    location: 'Bujumbura Mairie — Musaga',
    date: 'Samedi 20 déc. 2026',
    org: 'Collectif Jeunes Unis',
    descriptionFr: 'Action citoyenne ouverte à tous les jeunes pour nettoyer les voies publiques et renforcer la fraternité.',
    descriptionRn: 'Igikorwa c’isuku no gukomeza ubumwe hagati y’urwaruka.',
    spotsLeft: 25,
  ),
  CommunityInitiative(
    id: 'I2',
    titleFr: 'Atelier de dialogue et prévention des conflits',
    titleRn: 'Inama y’ikiyago no gukinga amatati',
    location: 'Gitega — Centre Communautaire',
    date: 'Samedi 27 déc. 2026',
    org: 'Animateurs Tujehamwe',
    descriptionFr: 'Rencontre inter-communes pour apprendre l’écoute active et la médiation pacifique entre jeunes.',
    descriptionRn: 'Ikiyago hagati y’urwaruka rwo mu makomine atandukanye ku mahoro.',
    spotsLeft: 18,
  ),
  CommunityInitiative(
    id: 'I3',
    titleFr: 'Reboisement communautaire',
    titleRn: 'Gutera ibiti kuri bose',
    location: 'Bururi — Colline pilote',
    date: 'Samedi 3 janv. 2027',
    org: 'Association Jeunesse & Nature',
    descriptionFr: 'Plantation de 500 arbres pour protéger les collines contre l’érosion.',
    descriptionRn: 'Gutera ibiti 500 vyo gukingira isi.',
    spotsLeft: 40,
  ),
];

const List<SkillCourse> skillCoursesList = [
  SkillCourse(
    number: 1,
    titleFr: 'Paix & résolution pacifique des conflits',
    titleRn: 'Amahoro no gutorera inyishu amatati mu mahoro',
    duration: '20 min',
    lessonsFr: [
      'Écouter avant de réagir : la règle d’or du dialogue.',
      'Séparer la personne du problème pour éviter les insultes.',
      'Proposer des solutions gagnant-gagnant au sein de la communauté.',
    ],
    lessonsRn: [
      'Banza wumve imbere yo gusubiza.',
      'Irinda gutuka umuntu, ganira ku ngorane.',
      'Rondera inyishu zifitiye akamaro bose.',
    ],
  ),
  SkillCourse(
    number: 2,
    titleFr: 'Entrepreneuriat & gestion de petit projet',
    titleRn: 'Kwishinga umugambi n’ugucunga uburyo',
    duration: '30 min',
    lessonsFr: [
      'Identifier un besoin réel dans sa commune ou son quartier.',
      'Calculer un petit budget réaliste (dépenses et revenus).',
      'Collaborer avec d’autres jeunes aux compétences complémentaires.',
    ],
    lessonsRn: [
      'Menya ico abantu bakeneye muri karitiye yawe.',
      'Gira igiharuro c’uburyo bw’ukuri (ibisohoka n’ivyinjira).',
      'Korana n’abandi bafise ubumenyi butandukanye.',
    ],
  ),
  SkillCourse(
    number: 3,
    titleFr: 'Recherche d’emploi & CV numérique',
    titleRn: 'Kurondera akazi no gukora CV',
    duration: '25 min',
    lessonsFr: [
      'Structurer son CV clairement : formations, expériences, compétences, langues.',
      'Vérifier l’authenticité d’une offre avant d’envoyer ses documents.',
      'Préparer son entretien avec confiance et respect.',
    ],
    lessonsRn: [
      'Andika CV itomoye: amashure, uburambe n’indimi.',
      'Banza usuzume ko itangazo ry’akazi ari iry’ukuri.',
      'Itegure ikiganiro c’akazi ufise icizere.',
    ],
  ),
];
