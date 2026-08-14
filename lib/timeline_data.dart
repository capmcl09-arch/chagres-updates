// GENERATED CONTENT — the Activity Timeline entries.
//
// To add an entry: copy an existing TimelineEntry block to the TOP of the
// season's `entries` list (entries run newest first) and fill it in. Every
// piece of text is a `Bi(english, spanish)` pair; the language toggle picks
// which one shows. `institutions` and `participants` are optional — leave
// them out entirely if an entry has neither. `points` may be an empty list.
//
// Strings use single quotes. If your text contains an apostrophe, escape it
// as \' — for example: 'the community\'s map'.

/// A bilingual string. `t('en')` / `t('es')` picks the language.
class Bi {
  final String en;
  final String es;
  const Bi(this.en, this.es);

  String t(String lang) => lang == 'es' ? es : en;
}

/// One dated item on the timeline.
class TimelineEntry {
  final Bi date;
  final Bi title;
  final Bi? institutions;
  final Bi? participants;
  final List<Bi> points;

  const TimelineEntry({
    required this.date,
    required this.title,
    this.institutions,
    this.participants,
    this.points = const <Bi>[],
  });
}

/// A field season: a heading, a date range, a summary, and its entries.
class TimelineSeason {
  final String id;
  final Bi title;
  final Bi dates;
  final Bi summary;
  final List<TimelineEntry> entries;

  const TimelineSeason({
    required this.id,
    required this.title,
    required this.dates,
    required this.summary,
    required this.entries,
  });
}

