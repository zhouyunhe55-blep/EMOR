{
  "patcher": {
    "fileversion": 1,
    "appversion": {
      "major": 9,
      "minor": 0,
      "revision": 6,
      "architecture": "x64",
      "modernui": 1
    },
    "classnamespace": "box",
    "rect": [
      100.0,
      100.0,
      500.0,
      300.0
    ],
    "openinpresentation": 0,
    "boxes": [
      {
        "box": {
          "id": "harmonics",
          "maxclass": "newobj",
          "text": "gen~",
          "patching_rect": [
            160.0,
            110.0,
            160.0,
            22.0
          ],
          "numinlets": 6,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ],
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 9,
              "minor": 0,
              "revision": 6,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "dsp.gen",
            "rect": [
              70.0,
              80.0,
              1160.0,
              880.0
            ],
            "gridsize": [
              15.0,
              15.0
            ],
            "boxes": [
              {
                "box": {
                  "id": "n3",
                  "maxclass": "newobj",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    1050.0,
                    30.0,
                    62.0,
                    22.0
                  ],
                  "text": "in 1"
                }
              },
              {
                "box": {
                  "id": "n5",
                  "maxclass": "newobj",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    245.0,
                    30.0,
                    62.0,
                    22.0
                  ],
                  "text": "in 2"
                }
              },
              {
                "box": {
                  "id": "n7",
                  "maxclass": "newobj",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    800.0,
                    30.0,
                    62.0,
                    22.0
                  ],
                  "text": "in 3"
                }
              },
              {
                "box": {
                  "id": "n9",
                  "maxclass": "newobj",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    30.0,
                    30.0,
                    62.0,
                    22.0
                  ],
                  "text": "in 4"
                }
              },
              {
                "box": {
                  "id": "n11",
                  "maxclass": "newobj",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    930.0,
                    30.0,
                    62.0,
                    22.0
                  ],
                  "text": "in 5"
                }
              },
              {
                "box": {
                  "id": "n13",
                  "maxclass": "newobj",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    470.0,
                    30.0,
                    62.0,
                    22.0
                  ],
                  "text": "in 6"
                }
              },
              {
                "box": {
                  "id": "n15",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    470.0,
                    80.0,
                    62.0,
                    22.0
                  ],
                  "text": "* 0.8"
                }
              },
              {
                "box": {
                  "id": "n16",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    470.0,
                    125.0,
                    62.0,
                    22.0
                  ],
                  "text": "+ 2"
                }
              },
              {
                "box": {
                  "id": "n17",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    245.0,
                    175.0,
                    62.0,
                    22.0
                  ],
                  "text": "*"
                }
              },
              {
                "box": {
                  "id": "n18",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    ""
                  ],
                  "patching_rect": [
                    245.0,
                    290.0,
                    62.0,
                    22.0
                  ],
                  "text": "cycle"
                }
              },
              {
                "box": {
                  "id": "n19",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    395.0,
                    235.0,
                    76.0,
                    22.0
                  ],
                  "text": "* 1.5002"
                }
              },
              {
                "box": {
                  "id": "n20",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    550.0,
                    235.0,
                    76.0,
                    22.0
                  ],
                  "text": "* 2.5007"
                }
              },
              {
                "box": {
                  "id": "n21",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    710.0,
                    235.0,
                    76.0,
                    22.0
                  ],
                  "text": "* 3.5011"
                }
              },
              {
                "box": {
                  "id": "n22",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    ""
                  ],
                  "patching_rect": [
                    395.0,
                    290.0,
                    62.0,
                    22.0
                  ],
                  "text": "cycle"
                }
              },
              {
                "box": {
                  "id": "n23",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    ""
                  ],
                  "patching_rect": [
                    550.0,
                    290.0,
                    62.0,
                    22.0
                  ],
                  "text": "cycle"
                }
              },
              {
                "box": {
                  "id": "n24",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    ""
                  ],
                  "patching_rect": [
                    710.0,
                    290.0,
                    62.0,
                    22.0
                  ],
                  "text": "cycle"
                }
              },
              {
                "box": {
                  "id": "n26",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    930.0,
                    105.0,
                    62.0,
                    22.0
                  ],
                  "text": "*"
                }
              },
              {
                "box": {
                  "id": "n27",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    395.0,
                    345.0,
                    62.0,
                    22.0
                  ],
                  "text": "* 0.48"
                }
              },
              {
                "box": {
                  "id": "n28",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    800.0,
                    160.0,
                    62.0,
                    22.0
                  ],
                  "text": "*"
                }
              },
              {
                "box": {
                  "id": "n29",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    800.0,
                    210.0,
                    153.0,
                    22.0
                  ],
                  "text": "scale 0 1 0.025 0.6"
                }
              },
              {
                "box": {
                  "id": "n30",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    550.0,
                    345.0,
                    62.0,
                    22.0
                  ],
                  "text": "*"
                }
              },
              {
                "box": {
                  "id": "n31",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    710.0,
                    345.0,
                    62.0,
                    22.0
                  ],
                  "text": "*"
                }
              },
              {
                "box": {
                  "id": "n32",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    710.0,
                    400.0,
                    62.0,
                    22.0
                  ],
                  "text": "* 0.14"
                }
              },
              {
                "box": {
                  "id": "n33",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    245.0,
                    405.0,
                    62.0,
                    22.0
                  ],
                  "text": "+"
                }
              },
              {
                "box": {
                  "id": "n34",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    550.0,
                    455.0,
                    62.0,
                    22.0
                  ],
                  "text": "+"
                }
              },
              {
                "box": {
                  "id": "n35",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    405.0,
                    510.0,
                    62.0,
                    22.0
                  ],
                  "text": "+"
                }
              },
              {
                "box": {
                  "id": "n37",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    30.0,
                    115.0,
                    160.0,
                    22.0
                  ],
                  "text": "scale 0 1 0.013 0.23"
                }
              },
              {
                "box": {
                  "id": "n38",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    ""
                  ],
                  "patching_rect": [
                    30.0,
                    175.0,
                    62.0,
                    22.0
                  ],
                  "text": "cycle"
                }
              },
              {
                "box": {
                  "id": "n39",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    30.0,
                    230.0,
                    62.0,
                    22.0
                  ],
                  "text": "* 0.13"
                }
              },
              {
                "box": {
                  "id": "n40",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    30.0,
                    285.0,
                    62.0,
                    22.0
                  ],
                  "text": "+ 0.82"
                }
              },
              {
                "box": {
                  "id": "n41",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    405.0,
                    565.0,
                    62.0,
                    22.0
                  ],
                  "text": "*"
                }
              },
              {
                "box": {
                  "id": "n42",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    405.0,
                    615.0,
                    69.0,
                    22.0
                  ],
                  "text": "dcblock"
                }
              },
              {
                "box": {
                  "id": "n43",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    405.0,
                    665.0,
                    62.0,
                    22.0
                  ],
                  "text": "tanh"
                }
              },
              {
                "box": {
                  "id": "n44",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    405.0,
                    715.0,
                    62.0,
                    22.0
                  ],
                  "text": "*"
                }
              },
              {
                "box": {
                  "id": "n45",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    405.0,
                    765.0,
                    62.0,
                    22.0
                  ],
                  "text": "* 0.37"
                }
              },
              {
                "box": {
                  "id": "n46",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    405.0,
                    815.0,
                    62.0,
                    22.0
                  ],
                  "text": "out 1"
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "destination": [
                    "n26",
                    0
                  ],
                  "source": [
                    "n11",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n15",
                    0
                  ],
                  "source": [
                    "n13",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n16",
                    0
                  ],
                  "source": [
                    "n15",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n17",
                    1
                  ],
                  "source": [
                    "n16",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n18",
                    0
                  ],
                  "order": 3,
                  "source": [
                    "n17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n19",
                    0
                  ],
                  "order": 2,
                  "source": [
                    "n17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n20",
                    0
                  ],
                  "order": 1,
                  "source": [
                    "n17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n21",
                    0
                  ],
                  "order": 0,
                  "source": [
                    "n17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n33",
                    0
                  ],
                  "source": [
                    "n18",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n22",
                    0
                  ],
                  "source": [
                    "n19",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n23",
                    0
                  ],
                  "source": [
                    "n20",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n24",
                    0
                  ],
                  "source": [
                    "n21",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n27",
                    0
                  ],
                  "source": [
                    "n22",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n30",
                    0
                  ],
                  "source": [
                    "n23",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n31",
                    0
                  ],
                  "source": [
                    "n24",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n28",
                    1
                  ],
                  "order": 1,
                  "source": [
                    "n26",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n31",
                    1
                  ],
                  "order": 0,
                  "source": [
                    "n26",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n33",
                    1
                  ],
                  "source": [
                    "n27",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n29",
                    0
                  ],
                  "source": [
                    "n28",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n30",
                    1
                  ],
                  "source": [
                    "n29",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n26",
                    1
                  ],
                  "order": 0,
                  "source": [
                    "n3",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n44",
                    1
                  ],
                  "order": 1,
                  "source": [
                    "n3",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n34",
                    0
                  ],
                  "source": [
                    "n30",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n32",
                    0
                  ],
                  "source": [
                    "n31",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n34",
                    1
                  ],
                  "source": [
                    "n32",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n35",
                    0
                  ],
                  "source": [
                    "n33",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n35",
                    1
                  ],
                  "source": [
                    "n34",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n41",
                    0
                  ],
                  "source": [
                    "n35",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n38",
                    0
                  ],
                  "source": [
                    "n37",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n39",
                    0
                  ],
                  "source": [
                    "n38",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n40",
                    0
                  ],
                  "source": [
                    "n39",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n41",
                    1
                  ],
                  "source": [
                    "n40",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n42",
                    0
                  ],
                  "source": [
                    "n41",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n43",
                    0
                  ],
                  "source": [
                    "n42",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n44",
                    0
                  ],
                  "source": [
                    "n43",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n45",
                    0
                  ],
                  "source": [
                    "n44",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n46",
                    0
                  ],
                  "source": [
                    "n45",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n17",
                    0
                  ],
                  "source": [
                    "n5",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n28",
                    0
                  ],
                  "source": [
                    "n7",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "n37",
                    0
                  ],
                  "source": [
                    "n9",
                    0
                  ]
                }
              }
            ],
            "bgcolor": [
              0.16,
              0.17,
              0.18,
              1.0
            ],
            "openrect": [
              70.0,
              80.0,
              1160.0,
              880.0
            ],
            "openinpresentation": 0,
            "default_fontsize": 12.0,
            "zoomfactor": 1.0
          }
        }
      }
    ],
    "lines": []
  }
}
