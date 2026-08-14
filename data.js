/* Chagres Initiative — Activity Timeline data.
   Each entry is bilingual: { en: "...", es: "..." }.
   To add a new entry, copy an existing block to the TOP of the season's
   `entries` array (newest first) and fill it in. `inst` and `people` may be
   omitted; `points` may be an empty array. */

const TIMELINE = [
  {
    id: "2026",
    title: { en: "2026 Field Season", es: "Temporada de Campo 2026" },
    dates: { en: "July 6 – August 6, 2026", es: "6 de julio – 6 de agosto de 2026" },
    summary: {
      en: "The Chagres Initiative's first full field season: launching the participatory research mapping (PRM) process, securing the approval of every Indigenous community in Chagres National Park and of the Indigenous congresses at the local, regional, and general levels, electing 14 community geographers, and establishing institutional partnerships in Panama and the United States.",
      es: "La primera temporada de campo completa de la Iniciativa Chagres: el inicio del proceso de mapeo participativo de investigación (MPI), la aprobación de todas las comunidades indígenas del Parque Nacional Chagres y de los congresos indígenas en los niveles local, regional y general, la elección de 14 geógrafos comunitarios y el establecimiento de alianzas institucionales en Panamá y los Estados Unidos."
    },
    entries: [
      {
        date: { en: "August 6, 2026", es: "6 de agosto de 2026" },
        title: { en: "Formal Project Agreements Approved", es: "Aprobación de los acuerdos formales del proyecto" },
        inst: {
          en: "Congreso General de Tierras Colectivas Emberá-Wounaan (Panama City); Directiva de la Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Chagres National Park)",
          es: "Congreso General de Tierras Colectivas Emberá-Wounaan (Ciudad de Panamá); Directiva de la Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Parque Nacional Chagres)"
        },
        people: {
          en: "Cacique General de las Tierras Colectivas; Nokó of San Juan Pequení Indígena La Bonga; Chagres Initiative Researchers",
          es: "Cacique General de las Tierras Colectivas; Nokó de San Juan Pequení Indígena La Bonga; investigadores de la Iniciativa Chagres"
        },
        points: [
          {
            en: "Formal documents signed to reaffirm and build upon previous agreements from 2025 to work together with San Juan Pequení Indígena La Bonga and seek financing.",
            es: "Se firmaron documentos formales para reafirmar y ampliar los acuerdos previos de 2025, con el fin de trabajar junto a San Juan Pequení Indígena La Bonga y gestionar financiamiento."
          }
        ]
      },
      {
        date: { en: "August 5, 2026", es: "5 de agosto de 2026" },
        title: { en: "Community Geographer Training Begins", es: "Inicia la capacitación de geógrafos comunitarios" },
        inst: {
          en: "Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Chagres National Park); Tierras Colectivas Emberá-Wounaan (Panama)",
          es: "Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Parque Nacional Chagres); Tierras Colectivas Emberá-Wounaan (Panamá)"
        },
        people: {
          en: "Cacique General de las Tierras Colectivas; Nokó of San Juan Pequení Indígena La Bonga; six community-elected representatives; Chagres Initiative Researchers",
          es: "Cacique General de las Tierras Colectivas; Nokó de San Juan Pequení Indígena La Bonga; seis representantes electos por la comunidad; investigadores de la Iniciativa Chagres"
        },
        points: [
          {
            en: "Initial workshop training six community-elected representatives as “community geographers”",
            es: "Taller inicial de capacitación de seis representantes electos por la comunidad como “geógrafos comunitarios”"
          },
          {
            en: "Individual agreements finalized and signed by each “community geographer”",
            es: "Acuerdos individuales finalizados y firmados por cada “geógrafo comunitario”"
          }
        ]
      },
      {
        date: { en: "August 4, 2026", es: "4 de agosto de 2026" },
        title: { en: "Regional Congress Approves the Chagres Initiative", es: "El Congreso Regional aprueba la Iniciativa Chagres" },
        inst: {
          en: "Todo el Congreso Regional de la Cuenca del Canal de Panamá (Parará Purú, Río Chagres, Chagres National Park)",
          es: "Todo el Congreso Regional de la Cuenca del Canal de Panamá (Parará Purú, Río Chagres, Parque Nacional Chagres)"
        },
        people: {
          en: "Cacique General de la Cuenca del Canal de Panamá y su junta directiva; four Nokós of the Chagres; eight community geographers; members of the community (roughly 20 attendees); Chagres Initiative Researchers",
          es: "Cacique General de la Cuenca del Canal de Panamá y su junta directiva; cuatro Nokós del Chagres; ocho geógrafos comunitarios; miembros de la comunidad (alrededor de 20 asistentes); investigadores de la Iniciativa Chagres"
        },
        points: [
          {
            en: "The Congreso Regional de la Cuenca del Canal de Panamá convened its membership to review and approve the Initiative",
            es: "El Congreso Regional de la Cuenca del Canal de Panamá convocó a sus miembros para revisar y aprobar la Iniciativa"
          },
          {
            en: "Initial workshop training eight community-elected representatives as “community geographers”",
            es: "Taller inicial de capacitación de ocho representantes electos por la comunidad como “geógrafos comunitarios”"
          },
          {
            en: "KU Chagres Initiative Researchers invited to participate in the regional congress's October session",
            es: "Los investigadores de la Iniciativa Chagres de KU fueron invitados a participar en la sesión de octubre del congreso regional"
          }
        ]
      },
      {
        date: { en: "August 2–3, 2026", es: "2–3 de agosto de 2026" },
        title: { en: "Workshop Preparation", es: "Preparación de los talleres" },
        people: {
          en: "Chagres Initiative Researchers",
          es: "Investigadores de la Iniciativa Chagres"
        },
        points: [
          {
            en: "Materials, agendas, and logistics prepared for the initial workshops in the Indigenous communities of Chagres National Park",
            es: "Preparación de materiales, agendas y logística para los talleres iniciales en las comunidades indígenas del Parque Nacional Chagres"
          }
        ]
      },
      {
        date: { en: "August 1, 2026", es: "1 de agosto de 2026" },
        title: { en: "Trans-Isthmus Crossing on the Panama Canal Railway", es: "Travesía transístmica en el Ferrocarril del Canal de Panamá" },
        inst: {
          en: "Maersk Latin America (Panama City); Panama Canal Railway Company (Panama City – Colón)",
          es: "Maersk Latinoamérica (Ciudad de Panamá); Panama Canal Railway Company (Ciudad de Panamá – Colón)"
        },
        people: {
          en: "Chagres Initiative Researchers",
          es: "Investigadores de la Iniciativa Chagres"
        },
        points: [
          {
            en: "Round-trip crossing on the Panama Canal Railway Company as special guests of the Railway President and the President of Maersk for Latin America and the Caribbean.",
            es: "Travesía de ida y vuelta con la Panama Canal Railway Company como invitados especiales del presidente del ferrocarril y del presidente de Maersk para América Latina y el Caribe."
          }
        ]
      },
      {
        date: { en: "July 31, 2026", es: "31 de julio de 2026" },
        title: { en: "Meeting at Maersk Latin America and Caribbean", es: "Reunión en Maersk América Latina y el Caribe" },
        inst: {
          en: "Maersk Latin America and Caribbean (Regional Headquarters, Panama City)",
          es: "Maersk América Latina y el Caribe (sede regional, Ciudad de Panamá)"
        },
        people: {
          en: "President of Maersk Latin America and the Caribbean (University of Kansas graduate); Chagres Initiative Researchers",
          es: "Presidente de Maersk América Latina y el Caribe (egresado de la Universidad de Kansas); investigadores de la Iniciativa Chagres"
        },
        points: []
      },
      {
        date: { en: "July 26–29, 2026", es: "26–29 de julio de 2026" },
        title: { en: "Institutional Outreach and Workshop Design", es: "Gestión institucional y diseño de talleres" },
        inst: {
          en: "Instituto Geográfico Nacional Tommy Guardia (ANATI, Panama City); University of Panama, Department of Geography (Panama City); Panama American Center (Ciudad del Saber); Unidad de Cartografía ISIT-CAR (Panama Canal Authority)",
          es: "Instituto Geográfico Nacional Tommy Guardia (ANATI, Ciudad de Panamá); Universidad de Panamá, Departamento de Geografía (Ciudad de Panamá); Centro Cultural Panameño Norteamericano (Ciudad del Saber); Unidad de Cartografía ISIT-CAR (Autoridad del Canal de Panamá)"
        },
        people: {
          en: "Chagres Initiative Researchers",
          es: "Investigadores de la Iniciativa Chagres"
        },
        points: [
          {
            en: "Formal meeting requests and Initiative details sent to the listed institutions",
            es: "Envío de solicitudes formales de reunión y de información sobre la Iniciativa a las instituciones mencionadas"
          },
          {
            en: "Structuring research design and methodology given Initiative developments",
            es: "Estructuración del diseño de investigación y de la metodología conforme a los avances de la Iniciativa"
          },
          {
            en: "University of Kansas undergraduate researcher joins the team (on a KU Undergraduate Research Award)",
            es: "Una investigadora de pregrado de la Universidad de Kansas se suma al equipo (con una beca KU Undergraduate Research Award)"
          }
        ]
      },
      {
        date: { en: "July 22, 2026", es: "22 de julio de 2026" },
        title: { en: "University of Panama Approves Collaboration", es: "La Universidad de Panamá aprueba la colaboración" },
        inst: {
          en: "University of Panama, Department of Geography (Panama City); Rector's Office (University of Panama)",
          es: "Universidad de Panamá, Departamento de Geografía (Ciudad de Panamá); Rectoría (Universidad de Panamá)"
        },
        people: {
          en: "Nokó of San Juan Pequení Indígena La Bonga; Department of Geography faculty and graduate students; Rector's Office representative; Chagres Initiative Researchers",
          es: "Nokó de San Juan Pequení Indígena La Bonga; profesores y estudiantes de posgrado del Departamento de Geografía; representante de la Rectoría; investigadores de la Iniciativa Chagres"
        },
        points: [
          {
            en: "Presentation of participatory research mapping methodology and past examples in Panama and Central America.",
            es: "Presentación de la metodología de mapeo participativo de investigación y de ejemplos previos en Panamá y Centroamérica."
          },
          {
            en: "The department approved the Chagres Initiative, volunteering two professors, two Master's students, and a cartographer to help train the community geographers",
            es: "El departamento aprobó la Iniciativa Chagres y ofreció dos profesores, dos estudiantes de maestría y un cartógrafo para apoyar la capacitación de los geógrafos comunitarios"
          }
        ]
      },
      {
        date: { en: "July 21, 2026", es: "21 de julio de 2026" },
        title: { en: "Chagres River Excursion to Emberá Drua and Park-Wide Approval Initiated", es: "Excursión por el río Chagres a Emberá Drua e inicio de la aprobación en todo el parque" },
        inst: {
          en: "Comunidad de Emberá Drua (Río Chagres, Chagres National Park)",
          es: "Comunidad de Emberá Drua (Río Chagres, Parque Nacional Chagres)"
        },
        people: {
          en: "Nokó of San Juan Pequení Indígena La Bonga; Nokó of Emberá Drua; Cacique General de Tierras Colectivas Emberá-Wounaan; Chagres Initiative Researchers",
          es: "Nokó de San Juan Pequení Indígena La Bonga; Nokó de Emberá Drua; Cacique General de Tierras Colectivas Emberá-Wounaan; investigadores de la Iniciativa Chagres"
        },
        points: [
          {
            en: "River trip to the park's most remote Indigenous community",
            es: "Viaje fluvial a la comunidad indígena más remota del parque"
          },
          {
            en: "The Chagres Initiative received initial endorsement from the Nokó of Emberá Drua on behalf of all communities along the Chagres",
            es: "La Iniciativa Chagres recibió el respaldo inicial del Nokó de Emberá Drua en nombre de todas las comunidades a lo largo del Chagres"
          },
          {
            en: "Communities began selecting their representatives to train as community geographers",
            es: "Las comunidades comenzaron a seleccionar a sus representantes para capacitarse como geógrafos comunitarios"
          }
        ]
      },
      {
        date: { en: "July 16–20, 2026", es: "16–20 de julio de 2026" },
        title: { en: "Institutional Coordination", es: "Coordinación institucional" },
        inst: {
          en: "Fundación NATURA (Ciudad del Saber, Panama City); U.S. Embassy–Panama (Panama City); MiAmbiente (Panama City)",
          es: "Fundación NATURA (Ciudad del Saber, Ciudad de Panamá); Embajada de los Estados Unidos en Panamá (Ciudad de Panamá); MiAmbiente (Ciudad de Panamá)"
        },
        people: {
          en: "Director of Projects and project management team, Fundación NATURA; Chagres Initiative Researchers",
          es: "Director de Proyectos y equipo de gestión de proyectos, Fundación NATURA; investigadores de la Iniciativa Chagres"
        },
        points: [
          {
            en: "Met with the Fundación NATURA project management team and invited them to join the river trip",
            es: "Reunión con el equipo de gestión de proyectos de Fundación NATURA, a quienes se invitó a acompañar el viaje fluvial"
          },
          {
            en: "Project scope clarified, and participatory research mapping and zoning of land use explained as a basis for resource management. Clarifying that the Chagres Initiative does not do demarcation or legalization of lands",
            es: "Se aclaró el alcance del proyecto y se explicó el mapeo participativo de investigación y la zonificación del uso de la tierra como base para el manejo de recursos, precisando que la Iniciativa Chagres no realiza demarcación ni legalización de tierras"
          },
          {
            en: "Continued correspondence with the U.S. Embassy",
            es: "Continuó la correspondencia con la Embajada de los Estados Unidos"
          }
        ]
      },
      {
        date: { en: "July 14–15, 2026", es: "14–15 de julio de 2026" },
        title: { en: "Correspondence and Darién Protocols", es: "Correspondencia y protocolos para el Darién" },
        inst: {
          en: "U.S. Embassy–Panama (Panama City); SENAFRONT (Panama); KU International Programs (Lawrence, Kansas); Center for Latin American and Caribbean Studies (University of Kansas); Tinker Foundation (New York); KU Endowment — LaunchKU (Lawrence, Kansas)",
          es: "Embajada de los Estados Unidos en Panamá (Ciudad de Panamá); SENAFRONT (Panamá); KU International Programs (Lawrence, Kansas); Centro de Estudios Latinoamericanos y del Caribe (Universidad de Kansas); Fundación Tinker (Nueva York); KU Endowment — LaunchKU (Lawrence, Kansas)"
        },
        points: [
          {
            en: "U.S. Embassy briefed via email on the project's collaborators and funding structure, built on support from KU International Programs, the Center for Latin American and Caribbean Studies, the Tinker Foundation, and the LaunchKU platform of KU Endowment",
            es: "Se informó por correo electrónico a la Embajada de los Estados Unidos sobre los colaboradores y la estructura de financiamiento del proyecto, sostenido por el apoyo de KU International Programs, el Centro de Estudios Latinoamericanos y del Caribe, la Fundación Tinker y la plataforma LaunchKU de KU Endowment"
          },
          {
            en: "With the permission of the Cacique General and the Nokó of San Juan Pequení Indígena La Bonga, the Embassy was invited to the Congreso General de Tierras Colectivas in Manené, Darién (July 31 – August 1), where all 47 communities of the Tierras Colectivas would be represented; the team ultimately decided not to attend",
            es: "Con el permiso del Cacique General y del Nokó de San Juan Pequení Indígena La Bonga, se invitó a la Embajada al Congreso General de Tierras Colectivas en Manené, Darién (31 de julio – 1 de agosto), donde estarían representadas las 47 comunidades de las Tierras Colectivas; finalmente el equipo decidió no asistir"
          }
        ]
      },
      {
        date: { en: "July 13, 2026", es: "13 de julio de 2026" },
        title: { en: "Working Session at Geo-Indígena", es: "Sesión de trabajo en Geo-Indígena" },
        inst: {
          en: "Geo-Indígena (Panama City); COONAPIP (Panama City); Despacho Presidencial (Panama City)",
          es: "Geo-Indígena (Ciudad de Panamá); COONAPIP (Ciudad de Panamá); Despacho Presidencial (Ciudad de Panamá)"
        },
        people: {
          en: "Cacique General de las Tierras Colectivas; Chagres Initiative Researchers",
          es: "Cacique General de las Tierras Colectivas; investigadores de la Iniciativa Chagres"
        },
        points: [
          {
            en: "Informational meeting with the Cacique General de las Tierras Colectivas",
            es: "Reunión informativa con el Cacique General de las Tierras Colectivas"
          },
          {
            en: "Spanish translation of research documenting Emberá and Wounaan settlement history in Panama presented to COONAPIP and the Congreso General's lawyer by the Chagres Initiative",
            es: "La Iniciativa Chagres entregó a COONAPIP y al abogado del Congreso General la traducción al español de investigaciones que documentan la historia del poblamiento emberá y wounaan en Panamá"
          },
          {
            en: "Contact established with the Despacho Presidencial (Office of the Panamanian President)",
            es: "Se estableció contacto con el Despacho Presidencial (Presidencia de la República de Panamá)"
          }
        ]
      },
      {
        date: { en: "July 11, 2026", es: "11 de julio de 2026" },
        title: { en: "Local Congress Convenes at San Juan Pequení Indígena La Bonga to Continue the Initiative", es: "El Congreso Local se reúne en San Juan Pequení Indígena La Bonga para continuar la Iniciativa" },
        inst: {
          en: "Congreso Local de San Juan Pequení Indígena La Bonga (Chagres National Park); Tierras Colectivas Emberá-Wounaan (Panama)",
          es: "Congreso Local de San Juan Pequení Indígena La Bonga (Parque Nacional Chagres); Tierras Colectivas Emberá-Wounaan (Panamá)"
        },
        people: {
          en: "Nokó of San Juan Pequení Indígena La Bonga; Cacique General de las Tierras Colectivas; community assembly of San Juan Pequení Indígena La Bonga; Chagres Initiative Researchers",
          es: "Nokó de San Juan Pequení Indígena La Bonga; Cacique General de las Tierras Colectivas; asamblea comunitaria de San Juan Pequení Indígena La Bonga; investigadores de la Iniciativa Chagres"
        },
        points: [
          {
            en: "Congreso Local convened with the Cacique General to approve the next phases of the Chagres Initiative",
            es: "El Congreso Local se reunió con el Cacique General para aprobar las siguientes fases de la Iniciativa Chagres"
          },
          {
            en: "The participatory research mapping (PRM) methodology was presented to the community assembly",
            es: "Se presentó la metodología de mapeo participativo de investigación (MPI) a la asamblea comunitaria"
          },
          {
            en: "The community leadership selected its first representatives for training as community geographers",
            es: "Las autoridades comunitarias seleccionaron a sus primeros representantes para capacitarse como geógrafos comunitarios"
          },
          {
            en: "The Cacique General invited the team to the national-level Congreso General de Tierras Colectivas in Manené, Darién",
            es: "El Cacique General invitó al equipo al Congreso General de Tierras Colectivas, de nivel nacional, en Manené, Darién"
          }
        ]
      },
      {
        date: { en: "July 8–10, 2026", es: "8–10 de julio de 2026" },
        title: { en: "Community and Institutional Groundwork", es: "Bases comunitarias e institucionales" },
        inst: {
          en: "Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Chagres National Park); University of Panama — Department of Geography (Panama City)",
          es: "Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Parque Nacional Chagres); Universidad de Panamá — Departamento de Geografía (Ciudad de Panamá)"
        },
        people: {
          en: "Nokó of San Juan Pequení Indígena La Bonga; Chagres Initiative Researchers",
          es: "Nokó de San Juan Pequení Indígena La Bonga; investigadores de la Iniciativa Chagres"
        },
        points: [
          {
            en: "Six-hour working session with the Nokó of San Juan Pequení Indígena La Bonga on the PRM process for the Chagres, including the governance of the Tierras Colectivas under Panama's Law 72; the Chagres Initiative website presented",
            es: "Sesión de trabajo de seis horas con el Nokó de San Juan Pequení Indígena La Bonga sobre el proceso de MPI para el Chagres, incluida la gobernanza de las Tierras Colectivas bajo la Ley 72 de Panamá; se presentó el sitio web de la Iniciativa Chagres"
          },
          {
            en: "First contact made with the University of Panama Department of Geography and a faculty meeting requested",
            es: "Primer contacto con el Departamento de Geografía de la Universidad de Panamá y solicitud de reunión con el profesorado"
          }
        ]
      },
      {
        date: { en: "July 6–7, 2026", es: "6–7 de julio de 2026" },
        title: { en: "Summer in the Field Begins", es: "Comienza el verano de campo" },
        people: {
          en: "Chagres Initiative Researchers",
          es: "Investigadores de la Iniciativa Chagres"
        },
        points: [
          {
            en: "Research team returned to Panama City for the first full field season",
            es: "El equipo de investigación regresó a la Ciudad de Panamá para la primera temporada de campo completa"
          },
          {
            en: "Planning meetings; visit to the Panama Canal Museum for archival documents",
            es: "Reuniones de planificación; visita al Museo del Canal de Panamá para consultar documentos de archivo"
          }
        ]
      }
    ]
  },
  {
    id: "2025",
    title: { en: "2025 Exploratory Geographic Expedition", es: "Expedición Geográfica Exploratoria 2025" },
    dates: { en: "June 1 – June 28, 2025", es: "1 – 28 de junio de 2025" },
    summary: {
      en: "A month of exploratory fieldwork establishing the community relationships, institutional contacts, and geographic groundwork on which the Chagres Initiative was founded.",
      es: "Un mes de trabajo de campo exploratorio que estableció las relaciones comunitarias, los contactos institucionales y las bases geográficas sobre las que se fundó la Iniciativa Chagres."
    },
    entries: [
      {
        date: { en: "June 27–28, 2025", es: "27–28 de junio de 2025" },
        title: { en: "Exploratory Expedition Concludes", es: "Concluye la expedición exploratoria" },
        inst: {
          en: "Panama Canal Museum Archives (Casco Viejo, Panama City)",
          es: "Archivos del Museo del Canal de Panamá (Casco Viejo, Ciudad de Panamá)"
        },
        people: { en: "Chagres Initiative Researchers", es: "Investigadores de la Iniciativa Chagres" },
        points: [
          { en: "Final archival work; return travel to Kansas City", es: "Trabajo final de archivo; viaje de regreso a Kansas City" }
        ]
      },
      {
        date: { en: "June 26, 2025", es: "26 de junio de 2025" },
        title: { en: "Lake Gatún Biodiversity Visit", es: "Visita de biodiversidad al lago Gatún" },
        inst: { en: "Biological Survey (Lake Gatún)", es: "Levantamiento biológico (lago Gatún)" },
        people: {
          en: "Biological Survey team; Chagres Initiative Researchers",
          es: "Equipo del levantamiento biológico; investigadores de la Iniciativa Chagres"
        },
        points: [
          {
            en: "Day expedition to study the biodiversity of the lake and the waters surrounding Barro Colorado",
            es: "Expedición de un día para estudiar la biodiversidad del lago y de las aguas que rodean Barro Colorado"
          }
        ]
      },
      {
        date: { en: "June 23–25, 2025", es: "23–25 de junio de 2025" },
        title: { en: "National Institute and Canal Authority Meetings", es: "Reuniones con el Instituto Geográfico Nacional y la Autoridad del Canal" },
        inst: {
          en: "Instituto Geográfico Nacional Tommy Guardia (Panama City); Panama Canal Authority (ACP) (Panama City)",
          es: "Instituto Geográfico Nacional Tommy Guardia (Ciudad de Panamá); Autoridad del Canal de Panamá (ACP) (Ciudad de Panamá)"
        },
        people: {
          en: "Director, Instituto Geográfico Nacional; representatives of the Panama Canal Authority; head librarians, Panama Canal Museum; Chagres Initiative Researchers",
          es: "Director del Instituto Geográfico Nacional; representantes de la Autoridad del Canal de Panamá; bibliotecarios principales del Museo del Canal de Panamá; investigadores de la Iniciativa Chagres"
        },
        points: [
          { en: "Meeting with the IGN-TG Director", es: "Reunión con el director del IGN-TG" },
          {
            en: "Meeting with Canal Authority management and planning representatives",
            es: "Reunión con representantes de gestión y planificación de la Autoridad del Canal"
          }
        ]
      },
      {
        date: { en: "June 17–22, 2025", es: "17–22 de junio de 2025" },
        title: { en: "Research, Archival Work, and Regional Site Visits", es: "Investigación, trabajo de archivo y visitas regionales" },
        inst: {
          en: "University of Panama (Panama City); Panama Canal Museum (Casco Viejo, Panama City)",
          es: "Universidad de Panamá (Ciudad de Panamá); Museo del Canal de Panamá (Casco Viejo, Ciudad de Panamá)"
        },
        people: { en: "Chagres Initiative Researchers", es: "Investigadores de la Iniciativa Chagres" },
        points: [
          { en: "Archival scanning of primary sources at the university", es: "Digitalización de fuentes primarias en el archivo de la universidad" },
          { en: "Site visits to the Old Panama ruins and museum and to Taboga Island", es: "Visitas a las ruinas y al museo de Panamá Viejo y a la isla de Taboga" }
        ]
      },
      {
        date: { en: "June 14–16, 2025", es: "14–16 de junio de 2025" },
        title: { en: "Reconnaissance of Proposed Río Indio Dam", es: "Reconocimiento de la represa propuesta en Río Indio" },
        people: { en: "Chagres Initiative Researchers", es: "Investigadores de la Iniciativa Chagres" },
        points: [
          { en: "Visited Fuerte de San Lorenzo at the mouth of the Río Chagres", es: "Visita al Fuerte de San Lorenzo en la desembocadura del río Chagres" },
          { en: "Boat reconnaissance up the Río Indio to La Encantada/Marañón", es: "Reconocimiento en bote río Indio arriba hasta La Encantada/Marañón" },
          { en: "Observed Panamax locks near Colón", es: "Observación de las esclusas Panamax cerca de Colón" }
        ]
      },
      {
        date: { en: "June 11–13, 2025", es: "11–13 de junio de 2025" },
        title: { en: "Library Research", es: "Investigación bibliográfica" },
        inst: {
          en: "University of Panama (Panama City); Smithsonian Tropical Research Institute (Panama)",
          es: "Universidad de Panamá (Ciudad de Panamá); Instituto Smithsonian de Investigaciones Tropicales (Panamá)"
        },
        people: { en: "Chagres Initiative Researchers", es: "Investigadores de la Iniciativa Chagres" },
        points: [
          {
            en: "Library and archival research building the documentary foundation for the project",
            es: "Investigación bibliográfica y de archivo que construyó la base documental del proyecto"
          }
        ]
      },
      {
        date: { en: "June 10, 2025", es: "10 de junio de 2025" },
        title: { en: "Proposal Meeting and First Signed Agreements", es: "Reunión de propuesta y primeros acuerdos firmados" },
        inst: {
          en: "Coordinadora Nacional de Pueblos Indígenas de Panamá (“COONAPIP,” Panama City); Geo-Indígena (Panama City); Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Chagres National Park)",
          es: "Coordinadora Nacional de Pueblos Indígenas de Panamá (“COONAPIP”, Ciudad de Panamá); Geo-Indígena (Ciudad de Panamá); Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Parque Nacional Chagres)"
        },
        people: {
          en: "Cacique Regional; representatives of COONAPIP and Geo-Indígena; Nokó of San Juan Pequení Indígena La Bonga; Community President of San Juan Pequení Indígena La Bonga; Chagres Initiative Researchers",
          es: "Cacique Regional; representantes de COONAPIP y Geo-Indígena; Nokó de San Juan Pequení Indígena La Bonga; presidente comunitario de San Juan Pequení Indígena La Bonga; investigadores de la Iniciativa Chagres"
        },
        points: [
          {
            en: "Project proposal presented to the assembled Indigenous and institutional leadership",
            es: "Presentación de la propuesta del proyecto ante las autoridades indígenas e institucionales reunidas"
          },
          {
            en: "Initial collaboration documents officially signed by the Nokó and the Community President of San Juan Pequení Indígena La Bonga",
            es: "Firma oficial de los primeros documentos de colaboración por el Nokó y el presidente comunitario de San Juan Pequení Indígena La Bonga"
          }
        ]
      },
      {
        date: { en: "June 8–9, 2025", es: "8–9 de junio de 2025" },
        title: { en: "STRI Visit and Preparation with San Juan Pequení Indígena La Bonga Officials", es: "Visita al STRI y preparación con autoridades de San Juan Pequení Indígena La Bonga" },
        inst: {
          en: "Smithsonian Tropical Research Institute (Barro Colorado Island); Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Chagres National Park)",
          es: "Instituto Smithsonian de Investigaciones Tropicales (isla Barro Colorado); Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Parque Nacional Chagres)"
        },
        people: {
          en: "San Juan Pequení Indígena La Bonga community officials; Chagres Initiative Researchers",
          es: "Autoridades comunitarias de San Juan Pequení Indígena La Bonga; investigadores de la Iniciativa Chagres"
        },
        points: [
          {
            en: "Visit and rainforest tour of the Barro Colorado Island research station",
            es: "Visita y recorrido por la selva de la estación de investigación de la isla Barro Colorado"
          },
          {
            en: "Dinner with San Juan Pequení Indígena La Bonga officials ahead of the meeting with the cacique the next day; letter of understanding drafted by the Chagres Initiative research team",
            es: "Cena con las autoridades de San Juan Pequení Indígena La Bonga antes de la reunión con el cacique al día siguiente; el equipo de investigación de la Iniciativa Chagres redactó una carta de entendimiento"
          }
        ]
      },
      {
        date: { en: "June 7, 2025", es: "7 de junio de 2025" },
        title: { en: "San Juan Pequení Indígena La Bonga Community Meeting on Participatory Research Mapping", es: "Reunión comunitaria en San Juan Pequení Indígena La Bonga sobre el mapeo participativo de investigación" },
        inst: {
          en: "Comunidad de San Juan Pequení Indígena La Bonga (Chagres National Park)",
          es: "Comunidad de San Juan Pequení Indígena La Bonga (Parque Nacional Chagres)"
        },
        people: {
          en: "Nokó of San Juan Pequení Indígena La Bonga; community members of San Juan Pequení Indígena La Bonga; Chagres Initiative Researchers",
          es: "Nokó de San Juan Pequení Indígena La Bonga; miembros de la comunidad de San Juan Pequení Indígena La Bonga; investigadores de la Iniciativa Chagres"
        },
        points: [
          {
            en: "Participatory research mapping proposal presented at a formal community meeting",
            es: "Presentación de la propuesta de mapeo participativo de investigación en una reunión comunitaria formal"
          }
        ]
      },
      {
        date: { en: "June 5–6, 2025", es: "5–6 de junio de 2025" },
        title: { en: "Preparation of Maps and Project Letter", es: "Preparación de mapas y carta del proyecto" },
        inst: {
          en: "Instituto Geográfico Nacional Tommy Guardia (Panama City)",
          es: "Instituto Geográfico Nacional Tommy Guardia (Ciudad de Panamá)"
        },
        people: { en: "Chagres Initiative Researchers", es: "Investigadores de la Iniciativa Chagres" },
        points: [
          {
            en: "Cartographic materials gathered and maps printed for the community meeting",
            es: "Recopilación de materiales cartográficos e impresión de mapas para la reunión comunitaria"
          },
          { en: "Formal project letter drafted and printed", es: "Redacción e impresión de la carta formal del proyecto" }
        ]
      },
      {
        date: { en: "June 3–4, 2025", es: "3–4 de junio de 2025" },
        title: { en: "First Visit to San Juan Pequení Indígena La Bonga", es: "Primera visita a San Juan Pequení Indígena La Bonga" },
        inst: {
          en: "Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Chagres National Park)",
          es: "Comunidad de San Juan Pequení Indígena La Bonga (Río Pequení, Parque Nacional Chagres)"
        },
        people: {
          en: "Nokó of San Juan Pequení Indígena La Bonga; Community President of San Juan Pequení Indígena La Bonga; residents of San Juan Pequení Indígena La Bonga; Chagres Initiative Researchers",
          es: "Nokó de San Juan Pequení Indígena La Bonga; presidente comunitario de San Juan Pequení Indígena La Bonga; residentes de San Juan Pequení Indígena La Bonga; investigadores de la Iniciativa Chagres"
        },
        points: [
          {
            en: "First visit to the community, traveling by road to Lago Alajuela and by boat upriver",
            es: "Primera visita a la comunidad, viajando por carretera hasta el lago Alajuela y en bote río arriba"
          },
          {
            en: "Meetings with the Nokó, the Community President, and residents; overnight stay in the community",
            es: "Reuniones con el Nokó, el presidente comunitario y los residentes; pernocta en la comunidad"
          },
          {
            en: "First discussions of a possible participatory research mapping partnership",
            es: "Primeras conversaciones sobre una posible alianza de mapeo participativo de investigación"
          }
        ]
      },
      {
        date: { en: "June 1–2, 2025", es: "1–2 de junio de 2025" },
        title: { en: "Expedition Begins in Panama City", es: "La expedición comienza en la Ciudad de Panamá" },
        inst: {
          en: "Instituto Geográfico Nacional Tommy Guardia (Panama City)",
          es: "Instituto Geográfico Nacional Tommy Guardia (Ciudad de Panamá)"
        },
        people: {
          en: "Panamanian geographers, Instituto Geográfico Nacional Tommy Guardia; Chagres Initiative Researchers",
          es: "Geógrafos panameños del Instituto Geográfico Nacional Tommy Guardia; investigadores de la Iniciativa Chagres"
        },
        points: [
          {
            en: "Research team arrives in the Casco Viejo; exploratory plan outlined and research contacts met",
            es: "El equipo de investigación llega al Casco Viejo; se traza el plan exploratorio y se establecen contactos de investigación"
          },
          {
            en: "Visit to the IGN-TG to print maps and meet with Panamanian geographers",
            es: "Visita al IGN-TG para imprimir mapas y reunirse con geógrafos panameños"
          }
        ]
      }
    ]
  }
];
