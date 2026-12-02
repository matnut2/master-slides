#import "@preview/polylux:0.4.0": *
#import "unipd.typ": *

#show: unipd-theme
#show hide: set list(marker: none)
// Or, if you want a different palette/font
// #show: unipd-theme.with(palette: (:..unipd-palette, font: "Noto Sans Old"))

#title-slide(
  authors: "Soldà Matteo",
  title: "ORBITAL-AEGIS: Deep Sequence Models for Near Real-Time Satellite Anomaly Detection",
  subtitle: "Supervisor: Prof. Conti Mauro\n Co-Supervisor: Dr. Soderi Simone",
  date: "December 11th, 2026",
)

#new-section("List of Content")
#slide()[
  + Motivation and Contribution
  + Related Works
  + Threat Model and Assumptions
  + Proposed Framework
    - ORBITAL
    - AEGIS
  + Experimental Setup
  + Results
  + Conclusions
]

#new-section("Motivation and Contribution")
#slide(title: "Motivation")[
  #align(top)[
    #grid(
      columns: (2fr, 2fr, 2fr),
      gutter: 0.2em,
      
      normal-block("Orbital Congestion & Need for SSA")[
        The rapid growth of satellites created a congested environment, requiring advanced SSA to ensure safety.
      ],
      normal-block("Disentangling Maneuvers from Environmental Noise")[
        Trajectory variations derive from maneuvers or environmental perturbation.
      ],
      normal-block("Monitoring Uncooperative Satellites")[
        Onboard telemetry is unavailable, so tracing must rely on public data like GP History.
      ],

    )
  ]
]


#slide(title:"Contribution")[
  #one-by-one(
  [- Two-Stage Hybrid Architecture],
  [- Dual Operational Pipelines
    - Semi-Supervised (Explorative)
    - Unsupervised    (Operational)],
  [- Rigorous Chronological Validation & Space-Weather Stress Testing],
  [- Empirical Feature Importance],
  [- End-to-End Operational System]
  )
]

#new-section("Related Works")
#slide()[
  #one-by-one(
    [- *Telemetry Dependency*: onboard telemetry, unavailable for uncooperative space objects;],
    [- *Forecasting Bias*: researches focused mainly on trajectory forecasting;],
    [- *Space-Weather Blindness*: SOTA models don't separate propulsion and gravitational drag;],
    [- *Temporal Data Leakage*: random data splits introduces time-traveling leakage]

  )
]

#new-section("Threat Model and Assumptions")
#slide()[
  #one-by-one(
    [- *Uncooperative Target Assumptions*: No access to onboard telemetry, only pubicly available data;],
    [- *Data integrity & Authenticity*: catalogs are authentic and uncorrupted;],
    [- *Measurement Uncertainty & Sparsity*: TLEs are noise-affected and updates are sparse;],
    [- *Asymmetric Error Cost*: privilege recall over precision;],
    [- *Real-Time Operational Constraint*: computational complexity during offline training, fast inference.]
  )
]

#new-section("Proposed Framework")
#slide(title:"Overview")[
  #only("1")[
    - *Decoupled Two-Stage Architecture*: decoupling deep temporal representation from anomaly classification to integrate physical and space weather context;
    - *Multivariate Data Engineering*: synchronizes TLE, space weather and ILRS ground truth to derive differential kinematics, rolling drag and 9.epochs sliding sequences
  ]
  #only("2")[
    + *Stage 1* - Deep Temporal Representation Learning via Bi-LSTM AE
    + *Stage 2* - Heterogeneous Feature Fusion
    + *1D Morphological Filter* (ORBITAL) - *MAD-Based Thresholding* (AEGIS)
  ]
]

#slide(title:"ORBITAL - Online Representation learning for Behavioral Inspection, Tracking and Anomaly Localization")[
  #side-by-side(columns: (2fr, 2fr),[
    #set align(left)
      - Stage 1: Learns nominal orbital evolution and output a continuous temporal reconstruction error;
      - Stage 2: Concatenates reconstruction error with kinematic shifts, drag and space weather into RF classifier;
      - 1D Morphological Filter: Dilatation and Erosion.
      ],
      [
        b
      ]
  )
]

#slide(title:"AEGIS - Adaptive Error-based Guardian for Intelligent Satellite monitoring")[
  #side-by-side(columns: (2fr, 2fr),[
      a
      ],
      [
        b
      ]
  )
]

#new-section("Experimental Setup")
#slide()[
]

#new-section("Results")
#slide()[

]

#new-section("Conclusions")
#slide()[

]

#filled-slide("Thanks for Your Attention!")