const List<TimelineSeason> kTimeline = <TimelineSeason>[
  TimelineSeason(
    id: '2026',
    title: Bi('2026 Field Season', 'Temporada de Campo 2026'),
    dates: Bi('July 6 – August 6, 2026', '6 de julio – 6 de agosto de 2026'),
    summary: Bi(
      'The Chagres Initiative\'s first full field season: launching the participatory research mapping (PRM) process, securing the approval of every Indigenous community in Chagres National Park and of the Indigenous congresses at the local, regional, and general levels, electing 14 community geographers, and establishing institutional partnerships in Panama and the United States.',
      'La primera temporada de campo completa de la Iniciativa Chagres: el inicio del proceso de mapeo participativo de investigación (MPI), la aprobación de todas las comunidades indígenas del Parque Nacional Chagres y de los congresos indígenas en los niveles local, regional y general, la elección de 14 geógrafos comunitarios y el establecimiento de alianzas institucionales en Panamá y los Estados Unidos.',
    ),
    entries: <TimelineEntry>[
      TimelineEntry(
        date: Bi('August 6, 2026', '6 de agosto de 2026'),
        title: Bi('Formal Project Agreements Approved', 'Aprobación de los acuerdos formales del proyecto'),
        institutions: Bi(
          'Congreso General de Tierras Colectivas Emberá-Wounaan (Panama City); Directiva de la Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Chagres National Park)',
          'Congreso General de Tierras Colectivas Emberá-Wounaan (Ciudad de Panamá); Directiva de la Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Parque Nacional Chagres)',
        ),
        participants: Bi(
          'Cacique General de las Tierras Colectivas; Nokó of San Juan Pequení Indígena La Bonga; Chagres Initiative Researchers',
          'Cacique General de las Tierras Colectivas; Nokó de San Juan Pequení Indígena La Bonga; investigadores de la Iniciativa Chagres',
        ),
        points: <Bi>[
          Bi(
            'Formal documents signed to reaffirm and build upon previous agreements from 2025 to work together with San Juan Pequení Indígena La Bonga and seek financing.',
            'Se firmaron documentos formales para reafirmar y ampliar los acuerdos previos de 2025, con el fin de trabajar junto a San Juan Pequení Indígena La Bonga y gestionar financiamiento.',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('August 5, 2026', '5 de agosto de 2026'),
        title: Bi('Community Geographer Training Begins', 'Inicia la capacitación de geógrafos comunitarios'),
        institutions: Bi(
          'Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Chagres National Park); Tierras Colectivas Emberá-Wounaan (Panama)',
          'Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Parque Nacional Chagres); Tierras Colectivas Emberá-Wounaan (Panamá)',
        ),
        participants: Bi(
          'Cacique General de las Tierras Colectivas; Nokó of San Juan Pequení Indígena La Bonga; six community-elected representatives; Chagres Initiative Researchers',
          'Cacique General de las Tierras Colectivas; Nokó de San Juan Pequení Indígena La Bonga; seis representantes electos por la comunidad; investigadores de la Iniciativa Chagres',
        ),
        points: <Bi>[
          Bi(
            'Initial workshop training six community-elected representatives as “community geographers”',
            'Taller inicial de capacitación de seis representantes electos por la comunidad como “geógrafos comunitarios”',
          ),
          Bi(
            'Individual agreements finalized and signed by each “community geographer”',
            'Acuerdos individuales finalizados y firmados por cada “geógrafo comunitario”',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('August 4, 2026', '4 de agosto de 2026'),
        title: Bi(
          'Regional Congress Approves the Chagres Initiative',
          'El Congreso Regional aprueba la Iniciativa Chagres',
        ),
        institutions: Bi(
          'Todo el Congreso Regional de la Cuenca del Canal de Panamá (Parará Purú, Río Chagres, Chagres National Park)',
          'Todo el Congreso Regional de la Cuenca del Canal de Panamá (Parará Purú, Río Chagres, Parque Nacional Chagres)',
        ),
        participants: Bi(
          'Cacique General de la Cuenca del Canal de Panamá y su junta directiva; four Nokós of the Chagres; eight community geographers; members of the community (roughly 20 attendees); Chagres Initiative Researchers',
          'Cacique General de la Cuenca del Canal de Panamá y su junta directiva; cuatro Nokós del Chagres; ocho geógrafos comunitarios; miembros de la comunidad (alrededor de 20 asistentes); investigadores de la Iniciativa Chagres',
        ),
        points: <Bi>[
          Bi(
            'The Congreso Regional de la Cuenca del Canal de Panamá convened its membership to review and approve the Initiative',
            'El Congreso Regional de la Cuenca del Canal de Panamá convocó a sus miembros para revisar y aprobar la Iniciativa',
          ),
          Bi(
            'Initial workshop training eight community-elected representatives as “community geographers”',
            'Taller inicial de capacitación de ocho representantes electos por la comunidad como “geógrafos comunitarios”',
          ),
          Bi(
            'KU Chagres Initiative Researchers invited to participate in the regional congress\'s October session',
            'Los investigadores de la Iniciativa Chagres de KU fueron invitados a participar en la sesión de octubre del congreso regional',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('August 2–3, 2026', '2–3 de agosto de 2026'),
        title: Bi('Workshop Preparation', 'Preparación de los talleres'),
        participants: Bi('Chagres Initiative Researchers', 'Investigadores de la Iniciativa Chagres'),
        points: <Bi>[
          Bi(
            'Materials, agendas, and logistics prepared for the initial workshops in the Indigenous communities of Chagres National Park',
            'Preparación de materiales, agendas y logística para los talleres iniciales en las comunidades indígenas del Parque Nacional Chagres',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('August 1, 2026', '1 de agosto de 2026'),
        title: Bi(
          'Trans-Isthmus Crossing on the Panama Canal Railway',
          'Travesía transístmica en el Ferrocarril del Canal de Panamá',
        ),
        institutions: Bi(
          'Maersk Latin America (Panama City); Panama Canal Railway Company (Panama City – Colón)',
          'Maersk Latinoamérica (Ciudad de Panamá); Panama Canal Railway Company (Ciudad de Panamá – Colón)',
        ),
        participants: Bi('Chagres Initiative Researchers', 'Investigadores de la Iniciativa Chagres'),
        points: <Bi>[
          Bi(
            'Round-trip crossing on the Panama Canal Railway Company as special guests of the Railway President and the President of Maersk for Latin America and the Caribbean.',
            'Travesía de ida y vuelta con la Panama Canal Railway Company como invitados especiales del presidente del ferrocarril y del presidente de Maersk para América Latina y el Caribe.',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('July 31, 2026', '31 de julio de 2026'),
        title: Bi(
          'Meeting at Maersk Latin America and Caribbean',
          'Reunión en Maersk América Latina y el Caribe',
        ),
        institutions: Bi(
          'Maersk Latin America and Caribbean (Regional Headquarters, Panama City)',
          'Maersk América Latina y el Caribe (sede regional, Ciudad de Panamá)',
        ),
        participants: Bi(
          'President of Maersk Latin America and the Caribbean (University of Kansas graduate); Chagres Initiative Researchers',
          'Presidente de Maersk América Latina y el Caribe (egresado de la Universidad de Kansas); investigadores de la Iniciativa Chagres',
        ),
      ),
      TimelineEntry(
        date: Bi('July 26–29, 2026', '26–29 de julio de 2026'),
        title: Bi('Institutional Outreach and Workshop Design', 'Gestión institucional y diseño de talleres'),
        institutions: Bi(
          'Instituto Geográfico Nacional Tommy Guardia (ANATI, Panama City); University of Panama, Department of Geography (Panama City); Panama American Center (Ciudad del Saber); Unidad de Cartografía ISIT-CAR (Panama Canal Authority)',
          'Instituto Geográfico Nacional Tommy Guardia (ANATI, Ciudad de Panamá); Universidad de Panamá, Departamento de Geografía (Ciudad de Panamá); Centro Cultural Panameño Norteamericano (Ciudad del Saber); Unidad de Cartografía ISIT-CAR (Autoridad del Canal de Panamá)',
        ),
        participants: Bi('Chagres Initiative Researchers', 'Investigadores de la Iniciativa Chagres'),
        points: <Bi>[
          Bi(
            'Formal meeting requests and Initiative details sent to the listed institutions',
            'Envío de solicitudes formales de reunión y de información sobre la Iniciativa a las instituciones mencionadas',
          ),
          Bi(
            'Structuring research design and methodology given Initiative developments',
            'Estructuración del diseño de investigación y de la metodología conforme a los avances de la Iniciativa',
          ),
          Bi(
            'University of Kansas undergraduate researcher joins the team (on a KU Undergraduate Research Award)',
            'Una investigadora de pregrado de la Universidad de Kansas se suma al equipo (con una beca KU Undergraduate Research Award)',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('July 22, 2026', '22 de julio de 2026'),
        title: Bi(
          'University of Panama Approves Collaboration',
          'La Universidad de Panamá aprueba la colaboración',
        ),
        institutions: Bi(
          'University of Panama, Department of Geography (Panama City); Rector\'s Office (University of Panama)',
          'Universidad de Panamá, Departamento de Geografía (Ciudad de Panamá); Rectoría (Universidad de Panamá)',
        ),
        participants: Bi(
          'Nokó of San Juan Pequení Indígena La Bonga; Department of Geography faculty and graduate students; Rector\'s Office representative; Chagres Initiative Researchers',
          'Nokó de San Juan Pequení Indígena La Bonga; profesores y estudiantes de posgrado del Departamento de Geografía; representante de la Rectoría; investigadores de la Iniciativa Chagres',
        ),
        points: <Bi>[
          Bi(
            'Presentation of participatory research mapping methodology and past examples in Panama and Central America.',
            'Presentación de la metodología de mapeo participativo de investigación y de ejemplos previos en Panamá y Centroamérica.',
          ),
          Bi(
            'The department approved the Chagres Initiative, volunteering two professors, two Master\'s students, and a cartographer to help train the community geographers',
            'El departamento aprobó la Iniciativa Chagres y ofreció dos profesores, dos estudiantes de maestría y un cartógrafo para apoyar la capacitación de los geógrafos comunitarios',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('July 21, 2026', '21 de julio de 2026'),
        title: Bi(
          'Chagres River Excursion to Emberá Drua and Park-Wide Approval Initiated',
          'Excursión por el río Chagres a Emberá Drua e inicio de la aprobación en todo el parque',
        ),
        institutions: Bi(
          'Comunidad de Emberá Drua (Río Chagres, Chagres National Park)',
          'Comunidad de Emberá Drua (Río Chagres, Parque Nacional Chagres)',
        ),
        participants: Bi(
          'Nokó of San Juan Pequení Indígena La Bonga; Nokó of Emberá Drua; Cacique General de Tierras Colectivas Emberá-Wounaan; Chagres Initiative Researchers',
          'Nokó de San Juan Pequení Indígena La Bonga; Nokó de Emberá Drua; Cacique General de Tierras Colectivas Emberá-Wounaan; investigadores de la Iniciativa Chagres',
        ),
        points: <Bi>[
          Bi(
            'River trip to the park\'s most remote Indigenous community',
            'Viaje fluvial a la comunidad indígena más remota del parque',
          ),
          Bi(
            'The Chagres Initiative received initial endorsement from the Nokó of Emberá Drua on behalf of all communities along the Chagres',
            'La Iniciativa Chagres recibió el respaldo inicial del Nokó de Emberá Drua en nombre de todas las comunidades a lo largo del Chagres',
          ),
          Bi(
            'Communities began selecting their representatives to train as community geographers',
            'Las comunidades comenzaron a seleccionar a sus representantes para capacitarse como geógrafos comunitarios',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('July 16–20, 2026', '16–20 de julio de 2026'),
        title: Bi('Institutional Coordination', 'Coordinación institucional'),
        institutions: Bi(
          'Fundación NATURA (Ciudad del Saber, Panama City); U.S. Embassy–Panama (Panama City); MiAmbiente (Panama City)',
          'Fundación NATURA (Ciudad del Saber, Ciudad de Panamá); Embajada de los Estados Unidos en Panamá (Ciudad de Panamá); MiAmbiente (Ciudad de Panamá)',
        ),
        participants: Bi(
          'Director of Projects and project management team, Fundación NATURA; Chagres Initiative Researchers',
          'Director de Proyectos y equipo de gestión de proyectos, Fundación NATURA; investigadores de la Iniciativa Chagres',
        ),
        points: <Bi>[
          Bi(
            'Met with the Fundación NATURA project management team and invited them to join the river trip',
            'Reunión con el equipo de gestión de proyectos de Fundación NATURA, a quienes se invitó a acompañar el viaje fluvial',
          ),
          Bi(
            'Project scope clarified, and participatory research mapping and zoning of land use explained as a basis for resource management. Clarifying that the Chagres Initiative does not do demarcation or legalization of lands',
            'Se aclaró el alcance del proyecto y se explicó el mapeo participativo de investigación y la zonificación del uso de la tierra como base para el manejo de recursos, precisando que la Iniciativa Chagres no realiza demarcación ni legalización de tierras',
          ),
          Bi(
            'Continued correspondence with the U.S. Embassy',
            'Continuó la correspondencia con la Embajada de los Estados Unidos',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('July 14–15, 2026', '14–15 de julio de 2026'),
        title: Bi('Correspondence and Darién Protocols', 'Correspondencia y protocolos para el Darién'),
        institutions: Bi(
          'U.S. Embassy–Panama (Panama City); SENAFRONT (Panama); KU International Programs (Lawrence, Kansas); Center for Latin American and Caribbean Studies (University of Kansas); Tinker Foundation (New York); KU Endowment — LaunchKU (Lawrence, Kansas)',
          'Embajada de los Estados Unidos en Panamá (Ciudad de Panamá); SENAFRONT (Panamá); KU International Programs (Lawrence, Kansas); Centro de Estudios Latinoamericanos y del Caribe (Universidad de Kansas); Fundación Tinker (Nueva York); KU Endowment — LaunchKU (Lawrence, Kansas)',
        ),
        points: <Bi>[
          Bi(
            'U.S. Embassy briefed via email on the project\'s collaborators and funding structure, built on support from KU International Programs, the Center for Latin American and Caribbean Studies, the Tinker Foundation, and the LaunchKU platform of KU Endowment',
            'Se informó por correo electrónico a la Embajada de los Estados Unidos sobre los colaboradores y la estructura de financiamiento del proyecto, sostenido por el apoyo de KU International Programs, el Centro de Estudios Latinoamericanos y del Caribe, la Fundación Tinker y la plataforma LaunchKU de KU Endowment',
          ),
          Bi(
            'With the permission of the Cacique General and the Nokó of San Juan Pequení Indígena La Bonga, the Embassy was invited to the Congreso General de Tierras Colectivas in Manené, Darién (July 31 – August 1), where all 47 communities of the Tierras Colectivas would be represented; the team ultimately decided not to attend',
            'Con el permiso del Cacique General y del Nokó de San Juan Pequení Indígena La Bonga, se invitó a la Embajada al Congreso General de Tierras Colectivas en Manené, Darién (31 de julio – 1 de agosto), donde estarían representadas las 47 comunidades de las Tierras Colectivas; finalmente el equipo decidió no asistir',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('July 13, 2026', '13 de julio de 2026'),
        title: Bi('Working Session at Geo-Indígena', 'Sesión de trabajo en Geo-Indígena'),
        institutions: Bi(
          'Geo-Indígena (Panama City); COONAPIP (Panama City); Despacho Presidencial (Panama City)',
          'Geo-Indígena (Ciudad de Panamá); COONAPIP (Ciudad de Panamá); Despacho Presidencial (Ciudad de Panamá)',
        ),
        participants: Bi(
          'Cacique General de las Tierras Colectivas; Chagres Initiative Researchers',
          'Cacique General de las Tierras Colectivas; investigadores de la Iniciativa Chagres',
        ),
        points: <Bi>[
          Bi(
            'Informational meeting with the Cacique General de las Tierras Colectivas',
            'Reunión informativa con el Cacique General de las Tierras Colectivas',
          ),
          Bi(
            'Spanish translation of research documenting Emberá and Wounaan settlement history in Panama presented to COONAPIP and the Congreso General\'s lawyer by the Chagres Initiative',
            'La Iniciativa Chagres entregó a COONAPIP y al abogado del Congreso General la traducción al español de investigaciones que documentan la historia del poblamiento emberá y wounaan en Panamá',
          ),
          Bi(
            'Contact established with the Despacho Presidencial (Office of the Panamanian President)',
            'Se estableció contacto con el Despacho Presidencial (Presidencia de la República de Panamá)',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('July 11, 2026', '11 de julio de 2026'),
        title: Bi(
          'Local Congress Convenes at San Juan Pequení Indígena La Bonga to Continue the Initiative',
          'El Congreso Local se reúne en San Juan Pequení Indígena La Bonga para continuar la Iniciativa',
        ),
        institutions: Bi(
          'Congreso Local de San Juan Pequení Indígena La Bonga (Chagres National Park); Tierras Colectivas Emberá-Wounaan (Panama)',
          'Congreso Local de San Juan Pequení Indígena La Bonga (Parque Nacional Chagres); Tierras Colectivas Emberá-Wounaan (Panamá)',
        ),
        participants: Bi(
          'Nokó of San Juan Pequení Indígena La Bonga; Cacique General de las Tierras Colectivas; community assembly of San Juan Pequení Indígena La Bonga; Chagres Initiative Researchers',
          'Nokó de San Juan Pequení Indígena La Bonga; Cacique General de las Tierras Colectivas; asamblea comunitaria de San Juan Pequení Indígena La Bonga; investigadores de la Iniciativa Chagres',
        ),
        points: <Bi>[
          Bi(
            'Congreso Local convened with the Cacique General to approve the next phases of the Chagres Initiative',
            'El Congreso Local se reunió con el Cacique General para aprobar las siguientes fases de la Iniciativa Chagres',
          ),
          Bi(
            'The participatory research mapping (PRM) methodology was presented to the community assembly',
            'Se presentó la metodología de mapeo participativo de investigación (MPI) a la asamblea comunitaria',
          ),
          Bi(
            'The community leadership selected its first representatives for training as community geographers',
            'Las autoridades comunitarias seleccionaron a sus primeros representantes para capacitarse como geógrafos comunitarios',
          ),
          Bi(
            'The Cacique General invited the team to the national-level Congreso General de Tierras Colectivas in Manené, Darién',
            'El Cacique General invitó al equipo al Congreso General de Tierras Colectivas, de nivel nacional, en Manené, Darién',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('July 8–10, 2026', '8–10 de julio de 2026'),
        title: Bi('Community and Institutional Groundwork', 'Bases comunitarias e institucionales'),
        institutions: Bi(
          'Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Chagres National Park); University of Panama — Department of Geography (Panama City)',
          'Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Parque Nacional Chagres); Universidad de Panamá — Departamento de Geografía (Ciudad de Panamá)',
        ),
        participants: Bi(
          'Nokó of San Juan Pequení Indígena La Bonga; Chagres Initiative Researchers',
          'Nokó de San Juan Pequení Indígena La Bonga; investigadores de la Iniciativa Chagres',
        ),
        points: <Bi>[
          Bi(
            'Six-hour working session with the Nokó of San Juan Pequení Indígena La Bonga on the PRM process for the Chagres, including the governance of the Tierras Colectivas under Panama\'s Law 72; the Chagres Initiative website presented',
            'Sesión de trabajo de seis horas con el Nokó de San Juan Pequení Indígena La Bonga sobre el proceso de MPI para el Chagres, incluida la gobernanza de las Tierras Colectivas bajo la Ley 72 de Panamá; se presentó el sitio web de la Iniciativa Chagres',
          ),
          Bi(
            'First contact made with the University of Panama Department of Geography and a faculty meeting requested',
            'Primer contacto con el Departamento de Geografía de la Universidad de Panamá y solicitud de reunión con el profesorado',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('July 6–7, 2026', '6–7 de julio de 2026'),
        title: Bi('Summer in the Field Begins', 'Comienza el verano de campo'),
        participants: Bi('Chagres Initiative Researchers', 'Investigadores de la Iniciativa Chagres'),
        points: <Bi>[
          Bi(
            'Research team returned to Panama City for the first full field season',
            'El equipo de investigación regresó a la Ciudad de Panamá para la primera temporada de campo completa',
          ),
          Bi(
            'Planning meetings; visit to the Panama Canal Museum for archival documents',
            'Reuniones de planificación; visita al Museo del Canal de Panamá para consultar documentos de archivo',
          ),
        ],
      ),
    ],
  ),
  TimelineSeason(
    id: '2025',
    title: Bi('2025 Exploratory Geographic Expedition', 'Expedición Geográfica Exploratoria 2025'),
    dates: Bi('June 1 – June 28, 2025', '1 – 28 de junio de 2025'),
    summary: Bi(
      'A month of exploratory fieldwork establishing the community relationships, institutional contacts, and geographic groundwork on which the Chagres Initiative was founded.',
      'Un mes de trabajo de campo exploratorio que estableció las relaciones comunitarias, los contactos institucionales y las bases geográficas sobre las que se fundó la Iniciativa Chagres.',
    ),
    entries: <TimelineEntry>[
      TimelineEntry(
        date: Bi('June 27–28, 2025', '27–28 de junio de 2025'),
        title: Bi('Exploratory Expedition Concludes', 'Concluye la expedición exploratoria'),
        institutions: Bi(
          'Panama Canal Museum Archives (Casco Viejo, Panama City)',
          'Archivos del Museo del Canal de Panamá (Casco Viejo, Ciudad de Panamá)',
        ),
        participants: Bi('Chagres Initiative Researchers', 'Investigadores de la Iniciativa Chagres'),
        points: <Bi>[
          Bi(
            'Final archival work; return travel to Kansas City',
            'Trabajo final de archivo; viaje de regreso a Kansas City',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('June 26, 2025', '26 de junio de 2025'),
        title: Bi('Lake Gatún Biodiversity Visit', 'Visita de biodiversidad al lago Gatún'),
        institutions: Bi('Biological Survey (Lake Gatún)', 'Levantamiento biológico (lago Gatún)'),
        participants: Bi(
          'Biological Survey team; Chagres Initiative Researchers',
          'Equipo del levantamiento biológico; investigadores de la Iniciativa Chagres',
        ),
        points: <Bi>[
          Bi(
            'Day expedition to study the biodiversity of the lake and the waters surrounding Barro Colorado',
            'Expedición de un día para estudiar la biodiversidad del lago y de las aguas que rodean Barro Colorado',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('June 23–25, 2025', '23–25 de junio de 2025'),
        title: Bi(
          'National Institute and Canal Authority Meetings',
          'Reuniones con el Instituto Geográfico Nacional y la Autoridad del Canal',
        ),
        institutions: Bi(
          'Instituto Geográfico Nacional Tommy Guardia (Panama City); Panama Canal Authority (ACP) (Panama City)',
          'Instituto Geográfico Nacional Tommy Guardia (Ciudad de Panamá); Autoridad del Canal de Panamá (ACP) (Ciudad de Panamá)',
        ),
        participants: Bi(
          'Director, Instituto Geográfico Nacional; representatives of the Panama Canal Authority; head librarians, Panama Canal Museum; Chagres Initiative Researchers',
          'Director del Instituto Geográfico Nacional; representantes de la Autoridad del Canal de Panamá; bibliotecarios principales del Museo del Canal de Panamá; investigadores de la Iniciativa Chagres',
        ),
        points: <Bi>[
          Bi('Meeting with the IGN-TG Director', 'Reunión con el director del IGN-TG'),
          Bi(
            'Meeting with Canal Authority management and planning representatives',
            'Reunión con representantes de gestión y planificación de la Autoridad del Canal',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('June 17–22, 2025', '17–22 de junio de 2025'),
        title: Bi(
          'Research, Archival Work, and Regional Site Visits',
          'Investigación, trabajo de archivo y visitas regionales',
        ),
        institutions: Bi(
          'University of Panama (Panama City); Panama Canal Museum (Casco Viejo, Panama City)',
          'Universidad de Panamá (Ciudad de Panamá); Museo del Canal de Panamá (Casco Viejo, Ciudad de Panamá)',
        ),
        participants: Bi('Chagres Initiative Researchers', 'Investigadores de la Iniciativa Chagres'),
        points: <Bi>[
          Bi(
            'Archival scanning of primary sources at the university',
            'Digitalización de fuentes primarias en el archivo de la universidad',
          ),
          Bi(
            'Site visits to the Old Panama ruins and museum and to Taboga Island',
            'Visitas a las ruinas y al museo de Panamá Viejo y a la isla de Taboga',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('June 14–16, 2025', '14–16 de junio de 2025'),
        title: Bi(
          'Reconnaissance of Proposed Río Indio Dam',
          'Reconocimiento de la represa propuesta en Río Indio',
        ),
        participants: Bi('Chagres Initiative Researchers', 'Investigadores de la Iniciativa Chagres'),
        points: <Bi>[
          Bi(
            'Visited Fuerte de San Lorenzo at the mouth of the Río Chagres',
            'Visita al Fuerte de San Lorenzo en la desembocadura del río Chagres',
          ),
          Bi(
            'Boat reconnaissance up the Río Indio to La Encantada/Marañón',
            'Reconocimiento en bote río Indio arriba hasta La Encantada/Marañón',
          ),
          Bi('Observed Panamax locks near Colón', 'Observación de las esclusas Panamax cerca de Colón'),
        ],
      ),
      TimelineEntry(
        date: Bi('June 11–13, 2025', '11–13 de junio de 2025'),
        title: Bi('Library Research', 'Investigación bibliográfica'),
        institutions: Bi(
          'University of Panama (Panama City); Smithsonian Tropical Research Institute (Panama)',
          'Universidad de Panamá (Ciudad de Panamá); Instituto Smithsonian de Investigaciones Tropicales (Panamá)',
        ),
        participants: Bi('Chagres Initiative Researchers', 'Investigadores de la Iniciativa Chagres'),
        points: <Bi>[
          Bi(
            'Library and archival research building the documentary foundation for the project',
            'Investigación bibliográfica y de archivo que construyó la base documental del proyecto',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('June 10, 2025', '10 de junio de 2025'),
        title: Bi(
          'Proposal Meeting and First Signed Agreements',
          'Reunión de propuesta y primeros acuerdos firmados',
        ),
        institutions: Bi(
          'Coordinadora Nacional de Pueblos Indígenas de Panamá (“COONAPIP,” Panama City); Geo-Indígena (Panama City); Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Chagres National Park)',
          'Coordinadora Nacional de Pueblos Indígenas de Panamá (“COONAPIP”, Ciudad de Panamá); Geo-Indígena (Ciudad de Panamá); Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Parque Nacional Chagres)',
        ),
        participants: Bi(
          'Cacique Regional; representatives of COONAPIP and Geo-Indígena; Nokó of San Juan Pequení Indígena La Bonga; Community President of San Juan Pequení Indígena La Bonga; Chagres Initiative Researchers',
          'Cacique Regional; representantes de COONAPIP y Geo-Indígena; Nokó de San Juan Pequení Indígena La Bonga; presidente comunitario de San Juan Pequení Indígena La Bonga; investigadores de la Iniciativa Chagres',
        ),
        points: <Bi>[
          Bi(
            'Project proposal presented to the assembled Indigenous and institutional leadership',
            'Presentación de la propuesta del proyecto ante las autoridades indígenas e institucionales reunidas',
          ),
          Bi(
            'Initial collaboration documents officially signed by the Nokó and the Community President of San Juan Pequení Indígena La Bonga',
            'Firma oficial de los primeros documentos de colaboración por el Nokó y el presidente comunitario de San Juan Pequení Indígena La Bonga',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('June 8–9, 2025', '8–9 de junio de 2025'),
        title: Bi(
          'STRI Visit and Preparation with San Juan Pequení Indígena La Bonga Officials',
          'Visita al STRI y preparación con autoridades de San Juan Pequení Indígena La Bonga',
        ),
        institutions: Bi(
          'Smithsonian Tropical Research Institute (Barro Colorado Island); Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Chagres National Park)',
          'Instituto Smithsonian de Investigaciones Tropicales (isla Barro Colorado); Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Parque Nacional Chagres)',
        ),
        participants: Bi(
          'San Juan Pequení Indígena La Bonga community officials; Chagres Initiative Researchers',
          'Autoridades comunitarias de San Juan Pequení Indígena La Bonga; investigadores de la Iniciativa Chagres',
        ),
        points: <Bi>[
          Bi(
            'Visit and rainforest tour of the Barro Colorado Island research station',
            'Visita y recorrido por la selva de la estación de investigación de la isla Barro Colorado',
          ),
          Bi(
            'Dinner with San Juan Pequení Indígena La Bonga officials ahead of the meeting with the cacique the next day; letter of understanding drafted by the Chagres Initiative research team',
            'Cena con las autoridades de San Juan Pequení Indígena La Bonga antes de la reunión con el cacique al día siguiente; el equipo de investigación de la Iniciativa Chagres redactó una carta de entendimiento',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('June 7, 2025', '7 de junio de 2025'),
        title: Bi(
          'San Juan Pequení Indígena La Bonga Community Meeting on Participatory Research Mapping',
          'Reunión comunitaria en San Juan Pequení Indígena La Bonga sobre el mapeo participativo de investigación',
        ),
        institutions: Bi(
          'Comunidad de San Juan Pequení Indígena La Bonga (Chagres National Park)',
          'Comunidad de San Juan Pequení Indígena La Bonga (Parque Nacional Chagres)',
        ),
        participants: Bi(
          'Nokó of San Juan Pequení Indígena La Bonga; community members of San Juan Pequení Indígena La Bonga; Chagres Initiative Researchers',
          'Nokó de San Juan Pequení Indígena La Bonga; miembros de la comunidad de San Juan Pequení Indígena La Bonga; investigadores de la Iniciativa Chagres',
        ),
        points: <Bi>[
          Bi(
            'Participatory research mapping proposal presented at a formal community meeting',
            'Presentación de la propuesta de mapeo participativo de investigación en una reunión comunitaria formal',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('June 5–6, 2025', '5–6 de junio de 2025'),
        title: Bi('Preparation of Maps and Project Letter', 'Preparación de mapas y carta del proyecto'),
        institutions: Bi(
          'Instituto Geográfico Nacional Tommy Guardia (Panama City)',
          'Instituto Geográfico Nacional Tommy Guardia (Ciudad de Panamá)',
        ),
        participants: Bi('Chagres Initiative Researchers', 'Investigadores de la Iniciativa Chagres'),
        points: <Bi>[
          Bi(
            'Cartographic materials gathered and maps printed for the community meeting',
            'Recopilación de materiales cartográficos e impresión de mapas para la reunión comunitaria',
          ),
          Bi(
            'Formal project letter drafted and printed',
            'Redacción e impresión de la carta formal del proyecto',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('June 3–4, 2025', '3–4 de junio de 2025'),
        title: Bi(
          'First Visit to San Juan Pequení Indígena La Bonga',
          'Primera visita a San Juan Pequení Indígena La Bonga',
        ),
        institutions: Bi(
          'Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Chagres National Park)',
          'Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Parque Nacional Chagres)',
        ),
        participants: Bi(
          'Nokó of San Juan Pequení Indígena La Bonga; Community President of San Juan Pequení Indígena La Bonga; residents of San Juan Pequení Indígena La Bonga; Chagres Initiative Researchers',
          'Nokó de San Juan Pequení Indígena La Bonga; presidente comunitario de San Juan Pequení Indígena La Bonga; residentes de San Juan Pequení Indígena La Bonga; investigadores de la Iniciativa Chagres',
        ),
        points: <Bi>[
          Bi(
            'First visit to the community, traveling by road to Lago Alajuela and by boat upriver',
            'Primera visita a la comunidad, viajando por carretera hasta el lago Alajuela y en bote río arriba',
          ),
          Bi(
            'Meetings with the Nokó, the Community President, and residents; overnight stay in the community',
            'Reuniones con el Nokó, el presidente comunitario y los residentes; pernocta en la comunidad',
          ),
          Bi(
            'First discussions of a possible participatory research mapping partnership',
            'Primeras conversaciones sobre una posible alianza de mapeo participativo de investigación',
          ),
        ],
      ),
      TimelineEntry(
        date: Bi('June 1–2, 2025', '1–2 de junio de 2025'),
        title: Bi('Expedition Begins in Panama City', 'La expedición comienza en la Ciudad de Panamá'),
        institutions: Bi(
          'Instituto Geográfico Nacional Tommy Guardia (Panama City)',
          'Instituto Geográfico Nacional Tommy Guardia (Ciudad de Panamá)',
        ),
        participants: Bi(
          'Panamanian geographers, Instituto Geográfico Nacional Tommy Guardia; Chagres Initiative Researchers',
          'Geógrafos panameños del Instituto Geográfico Nacional Tommy Guardia; investigadores de la Iniciativa Chagres',
        ),
        points: <Bi>[
          Bi(
            'Research team arrives in the Casco Viejo; exploratory plan outlined and research contacts met',
            'El equipo de investigación llega al Casco Viejo; se traza el plan exploratorio y se establecen contactos de investigación',
          ),
          Bi(
            'Visit to the IGN-TG to print maps and meet with Panamanian geographers',
            'Visita al IGN-TG para imprimir mapas y reunirse con geógrafos panameños',
          ),
        ],
      ),
    ],
  ),
];
