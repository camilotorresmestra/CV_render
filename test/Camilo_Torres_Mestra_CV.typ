
#import "@preview/fontawesome:0.5.0": fa-icon

#let name = "Camilo Torres Mestra"
#let locale-catalog-page-numbering-style = context { "Camilo Torres Mestra - Page " + str(here().page()) + " of " + str(counter(page).final().first()) + "" }
#let locale-catalog-last-updated-date-style = "Last updated in Feb 2025"
#let locale-catalog-language = "en"
#let design-page-size = "us-letter"
#let design-section-titles-font-size = 1.2em
#let design-colors-text = rgb(0, 0, 0)
#let design-colors-section-titles = rgb(0, 0, 0)
#let design-colors-last-updated-date-and-page-numbering = rgb(128, 128, 128)
#let design-colors-name = rgb(0, 0, 0)
#let design-colors-connections = rgb(0, 0, 0)
#let design-colors-links = rgb(0, 0, 0)
#let design-section-titles-font-family = "XCharter"
#let design-section-titles-bold = true
#let design-section-titles-line-thickness = 0.5pt
#let design-section-titles-font-size = 1.2em
#let design-section-titles-type = "with-parial-line"
#let design-section-titles-vertical-space-above = 0.55cm
#let design-section-titles-vertical-space-below = 0.45cm
#let design-section-titles-small-caps = false
#let design-links-use-external-link-icon = false
#let design-text-font-size = 10pt
#let design-text-leading = 0.6em
#let design-text-font-family = "XCharter"
#let design-text-alignment = "justified"
#let design-text-date-and-location-column-alignment = right
#let design-header-photo-width = 3.5cm
#let design-header-use-icons-for-connections = false
#let design-header-name-font-family = "XCharter"
#let design-header-name-font-size = 25pt
#let design-header-name-bold = false
#let design-header-connections-font-family = "XCharter"
#let design-header-vertical-space-between-name-and-connections = 0.7cm
#let design-header-vertical-space-between-connections-and-first-section = 0.7cm
#let design-header-use-icons-for-connections = false
#let design-header-horizontal-space-between-connections = 0.4cm
#let design-header-separator-between-connections = "|"
#let design-header-alignment = center
#let design-highlights-summary-left-margin = 0cm
#let design-highlights-bullet = "•"
#let design-highlights-top-margin = 0.25cm
#let design-highlights-left-margin = 0cm
#let design-highlights-vertical-space-between-highlights = 0.21cm
#let design-highlights-horizontal-space-between-bullet-and-highlights = 0.3em
#let design-entries-vertical-space-between-entries = 0.4cm
#let design-entries-date-and-location-width = 4.15cm
#let design-entries-allow-page-break-in-entries = false
#let design-entries-horizontal-space-between-columns = 0.1cm
#let design-entries-left-and-right-margin = 0cm
#let design-page-top-margin = 2cm
#let design-page-bottom-margin = 2cm
#let design-page-left-margin = 2cm
#let design-page-right-margin = 2cm
#let design-page-show-last-updated-date = false
#let design-page-show-page-numbering = false
#let design-links-underline = true
#let design-entry-types-education-entry-degree-column-width = 1cm
#let date = datetime.today()

// Metadata:
#set document(author: name, title: name + "'s CV", date: date)

// Page settings:
#set page(
  margin: (
    top: design-page-top-margin,
    bottom: design-page-bottom-margin,
    left: design-page-left-margin,
    right: design-page-right-margin,
  ),
  paper: design-page-size,
  footer: if design-page-show-page-numbering {
    text(
      fill: design-colors-last-updated-date-and-page-numbering,
      align(center, [_#locale-catalog-page-numbering-style _]),
      size: 0.9em,
    )
  } else {
    none
  },
  footer-descent: 0% - 0.3em + design-page-bottom-margin / 2,
)
// Text settings:
#let justify
#let hyphenate
#if design-text-alignment == "justified" {
  justify = true
  hyphenate = true
} else if design-text-alignment == "left" {
  justify = false
  hyphenate = false
} else if design-text-alignment == "justified-with-no-hyphenation" {
  justify = true
  hyphenate = false
}
#set text(
  font: design-text-font-family,
  size: design-text-font-size,
  lang: locale-catalog-language,
  hyphenate: hyphenate,
  fill: design-colors-text,
  // Disable ligatures for better ATS compatibility:
  ligatures: true,
)
#set par(
  spacing: 0pt,
  leading: design-text-leading,
  justify: justify,
)
#set enum(
  spacing: design-entries-vertical-space-between-entries,
)

