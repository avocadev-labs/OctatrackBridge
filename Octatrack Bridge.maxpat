{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 9,
   "minor": 1,
   "revision": 5,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   100.0,
   100.0,
   1400.0,
   900.0
  ],
  "openrect": [
   0.0,
   0.0,
   1086.0,
   168.0
  ],
  "bglocked": 0,
  "openinpresentation": 1,
  "default_fontsize": 10.0,
  "default_fontface": 0,
  "default_fontname": "Arial",
  "gridonopen": 1,
  "gridsize": [
   15.0,
   15.0
  ],
  "gridsnaponopen": 1,
  "objectsnaponopen": 1,
  "statusbarvisible": 2,
  "toolbarvisible": 1,
  "lefttoolbarpinned": 0,
  "toptoolbarpinned": 0,
  "righttoolbarpinned": 0,
  "bottomtoolbarpinned": 0,
  "toolbars_unpinned_last_save": 0,
  "tallnewobj": 0,
  "boxanimatetime": 200,
  "enablehscroll": 1,
  "enablevscroll": 1,
  "devicewidth": 1086.0,
  "description": "Octatrack Bridge \u2014 Octatrack MKII companion. Crossfader (CC 48) and scene A/B select (CC 55/56) with hardware feedback, a live MIDI monitor with a destination column read from this Mac's routing, and a calculated preview of the page-1 parameters the crossfader morphs, taken from a project snapshot imported beforehand. Runs in normal playing mode and never touches the CF card. Nothing is transmitted on load or preset restore.",
  "digest": "Octatrack crossfader, scenes and MIDI monitor",
  "tags": "Octatrack Elektron crossfader scenes MIDI monitor",
  "style": "",
  "subpatcher_template": "",
  "boxes": [
   {
    "box": {
     "id": "obj-2",
     "maxclass": "comment",
     "patching_rect": [
      12,
      705,
      70,
      14
     ],
     "text": "MIDI I/O",
     "presentation": 1,
     "presentation_rect": [
      12,
      5,
      70,
      14
     ],
     "fontsize": 10,
     "fontname": "Arial",
     "textcolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-4",
     "maxclass": "comment",
     "patching_rect": [
      18,
      723,
      44,
      13
     ],
     "text": "INPUT",
     "presentation": 1,
     "presentation_rect": [
      18,
      23,
      44,
      13
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-5",
     "maxclass": "umenu",
     "patching_rect": [
      62,
      722,
      170,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      62,
      22,
      170,
      15
     ],
     "fontsize": 10,
     "arrow": 1,
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "int",
      "",
      ""
     ],
     "items": [
      "(reading the track's routing\u2026)"
     ],
     "varname": "InPort",
     "bgcolor": [
      0.11,
      0.12,
      0.13,
      1.0
     ],
     "textcolor": [
      0.88,
      0.89,
      0.9,
      1.0
     ],
     "bordercolor": [
      0.26,
      0.27,
      0.28,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-6",
     "maxclass": "comment",
     "patching_rect": [
      236,
      723,
      54,
      13
     ],
     "text": "\u2014",
     "presentation": 1,
     "presentation_rect": [
      236,
      23,
      54,
      13
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-7",
     "maxclass": "comment",
     "patching_rect": [
      18,
      740,
      214,
      13
     ],
     "text": "reading\u2026",
     "presentation": 1,
     "presentation_rect": [
      18,
      40,
      214,
      13
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.88,
      0.89,
      0.9,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-8",
     "maxclass": "comment",
     "patching_rect": [
      236,
      740,
      14,
      15
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      236,
      40,
      14,
      15
     ],
     "fontsize": 11,
     "fontname": "Arial",
     "textcolor": [
      0.22,
      0.23,
      0.24,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-10",
     "maxclass": "comment",
     "patching_rect": [
      18,
      769,
      44,
      13
     ],
     "text": "OUTPUT",
     "presentation": 1,
     "presentation_rect": [
      18,
      69,
      44,
      13
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-11",
     "maxclass": "umenu",
     "patching_rect": [
      62,
      768,
      170,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      62,
      68,
      170,
      15
     ],
     "fontsize": 10,
     "arrow": 1,
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "int",
      "",
      ""
     ],
     "items": [
      "(reading the track's routing\u2026)"
     ],
     "varname": "OutPort",
     "bgcolor": [
      0.11,
      0.12,
      0.13,
      1.0
     ],
     "textcolor": [
      0.88,
      0.89,
      0.9,
      1.0
     ],
     "bordercolor": [
      0.26,
      0.27,
      0.28,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-12",
     "maxclass": "comment",
     "patching_rect": [
      236,
      769,
      16,
      13
     ],
     "text": "CH",
     "presentation": 1,
     "presentation_rect": [
      236,
      69,
      16,
      13
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-13",
     "maxclass": "live.numbox",
     "patching_rect": [
      254,
      768,
      36,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      254,
      68,
      36,
      15
     ],
     "fontsize": 10,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "MIDIChannel",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "Ch",
       "parameter_longname": "MIDI Channel",
       "parameter_type": 1,
       "parameter_invisible": 1,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        10
       ],
       "parameter_mmin": 1,
       "parameter_mmax": 16,
       "parameter_unitstyle": 0
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-14",
     "maxclass": "comment",
     "patching_rect": [
      18,
      786,
      150,
      13
     ],
     "text": "NOT ARMED",
     "presentation": 1,
     "presentation_rect": [
      18,
      86,
      150,
      13
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-15",
     "maxclass": "comment",
     "patching_rect": [
      236,
      786,
      14,
      15
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      236,
      86,
      14,
      15
     ],
     "fontsize": 11,
     "fontname": "Arial",
     "textcolor": [
      0.22,
      0.23,
      0.24,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-17",
     "maxclass": "comment",
     "patching_rect": [
      18,
      814,
      60,
      14
     ],
     "text": "ACTIVITY",
     "presentation": 1,
     "presentation_rect": [
      18,
      114,
      60,
      14
     ],
     "fontsize": 10,
     "fontname": "Arial",
     "textcolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-18",
     "maxclass": "comment",
     "patching_rect": [
      96,
      815,
      14,
      13
     ],
     "text": "IN",
     "presentation": 1,
     "presentation_rect": [
      96,
      115,
      14,
      13
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-19",
     "maxclass": "comment",
     "patching_rect": [
      112,
      814,
      12,
      15
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      112,
      114,
      12,
      15
     ],
     "fontsize": 11,
     "fontname": "Arial",
     "textcolor": [
      0.22,
      0.23,
      0.24,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-20",
     "maxclass": "comment",
     "patching_rect": [
      132,
      815,
      22,
      13
     ],
     "text": "OUT",
     "presentation": 1,
     "presentation_rect": [
      132,
      115,
      22,
      13
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-21",
     "maxclass": "comment",
     "patching_rect": [
      156,
      814,
      12,
      15
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      156,
      114,
      12,
      15
     ],
     "fontsize": 11,
     "fontname": "Arial",
     "textcolor": [
      0.22,
      0.23,
      0.24,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-22",
     "maxclass": "comment",
     "patching_rect": [
      18,
      830,
      276,
      14
     ],
     "text": "waiting for MIDI",
     "presentation": 1,
     "presentation_rect": [
      18,
      130,
      276,
      14
     ],
     "fontsize": 10,
     "fontname": "Arial",
     "textcolor": [
      0.88,
      0.89,
      0.9,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-23",
     "maxclass": "comment",
     "patching_rect": [
      18,
      846,
      276,
      13
     ],
     "text": "Unknown destination",
     "presentation": 1,
     "presentation_rect": [
      18,
      146,
      276,
      13
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-25",
     "maxclass": "comment",
     "patching_rect": [
      312,
      705,
      90,
      14
     ],
     "text": "PERFORMANCE",
     "presentation": 1,
     "presentation_rect": [
      312,
      5,
      90,
      14
     ],
     "fontsize": 10,
     "fontname": "Arial",
     "textcolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-26",
     "maxclass": "comment",
     "patching_rect": [
      312,
      721,
      40,
      13
     ],
     "text": "TRACK",
     "presentation": 1,
     "presentation_rect": [
      312,
      21,
      40,
      13
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-27",
     "maxclass": "live.tab",
     "patching_rect": [
      312,
      734,
      242,
      16
     ],
     "presentation": 1,
     "presentation_rect": [
      312,
      34,
      242,
      16
     ],
     "fontsize": 10,
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "parameter_enable": 1,
     "num_lines_patching": 1,
     "num_lines_presentation": 1,
     "mode": 0,
     "spacing_x": 1,
     "spacing_y": 1,
     "activebgoncolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "varname": "TrackFilter",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "TrackFilter",
       "parameter_longname": "TrackFilter",
       "parameter_type": 2,
       "parameter_invisible": 1,
       "parameter_enum": [
        "ALL",
        "T1",
        "T2",
        "T3",
        "T4",
        "T5",
        "T6",
        "T7",
        "T8"
       ],
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-28",
     "maxclass": "comment",
     "patching_rect": [
      312,
      758,
      10,
      14
     ],
     "text": "A",
     "presentation": 1,
     "presentation_rect": [
      312,
      58,
      10,
      14
     ],
     "fontsize": 10,
     "fontname": "Arial",
     "textcolor": [
      0.88,
      0.89,
      0.9,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-29",
     "maxclass": "live.menu",
     "patching_rect": [
      324,
      757,
      64,
      16
     ],
     "presentation": 1,
     "presentation_rect": [
      324,
      57,
      64,
      16
     ],
     "fontsize": 10,
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "parameter_enable": 1,
     "items": [],
     "varname": "SceneA",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "SceneA",
       "parameter_longname": "SceneA",
       "parameter_type": 2,
       "parameter_invisible": 1,
       "parameter_enum": [
        "1",
        "2",
        "3",
        "4",
        "5",
        "6",
        "7",
        "8",
        "9",
        "10",
        "11",
        "12",
        "13",
        "14",
        "15",
        "16"
       ],
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-30",
     "maxclass": "comment",
     "patching_rect": [
      478,
      758,
      10,
      14
     ],
     "text": "B",
     "presentation": 1,
     "presentation_rect": [
      478,
      58,
      10,
      14
     ],
     "fontsize": 10,
     "fontname": "Arial",
     "textcolor": [
      0.88,
      0.89,
      0.9,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-31",
     "maxclass": "live.menu",
     "patching_rect": [
      490,
      757,
      64,
      16
     ],
     "presentation": 1,
     "presentation_rect": [
      490,
      57,
      64,
      16
     ],
     "fontsize": 10,
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "parameter_enable": 1,
     "items": [],
     "varname": "SceneB",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "SceneB",
       "parameter_longname": "SceneB",
       "parameter_type": 2,
       "parameter_invisible": 1,
       "parameter_enum": [
        "1",
        "2",
        "3",
        "4",
        "5",
        "6",
        "7",
        "8",
        "9",
        "10",
        "11",
        "12",
        "13",
        "14",
        "15",
        "16"
       ],
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-32",
     "maxclass": "live.slider",
     "patching_rect": [
      312,
      780,
      242,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      312,
      80,
      242,
      20
     ],
     "parameter_enable": 1,
     "showname": 0,
     "shownumber": 1,
     "orientation": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "varname": "Crossfader",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "XFade",
       "parameter_longname": "Crossfader",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-33",
     "maxclass": "comment",
     "patching_rect": [
      312,
      802,
      242,
      13
     ],
     "text": "XFADE   A  \u25c4\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u2014\u25ba  B",
     "presentation": 1,
     "presentation_rect": [
      312,
      102,
      242,
      13
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-34",
     "maxclass": "live.text",
     "patching_rect": [
      312,
      816,
      242,
      18
     ],
     "text": "SEND VALUES TO OCTATRACK",
     "presentation": 1,
     "presentation_rect": [
      312,
      116,
      242,
      18
     ],
     "mode": 0,
     "texton": "SEND VALUES TO OCTATRACK",
     "fontsize": 10,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "activebgoncolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "varname": "Send",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "Send",
       "parameter_longname": "Send",
       "parameter_type": 2,
       "parameter_invisible": 1,
       "parameter_enum": [
        "0",
        "1"
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-35",
     "maxclass": "comment",
     "patching_rect": [
      312,
      838,
      242,
      22
     ],
     "text": "no snapshot loaded",
     "presentation": 1,
     "presentation_rect": [
      312,
      138,
      242,
      22
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-37",
     "maxclass": "live.tab",
     "patching_rect": [
      572,
      705,
      110,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      572,
      5,
      110,
      15
     ],
     "fontsize": 10,
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "parameter_enable": 1,
     "num_lines_patching": 1,
     "num_lines_presentation": 1,
     "mode": 0,
     "spacing_x": 1,
     "spacing_y": 1,
     "activebgoncolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "varname": "View",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "View",
       "parameter_longname": "View",
       "parameter_type": 2,
       "parameter_invisible": 1,
       "parameter_enum": [
        "PREVIEW",
        "MONITOR"
       ],
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-38",
     "maxclass": "comment",
     "patching_rect": [
      690,
      707,
      26,
      13
     ],
     "text": "Bank",
     "presentation": 1,
     "presentation_rect": [
      690,
      7,
      26,
      13
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-39",
     "maxclass": "live.menu",
     "patching_rect": [
      718,
      705,
      40,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      718,
      5,
      40,
      15
     ],
     "fontsize": 10,
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "parameter_enable": 1,
     "items": [],
     "varname": "Bank",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "Bank",
       "parameter_longname": "Bank",
       "parameter_type": 2,
       "parameter_invisible": 1,
       "parameter_enum": [
        "A",
        "B",
        "C",
        "D",
        "E",
        "F",
        "G",
        "H",
        "I",
        "J",
        "K",
        "L",
        "M",
        "N",
        "O",
        "P"
       ],
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-40",
     "maxclass": "comment",
     "patching_rect": [
      764,
      707,
      20,
      13
     ],
     "text": "Ptn",
     "presentation": 1,
     "presentation_rect": [
      764,
      7,
      20,
      13
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-41",
     "maxclass": "live.menu",
     "patching_rect": [
      786,
      705,
      40,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      786,
      5,
      40,
      15
     ],
     "fontsize": 10,
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "parameter_enable": 1,
     "items": [],
     "varname": "Pattern",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "Pattern",
       "parameter_longname": "Pattern",
       "parameter_type": 2,
       "parameter_invisible": 1,
       "parameter_enum": [
        "1",
        "2",
        "3",
        "4",
        "5",
        "6",
        "7",
        "8",
        "9",
        "10",
        "11",
        "12",
        "13",
        "14",
        "15",
        "16"
       ],
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-42",
     "maxclass": "live.text",
     "patching_rect": [
      832,
      705,
      62,
      15
     ],
     "text": "Follow PC",
     "presentation": 1,
     "presentation_rect": [
      832,
      5,
      62,
      15
     ],
     "mode": 1,
     "texton": "Follow PC",
     "fontsize": 10,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "activebgoncolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "varname": "FollowPC",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "FollowPC",
       "parameter_longname": "FollowPC",
       "parameter_type": 2,
       "parameter_invisible": 1,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_initial_enable": 1,
       "parameter_initial": [
        1
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-43",
     "maxclass": "live.text",
     "patching_rect": [
      900,
      705,
      88,
      15
     ],
     "text": "IMPORT\u2026",
     "presentation": 1,
     "presentation_rect": [
      900,
      5,
      88,
      15
     ],
     "mode": 0,
     "texton": "IMPORT\u2026",
     "fontsize": 10,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "activebgoncolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "varname": "LoadProject",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "LoadProject",
       "parameter_longname": "LoadProject",
       "parameter_type": 2,
       "parameter_invisible": 1,
       "parameter_enum": [
        "0",
        "1"
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-44",
     "maxclass": "jit.cellblock",
     "patching_rect": [
      572,
      724,
      416,
      108
     ],
     "presentation": 1,
     "presentation_rect": [
      572,
      24,
      416,
      108
     ],
     "numinlets": 2,
     "numoutlets": 4,
     "outlettype": [
      "list",
      "",
      "",
      ""
     ],
     "fontsize": 10,
     "cols": 7,
     "rows": 20,
     "colwidth": 58,
     "rowheight": 14,
     "celllines": 0,
     "scrollbars": 1,
     "bgcolor": [
      0.11,
      0.12,
      0.13,
      1.0
     ],
     "bgcell": [
      0.11,
      0.12,
      0.13,
      1.0
     ],
     "textcolor": [
      0.88,
      0.89,
      0.9,
      1.0
     ],
     "bgcell2": [
      0.13,
      0.14,
      0.15,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-45",
     "maxclass": "comment",
     "patching_rect": [
      572,
      836,
      416,
      13
     ],
     "text": "HW   (nothing received)",
     "presentation": 1,
     "presentation_rect": [
      572,
      136,
      416,
      13
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-46",
     "maxclass": "comment",
     "patching_rect": [
      572,
      850,
      416,
      13
     ],
     "text": "LOCAL \u2014",
     "presentation": 1,
     "presentation_rect": [
      572,
      150,
      416,
      13
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-48",
     "maxclass": "comment",
     "patching_rect": [
      1006,
      705,
      60,
      14
     ],
     "text": "SYNC",
     "presentation": 1,
     "presentation_rect": [
      1006,
      5,
      60,
      14
     ],
     "fontsize": 10,
     "fontname": "Arial",
     "textcolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-49",
     "maxclass": "flonum",
     "patching_rect": [
      1006,
      722,
      68,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1006,
      22,
      68,
      22
     ],
     "fontsize": 15,
     "fontname": "Arial Bold",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "varname": "LiveBPM",
     "minimum": 20.0,
     "maximum": 999.0,
     "numdecimalplaces": 1,
     "bgcolor": [
      0.11,
      0.12,
      0.13,
      1.0
     ],
     "textcolor": [
      0.88,
      0.89,
      0.9,
      1.0
     ],
     "tricolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-50",
     "maxclass": "comment",
     "patching_rect": [
      1006,
      746,
      68,
      13
     ],
     "text": "BPM (Live)",
     "presentation": 1,
     "presentation_rect": [
      1006,
      46,
      68,
      13
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-51",
     "maxclass": "live.text",
     "patching_rect": [
      1006,
      764,
      68,
      18
     ],
     "text": "SYNC BPM",
     "presentation": 1,
     "presentation_rect": [
      1006,
      64,
      68,
      18
     ],
     "mode": 1,
     "texton": "SYNC BPM",
     "fontsize": 10,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "activebgoncolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "varname": "SyncBPM",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "SyncBPM",
       "parameter_longname": "SyncBPM",
       "parameter_type": 2,
       "parameter_invisible": 1,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_initial_enable": 1,
       "parameter_initial": [
        1
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-52",
     "maxclass": "live.text",
     "patching_rect": [
      1006,
      786,
      68,
      18
     ],
     "text": "SYNC RUN",
     "presentation": 1,
     "presentation_rect": [
      1006,
      86,
      68,
      18
     ],
     "mode": 1,
     "texton": "SYNC RUN",
     "fontsize": 10,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "activebgoncolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "varname": "SyncRun",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "SyncRun",
       "parameter_longname": "SyncRun",
       "parameter_type": 2,
       "parameter_invisible": 1,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-53",
     "maxclass": "live.text",
     "patching_rect": [
      1006,
      808,
      68,
      18
     ],
     "text": "RESYNC",
     "presentation": 1,
     "presentation_rect": [
      1006,
      108,
      68,
      18
     ],
     "mode": 0,
     "texton": "RESYNC",
     "fontsize": 10,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "activebgoncolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "varname": "Resync",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "Resync",
       "parameter_longname": "Resync",
       "parameter_type": 2,
       "parameter_invisible": 1,
       "parameter_enum": [
        "0",
        "1"
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-54",
     "maxclass": "comment",
     "patching_rect": [
      1006,
      830,
      68,
      34
     ],
     "text": "",
     "presentation": 1,
     "presentation_rect": [
      1006,
      130,
      68,
      34
     ],
     "fontsize": 8,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-55",
     "maxclass": "newobj",
     "patching_rect": [
      400,
      300,
      140,
      22
     ],
     "text": "js otbridge.js",
     "numinlets": 2,
     "numoutlets": 4,
     "outlettype": [
      "",
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-56",
     "maxclass": "newobj",
     "patching_rect": [
      600,
      220,
      50,
      22
     ],
     "text": "midiin",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ]
    }
   },
   {
    "box": {
     "id": "obj-57",
     "maxclass": "newobj",
     "patching_rect": [
      400,
      420,
      50,
      22
     ],
     "text": "midiout",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": []
    }
   },
   {
    "box": {
     "id": "obj-58",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      250,
      110,
      22
     ],
     "text": "prepend xf",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-59",
     "maxclass": "newobj",
     "patching_rect": [
      120,
      250,
      110,
      22
     ],
     "text": "prepend sceneA",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-60",
     "maxclass": "newobj",
     "patching_rect": [
      220,
      250,
      110,
      22
     ],
     "text": "prepend sceneB",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-61",
     "maxclass": "newobj",
     "patching_rect": [
      320,
      250,
      110,
      22
     ],
     "text": "prepend chan",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-62",
     "maxclass": "newobj",
     "patching_rect": [
      420,
      250,
      110,
      22
     ],
     "text": "prepend bank",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-63",
     "maxclass": "newobj",
     "patching_rect": [
      520,
      250,
      110,
      22
     ],
     "text": "prepend pattern",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-64",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      250,
      110,
      22
     ],
     "text": "prepend followpc",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-65",
     "maxclass": "newobj",
     "patching_rect": [
      720,
      250,
      110,
      22
     ],
     "text": "prepend trackfilter",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-66",
     "maxclass": "newobj",
     "patching_rect": [
      820,
      250,
      110,
      22
     ],
     "text": "prepend setview",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-67",
     "maxclass": "newobj",
     "patching_rect": [
      920,
      250,
      110,
      22
     ],
     "text": "prepend inport",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-68",
     "maxclass": "newobj",
     "patching_rect": [
      1020,
      250,
      110,
      22
     ],
     "text": "prepend outport",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-69",
     "maxclass": "newobj",
     "patching_rect": [
      1120,
      200,
      80,
      22
     ],
     "text": "route 1 bang",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-70",
     "maxclass": "newobj",
     "patching_rect": [
      1120,
      228,
      30,
      22
     ],
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "obj-71",
     "maxclass": "message",
     "patching_rect": [
      1120,
      262,
      50,
      22
     ],
     "text": "send",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-72",
     "maxclass": "newobj",
     "patching_rect": [
      1200,
      200,
      80,
      22
     ],
     "text": "route 1 bang",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-73",
     "maxclass": "newobj",
     "patching_rect": [
      1200,
      228,
      30,
      22
     ],
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "obj-74",
     "maxclass": "newobj",
     "patching_rect": [
      1200,
      262,
      80,
      22
     ],
     "text": "opendialog",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "obj-75",
     "maxclass": "newobj",
     "patching_rect": [
      1200,
      292,
      100,
      22
     ],
     "text": "prepend load",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-76",
     "maxclass": "newobj",
     "patching_rect": [
      1300,
      200,
      100,
      22
     ],
     "text": "live.thisdevice",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "int",
      "int"
     ]
    }
   },
   {
    "box": {
     "id": "obj-77",
     "maxclass": "newobj",
     "patching_rect": [
      1300,
      232,
      30,
      22
     ],
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "obj-78",
     "maxclass": "message",
     "patching_rect": [
      1300,
      262,
      50,
      22
     ],
     "text": "init",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-79",
     "maxclass": "newobj",
     "patching_rect": [
      1500,
      300,
      120,
      22
     ],
     "text": "js otsync.js",
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "",
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-80",
     "maxclass": "newobj",
     "patching_rect": [
      1500,
      250,
      100,
      22
     ],
     "text": "prepend bpm",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-81",
     "maxclass": "newobj",
     "patching_rect": [
      1610,
      250,
      100,
      22
     ],
     "text": "prepend link",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-82",
     "maxclass": "newobj",
     "patching_rect": [
      1720,
      250,
      100,
      22
     ],
     "text": "prepend run",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-83",
     "maxclass": "newobj",
     "patching_rect": [
      1830,
      200,
      80,
      22
     ],
     "text": "route 1 bang",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-84",
     "maxclass": "newobj",
     "patching_rect": [
      1830,
      228,
      30,
      22
     ],
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "obj-85",
     "maxclass": "message",
     "patching_rect": [
      1830,
      262,
      60,
      22
     ],
     "text": "realign",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-86",
     "maxclass": "newobj",
     "patching_rect": [
      400,
      470,
      900,
      22
     ],
     "text": "route xf sceneA sceneB bank pattern inclear initem outclear outitem inname outname instatus outstatus indot ionote latest dest snaplabel dotin dotout",
     "numinlets": 1,
     "numoutlets": 21,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-87",
     "maxclass": "newobj",
     "patching_rect": [
      60,
      510,
      90,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-88",
     "maxclass": "newobj",
     "patching_rect": [
      170,
      510,
      90,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-89",
     "maxclass": "newobj",
     "patching_rect": [
      280,
      510,
      90,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-90",
     "maxclass": "newobj",
     "patching_rect": [
      390,
      510,
      90,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-91",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      510,
      90,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-92",
     "maxclass": "message",
     "patching_rect": [
      620,
      510,
      50,
      22
     ],
     "text": "clear",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-93",
     "maxclass": "newobj",
     "patching_rect": [
      680,
      510,
      110,
      22
     ],
     "text": "prepend append",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-94",
     "maxclass": "message",
     "patching_rect": [
      800,
      510,
      50,
      22
     ],
     "text": "clear",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-95",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      510,
      110,
      22
     ],
     "text": "prepend append",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-96",
     "maxclass": "newobj",
     "patching_rect": [
      150,
      576,
      80,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-97",
     "maxclass": "newobj",
     "patching_rect": [
      330,
      576,
      80,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-98",
     "maxclass": "newobj",
     "patching_rect": [
      420,
      576,
      80,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-99",
     "maxclass": "newobj",
     "patching_rect": [
      690,
      576,
      80,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-100",
     "maxclass": "newobj",
     "patching_rect": [
      60,
      602,
      80,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-101",
     "maxclass": "newobj",
     "patching_rect": [
      150,
      602,
      80,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-102",
     "maxclass": "newobj",
     "patching_rect": [
      700,
      550,
      80,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-103",
     "maxclass": "newobj",
     "patching_rect": [
      60,
      600,
      70,
      22
     ],
     "text": "sel 1 0",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-104",
     "maxclass": "message",
     "patching_rect": [
      60,
      630,
      150,
      22
     ],
     "text": "textcolor 0.35 0.85 0.45 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-105",
     "maxclass": "message",
     "patching_rect": [
      60,
      658,
      150,
      22
     ],
     "text": "textcolor 0.22 0.23 0.24 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-106",
     "maxclass": "newobj",
     "patching_rect": [
      240,
      600,
      70,
      22
     ],
     "text": "sel 1 0",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-107",
     "maxclass": "message",
     "patching_rect": [
      240,
      630,
      150,
      22
     ],
     "text": "textcolor 0.35 0.85 0.45 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-108",
     "maxclass": "message",
     "patching_rect": [
      240,
      658,
      150,
      22
     ],
     "text": "textcolor 0.22 0.23 0.24 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-109",
     "maxclass": "newobj",
     "patching_rect": [
      420,
      600,
      70,
      22
     ],
     "text": "sel 1 0",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-110",
     "maxclass": "message",
     "patching_rect": [
      420,
      630,
      150,
      22
     ],
     "text": "textcolor 0.95 0.42 0.15 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-111",
     "maxclass": "message",
     "patching_rect": [
      420,
      658,
      150,
      22
     ],
     "text": "textcolor 0.22 0.23 0.24 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-112",
     "maxclass": "newobj",
     "patching_rect": [
      400,
      620,
      160,
      22
     ],
     "text": "route set set2 set3",
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "",
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-113",
     "maxclass": "newobj",
     "patching_rect": [
      600,
      650,
      90,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-114",
     "maxclass": "newobj",
     "patching_rect": [
      710,
      650,
      90,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-115",
     "maxclass": "newobj",
     "patching_rect": [
      820,
      650,
      90,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-1",
     "maxclass": "panel",
     "patching_rect": [
      6,
      702,
      294,
      164
     ],
     "presentation": 1,
     "presentation_rect": [
      6,
      2,
      294,
      164
     ],
     "mode": 0,
     "bgcolor": [
      0.16,
      0.17,
      0.18,
      1.0
     ],
     "bgfillcolor_type": "color",
     "bgfillcolor_color": [
      0.16,
      0.17,
      0.18,
      1.0
     ],
     "bordercolor": [
      0.26,
      0.27,
      0.28,
      1.0
     ],
     "border": 1,
     "rounded": 2
    }
   },
   {
    "box": {
     "id": "obj-3",
     "maxclass": "panel",
     "patching_rect": [
      12,
      720,
      282,
      42
     ],
     "presentation": 1,
     "presentation_rect": [
      12,
      20,
      282,
      42
     ],
     "mode": 0,
     "bgcolor": [
      0.11,
      0.12,
      0.13,
      1.0
     ],
     "bgfillcolor_type": "color",
     "bgfillcolor_color": [
      0.11,
      0.12,
      0.13,
      1.0
     ],
     "bordercolor": [
      0.26,
      0.27,
      0.28,
      1.0
     ],
     "border": 1,
     "rounded": 2
    }
   },
   {
    "box": {
     "id": "obj-9",
     "maxclass": "panel",
     "patching_rect": [
      12,
      766,
      282,
      42
     ],
     "presentation": 1,
     "presentation_rect": [
      12,
      66,
      282,
      42
     ],
     "mode": 0,
     "bgcolor": [
      0.11,
      0.12,
      0.13,
      1.0
     ],
     "bgfillcolor_type": "color",
     "bgfillcolor_color": [
      0.11,
      0.12,
      0.13,
      1.0
     ],
     "bordercolor": [
      0.26,
      0.27,
      0.28,
      1.0
     ],
     "border": 1,
     "rounded": 2
    }
   },
   {
    "box": {
     "id": "obj-16",
     "maxclass": "panel",
     "patching_rect": [
      12,
      812,
      282,
      50
     ],
     "presentation": 1,
     "presentation_rect": [
      12,
      112,
      282,
      50
     ],
     "mode": 0,
     "bgcolor": [
      0.11,
      0.12,
      0.13,
      1.0
     ],
     "bgfillcolor_type": "color",
     "bgfillcolor_color": [
      0.11,
      0.12,
      0.13,
      1.0
     ],
     "bordercolor": [
      0.26,
      0.27,
      0.28,
      1.0
     ],
     "border": 1,
     "rounded": 2
    }
   },
   {
    "box": {
     "id": "obj-24",
     "maxclass": "panel",
     "patching_rect": [
      306,
      702,
      254,
      164
     ],
     "presentation": 1,
     "presentation_rect": [
      306,
      2,
      254,
      164
     ],
     "mode": 0,
     "bgcolor": [
      0.16,
      0.17,
      0.18,
      1.0
     ],
     "bgfillcolor_type": "color",
     "bgfillcolor_color": [
      0.16,
      0.17,
      0.18,
      1.0
     ],
     "bordercolor": [
      0.26,
      0.27,
      0.28,
      1.0
     ],
     "border": 1,
     "rounded": 2
    }
   },
   {
    "box": {
     "id": "obj-36",
     "maxclass": "panel",
     "patching_rect": [
      566,
      702,
      428,
      164
     ],
     "presentation": 1,
     "presentation_rect": [
      566,
      2,
      428,
      164
     ],
     "mode": 0,
     "bgcolor": [
      0.16,
      0.17,
      0.18,
      1.0
     ],
     "bgfillcolor_type": "color",
     "bgfillcolor_color": [
      0.16,
      0.17,
      0.18,
      1.0
     ],
     "bordercolor": [
      0.26,
      0.27,
      0.28,
      1.0
     ],
     "border": 1,
     "rounded": 2
    }
   },
   {
    "box": {
     "id": "obj-47",
     "maxclass": "panel",
     "patching_rect": [
      1000,
      702,
      80,
      164
     ],
     "presentation": 1,
     "presentation_rect": [
      1000,
      2,
      80,
      164
     ],
     "mode": 0,
     "bgcolor": [
      0.16,
      0.17,
      0.18,
      1.0
     ],
     "bgfillcolor_type": "color",
     "bgfillcolor_color": [
      0.16,
      0.17,
      0.18,
      1.0
     ],
     "bordercolor": [
      0.26,
      0.27,
      0.28,
      1.0
     ],
     "border": 1,
     "rounded": 2
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "obj-56",
      0
     ],
     "destination": [
      "obj-55",
      1
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-55",
      0
     ],
     "destination": [
      "obj-57",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-32",
      0
     ],
     "destination": [
      "obj-58",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-58",
      0
     ],
     "destination": [
      "obj-55",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-29",
      0
     ],
     "destination": [
      "obj-59",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-59",
      0
     ],
     "destination": [
      "obj-55",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-31",
      0
     ],
     "destination": [
      "obj-60",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-60",
      0
     ],
     "destination": [
      "obj-55",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-13",
      0
     ],
     "destination": [
      "obj-61",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-61",
      0
     ],
     "destination": [
      "obj-55",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-39",
      0
     ],
     "destination": [
      "obj-62",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-62",
      0
     ],
     "destination": [
      "obj-55",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-41",
      0
     ],
     "destination": [
      "obj-63",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-63",
      0
     ],
     "destination": [
      "obj-55",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-42",
      0
     ],
     "destination": [
      "obj-64",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-64",
      0
     ],
     "destination": [
      "obj-55",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-27",
      0
     ],
     "destination": [
      "obj-65",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-65",
      0
     ],
     "destination": [
      "obj-55",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-37",
      0
     ],
     "destination": [
      "obj-66",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-66",
      0
     ],
     "destination": [
      "obj-55",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-5",
      0
     ],
     "destination": [
      "obj-67",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-67",
      0
     ],
     "destination": [
      "obj-55",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-11",
      0
     ],
     "destination": [
      "obj-68",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-68",
      0
     ],
     "destination": [
      "obj-55",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-34",
      0
     ],
     "destination": [
      "obj-69",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-69",
      0
     ],
     "destination": [
      "obj-70",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-69",
      1
     ],
     "destination": [
      "obj-70",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-70",
      0
     ],
     "destination": [
      "obj-71",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-71",
      0
     ],
     "destination": [
      "obj-55",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-43",
      0
     ],
     "destination": [
      "obj-72",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-72",
      0
     ],
     "destination": [
      "obj-73",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-72",
      1
     ],
     "destination": [
      "obj-73",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-73",
      0
     ],
     "destination": [
      "obj-74",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-74",
      0
     ],
     "destination": [
      "obj-75",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-75",
      0
     ],
     "destination": [
      "obj-55",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      0
     ],
     "destination": [
      "obj-77",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-77",
      0
     ],
     "destination": [
      "obj-78",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-78",
      0
     ],
     "destination": [
      "obj-55",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-78",
      0
     ],
     "destination": [
      "obj-79",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-79",
      0
     ],
     "destination": [
      "obj-57",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-79",
      1
     ],
     "destination": [
      "obj-49",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-79",
      2
     ],
     "destination": [
      "obj-55",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-79",
      3
     ],
     "destination": [
      "obj-54",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-49",
      0
     ],
     "destination": [
      "obj-80",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-80",
      0
     ],
     "destination": [
      "obj-79",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-51",
      0
     ],
     "destination": [
      "obj-81",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-81",
      0
     ],
     "destination": [
      "obj-79",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-52",
      0
     ],
     "destination": [
      "obj-82",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-82",
      0
     ],
     "destination": [
      "obj-79",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-53",
      0
     ],
     "destination": [
      "obj-83",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-83",
      0
     ],
     "destination": [
      "obj-84",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-83",
      1
     ],
     "destination": [
      "obj-84",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      0
     ],
     "destination": [
      "obj-85",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-85",
      0
     ],
     "destination": [
      "obj-79",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-55",
      1
     ],
     "destination": [
      "obj-86",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      0
     ],
     "destination": [
      "obj-87",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-87",
      0
     ],
     "destination": [
      "obj-32",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      1
     ],
     "destination": [
      "obj-88",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-88",
      0
     ],
     "destination": [
      "obj-29",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      2
     ],
     "destination": [
      "obj-89",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-89",
      0
     ],
     "destination": [
      "obj-31",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      3
     ],
     "destination": [
      "obj-90",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-90",
      0
     ],
     "destination": [
      "obj-39",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      4
     ],
     "destination": [
      "obj-91",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-91",
      0
     ],
     "destination": [
      "obj-41",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      5
     ],
     "destination": [
      "obj-92",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-92",
      0
     ],
     "destination": [
      "obj-5",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      6
     ],
     "destination": [
      "obj-93",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-93",
      0
     ],
     "destination": [
      "obj-5",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      7
     ],
     "destination": [
      "obj-94",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-94",
      0
     ],
     "destination": [
      "obj-11",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      8
     ],
     "destination": [
      "obj-95",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-95",
      0
     ],
     "destination": [
      "obj-11",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      9
     ],
     "destination": [
      "obj-96",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-96",
      0
     ],
     "destination": [
      "obj-7",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      11
     ],
     "destination": [
      "obj-97",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-97",
      0
     ],
     "destination": [
      "obj-6",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      12
     ],
     "destination": [
      "obj-98",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-98",
      0
     ],
     "destination": [
      "obj-14",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      15
     ],
     "destination": [
      "obj-99",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-99",
      0
     ],
     "destination": [
      "obj-22",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      16
     ],
     "destination": [
      "obj-100",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-100",
      0
     ],
     "destination": [
      "obj-23",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      17
     ],
     "destination": [
      "obj-101",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-101",
      0
     ],
     "destination": [
      "obj-35",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      10
     ],
     "destination": [
      "obj-102",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      13
     ],
     "destination": [
      "obj-103",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-103",
      0
     ],
     "destination": [
      "obj-104",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-103",
      1
     ],
     "destination": [
      "obj-105",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-104",
      0
     ],
     "destination": [
      "obj-8",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-105",
      0
     ],
     "destination": [
      "obj-8",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      18
     ],
     "destination": [
      "obj-106",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-106",
      0
     ],
     "destination": [
      "obj-107",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-106",
      1
     ],
     "destination": [
      "obj-108",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-107",
      0
     ],
     "destination": [
      "obj-19",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-108",
      0
     ],
     "destination": [
      "obj-19",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      19
     ],
     "destination": [
      "obj-109",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-109",
      0
     ],
     "destination": [
      "obj-110",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-109",
      1
     ],
     "destination": [
      "obj-111",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-110",
      0
     ],
     "destination": [
      "obj-21",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
      0
     ],
     "destination": [
      "obj-21",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-55",
      2
     ],
     "destination": [
      "obj-44",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-55",
      3
     ],
     "destination": [
      "obj-112",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-112",
      0
     ],
     "destination": [
      "obj-113",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-113",
      0
     ],
     "destination": [
      "obj-45",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-112",
      1
     ],
     "destination": [
      "obj-114",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-114",
      0
     ],
     "destination": [
      "obj-46",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-112",
      2
     ],
     "destination": [
      "obj-115",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-115",
      0
     ],
     "destination": [
      "obj-35",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   }
  ],
  "dependency_cache": [],
  "autosave": 0
 }
}