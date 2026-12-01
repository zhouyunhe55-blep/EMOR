{
  "patcher": {
    "fileversion": 1,
    "appversion": {
      "major": 9,
      "minor": 1,
      "revision": 2,
      "architecture": "arm64",
      "modernui": 1
    },
    "classnamespace": "box",
    "rect": [
      80.0,
      70.0,
      1340.0,
      1140.0
    ],
    "default_fontname": "Arial",
    "default_fontsize": 12.0,
    "default_fontface": 0,
    "openinpresentation": 0,
    "bgcolor": [
      0.91,
      0.91,
      0.91,
      1.0
    ],
    "editing_bgcolor": [
      0.91,
      0.91,
      0.91,
      1.0
    ],
    "locked_bgcolor": [
      0.91,
      0.91,
      0.91,
      1.0
    ],
    "gridsize": [
      10.0,
      10.0
    ],
    "gridonopen": 0,
    "gridsnaponopen": 0,
    "boxes": [
      {
        "box": {
          "id": "node1",
          "maxclass": "newobj",
          "patching_rect": [
            30.0,
            25.0,
            150.0,
            22.0
          ],
          "varname": "node1",
          "text": "r #0-ui-pad-a"
        }
      },
      {
        "box": {
          "id": "pad_a",
          "maxclass": "toggle",
          "patching_rect": [
            30.0,
            65.0,
            26.0,
            26.0
          ],
          "varname": "pad_a",
          "bgcolor": [
            0.8,
            0.8,
            0.8,
            1
          ],
          "checkedcolor": [
            0.12,
            0.57,
            0.53,
            1.0
          ],
          "uncheckedcolor": [
            0,
            0,
            0,
            0
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "node4",
          "maxclass": "newobj",
          "patching_rect": [
            30.0,
            110.0,
            150.0,
            22.0
          ],
          "varname": "node4",
          "text": "r #0-ui-strength-a"
        }
      },
      {
        "box": {
          "id": "strength_a",
          "maxclass": "slider",
          "patching_rect": [
            30.0,
            150.0,
            132.0,
            20.0
          ],
          "varname": "strength_a",
          "size": 1.0,
          "floatoutput": 1,
          "orientation": 0,
          "thickness": 12.0,
          "parameter_enable": 0,
          "bgcolor": [
            0.78,
            0.78,
            0.78,
            1
          ],
          "knobcolor": [
            0.25,
            0.25,
            0.25,
            1
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ]
        }
      },
      {
        "box": {
          "id": "gate_store_a",
          "maxclass": "newobj",
          "patching_rect": [
            30.0,
            202.0,
            55.0,
            22.0
          ],
          "varname": "gate_store_a",
          "text": "f 0."
        }
      },
      {
        "box": {
          "id": "strength_trigger_a",
          "maxclass": "newobj",
          "patching_rect": [
            130.0,
            202.0,
            70.0,
            22.0
          ],
          "varname": "strength_trigger_a",
          "text": "t b f"
        }
      },
      {
        "box": {
          "id": "touch_multiply_a",
          "maxclass": "newobj",
          "patching_rect": [
            30.0,
            245.0,
            75.0,
            22.0
          ],
          "varname": "touch_multiply_a",
          "text": "* 1."
        }
      },
      {
        "box": {
          "id": "touch_clip_a",
          "maxclass": "newobj",
          "patching_rect": [
            30.0,
            282.0,
            100.0,
            22.0
          ],
          "varname": "touch_clip_a",
          "text": "clip 0. 1."
        }
      },
      {
        "box": {
          "id": "touch_prepend_a",
          "maxclass": "newobj",
          "patching_rect": [
            30.0,
            320.0,
            175.0,
            22.0
          ],
          "varname": "touch_prepend_a",
          "text": "prepend touch_a"
        }
      },
      {
        "box": {
          "id": "node11",
          "maxclass": "newobj",
          "patching_rect": [
            30.0,
            355.0,
            150.0,
            22.0
          ],
          "varname": "node11",
          "text": "s #0-engine"
        }
      },
      {
        "box": {
          "id": "node12",
          "maxclass": "newobj",
          "patching_rect": [
            235.0,
            25.0,
            150.0,
            22.0
          ],
          "varname": "node12",
          "text": "r #0-ui-pad-b"
        }
      },
      {
        "box": {
          "id": "pad_b",
          "maxclass": "toggle",
          "patching_rect": [
            235.0,
            65.0,
            26.0,
            26.0
          ],
          "varname": "pad_b",
          "bgcolor": [
            0.8,
            0.8,
            0.8,
            1
          ],
          "checkedcolor": [
            0.12,
            0.57,
            0.53,
            1.0
          ],
          "uncheckedcolor": [
            0,
            0,
            0,
            0
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "node15",
          "maxclass": "newobj",
          "patching_rect": [
            235.0,
            110.0,
            150.0,
            22.0
          ],
          "varname": "node15",
          "text": "r #0-ui-strength-b"
        }
      },
      {
        "box": {
          "id": "strength_b",
          "maxclass": "slider",
          "patching_rect": [
            235.0,
            150.0,
            132.0,
            20.0
          ],
          "varname": "strength_b",
          "size": 1.0,
          "floatoutput": 1,
          "orientation": 0,
          "thickness": 12.0,
          "parameter_enable": 0,
          "bgcolor": [
            0.78,
            0.78,
            0.78,
            1
          ],
          "knobcolor": [
            0.25,
            0.25,
            0.25,
            1
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ]
        }
      },
      {
        "box": {
          "id": "gate_store_b",
          "maxclass": "newobj",
          "patching_rect": [
            235.0,
            202.0,
            55.0,
            22.0
          ],
          "varname": "gate_store_b",
          "text": "f 0."
        }
      },
      {
        "box": {
          "id": "strength_trigger_b",
          "maxclass": "newobj",
          "patching_rect": [
            335.0,
            202.0,
            70.0,
            22.0
          ],
          "varname": "strength_trigger_b",
          "text": "t b f"
        }
      },
      {
        "box": {
          "id": "touch_multiply_b",
          "maxclass": "newobj",
          "patching_rect": [
            235.0,
            245.0,
            75.0,
            22.0
          ],
          "varname": "touch_multiply_b",
          "text": "* 1."
        }
      },
      {
        "box": {
          "id": "touch_clip_b",
          "maxclass": "newobj",
          "patching_rect": [
            235.0,
            282.0,
            100.0,
            22.0
          ],
          "varname": "touch_clip_b",
          "text": "clip 0. 1."
        }
      },
      {
        "box": {
          "id": "touch_prepend_b",
          "maxclass": "newobj",
          "patching_rect": [
            235.0,
            320.0,
            175.0,
            22.0
          ],
          "varname": "touch_prepend_b",
          "text": "prepend touch_b"
        }
      },
      {
        "box": {
          "id": "node22",
          "maxclass": "newobj",
          "patching_rect": [
            235.0,
            355.0,
            150.0,
            22.0
          ],
          "varname": "node22",
          "text": "s #0-engine"
        }
      },
      {
        "box": {
          "id": "node23",
          "maxclass": "newobj",
          "patching_rect": [
            440.0,
            25.0,
            150.0,
            22.0
          ],
          "varname": "node23",
          "text": "r #0-ui-pad-c"
        }
      },
      {
        "box": {
          "id": "pad_c",
          "maxclass": "toggle",
          "patching_rect": [
            440.0,
            65.0,
            26.0,
            26.0
          ],
          "varname": "pad_c",
          "bgcolor": [
            0.8,
            0.8,
            0.8,
            1
          ],
          "checkedcolor": [
            0.12,
            0.57,
            0.53,
            1.0
          ],
          "uncheckedcolor": [
            0,
            0,
            0,
            0
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "node26",
          "maxclass": "newobj",
          "patching_rect": [
            440.0,
            110.0,
            150.0,
            22.0
          ],
          "varname": "node26",
          "text": "r #0-ui-strength-c"
        }
      },
      {
        "box": {
          "id": "strength_c",
          "maxclass": "slider",
          "patching_rect": [
            440.0,
            150.0,
            132.0,
            20.0
          ],
          "varname": "strength_c",
          "size": 1.0,
          "floatoutput": 1,
          "orientation": 0,
          "thickness": 12.0,
          "parameter_enable": 0,
          "bgcolor": [
            0.78,
            0.78,
            0.78,
            1
          ],
          "knobcolor": [
            0.25,
            0.25,
            0.25,
            1
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ]
        }
      },
      {
        "box": {
          "id": "gate_store_c",
          "maxclass": "newobj",
          "patching_rect": [
            440.0,
            202.0,
            55.0,
            22.0
          ],
          "varname": "gate_store_c",
          "text": "f 0."
        }
      },
      {
        "box": {
          "id": "strength_trigger_c",
          "maxclass": "newobj",
          "patching_rect": [
            540.0,
            202.0,
            70.0,
            22.0
          ],
          "varname": "strength_trigger_c",
          "text": "t b f"
        }
      },
      {
        "box": {
          "id": "touch_multiply_c",
          "maxclass": "newobj",
          "patching_rect": [
            440.0,
            245.0,
            75.0,
            22.0
          ],
          "varname": "touch_multiply_c",
          "text": "* 1."
        }
      },
      {
        "box": {
          "id": "touch_clip_c",
          "maxclass": "newobj",
          "patching_rect": [
            440.0,
            282.0,
            100.0,
            22.0
          ],
          "varname": "touch_clip_c",
          "text": "clip 0. 1."
        }
      },
      {
        "box": {
          "id": "touch_prepend_c",
          "maxclass": "newobj",
          "patching_rect": [
            440.0,
            320.0,
            175.0,
            22.0
          ],
          "varname": "touch_prepend_c",
          "text": "prepend touch_c"
        }
      },
      {
        "box": {
          "id": "node33",
          "maxclass": "newobj",
          "patching_rect": [
            440.0,
            355.0,
            150.0,
            22.0
          ],
          "varname": "node33",
          "text": "s #0-engine"
        }
      },
      {
        "box": {
          "id": "node34",
          "maxclass": "newobj",
          "patching_rect": [
            645.0,
            25.0,
            150.0,
            22.0
          ],
          "varname": "node34",
          "text": "r #0-ui-pad-d"
        }
      },
      {
        "box": {
          "id": "pad_d",
          "maxclass": "toggle",
          "patching_rect": [
            645.0,
            65.0,
            26.0,
            26.0
          ],
          "varname": "pad_d",
          "bgcolor": [
            0.8,
            0.8,
            0.8,
            1
          ],
          "checkedcolor": [
            0.12,
            0.57,
            0.53,
            1.0
          ],
          "uncheckedcolor": [
            0,
            0,
            0,
            0
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "node37",
          "maxclass": "newobj",
          "patching_rect": [
            645.0,
            110.0,
            150.0,
            22.0
          ],
          "varname": "node37",
          "text": "r #0-ui-strength-d"
        }
      },
      {
        "box": {
          "id": "strength_d",
          "maxclass": "slider",
          "patching_rect": [
            645.0,
            150.0,
            132.0,
            20.0
          ],
          "varname": "strength_d",
          "size": 1.0,
          "floatoutput": 1,
          "orientation": 0,
          "thickness": 12.0,
          "parameter_enable": 0,
          "bgcolor": [
            0.78,
            0.78,
            0.78,
            1
          ],
          "knobcolor": [
            0.25,
            0.25,
            0.25,
            1
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ]
        }
      },
      {
        "box": {
          "id": "gate_store_d",
          "maxclass": "newobj",
          "patching_rect": [
            645.0,
            202.0,
            55.0,
            22.0
          ],
          "varname": "gate_store_d",
          "text": "f 0."
        }
      },
      {
        "box": {
          "id": "strength_trigger_d",
          "maxclass": "newobj",
          "patching_rect": [
            745.0,
            202.0,
            70.0,
            22.0
          ],
          "varname": "strength_trigger_d",
          "text": "t b f"
        }
      },
      {
        "box": {
          "id": "touch_multiply_d",
          "maxclass": "newobj",
          "patching_rect": [
            645.0,
            245.0,
            75.0,
            22.0
          ],
          "varname": "touch_multiply_d",
          "text": "* 1."
        }
      },
      {
        "box": {
          "id": "touch_clip_d",
          "maxclass": "newobj",
          "patching_rect": [
            645.0,
            282.0,
            100.0,
            22.0
          ],
          "varname": "touch_clip_d",
          "text": "clip 0. 1."
        }
      },
      {
        "box": {
          "id": "touch_prepend_d",
          "maxclass": "newobj",
          "patching_rect": [
            645.0,
            320.0,
            175.0,
            22.0
          ],
          "varname": "touch_prepend_d",
          "text": "prepend touch_d"
        }
      },
      {
        "box": {
          "id": "node44",
          "maxclass": "newobj",
          "patching_rect": [
            645.0,
            355.0,
            150.0,
            22.0
          ],
          "varname": "node44",
          "text": "s #0-engine"
        }
      },
      {
        "box": {
          "id": "node45",
          "maxclass": "newobj",
          "patching_rect": [
            850.0,
            25.0,
            150.0,
            22.0
          ],
          "varname": "node45",
          "text": "r #0-ui-pad-e"
        }
      },
      {
        "box": {
          "id": "pad_e",
          "maxclass": "toggle",
          "patching_rect": [
            850.0,
            65.0,
            26.0,
            26.0
          ],
          "varname": "pad_e",
          "bgcolor": [
            0.8,
            0.8,
            0.8,
            1
          ],
          "checkedcolor": [
            0.12,
            0.57,
            0.53,
            1.0
          ],
          "uncheckedcolor": [
            0,
            0,
            0,
            0
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "node48",
          "maxclass": "newobj",
          "patching_rect": [
            850.0,
            110.0,
            150.0,
            22.0
          ],
          "varname": "node48",
          "text": "r #0-ui-strength-e"
        }
      },
      {
        "box": {
          "id": "strength_e",
          "maxclass": "slider",
          "patching_rect": [
            850.0,
            150.0,
            132.0,
            20.0
          ],
          "varname": "strength_e",
          "size": 1.0,
          "floatoutput": 1,
          "orientation": 0,
          "thickness": 12.0,
          "parameter_enable": 0,
          "bgcolor": [
            0.78,
            0.78,
            0.78,
            1
          ],
          "knobcolor": [
            0.25,
            0.25,
            0.25,
            1
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ]
        }
      },
      {
        "box": {
          "id": "gate_store_e",
          "maxclass": "newobj",
          "patching_rect": [
            850.0,
            202.0,
            55.0,
            22.0
          ],
          "varname": "gate_store_e",
          "text": "f 0."
        }
      },
      {
        "box": {
          "id": "strength_trigger_e",
          "maxclass": "newobj",
          "patching_rect": [
            950.0,
            202.0,
            70.0,
            22.0
          ],
          "varname": "strength_trigger_e",
          "text": "t b f"
        }
      },
      {
        "box": {
          "id": "touch_multiply_e",
          "maxclass": "newobj",
          "patching_rect": [
            850.0,
            245.0,
            75.0,
            22.0
          ],
          "varname": "touch_multiply_e",
          "text": "* 1."
        }
      },
      {
        "box": {
          "id": "touch_clip_e",
          "maxclass": "newobj",
          "patching_rect": [
            850.0,
            282.0,
            100.0,
            22.0
          ],
          "varname": "touch_clip_e",
          "text": "clip 0. 1."
        }
      },
      {
        "box": {
          "id": "touch_prepend_e",
          "maxclass": "newobj",
          "patching_rect": [
            850.0,
            320.0,
            175.0,
            22.0
          ],
          "varname": "touch_prepend_e",
          "text": "prepend touch_e"
        }
      },
      {
        "box": {
          "id": "node55",
          "maxclass": "newobj",
          "patching_rect": [
            850.0,
            355.0,
            150.0,
            22.0
          ],
          "varname": "node55",
          "text": "s #0-engine"
        }
      },
      {
        "box": {
          "id": "node56",
          "maxclass": "newobj",
          "patching_rect": [
            1055.0,
            25.0,
            150.0,
            22.0
          ],
          "varname": "node56",
          "text": "r #0-ui-pad-f"
        }
      },
      {
        "box": {
          "id": "pad_f",
          "maxclass": "toggle",
          "patching_rect": [
            1055.0,
            65.0,
            26.0,
            26.0
          ],
          "varname": "pad_f",
          "bgcolor": [
            0.8,
            0.8,
            0.8,
            1
          ],
          "checkedcolor": [
            0.12,
            0.57,
            0.53,
            1.0
          ],
          "uncheckedcolor": [
            0,
            0,
            0,
            0
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "node59",
          "maxclass": "newobj",
          "patching_rect": [
            1055.0,
            110.0,
            150.0,
            22.0
          ],
          "varname": "node59",
          "text": "r #0-ui-strength-f"
        }
      },
      {
        "box": {
          "id": "strength_f",
          "maxclass": "slider",
          "patching_rect": [
            1055.0,
            150.0,
            132.0,
            20.0
          ],
          "varname": "strength_f",
          "size": 1.0,
          "floatoutput": 1,
          "orientation": 0,
          "thickness": 12.0,
          "parameter_enable": 0,
          "bgcolor": [
            0.78,
            0.78,
            0.78,
            1
          ],
          "knobcolor": [
            0.25,
            0.25,
            0.25,
            1
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ]
        }
      },
      {
        "box": {
          "id": "gate_store_f",
          "maxclass": "newobj",
          "patching_rect": [
            1055.0,
            202.0,
            55.0,
            22.0
          ],
          "varname": "gate_store_f",
          "text": "f 0."
        }
      },
      {
        "box": {
          "id": "strength_trigger_f",
          "maxclass": "newobj",
          "patching_rect": [
            1155.0,
            202.0,
            70.0,
            22.0
          ],
          "varname": "strength_trigger_f",
          "text": "t b f"
        }
      },
      {
        "box": {
          "id": "touch_multiply_f",
          "maxclass": "newobj",
          "patching_rect": [
            1055.0,
            245.0,
            75.0,
            22.0
          ],
          "varname": "touch_multiply_f",
          "text": "* 1."
        }
      },
      {
        "box": {
          "id": "touch_clip_f",
          "maxclass": "newobj",
          "patching_rect": [
            1055.0,
            282.0,
            100.0,
            22.0
          ],
          "varname": "touch_clip_f",
          "text": "clip 0. 1."
        }
      },
      {
        "box": {
          "id": "touch_prepend_f",
          "maxclass": "newobj",
          "patching_rect": [
            1055.0,
            320.0,
            175.0,
            22.0
          ],
          "varname": "touch_prepend_f",
          "text": "prepend touch_f"
        }
      },
      {
        "box": {
          "id": "node66",
          "maxclass": "newobj",
          "patching_rect": [
            1055.0,
            355.0,
            150.0,
            22.0
          ],
          "varname": "node66",
          "text": "s #0-engine"
        }
      },
      {
        "box": {
          "id": "node67",
          "maxclass": "newobj",
          "patching_rect": [
            30.0,
            390.0,
            150.0,
            22.0
          ],
          "varname": "node67",
          "text": "r #0-ui-pitch"
        }
      },
      {
        "box": {
          "id": "dial_pitch",
          "maxclass": "dial",
          "patching_rect": [
            30.0,
            445.0,
            70.0,
            70.0
          ],
          "varname": "dial_pitch",
          "size": 1.0,
          "floatoutput": 1,
          "min": 0.0,
          "mult": 1.0,
          "mode": 3,
          "degrees": 360,
          "thickness": 65.0,
          "bgcolor": [
            0.91,
            0.91,
            0.91,
            1.0
          ],
          "outlinecolor": [
            0.56,
            0.57,
            0.57,
            1
          ],
          "needlecolor": [
            0.08,
            0.08,
            0.08,
            1
          ],
          "parameter_enable": 0,
          "valuepopup": 1,
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ]
        }
      },
      {
        "box": {
          "id": "clip_pitch",
          "maxclass": "newobj",
          "patching_rect": [
            30.0,
            530.0,
            100.0,
            22.0
          ],
          "varname": "clip_pitch",
          "text": "clip 0. 1."
        }
      },
      {
        "box": {
          "id": "prepend_pitch",
          "maxclass": "newobj",
          "patching_rect": [
            30.0,
            570.0,
            160.0,
            22.0
          ],
          "varname": "prepend_pitch",
          "text": "prepend pitch"
        }
      },
      {
        "box": {
          "id": "node72",
          "maxclass": "newobj",
          "patching_rect": [
            30.0,
            610.0,
            150.0,
            22.0
          ],
          "varname": "node72",
          "text": "s #0-engine"
        }
      },
      {
        "box": {
          "id": "value_pitch",
          "maxclass": "flonum",
          "patching_rect": [
            113.0,
            469.0,
            52.0,
            22.0
          ],
          "varname": "value_pitch",
          "format": 6,
          "minimum": 0.0,
          "maximum": 1.0,
          "ignoreclick": 1,
          "triangle": 0,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "node74",
          "maxclass": "newobj",
          "patching_rect": [
            235.0,
            390.0,
            150.0,
            22.0
          ],
          "varname": "node74",
          "text": "r #0-ui-material"
        }
      },
      {
        "box": {
          "id": "dial_material",
          "maxclass": "dial",
          "patching_rect": [
            235.0,
            445.0,
            70.0,
            70.0
          ],
          "varname": "dial_material",
          "size": 1.0,
          "floatoutput": 1,
          "min": 0.0,
          "mult": 1.0,
          "mode": 3,
          "degrees": 360,
          "thickness": 65.0,
          "bgcolor": [
            0.91,
            0.91,
            0.91,
            1.0
          ],
          "outlinecolor": [
            0.56,
            0.57,
            0.57,
            1
          ],
          "needlecolor": [
            0.08,
            0.08,
            0.08,
            1
          ],
          "parameter_enable": 0,
          "valuepopup": 1,
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ]
        }
      },
      {
        "box": {
          "id": "clip_material",
          "maxclass": "newobj",
          "patching_rect": [
            235.0,
            530.0,
            100.0,
            22.0
          ],
          "varname": "clip_material",
          "text": "clip 0. 1."
        }
      },
      {
        "box": {
          "id": "prepend_material",
          "maxclass": "newobj",
          "patching_rect": [
            235.0,
            570.0,
            160.0,
            22.0
          ],
          "varname": "prepend_material",
          "text": "prepend material"
        }
      },
      {
        "box": {
          "id": "node79",
          "maxclass": "newobj",
          "patching_rect": [
            235.0,
            610.0,
            150.0,
            22.0
          ],
          "varname": "node79",
          "text": "s #0-engine"
        }
      },
      {
        "box": {
          "id": "value_material",
          "maxclass": "flonum",
          "patching_rect": [
            318.0,
            469.0,
            52.0,
            22.0
          ],
          "varname": "value_material",
          "format": 6,
          "minimum": 0.0,
          "maximum": 1.0,
          "ignoreclick": 1,
          "triangle": 0,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "node81",
          "maxclass": "newobj",
          "patching_rect": [
            440.0,
            390.0,
            150.0,
            22.0
          ],
          "varname": "node81",
          "text": "r #0-ui-motion"
        }
      },
      {
        "box": {
          "id": "dial_motion",
          "maxclass": "dial",
          "patching_rect": [
            440.0,
            445.0,
            70.0,
            70.0
          ],
          "varname": "dial_motion",
          "size": 1.0,
          "floatoutput": 1,
          "min": 0.0,
          "mult": 1.0,
          "mode": 3,
          "degrees": 360,
          "thickness": 65.0,
          "bgcolor": [
            0.91,
            0.91,
            0.91,
            1.0
          ],
          "outlinecolor": [
            0.56,
            0.57,
            0.57,
            1
          ],
          "needlecolor": [
            0.08,
            0.08,
            0.08,
            1
          ],
          "parameter_enable": 0,
          "valuepopup": 1,
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ]
        }
      },
      {
        "box": {
          "id": "clip_motion",
          "maxclass": "newobj",
          "patching_rect": [
            440.0,
            530.0,
            100.0,
            22.0
          ],
          "varname": "clip_motion",
          "text": "clip 0. 1."
        }
      },
      {
        "box": {
          "id": "prepend_motion",
          "maxclass": "newobj",
          "patching_rect": [
            440.0,
            570.0,
            160.0,
            22.0
          ],
          "varname": "prepend_motion",
          "text": "prepend motion"
        }
      },
      {
        "box": {
          "id": "node86",
          "maxclass": "newobj",
          "patching_rect": [
            440.0,
            610.0,
            150.0,
            22.0
          ],
          "varname": "node86",
          "text": "s #0-engine"
        }
      },
      {
        "box": {
          "id": "value_motion",
          "maxclass": "flonum",
          "patching_rect": [
            523.0,
            469.0,
            52.0,
            22.0
          ],
          "varname": "value_motion",
          "format": 6,
          "minimum": 0.0,
          "maximum": 1.0,
          "ignoreclick": 1,
          "triangle": 0,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "node88",
          "maxclass": "newobj",
          "patching_rect": [
            645.0,
            390.0,
            150.0,
            22.0
          ],
          "varname": "node88",
          "text": "r #0-ui-coupling"
        }
      },
      {
        "box": {
          "id": "dial_coupling",
          "maxclass": "dial",
          "patching_rect": [
            645.0,
            445.0,
            70.0,
            70.0
          ],
          "varname": "dial_coupling",
          "size": 1.0,
          "floatoutput": 1,
          "min": 0.0,
          "mult": 1.0,
          "mode": 3,
          "degrees": 360,
          "thickness": 65.0,
          "bgcolor": [
            0.91,
            0.91,
            0.91,
            1.0
          ],
          "outlinecolor": [
            0.56,
            0.57,
            0.57,
            1
          ],
          "needlecolor": [
            0.08,
            0.08,
            0.08,
            1
          ],
          "parameter_enable": 0,
          "valuepopup": 1,
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ]
        }
      },
      {
        "box": {
          "id": "clip_coupling",
          "maxclass": "newobj",
          "patching_rect": [
            645.0,
            530.0,
            100.0,
            22.0
          ],
          "varname": "clip_coupling",
          "text": "clip 0. 1."
        }
      },
      {
        "box": {
          "id": "prepend_coupling",
          "maxclass": "newobj",
          "patching_rect": [
            645.0,
            570.0,
            160.0,
            22.0
          ],
          "varname": "prepend_coupling",
          "text": "prepend coupling"
        }
      },
      {
        "box": {
          "id": "node93",
          "maxclass": "newobj",
          "patching_rect": [
            645.0,
            610.0,
            150.0,
            22.0
          ],
          "varname": "node93",
          "text": "s #0-engine"
        }
      },
      {
        "box": {
          "id": "value_coupling",
          "maxclass": "flonum",
          "patching_rect": [
            728.0,
            469.0,
            52.0,
            22.0
          ],
          "varname": "value_coupling",
          "format": 6,
          "minimum": 0.0,
          "maximum": 1.0,
          "ignoreclick": 1,
          "triangle": 0,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "node102",
          "maxclass": "newobj",
          "patching_rect": [
            30.0,
            650.0,
            150.0,
            22.0
          ],
          "varname": "node102",
          "text": "r #0-ui-light"
        }
      },
      {
        "box": {
          "id": "light",
          "maxclass": "slider",
          "patching_rect": [
            30.0,
            690.0,
            400.0,
            22.0
          ],
          "varname": "light",
          "size": 1.0,
          "floatoutput": 1,
          "thickness": 13.0,
          "parameter_enable": 0,
          "bgcolor": [
            0.78,
            0.78,
            0.78,
            1
          ],
          "knobcolor": [
            0.22,
            0.22,
            0.22,
            1
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ]
        }
      },
      {
        "box": {
          "id": "node105",
          "maxclass": "newobj",
          "patching_rect": [
            30.0,
            735.0,
            160.0,
            22.0
          ],
          "varname": "node105",
          "text": "prepend light"
        }
      },
      {
        "box": {
          "id": "node106",
          "maxclass": "newobj",
          "patching_rect": [
            30.0,
            775.0,
            150.0,
            22.0
          ],
          "varname": "node106",
          "text": "s #0-engine"
        }
      },
      {
        "box": {
          "id": "node107",
          "maxclass": "newobj",
          "patching_rect": [
            650.0,
            650.0,
            150.0,
            22.0
          ],
          "varname": "node107",
          "text": "r #0-ui-optical"
        }
      },
      {
        "box": {
          "id": "optical",
          "maxclass": "toggle",
          "patching_rect": [
            650.0,
            690.0,
            22.0,
            22.0
          ],
          "varname": "optical",
          "parameter_enable": 0,
          "uncheckedcolor": [
            0,
            0,
            0,
            0
          ]
        }
      },
      {
        "box": {
          "id": "node110",
          "maxclass": "newobj",
          "patching_rect": [
            650.0,
            735.0,
            175.0,
            22.0
          ],
          "varname": "node110",
          "text": "prepend optical"
        }
      },
      {
        "box": {
          "id": "node111",
          "maxclass": "newobj",
          "patching_rect": [
            650.0,
            775.0,
            150.0,
            22.0
          ],
          "varname": "node111",
          "text": "s #0-engine"
        }
      },
      {
        "box": {
          "id": "node112",
          "maxclass": "newobj",
          "patching_rect": [
            960.0,
            650.0,
            120.0,
            22.0
          ],
          "varname": "node112",
          "text": "r #0-rgb1"
        }
      },
      {
        "box": {
          "id": "rgb1",
          "maxclass": "led",
          "patching_rect": [
            960.0,
            690.0,
            24.0,
            24.0
          ],
          "varname": "rgb1",
          "ignoreclick": 1,
          "bgcolor": [
            0.91,
            0.91,
            0.91,
            1.0
          ],
          "oncolor": [
            0,
            0,
            0,
            1
          ],
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "node118",
          "maxclass": "newobj",
          "patching_rect": [
            30.0,
            830.0,
            90.0,
            22.0
          ],
          "varname": "node118",
          "text": "notein"
        }
      },
      {
        "box": {
          "id": "pack",
          "maxclass": "newobj",
          "patching_rect": [
            30.0,
            875.0,
            145.0,
            22.0
          ],
          "varname": "pack",
          "text": "pack 0 0"
        }
      },
      {
        "box": {
          "id": "node120",
          "maxclass": "newobj",
          "patching_rect": [
            205.0,
            830.0,
            90.0,
            22.0
          ],
          "varname": "node120",
          "text": "ctlin"
        }
      },
      {
        "box": {
          "id": "ccpack",
          "maxclass": "newobj",
          "patching_rect": [
            205.0,
            875.0,
            145.0,
            22.0
          ],
          "varname": "ccpack",
          "text": "pack 0 0"
        }
      },
      {
        "box": {
          "id": "midi_inputs",
          "maxclass": "newobj",
          "patching_rect": [
            30.0,
            920.0,
            320.0,
            22.0
          ],
          "varname": "midi_inputs",
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 9,
              "minor": 1,
              "revision": 2,
              "architecture": "arm64",
              "modernui": 1
            },
            "classnamespace": "box",
            "rect": [
              90.0,
              80.0,
              1450.0,
              900.0
            ],
            "default_fontname": "Arial",
            "default_fontsize": 12.0,
            "default_fontface": 0,
            "openinpresentation": 0,
            "bgcolor": [
              0.91,
              0.91,
              0.91,
              1.0
            ],
            "editing_bgcolor": [
              0.91,
              0.91,
              0.91,
              1.0
            ],
            "locked_bgcolor": [
              0.91,
              0.91,
              0.91,
              1.0
            ],
            "gridsize": [
              10.0,
              10.0
            ],
            "gridonopen": 0,
            "gridsnaponopen": 0,
            "boxes": [
              {
                "box": {
                  "id": "node2",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    65.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node2",
                  "text": "inlet"
                }
              },
              {
                "box": {
                  "id": "node3",
                  "maxclass": "newobj",
                  "patching_rect": [
                    600.0,
                    65.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node3",
                  "text": "inlet"
                }
              },
              {
                "box": {
                  "id": "node4",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    120.0,
                    520.0,
                    22.0
                  ],
                  "varname": "node4",
                  "text": "route 60 61 62 63 64 65"
                }
              },
              {
                "box": {
                  "id": "node5",
                  "maxclass": "newobj",
                  "patching_rect": [
                    600.0,
                    110.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node5",
                  "text": "zl.rev"
                }
              },
              {
                "box": {
                  "id": "node6",
                  "maxclass": "newobj",
                  "patching_rect": [
                    600.0,
                    170.0,
                    780.0,
                    22.0
                  ],
                  "varname": "node6",
                  "text": "route 60 61 62 63 64 20 21 22 23 24 25",
                  "numoutlets": 12
                }
              },
              {
                "box": {
                  "id": "node7",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    240.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node7",
                  "text": "> 0"
                }
              },
              {
                "box": {
                  "id": "node8",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    285.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node8",
                  "text": "s #0-ui-pad-a"
                }
              },
              {
                "box": {
                  "id": "node9",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    455.0,
                    180.0,
                    22.0
                  ],
                  "varname": "node9",
                  "text": "s #0-raw-a"
                }
              },
              {
                "box": {
                  "id": "node10",
                  "maxclass": "newobj",
                  "patching_rect": [
                    255.0,
                    240.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node10",
                  "text": "> 0"
                }
              },
              {
                "box": {
                  "id": "node11",
                  "maxclass": "newobj",
                  "patching_rect": [
                    255.0,
                    285.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node11",
                  "text": "s #0-ui-pad-b"
                }
              },
              {
                "box": {
                  "id": "node12",
                  "maxclass": "newobj",
                  "patching_rect": [
                    255.0,
                    455.0,
                    180.0,
                    22.0
                  ],
                  "varname": "node12",
                  "text": "s #0-raw-b"
                }
              },
              {
                "box": {
                  "id": "node13",
                  "maxclass": "newobj",
                  "patching_rect": [
                    480.0,
                    240.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node13",
                  "text": "> 0"
                }
              },
              {
                "box": {
                  "id": "node14",
                  "maxclass": "newobj",
                  "patching_rect": [
                    480.0,
                    285.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node14",
                  "text": "s #0-ui-pad-c"
                }
              },
              {
                "box": {
                  "id": "node15",
                  "maxclass": "newobj",
                  "patching_rect": [
                    480.0,
                    455.0,
                    180.0,
                    22.0
                  ],
                  "varname": "node15",
                  "text": "s #0-raw-c"
                }
              },
              {
                "box": {
                  "id": "node16",
                  "maxclass": "newobj",
                  "patching_rect": [
                    705.0,
                    240.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node16",
                  "text": "> 0"
                }
              },
              {
                "box": {
                  "id": "node17",
                  "maxclass": "newobj",
                  "patching_rect": [
                    705.0,
                    285.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node17",
                  "text": "s #0-ui-pad-d"
                }
              },
              {
                "box": {
                  "id": "node18",
                  "maxclass": "newobj",
                  "patching_rect": [
                    705.0,
                    455.0,
                    180.0,
                    22.0
                  ],
                  "varname": "node18",
                  "text": "s #0-raw-d"
                }
              },
              {
                "box": {
                  "id": "node19",
                  "maxclass": "newobj",
                  "patching_rect": [
                    930.0,
                    240.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node19",
                  "text": "> 0"
                }
              },
              {
                "box": {
                  "id": "node20",
                  "maxclass": "newobj",
                  "patching_rect": [
                    930.0,
                    285.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node20",
                  "text": "s #0-ui-pad-e"
                }
              },
              {
                "box": {
                  "id": "node21",
                  "maxclass": "newobj",
                  "patching_rect": [
                    930.0,
                    455.0,
                    180.0,
                    22.0
                  ],
                  "varname": "node21",
                  "text": "s #0-raw-e"
                }
              },
              {
                "box": {
                  "id": "node22",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1155.0,
                    240.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node22",
                  "text": "> 0"
                }
              },
              {
                "box": {
                  "id": "node23",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1155.0,
                    285.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node23",
                  "text": "s #0-ui-pad-f"
                }
              },
              {
                "box": {
                  "id": "node24",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1155.0,
                    455.0,
                    180.0,
                    22.0
                  ],
                  "varname": "node24",
                  "text": "s #0-raw-f"
                }
              },
              {
                "box": {
                  "id": "node25",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    350.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node25",
                  "text": "/ 127."
                }
              },
              {
                "box": {
                  "id": "node26",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    395.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node26",
                  "text": "s #0-ui-pitch"
                }
              },
              {
                "box": {
                  "id": "node27",
                  "maxclass": "newobj",
                  "patching_rect": [
                    305.0,
                    350.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node27",
                  "text": "/ 127."
                }
              },
              {
                "box": {
                  "id": "node28",
                  "maxclass": "newobj",
                  "patching_rect": [
                    305.0,
                    395.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node28",
                  "text": "s #0-ui-material"
                }
              },
              {
                "box": {
                  "id": "node29",
                  "maxclass": "newobj",
                  "patching_rect": [
                    580.0,
                    350.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node29",
                  "text": "/ 127."
                }
              },
              {
                "box": {
                  "id": "node30",
                  "maxclass": "newobj",
                  "patching_rect": [
                    580.0,
                    395.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node30",
                  "text": "s #0-ui-motion"
                }
              },
              {
                "box": {
                  "id": "node31",
                  "maxclass": "newobj",
                  "patching_rect": [
                    855.0,
                    350.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node31",
                  "text": "/ 127."
                }
              },
              {
                "box": {
                  "id": "node32",
                  "maxclass": "newobj",
                  "patching_rect": [
                    855.0,
                    395.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node32",
                  "text": "s #0-ui-coupling"
                }
              },
              {
                "box": {
                  "id": "node33",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1130.0,
                    350.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node33",
                  "text": "/ 127."
                }
              },
              {
                "box": {
                  "id": "node34",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1130.0,
                    395.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node34",
                  "text": "s #0-ui-light"
                }
              },
              {
                "box": {
                  "id": "node37",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    530.0,
                    230.0,
                    22.0
                  ],
                  "varname": "node37",
                  "text": "r #0-midi-touch-enable"
                }
              },
              {
                "box": {
                  "id": "node38",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    575.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node38",
                  "text": "sel 0"
                }
              },
              {
                "box": {
                  "id": "restore_strengths",
                  "maxclass": "message",
                  "patching_rect": [
                    30.0,
                    620.0,
                    80.0,
                    22.0
                  ],
                  "varname": "restore_strengths",
                  "text": "1."
                }
              },
              {
                "box": {
                  "id": "node40",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    670.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node40",
                  "text": "s #0-ui-strength-a"
                }
              },
              {
                "box": {
                  "id": "node41",
                  "maxclass": "newobj",
                  "patching_rect": [
                    255.0,
                    670.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node41",
                  "text": "s #0-ui-strength-b"
                }
              },
              {
                "box": {
                  "id": "node42",
                  "maxclass": "newobj",
                  "patching_rect": [
                    480.0,
                    670.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node42",
                  "text": "s #0-ui-strength-c"
                }
              },
              {
                "box": {
                  "id": "node43",
                  "maxclass": "newobj",
                  "patching_rect": [
                    705.0,
                    670.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node43",
                  "text": "s #0-ui-strength-d"
                }
              },
              {
                "box": {
                  "id": "node44",
                  "maxclass": "newobj",
                  "patching_rect": [
                    930.0,
                    670.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node44",
                  "text": "s #0-ui-strength-e"
                }
              },
              {
                "box": {
                  "id": "node45",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1155.0,
                    670.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node45",
                  "text": "s #0-ui-strength-f"
                }
              },
              {
                "box": {
                  "id": "node46",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    740.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node46",
                  "text": "key"
                }
              },
              {
                "box": {
                  "id": "node47",
                  "maxclass": "newobj",
                  "patching_rect": [
                    700.0,
                    740.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node47",
                  "text": "keyup"
                }
              },
              {
                "box": {
                  "id": "node48",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    780.0,
                    560.0,
                    22.0
                  ],
                  "varname": "node48",
                  "text": "sel 97 115 100 102 103 104"
                }
              },
              {
                "box": {
                  "id": "node49",
                  "maxclass": "newobj",
                  "patching_rect": [
                    700.0,
                    780.0,
                    560.0,
                    22.0
                  ],
                  "varname": "node49",
                  "text": "sel 97 115 100 102 103 104"
                }
              },
              {
                "box": {
                  "id": "key_on_a",
                  "maxclass": "message",
                  "patching_rect": [
                    30.0,
                    830.0,
                    60.0,
                    22.0
                  ],
                  "varname": "key_on_a",
                  "text": "1"
                }
              },
              {
                "box": {
                  "id": "key_off_a",
                  "maxclass": "message",
                  "patching_rect": [
                    30.0,
                    880.0,
                    60.0,
                    22.0
                  ],
                  "varname": "key_off_a",
                  "text": "0"
                }
              },
              {
                "box": {
                  "id": "node52",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    925.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node52",
                  "text": "s #0-ui-pad-a"
                }
              },
              {
                "box": {
                  "id": "node53",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    965.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node53",
                  "text": "s #0-ui-pad-a"
                }
              },
              {
                "box": {
                  "id": "key_on_b",
                  "maxclass": "message",
                  "patching_rect": [
                    255.0,
                    830.0,
                    60.0,
                    22.0
                  ],
                  "varname": "key_on_b",
                  "text": "1"
                }
              },
              {
                "box": {
                  "id": "key_off_b",
                  "maxclass": "message",
                  "patching_rect": [
                    255.0,
                    880.0,
                    60.0,
                    22.0
                  ],
                  "varname": "key_off_b",
                  "text": "0"
                }
              },
              {
                "box": {
                  "id": "node56",
                  "maxclass": "newobj",
                  "patching_rect": [
                    255.0,
                    925.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node56",
                  "text": "s #0-ui-pad-b"
                }
              },
              {
                "box": {
                  "id": "node57",
                  "maxclass": "newobj",
                  "patching_rect": [
                    255.0,
                    965.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node57",
                  "text": "s #0-ui-pad-b"
                }
              },
              {
                "box": {
                  "id": "key_on_c",
                  "maxclass": "message",
                  "patching_rect": [
                    480.0,
                    830.0,
                    60.0,
                    22.0
                  ],
                  "varname": "key_on_c",
                  "text": "1"
                }
              },
              {
                "box": {
                  "id": "key_off_c",
                  "maxclass": "message",
                  "patching_rect": [
                    480.0,
                    880.0,
                    60.0,
                    22.0
                  ],
                  "varname": "key_off_c",
                  "text": "0"
                }
              },
              {
                "box": {
                  "id": "node60",
                  "maxclass": "newobj",
                  "patching_rect": [
                    480.0,
                    925.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node60",
                  "text": "s #0-ui-pad-c"
                }
              },
              {
                "box": {
                  "id": "node61",
                  "maxclass": "newobj",
                  "patching_rect": [
                    480.0,
                    965.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node61",
                  "text": "s #0-ui-pad-c"
                }
              },
              {
                "box": {
                  "id": "key_on_d",
                  "maxclass": "message",
                  "patching_rect": [
                    705.0,
                    830.0,
                    60.0,
                    22.0
                  ],
                  "varname": "key_on_d",
                  "text": "1"
                }
              },
              {
                "box": {
                  "id": "key_off_d",
                  "maxclass": "message",
                  "patching_rect": [
                    705.0,
                    880.0,
                    60.0,
                    22.0
                  ],
                  "varname": "key_off_d",
                  "text": "0"
                }
              },
              {
                "box": {
                  "id": "node64",
                  "maxclass": "newobj",
                  "patching_rect": [
                    705.0,
                    925.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node64",
                  "text": "s #0-ui-pad-d"
                }
              },
              {
                "box": {
                  "id": "node65",
                  "maxclass": "newobj",
                  "patching_rect": [
                    705.0,
                    965.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node65",
                  "text": "s #0-ui-pad-d"
                }
              },
              {
                "box": {
                  "id": "key_on_e",
                  "maxclass": "message",
                  "patching_rect": [
                    930.0,
                    830.0,
                    60.0,
                    22.0
                  ],
                  "varname": "key_on_e",
                  "text": "1"
                }
              },
              {
                "box": {
                  "id": "key_off_e",
                  "maxclass": "message",
                  "patching_rect": [
                    930.0,
                    880.0,
                    60.0,
                    22.0
                  ],
                  "varname": "key_off_e",
                  "text": "0"
                }
              },
              {
                "box": {
                  "id": "node68",
                  "maxclass": "newobj",
                  "patching_rect": [
                    930.0,
                    925.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node68",
                  "text": "s #0-ui-pad-e"
                }
              },
              {
                "box": {
                  "id": "node69",
                  "maxclass": "newobj",
                  "patching_rect": [
                    930.0,
                    965.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node69",
                  "text": "s #0-ui-pad-e"
                }
              },
              {
                "box": {
                  "id": "key_on_f",
                  "maxclass": "message",
                  "patching_rect": [
                    1155.0,
                    830.0,
                    60.0,
                    22.0
                  ],
                  "varname": "key_on_f",
                  "text": "1"
                }
              },
              {
                "box": {
                  "id": "key_off_f",
                  "maxclass": "message",
                  "patching_rect": [
                    1155.0,
                    880.0,
                    60.0,
                    22.0
                  ],
                  "varname": "key_off_f",
                  "text": "0"
                }
              },
              {
                "box": {
                  "id": "node72",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1155.0,
                    925.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node72",
                  "text": "s #0-ui-pad-f"
                }
              },
              {
                "box": {
                  "id": "node73",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1155.0,
                    965.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node73",
                  "text": "s #0-ui-pad-f"
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "node2",
                    0
                  ],
                  "destination": [
                    "node4",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node3",
                    0
                  ],
                  "destination": [
                    "node5",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node5",
                    0
                  ],
                  "destination": [
                    "node6",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node4",
                    0
                  ],
                  "destination": [
                    "node7",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node7",
                    0
                  ],
                  "destination": [
                    "node8",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node6",
                    5
                  ],
                  "destination": [
                    "node9",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node4",
                    1
                  ],
                  "destination": [
                    "node10",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node10",
                    0
                  ],
                  "destination": [
                    "node11",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node6",
                    6
                  ],
                  "destination": [
                    "node12",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node4",
                    2
                  ],
                  "destination": [
                    "node13",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node13",
                    0
                  ],
                  "destination": [
                    "node14",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node6",
                    7
                  ],
                  "destination": [
                    "node15",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node4",
                    3
                  ],
                  "destination": [
                    "node16",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node16",
                    0
                  ],
                  "destination": [
                    "node17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node6",
                    8
                  ],
                  "destination": [
                    "node18",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node4",
                    4
                  ],
                  "destination": [
                    "node19",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node19",
                    0
                  ],
                  "destination": [
                    "node20",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node6",
                    9
                  ],
                  "destination": [
                    "node21",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node4",
                    5
                  ],
                  "destination": [
                    "node22",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node22",
                    0
                  ],
                  "destination": [
                    "node23",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node6",
                    10
                  ],
                  "destination": [
                    "node24",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node6",
                    0
                  ],
                  "destination": [
                    "node25",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node25",
                    0
                  ],
                  "destination": [
                    "node26",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node6",
                    1
                  ],
                  "destination": [
                    "node27",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node27",
                    0
                  ],
                  "destination": [
                    "node28",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node6",
                    2
                  ],
                  "destination": [
                    "node29",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node29",
                    0
                  ],
                  "destination": [
                    "node30",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node6",
                    3
                  ],
                  "destination": [
                    "node31",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node31",
                    0
                  ],
                  "destination": [
                    "node32",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node6",
                    4
                  ],
                  "destination": [
                    "node33",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node33",
                    0
                  ],
                  "destination": [
                    "node34",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node37",
                    0
                  ],
                  "destination": [
                    "node38",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node38",
                    0
                  ],
                  "destination": [
                    "restore_strengths",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "restore_strengths",
                    0
                  ],
                  "destination": [
                    "node40",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "restore_strengths",
                    0
                  ],
                  "destination": [
                    "node41",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "restore_strengths",
                    0
                  ],
                  "destination": [
                    "node42",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "restore_strengths",
                    0
                  ],
                  "destination": [
                    "node43",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "restore_strengths",
                    0
                  ],
                  "destination": [
                    "node44",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "restore_strengths",
                    0
                  ],
                  "destination": [
                    "node45",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node46",
                    0
                  ],
                  "destination": [
                    "node48",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node47",
                    0
                  ],
                  "destination": [
                    "node49",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node48",
                    0
                  ],
                  "destination": [
                    "key_on_a",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node49",
                    0
                  ],
                  "destination": [
                    "key_off_a",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "key_on_a",
                    0
                  ],
                  "destination": [
                    "node52",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "key_off_a",
                    0
                  ],
                  "destination": [
                    "node53",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node48",
                    1
                  ],
                  "destination": [
                    "key_on_b",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node49",
                    1
                  ],
                  "destination": [
                    "key_off_b",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "key_on_b",
                    0
                  ],
                  "destination": [
                    "node56",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "key_off_b",
                    0
                  ],
                  "destination": [
                    "node57",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node48",
                    2
                  ],
                  "destination": [
                    "key_on_c",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node49",
                    2
                  ],
                  "destination": [
                    "key_off_c",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "key_on_c",
                    0
                  ],
                  "destination": [
                    "node60",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "key_off_c",
                    0
                  ],
                  "destination": [
                    "node61",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node48",
                    3
                  ],
                  "destination": [
                    "key_on_d",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node49",
                    3
                  ],
                  "destination": [
                    "key_off_d",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "key_on_d",
                    0
                  ],
                  "destination": [
                    "node64",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "key_off_d",
                    0
                  ],
                  "destination": [
                    "node65",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node48",
                    4
                  ],
                  "destination": [
                    "key_on_e",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node49",
                    4
                  ],
                  "destination": [
                    "key_off_e",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "key_on_e",
                    0
                  ],
                  "destination": [
                    "node68",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "key_off_e",
                    0
                  ],
                  "destination": [
                    "node69",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node48",
                    5
                  ],
                  "destination": [
                    "key_on_f",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node49",
                    5
                  ],
                  "destination": [
                    "key_off_f",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "key_on_f",
                    0
                  ],
                  "destination": [
                    "node72",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "key_off_f",
                    0
                  ],
                  "destination": [
                    "node73",
                    0
                  ]
                }
              }
            ],
            "autosave": 0
          },
          "numinlets": 2,
          "numoutlets": 0,
          "text": "p"
        }
      },
      {
        "box": {
          "id": "node123",
          "maxclass": "newobj",
          "patching_rect": [
            445.0,
            825.0,
            150.0,
            22.0
          ],
          "varname": "node123",
          "text": "r #0-engine"
        }
      },
      {
        "box": {
          "id": "engine",
          "maxclass": "newobj",
          "patching_rect": [
            445.0,
            870.0,
            400.0,
            26.0
          ],
          "varname": "engine",
          "numinlets": 1,
          "numoutlets": 4,
          "outlettype": [
            "signal",
            "signal",
            "signal",
            "signal"
          ],
          "text": "gen~ emor_core @nocache 1"
        }
      },
      {
        "box": {
          "id": "open_engine",
          "maxclass": "message",
          "patching_rect": [
            840.0,
            825.0,
            65.0,
            22.0
          ],
          "varname": "open_engine",
          "text": "open"
        }
      },
      {
        "box": {
          "id": "audio",
          "maxclass": "ezdac~",
          "patching_rect": [
            455.0,
            950.0,
            44.0,
            44.0
          ],
          "varname": "audio",
          "numinlets": 2,
          "numoutlets": 0
        }
      },
      {
        "box": {
          "id": "node128",
          "maxclass": "newobj",
          "patching_rect": [
            375.0,
            1015.0,
            150.0,
            22.0
          ],
          "varname": "node128",
          "text": "r #0-audio-off"
        }
      },
      {
        "box": {
          "id": "meter_0",
          "maxclass": "meter~",
          "patching_rect": [
            535.0,
            950.0,
            18.0,
            70.0
          ],
          "varname": "meter_0",
          "numinlets": 1,
          "numoutlets": 1
        }
      },
      {
        "box": {
          "id": "meter_1",
          "maxclass": "meter~",
          "patching_rect": [
            570.0,
            950.0,
            18.0,
            70.0
          ],
          "varname": "meter_1",
          "numinlets": 1,
          "numoutlets": 1
        }
      },
      {
        "box": {
          "id": "rgb_adapters",
          "maxclass": "newobj",
          "patching_rect": [
            650.0,
            950.0,
            190.0,
            22.0
          ],
          "varname": "rgb_adapters",
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 9,
              "minor": 1,
              "revision": 2,
              "architecture": "arm64",
              "modernui": 1
            },
            "classnamespace": "box",
            "rect": [
              90.0,
              80.0,
              1050.0,
              720.0
            ],
            "default_fontname": "Arial",
            "default_fontsize": 12.0,
            "default_fontface": 0,
            "openinpresentation": 0,
            "bgcolor": [
              0.91,
              0.91,
              0.91,
              1.0
            ],
            "editing_bgcolor": [
              0.91,
              0.91,
              0.91,
              1.0
            ],
            "locked_bgcolor": [
              0.91,
              0.91,
              0.91,
              1.0
            ],
            "gridsize": [
              10.0,
              10.0
            ],
            "gridonopen": 0,
            "gridsnaponopen": 0,
            "boxes": [
              {
                "box": {
                  "id": "node2",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    70.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node2",
                  "text": "inlet"
                }
              },
              {
                "box": {
                  "id": "node4",
                  "maxclass": "newobj",
                  "patching_rect": [
                    350.0,
                    100.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node4",
                  "text": "qmetro 50"
                }
              },
              {
                "box": {
                  "id": "node5",
                  "maxclass": "newobj",
                  "patching_rect": [
                    350.0,
                    60.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node5",
                  "text": "loadmess 1"
                }
              },
              {
                "box": {
                  "id": "node6",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    135.0,
                    140.0,
                    22.0
                  ],
                  "varname": "node6",
                  "text": "snapshot~"
                }
              },
              {
                "box": {
                  "id": "node7",
                  "maxclass": "newobj",
                  "patching_rect": [
                    210.0,
                    135.0,
                    140.0,
                    22.0
                  ],
                  "varname": "node7",
                  "text": "* 4."
                }
              },
              {
                "box": {
                  "id": "node8",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    185.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node8",
                  "text": "clip 0. 1."
                }
              },
              {
                "box": {
                  "id": "node9",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    230.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node9",
                  "text": "s #0-energy-value"
                }
              },
              {
                "box": {
                  "id": "node10",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    280.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node10",
                  "text": "t f f f"
                }
              },
              {
                "box": {
                  "id": "node11",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    440.0,
                    220.0,
                    22.0
                  ],
                  "varname": "node11",
                  "text": "pak 0. 0. 0. 1."
                }
              },
              {
                "box": {
                  "id": "node12",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    355.0,
                    145.0,
                    22.0
                  ],
                  "varname": "node12",
                  "text": "* 0."
                }
              },
              {
                "box": {
                  "id": "node13",
                  "maxclass": "newobj",
                  "patching_rect": [
                    180.0,
                    355.0,
                    145.0,
                    22.0
                  ],
                  "varname": "node13",
                  "text": "* .9"
                }
              },
              {
                "box": {
                  "id": "node14",
                  "maxclass": "newobj",
                  "patching_rect": [
                    330.0,
                    355.0,
                    145.0,
                    22.0
                  ],
                  "varname": "node14",
                  "text": "* 1."
                }
              },
              {
                "box": {
                  "id": "node15",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    490.0,
                    220.0,
                    22.0
                  ],
                  "varname": "node15",
                  "text": "prepend oncolor"
                }
              },
              {
                "box": {
                  "id": "node16",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    535.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node16",
                  "text": "s #0-rgb1"
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "node5",
                    0
                  ],
                  "destination": [
                    "node4",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node2",
                    0
                  ],
                  "destination": [
                    "node6",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node4",
                    0
                  ],
                  "destination": [
                    "node6",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node6",
                    0
                  ],
                  "destination": [
                    "node7",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node7",
                    0
                  ],
                  "destination": [
                    "node8",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node8",
                    0
                  ],
                  "destination": [
                    "node9",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node8",
                    0
                  ],
                  "destination": [
                    "node10",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node10",
                    0
                  ],
                  "destination": [
                    "node12",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node12",
                    0
                  ],
                  "destination": [
                    "node11",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node10",
                    1
                  ],
                  "destination": [
                    "node13",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node13",
                    0
                  ],
                  "destination": [
                    "node11",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node10",
                    2
                  ],
                  "destination": [
                    "node14",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node14",
                    0
                  ],
                  "destination": [
                    "node11",
                    2
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node11",
                    0
                  ],
                  "destination": [
                    "node15",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node15",
                    0
                  ],
                  "destination": [
                    "node16",
                    0
                  ]
                }
              }
            ],
            "autosave": 0
          },
          "numinlets": 1,
          "numoutlets": 0,
          "text": "p"
        }
      },
      {
        "box": {
          "id": "panic",
          "maxclass": "button",
          "patching_rect": [
            960.0,
            850.0,
            24.0,
            24.0
          ],
          "varname": "panic",
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "panic_adapter",
          "maxclass": "newobj",
          "patching_rect": [
            960.0,
            900.0,
            220.0,
            22.0
          ],
          "varname": "panic_adapter",
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 9,
              "minor": 1,
              "revision": 2,
              "architecture": "arm64",
              "modernui": 1
            },
            "classnamespace": "box",
            "rect": [
              90.0,
              80.0,
              1160.0,
              350.0
            ],
            "default_fontname": "Arial",
            "default_fontsize": 12.0,
            "default_fontface": 0,
            "openinpresentation": 0,
            "bgcolor": [
              0.91,
              0.91,
              0.91,
              1.0
            ],
            "editing_bgcolor": [
              0.91,
              0.91,
              0.91,
              1.0
            ],
            "locked_bgcolor": [
              0.91,
              0.91,
              0.91,
              1.0
            ],
            "gridsize": [
              10.0,
              10.0
            ],
            "gridonopen": 0,
            "gridsnaponopen": 0,
            "boxes": [
              {
                "box": {
                  "id": "node1",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    30.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node1",
                  "text": "inlet"
                }
              },
              {
                "box": {
                  "id": "node2",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    80.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node2",
                  "text": "t b b b"
                }
              },
              {
                "box": {
                  "id": "zero",
                  "maxclass": "message",
                  "patching_rect": [
                    30.0,
                    130.0,
                    70.0,
                    22.0
                  ],
                  "varname": "zero",
                  "text": "0"
                }
              },
              {
                "box": {
                  "id": "reset",
                  "maxclass": "message",
                  "patching_rect": [
                    270.0,
                    130.0,
                    110.0,
                    22.0
                  ],
                  "varname": "reset",
                  "text": "reset"
                }
              },
              {
                "box": {
                  "id": "audio_off",
                  "maxclass": "message",
                  "patching_rect": [
                    510.0,
                    130.0,
                    70.0,
                    22.0
                  ],
                  "varname": "audio_off",
                  "text": "0"
                }
              },
              {
                "box": {
                  "id": "node6",
                  "maxclass": "newobj",
                  "patching_rect": [
                    270.0,
                    185.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node6",
                  "text": "s #0-engine"
                }
              },
              {
                "box": {
                  "id": "node7",
                  "maxclass": "newobj",
                  "patching_rect": [
                    510.0,
                    185.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node7",
                  "text": "s #0-audio-off"
                }
              },
              {
                "box": {
                  "id": "node8",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    250.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node8",
                  "text": "s #0-ui-pad-a"
                }
              },
              {
                "box": {
                  "id": "node9",
                  "maxclass": "newobj",
                  "patching_rect": [
                    210.0,
                    250.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node9",
                  "text": "s #0-ui-pad-b"
                }
              },
              {
                "box": {
                  "id": "node10",
                  "maxclass": "newobj",
                  "patching_rect": [
                    390.0,
                    250.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node10",
                  "text": "s #0-ui-pad-c"
                }
              },
              {
                "box": {
                  "id": "node11",
                  "maxclass": "newobj",
                  "patching_rect": [
                    570.0,
                    250.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node11",
                  "text": "s #0-ui-pad-d"
                }
              },
              {
                "box": {
                  "id": "node12",
                  "maxclass": "newobj",
                  "patching_rect": [
                    750.0,
                    250.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node12",
                  "text": "s #0-ui-pad-e"
                }
              },
              {
                "box": {
                  "id": "node13",
                  "maxclass": "newobj",
                  "patching_rect": [
                    930.0,
                    250.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node13",
                  "text": "s #0-ui-pad-f"
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "node1",
                    0
                  ],
                  "destination": [
                    "node2",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node2",
                    2
                  ],
                  "destination": [
                    "zero",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node2",
                    1
                  ],
                  "destination": [
                    "reset",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node2",
                    0
                  ],
                  "destination": [
                    "audio_off",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "reset",
                    0
                  ],
                  "destination": [
                    "node6",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "audio_off",
                    0
                  ],
                  "destination": [
                    "node7",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "zero",
                    0
                  ],
                  "destination": [
                    "node8",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "zero",
                    0
                  ],
                  "destination": [
                    "node9",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "zero",
                    0
                  ],
                  "destination": [
                    "node10",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "zero",
                    0
                  ],
                  "destination": [
                    "node11",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "zero",
                    0
                  ],
                  "destination": [
                    "node12",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "zero",
                    0
                  ],
                  "destination": [
                    "node13",
                    0
                  ]
                }
              }
            ],
            "autosave": 0
          },
          "numinlets": 1,
          "numoutlets": 0,
          "text": "p"
        }
      },
      {
        "box": {
          "id": "midi_touch_enable",
          "maxclass": "toggle",
          "patching_rect": [
            30.0,
            980.0,
            22.0,
            22.0
          ],
          "varname": "midi_touch_enable",
          "parameter_enable": 0,
          "uncheckedcolor": [
            0,
            0,
            0,
            0
          ]
        }
      },
      {
        "box": {
          "id": "node137",
          "maxclass": "newobj",
          "patching_rect": [
            30.0,
            1020.0,
            150.0,
            22.0
          ],
          "varname": "node137",
          "text": "s #0-midi-touch-enable"
        }
      },
      {
        "box": {
          "id": "node138",
          "maxclass": "newobj",
          "patching_rect": [
            30.0,
            1060.0,
            150.0,
            22.0
          ],
          "varname": "node138",
          "text": "r #0-ui-midi-touch-enable"
        }
      },
      {
        "box": {
          "id": "calibration_open",
          "maxclass": "message",
          "patching_rect": [
            960.0,
            980.0,
            65.0,
            22.0
          ],
          "varname": "calibration_open",
          "text": "open"
        }
      },
      {
        "box": {
          "id": "node141",
          "maxclass": "newobj",
          "patching_rect": [
            960.0,
            1020.0,
            100.0,
            22.0
          ],
          "varname": "node141",
          "text": "pcontrol"
        }
      },
      {
        "box": {
          "id": "touch_calibration",
          "maxclass": "newobj",
          "patching_rect": [
            1080.0,
            1020.0,
            200.0,
            22.0
          ],
          "varname": "touch_calibration",
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 9,
              "minor": 1,
              "revision": 2,
              "architecture": "arm64",
              "modernui": 1
            },
            "classnamespace": "box",
            "rect": [
              90.0,
              80.0,
              1220.0,
              720.0
            ],
            "default_fontname": "Arial",
            "default_fontsize": 12.0,
            "default_fontface": 0,
            "openinpresentation": 0,
            "bgcolor": [
              0.91,
              0.91,
              0.91,
              1.0
            ],
            "editing_bgcolor": [
              0.91,
              0.91,
              0.91,
              1.0
            ],
            "locked_bgcolor": [
              0.91,
              0.91,
              0.91,
              1.0
            ],
            "gridsize": [
              10.0,
              10.0
            ],
            "gridonopen": 0,
            "gridsnaponopen": 0,
            "boxes": [
              {
                "box": {
                  "id": "node1",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1050.0,
                    720.0,
                    100.0,
                    22.0
                  ],
                  "varname": "node1",
                  "text": "inlet"
                }
              },
              {
                "box": {
                  "id": "node5",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    640.0,
                    250.0,
                    22.0
                  ],
                  "varname": "node5",
                  "text": "r #0-midi-touch-enable"
                }
              },
              {
                "box": {
                  "id": "node7",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    165.0,
                    180.0,
                    22.0
                  ],
                  "varname": "node7",
                  "text": "r #0-raw-a"
                }
              },
              {
                "box": {
                  "id": "raw_a",
                  "maxclass": "flonum",
                  "patching_rect": [
                    30.0,
                    205.0,
                    120.0,
                    22.0
                  ],
                  "varname": "raw_a",
                  "format": 6,
                  "ignoreclick": 1
                }
              },
              {
                "box": {
                  "id": "node9",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    255.0,
                    80.0,
                    22.0
                  ],
                  "varname": "node9",
                  "text": "f 0."
                }
              },
              {
                "box": {
                  "id": "node10",
                  "maxclass": "newobj",
                  "patching_rect": [
                    120.0,
                    255.0,
                    80.0,
                    22.0
                  ],
                  "varname": "node10",
                  "text": "f 127."
                }
              },
              {
                "box": {
                  "id": "capture_low_a",
                  "maxclass": "textbutton",
                  "patching_rect": [
                    30.0,
                    300.0,
                    80.0,
                    22.0
                  ],
                  "varname": "capture_low_a",
                  "mode": 0,
                  "bgcolor": [
                    0.83,
                    0.83,
                    0.83,
                    1.0
                  ],
                  "textcolor": [
                    0.12,
                    0.12,
                    0.12,
                    1.0
                  ],
                  "fontsize": 12.0,
                  "text": "",
                  "texton": ""
                }
              },
              {
                "box": {
                  "id": "capture_high_a",
                  "maxclass": "textbutton",
                  "patching_rect": [
                    120.0,
                    300.0,
                    80.0,
                    22.0
                  ],
                  "varname": "capture_high_a",
                  "mode": 0,
                  "bgcolor": [
                    0.83,
                    0.83,
                    0.83,
                    1.0
                  ],
                  "textcolor": [
                    0.12,
                    0.12,
                    0.12,
                    1.0
                  ],
                  "fontsize": 12.0,
                  "text": "",
                  "texton": ""
                }
              },
              {
                "box": {
                  "id": "cal_low_a",
                  "maxclass": "flonum",
                  "patching_rect": [
                    30.0,
                    345.0,
                    80.0,
                    22.0
                  ],
                  "varname": "cal_low_a",
                  "minimum": 0.0,
                  "maximum": 127.0,
                  "format": 6
                }
              },
              {
                "box": {
                  "id": "cal_high_a",
                  "maxclass": "flonum",
                  "patching_rect": [
                    120.0,
                    345.0,
                    80.0,
                    22.0
                  ],
                  "varname": "cal_high_a",
                  "minimum": 0.0,
                  "maximum": 127.0,
                  "format": 6
                }
              },
              {
                "box": {
                  "id": "node15",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    390.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node15",
                  "text": "t b f f"
                }
              },
              {
                "box": {
                  "id": "node16",
                  "maxclass": "newobj",
                  "patching_rect": [
                    120.0,
                    430.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node16",
                  "text": "+ 1."
                }
              },
              {
                "box": {
                  "id": "node17",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    475.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node17",
                  "text": "f 127."
                }
              },
              {
                "box": {
                  "id": "node18",
                  "maxclass": "newobj",
                  "patching_rect": [
                    120.0,
                    475.0,
                    100.0,
                    22.0
                  ],
                  "varname": "node18",
                  "text": "maximum 1."
                }
              },
              {
                "box": {
                  "id": "node19",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    525.0,
                    175.0,
                    22.0
                  ],
                  "varname": "node19",
                  "text": "scale 0. 127. 0. 1."
                }
              },
              {
                "box": {
                  "id": "node20",
                  "maxclass": "newobj",
                  "patching_rect": [
                    120.0,
                    390.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node20",
                  "text": "t f f"
                }
              },
              {
                "box": {
                  "id": "node21",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    565.0,
                    110.0,
                    22.0
                  ],
                  "varname": "node21",
                  "text": "clip 0. 1."
                }
              },
              {
                "box": {
                  "id": "node22",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    605.0,
                    100.0,
                    22.0
                  ],
                  "varname": "node22",
                  "text": "gate 1"
                }
              },
              {
                "box": {
                  "id": "node23",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    680.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node23",
                  "text": "s #0-ui-strength-a"
                }
              },
              {
                "box": {
                  "id": "node24",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30.0,
                    720.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node24",
                  "text": "loadmess 0.0"
                }
              },
              {
                "box": {
                  "id": "node25",
                  "maxclass": "newobj",
                  "patching_rect": [
                    120.0,
                    720.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node25",
                  "text": "loadmess 127.0"
                }
              },
              {
                "box": {
                  "id": "node27",
                  "maxclass": "newobj",
                  "patching_rect": [
                    225.0,
                    165.0,
                    180.0,
                    22.0
                  ],
                  "varname": "node27",
                  "text": "r #0-raw-b"
                }
              },
              {
                "box": {
                  "id": "raw_b",
                  "maxclass": "flonum",
                  "patching_rect": [
                    225.0,
                    205.0,
                    120.0,
                    22.0
                  ],
                  "varname": "raw_b",
                  "format": 6,
                  "ignoreclick": 1
                }
              },
              {
                "box": {
                  "id": "node29",
                  "maxclass": "newobj",
                  "patching_rect": [
                    225.0,
                    255.0,
                    80.0,
                    22.0
                  ],
                  "varname": "node29",
                  "text": "f 0."
                }
              },
              {
                "box": {
                  "id": "node30",
                  "maxclass": "newobj",
                  "patching_rect": [
                    315.0,
                    255.0,
                    80.0,
                    22.0
                  ],
                  "varname": "node30",
                  "text": "f 127."
                }
              },
              {
                "box": {
                  "id": "capture_low_b",
                  "maxclass": "textbutton",
                  "patching_rect": [
                    225.0,
                    300.0,
                    80.0,
                    22.0
                  ],
                  "varname": "capture_low_b",
                  "mode": 0,
                  "bgcolor": [
                    0.83,
                    0.83,
                    0.83,
                    1.0
                  ],
                  "textcolor": [
                    0.12,
                    0.12,
                    0.12,
                    1.0
                  ],
                  "fontsize": 12.0,
                  "text": "",
                  "texton": ""
                }
              },
              {
                "box": {
                  "id": "capture_high_b",
                  "maxclass": "textbutton",
                  "patching_rect": [
                    315.0,
                    300.0,
                    80.0,
                    22.0
                  ],
                  "varname": "capture_high_b",
                  "mode": 0,
                  "bgcolor": [
                    0.83,
                    0.83,
                    0.83,
                    1.0
                  ],
                  "textcolor": [
                    0.12,
                    0.12,
                    0.12,
                    1.0
                  ],
                  "fontsize": 12.0,
                  "text": "",
                  "texton": ""
                }
              },
              {
                "box": {
                  "id": "cal_low_b",
                  "maxclass": "flonum",
                  "patching_rect": [
                    225.0,
                    345.0,
                    80.0,
                    22.0
                  ],
                  "varname": "cal_low_b",
                  "minimum": 0.0,
                  "maximum": 127.0,
                  "format": 6
                }
              },
              {
                "box": {
                  "id": "cal_high_b",
                  "maxclass": "flonum",
                  "patching_rect": [
                    315.0,
                    345.0,
                    80.0,
                    22.0
                  ],
                  "varname": "cal_high_b",
                  "minimum": 0.0,
                  "maximum": 127.0,
                  "format": 6
                }
              },
              {
                "box": {
                  "id": "node35",
                  "maxclass": "newobj",
                  "patching_rect": [
                    225.0,
                    390.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node35",
                  "text": "t b f f"
                }
              },
              {
                "box": {
                  "id": "node36",
                  "maxclass": "newobj",
                  "patching_rect": [
                    315.0,
                    430.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node36",
                  "text": "+ 1."
                }
              },
              {
                "box": {
                  "id": "node37",
                  "maxclass": "newobj",
                  "patching_rect": [
                    225.0,
                    475.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node37",
                  "text": "f 127."
                }
              },
              {
                "box": {
                  "id": "node38",
                  "maxclass": "newobj",
                  "patching_rect": [
                    315.0,
                    475.0,
                    100.0,
                    22.0
                  ],
                  "varname": "node38",
                  "text": "maximum 1."
                }
              },
              {
                "box": {
                  "id": "node39",
                  "maxclass": "newobj",
                  "patching_rect": [
                    225.0,
                    525.0,
                    175.0,
                    22.0
                  ],
                  "varname": "node39",
                  "text": "scale 0. 127. 0. 1."
                }
              },
              {
                "box": {
                  "id": "node40",
                  "maxclass": "newobj",
                  "patching_rect": [
                    315.0,
                    390.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node40",
                  "text": "t f f"
                }
              },
              {
                "box": {
                  "id": "node41",
                  "maxclass": "newobj",
                  "patching_rect": [
                    225.0,
                    565.0,
                    110.0,
                    22.0
                  ],
                  "varname": "node41",
                  "text": "clip 0. 1."
                }
              },
              {
                "box": {
                  "id": "node42",
                  "maxclass": "newobj",
                  "patching_rect": [
                    225.0,
                    605.0,
                    100.0,
                    22.0
                  ],
                  "varname": "node42",
                  "text": "gate 1"
                }
              },
              {
                "box": {
                  "id": "node43",
                  "maxclass": "newobj",
                  "patching_rect": [
                    225.0,
                    680.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node43",
                  "text": "s #0-ui-strength-b"
                }
              },
              {
                "box": {
                  "id": "node44",
                  "maxclass": "newobj",
                  "patching_rect": [
                    225.0,
                    720.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node44",
                  "text": "loadmess 0.0"
                }
              },
              {
                "box": {
                  "id": "node45",
                  "maxclass": "newobj",
                  "patching_rect": [
                    315.0,
                    720.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node45",
                  "text": "loadmess 127.0"
                }
              },
              {
                "box": {
                  "id": "node47",
                  "maxclass": "newobj",
                  "patching_rect": [
                    420.0,
                    165.0,
                    180.0,
                    22.0
                  ],
                  "varname": "node47",
                  "text": "r #0-raw-c"
                }
              },
              {
                "box": {
                  "id": "raw_c",
                  "maxclass": "flonum",
                  "patching_rect": [
                    420.0,
                    205.0,
                    120.0,
                    22.0
                  ],
                  "varname": "raw_c",
                  "format": 6,
                  "ignoreclick": 1
                }
              },
              {
                "box": {
                  "id": "node49",
                  "maxclass": "newobj",
                  "patching_rect": [
                    420.0,
                    255.0,
                    80.0,
                    22.0
                  ],
                  "varname": "node49",
                  "text": "f 0."
                }
              },
              {
                "box": {
                  "id": "node50",
                  "maxclass": "newobj",
                  "patching_rect": [
                    510.0,
                    255.0,
                    80.0,
                    22.0
                  ],
                  "varname": "node50",
                  "text": "f 127."
                }
              },
              {
                "box": {
                  "id": "capture_low_c",
                  "maxclass": "textbutton",
                  "patching_rect": [
                    420.0,
                    300.0,
                    80.0,
                    22.0
                  ],
                  "varname": "capture_low_c",
                  "mode": 0,
                  "bgcolor": [
                    0.83,
                    0.83,
                    0.83,
                    1.0
                  ],
                  "textcolor": [
                    0.12,
                    0.12,
                    0.12,
                    1.0
                  ],
                  "fontsize": 12.0,
                  "text": "",
                  "texton": ""
                }
              },
              {
                "box": {
                  "id": "capture_high_c",
                  "maxclass": "textbutton",
                  "patching_rect": [
                    510.0,
                    300.0,
                    80.0,
                    22.0
                  ],
                  "varname": "capture_high_c",
                  "mode": 0,
                  "bgcolor": [
                    0.83,
                    0.83,
                    0.83,
                    1.0
                  ],
                  "textcolor": [
                    0.12,
                    0.12,
                    0.12,
                    1.0
                  ],
                  "fontsize": 12.0,
                  "text": "",
                  "texton": ""
                }
              },
              {
                "box": {
                  "id": "cal_low_c",
                  "maxclass": "flonum",
                  "patching_rect": [
                    420.0,
                    345.0,
                    80.0,
                    22.0
                  ],
                  "varname": "cal_low_c",
                  "minimum": 0.0,
                  "maximum": 127.0,
                  "format": 6
                }
              },
              {
                "box": {
                  "id": "cal_high_c",
                  "maxclass": "flonum",
                  "patching_rect": [
                    510.0,
                    345.0,
                    80.0,
                    22.0
                  ],
                  "varname": "cal_high_c",
                  "minimum": 0.0,
                  "maximum": 127.0,
                  "format": 6
                }
              },
              {
                "box": {
                  "id": "node55",
                  "maxclass": "newobj",
                  "patching_rect": [
                    420.0,
                    390.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node55",
                  "text": "t b f f"
                }
              },
              {
                "box": {
                  "id": "node56",
                  "maxclass": "newobj",
                  "patching_rect": [
                    510.0,
                    430.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node56",
                  "text": "+ 1."
                }
              },
              {
                "box": {
                  "id": "node57",
                  "maxclass": "newobj",
                  "patching_rect": [
                    420.0,
                    475.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node57",
                  "text": "f 127."
                }
              },
              {
                "box": {
                  "id": "node58",
                  "maxclass": "newobj",
                  "patching_rect": [
                    510.0,
                    475.0,
                    100.0,
                    22.0
                  ],
                  "varname": "node58",
                  "text": "maximum 1."
                }
              },
              {
                "box": {
                  "id": "node59",
                  "maxclass": "newobj",
                  "patching_rect": [
                    420.0,
                    525.0,
                    175.0,
                    22.0
                  ],
                  "varname": "node59",
                  "text": "scale 0. 127. 0. 1."
                }
              },
              {
                "box": {
                  "id": "node60",
                  "maxclass": "newobj",
                  "patching_rect": [
                    510.0,
                    390.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node60",
                  "text": "t f f"
                }
              },
              {
                "box": {
                  "id": "node61",
                  "maxclass": "newobj",
                  "patching_rect": [
                    420.0,
                    565.0,
                    110.0,
                    22.0
                  ],
                  "varname": "node61",
                  "text": "clip 0. 1."
                }
              },
              {
                "box": {
                  "id": "node62",
                  "maxclass": "newobj",
                  "patching_rect": [
                    420.0,
                    605.0,
                    100.0,
                    22.0
                  ],
                  "varname": "node62",
                  "text": "gate 1"
                }
              },
              {
                "box": {
                  "id": "node63",
                  "maxclass": "newobj",
                  "patching_rect": [
                    420.0,
                    680.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node63",
                  "text": "s #0-ui-strength-c"
                }
              },
              {
                "box": {
                  "id": "node64",
                  "maxclass": "newobj",
                  "patching_rect": [
                    420.0,
                    720.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node64",
                  "text": "loadmess 0.0"
                }
              },
              {
                "box": {
                  "id": "node65",
                  "maxclass": "newobj",
                  "patching_rect": [
                    510.0,
                    720.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node65",
                  "text": "loadmess 127.0"
                }
              },
              {
                "box": {
                  "id": "node67",
                  "maxclass": "newobj",
                  "patching_rect": [
                    615.0,
                    165.0,
                    180.0,
                    22.0
                  ],
                  "varname": "node67",
                  "text": "r #0-raw-d"
                }
              },
              {
                "box": {
                  "id": "raw_d",
                  "maxclass": "flonum",
                  "patching_rect": [
                    615.0,
                    205.0,
                    120.0,
                    22.0
                  ],
                  "varname": "raw_d",
                  "format": 6,
                  "ignoreclick": 1
                }
              },
              {
                "box": {
                  "id": "node69",
                  "maxclass": "newobj",
                  "patching_rect": [
                    615.0,
                    255.0,
                    80.0,
                    22.0
                  ],
                  "varname": "node69",
                  "text": "f 0."
                }
              },
              {
                "box": {
                  "id": "node70",
                  "maxclass": "newobj",
                  "patching_rect": [
                    705.0,
                    255.0,
                    80.0,
                    22.0
                  ],
                  "varname": "node70",
                  "text": "f 127."
                }
              },
              {
                "box": {
                  "id": "capture_low_d",
                  "maxclass": "textbutton",
                  "patching_rect": [
                    615.0,
                    300.0,
                    80.0,
                    22.0
                  ],
                  "varname": "capture_low_d",
                  "mode": 0,
                  "bgcolor": [
                    0.83,
                    0.83,
                    0.83,
                    1.0
                  ],
                  "textcolor": [
                    0.12,
                    0.12,
                    0.12,
                    1.0
                  ],
                  "fontsize": 12.0,
                  "text": "",
                  "texton": ""
                }
              },
              {
                "box": {
                  "id": "capture_high_d",
                  "maxclass": "textbutton",
                  "patching_rect": [
                    705.0,
                    300.0,
                    80.0,
                    22.0
                  ],
                  "varname": "capture_high_d",
                  "mode": 0,
                  "bgcolor": [
                    0.83,
                    0.83,
                    0.83,
                    1.0
                  ],
                  "textcolor": [
                    0.12,
                    0.12,
                    0.12,
                    1.0
                  ],
                  "fontsize": 12.0,
                  "text": "",
                  "texton": ""
                }
              },
              {
                "box": {
                  "id": "cal_low_d",
                  "maxclass": "flonum",
                  "patching_rect": [
                    615.0,
                    345.0,
                    80.0,
                    22.0
                  ],
                  "varname": "cal_low_d",
                  "minimum": 0.0,
                  "maximum": 127.0,
                  "format": 6
                }
              },
              {
                "box": {
                  "id": "cal_high_d",
                  "maxclass": "flonum",
                  "patching_rect": [
                    705.0,
                    345.0,
                    80.0,
                    22.0
                  ],
                  "varname": "cal_high_d",
                  "minimum": 0.0,
                  "maximum": 127.0,
                  "format": 6
                }
              },
              {
                "box": {
                  "id": "node75",
                  "maxclass": "newobj",
                  "patching_rect": [
                    615.0,
                    390.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node75",
                  "text": "t b f f"
                }
              },
              {
                "box": {
                  "id": "node76",
                  "maxclass": "newobj",
                  "patching_rect": [
                    705.0,
                    430.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node76",
                  "text": "+ 1."
                }
              },
              {
                "box": {
                  "id": "node77",
                  "maxclass": "newobj",
                  "patching_rect": [
                    615.0,
                    475.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node77",
                  "text": "f 127."
                }
              },
              {
                "box": {
                  "id": "node78",
                  "maxclass": "newobj",
                  "patching_rect": [
                    705.0,
                    475.0,
                    100.0,
                    22.0
                  ],
                  "varname": "node78",
                  "text": "maximum 1."
                }
              },
              {
                "box": {
                  "id": "node79",
                  "maxclass": "newobj",
                  "patching_rect": [
                    615.0,
                    525.0,
                    175.0,
                    22.0
                  ],
                  "varname": "node79",
                  "text": "scale 0. 127. 0. 1."
                }
              },
              {
                "box": {
                  "id": "node80",
                  "maxclass": "newobj",
                  "patching_rect": [
                    705.0,
                    390.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node80",
                  "text": "t f f"
                }
              },
              {
                "box": {
                  "id": "node81",
                  "maxclass": "newobj",
                  "patching_rect": [
                    615.0,
                    565.0,
                    110.0,
                    22.0
                  ],
                  "varname": "node81",
                  "text": "clip 0. 1."
                }
              },
              {
                "box": {
                  "id": "node82",
                  "maxclass": "newobj",
                  "patching_rect": [
                    615.0,
                    605.0,
                    100.0,
                    22.0
                  ],
                  "varname": "node82",
                  "text": "gate 1"
                }
              },
              {
                "box": {
                  "id": "node83",
                  "maxclass": "newobj",
                  "patching_rect": [
                    615.0,
                    680.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node83",
                  "text": "s #0-ui-strength-d"
                }
              },
              {
                "box": {
                  "id": "node84",
                  "maxclass": "newobj",
                  "patching_rect": [
                    615.0,
                    720.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node84",
                  "text": "loadmess 0.0"
                }
              },
              {
                "box": {
                  "id": "node85",
                  "maxclass": "newobj",
                  "patching_rect": [
                    705.0,
                    720.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node85",
                  "text": "loadmess 127.0"
                }
              },
              {
                "box": {
                  "id": "node87",
                  "maxclass": "newobj",
                  "patching_rect": [
                    810.0,
                    165.0,
                    180.0,
                    22.0
                  ],
                  "varname": "node87",
                  "text": "r #0-raw-e"
                }
              },
              {
                "box": {
                  "id": "raw_e",
                  "maxclass": "flonum",
                  "patching_rect": [
                    810.0,
                    205.0,
                    120.0,
                    22.0
                  ],
                  "varname": "raw_e",
                  "format": 6,
                  "ignoreclick": 1
                }
              },
              {
                "box": {
                  "id": "node89",
                  "maxclass": "newobj",
                  "patching_rect": [
                    810.0,
                    255.0,
                    80.0,
                    22.0
                  ],
                  "varname": "node89",
                  "text": "f 0."
                }
              },
              {
                "box": {
                  "id": "node90",
                  "maxclass": "newobj",
                  "patching_rect": [
                    900.0,
                    255.0,
                    80.0,
                    22.0
                  ],
                  "varname": "node90",
                  "text": "f 127."
                }
              },
              {
                "box": {
                  "id": "capture_low_e",
                  "maxclass": "textbutton",
                  "patching_rect": [
                    810.0,
                    300.0,
                    80.0,
                    22.0
                  ],
                  "varname": "capture_low_e",
                  "mode": 0,
                  "bgcolor": [
                    0.83,
                    0.83,
                    0.83,
                    1.0
                  ],
                  "textcolor": [
                    0.12,
                    0.12,
                    0.12,
                    1.0
                  ],
                  "fontsize": 12.0,
                  "text": "",
                  "texton": ""
                }
              },
              {
                "box": {
                  "id": "capture_high_e",
                  "maxclass": "textbutton",
                  "patching_rect": [
                    900.0,
                    300.0,
                    80.0,
                    22.0
                  ],
                  "varname": "capture_high_e",
                  "mode": 0,
                  "bgcolor": [
                    0.83,
                    0.83,
                    0.83,
                    1.0
                  ],
                  "textcolor": [
                    0.12,
                    0.12,
                    0.12,
                    1.0
                  ],
                  "fontsize": 12.0,
                  "text": "",
                  "texton": ""
                }
              },
              {
                "box": {
                  "id": "cal_low_e",
                  "maxclass": "flonum",
                  "patching_rect": [
                    810.0,
                    345.0,
                    80.0,
                    22.0
                  ],
                  "varname": "cal_low_e",
                  "minimum": 0.0,
                  "maximum": 127.0,
                  "format": 6
                }
              },
              {
                "box": {
                  "id": "cal_high_e",
                  "maxclass": "flonum",
                  "patching_rect": [
                    900.0,
                    345.0,
                    80.0,
                    22.0
                  ],
                  "varname": "cal_high_e",
                  "minimum": 0.0,
                  "maximum": 127.0,
                  "format": 6
                }
              },
              {
                "box": {
                  "id": "node95",
                  "maxclass": "newobj",
                  "patching_rect": [
                    810.0,
                    390.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node95",
                  "text": "t b f f"
                }
              },
              {
                "box": {
                  "id": "node96",
                  "maxclass": "newobj",
                  "patching_rect": [
                    900.0,
                    430.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node96",
                  "text": "+ 1."
                }
              },
              {
                "box": {
                  "id": "node97",
                  "maxclass": "newobj",
                  "patching_rect": [
                    810.0,
                    475.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node97",
                  "text": "f 127."
                }
              },
              {
                "box": {
                  "id": "node98",
                  "maxclass": "newobj",
                  "patching_rect": [
                    900.0,
                    475.0,
                    100.0,
                    22.0
                  ],
                  "varname": "node98",
                  "text": "maximum 1."
                }
              },
              {
                "box": {
                  "id": "node99",
                  "maxclass": "newobj",
                  "patching_rect": [
                    810.0,
                    525.0,
                    175.0,
                    22.0
                  ],
                  "varname": "node99",
                  "text": "scale 0. 127. 0. 1."
                }
              },
              {
                "box": {
                  "id": "node100",
                  "maxclass": "newobj",
                  "patching_rect": [
                    900.0,
                    390.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node100",
                  "text": "t f f"
                }
              },
              {
                "box": {
                  "id": "node101",
                  "maxclass": "newobj",
                  "patching_rect": [
                    810.0,
                    565.0,
                    110.0,
                    22.0
                  ],
                  "varname": "node101",
                  "text": "clip 0. 1."
                }
              },
              {
                "box": {
                  "id": "node102",
                  "maxclass": "newobj",
                  "patching_rect": [
                    810.0,
                    605.0,
                    100.0,
                    22.0
                  ],
                  "varname": "node102",
                  "text": "gate 1"
                }
              },
              {
                "box": {
                  "id": "node103",
                  "maxclass": "newobj",
                  "patching_rect": [
                    810.0,
                    680.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node103",
                  "text": "s #0-ui-strength-e"
                }
              },
              {
                "box": {
                  "id": "node104",
                  "maxclass": "newobj",
                  "patching_rect": [
                    810.0,
                    720.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node104",
                  "text": "loadmess 0.0"
                }
              },
              {
                "box": {
                  "id": "node105",
                  "maxclass": "newobj",
                  "patching_rect": [
                    900.0,
                    720.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node105",
                  "text": "loadmess 127.0"
                }
              },
              {
                "box": {
                  "id": "node107",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1005.0,
                    165.0,
                    180.0,
                    22.0
                  ],
                  "varname": "node107",
                  "text": "r #0-raw-f"
                }
              },
              {
                "box": {
                  "id": "raw_f",
                  "maxclass": "flonum",
                  "patching_rect": [
                    1005.0,
                    205.0,
                    120.0,
                    22.0
                  ],
                  "varname": "raw_f",
                  "format": 6,
                  "ignoreclick": 1
                }
              },
              {
                "box": {
                  "id": "node109",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1005.0,
                    255.0,
                    80.0,
                    22.0
                  ],
                  "varname": "node109",
                  "text": "f 0."
                }
              },
              {
                "box": {
                  "id": "node110",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1095.0,
                    255.0,
                    80.0,
                    22.0
                  ],
                  "varname": "node110",
                  "text": "f 127."
                }
              },
              {
                "box": {
                  "id": "capture_low_f",
                  "maxclass": "textbutton",
                  "patching_rect": [
                    1005.0,
                    300.0,
                    80.0,
                    22.0
                  ],
                  "varname": "capture_low_f",
                  "mode": 0,
                  "bgcolor": [
                    0.83,
                    0.83,
                    0.83,
                    1.0
                  ],
                  "textcolor": [
                    0.12,
                    0.12,
                    0.12,
                    1.0
                  ],
                  "fontsize": 12.0,
                  "text": "",
                  "texton": ""
                }
              },
              {
                "box": {
                  "id": "capture_high_f",
                  "maxclass": "textbutton",
                  "patching_rect": [
                    1095.0,
                    300.0,
                    80.0,
                    22.0
                  ],
                  "varname": "capture_high_f",
                  "mode": 0,
                  "bgcolor": [
                    0.83,
                    0.83,
                    0.83,
                    1.0
                  ],
                  "textcolor": [
                    0.12,
                    0.12,
                    0.12,
                    1.0
                  ],
                  "fontsize": 12.0,
                  "text": "",
                  "texton": ""
                }
              },
              {
                "box": {
                  "id": "cal_low_f",
                  "maxclass": "flonum",
                  "patching_rect": [
                    1005.0,
                    345.0,
                    80.0,
                    22.0
                  ],
                  "varname": "cal_low_f",
                  "minimum": 0.0,
                  "maximum": 127.0,
                  "format": 6
                }
              },
              {
                "box": {
                  "id": "cal_high_f",
                  "maxclass": "flonum",
                  "patching_rect": [
                    1095.0,
                    345.0,
                    80.0,
                    22.0
                  ],
                  "varname": "cal_high_f",
                  "minimum": 0.0,
                  "maximum": 127.0,
                  "format": 6
                }
              },
              {
                "box": {
                  "id": "node115",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1005.0,
                    390.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node115",
                  "text": "t b f f"
                }
              },
              {
                "box": {
                  "id": "node116",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1095.0,
                    430.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node116",
                  "text": "+ 1."
                }
              },
              {
                "box": {
                  "id": "node117",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1005.0,
                    475.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node117",
                  "text": "f 127."
                }
              },
              {
                "box": {
                  "id": "node118",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1095.0,
                    475.0,
                    100.0,
                    22.0
                  ],
                  "varname": "node118",
                  "text": "maximum 1."
                }
              },
              {
                "box": {
                  "id": "node119",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1005.0,
                    525.0,
                    175.0,
                    22.0
                  ],
                  "varname": "node119",
                  "text": "scale 0. 127. 0. 1."
                }
              },
              {
                "box": {
                  "id": "node120",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1095.0,
                    390.0,
                    85.0,
                    22.0
                  ],
                  "varname": "node120",
                  "text": "t f f"
                }
              },
              {
                "box": {
                  "id": "node121",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1005.0,
                    565.0,
                    110.0,
                    22.0
                  ],
                  "varname": "node121",
                  "text": "clip 0. 1."
                }
              },
              {
                "box": {
                  "id": "node122",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1005.0,
                    605.0,
                    100.0,
                    22.0
                  ],
                  "varname": "node122",
                  "text": "gate 1"
                }
              },
              {
                "box": {
                  "id": "node123",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1005.0,
                    680.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node123",
                  "text": "s #0-ui-strength-f"
                }
              },
              {
                "box": {
                  "id": "node124",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1005.0,
                    720.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node124",
                  "text": "loadmess 0.0"
                }
              },
              {
                "box": {
                  "id": "node125",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1095.0,
                    720.0,
                    130.0,
                    22.0
                  ],
                  "varname": "node125",
                  "text": "loadmess 127.0"
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "node7",
                    0
                  ],
                  "destination": [
                    "raw_a",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node7",
                    0
                  ],
                  "destination": [
                    "node9",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node7",
                    0
                  ],
                  "destination": [
                    "node10",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "capture_low_a",
                    0
                  ],
                  "destination": [
                    "node9",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "capture_high_a",
                    0
                  ],
                  "destination": [
                    "node10",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node9",
                    0
                  ],
                  "destination": [
                    "cal_low_a",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node10",
                    0
                  ],
                  "destination": [
                    "cal_high_a",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "cal_low_a",
                    0
                  ],
                  "destination": [
                    "node15",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node15",
                    2
                  ],
                  "destination": [
                    "node19",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node15",
                    1
                  ],
                  "destination": [
                    "node16",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node16",
                    0
                  ],
                  "destination": [
                    "node18",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node15",
                    0
                  ],
                  "destination": [
                    "node17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "cal_high_a",
                    0
                  ],
                  "destination": [
                    "node20",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node20",
                    1
                  ],
                  "destination": [
                    "node17",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node20",
                    0
                  ],
                  "destination": [
                    "node18",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node17",
                    0
                  ],
                  "destination": [
                    "node18",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node18",
                    0
                  ],
                  "destination": [
                    "node19",
                    2
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node7",
                    0
                  ],
                  "destination": [
                    "node19",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node19",
                    0
                  ],
                  "destination": [
                    "node21",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node21",
                    0
                  ],
                  "destination": [
                    "node22",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node5",
                    0
                  ],
                  "destination": [
                    "node22",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node22",
                    0
                  ],
                  "destination": [
                    "node23",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node24",
                    0
                  ],
                  "destination": [
                    "cal_low_a",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node25",
                    0
                  ],
                  "destination": [
                    "cal_high_a",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node27",
                    0
                  ],
                  "destination": [
                    "raw_b",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node27",
                    0
                  ],
                  "destination": [
                    "node29",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node27",
                    0
                  ],
                  "destination": [
                    "node30",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "capture_low_b",
                    0
                  ],
                  "destination": [
                    "node29",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "capture_high_b",
                    0
                  ],
                  "destination": [
                    "node30",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node29",
                    0
                  ],
                  "destination": [
                    "cal_low_b",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node30",
                    0
                  ],
                  "destination": [
                    "cal_high_b",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "cal_low_b",
                    0
                  ],
                  "destination": [
                    "node35",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node35",
                    2
                  ],
                  "destination": [
                    "node39",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node35",
                    1
                  ],
                  "destination": [
                    "node36",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node36",
                    0
                  ],
                  "destination": [
                    "node38",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node35",
                    0
                  ],
                  "destination": [
                    "node37",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "cal_high_b",
                    0
                  ],
                  "destination": [
                    "node40",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node40",
                    1
                  ],
                  "destination": [
                    "node37",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node40",
                    0
                  ],
                  "destination": [
                    "node38",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node37",
                    0
                  ],
                  "destination": [
                    "node38",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node38",
                    0
                  ],
                  "destination": [
                    "node39",
                    2
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node27",
                    0
                  ],
                  "destination": [
                    "node39",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node39",
                    0
                  ],
                  "destination": [
                    "node41",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node41",
                    0
                  ],
                  "destination": [
                    "node42",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node5",
                    0
                  ],
                  "destination": [
                    "node42",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node42",
                    0
                  ],
                  "destination": [
                    "node43",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node44",
                    0
                  ],
                  "destination": [
                    "cal_low_b",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node45",
                    0
                  ],
                  "destination": [
                    "cal_high_b",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node47",
                    0
                  ],
                  "destination": [
                    "raw_c",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node47",
                    0
                  ],
                  "destination": [
                    "node49",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node47",
                    0
                  ],
                  "destination": [
                    "node50",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "capture_low_c",
                    0
                  ],
                  "destination": [
                    "node49",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "capture_high_c",
                    0
                  ],
                  "destination": [
                    "node50",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node49",
                    0
                  ],
                  "destination": [
                    "cal_low_c",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node50",
                    0
                  ],
                  "destination": [
                    "cal_high_c",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "cal_low_c",
                    0
                  ],
                  "destination": [
                    "node55",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node55",
                    2
                  ],
                  "destination": [
                    "node59",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node55",
                    1
                  ],
                  "destination": [
                    "node56",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node56",
                    0
                  ],
                  "destination": [
                    "node58",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node55",
                    0
                  ],
                  "destination": [
                    "node57",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "cal_high_c",
                    0
                  ],
                  "destination": [
                    "node60",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node60",
                    1
                  ],
                  "destination": [
                    "node57",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node60",
                    0
                  ],
                  "destination": [
                    "node58",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node57",
                    0
                  ],
                  "destination": [
                    "node58",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node58",
                    0
                  ],
                  "destination": [
                    "node59",
                    2
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node47",
                    0
                  ],
                  "destination": [
                    "node59",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node59",
                    0
                  ],
                  "destination": [
                    "node61",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node61",
                    0
                  ],
                  "destination": [
                    "node62",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node5",
                    0
                  ],
                  "destination": [
                    "node62",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node62",
                    0
                  ],
                  "destination": [
                    "node63",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node64",
                    0
                  ],
                  "destination": [
                    "cal_low_c",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node65",
                    0
                  ],
                  "destination": [
                    "cal_high_c",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node67",
                    0
                  ],
                  "destination": [
                    "raw_d",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node67",
                    0
                  ],
                  "destination": [
                    "node69",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node67",
                    0
                  ],
                  "destination": [
                    "node70",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "capture_low_d",
                    0
                  ],
                  "destination": [
                    "node69",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "capture_high_d",
                    0
                  ],
                  "destination": [
                    "node70",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node69",
                    0
                  ],
                  "destination": [
                    "cal_low_d",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node70",
                    0
                  ],
                  "destination": [
                    "cal_high_d",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "cal_low_d",
                    0
                  ],
                  "destination": [
                    "node75",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node75",
                    2
                  ],
                  "destination": [
                    "node79",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node75",
                    1
                  ],
                  "destination": [
                    "node76",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node76",
                    0
                  ],
                  "destination": [
                    "node78",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node75",
                    0
                  ],
                  "destination": [
                    "node77",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "cal_high_d",
                    0
                  ],
                  "destination": [
                    "node80",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node80",
                    1
                  ],
                  "destination": [
                    "node77",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node80",
                    0
                  ],
                  "destination": [
                    "node78",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node77",
                    0
                  ],
                  "destination": [
                    "node78",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node78",
                    0
                  ],
                  "destination": [
                    "node79",
                    2
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node67",
                    0
                  ],
                  "destination": [
                    "node79",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node79",
                    0
                  ],
                  "destination": [
                    "node81",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node81",
                    0
                  ],
                  "destination": [
                    "node82",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node5",
                    0
                  ],
                  "destination": [
                    "node82",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node82",
                    0
                  ],
                  "destination": [
                    "node83",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node84",
                    0
                  ],
                  "destination": [
                    "cal_low_d",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node85",
                    0
                  ],
                  "destination": [
                    "cal_high_d",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node87",
                    0
                  ],
                  "destination": [
                    "raw_e",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node87",
                    0
                  ],
                  "destination": [
                    "node89",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node87",
                    0
                  ],
                  "destination": [
                    "node90",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "capture_low_e",
                    0
                  ],
                  "destination": [
                    "node89",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "capture_high_e",
                    0
                  ],
                  "destination": [
                    "node90",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node89",
                    0
                  ],
                  "destination": [
                    "cal_low_e",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node90",
                    0
                  ],
                  "destination": [
                    "cal_high_e",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "cal_low_e",
                    0
                  ],
                  "destination": [
                    "node95",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node95",
                    2
                  ],
                  "destination": [
                    "node99",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node95",
                    1
                  ],
                  "destination": [
                    "node96",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node96",
                    0
                  ],
                  "destination": [
                    "node98",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node95",
                    0
                  ],
                  "destination": [
                    "node97",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "cal_high_e",
                    0
                  ],
                  "destination": [
                    "node100",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node100",
                    1
                  ],
                  "destination": [
                    "node97",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node100",
                    0
                  ],
                  "destination": [
                    "node98",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node97",
                    0
                  ],
                  "destination": [
                    "node98",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node98",
                    0
                  ],
                  "destination": [
                    "node99",
                    2
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node87",
                    0
                  ],
                  "destination": [
                    "node99",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node99",
                    0
                  ],
                  "destination": [
                    "node101",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node101",
                    0
                  ],
                  "destination": [
                    "node102",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node5",
                    0
                  ],
                  "destination": [
                    "node102",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node102",
                    0
                  ],
                  "destination": [
                    "node103",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node104",
                    0
                  ],
                  "destination": [
                    "cal_low_e",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node105",
                    0
                  ],
                  "destination": [
                    "cal_high_e",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node107",
                    0
                  ],
                  "destination": [
                    "raw_f",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node107",
                    0
                  ],
                  "destination": [
                    "node109",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node107",
                    0
                  ],
                  "destination": [
                    "node110",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "capture_low_f",
                    0
                  ],
                  "destination": [
                    "node109",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "capture_high_f",
                    0
                  ],
                  "destination": [
                    "node110",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node109",
                    0
                  ],
                  "destination": [
                    "cal_low_f",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node110",
                    0
                  ],
                  "destination": [
                    "cal_high_f",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "cal_low_f",
                    0
                  ],
                  "destination": [
                    "node115",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node115",
                    2
                  ],
                  "destination": [
                    "node119",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node115",
                    1
                  ],
                  "destination": [
                    "node116",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node116",
                    0
                  ],
                  "destination": [
                    "node118",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node115",
                    0
                  ],
                  "destination": [
                    "node117",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "cal_high_f",
                    0
                  ],
                  "destination": [
                    "node120",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node120",
                    1
                  ],
                  "destination": [
                    "node117",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node120",
                    0
                  ],
                  "destination": [
                    "node118",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node117",
                    0
                  ],
                  "destination": [
                    "node118",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node118",
                    0
                  ],
                  "destination": [
                    "node119",
                    2
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node107",
                    0
                  ],
                  "destination": [
                    "node119",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node119",
                    0
                  ],
                  "destination": [
                    "node121",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node121",
                    0
                  ],
                  "destination": [
                    "node122",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node5",
                    0
                  ],
                  "destination": [
                    "node122",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node122",
                    0
                  ],
                  "destination": [
                    "node123",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node124",
                    0
                  ],
                  "destination": [
                    "cal_low_f",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node125",
                    0
                  ],
                  "destination": [
                    "cal_high_f",
                    0
                  ]
                }
              }
            ],
            "autosave": 0
          },
          "numinlets": 1,
          "numoutlets": 0,
          "text": "p"
        }
      },
      {
        "box": {
          "id": "initial_state",
          "maxclass": "newobj",
          "patching_rect": [
            650.0,
            1030.0,
            190.0,
            22.0
          ],
          "varname": "initial_state",
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 9,
              "minor": 1,
              "revision": 2,
              "architecture": "arm64",
              "modernui": 1
            },
            "classnamespace": "box",
            "rect": [
              90.0,
              80.0,
              1180.0,
              620.0
            ],
            "default_fontname": "Arial",
            "default_fontsize": 12.0,
            "default_fontface": 0,
            "openinpresentation": 0,
            "bgcolor": [
              0.91,
              0.91,
              0.91,
              1.0
            ],
            "editing_bgcolor": [
              0.91,
              0.91,
              0.91,
              1.0
            ],
            "locked_bgcolor": [
              0.91,
              0.91,
              0.91,
              1.0
            ],
            "gridsize": [
              10.0,
              10.0
            ],
            "gridonopen": 0,
            "gridsnaponopen": 0,
            "boxes": [
              {
                "box": {
                  "id": "node1",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25.0,
                    30.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node1",
                  "text": "loadmess 0"
                }
              },
              {
                "box": {
                  "id": "node2",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25.0,
                    70.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node2",
                  "text": "s #0-ui-pad-a"
                }
              },
              {
                "box": {
                  "id": "node3",
                  "maxclass": "newobj",
                  "patching_rect": [
                    215.0,
                    30.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node3",
                  "text": "loadmess 1.0"
                }
              },
              {
                "box": {
                  "id": "node4",
                  "maxclass": "newobj",
                  "patching_rect": [
                    215.0,
                    70.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node4",
                  "text": "s #0-ui-strength-a"
                }
              },
              {
                "box": {
                  "id": "node5",
                  "maxclass": "newobj",
                  "patching_rect": [
                    405.0,
                    30.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node5",
                  "text": "loadmess 0"
                }
              },
              {
                "box": {
                  "id": "node6",
                  "maxclass": "newobj",
                  "patching_rect": [
                    405.0,
                    70.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node6",
                  "text": "s #0-ui-pad-b"
                }
              },
              {
                "box": {
                  "id": "node7",
                  "maxclass": "newobj",
                  "patching_rect": [
                    595.0,
                    30.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node7",
                  "text": "loadmess 1.0"
                }
              },
              {
                "box": {
                  "id": "node8",
                  "maxclass": "newobj",
                  "patching_rect": [
                    595.0,
                    70.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node8",
                  "text": "s #0-ui-strength-b"
                }
              },
              {
                "box": {
                  "id": "node9",
                  "maxclass": "newobj",
                  "patching_rect": [
                    785.0,
                    30.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node9",
                  "text": "loadmess 0"
                }
              },
              {
                "box": {
                  "id": "node10",
                  "maxclass": "newobj",
                  "patching_rect": [
                    785.0,
                    70.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node10",
                  "text": "s #0-ui-pad-c"
                }
              },
              {
                "box": {
                  "id": "node11",
                  "maxclass": "newobj",
                  "patching_rect": [
                    975.0,
                    30.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node11",
                  "text": "loadmess 1.0"
                }
              },
              {
                "box": {
                  "id": "node12",
                  "maxclass": "newobj",
                  "patching_rect": [
                    975.0,
                    70.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node12",
                  "text": "s #0-ui-strength-c"
                }
              },
              {
                "box": {
                  "id": "node13",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25.0,
                    135.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node13",
                  "text": "loadmess 0"
                }
              },
              {
                "box": {
                  "id": "node14",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25.0,
                    175.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node14",
                  "text": "s #0-ui-pad-d"
                }
              },
              {
                "box": {
                  "id": "node15",
                  "maxclass": "newobj",
                  "patching_rect": [
                    215.0,
                    135.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node15",
                  "text": "loadmess 1.0"
                }
              },
              {
                "box": {
                  "id": "node16",
                  "maxclass": "newobj",
                  "patching_rect": [
                    215.0,
                    175.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node16",
                  "text": "s #0-ui-strength-d"
                }
              },
              {
                "box": {
                  "id": "node17",
                  "maxclass": "newobj",
                  "patching_rect": [
                    405.0,
                    135.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node17",
                  "text": "loadmess 0"
                }
              },
              {
                "box": {
                  "id": "node18",
                  "maxclass": "newobj",
                  "patching_rect": [
                    405.0,
                    175.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node18",
                  "text": "s #0-ui-pad-e"
                }
              },
              {
                "box": {
                  "id": "node19",
                  "maxclass": "newobj",
                  "patching_rect": [
                    595.0,
                    135.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node19",
                  "text": "loadmess 1.0"
                }
              },
              {
                "box": {
                  "id": "node20",
                  "maxclass": "newobj",
                  "patching_rect": [
                    595.0,
                    175.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node20",
                  "text": "s #0-ui-strength-e"
                }
              },
              {
                "box": {
                  "id": "node21",
                  "maxclass": "newobj",
                  "patching_rect": [
                    785.0,
                    135.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node21",
                  "text": "loadmess 0"
                }
              },
              {
                "box": {
                  "id": "node22",
                  "maxclass": "newobj",
                  "patching_rect": [
                    785.0,
                    175.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node22",
                  "text": "s #0-ui-pad-f"
                }
              },
              {
                "box": {
                  "id": "node23",
                  "maxclass": "newobj",
                  "patching_rect": [
                    975.0,
                    135.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node23",
                  "text": "loadmess 1.0"
                }
              },
              {
                "box": {
                  "id": "node24",
                  "maxclass": "newobj",
                  "patching_rect": [
                    975.0,
                    175.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node24",
                  "text": "s #0-ui-strength-f"
                }
              },
              {
                "box": {
                  "id": "node25",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25.0,
                    240.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node25",
                  "text": "loadmess 0.5"
                }
              },
              {
                "box": {
                  "id": "node26",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25.0,
                    280.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node26",
                  "text": "s #0-ui-pitch"
                }
              },
              {
                "box": {
                  "id": "node27",
                  "maxclass": "newobj",
                  "patching_rect": [
                    215.0,
                    240.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node27",
                  "text": "loadmess 0.35"
                }
              },
              {
                "box": {
                  "id": "node28",
                  "maxclass": "newobj",
                  "patching_rect": [
                    215.0,
                    280.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node28",
                  "text": "s #0-ui-material"
                }
              },
              {
                "box": {
                  "id": "node29",
                  "maxclass": "newobj",
                  "patching_rect": [
                    405.0,
                    240.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node29",
                  "text": "loadmess 0.25"
                }
              },
              {
                "box": {
                  "id": "node30",
                  "maxclass": "newobj",
                  "patching_rect": [
                    405.0,
                    280.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node30",
                  "text": "s #0-ui-motion"
                }
              },
              {
                "box": {
                  "id": "node31",
                  "maxclass": "newobj",
                  "patching_rect": [
                    595.0,
                    240.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node31",
                  "text": "loadmess 0.22"
                }
              },
              {
                "box": {
                  "id": "node32",
                  "maxclass": "newobj",
                  "patching_rect": [
                    595.0,
                    280.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node32",
                  "text": "s #0-ui-coupling"
                }
              },
              {
                "box": {
                  "id": "node35",
                  "maxclass": "newobj",
                  "patching_rect": [
                    975.0,
                    240.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node35",
                  "text": "loadmess 0.5"
                }
              },
              {
                "box": {
                  "id": "node36",
                  "maxclass": "newobj",
                  "patching_rect": [
                    975.0,
                    280.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node36",
                  "text": "s #0-ui-light"
                }
              },
              {
                "box": {
                  "id": "node37",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25.0,
                    345.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node37",
                  "text": "loadmess 0"
                }
              },
              {
                "box": {
                  "id": "node38",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25.0,
                    385.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node38",
                  "text": "s #0-ui-optical"
                }
              },
              {
                "box": {
                  "id": "node39",
                  "maxclass": "newobj",
                  "patching_rect": [
                    215.0,
                    345.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node39",
                  "text": "loadmess volume 0.42"
                }
              },
              {
                "box": {
                  "id": "node40",
                  "maxclass": "newobj",
                  "patching_rect": [
                    215.0,
                    385.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node40",
                  "text": "s #0-engine"
                }
              },
              {
                "box": {
                  "id": "node41",
                  "maxclass": "newobj",
                  "patching_rect": [
                    405.0,
                    345.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node41",
                  "text": "loadmess drive 0"
                }
              },
              {
                "box": {
                  "id": "node42",
                  "maxclass": "newobj",
                  "patching_rect": [
                    405.0,
                    385.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node42",
                  "text": "s #0-engine"
                }
              },
              {
                "box": {
                  "id": "node43",
                  "maxclass": "newobj",
                  "patching_rect": [
                    595.0,
                    345.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node43",
                  "text": "loadmess 0"
                }
              },
              {
                "box": {
                  "id": "node44",
                  "maxclass": "newobj",
                  "patching_rect": [
                    595.0,
                    385.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node44",
                  "text": "s #0-ui-midi-touch-enable"
                }
              },
              {
                "box": {
                  "id": "node45",
                  "maxclass": "newobj",
                  "patching_rect": [
                    785.0,
                    345.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node45",
                  "text": "loadmess stop"
                }
              },
              {
                "box": {
                  "id": "node46",
                  "maxclass": "newobj",
                  "patching_rect": [
                    785.0,
                    385.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node46",
                  "text": "s #0-audio-off"
                }
              },
              {
                "box": {
                  "id": "node47",
                  "maxclass": "newobj",
                  "patching_rect": [
                    975.0,
                    345.0,
                    160.0,
                    22.0
                  ],
                  "varname": "node47",
                  "text": "loadmess 1"
                }
              },
              {
                "box": {
                  "id": "node48",
                  "maxclass": "newobj",
                  "patching_rect": [
                    975.0,
                    385.0,
                    150.0,
                    22.0
                  ],
                  "varname": "node48",
                  "text": "s #0-rgb1"
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "node1",
                    0
                  ],
                  "destination": [
                    "node2",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node3",
                    0
                  ],
                  "destination": [
                    "node4",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node5",
                    0
                  ],
                  "destination": [
                    "node6",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node7",
                    0
                  ],
                  "destination": [
                    "node8",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node9",
                    0
                  ],
                  "destination": [
                    "node10",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node11",
                    0
                  ],
                  "destination": [
                    "node12",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node13",
                    0
                  ],
                  "destination": [
                    "node14",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node15",
                    0
                  ],
                  "destination": [
                    "node16",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node17",
                    0
                  ],
                  "destination": [
                    "node18",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node19",
                    0
                  ],
                  "destination": [
                    "node20",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node21",
                    0
                  ],
                  "destination": [
                    "node22",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node23",
                    0
                  ],
                  "destination": [
                    "node24",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node25",
                    0
                  ],
                  "destination": [
                    "node26",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node27",
                    0
                  ],
                  "destination": [
                    "node28",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node29",
                    0
                  ],
                  "destination": [
                    "node30",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node31",
                    0
                  ],
                  "destination": [
                    "node32",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node35",
                    0
                  ],
                  "destination": [
                    "node36",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node37",
                    0
                  ],
                  "destination": [
                    "node38",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node39",
                    0
                  ],
                  "destination": [
                    "node40",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node41",
                    0
                  ],
                  "destination": [
                    "node42",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node43",
                    0
                  ],
                  "destination": [
                    "node44",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node45",
                    0
                  ],
                  "destination": [
                    "node46",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "node47",
                    0
                  ],
                  "destination": [
                    "node48",
                    0
                  ]
                }
              }
            ],
            "autosave": 0
          },
          "numinlets": 0,
          "numoutlets": 0,
          "text": "p"
        }
      }
    ],
    "lines": [
      {
        "patchline": {
          "source": [
            "node1",
            0
          ],
          "destination": [
            "pad_a",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node4",
            0
          ],
          "destination": [
            "strength_a",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "pad_a",
            0
          ],
          "destination": [
            "gate_store_a",
            0
          ],
          "midpoints": [
            35.0,
            98.0,
            20.0,
            98.0,
            20.0,
            190.0,
            35.0,
            190.0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "strength_a",
            0
          ],
          "destination": [
            "strength_trigger_a",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "strength_trigger_a",
            1
          ],
          "destination": [
            "touch_multiply_a",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "strength_trigger_a",
            0
          ],
          "destination": [
            "gate_store_a",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "gate_store_a",
            0
          ],
          "destination": [
            "touch_multiply_a",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "touch_multiply_a",
            0
          ],
          "destination": [
            "touch_clip_a",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "touch_clip_a",
            0
          ],
          "destination": [
            "touch_prepend_a",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "touch_prepend_a",
            0
          ],
          "destination": [
            "node11",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node12",
            0
          ],
          "destination": [
            "pad_b",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node15",
            0
          ],
          "destination": [
            "strength_b",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "pad_b",
            0
          ],
          "destination": [
            "gate_store_b",
            0
          ],
          "midpoints": [
            240.0,
            98.0,
            225.0,
            98.0,
            225.0,
            190.0,
            240.0,
            190.0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "strength_b",
            0
          ],
          "destination": [
            "strength_trigger_b",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "strength_trigger_b",
            1
          ],
          "destination": [
            "touch_multiply_b",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "strength_trigger_b",
            0
          ],
          "destination": [
            "gate_store_b",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "gate_store_b",
            0
          ],
          "destination": [
            "touch_multiply_b",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "touch_multiply_b",
            0
          ],
          "destination": [
            "touch_clip_b",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "touch_clip_b",
            0
          ],
          "destination": [
            "touch_prepend_b",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "touch_prepend_b",
            0
          ],
          "destination": [
            "node22",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node23",
            0
          ],
          "destination": [
            "pad_c",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node26",
            0
          ],
          "destination": [
            "strength_c",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "pad_c",
            0
          ],
          "destination": [
            "gate_store_c",
            0
          ],
          "midpoints": [
            445.0,
            98.0,
            430.0,
            98.0,
            430.0,
            190.0,
            445.0,
            190.0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "strength_c",
            0
          ],
          "destination": [
            "strength_trigger_c",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "strength_trigger_c",
            1
          ],
          "destination": [
            "touch_multiply_c",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "strength_trigger_c",
            0
          ],
          "destination": [
            "gate_store_c",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "gate_store_c",
            0
          ],
          "destination": [
            "touch_multiply_c",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "touch_multiply_c",
            0
          ],
          "destination": [
            "touch_clip_c",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "touch_clip_c",
            0
          ],
          "destination": [
            "touch_prepend_c",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "touch_prepend_c",
            0
          ],
          "destination": [
            "node33",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node34",
            0
          ],
          "destination": [
            "pad_d",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node37",
            0
          ],
          "destination": [
            "strength_d",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "pad_d",
            0
          ],
          "destination": [
            "gate_store_d",
            0
          ],
          "midpoints": [
            650.0,
            98.0,
            635.0,
            98.0,
            635.0,
            190.0,
            650.0,
            190.0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "strength_d",
            0
          ],
          "destination": [
            "strength_trigger_d",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "strength_trigger_d",
            1
          ],
          "destination": [
            "touch_multiply_d",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "strength_trigger_d",
            0
          ],
          "destination": [
            "gate_store_d",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "gate_store_d",
            0
          ],
          "destination": [
            "touch_multiply_d",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "touch_multiply_d",
            0
          ],
          "destination": [
            "touch_clip_d",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "touch_clip_d",
            0
          ],
          "destination": [
            "touch_prepend_d",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "touch_prepend_d",
            0
          ],
          "destination": [
            "node44",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node45",
            0
          ],
          "destination": [
            "pad_e",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node48",
            0
          ],
          "destination": [
            "strength_e",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "pad_e",
            0
          ],
          "destination": [
            "gate_store_e",
            0
          ],
          "midpoints": [
            855.0,
            98.0,
            840.0,
            98.0,
            840.0,
            190.0,
            855.0,
            190.0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "strength_e",
            0
          ],
          "destination": [
            "strength_trigger_e",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "strength_trigger_e",
            1
          ],
          "destination": [
            "touch_multiply_e",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "strength_trigger_e",
            0
          ],
          "destination": [
            "gate_store_e",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "gate_store_e",
            0
          ],
          "destination": [
            "touch_multiply_e",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "touch_multiply_e",
            0
          ],
          "destination": [
            "touch_clip_e",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "touch_clip_e",
            0
          ],
          "destination": [
            "touch_prepend_e",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "touch_prepend_e",
            0
          ],
          "destination": [
            "node55",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node56",
            0
          ],
          "destination": [
            "pad_f",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node59",
            0
          ],
          "destination": [
            "strength_f",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "pad_f",
            0
          ],
          "destination": [
            "gate_store_f",
            0
          ],
          "midpoints": [
            1060.0,
            98.0,
            1045.0,
            98.0,
            1045.0,
            190.0,
            1060.0,
            190.0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "strength_f",
            0
          ],
          "destination": [
            "strength_trigger_f",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "strength_trigger_f",
            1
          ],
          "destination": [
            "touch_multiply_f",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "strength_trigger_f",
            0
          ],
          "destination": [
            "gate_store_f",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "gate_store_f",
            0
          ],
          "destination": [
            "touch_multiply_f",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "touch_multiply_f",
            0
          ],
          "destination": [
            "touch_clip_f",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "touch_clip_f",
            0
          ],
          "destination": [
            "touch_prepend_f",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "touch_prepend_f",
            0
          ],
          "destination": [
            "node66",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node67",
            0
          ],
          "destination": [
            "dial_pitch",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "dial_pitch",
            0
          ],
          "destination": [
            "clip_pitch",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "clip_pitch",
            0
          ],
          "destination": [
            "prepend_pitch",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "prepend_pitch",
            0
          ],
          "destination": [
            "node72",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "dial_pitch",
            0
          ],
          "destination": [
            "value_pitch",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node74",
            0
          ],
          "destination": [
            "dial_material",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "dial_material",
            0
          ],
          "destination": [
            "clip_material",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "clip_material",
            0
          ],
          "destination": [
            "prepend_material",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "prepend_material",
            0
          ],
          "destination": [
            "node79",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "dial_material",
            0
          ],
          "destination": [
            "value_material",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node81",
            0
          ],
          "destination": [
            "dial_motion",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "dial_motion",
            0
          ],
          "destination": [
            "clip_motion",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "clip_motion",
            0
          ],
          "destination": [
            "prepend_motion",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "prepend_motion",
            0
          ],
          "destination": [
            "node86",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "dial_motion",
            0
          ],
          "destination": [
            "value_motion",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node88",
            0
          ],
          "destination": [
            "dial_coupling",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "dial_coupling",
            0
          ],
          "destination": [
            "clip_coupling",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "clip_coupling",
            0
          ],
          "destination": [
            "prepend_coupling",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "prepend_coupling",
            0
          ],
          "destination": [
            "node93",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "dial_coupling",
            0
          ],
          "destination": [
            "value_coupling",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node102",
            0
          ],
          "destination": [
            "light",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "light",
            0
          ],
          "destination": [
            "node105",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node105",
            0
          ],
          "destination": [
            "node106",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node107",
            0
          ],
          "destination": [
            "optical",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "optical",
            0
          ],
          "destination": [
            "node110",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node110",
            0
          ],
          "destination": [
            "node111",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node112",
            0
          ],
          "destination": [
            "rgb1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node118",
            0
          ],
          "destination": [
            "pack",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node118",
            1
          ],
          "destination": [
            "pack",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node120",
            0
          ],
          "destination": [
            "ccpack",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node120",
            1
          ],
          "destination": [
            "ccpack",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "pack",
            0
          ],
          "destination": [
            "midi_inputs",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "ccpack",
            0
          ],
          "destination": [
            "midi_inputs",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node123",
            0
          ],
          "destination": [
            "engine",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "open_engine",
            0
          ],
          "destination": [
            "engine",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "engine",
            0
          ],
          "destination": [
            "audio",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "engine",
            1
          ],
          "destination": [
            "audio",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node128",
            0
          ],
          "destination": [
            "audio",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "engine",
            0
          ],
          "destination": [
            "meter_0",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "engine",
            1
          ],
          "destination": [
            "meter_1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "engine",
            2
          ],
          "destination": [
            "rgb_adapters",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "panic",
            0
          ],
          "destination": [
            "panic_adapter",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "midi_touch_enable",
            0
          ],
          "destination": [
            "node137",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node138",
            0
          ],
          "destination": [
            "midi_touch_enable",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "calibration_open",
            0
          ],
          "destination": [
            "node141",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "node141",
            0
          ],
          "destination": [
            "touch_calibration",
            0
          ]
        }
      }
    ],
    "autosave": 0,
    "zoomfactor": 0.85,
    "title": "EMOR"
  }
}
