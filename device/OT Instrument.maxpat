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
  "openinpresentation": 1,
  "default_fontsize": 10.0,
  "default_fontface": 0,
  "default_fontname": "Arial",
  "boxes": [
   {
    "box": {
     "id": "obj-1",
     "maxclass": "panel",
     "patching_rect": [
      600,
      560,
      300,
      169
     ],
     "presentation": 1,
     "presentation_rect": [
      0,
      0,
      300,
      169
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "bgcolor": [
      0.11,
      0.11,
      0.12,
      1.0
     ],
     "mode": 0,
     "background": 1
    }
   },
   {
    "box": {
     "id": "obj-2",
     "maxclass": "comment",
     "patching_rect": [
      608,
      606,
      140,
      18
     ],
     "text": "OT INSTRUMENT",
     "presentation": 1,
     "presentation_rect": [
      8,
      6,
      140,
      18
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "textcolor": [
      1.0,
      0.55,
      0.1,
      1.0
     ],
     "fontsize": 9.5,
     "fontname": "Arial Bold"
    }
   },
   {
    "box": {
     "id": "obj-3",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      400,
      130,
      22
     ],
     "text": "js otinstrument.js",
     "numinlets": 2,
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
     "id": "obj-4",
     "maxclass": "comment",
     "patching_rect": [
      608,
      628,
      60,
      18
     ],
     "text": "SOURCE",
     "presentation": 1,
     "presentation_rect": [
      8,
      28,
      60,
      18
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "textcolor": [
      0.85,
      0.85,
      0.85,
      1.0
     ],
     "fontsize": 9.5,
     "fontname": "Arial Bold"
    }
   },
   {
    "box": {
     "id": "obj-5",
     "maxclass": "live.tab",
     "patching_rect": [
      20,
      300,
      284,
      30
     ],
     "presentation": 1,
     "presentation_rect": [
      8,
      44,
      284,
      30
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "parameter_enable": 1,
     "varname": "Source",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "Source",
       "parameter_longname": "OT Source",
       "parameter_type": 2,
       "parameter_invisible": 1,
       "parameter_enum": [
        "T1",
        "T2",
        "T3",
        "T4",
        "T5",
        "T6",
        "T7",
        "T8",
        "MAIN",
        "CUE"
       ],
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0
       ]
      }
     },
     "num_lines_patching": 2,
     "num_lines_presentation": 2,
     "activebgoncolor": [
      1.0,
      0.55,
      0.1,
      1.0
     ],
     "bgoncolor": [
      1.0,
      0.55,
      0.1,
      1.0
     ],
     "textoncolor": [
      0,
      0,
      0,
      1
     ],
     "bgcolor": [
      0.2,
      0.2,
      0.21,
      1
     ],
     "textcolor": [
      0.85,
      0.85,
      0.85,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-6",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      340,
      98,
      22
     ],
     "text": "prepend source",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-7",
     "maxclass": "comment",
     "patching_rect": [
      608,
      678,
      60,
      18
     ],
     "text": "OUTPUT",
     "presentation": 1,
     "presentation_rect": [
      8,
      78,
      60,
      18
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "textcolor": [
      0.85,
      0.85,
      0.85,
      1.0
     ],
     "fontsize": 9.5,
     "fontname": "Arial Bold"
    }
   },
   {
    "box": {
     "id": "obj-8",
     "maxclass": "live.tab",
     "patching_rect": [
      140,
      300,
      180,
      17
     ],
     "presentation": 1,
     "presentation_rect": [
      8,
      94,
      180,
      17
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "parameter_enable": 1,
     "varname": "Mode",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "Mode",
       "parameter_longname": "OT Mode",
       "parameter_type": 2,
       "parameter_invisible": 1,
       "parameter_enum": [
        "STEREO",
        "MONO L",
        "MONO R"
       ],
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0
       ]
      }
     },
     "activebgoncolor": [
      1.0,
      0.55,
      0.1,
      1.0
     ],
     "bgoncolor": [
      1.0,
      0.55,
      0.1,
      1.0
     ],
     "textoncolor": [
      0,
      0,
      0,
      1
     ],
     "bgcolor": [
      0.2,
      0.2,
      0.21,
      1
     ],
     "textcolor": [
      0.85,
      0.85,
      0.85,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-9",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      340,
      84,
      22
     ],
     "text": "prepend mode",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-10",
     "maxclass": "comment",
     "patching_rect": [
      796,
      678,
      50,
      18
     ],
     "text": "MIDI CH",
     "presentation": 1,
     "presentation_rect": [
      196,
      78,
      50,
      18
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "textcolor": [
      0.85,
      0.85,
      0.85,
      1.0
     ],
     "fontsize": 9.5,
     "fontname": "Arial Bold"
    }
   },
   {
    "box": {
     "id": "obj-11",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      300,
      40,
      17
     ],
     "presentation": 1,
     "presentation_rect": [
      196,
      94,
      40,
      17
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "varname": "MidiCh",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "MIDI Ch",
       "parameter_longname": "OT MIDI Ch",
       "parameter_type": 1,
       "parameter_invisible": 1,
       "parameter_mmin": 1,
       "parameter_mmax": 16,
       "parameter_unitstyle": 0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        1
       ]
      }
     },
     "activeslidercolor": [
      1.0,
      0.55,
      0.1,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-12",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      340,
      105,
      22
     ],
     "text": "prepend channel",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-13",
     "maxclass": "comment",
     "patching_rect": [
      844,
      678,
      40,
      18
     ],
     "text": "IN +",
     "presentation": 1,
     "presentation_rect": [
      244,
      78,
      40,
      18
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "textcolor": [
      0.85,
      0.85,
      0.85,
      1.0
     ],
     "fontsize": 9.5,
     "fontname": "Arial Bold"
    }
   },
   {
    "box": {
     "id": "obj-14",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      300,
      48,
      17
     ],
     "presentation": 1,
     "presentation_rect": [
      244,
      94,
      48,
      17
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "varname": "InOffset",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "In Offset",
       "parameter_longname": "OT Input Offset",
       "parameter_type": 1,
       "parameter_invisible": 1,
       "parameter_mmin": 0,
       "parameter_mmax": 64,
       "parameter_unitstyle": 0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0
       ]
      }
     },
     "activeslidercolor": [
      1.0,
      0.55,
      0.1,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-15",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      340,
      98,
      22
     ],
     "text": "prepend offset",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-16",
     "maxclass": "comment",
     "patching_rect": [
      600,
      760,
      284,
      30
     ],
     "text": "",
     "presentation": 1,
     "presentation_rect": [
      8,
      118,
      284,
      30
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "textcolor": [
      0.27,
      0.85,
      0.42,
      1.0
     ],
     "fontsize": 10.0,
     "fontname": "Arial Bold",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "obj-17",
     "maxclass": "comment",
     "patching_rect": [
      608,
      750,
      284,
      18
     ],
     "text": "External Instrument after this: MIDI To = Octatrack DPS-1",
     "presentation": 1,
     "presentation_rect": [
      8,
      150,
      284,
      18
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "textcolor": [
      0.55,
      0.55,
      0.57,
      1.0
     ],
     "fontsize": 9.5,
     "fontname": "Arial Bold"
    }
   },
   {
    "box": {
     "id": "obj-18",
     "maxclass": "newobj",
     "patching_rect": [
      20,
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
     "id": "obj-19",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      230,
      49,
      22
     ],
     "text": "t b b b",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "bang",
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "obj-20",
     "maxclass": "message",
     "patching_rect": [
      20,
      260,
      30,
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
     "id": "obj-21",
     "maxclass": "message",
     "patching_rect": [
      140,
      260,
      30,
      22
     ],
     "text": "1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-22",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      290,
      77,
      22
     ],
     "text": "qmetro 2000",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "obj-23",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      320,
      63,
      22
     ],
     "text": "t b b b b",
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "obj-24",
     "maxclass": "message",
     "patching_rect": [
      140,
      350,
      56,
      22
     ],
     "text": "portscan",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-25",
     "maxclass": "message",
     "patching_rect": [
      220,
      350,
      30,
      22
     ],
     "text": "-1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-26",
     "maxclass": "message",
     "patching_rect": [
      260,
      350,
      63,
      22
     ],
     "text": "portsdone",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-27",
     "maxclass": "newobj",
     "patching_rect": [
      220,
      380,
      56,
      22
     ],
     "text": "midiinfo",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-28",
     "maxclass": "newobj",
     "patching_rect": [
      220,
      410,
      84,
      22
     ],
     "text": "route append",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-29",
     "maxclass": "newobj",
     "patching_rect": [
      220,
      440,
      84,
      22
     ],
     "text": "prepend port",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-30",
     "maxclass": "newobj",
     "patching_rect": [
      300,
      360,
      42,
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
     "id": "obj-31",
     "maxclass": "newobj",
     "patching_rect": [
      300,
      470,
      49,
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
     "id": "obj-32",
     "maxclass": "newobj",
     "patching_rect": [
      160,
      470,
      126,
      22
     ],
     "text": "send otinst.claims",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": []
    }
   },
   {
    "box": {
     "id": "obj-33",
     "maxclass": "newobj",
     "patching_rect": [
      160,
      360,
      147,
      22
     ],
     "text": "receive otinst.claims",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "obj-5",
      0
     ],
     "destination": [
      "obj-6",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-6",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-8",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-11",
      0
     ],
     "destination": [
      "obj-12",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-14",
      0
     ],
     "destination": [
      "obj-15",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-15",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      1
     ],
     "destination": [
      "obj-16",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-18",
      0
     ],
     "destination": [
      "obj-19",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-19",
      2
     ],
     "destination": [
      "obj-20",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-20",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-19",
      1
     ],
     "destination": [
      "obj-21",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-21",
      0
     ],
     "destination": [
      "obj-22",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-22",
      0
     ],
     "destination": [
      "obj-23",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-23",
      3
     ],
     "destination": [
      "obj-24",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-23",
      2
     ],
     "destination": [
      "obj-25",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-25",
      0
     ],
     "destination": [
      "obj-27",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-23",
      1
     ],
     "destination": [
      "obj-27",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-23",
      0
     ],
     "destination": [
      "obj-26",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-27",
      0
     ],
     "destination": [
      "obj-28",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-28",
      0
     ],
     "destination": [
      "obj-29",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-24",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-29",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-26",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-30",
      0
     ],
     "destination": [
      "obj-3",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      0
     ],
     "destination": [
      "obj-31",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      2
     ],
     "destination": [
      "obj-32",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-33",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   }
  ],
  "dependency_cache": [],
  "autosave": 0,
  "rect": [
   80.0,
   80.0,
   1600.0,
   900.0
  ],
  "openrect": [
   0.0,
   0.0,
   300.0,
   169.0
  ],
  "devicewidth": 300.0,
  "description": "OT Instrument \u2014 one Octatrack output (T1-T8, MAIN, CUE; stereo, mono L or mono R) as a Live instrument. Place it before an External Instrument (MIDI To: Elektron Octatrack DPS-1): it moves notes/CCs to MIDI CH, shows which Live input to use, sets it when Live allows, and reports a CLASH when another OT Instrument in the set already plays the same channels."
 }
}