// Highlights settings:
#let highlights(..content) = {
  list(
    ..content,
    marker: design-highlights-bullet,
    spacing: design-highlights-vertical-space-between-highlights,
    indent: design-highlights-left-margin,
    body-indent: design-highlights-horizontal-space-between-bullet-and-highlights,
  )
}
#show list: set list(
  marker: design-highlights-bullet,
  spacing: 0pt,
  indent: 0pt,
  body-indent: design-highlights-horizontal-space-between-bullet-and-highlights,
)

// Entry utilities:
#let three-col(
  left-column-width: 1fr,
  middle-column-width: 1fr,
  right-column-width: design-entries-date-and-location-width,
  left-content: "",
  middle-content: "",
  right-content: "",
  alignments: (auto, auto, auto),
) = [
  #block(
    grid(
      columns: (left-column-width, middle-column-width, right-column-width),
      column-gutter: design-entries-horizontal-space-between-columns,
      align: alignments,
      ([#set par(spacing: design-text-leading); #left-content]),
      ([#set par(spacing: design-text-leading); #middle-content]),
      ([#set par(spacing: design-text-leading); #right-content]),
    ),
    breakable: true,
    width: 100%,
  )
]

#let two-col(
  left-column-width: 1fr,
  right-column-width: design-entries-date-and-location-width,
  left-content: "",
  right-content: "",
  alignments: (auto, auto),
  column-gutter: design-entries-horizontal-space-between-columns,
) = [
  #block(
    grid(
      columns: (left-column-width, right-column-width),
      column-gutter: column-gutter,
      align: alignments,
      ([#set par(spacing: design-text-leading); #left-content]),
      ([#set par(spacing: design-text-leading); #right-content]),
    ),
    breakable: true,
    width: 100%,
  )
]

// Main heading settings:
#let header-font-weight
#if design-header-name-bold {
  header-font-weight = 700
} else {
  header-font-weight = 400
}
#show heading.where(level: 1): it => [
  #set par(spacing: 0pt)
  #set align(design-header-alignment)
  #set text(
    font: design-header-name-font-family,
    weight: header-font-weight,
    size: design-header-name-font-size,
    fill: design-colors-name,
  )
  #it.body
  // Vertical space after the name
  #v(design-header-vertical-space-between-name-and-connections)
]

#let section-title-font-weight
#if design-section-titles-bold {
  section-title-font-weight = 700
} else {
  section-title-font-weight = 400
}

#show heading.where(level: 2): it => [
  #set align(left)
  #set text(size: (1em / 1.2)) // reset
  #set text(
    font: design-section-titles-font-family,
    size: (design-section-titles-font-size),
    weight: section-title-font-weight,
    fill: design-colors-section-titles,
  )
  #let section-title = (
    if design-section-titles-small-caps [
      #smallcaps(it.body)
    ] else [
      #it.body
    ]
  )
  // Vertical space above the section title
  #v(design-section-titles-vertical-space-above, weak: true)
  #block(
    breakable: false,
    width: 100%,
    [
      #if design-section-titles-type == "moderncv" [
        #two-col(
          alignments: (right, left),
          left-column-width: design-entries-date-and-location-width,
          right-column-width: 1fr,
          left-content: [
            #align(horizon, box(width: 1fr, height: design-section-titles-line-thickness, fill: design-colors-section-titles))
          ],
          right-content: [
            #section-title
          ]
        )

      ] else [
        #box(
          [
            #section-title
            #if design-section-titles-type == "with-parial-line" [
              #box(width: 1fr, height: design-section-titles-line-thickness, fill: design-colors-section-titles)
            ] else if design-section-titles-type == "with-full-line" [

              #v(design-text-font-size * 0.4)
              #box(width: 1fr, height: design-section-titles-line-thickness, fill: design-colors-section-titles)
            ]
          ]
        )
      ]
     ] + v(1em),
  )
  #v(-1em)
  // Vertical space after the section title
  #v(design-section-titles-vertical-space-below - 0.5em)
]

// Links:
#let original-link = link
#let link(url, body) = {
  body = [#if design-links-underline [#underline(body)] else [#body]]
  body = [#if design-links-use-external-link-icon [#body#h(design-text-font-size/4)#box(
        fa-icon("external-link", size: 0.7em),
        baseline: -10%,
      )] else [#body]]
  body = [#set text(fill: design-colors-links);#body]
  original-link(url, body)
}

// Last updated date text:
#if design-page-show-last-updated-date {
  let dx
  if design-section-titles-type == "moderncv" {
    dx = 0cm
  } else {
    dx = -design-entries-left-and-right-margin
  }
  place(
    top + right,
    dy: -design-page-top-margin / 2,
    dx: dx,
    text(
      [_#locale-catalog-last-updated-date-style _],
      fill: design-colors-last-updated-date-and-page-numbering,
      size: 0.9em,
    ),
  )
}

#let connections(connections-list) = context {
  set text(fill: design-colors-connections, font: design-header-connections-font-family)
  set par(leading: design-text-leading*1.7, justify: false)
  let list-of-connections = ()
  let separator = (
    h(design-header-horizontal-space-between-connections / 2, weak: true)
      + design-header-separator-between-connections
      + h(design-header-horizontal-space-between-connections / 2, weak: true)
  )
  let starting-index = 0
  while (starting-index < connections-list.len()) {
    let left-sum-right-margin
    if type(page.margin) == "dictionary" {
      left-sum-right-margin = page.margin.left + page.margin.right
    } else {
      left-sum-right-margin = page.margin * 4
    }

    let ending-index = starting-index + 1
    while (
      measure(connections-list.slice(starting-index, ending-index).join(separator)).width
        < page.width - left-sum-right-margin
    ) {
      ending-index = ending-index + 1
      if ending-index > connections-list.len() {
        break
      }
    }
    if ending-index > connections-list.len() {
      ending-index = connections-list.len()
    }
    list-of-connections.push(connections-list.slice(starting-index, ending-index).join(separator))
    starting-index = ending-index
  }
  align(list-of-connections.join(linebreak()), design-header-alignment)
  v(design-header-vertical-space-between-connections-and-first-section - design-section-titles-vertical-space-above)
}

#let three-col-entry(
  left-column-width: 1fr,
  right-column-width: design-entries-date-and-location-width,
  left-content: "",
  middle-content: "",
  right-content: "",
  alignments: (left, auto, right),
) = (
  if design-section-titles-type == "moderncv" [
    #three-col(
      left-column-width: right-column-width,
      middle-column-width: left-column-width,
      right-column-width: 1fr,
      left-content: right-content,
      middle-content: [
        #block(
          [
            #left-content
          ],
          inset: (
            left: design-entries-left-and-right-margin,
            right: design-entries-left-and-right-margin,
          ),
          breakable: design-entries-allow-page-break-in-entries,
          width: 100%,
        )
      ],
      right-content: middle-content,
      alignments: (design-text-date-and-location-column-alignment, left, auto),
    )
  ] else [
    #block(
      [
        #three-col(
          left-column-width: left-column-width,
          right-column-width: right-column-width,
          left-content: left-content,
          middle-content: middle-content,
          right-content: right-content,
          alignments: alignments,
        )
      ],
      inset: (
        left: design-entries-left-and-right-margin,
        right: design-entries-left-and-right-margin,
      ),
      breakable: design-entries-allow-page-break-in-entries,
      width: 100%,
    )
  ]
)

#let two-col-entry(
  left-column-width: 1fr,
  right-column-width: design-entries-date-and-location-width,
  left-content: "",
  right-content: "",
  alignments: (auto, design-text-date-and-location-column-alignment),
  column-gutter: design-entries-horizontal-space-between-columns,
) = (
  if design-section-titles-type == "moderncv" [
    #two-col(
      left-column-width: right-column-width,
      right-column-width: left-column-width,
      left-content: right-content,
      right-content: [
        #block(
          [
            #left-content
          ],
          inset: (
            left: design-entries-left-and-right-margin,
            right: design-entries-left-and-right-margin,
          ),
          breakable: design-entries-allow-page-break-in-entries,
          width: 100%,
        )
      ],
      alignments: (design-text-date-and-location-column-alignment, auto),
    )
  ] else [
    #block(
      [
        #two-col(
          left-column-width: left-column-width,
          right-column-width: right-column-width,
          left-content: left-content,
          right-content: right-content,
          alignments: alignments,
        )
      ],
      inset: (
        left: design-entries-left-and-right-margin,
        right: design-entries-left-and-right-margin,
      ),
      breakable: design-entries-allow-page-break-in-entries,
      width: 100%,
    )
  ]
)

#let one-col-entry(content: "") = [
  #let left-space = design-entries-left-and-right-margin
  #if design-section-titles-type == "moderncv" [
    #(left-space = left-space + design-entries-date-and-location-width + design-entries-horizontal-space-between-columns)
  ]
  #block(
    [#set par(spacing: design-text-leading); #content],
    breakable: design-entries-allow-page-break-in-entries,
    inset: (
      left: left-space,
      right: design-entries-left-and-right-margin,
    ),
    width: 100%,
  )
]

= Camilo Torres Mestra

// Print connections:
#let connections-list = (
  [#box(original-link("mailto:camilotorresmestra@gmail.com")[camilotorresmestra\@gmail.com])],
  [#box(original-link("https://camilotorresmestra.github.io/")[camilotorresmestra.github.io])],
  [#box(original-link("https://linkedin.com/in/camilotorresmestra")[linkedin.com\/in\/camilotorresmestra])],
  [#box(original-link("https://github.com/camilotorresmestra")[github.com\/camilotorresmestra])],
)
#connections(connections-list)



== Profile


#one-col-entry(
  content: [Skilled Data Engineer with experience in Python, Java, and Scala. 3 years of experience building and maintaining data architectures, integrating systems, and automating pipelines for data-driven solutions. Proficient in distributed computing with Spark and Databricks, pipeline orchestration in Azure Data Factory, and supporting end-to-end MLOps workflows in real-time environments.]
)


== Skills


#one-col-entry(
  content: [#strong[Programming Languages:] Python \(Very Proficient\), Java, Scala, SQL]
)
#v(design-entries-vertical-space-between-entries)
#one-col-entry(
  content: [#strong[Database Management:] PostgreSQL, BigQuery, MongoDB, Snowflake]
)
#v(design-entries-vertical-space-between-entries)
#one-col-entry(
  content: [#strong[Data Visualization:] LookerStudio, PowerBI, Tableau, Matplotlib, Seaborn]
)
#v(design-entries-vertical-space-between-entries)
#one-col-entry(
  content: [#strong[Data Analysis:] Predictive Modeling, Data Cleaning, Trend Analysis, Data Mining, Web Scraping]
)
#v(design-entries-vertical-space-between-entries)
#one-col-entry(
  content: [#strong[Cloud Platforms:] GCP, Azure, AWS]
)
#v(design-entries-vertical-space-between-entries)
#one-col-entry(
  content: [#strong[Technologies:] Spark, Hadoop, Azure Data Factory, Azure Databricks, Kafka, dbt]
)
#v(design-entries-vertical-space-between-entries)
#one-col-entry(
  content: [#strong[Additional Skills:] English C1, Agile methodologies, effective communication, entrepreneurial mindset]
)


== Education


// YES DATE, NO DEGREE
#two-col-entry(
  left-content: [
    #strong[Universidad Nacional de Colombia], BS in Mechatronics Engineering 
  ],
  right-content: [
    Dec 2021
  ],
)
#block(
  [
    #set par(spacing: 0pt)
    #v(design-highlights-top-margin);#highlights([#strong[Related Coursework:] Data Structures & Algorithms, Database Oriented Systems, Software Engineering, Statistics, ML Techniques],)
  ],
  inset: (
    left: design-entries-left-and-right-margin,
    right: design-entries-left-and-right-margin,
  ),
)

#v(design-entries-vertical-space-between-entries)
// YES DATE, NO DEGREE
#two-col-entry(
  left-content: [
    #strong[Universidad Nacional de Colombia], Diploma in Big Data Analysis & ML Techniques 
  ],
  right-content: [
    Aug 2022
  ],
)
#block(
  [
    #set par(spacing: 0pt)
    #v(design-highlights-top-margin);#highlights([#strong[Related Coursework:] Big Data, Distributed Computing, Predictive Modeling, Data Analysis & Visualization],)
  ],
  inset: (
    left: design-entries-left-and-right-margin,
    right: design-entries-left-and-right-margin,
  ),
)



== Experience


#two-col-entry(
  left-content: [
    #strong[Data Management Analyst], Jefferson Capital, LLC -- Bogota, Colombia
  ],
  right-content: [
    Apr 2025 – present
  ],
)
#one-col-entry(
  content: [
    #v(design-highlights-top-margin);#highlights([Designed and deployed scalable data solutions on Azure, integrating Data Factory and Synapse for optimized pipeline orchestration and deployment.],[Led the development and automation of ETL workflows for ingestion, transformation, and storage of Non-Performing Loan \(NPL\) data, aligning with regulatory and risk evaluation requirements.],[Engineered enterprise-grade SQL-based data models, ensuring consistency, scalability, and efficient downstream access for analytics and ML workflows.],[Partnered with cross-functional teams to translate complex data challenges into actionable architectures supporting customer-centric financial insights.],)
  ],
)

#v(design-entries-vertical-space-between-entries)
#two-col-entry(
  left-content: [
    #strong[Data Engineer], kiwibot -- Remote
  ],
  right-content: [
    Nov 2023 – Dec 2024
  ],
)
#one-col-entry(
  content: [
    #v(design-highlights-top-margin);#highlights([Led the development of data pipelines supporting MLOps for a computer vision system deployed in collaboration with the Department of Transportation \(DOT\) in Washington, DC.],[Built a robust framework to ingest and store geolocated image data captured by autonomous robots, supporting real-time mapping of transit signals and accessibility infrastructure.],[Enhanced data observability and validation mechanisms for edge-streamed data, boosting system reliability and decision-making accuracy by over 70\%.],[Drove adoption of scalable distributed processing using Spark and Databricks, ensuring low-latency inference and continuous training of CV models.],)
  ],
)

#v(design-entries-vertical-space-between-entries)
#two-col-entry(
  left-content: [
    #strong[Data Analyst], kiwibot -- Remote
  ],
  right-content: [
    Aug 2022 – Oct 2023
  ],
)
#one-col-entry(
  content: [
    #v(design-highlights-top-margin);#highlights([Served as primary data analyst for Maintenance and Service Desk units, automating key reporting workflows and improving decision-making processes.],[Developed predictive maintenance models leveraging time series and usage metrics, leading to a 12\% decrease in incident frequency.],[Built dashboards in LookerStudio, saving \~30 hours per week of manual reporting and enhancing transparency for stakeholders.],)
  ],
)

#v(design-entries-vertical-space-between-entries)
#two-col-entry(
  left-content: [
    #strong[Data Analyst Intern], kiwibot -- Boston, MA
  ],
  right-content: [
    Mar 2022 – Aug 2022
  ],
)
#one-col-entry(
  content: [
    #v(design-highlights-top-margin);#highlights([Performed EDA on operational datasets, identifying anomalies and trends that informed product and engineering adjustments.],[Contributed to data documentation and governance strategy, raising data quality compliance by 60\% within the organization.],[Designed management-level dashboards, facilitating data-driven operational oversight using LookerStudio.],)
  ],
)

#v(design-entries-vertical-space-between-entries)
#two-col-entry(
  left-content: [
    #strong[Junior IoT Engineer], DentalCore -- Bogota, Colombia
  ],
  right-content: [
    Aug 2021 – Feb 2022
  ],
)
#one-col-entry(
  content: [
    #v(design-highlights-top-margin);#highlights([Developed a production monitoring system using relational databases and IoT devices, reducing idle time by 23\%.],[Created simulations and statistical models to optimize workflow efficiency and resource usage across production units.],[Implemented a real-time dashboard to visualize production metrics, significantly improving operational awareness and agility.],)
  ],
)



== Projects


#two-col-entry(
  left-content: [
    #strong[Accessibility Mapping with DDOT in Washington DC] 
  ],
  right-content: [
    2024
  ],
)
#one-col-entry(
  content: [
    #v(design-highlights-top-margin);#highlights([Coordinated a project where Kiwibots traveled the streets of Washington DC, collecting photos and metadata to support accessibility mapping for infrastructure planning.],[Utilized AI and computer vision models to detect and classify transit signals, ramps, tactile paths, and decay conditions for urban accessibility.],[Developed a visual dashboard for the DDOT, enabling data-driven decisions for improving mobility across vulnerable populations.],)
  ],
)

#v(design-entries-vertical-space-between-entries)
#two-col-entry(
  left-content: [
    #strong[Data Pipeline Optimization for Scalability] 
  ],
  right-content: [
    2023
  ],
)
#one-col-entry(
  content: [
    #v(design-highlights-top-margin);#highlights([Migrated on-prem ETL pipelines to scalable cloud-based solutions using GCP and BigQuery, improving pipeline throughput and resilience.],[Integrated geographic data layers to optimize delivery routes and mapped urban transit points in coordination with DDOT.],)
  ],
)

#v(design-entries-vertical-space-between-entries)
#two-col-entry(
  left-content: [
    #strong[ML Model for Predictive Maintenance] 
  ],
  right-content: [
    2022–2023
  ],
)
#one-col-entry(
  content: [
    #v(design-highlights-top-margin);#highlights([Designed and deployed a predictive maintenance model using historical logs, telemetry, and geospatial data to forecast failures and improve intervention planning.],[Built a scalable training pipeline using PySpark, GCP, and Databricks, integrating human-in-the-loop validation and continuous learning mechanisms.],)
  ],
)

#v(design-entries-vertical-space-between-entries)
#two-col-entry(
  left-content: [
    #strong[Currency Price Forecasting with Social and Financial Data] 
  ],
  right-content: [
    2022
  ],
)
#one-col-entry(
  content: [
    #v(design-highlights-top-margin);#highlights([Scraped large-scale financial market data and Twitter posts to gather real-time sentiment around USD\/COP exchange rate fluctuations.],[Applied NLP techniques for sentiment analysis and trained ML models to predict currency movement trends.],[Developed ETL pipelines using PySpark and deployed preprocessing and training logic on GCP, ensuring scalability and automation.],)
  ],
)

#v(design-entries-vertical-space-between-entries)
#two-col-entry(
  left-content: [
    #strong[Shell Eco-Marathon Virtual Competition] 
  ],
  right-content: [
    2021
  ],
)
#one-col-entry(
  content: [
    #v(design-highlights-top-margin);#highlights([Led a multidisciplinary team to develop a robotics solution for an autonomous car, using Python and ROS for control algorithms and deployment on Microsoft Cloud AirSim.],[Created a virtual simulation environment to identify optimal autonomous vehicle pathways and route navigation strategies in a defined geographic space.],[Overcame the challenges of coordinating a fully remote team during the COVID pandemic, ensuring effective collaboration and communication across time zones to meet project milestones.],)
  ],
)



