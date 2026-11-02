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
     "maxclass": "jsui",
     "patching_rect": [
      20,
      700,
      1500,
      169
     ],
     "presentation": 1,
     "presentation_rect": [
      0,
      0,
      1500,
      169
     ],
     "filename": "otpanel.js",
     "parameter_enable": 0,
     "border": 0,
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "varname": "panel"
    }
   },
   {
    "box": {
     "id": "obj-2",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      400,
      120,
      22
     ],
     "text": "js otcore.js",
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
     "id": "obj-3",
     "maxclass": "newobj",
     "patching_rect": [
      400,
      400,
      110,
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
     "id": "obj-4",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      300,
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
     "id": "obj-5",
     "maxclass": "newobj",
     "patching_rect": [
      20,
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
     "id": "obj-6",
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
     "id": "obj-7",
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
     "id": "obj-8",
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
     "id": "obj-9",
     "maxclass": "message",
     "patching_rect": [
      80,
      260,
      35,
      22
     ],
     "text": "hello",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-10",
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
     "id": "obj-11",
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
     "id": "obj-12",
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
     "id": "obj-13",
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
     "id": "obj-14",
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
     "id": "obj-15",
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
     "id": "obj-16",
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
     "id": "obj-17",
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
     "id": "obj-18",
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
     "id": "obj-19",
     "maxclass": "newobj",
     "patching_rect": [
      600,
      400,
      70,
      22
     ],
     "text": "live.banks",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-20",
     "maxclass": "newobj",
     "patching_rect": [
      600,
      430,
      77,
      22
     ],
     "text": "route count",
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
     "id": "obj-21",
     "maxclass": "newobj",
     "patching_rect": [
      600,
      460,
      120,
      22
     ],
     "text": "prepend bankcount",
     "numinlets": 1,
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
      200,
      470,
      119,
      22
     ],
     "text": "send otb.link.out",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": []
    }
   },
   {
    "box": {
     "id": "obj-23",
     "maxclass": "newobj",
     "patching_rect": [
      200,
      340,
      133,
      22
     ],
     "text": "receive otb.link.in",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-24",
     "maxclass": "newobj",
     "patching_rect": [
      400,
      440,
      63,
      22
     ],
     "text": "route set",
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
     "id": "obj-25",
     "maxclass": "newobj",
     "patching_rect": [
      400,
      470,
      77,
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
     "id": "obj-26",
     "maxclass": "newobj",
     "patching_rect": [
      520,
      440,
      112,
      22
     ],
     "text": "route set resync",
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
     "id": "obj-27",
     "maxclass": "newobj",
     "patching_rect": [
      520,
      470,
      120,
      22
     ],
     "text": "prepend syncstatus",
     "numinlets": 1,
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
      660,
      470,
      98,
      22
     ],
     "text": "prepend resync",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-29",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      1100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p0",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 SRC A",
       "parameter_longname": "OT T1 SRC A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "maxclass": "newobj",
     "patching_rect": [
      20,
      1122,
      80,
      22
     ],
     "text": "prepend p 0",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-31",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      1100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p1",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 SRC B",
       "parameter_longname": "OT T1 SRC B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "maxclass": "newobj",
     "patching_rect": [
      140,
      1122,
      80,
      22
     ],
     "text": "prepend p 1",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-33",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      1100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p2",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 SRC C",
       "parameter_longname": "OT T1 SRC C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-34",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      1122,
      80,
      22
     ],
     "text": "prepend p 2",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-35",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      1100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p3",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 SRC D",
       "parameter_longname": "OT T1 SRC D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-36",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      1122,
      80,
      22
     ],
     "text": "prepend p 3",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-37",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      1100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p4",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 SRC E",
       "parameter_longname": "OT T1 SRC E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "maxclass": "newobj",
     "patching_rect": [
      500,
      1122,
      80,
      22
     ],
     "text": "prepend p 4",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-39",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      1100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p5",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 SRC F",
       "parameter_longname": "OT T1 SRC F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "maxclass": "newobj",
     "patching_rect": [
      620,
      1122,
      80,
      22
     ],
     "text": "prepend p 5",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-41",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      1100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p6",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 AMP A",
       "parameter_longname": "OT T1 AMP A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "maxclass": "newobj",
     "patching_rect": [
      740,
      1122,
      80,
      22
     ],
     "text": "prepend p 6",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-43",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      1100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p7",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 AMP B",
       "parameter_longname": "OT T1 AMP B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-44",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      1122,
      80,
      22
     ],
     "text": "prepend p 7",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-45",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      1100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p8",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 AMP C",
       "parameter_longname": "OT T1 AMP C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-46",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      1122,
      80,
      22
     ],
     "text": "prepend p 8",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-47",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      1100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p9",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 AMP D",
       "parameter_longname": "OT T1 AMP D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-48",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      1122,
      80,
      22
     ],
     "text": "prepend p 9",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-49",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      1100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p10",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 AMP E",
       "parameter_longname": "OT T1 AMP E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-50",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      1122,
      80,
      22
     ],
     "text": "prepend p 10",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-51",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      1100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p11",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 AMP F",
       "parameter_longname": "OT T1 AMP F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-52",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      1122,
      80,
      22
     ],
     "text": "prepend p 11",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-53",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      1150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p12",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 LFO A",
       "parameter_longname": "OT T1 LFO A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-54",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      1172,
      80,
      22
     ],
     "text": "prepend p 12",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-55",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      1150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p13",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 LFO B",
       "parameter_longname": "OT T1 LFO B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-56",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      1172,
      80,
      22
     ],
     "text": "prepend p 13",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-57",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      1150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p14",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 LFO C",
       "parameter_longname": "OT T1 LFO C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-58",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      1172,
      80,
      22
     ],
     "text": "prepend p 14",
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
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      1150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p15",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 LFO D",
       "parameter_longname": "OT T1 LFO D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-60",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      1172,
      80,
      22
     ],
     "text": "prepend p 15",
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
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      1150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p16",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 LFO E",
       "parameter_longname": "OT T1 LFO E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-62",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      1172,
      80,
      22
     ],
     "text": "prepend p 16",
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
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      1150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p17",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 LFO F",
       "parameter_longname": "OT T1 LFO F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-64",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      1172,
      80,
      22
     ],
     "text": "prepend p 17",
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
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      1150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p18",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 FX1 A",
       "parameter_longname": "OT T1 FX1 A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-66",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      1172,
      80,
      22
     ],
     "text": "prepend p 18",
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
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      1150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p19",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 FX1 B",
       "parameter_longname": "OT T1 FX1 B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-68",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      1172,
      80,
      22
     ],
     "text": "prepend p 19",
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
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      1150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p20",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 FX1 C",
       "parameter_longname": "OT T1 FX1 C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-70",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      1172,
      80,
      22
     ],
     "text": "prepend p 20",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-71",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      1150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p21",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 FX1 D",
       "parameter_longname": "OT T1 FX1 D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-72",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      1172,
      80,
      22
     ],
     "text": "prepend p 21",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-73",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      1150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p22",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 FX1 E",
       "parameter_longname": "OT T1 FX1 E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-74",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      1172,
      80,
      22
     ],
     "text": "prepend p 22",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-75",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      1150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p23",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 FX1 F",
       "parameter_longname": "OT T1 FX1 F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-76",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      1172,
      80,
      22
     ],
     "text": "prepend p 23",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-77",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      1200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p24",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 FX2 A",
       "parameter_longname": "OT T1 FX2 A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-78",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      1222,
      80,
      22
     ],
     "text": "prepend p 24",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-79",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      1200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p25",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 FX2 B",
       "parameter_longname": "OT T1 FX2 B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-80",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      1222,
      80,
      22
     ],
     "text": "prepend p 25",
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
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      1200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p26",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 FX2 C",
       "parameter_longname": "OT T1 FX2 C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-82",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      1222,
      80,
      22
     ],
     "text": "prepend p 26",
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
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      1200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p27",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 FX2 D",
       "parameter_longname": "OT T1 FX2 D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-84",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      1222,
      80,
      22
     ],
     "text": "prepend p 27",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-85",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      1200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p28",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 FX2 E",
       "parameter_longname": "OT T1 FX2 E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-86",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      1222,
      80,
      22
     ],
     "text": "prepend p 28",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-87",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      1200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p29",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 FX2 F",
       "parameter_longname": "OT T1 FX2 F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-88",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      1222,
      80,
      22
     ],
     "text": "prepend p 29",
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
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      1200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p30",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 LEVEL",
       "parameter_longname": "OT T1 LEVEL",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-90",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      1222,
      80,
      22
     ],
     "text": "prepend p 30",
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
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      1200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p31",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 CUE LVL",
       "parameter_longname": "OT T1 CUE LVL",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-92",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      1222,
      80,
      22
     ],
     "text": "prepend p 31",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-93",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      1200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p32",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 MUTE",
       "parameter_longname": "OT T1 MUTE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-94",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      1222,
      80,
      22
     ],
     "text": "prepend p 32",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-95",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      1200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p33",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 SOLO",
       "parameter_longname": "OT T1 SOLO",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-96",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      1222,
      80,
      22
     ],
     "text": "prepend p 33",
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
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      1200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p34",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 CUE",
       "parameter_longname": "OT T1 CUE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-98",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      1222,
      80,
      22
     ],
     "text": "prepend p 34",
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
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      1200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p35",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 PU AB",
       "parameter_longname": "OT T1 PU AB",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-100",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      1222,
      80,
      22
     ],
     "text": "prepend p 35",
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
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      1250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p36",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T1 PU CD",
       "parameter_longname": "OT T1 PU CD",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-102",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      1272,
      80,
      22
     ],
     "text": "prepend p 36",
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
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      1250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p37",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 SRC A",
       "parameter_longname": "OT T2 SRC A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-104",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      1272,
      80,
      22
     ],
     "text": "prepend p 37",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-105",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      1250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p38",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 SRC B",
       "parameter_longname": "OT T2 SRC B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-106",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      1272,
      80,
      22
     ],
     "text": "prepend p 38",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-107",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      1250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p39",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 SRC C",
       "parameter_longname": "OT T2 SRC C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-108",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      1272,
      80,
      22
     ],
     "text": "prepend p 39",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-109",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      1250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p40",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 SRC D",
       "parameter_longname": "OT T2 SRC D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-110",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      1272,
      80,
      22
     ],
     "text": "prepend p 40",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-111",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      1250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p41",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 SRC E",
       "parameter_longname": "OT T2 SRC E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-112",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      1272,
      80,
      22
     ],
     "text": "prepend p 41",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-113",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      1250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p42",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 SRC F",
       "parameter_longname": "OT T2 SRC F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-114",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      1272,
      80,
      22
     ],
     "text": "prepend p 42",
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
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      1250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p43",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 AMP A",
       "parameter_longname": "OT T2 AMP A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-116",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      1272,
      80,
      22
     ],
     "text": "prepend p 43",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-117",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      1250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p44",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 AMP B",
       "parameter_longname": "OT T2 AMP B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-118",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      1272,
      80,
      22
     ],
     "text": "prepend p 44",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-119",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      1250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p45",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 AMP C",
       "parameter_longname": "OT T2 AMP C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-120",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      1272,
      80,
      22
     ],
     "text": "prepend p 45",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-121",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      1250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p46",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 AMP D",
       "parameter_longname": "OT T2 AMP D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-122",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      1272,
      80,
      22
     ],
     "text": "prepend p 46",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-123",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      1250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p47",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 AMP E",
       "parameter_longname": "OT T2 AMP E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-124",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      1272,
      80,
      22
     ],
     "text": "prepend p 47",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-125",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      1300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p48",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 AMP F",
       "parameter_longname": "OT T2 AMP F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-126",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      1322,
      80,
      22
     ],
     "text": "prepend p 48",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-127",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      1300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p49",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 LFO A",
       "parameter_longname": "OT T2 LFO A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-128",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      1322,
      80,
      22
     ],
     "text": "prepend p 49",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-129",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      1300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p50",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 LFO B",
       "parameter_longname": "OT T2 LFO B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-130",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      1322,
      80,
      22
     ],
     "text": "prepend p 50",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-131",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      1300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p51",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 LFO C",
       "parameter_longname": "OT T2 LFO C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-132",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      1322,
      80,
      22
     ],
     "text": "prepend p 51",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-133",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      1300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p52",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 LFO D",
       "parameter_longname": "OT T2 LFO D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-134",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      1322,
      80,
      22
     ],
     "text": "prepend p 52",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-135",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      1300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p53",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 LFO E",
       "parameter_longname": "OT T2 LFO E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-136",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      1322,
      80,
      22
     ],
     "text": "prepend p 53",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-137",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      1300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p54",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 LFO F",
       "parameter_longname": "OT T2 LFO F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-138",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      1322,
      80,
      22
     ],
     "text": "prepend p 54",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-139",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      1300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p55",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 FX1 A",
       "parameter_longname": "OT T2 FX1 A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-140",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      1322,
      80,
      22
     ],
     "text": "prepend p 55",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-141",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      1300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p56",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 FX1 B",
       "parameter_longname": "OT T2 FX1 B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-142",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      1322,
      80,
      22
     ],
     "text": "prepend p 56",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-143",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      1300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p57",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 FX1 C",
       "parameter_longname": "OT T2 FX1 C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-144",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      1322,
      80,
      22
     ],
     "text": "prepend p 57",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-145",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      1300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p58",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 FX1 D",
       "parameter_longname": "OT T2 FX1 D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-146",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      1322,
      80,
      22
     ],
     "text": "prepend p 58",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-147",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      1300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p59",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 FX1 E",
       "parameter_longname": "OT T2 FX1 E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-148",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      1322,
      80,
      22
     ],
     "text": "prepend p 59",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-149",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      1350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p60",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 FX1 F",
       "parameter_longname": "OT T2 FX1 F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-150",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      1372,
      80,
      22
     ],
     "text": "prepend p 60",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-151",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      1350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p61",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 FX2 A",
       "parameter_longname": "OT T2 FX2 A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-152",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      1372,
      80,
      22
     ],
     "text": "prepend p 61",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-153",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      1350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p62",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 FX2 B",
       "parameter_longname": "OT T2 FX2 B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-154",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      1372,
      80,
      22
     ],
     "text": "prepend p 62",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-155",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      1350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p63",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 FX2 C",
       "parameter_longname": "OT T2 FX2 C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-156",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      1372,
      80,
      22
     ],
     "text": "prepend p 63",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-157",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      1350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p64",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 FX2 D",
       "parameter_longname": "OT T2 FX2 D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-158",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      1372,
      80,
      22
     ],
     "text": "prepend p 64",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-159",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      1350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p65",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 FX2 E",
       "parameter_longname": "OT T2 FX2 E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-160",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      1372,
      80,
      22
     ],
     "text": "prepend p 65",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-161",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      1350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p66",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 FX2 F",
       "parameter_longname": "OT T2 FX2 F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-162",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      1372,
      80,
      22
     ],
     "text": "prepend p 66",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-163",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      1350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p67",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 LEVEL",
       "parameter_longname": "OT T2 LEVEL",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-164",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      1372,
      80,
      22
     ],
     "text": "prepend p 67",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-165",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      1350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p68",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 CUE LVL",
       "parameter_longname": "OT T2 CUE LVL",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-166",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      1372,
      80,
      22
     ],
     "text": "prepend p 68",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-167",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      1350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p69",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 MUTE",
       "parameter_longname": "OT T2 MUTE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-168",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      1372,
      80,
      22
     ],
     "text": "prepend p 69",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-169",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      1350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p70",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 SOLO",
       "parameter_longname": "OT T2 SOLO",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-170",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      1372,
      80,
      22
     ],
     "text": "prepend p 70",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-171",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      1350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p71",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 CUE",
       "parameter_longname": "OT T2 CUE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-172",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      1372,
      80,
      22
     ],
     "text": "prepend p 71",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-173",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      1400,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p72",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 PU AB",
       "parameter_longname": "OT T2 PU AB",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-174",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      1422,
      80,
      22
     ],
     "text": "prepend p 72",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-175",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      1400,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p73",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T2 PU CD",
       "parameter_longname": "OT T2 PU CD",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-176",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      1422,
      80,
      22
     ],
     "text": "prepend p 73",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-177",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      1400,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p74",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 SRC A",
       "parameter_longname": "OT T3 SRC A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-178",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      1422,
      80,
      22
     ],
     "text": "prepend p 74",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-179",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      1400,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p75",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 SRC B",
       "parameter_longname": "OT T3 SRC B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-180",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      1422,
      80,
      22
     ],
     "text": "prepend p 75",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-181",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      1400,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p76",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 SRC C",
       "parameter_longname": "OT T3 SRC C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-182",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      1422,
      80,
      22
     ],
     "text": "prepend p 76",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-183",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      1400,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p77",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 SRC D",
       "parameter_longname": "OT T3 SRC D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-184",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      1422,
      80,
      22
     ],
     "text": "prepend p 77",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-185",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      1400,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p78",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 SRC E",
       "parameter_longname": "OT T3 SRC E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-186",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      1422,
      80,
      22
     ],
     "text": "prepend p 78",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-187",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      1400,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p79",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 SRC F",
       "parameter_longname": "OT T3 SRC F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-188",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      1422,
      80,
      22
     ],
     "text": "prepend p 79",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-189",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      1400,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p80",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 AMP A",
       "parameter_longname": "OT T3 AMP A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-190",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      1422,
      80,
      22
     ],
     "text": "prepend p 80",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-191",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      1400,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p81",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 AMP B",
       "parameter_longname": "OT T3 AMP B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-192",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      1422,
      80,
      22
     ],
     "text": "prepend p 81",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-193",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      1400,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p82",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 AMP C",
       "parameter_longname": "OT T3 AMP C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-194",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      1422,
      80,
      22
     ],
     "text": "prepend p 82",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-195",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      1400,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p83",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 AMP D",
       "parameter_longname": "OT T3 AMP D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-196",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      1422,
      80,
      22
     ],
     "text": "prepend p 83",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-197",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      1450,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p84",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 AMP E",
       "parameter_longname": "OT T3 AMP E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-198",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      1472,
      80,
      22
     ],
     "text": "prepend p 84",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-199",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      1450,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p85",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 AMP F",
       "parameter_longname": "OT T3 AMP F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-200",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      1472,
      80,
      22
     ],
     "text": "prepend p 85",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-201",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      1450,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p86",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 LFO A",
       "parameter_longname": "OT T3 LFO A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-202",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      1472,
      80,
      22
     ],
     "text": "prepend p 86",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-203",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      1450,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p87",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 LFO B",
       "parameter_longname": "OT T3 LFO B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-204",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      1472,
      80,
      22
     ],
     "text": "prepend p 87",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-205",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      1450,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p88",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 LFO C",
       "parameter_longname": "OT T3 LFO C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-206",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      1472,
      80,
      22
     ],
     "text": "prepend p 88",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-207",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      1450,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p89",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 LFO D",
       "parameter_longname": "OT T3 LFO D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-208",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      1472,
      80,
      22
     ],
     "text": "prepend p 89",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-209",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      1450,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p90",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 LFO E",
       "parameter_longname": "OT T3 LFO E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-210",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      1472,
      80,
      22
     ],
     "text": "prepend p 90",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-211",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      1450,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p91",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 LFO F",
       "parameter_longname": "OT T3 LFO F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-212",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      1472,
      80,
      22
     ],
     "text": "prepend p 91",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-213",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      1450,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p92",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 FX1 A",
       "parameter_longname": "OT T3 FX1 A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-214",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      1472,
      80,
      22
     ],
     "text": "prepend p 92",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-215",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      1450,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p93",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 FX1 B",
       "parameter_longname": "OT T3 FX1 B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-216",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      1472,
      80,
      22
     ],
     "text": "prepend p 93",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-217",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      1450,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p94",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 FX1 C",
       "parameter_longname": "OT T3 FX1 C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-218",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      1472,
      80,
      22
     ],
     "text": "prepend p 94",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-219",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      1450,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p95",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 FX1 D",
       "parameter_longname": "OT T3 FX1 D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-220",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      1472,
      80,
      22
     ],
     "text": "prepend p 95",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-221",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      1500,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p96",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 FX1 E",
       "parameter_longname": "OT T3 FX1 E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-222",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      1522,
      80,
      22
     ],
     "text": "prepend p 96",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-223",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      1500,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p97",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 FX1 F",
       "parameter_longname": "OT T3 FX1 F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-224",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      1522,
      80,
      22
     ],
     "text": "prepend p 97",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-225",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      1500,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p98",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 FX2 A",
       "parameter_longname": "OT T3 FX2 A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-226",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      1522,
      80,
      22
     ],
     "text": "prepend p 98",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-227",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      1500,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p99",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 FX2 B",
       "parameter_longname": "OT T3 FX2 B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-228",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      1522,
      80,
      22
     ],
     "text": "prepend p 99",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-229",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      1500,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p100",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 FX2 C",
       "parameter_longname": "OT T3 FX2 C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-230",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      1522,
      80,
      22
     ],
     "text": "prepend p 100",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-231",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      1500,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p101",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 FX2 D",
       "parameter_longname": "OT T3 FX2 D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-232",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      1522,
      80,
      22
     ],
     "text": "prepend p 101",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-233",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      1500,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p102",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 FX2 E",
       "parameter_longname": "OT T3 FX2 E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-234",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      1522,
      80,
      22
     ],
     "text": "prepend p 102",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-235",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      1500,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p103",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 FX2 F",
       "parameter_longname": "OT T3 FX2 F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-236",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      1522,
      80,
      22
     ],
     "text": "prepend p 103",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-237",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      1500,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p104",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 LEVEL",
       "parameter_longname": "OT T3 LEVEL",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-238",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      1522,
      80,
      22
     ],
     "text": "prepend p 104",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-239",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      1500,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p105",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 CUE LVL",
       "parameter_longname": "OT T3 CUE LVL",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-240",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      1522,
      80,
      22
     ],
     "text": "prepend p 105",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-241",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      1500,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p106",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 MUTE",
       "parameter_longname": "OT T3 MUTE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-242",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      1522,
      80,
      22
     ],
     "text": "prepend p 106",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-243",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      1500,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p107",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 SOLO",
       "parameter_longname": "OT T3 SOLO",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-244",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      1522,
      80,
      22
     ],
     "text": "prepend p 107",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-245",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      1550,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p108",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 CUE",
       "parameter_longname": "OT T3 CUE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-246",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      1572,
      80,
      22
     ],
     "text": "prepend p 108",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-247",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      1550,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p109",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 PU AB",
       "parameter_longname": "OT T3 PU AB",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-248",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      1572,
      80,
      22
     ],
     "text": "prepend p 109",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-249",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      1550,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p110",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T3 PU CD",
       "parameter_longname": "OT T3 PU CD",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-250",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      1572,
      80,
      22
     ],
     "text": "prepend p 110",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-251",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      1550,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p111",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 SRC A",
       "parameter_longname": "OT T4 SRC A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-252",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      1572,
      80,
      22
     ],
     "text": "prepend p 111",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-253",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      1550,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p112",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 SRC B",
       "parameter_longname": "OT T4 SRC B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-254",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      1572,
      80,
      22
     ],
     "text": "prepend p 112",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-255",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      1550,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p113",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 SRC C",
       "parameter_longname": "OT T4 SRC C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-256",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      1572,
      80,
      22
     ],
     "text": "prepend p 113",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-257",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      1550,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p114",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 SRC D",
       "parameter_longname": "OT T4 SRC D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-258",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      1572,
      80,
      22
     ],
     "text": "prepend p 114",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-259",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      1550,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p115",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 SRC E",
       "parameter_longname": "OT T4 SRC E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-260",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      1572,
      80,
      22
     ],
     "text": "prepend p 115",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-261",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      1550,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p116",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 SRC F",
       "parameter_longname": "OT T4 SRC F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-262",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      1572,
      80,
      22
     ],
     "text": "prepend p 116",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-263",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      1550,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p117",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 AMP A",
       "parameter_longname": "OT T4 AMP A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-264",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      1572,
      80,
      22
     ],
     "text": "prepend p 117",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-265",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      1550,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p118",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 AMP B",
       "parameter_longname": "OT T4 AMP B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-266",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      1572,
      80,
      22
     ],
     "text": "prepend p 118",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-267",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      1550,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p119",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 AMP C",
       "parameter_longname": "OT T4 AMP C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-268",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      1572,
      80,
      22
     ],
     "text": "prepend p 119",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-269",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      1600,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p120",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 AMP D",
       "parameter_longname": "OT T4 AMP D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-270",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      1622,
      80,
      22
     ],
     "text": "prepend p 120",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-271",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      1600,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p121",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 AMP E",
       "parameter_longname": "OT T4 AMP E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-272",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      1622,
      80,
      22
     ],
     "text": "prepend p 121",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-273",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      1600,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p122",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 AMP F",
       "parameter_longname": "OT T4 AMP F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-274",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      1622,
      80,
      22
     ],
     "text": "prepend p 122",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-275",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      1600,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p123",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 LFO A",
       "parameter_longname": "OT T4 LFO A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-276",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      1622,
      80,
      22
     ],
     "text": "prepend p 123",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-277",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      1600,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p124",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 LFO B",
       "parameter_longname": "OT T4 LFO B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-278",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      1622,
      80,
      22
     ],
     "text": "prepend p 124",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-279",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      1600,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p125",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 LFO C",
       "parameter_longname": "OT T4 LFO C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-280",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      1622,
      80,
      22
     ],
     "text": "prepend p 125",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-281",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      1600,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p126",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 LFO D",
       "parameter_longname": "OT T4 LFO D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-282",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      1622,
      80,
      22
     ],
     "text": "prepend p 126",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-283",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      1600,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p127",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 LFO E",
       "parameter_longname": "OT T4 LFO E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-284",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      1622,
      80,
      22
     ],
     "text": "prepend p 127",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-285",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      1600,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p128",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 LFO F",
       "parameter_longname": "OT T4 LFO F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-286",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      1622,
      80,
      22
     ],
     "text": "prepend p 128",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-287",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      1600,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p129",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 FX1 A",
       "parameter_longname": "OT T4 FX1 A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-288",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      1622,
      80,
      22
     ],
     "text": "prepend p 129",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-289",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      1600,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p130",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 FX1 B",
       "parameter_longname": "OT T4 FX1 B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-290",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      1622,
      80,
      22
     ],
     "text": "prepend p 130",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-291",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      1600,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p131",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 FX1 C",
       "parameter_longname": "OT T4 FX1 C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-292",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      1622,
      80,
      22
     ],
     "text": "prepend p 131",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-293",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      1650,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p132",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 FX1 D",
       "parameter_longname": "OT T4 FX1 D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-294",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      1672,
      80,
      22
     ],
     "text": "prepend p 132",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-295",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      1650,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p133",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 FX1 E",
       "parameter_longname": "OT T4 FX1 E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-296",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      1672,
      80,
      22
     ],
     "text": "prepend p 133",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-297",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      1650,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p134",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 FX1 F",
       "parameter_longname": "OT T4 FX1 F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-298",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      1672,
      80,
      22
     ],
     "text": "prepend p 134",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-299",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      1650,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p135",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 FX2 A",
       "parameter_longname": "OT T4 FX2 A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-300",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      1672,
      80,
      22
     ],
     "text": "prepend p 135",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-301",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      1650,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p136",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 FX2 B",
       "parameter_longname": "OT T4 FX2 B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-302",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      1672,
      80,
      22
     ],
     "text": "prepend p 136",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-303",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      1650,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p137",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 FX2 C",
       "parameter_longname": "OT T4 FX2 C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-304",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      1672,
      80,
      22
     ],
     "text": "prepend p 137",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-305",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      1650,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p138",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 FX2 D",
       "parameter_longname": "OT T4 FX2 D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-306",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      1672,
      80,
      22
     ],
     "text": "prepend p 138",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-307",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      1650,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p139",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 FX2 E",
       "parameter_longname": "OT T4 FX2 E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-308",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      1672,
      80,
      22
     ],
     "text": "prepend p 139",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-309",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      1650,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p140",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 FX2 F",
       "parameter_longname": "OT T4 FX2 F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-310",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      1672,
      80,
      22
     ],
     "text": "prepend p 140",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-311",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      1650,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p141",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 LEVEL",
       "parameter_longname": "OT T4 LEVEL",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-312",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      1672,
      80,
      22
     ],
     "text": "prepend p 141",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-313",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      1650,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p142",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 CUE LVL",
       "parameter_longname": "OT T4 CUE LVL",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-314",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      1672,
      80,
      22
     ],
     "text": "prepend p 142",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-315",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      1650,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p143",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 MUTE",
       "parameter_longname": "OT T4 MUTE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-316",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      1672,
      80,
      22
     ],
     "text": "prepend p 143",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-317",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      1700,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p144",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 SOLO",
       "parameter_longname": "OT T4 SOLO",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-318",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      1722,
      80,
      22
     ],
     "text": "prepend p 144",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-319",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      1700,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p145",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 CUE",
       "parameter_longname": "OT T4 CUE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-320",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      1722,
      80,
      22
     ],
     "text": "prepend p 145",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-321",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      1700,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p146",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 PU AB",
       "parameter_longname": "OT T4 PU AB",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-322",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      1722,
      80,
      22
     ],
     "text": "prepend p 146",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-323",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      1700,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p147",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T4 PU CD",
       "parameter_longname": "OT T4 PU CD",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-324",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      1722,
      80,
      22
     ],
     "text": "prepend p 147",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-325",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      1700,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p148",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 SRC A",
       "parameter_longname": "OT T5 SRC A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-326",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      1722,
      80,
      22
     ],
     "text": "prepend p 148",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-327",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      1700,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p149",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 SRC B",
       "parameter_longname": "OT T5 SRC B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-328",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      1722,
      80,
      22
     ],
     "text": "prepend p 149",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-329",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      1700,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p150",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 SRC C",
       "parameter_longname": "OT T5 SRC C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-330",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      1722,
      80,
      22
     ],
     "text": "prepend p 150",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-331",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      1700,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p151",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 SRC D",
       "parameter_longname": "OT T5 SRC D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-332",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      1722,
      80,
      22
     ],
     "text": "prepend p 151",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-333",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      1700,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p152",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 SRC E",
       "parameter_longname": "OT T5 SRC E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-334",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      1722,
      80,
      22
     ],
     "text": "prepend p 152",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-335",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      1700,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p153",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 SRC F",
       "parameter_longname": "OT T5 SRC F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-336",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      1722,
      80,
      22
     ],
     "text": "prepend p 153",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-337",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      1700,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p154",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 AMP A",
       "parameter_longname": "OT T5 AMP A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-338",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      1722,
      80,
      22
     ],
     "text": "prepend p 154",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-339",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      1700,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p155",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 AMP B",
       "parameter_longname": "OT T5 AMP B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-340",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      1722,
      80,
      22
     ],
     "text": "prepend p 155",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-341",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      1750,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p156",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 AMP C",
       "parameter_longname": "OT T5 AMP C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-342",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      1772,
      80,
      22
     ],
     "text": "prepend p 156",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-343",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      1750,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p157",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 AMP D",
       "parameter_longname": "OT T5 AMP D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-344",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      1772,
      80,
      22
     ],
     "text": "prepend p 157",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-345",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      1750,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p158",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 AMP E",
       "parameter_longname": "OT T5 AMP E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-346",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      1772,
      80,
      22
     ],
     "text": "prepend p 158",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-347",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      1750,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p159",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 AMP F",
       "parameter_longname": "OT T5 AMP F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-348",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      1772,
      80,
      22
     ],
     "text": "prepend p 159",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-349",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      1750,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p160",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 LFO A",
       "parameter_longname": "OT T5 LFO A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-350",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      1772,
      80,
      22
     ],
     "text": "prepend p 160",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-351",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      1750,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p161",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 LFO B",
       "parameter_longname": "OT T5 LFO B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-352",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      1772,
      80,
      22
     ],
     "text": "prepend p 161",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-353",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      1750,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p162",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 LFO C",
       "parameter_longname": "OT T5 LFO C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-354",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      1772,
      80,
      22
     ],
     "text": "prepend p 162",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-355",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      1750,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p163",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 LFO D",
       "parameter_longname": "OT T5 LFO D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-356",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      1772,
      80,
      22
     ],
     "text": "prepend p 163",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-357",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      1750,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p164",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 LFO E",
       "parameter_longname": "OT T5 LFO E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-358",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      1772,
      80,
      22
     ],
     "text": "prepend p 164",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-359",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      1750,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p165",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 LFO F",
       "parameter_longname": "OT T5 LFO F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-360",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      1772,
      80,
      22
     ],
     "text": "prepend p 165",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-361",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      1750,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p166",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 FX1 A",
       "parameter_longname": "OT T5 FX1 A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-362",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      1772,
      80,
      22
     ],
     "text": "prepend p 166",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-363",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      1750,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p167",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 FX1 B",
       "parameter_longname": "OT T5 FX1 B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-364",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      1772,
      80,
      22
     ],
     "text": "prepend p 167",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-365",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      1800,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p168",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 FX1 C",
       "parameter_longname": "OT T5 FX1 C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-366",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      1822,
      80,
      22
     ],
     "text": "prepend p 168",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-367",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      1800,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p169",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 FX1 D",
       "parameter_longname": "OT T5 FX1 D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-368",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      1822,
      80,
      22
     ],
     "text": "prepend p 169",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-369",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      1800,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p170",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 FX1 E",
       "parameter_longname": "OT T5 FX1 E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-370",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      1822,
      80,
      22
     ],
     "text": "prepend p 170",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-371",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      1800,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p171",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 FX1 F",
       "parameter_longname": "OT T5 FX1 F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-372",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      1822,
      80,
      22
     ],
     "text": "prepend p 171",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-373",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      1800,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p172",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 FX2 A",
       "parameter_longname": "OT T5 FX2 A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-374",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      1822,
      80,
      22
     ],
     "text": "prepend p 172",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-375",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      1800,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p173",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 FX2 B",
       "parameter_longname": "OT T5 FX2 B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-376",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      1822,
      80,
      22
     ],
     "text": "prepend p 173",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-377",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      1800,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p174",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 FX2 C",
       "parameter_longname": "OT T5 FX2 C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-378",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      1822,
      80,
      22
     ],
     "text": "prepend p 174",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-379",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      1800,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p175",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 FX2 D",
       "parameter_longname": "OT T5 FX2 D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-380",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      1822,
      80,
      22
     ],
     "text": "prepend p 175",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-381",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      1800,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p176",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 FX2 E",
       "parameter_longname": "OT T5 FX2 E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-382",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      1822,
      80,
      22
     ],
     "text": "prepend p 176",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-383",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      1800,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p177",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 FX2 F",
       "parameter_longname": "OT T5 FX2 F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-384",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      1822,
      80,
      22
     ],
     "text": "prepend p 177",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-385",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      1800,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p178",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 LEVEL",
       "parameter_longname": "OT T5 LEVEL",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-386",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      1822,
      80,
      22
     ],
     "text": "prepend p 178",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-387",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      1800,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p179",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 CUE LVL",
       "parameter_longname": "OT T5 CUE LVL",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-388",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      1822,
      80,
      22
     ],
     "text": "prepend p 179",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-389",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      1850,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p180",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 MUTE",
       "parameter_longname": "OT T5 MUTE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-390",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      1872,
      80,
      22
     ],
     "text": "prepend p 180",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-391",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      1850,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p181",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 SOLO",
       "parameter_longname": "OT T5 SOLO",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-392",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      1872,
      80,
      22
     ],
     "text": "prepend p 181",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-393",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      1850,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p182",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 CUE",
       "parameter_longname": "OT T5 CUE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-394",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      1872,
      80,
      22
     ],
     "text": "prepend p 182",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-395",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      1850,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p183",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 PU AB",
       "parameter_longname": "OT T5 PU AB",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-396",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      1872,
      80,
      22
     ],
     "text": "prepend p 183",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-397",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      1850,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p184",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T5 PU CD",
       "parameter_longname": "OT T5 PU CD",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-398",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      1872,
      80,
      22
     ],
     "text": "prepend p 184",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-399",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      1850,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p185",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 SRC A",
       "parameter_longname": "OT T6 SRC A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-400",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      1872,
      80,
      22
     ],
     "text": "prepend p 185",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-401",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      1850,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p186",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 SRC B",
       "parameter_longname": "OT T6 SRC B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-402",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      1872,
      80,
      22
     ],
     "text": "prepend p 186",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-403",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      1850,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p187",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 SRC C",
       "parameter_longname": "OT T6 SRC C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-404",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      1872,
      80,
      22
     ],
     "text": "prepend p 187",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-405",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      1850,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p188",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 SRC D",
       "parameter_longname": "OT T6 SRC D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-406",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      1872,
      80,
      22
     ],
     "text": "prepend p 188",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-407",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      1850,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p189",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 SRC E",
       "parameter_longname": "OT T6 SRC E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-408",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      1872,
      80,
      22
     ],
     "text": "prepend p 189",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-409",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      1850,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p190",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 SRC F",
       "parameter_longname": "OT T6 SRC F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-410",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      1872,
      80,
      22
     ],
     "text": "prepend p 190",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-411",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      1850,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p191",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 AMP A",
       "parameter_longname": "OT T6 AMP A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-412",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      1872,
      80,
      22
     ],
     "text": "prepend p 191",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-413",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      1900,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p192",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 AMP B",
       "parameter_longname": "OT T6 AMP B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-414",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      1922,
      80,
      22
     ],
     "text": "prepend p 192",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-415",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      1900,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p193",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 AMP C",
       "parameter_longname": "OT T6 AMP C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-416",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      1922,
      80,
      22
     ],
     "text": "prepend p 193",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-417",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      1900,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p194",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 AMP D",
       "parameter_longname": "OT T6 AMP D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-418",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      1922,
      80,
      22
     ],
     "text": "prepend p 194",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-419",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      1900,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p195",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 AMP E",
       "parameter_longname": "OT T6 AMP E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-420",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      1922,
      80,
      22
     ],
     "text": "prepend p 195",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-421",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      1900,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p196",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 AMP F",
       "parameter_longname": "OT T6 AMP F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-422",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      1922,
      80,
      22
     ],
     "text": "prepend p 196",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-423",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      1900,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p197",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 LFO A",
       "parameter_longname": "OT T6 LFO A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-424",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      1922,
      80,
      22
     ],
     "text": "prepend p 197",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-425",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      1900,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p198",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 LFO B",
       "parameter_longname": "OT T6 LFO B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-426",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      1922,
      80,
      22
     ],
     "text": "prepend p 198",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-427",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      1900,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p199",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 LFO C",
       "parameter_longname": "OT T6 LFO C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-428",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      1922,
      80,
      22
     ],
     "text": "prepend p 199",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-429",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      1900,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p200",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 LFO D",
       "parameter_longname": "OT T6 LFO D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-430",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      1922,
      80,
      22
     ],
     "text": "prepend p 200",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-431",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      1900,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p201",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 LFO E",
       "parameter_longname": "OT T6 LFO E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-432",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      1922,
      80,
      22
     ],
     "text": "prepend p 201",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-433",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      1900,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p202",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 LFO F",
       "parameter_longname": "OT T6 LFO F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-434",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      1922,
      80,
      22
     ],
     "text": "prepend p 202",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-435",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      1900,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p203",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 FX1 A",
       "parameter_longname": "OT T6 FX1 A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-436",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      1922,
      80,
      22
     ],
     "text": "prepend p 203",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-437",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      1950,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p204",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 FX1 B",
       "parameter_longname": "OT T6 FX1 B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-438",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      1972,
      80,
      22
     ],
     "text": "prepend p 204",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-439",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      1950,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p205",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 FX1 C",
       "parameter_longname": "OT T6 FX1 C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-440",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      1972,
      80,
      22
     ],
     "text": "prepend p 205",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-441",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      1950,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p206",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 FX1 D",
       "parameter_longname": "OT T6 FX1 D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-442",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      1972,
      80,
      22
     ],
     "text": "prepend p 206",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-443",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      1950,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p207",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 FX1 E",
       "parameter_longname": "OT T6 FX1 E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-444",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      1972,
      80,
      22
     ],
     "text": "prepend p 207",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-445",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      1950,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p208",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 FX1 F",
       "parameter_longname": "OT T6 FX1 F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-446",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      1972,
      80,
      22
     ],
     "text": "prepend p 208",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-447",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      1950,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p209",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 FX2 A",
       "parameter_longname": "OT T6 FX2 A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-448",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      1972,
      80,
      22
     ],
     "text": "prepend p 209",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-449",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      1950,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p210",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 FX2 B",
       "parameter_longname": "OT T6 FX2 B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-450",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      1972,
      80,
      22
     ],
     "text": "prepend p 210",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-451",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      1950,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p211",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 FX2 C",
       "parameter_longname": "OT T6 FX2 C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-452",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      1972,
      80,
      22
     ],
     "text": "prepend p 211",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-453",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      1950,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p212",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 FX2 D",
       "parameter_longname": "OT T6 FX2 D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-454",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      1972,
      80,
      22
     ],
     "text": "prepend p 212",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-455",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      1950,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p213",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 FX2 E",
       "parameter_longname": "OT T6 FX2 E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-456",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      1972,
      80,
      22
     ],
     "text": "prepend p 213",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-457",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      1950,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p214",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 FX2 F",
       "parameter_longname": "OT T6 FX2 F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-458",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      1972,
      80,
      22
     ],
     "text": "prepend p 214",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-459",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      1950,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p215",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 LEVEL",
       "parameter_longname": "OT T6 LEVEL",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-460",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      1972,
      80,
      22
     ],
     "text": "prepend p 215",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-461",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      2000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p216",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 CUE LVL",
       "parameter_longname": "OT T6 CUE LVL",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-462",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      2022,
      80,
      22
     ],
     "text": "prepend p 216",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-463",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      2000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p217",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 MUTE",
       "parameter_longname": "OT T6 MUTE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-464",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      2022,
      80,
      22
     ],
     "text": "prepend p 217",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-465",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      2000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p218",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 SOLO",
       "parameter_longname": "OT T6 SOLO",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-466",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      2022,
      80,
      22
     ],
     "text": "prepend p 218",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-467",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      2000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p219",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 CUE",
       "parameter_longname": "OT T6 CUE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-468",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      2022,
      80,
      22
     ],
     "text": "prepend p 219",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-469",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      2000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p220",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 PU AB",
       "parameter_longname": "OT T6 PU AB",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-470",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      2022,
      80,
      22
     ],
     "text": "prepend p 220",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-471",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      2000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p221",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T6 PU CD",
       "parameter_longname": "OT T6 PU CD",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-472",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      2022,
      80,
      22
     ],
     "text": "prepend p 221",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-473",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      2000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p222",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 SRC A",
       "parameter_longname": "OT T7 SRC A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-474",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      2022,
      80,
      22
     ],
     "text": "prepend p 222",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-475",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      2000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p223",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 SRC B",
       "parameter_longname": "OT T7 SRC B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-476",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      2022,
      80,
      22
     ],
     "text": "prepend p 223",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-477",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      2000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p224",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 SRC C",
       "parameter_longname": "OT T7 SRC C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-478",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      2022,
      80,
      22
     ],
     "text": "prepend p 224",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-479",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      2000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p225",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 SRC D",
       "parameter_longname": "OT T7 SRC D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-480",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      2022,
      80,
      22
     ],
     "text": "prepend p 225",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-481",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      2000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p226",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 SRC E",
       "parameter_longname": "OT T7 SRC E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-482",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      2022,
      80,
      22
     ],
     "text": "prepend p 226",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-483",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      2000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p227",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 SRC F",
       "parameter_longname": "OT T7 SRC F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-484",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      2022,
      80,
      22
     ],
     "text": "prepend p 227",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-485",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      2050,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p228",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 AMP A",
       "parameter_longname": "OT T7 AMP A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-486",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      2072,
      80,
      22
     ],
     "text": "prepend p 228",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-487",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      2050,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p229",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 AMP B",
       "parameter_longname": "OT T7 AMP B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-488",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      2072,
      80,
      22
     ],
     "text": "prepend p 229",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-489",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      2050,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p230",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 AMP C",
       "parameter_longname": "OT T7 AMP C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-490",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      2072,
      80,
      22
     ],
     "text": "prepend p 230",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-491",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      2050,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p231",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 AMP D",
       "parameter_longname": "OT T7 AMP D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-492",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      2072,
      80,
      22
     ],
     "text": "prepend p 231",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-493",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      2050,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p232",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 AMP E",
       "parameter_longname": "OT T7 AMP E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-494",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      2072,
      80,
      22
     ],
     "text": "prepend p 232",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-495",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      2050,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p233",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 AMP F",
       "parameter_longname": "OT T7 AMP F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-496",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      2072,
      80,
      22
     ],
     "text": "prepend p 233",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-497",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      2050,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p234",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 LFO A",
       "parameter_longname": "OT T7 LFO A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-498",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      2072,
      80,
      22
     ],
     "text": "prepend p 234",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-499",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      2050,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p235",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 LFO B",
       "parameter_longname": "OT T7 LFO B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-500",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      2072,
      80,
      22
     ],
     "text": "prepend p 235",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-501",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      2050,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p236",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 LFO C",
       "parameter_longname": "OT T7 LFO C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-502",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      2072,
      80,
      22
     ],
     "text": "prepend p 236",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-503",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      2050,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p237",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 LFO D",
       "parameter_longname": "OT T7 LFO D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-504",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      2072,
      80,
      22
     ],
     "text": "prepend p 237",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-505",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      2050,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p238",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 LFO E",
       "parameter_longname": "OT T7 LFO E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-506",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      2072,
      80,
      22
     ],
     "text": "prepend p 238",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-507",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      2050,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p239",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 LFO F",
       "parameter_longname": "OT T7 LFO F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-508",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      2072,
      80,
      22
     ],
     "text": "prepend p 239",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-509",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      2100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p240",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 FX1 A",
       "parameter_longname": "OT T7 FX1 A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-510",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      2122,
      80,
      22
     ],
     "text": "prepend p 240",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-511",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      2100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p241",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 FX1 B",
       "parameter_longname": "OT T7 FX1 B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-512",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      2122,
      80,
      22
     ],
     "text": "prepend p 241",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-513",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      2100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p242",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 FX1 C",
       "parameter_longname": "OT T7 FX1 C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-514",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      2122,
      80,
      22
     ],
     "text": "prepend p 242",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-515",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      2100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p243",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 FX1 D",
       "parameter_longname": "OT T7 FX1 D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-516",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      2122,
      80,
      22
     ],
     "text": "prepend p 243",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-517",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      2100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p244",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 FX1 E",
       "parameter_longname": "OT T7 FX1 E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-518",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      2122,
      80,
      22
     ],
     "text": "prepend p 244",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-519",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      2100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p245",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 FX1 F",
       "parameter_longname": "OT T7 FX1 F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-520",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      2122,
      80,
      22
     ],
     "text": "prepend p 245",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-521",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      2100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p246",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 FX2 A",
       "parameter_longname": "OT T7 FX2 A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-522",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      2122,
      80,
      22
     ],
     "text": "prepend p 246",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-523",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      2100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p247",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 FX2 B",
       "parameter_longname": "OT T7 FX2 B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-524",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      2122,
      80,
      22
     ],
     "text": "prepend p 247",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-525",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      2100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p248",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 FX2 C",
       "parameter_longname": "OT T7 FX2 C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-526",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      2122,
      80,
      22
     ],
     "text": "prepend p 248",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-527",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      2100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p249",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 FX2 D",
       "parameter_longname": "OT T7 FX2 D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-528",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      2122,
      80,
      22
     ],
     "text": "prepend p 249",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-529",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      2100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p250",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 FX2 E",
       "parameter_longname": "OT T7 FX2 E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-530",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      2122,
      80,
      22
     ],
     "text": "prepend p 250",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-531",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      2100,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p251",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 FX2 F",
       "parameter_longname": "OT T7 FX2 F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-532",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      2122,
      80,
      22
     ],
     "text": "prepend p 251",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-533",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      2150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p252",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 LEVEL",
       "parameter_longname": "OT T7 LEVEL",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-534",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      2172,
      80,
      22
     ],
     "text": "prepend p 252",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-535",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      2150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p253",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 CUE LVL",
       "parameter_longname": "OT T7 CUE LVL",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-536",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      2172,
      80,
      22
     ],
     "text": "prepend p 253",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-537",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      2150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p254",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 MUTE",
       "parameter_longname": "OT T7 MUTE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-538",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      2172,
      80,
      22
     ],
     "text": "prepend p 254",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-539",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      2150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p255",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 SOLO",
       "parameter_longname": "OT T7 SOLO",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-540",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      2172,
      80,
      22
     ],
     "text": "prepend p 255",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-541",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      2150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p256",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 CUE",
       "parameter_longname": "OT T7 CUE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-542",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      2172,
      80,
      22
     ],
     "text": "prepend p 256",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-543",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      2150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p257",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 PU AB",
       "parameter_longname": "OT T7 PU AB",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-544",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      2172,
      80,
      22
     ],
     "text": "prepend p 257",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-545",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      2150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p258",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T7 PU CD",
       "parameter_longname": "OT T7 PU CD",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-546",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      2172,
      80,
      22
     ],
     "text": "prepend p 258",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-547",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      2150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p259",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 SRC A",
       "parameter_longname": "OT T8 SRC A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-548",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      2172,
      80,
      22
     ],
     "text": "prepend p 259",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-549",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      2150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p260",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 SRC B",
       "parameter_longname": "OT T8 SRC B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-550",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      2172,
      80,
      22
     ],
     "text": "prepend p 260",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-551",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      2150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p261",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 SRC C",
       "parameter_longname": "OT T8 SRC C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-552",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      2172,
      80,
      22
     ],
     "text": "prepend p 261",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-553",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      2150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p262",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 SRC D",
       "parameter_longname": "OT T8 SRC D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-554",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      2172,
      80,
      22
     ],
     "text": "prepend p 262",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-555",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      2150,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p263",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 SRC E",
       "parameter_longname": "OT T8 SRC E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-556",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      2172,
      80,
      22
     ],
     "text": "prepend p 263",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-557",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      2200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p264",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 SRC F",
       "parameter_longname": "OT T8 SRC F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-558",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      2222,
      80,
      22
     ],
     "text": "prepend p 264",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-559",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      2200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p265",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 AMP A",
       "parameter_longname": "OT T8 AMP A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-560",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      2222,
      80,
      22
     ],
     "text": "prepend p 265",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-561",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      2200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p266",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 AMP B",
       "parameter_longname": "OT T8 AMP B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-562",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      2222,
      80,
      22
     ],
     "text": "prepend p 266",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-563",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      2200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p267",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 AMP C",
       "parameter_longname": "OT T8 AMP C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-564",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      2222,
      80,
      22
     ],
     "text": "prepend p 267",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-565",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      2200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p268",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 AMP D",
       "parameter_longname": "OT T8 AMP D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-566",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      2222,
      80,
      22
     ],
     "text": "prepend p 268",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-567",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      2200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p269",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 AMP E",
       "parameter_longname": "OT T8 AMP E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-568",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      2222,
      80,
      22
     ],
     "text": "prepend p 269",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-569",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      2200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p270",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 AMP F",
       "parameter_longname": "OT T8 AMP F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-570",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      2222,
      80,
      22
     ],
     "text": "prepend p 270",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-571",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      2200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p271",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 LFO A",
       "parameter_longname": "OT T8 LFO A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-572",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      2222,
      80,
      22
     ],
     "text": "prepend p 271",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-573",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      2200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p272",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 LFO B",
       "parameter_longname": "OT T8 LFO B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-574",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      2222,
      80,
      22
     ],
     "text": "prepend p 272",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-575",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      2200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p273",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 LFO C",
       "parameter_longname": "OT T8 LFO C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-576",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      2222,
      80,
      22
     ],
     "text": "prepend p 273",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-577",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      2200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p274",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 LFO D",
       "parameter_longname": "OT T8 LFO D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-578",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      2222,
      80,
      22
     ],
     "text": "prepend p 274",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-579",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      2200,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p275",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 LFO E",
       "parameter_longname": "OT T8 LFO E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-580",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      2222,
      80,
      22
     ],
     "text": "prepend p 275",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-581",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      2250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p276",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 LFO F",
       "parameter_longname": "OT T8 LFO F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-582",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      2272,
      80,
      22
     ],
     "text": "prepend p 276",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-583",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      2250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p277",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 FX1 A",
       "parameter_longname": "OT T8 FX1 A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-584",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      2272,
      80,
      22
     ],
     "text": "prepend p 277",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-585",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      2250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p278",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 FX1 B",
       "parameter_longname": "OT T8 FX1 B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-586",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      2272,
      80,
      22
     ],
     "text": "prepend p 278",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-587",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      2250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p279",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 FX1 C",
       "parameter_longname": "OT T8 FX1 C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-588",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      2272,
      80,
      22
     ],
     "text": "prepend p 279",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-589",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      2250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p280",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 FX1 D",
       "parameter_longname": "OT T8 FX1 D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-590",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      2272,
      80,
      22
     ],
     "text": "prepend p 280",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-591",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      2250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p281",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 FX1 E",
       "parameter_longname": "OT T8 FX1 E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-592",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      2272,
      80,
      22
     ],
     "text": "prepend p 281",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-593",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      2250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p282",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 FX1 F",
       "parameter_longname": "OT T8 FX1 F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-594",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      2272,
      80,
      22
     ],
     "text": "prepend p 282",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-595",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      2250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p283",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 FX2 A",
       "parameter_longname": "OT T8 FX2 A",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-596",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      2272,
      80,
      22
     ],
     "text": "prepend p 283",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-597",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      2250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p284",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 FX2 B",
       "parameter_longname": "OT T8 FX2 B",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-598",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      2272,
      80,
      22
     ],
     "text": "prepend p 284",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-599",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      2250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p285",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 FX2 C",
       "parameter_longname": "OT T8 FX2 C",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-600",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      2272,
      80,
      22
     ],
     "text": "prepend p 285",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-601",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      2250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p286",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 FX2 D",
       "parameter_longname": "OT T8 FX2 D",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-602",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      2272,
      80,
      22
     ],
     "text": "prepend p 286",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-603",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      2250,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p287",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 FX2 E",
       "parameter_longname": "OT T8 FX2 E",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-604",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      2272,
      80,
      22
     ],
     "text": "prepend p 287",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-605",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      2300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p288",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 FX2 F",
       "parameter_longname": "OT T8 FX2 F",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-606",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      2322,
      80,
      22
     ],
     "text": "prepend p 288",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-607",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      2300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p289",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 LEVEL",
       "parameter_longname": "OT T8 LEVEL",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-608",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      2322,
      80,
      22
     ],
     "text": "prepend p 289",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-609",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      2300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p290",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 CUE LVL",
       "parameter_longname": "OT T8 CUE LVL",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-610",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      2322,
      80,
      22
     ],
     "text": "prepend p 290",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-611",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      2300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p291",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 MUTE",
       "parameter_longname": "OT T8 MUTE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-612",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      2322,
      80,
      22
     ],
     "text": "prepend p 291",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-613",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      2300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p292",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 SOLO",
       "parameter_longname": "OT T8 SOLO",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-614",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      2322,
      80,
      22
     ],
     "text": "prepend p 292",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-615",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      2300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p293",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 CUE",
       "parameter_longname": "OT T8 CUE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-616",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      2322,
      80,
      22
     ],
     "text": "prepend p 293",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-617",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      2300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p294",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 PU AB",
       "parameter_longname": "OT T8 PU AB",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-618",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      2322,
      80,
      22
     ],
     "text": "prepend p 294",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-619",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      2300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p295",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "T8 PU CD",
       "parameter_longname": "OT T8 PU CD",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-620",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      2322,
      80,
      22
     ],
     "text": "prepend p 295",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-621",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      2300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p296",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "XFADE",
       "parameter_longname": "OT XFADE",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_mmin": 0,
       "parameter_mmax": 127,
       "parameter_unitstyle": 0,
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
     "id": "obj-622",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      2322,
      80,
      22
     ],
     "text": "prepend p 296",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-623",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      2300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p297",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "SCENE A",
       "parameter_longname": "OT SCENE A",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-624",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      2322,
      80,
      22
     ],
     "text": "prepend p 297",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-625",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      2300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p298",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "SCENE B",
       "parameter_longname": "OT SCENE B",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-626",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      2322,
      80,
      22
     ],
     "text": "prepend p 298",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-627",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      2300,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p299",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "MIDI 1 MUTE",
       "parameter_longname": "OT MIDI 1 MUTE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-628",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      2322,
      80,
      22
     ],
     "text": "prepend p 299",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-629",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      2350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p300",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "MIDI 2 MUTE",
       "parameter_longname": "OT MIDI 2 MUTE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-630",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      2372,
      80,
      22
     ],
     "text": "prepend p 300",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-631",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      2350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p301",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "MIDI 3 MUTE",
       "parameter_longname": "OT MIDI 3 MUTE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-632",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      2372,
      80,
      22
     ],
     "text": "prepend p 301",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-633",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      2350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p302",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "MIDI 4 MUTE",
       "parameter_longname": "OT MIDI 4 MUTE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-634",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      2372,
      80,
      22
     ],
     "text": "prepend p 302",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-635",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      2350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p303",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "MIDI 5 MUTE",
       "parameter_longname": "OT MIDI 5 MUTE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-636",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      2372,
      80,
      22
     ],
     "text": "prepend p 303",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-637",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      2350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p304",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "MIDI 6 MUTE",
       "parameter_longname": "OT MIDI 6 MUTE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-638",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      2372,
      80,
      22
     ],
     "text": "prepend p 304",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-639",
     "maxclass": "live.numbox",
     "patching_rect": [
      620,
      2350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p305",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "MIDI 7 MUTE",
       "parameter_longname": "OT MIDI 7 MUTE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-640",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      2372,
      80,
      22
     ],
     "text": "prepend p 305",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-641",
     "maxclass": "live.numbox",
     "patching_rect": [
      740,
      2350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p306",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "MIDI 8 MUTE",
       "parameter_longname": "OT MIDI 8 MUTE",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-642",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      2372,
      80,
      22
     ],
     "text": "prepend p 306",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-643",
     "maxclass": "live.numbox",
     "patching_rect": [
      860,
      2350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p307",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "MIDI 1 SOLO",
       "parameter_longname": "OT MIDI 1 SOLO",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-644",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      2372,
      80,
      22
     ],
     "text": "prepend p 307",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-645",
     "maxclass": "live.numbox",
     "patching_rect": [
      980,
      2350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p308",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "MIDI 2 SOLO",
       "parameter_longname": "OT MIDI 2 SOLO",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-646",
     "maxclass": "newobj",
     "patching_rect": [
      980,
      2372,
      80,
      22
     ],
     "text": "prepend p 308",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-647",
     "maxclass": "live.numbox",
     "patching_rect": [
      1100,
      2350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p309",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "MIDI 3 SOLO",
       "parameter_longname": "OT MIDI 3 SOLO",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-648",
     "maxclass": "newobj",
     "patching_rect": [
      1100,
      2372,
      80,
      22
     ],
     "text": "prepend p 309",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-649",
     "maxclass": "live.numbox",
     "patching_rect": [
      1220,
      2350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p310",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "MIDI 4 SOLO",
       "parameter_longname": "OT MIDI 4 SOLO",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-650",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      2372,
      80,
      22
     ],
     "text": "prepend p 310",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-651",
     "maxclass": "live.numbox",
     "patching_rect": [
      1340,
      2350,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p311",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "MIDI 5 SOLO",
       "parameter_longname": "OT MIDI 5 SOLO",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-652",
     "maxclass": "newobj",
     "patching_rect": [
      1340,
      2372,
      80,
      22
     ],
     "text": "prepend p 311",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-653",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      2400,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p312",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "MIDI 6 SOLO",
       "parameter_longname": "OT MIDI 6 SOLO",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-654",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      2422,
      80,
      22
     ],
     "text": "prepend p 312",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-655",
     "maxclass": "live.numbox",
     "patching_rect": [
      140,
      2400,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p313",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "MIDI 7 SOLO",
       "parameter_longname": "OT MIDI 7 SOLO",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-656",
     "maxclass": "newobj",
     "patching_rect": [
      140,
      2422,
      80,
      22
     ],
     "text": "prepend p 313",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-657",
     "maxclass": "live.numbox",
     "patching_rect": [
      260,
      2400,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p314",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "MIDI 8 SOLO",
       "parameter_longname": "OT MIDI 8 SOLO",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-658",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      2422,
      80,
      22
     ],
     "text": "prepend p 314",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-659",
     "maxclass": "live.numbox",
     "patching_rect": [
      380,
      2400,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p315",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "BANK",
       "parameter_longname": "OT BANK",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-660",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      2422,
      80,
      22
     ],
     "text": "prepend p 315",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-661",
     "maxclass": "live.numbox",
     "patching_rect": [
      500,
      2400,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "p316",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "PATTERN",
       "parameter_longname": "OT PATTERN",
       "parameter_type": 2,
       "parameter_invisible": 0,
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
     "id": "obj-662",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      2422,
      80,
      22
     ],
     "text": "prepend p 316",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-663",
     "maxclass": "newobj",
     "patching_rect": [
      760,
      700,
      62,
      22
     ],
     "text": "p OTPerf",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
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
         "maxclass": "jsui",
         "patching_rect": [
          20,
          120,
          720,
          260
         ],
         "presentation": 1,
         "presentation_rect": [
          0,
          0,
          720,
          260
         ],
         "filename": "otperf.js",
         "parameter_enable": 0,
         "border": 0,
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "varname": "perf"
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "inlet",
         "patching_rect": [
          20,
          20,
          30,
          30
         ],
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "comment": "panel messages"
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "inlet",
         "patching_rect": [
          80,
          20,
          30,
          30
         ],
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "comment": "pcontrol"
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "outlet",
         "patching_rect": [
          20,
          420,
          30,
          30
         ],
         "numinlets": 1,
         "numoutlets": 0,
         "comment": "ui <i> <v>"
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "message",
         "patching_rect": [
          300,
          60,
          364,
          22
         ],
         "text": "window flags float, window flags nozoom, window exec",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "newobj",
         "patching_rect": [
          300,
          20,
          56,
          22
         ],
         "text": "loadbang",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "bang"
         ]
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "newobj",
         "patching_rect": [
          300,
          100,
          77,
          22
         ],
         "text": "thispatcher",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ]
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-2",
          0
         ],
         "destination": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          0
         ],
         "destination": [
          "obj-4",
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
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-7",
          0
         ]
        }
       }
      ],
      "dependency_cache": [],
      "autosave": 0,
      "rect": [
       120.0,
       120.0,
       840.0,
       380.0
      ],
      "toolbarvisible": 0
     }
    }
   },
   {
    "box": {
     "id": "obj-664",
     "maxclass": "newobj",
     "patching_rect": [
      760,
      670,
      56,
      22
     ],
     "text": "pcontrol",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-665",
     "maxclass": "newobj",
     "patching_rect": [
      760,
      580,
      40,
      22
     ],
     "text": "i",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ]
    }
   },
   {
    "box": {
     "id": "obj-666",
     "maxclass": "newobj",
     "patching_rect": [
      760,
      610,
      40,
      22
     ],
     "text": "sel 1",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-667",
     "maxclass": "message",
     "patching_rect": [
      760,
      640,
      30,
      22
     ],
     "text": "open",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-668",
     "maxclass": "message",
     "patching_rect": [
      820,
      640,
      35,
      22
     ],
     "text": "close",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-669",
     "maxclass": "newobj",
     "patching_rect": [
      900,
      1000,
      40,
      22
     ],
     "text": "i",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ]
    }
   },
   {
    "box": {
     "id": "obj-670",
     "maxclass": "newobj",
     "patching_rect": [
      900,
      1030,
      40,
      22
     ],
     "text": "sel 1",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-671",
     "maxclass": "message",
     "patching_rect": [
      900,
      1060,
      84,
      22
     ],
     "text": "setwidth 900",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-672",
     "maxclass": "message",
     "patching_rect": [
      1000,
      1060,
      91,
      22
     ],
     "text": "setwidth 1500",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-673",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      900,
      620,
      22
     ],
     "text": "route ui act note bpm realign track page layer compact perfwin syncbpm syncrun chmode first auto pcch",
     "numinlets": 1,
     "numoutlets": 17,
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
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-674",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      940,
      70,
      22
     ],
     "text": "prepend ui",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-675",
     "maxclass": "newobj",
     "patching_rect": [
      100,
      940,
      77,
      22
     ],
     "text": "prepend act",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-676",
     "maxclass": "newobj",
     "patching_rect": [
      180,
      940,
      84,
      22
     ],
     "text": "prepend note",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-677",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      940,
      77,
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
     "id": "obj-678",
     "maxclass": "message",
     "patching_rect": [
      340,
      940,
      49,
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
     "id": "obj-679",
     "maxclass": "live.numbox",
     "patching_rect": [
      20,
      1000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "Track",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "Track",
       "parameter_longname": "Track",
       "parameter_type": 1,
       "parameter_invisible": 1,
       "parameter_mmin": 0,
       "parameter_mmax": 7,
       "parameter_unitstyle": 0,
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
     "id": "obj-680",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      1030,
      120,
      22
     ],
     "text": "prepend param track",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-681",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      1060,
      77,
      22
     ],
     "text": "prepend sel",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-682",
     "maxclass": "live.numbox",
     "patching_rect": [
      150,
      1000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "Page",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "Page",
       "parameter_longname": "Page",
       "parameter_type": 1,
       "parameter_invisible": 1,
       "parameter_mmin": 0,
       "parameter_mmax": 5,
       "parameter_unitstyle": 0,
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
     "id": "obj-683",
     "maxclass": "newobj",
     "patching_rect": [
      150,
      1030,
      120,
      22
     ],
     "text": "prepend param page",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-684",
     "maxclass": "newobj",
     "patching_rect": [
      150,
      1060,
      105,
      22
     ],
     "text": "prepend setpage",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-685",
     "maxclass": "live.numbox",
     "patching_rect": [
      280,
      1000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "TrigLayer",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "TrigLayer",
       "parameter_longname": "TrigLayer",
       "parameter_type": 1,
       "parameter_invisible": 1,
       "parameter_mmin": 0,
       "parameter_mmax": 4,
       "parameter_unitstyle": 0,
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
     "id": "obj-686",
     "maxclass": "newobj",
     "patching_rect": [
      280,
      1030,
      120,
      22
     ],
     "text": "prepend param layer",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-687",
     "maxclass": "live.numbox",
     "patching_rect": [
      410,
      1000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "Compact",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "Compact",
       "parameter_longname": "Compact",
       "parameter_type": 1,
       "parameter_invisible": 1,
       "parameter_mmin": 0,
       "parameter_mmax": 1,
       "parameter_unitstyle": 0,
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
     "id": "obj-688",
     "maxclass": "newobj",
     "patching_rect": [
      410,
      1030,
      120,
      22
     ],
     "text": "prepend param compact",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-689",
     "maxclass": "live.numbox",
     "patching_rect": [
      540,
      1000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "PerfWindow",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "PerfWindow",
       "parameter_longname": "PerfWindow",
       "parameter_type": 1,
       "parameter_invisible": 1,
       "parameter_mmin": 0,
       "parameter_mmax": 1,
       "parameter_unitstyle": 0,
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
     "id": "obj-690",
     "maxclass": "newobj",
     "patching_rect": [
      540,
      1030,
      120,
      22
     ],
     "text": "prepend param perfwin",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-691",
     "maxclass": "live.numbox",
     "patching_rect": [
      670,
      1000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "SyncBPM",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "SyncBPM",
       "parameter_longname": "SyncBPM",
       "parameter_type": 1,
       "parameter_invisible": 1,
       "parameter_mmin": 0,
       "parameter_mmax": 1,
       "parameter_unitstyle": 0,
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
     "id": "obj-692",
     "maxclass": "newobj",
     "patching_rect": [
      670,
      1030,
      120,
      22
     ],
     "text": "prepend param syncbpm",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-693",
     "maxclass": "newobj",
     "patching_rect": [
      670,
      1060,
      84,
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
     "id": "obj-694",
     "maxclass": "live.numbox",
     "patching_rect": [
      800,
      1000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "SyncRun",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "SyncRun",
       "parameter_longname": "SyncRun",
       "parameter_type": 1,
       "parameter_invisible": 1,
       "parameter_mmin": 0,
       "parameter_mmax": 1,
       "parameter_unitstyle": 0,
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
     "id": "obj-695",
     "maxclass": "newobj",
     "patching_rect": [
      800,
      1030,
      120,
      22
     ],
     "text": "prepend param syncrun",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-696",
     "maxclass": "newobj",
     "patching_rect": [
      800,
      1060,
      77,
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
     "id": "obj-697",
     "maxclass": "live.numbox",
     "patching_rect": [
      930,
      1000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "ChMode",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "ChMode",
       "parameter_longname": "ChMode",
       "parameter_type": 1,
       "parameter_invisible": 1,
       "parameter_mmin": 0,
       "parameter_mmax": 1,
       "parameter_unitstyle": 0,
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
     "id": "obj-698",
     "maxclass": "newobj",
     "patching_rect": [
      930,
      1030,
      120,
      22
     ],
     "text": "prepend param chmode",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-699",
     "maxclass": "newobj",
     "patching_rect": [
      930,
      1060,
      98,
      22
     ],
     "text": "prepend chmode",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-700",
     "maxclass": "live.numbox",
     "patching_rect": [
      1060,
      1000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "FirstCh",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "FirstCh",
       "parameter_longname": "FirstCh",
       "parameter_type": 1,
       "parameter_invisible": 1,
       "parameter_mmin": 1,
       "parameter_mmax": 9,
       "parameter_unitstyle": 0,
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
     "id": "obj-701",
     "maxclass": "newobj",
     "patching_rect": [
      1060,
      1030,
      120,
      22
     ],
     "text": "prepend param first",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-702",
     "maxclass": "newobj",
     "patching_rect": [
      1060,
      1060,
      91,
      22
     ],
     "text": "prepend first",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-703",
     "maxclass": "live.numbox",
     "patching_rect": [
      1190,
      1000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "AutoCh",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "AutoCh",
       "parameter_longname": "AutoCh",
       "parameter_type": 1,
       "parameter_invisible": 1,
       "parameter_mmin": 1,
       "parameter_mmax": 16,
       "parameter_unitstyle": 0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        10
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-704",
     "maxclass": "newobj",
     "patching_rect": [
      1190,
      1030,
      120,
      22
     ],
     "text": "prepend param auto",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-705",
     "maxclass": "newobj",
     "patching_rect": [
      1190,
      1060,
      84,
      22
     ],
     "text": "prepend auto",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-706",
     "maxclass": "live.numbox",
     "patching_rect": [
      1320,
      1000,
      44,
      15
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "PCCh",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "PCCh",
       "parameter_longname": "PCCh",
       "parameter_type": 1,
       "parameter_invisible": 1,
       "parameter_mmin": 1,
       "parameter_mmax": 16,
       "parameter_unitstyle": 0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        9
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-707",
     "maxclass": "newobj",
     "patching_rect": [
      1320,
      1030,
      120,
      22
     ],
     "text": "prepend param pcch",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-708",
     "maxclass": "newobj",
     "patching_rect": [
      1320,
      1060,
      84,
      22
     ],
     "text": "prepend pcch",
     "numinlets": 1,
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
      "obj-4",
      0
     ],
     "destination": [
      "obj-2",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-4",
      0
     ],
     "destination": [
      "obj-5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      0
     ],
     "destination": [
      "obj-5",
      0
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
      "obj-5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      1
     ],
     "destination": [
      "obj-1",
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
      "obj-7",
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
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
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
      "obj-7",
      2
     ],
     "destination": [
      "obj-8",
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
      "obj-2",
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
      "obj-3",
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
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-10",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-10",
      0
     ],
     "destination": [
      "obj-11",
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
      3
     ],
     "destination": [
      "obj-13",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
      2
     ],
     "destination": [
      "obj-14",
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
      "obj-16",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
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
      "obj-12",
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
      "obj-16",
      0
     ],
     "destination": [
      "obj-17",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      0
     ],
     "destination": [
      "obj-18",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-13",
      0
     ],
     "destination": [
      "obj-2",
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
      "obj-2",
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
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      3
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
      0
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
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      2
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
      "obj-23",
      0
     ],
     "destination": [
      "obj-2",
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
      "obj-24",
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
      "obj-1",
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
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      3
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
      "obj-26",
      0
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
      "obj-27",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-26",
      1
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
      "obj-1",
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
      "obj-30",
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
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-31",
      0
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
      "obj-32",
      0
     ],
     "destination": [
      "obj-2",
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
      "obj-34",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-34",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-35",
      0
     ],
     "destination": [
      "obj-36",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-36",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-37",
      0
     ],
     "destination": [
      "obj-38",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-38",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-39",
      0
     ],
     "destination": [
      "obj-40",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-40",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-41",
      0
     ],
     "destination": [
      "obj-42",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-42",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-43",
      0
     ],
     "destination": [
      "obj-44",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-44",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-45",
      0
     ],
     "destination": [
      "obj-46",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-46",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-47",
      0
     ],
     "destination": [
      "obj-48",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-48",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-49",
      0
     ],
     "destination": [
      "obj-50",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-50",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-51",
      0
     ],
     "destination": [
      "obj-52",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-52",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-53",
      0
     ],
     "destination": [
      "obj-54",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-54",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-55",
      0
     ],
     "destination": [
      "obj-56",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-56",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-57",
      0
     ],
     "destination": [
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-58",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-59",
      0
     ],
     "destination": [
      "obj-60",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-60",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-61",
      0
     ],
     "destination": [
      "obj-62",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-62",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-63",
      0
     ],
     "destination": [
      "obj-64",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-64",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-65",
      0
     ],
     "destination": [
      "obj-66",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-66",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-67",
      0
     ],
     "destination": [
      "obj-68",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-68",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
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
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-70",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-71",
      0
     ],
     "destination": [
      "obj-72",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-72",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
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
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-74",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-75",
      0
     ],
     "destination": [
      "obj-76",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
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
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-78",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-79",
      0
     ],
     "destination": [
      "obj-80",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-80",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-81",
      0
     ],
     "destination": [
      "obj-82",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-82",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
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
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-85",
      0
     ],
     "destination": [
      "obj-86",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-87",
      0
     ],
     "destination": [
      "obj-88",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-88",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-89",
      0
     ],
     "destination": [
      "obj-90",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-90",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-91",
      0
     ],
     "destination": [
      "obj-92",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-92",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-93",
      0
     ],
     "destination": [
      "obj-94",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-94",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-95",
      0
     ],
     "destination": [
      "obj-96",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-96",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-97",
      0
     ],
     "destination": [
      "obj-98",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-98",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-99",
      0
     ],
     "destination": [
      "obj-100",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-100",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-101",
      0
     ],
     "destination": [
      "obj-102",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-102",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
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
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-104",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-105",
      0
     ],
     "destination": [
      "obj-106",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-106",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-107",
      0
     ],
     "destination": [
      "obj-108",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-108",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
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
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-110",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
      0
     ],
     "destination": [
      "obj-112",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-112",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-113",
      0
     ],
     "destination": [
      "obj-114",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-114",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-115",
      0
     ],
     "destination": [
      "obj-116",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-116",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-117",
      0
     ],
     "destination": [
      "obj-118",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-118",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-119",
      0
     ],
     "destination": [
      "obj-120",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-120",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-121",
      0
     ],
     "destination": [
      "obj-122",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-122",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-123",
      0
     ],
     "destination": [
      "obj-124",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-124",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-125",
      0
     ],
     "destination": [
      "obj-126",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-126",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-127",
      0
     ],
     "destination": [
      "obj-128",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-128",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-129",
      0
     ],
     "destination": [
      "obj-130",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-130",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-131",
      0
     ],
     "destination": [
      "obj-132",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-132",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-133",
      0
     ],
     "destination": [
      "obj-134",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-134",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-135",
      0
     ],
     "destination": [
      "obj-136",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-136",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-137",
      0
     ],
     "destination": [
      "obj-138",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-138",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-139",
      0
     ],
     "destination": [
      "obj-140",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-140",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-141",
      0
     ],
     "destination": [
      "obj-142",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-142",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-143",
      0
     ],
     "destination": [
      "obj-144",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-144",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-145",
      0
     ],
     "destination": [
      "obj-146",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-146",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-147",
      0
     ],
     "destination": [
      "obj-148",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-148",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-149",
      0
     ],
     "destination": [
      "obj-150",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-150",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-151",
      0
     ],
     "destination": [
      "obj-152",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-152",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-153",
      0
     ],
     "destination": [
      "obj-154",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-154",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-155",
      0
     ],
     "destination": [
      "obj-156",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-156",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-157",
      0
     ],
     "destination": [
      "obj-158",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-158",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-159",
      0
     ],
     "destination": [
      "obj-160",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-160",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-161",
      0
     ],
     "destination": [
      "obj-162",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-162",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-163",
      0
     ],
     "destination": [
      "obj-164",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-164",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-165",
      0
     ],
     "destination": [
      "obj-166",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-166",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-167",
      0
     ],
     "destination": [
      "obj-168",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-168",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-169",
      0
     ],
     "destination": [
      "obj-170",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-170",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-171",
      0
     ],
     "destination": [
      "obj-172",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-172",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-173",
      0
     ],
     "destination": [
      "obj-174",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-174",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-175",
      0
     ],
     "destination": [
      "obj-176",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-176",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-177",
      0
     ],
     "destination": [
      "obj-178",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-178",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-179",
      0
     ],
     "destination": [
      "obj-180",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-180",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-181",
      0
     ],
     "destination": [
      "obj-182",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-182",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-183",
      0
     ],
     "destination": [
      "obj-184",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-184",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-185",
      0
     ],
     "destination": [
      "obj-186",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-186",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-187",
      0
     ],
     "destination": [
      "obj-188",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-188",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-189",
      0
     ],
     "destination": [
      "obj-190",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-190",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-191",
      0
     ],
     "destination": [
      "obj-192",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-192",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-193",
      0
     ],
     "destination": [
      "obj-194",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-194",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-195",
      0
     ],
     "destination": [
      "obj-196",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-196",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-197",
      0
     ],
     "destination": [
      "obj-198",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-198",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-199",
      0
     ],
     "destination": [
      "obj-200",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-200",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-201",
      0
     ],
     "destination": [
      "obj-202",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-202",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-203",
      0
     ],
     "destination": [
      "obj-204",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-204",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-205",
      0
     ],
     "destination": [
      "obj-206",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-206",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-207",
      0
     ],
     "destination": [
      "obj-208",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-208",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-209",
      0
     ],
     "destination": [
      "obj-210",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-210",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-211",
      0
     ],
     "destination": [
      "obj-212",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-212",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-213",
      0
     ],
     "destination": [
      "obj-214",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-214",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-215",
      0
     ],
     "destination": [
      "obj-216",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-216",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-217",
      0
     ],
     "destination": [
      "obj-218",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-218",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-219",
      0
     ],
     "destination": [
      "obj-220",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-220",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-221",
      0
     ],
     "destination": [
      "obj-222",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-222",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-223",
      0
     ],
     "destination": [
      "obj-224",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-224",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-225",
      0
     ],
     "destination": [
      "obj-226",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-226",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-227",
      0
     ],
     "destination": [
      "obj-228",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-228",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-229",
      0
     ],
     "destination": [
      "obj-230",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-230",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-231",
      0
     ],
     "destination": [
      "obj-232",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-232",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-233",
      0
     ],
     "destination": [
      "obj-234",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-234",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-235",
      0
     ],
     "destination": [
      "obj-236",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-236",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-237",
      0
     ],
     "destination": [
      "obj-238",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-238",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-239",
      0
     ],
     "destination": [
      "obj-240",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-240",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-241",
      0
     ],
     "destination": [
      "obj-242",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-242",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-243",
      0
     ],
     "destination": [
      "obj-244",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-244",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-245",
      0
     ],
     "destination": [
      "obj-246",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-246",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-247",
      0
     ],
     "destination": [
      "obj-248",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-248",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-249",
      0
     ],
     "destination": [
      "obj-250",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-250",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-251",
      0
     ],
     "destination": [
      "obj-252",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-252",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-253",
      0
     ],
     "destination": [
      "obj-254",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-254",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-255",
      0
     ],
     "destination": [
      "obj-256",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-256",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-257",
      0
     ],
     "destination": [
      "obj-258",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-258",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-259",
      0
     ],
     "destination": [
      "obj-260",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-260",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-261",
      0
     ],
     "destination": [
      "obj-262",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-262",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-263",
      0
     ],
     "destination": [
      "obj-264",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-264",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-265",
      0
     ],
     "destination": [
      "obj-266",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-266",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-267",
      0
     ],
     "destination": [
      "obj-268",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-268",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-269",
      0
     ],
     "destination": [
      "obj-270",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-270",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-271",
      0
     ],
     "destination": [
      "obj-272",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-272",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-273",
      0
     ],
     "destination": [
      "obj-274",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-274",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-275",
      0
     ],
     "destination": [
      "obj-276",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-276",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-277",
      0
     ],
     "destination": [
      "obj-278",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-278",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-279",
      0
     ],
     "destination": [
      "obj-280",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-280",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-281",
      0
     ],
     "destination": [
      "obj-282",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-282",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-283",
      0
     ],
     "destination": [
      "obj-284",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-284",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-285",
      0
     ],
     "destination": [
      "obj-286",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-286",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-287",
      0
     ],
     "destination": [
      "obj-288",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-288",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-289",
      0
     ],
     "destination": [
      "obj-290",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-290",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-291",
      0
     ],
     "destination": [
      "obj-292",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-292",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-293",
      0
     ],
     "destination": [
      "obj-294",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-294",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-295",
      0
     ],
     "destination": [
      "obj-296",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-296",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-297",
      0
     ],
     "destination": [
      "obj-298",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-298",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-299",
      0
     ],
     "destination": [
      "obj-300",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-300",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-301",
      0
     ],
     "destination": [
      "obj-302",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-302",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-303",
      0
     ],
     "destination": [
      "obj-304",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-304",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-305",
      0
     ],
     "destination": [
      "obj-306",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-306",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-307",
      0
     ],
     "destination": [
      "obj-308",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-308",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-309",
      0
     ],
     "destination": [
      "obj-310",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-310",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-311",
      0
     ],
     "destination": [
      "obj-312",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-312",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-313",
      0
     ],
     "destination": [
      "obj-314",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-314",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-315",
      0
     ],
     "destination": [
      "obj-316",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-316",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-317",
      0
     ],
     "destination": [
      "obj-318",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-318",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-319",
      0
     ],
     "destination": [
      "obj-320",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-320",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-321",
      0
     ],
     "destination": [
      "obj-322",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-322",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-323",
      0
     ],
     "destination": [
      "obj-324",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-324",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-325",
      0
     ],
     "destination": [
      "obj-326",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-326",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-327",
      0
     ],
     "destination": [
      "obj-328",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-328",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-329",
      0
     ],
     "destination": [
      "obj-330",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-330",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-331",
      0
     ],
     "destination": [
      "obj-332",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-332",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-333",
      0
     ],
     "destination": [
      "obj-334",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-334",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-335",
      0
     ],
     "destination": [
      "obj-336",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-336",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-337",
      0
     ],
     "destination": [
      "obj-338",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-338",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-339",
      0
     ],
     "destination": [
      "obj-340",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-340",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-341",
      0
     ],
     "destination": [
      "obj-342",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-342",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-343",
      0
     ],
     "destination": [
      "obj-344",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-344",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-345",
      0
     ],
     "destination": [
      "obj-346",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-346",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-347",
      0
     ],
     "destination": [
      "obj-348",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-348",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-349",
      0
     ],
     "destination": [
      "obj-350",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-350",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-351",
      0
     ],
     "destination": [
      "obj-352",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-352",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-353",
      0
     ],
     "destination": [
      "obj-354",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-354",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-355",
      0
     ],
     "destination": [
      "obj-356",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-356",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-357",
      0
     ],
     "destination": [
      "obj-358",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-358",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-359",
      0
     ],
     "destination": [
      "obj-360",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-360",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-361",
      0
     ],
     "destination": [
      "obj-362",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-362",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-363",
      0
     ],
     "destination": [
      "obj-364",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-364",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-365",
      0
     ],
     "destination": [
      "obj-366",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-366",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-367",
      0
     ],
     "destination": [
      "obj-368",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-368",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-369",
      0
     ],
     "destination": [
      "obj-370",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-370",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-371",
      0
     ],
     "destination": [
      "obj-372",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-372",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-373",
      0
     ],
     "destination": [
      "obj-374",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-374",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-375",
      0
     ],
     "destination": [
      "obj-376",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-376",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-377",
      0
     ],
     "destination": [
      "obj-378",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-378",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-379",
      0
     ],
     "destination": [
      "obj-380",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-380",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-381",
      0
     ],
     "destination": [
      "obj-382",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-382",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-383",
      0
     ],
     "destination": [
      "obj-384",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-384",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-385",
      0
     ],
     "destination": [
      "obj-386",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-386",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-387",
      0
     ],
     "destination": [
      "obj-388",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-388",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-389",
      0
     ],
     "destination": [
      "obj-390",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-390",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-391",
      0
     ],
     "destination": [
      "obj-392",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-392",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-393",
      0
     ],
     "destination": [
      "obj-394",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-394",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-395",
      0
     ],
     "destination": [
      "obj-396",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-396",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-397",
      0
     ],
     "destination": [
      "obj-398",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-398",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-399",
      0
     ],
     "destination": [
      "obj-400",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-400",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-401",
      0
     ],
     "destination": [
      "obj-402",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-402",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-403",
      0
     ],
     "destination": [
      "obj-404",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-404",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-405",
      0
     ],
     "destination": [
      "obj-406",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-406",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-407",
      0
     ],
     "destination": [
      "obj-408",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-408",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-409",
      0
     ],
     "destination": [
      "obj-410",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-410",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-411",
      0
     ],
     "destination": [
      "obj-412",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-412",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-413",
      0
     ],
     "destination": [
      "obj-414",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-414",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-415",
      0
     ],
     "destination": [
      "obj-416",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-416",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-417",
      0
     ],
     "destination": [
      "obj-418",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-418",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-419",
      0
     ],
     "destination": [
      "obj-420",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-420",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-421",
      0
     ],
     "destination": [
      "obj-422",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-422",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-423",
      0
     ],
     "destination": [
      "obj-424",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-424",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-425",
      0
     ],
     "destination": [
      "obj-426",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-426",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-427",
      0
     ],
     "destination": [
      "obj-428",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-428",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-429",
      0
     ],
     "destination": [
      "obj-430",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-430",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-431",
      0
     ],
     "destination": [
      "obj-432",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-432",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-433",
      0
     ],
     "destination": [
      "obj-434",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-434",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-435",
      0
     ],
     "destination": [
      "obj-436",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-436",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-437",
      0
     ],
     "destination": [
      "obj-438",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-438",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-439",
      0
     ],
     "destination": [
      "obj-440",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-440",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-441",
      0
     ],
     "destination": [
      "obj-442",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-442",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-443",
      0
     ],
     "destination": [
      "obj-444",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-444",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-445",
      0
     ],
     "destination": [
      "obj-446",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-446",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-447",
      0
     ],
     "destination": [
      "obj-448",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-448",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-449",
      0
     ],
     "destination": [
      "obj-450",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-450",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-451",
      0
     ],
     "destination": [
      "obj-452",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-452",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-453",
      0
     ],
     "destination": [
      "obj-454",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-454",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-455",
      0
     ],
     "destination": [
      "obj-456",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-456",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-457",
      0
     ],
     "destination": [
      "obj-458",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-458",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-459",
      0
     ],
     "destination": [
      "obj-460",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-460",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-461",
      0
     ],
     "destination": [
      "obj-462",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-462",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-463",
      0
     ],
     "destination": [
      "obj-464",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-464",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-465",
      0
     ],
     "destination": [
      "obj-466",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-466",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-467",
      0
     ],
     "destination": [
      "obj-468",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-468",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-469",
      0
     ],
     "destination": [
      "obj-470",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-470",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-471",
      0
     ],
     "destination": [
      "obj-472",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-472",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-473",
      0
     ],
     "destination": [
      "obj-474",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-474",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-475",
      0
     ],
     "destination": [
      "obj-476",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-476",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-477",
      0
     ],
     "destination": [
      "obj-478",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-478",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-479",
      0
     ],
     "destination": [
      "obj-480",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-480",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-481",
      0
     ],
     "destination": [
      "obj-482",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-482",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-483",
      0
     ],
     "destination": [
      "obj-484",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-484",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-485",
      0
     ],
     "destination": [
      "obj-486",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-486",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-487",
      0
     ],
     "destination": [
      "obj-488",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-488",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-489",
      0
     ],
     "destination": [
      "obj-490",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-490",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-491",
      0
     ],
     "destination": [
      "obj-492",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-492",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-493",
      0
     ],
     "destination": [
      "obj-494",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-494",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-495",
      0
     ],
     "destination": [
      "obj-496",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-496",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-497",
      0
     ],
     "destination": [
      "obj-498",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-498",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-499",
      0
     ],
     "destination": [
      "obj-500",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-500",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-501",
      0
     ],
     "destination": [
      "obj-502",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-502",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-503",
      0
     ],
     "destination": [
      "obj-504",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-504",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-505",
      0
     ],
     "destination": [
      "obj-506",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-506",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-507",
      0
     ],
     "destination": [
      "obj-508",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-508",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-509",
      0
     ],
     "destination": [
      "obj-510",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-510",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-511",
      0
     ],
     "destination": [
      "obj-512",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-512",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-513",
      0
     ],
     "destination": [
      "obj-514",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-514",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-515",
      0
     ],
     "destination": [
      "obj-516",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-516",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-517",
      0
     ],
     "destination": [
      "obj-518",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-518",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-519",
      0
     ],
     "destination": [
      "obj-520",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-520",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-521",
      0
     ],
     "destination": [
      "obj-522",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-522",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-523",
      0
     ],
     "destination": [
      "obj-524",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-524",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-525",
      0
     ],
     "destination": [
      "obj-526",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-526",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-527",
      0
     ],
     "destination": [
      "obj-528",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-528",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-529",
      0
     ],
     "destination": [
      "obj-530",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-530",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-531",
      0
     ],
     "destination": [
      "obj-532",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-532",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-533",
      0
     ],
     "destination": [
      "obj-534",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-534",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-535",
      0
     ],
     "destination": [
      "obj-536",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-536",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-537",
      0
     ],
     "destination": [
      "obj-538",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-538",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-539",
      0
     ],
     "destination": [
      "obj-540",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-540",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-541",
      0
     ],
     "destination": [
      "obj-542",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-542",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-543",
      0
     ],
     "destination": [
      "obj-544",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-544",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-545",
      0
     ],
     "destination": [
      "obj-546",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-546",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-547",
      0
     ],
     "destination": [
      "obj-548",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-548",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-549",
      0
     ],
     "destination": [
      "obj-550",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-550",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-551",
      0
     ],
     "destination": [
      "obj-552",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-552",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-553",
      0
     ],
     "destination": [
      "obj-554",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-554",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-555",
      0
     ],
     "destination": [
      "obj-556",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-556",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-557",
      0
     ],
     "destination": [
      "obj-558",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-558",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-559",
      0
     ],
     "destination": [
      "obj-560",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-560",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-561",
      0
     ],
     "destination": [
      "obj-562",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-562",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-563",
      0
     ],
     "destination": [
      "obj-564",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-564",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-565",
      0
     ],
     "destination": [
      "obj-566",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-566",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-567",
      0
     ],
     "destination": [
      "obj-568",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-568",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-569",
      0
     ],
     "destination": [
      "obj-570",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-570",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-571",
      0
     ],
     "destination": [
      "obj-572",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-572",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-573",
      0
     ],
     "destination": [
      "obj-574",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-574",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-575",
      0
     ],
     "destination": [
      "obj-576",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-576",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-577",
      0
     ],
     "destination": [
      "obj-578",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-578",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-579",
      0
     ],
     "destination": [
      "obj-580",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-580",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-581",
      0
     ],
     "destination": [
      "obj-582",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-582",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-583",
      0
     ],
     "destination": [
      "obj-584",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-584",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-585",
      0
     ],
     "destination": [
      "obj-586",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-586",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-587",
      0
     ],
     "destination": [
      "obj-588",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-588",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-589",
      0
     ],
     "destination": [
      "obj-590",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-590",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-591",
      0
     ],
     "destination": [
      "obj-592",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-592",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-593",
      0
     ],
     "destination": [
      "obj-594",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-594",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-595",
      0
     ],
     "destination": [
      "obj-596",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-596",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-597",
      0
     ],
     "destination": [
      "obj-598",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-598",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-599",
      0
     ],
     "destination": [
      "obj-600",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-600",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-601",
      0
     ],
     "destination": [
      "obj-602",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-602",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-603",
      0
     ],
     "destination": [
      "obj-604",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-604",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-605",
      0
     ],
     "destination": [
      "obj-606",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-606",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-607",
      0
     ],
     "destination": [
      "obj-608",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-608",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-609",
      0
     ],
     "destination": [
      "obj-610",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-610",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-611",
      0
     ],
     "destination": [
      "obj-612",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-612",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-613",
      0
     ],
     "destination": [
      "obj-614",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-614",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-615",
      0
     ],
     "destination": [
      "obj-616",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-616",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-617",
      0
     ],
     "destination": [
      "obj-618",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-618",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-619",
      0
     ],
     "destination": [
      "obj-620",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-620",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-621",
      0
     ],
     "destination": [
      "obj-622",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-622",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-623",
      0
     ],
     "destination": [
      "obj-624",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-624",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-625",
      0
     ],
     "destination": [
      "obj-626",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-626",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-627",
      0
     ],
     "destination": [
      "obj-628",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-628",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-629",
      0
     ],
     "destination": [
      "obj-630",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-630",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-631",
      0
     ],
     "destination": [
      "obj-632",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-632",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-633",
      0
     ],
     "destination": [
      "obj-634",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-634",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-635",
      0
     ],
     "destination": [
      "obj-636",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-636",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-637",
      0
     ],
     "destination": [
      "obj-638",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-638",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-639",
      0
     ],
     "destination": [
      "obj-640",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-640",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-641",
      0
     ],
     "destination": [
      "obj-642",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-642",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-643",
      0
     ],
     "destination": [
      "obj-644",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-644",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-645",
      0
     ],
     "destination": [
      "obj-646",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-646",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-647",
      0
     ],
     "destination": [
      "obj-648",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-648",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-649",
      0
     ],
     "destination": [
      "obj-650",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-650",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-651",
      0
     ],
     "destination": [
      "obj-652",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-652",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-653",
      0
     ],
     "destination": [
      "obj-654",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-654",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-655",
      0
     ],
     "destination": [
      "obj-656",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-656",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-657",
      0
     ],
     "destination": [
      "obj-658",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-658",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-659",
      0
     ],
     "destination": [
      "obj-660",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-660",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-661",
      0
     ],
     "destination": [
      "obj-662",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-662",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-664",
      0
     ],
     "destination": [
      "obj-663",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-665",
      0
     ],
     "destination": [
      "obj-666",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-666",
      0
     ],
     "destination": [
      "obj-667",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-666",
      1
     ],
     "destination": [
      "obj-668",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-667",
      0
     ],
     "destination": [
      "obj-664",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-668",
      0
     ],
     "destination": [
      "obj-664",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-669",
      0
     ],
     "destination": [
      "obj-670",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-670",
      0
     ],
     "destination": [
      "obj-671",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-670",
      1
     ],
     "destination": [
      "obj-672",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-671",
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
      "obj-672",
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
      "obj-1",
      0
     ],
     "destination": [
      "obj-673",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-663",
      0
     ],
     "destination": [
      "obj-673",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-673",
      0
     ],
     "destination": [
      "obj-674",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-674",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-673",
      1
     ],
     "destination": [
      "obj-675",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-675",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-673",
      2
     ],
     "destination": [
      "obj-676",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-676",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-673",
      3
     ],
     "destination": [
      "obj-677",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-677",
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
      "obj-673",
      4
     ],
     "destination": [
      "obj-678",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-678",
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
      "obj-673",
      5
     ],
     "destination": [
      "obj-679",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-679",
      0
     ],
     "destination": [
      "obj-680",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-680",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-679",
      0
     ],
     "destination": [
      "obj-681",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-681",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-673",
      6
     ],
     "destination": [
      "obj-682",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-682",
      0
     ],
     "destination": [
      "obj-683",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-683",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-682",
      0
     ],
     "destination": [
      "obj-684",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-684",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-673",
      7
     ],
     "destination": [
      "obj-685",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-685",
      0
     ],
     "destination": [
      "obj-686",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-686",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-673",
      8
     ],
     "destination": [
      "obj-687",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-687",
      0
     ],
     "destination": [
      "obj-688",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-688",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-687",
      0
     ],
     "destination": [
      "obj-669",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-673",
      9
     ],
     "destination": [
      "obj-689",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-689",
      0
     ],
     "destination": [
      "obj-690",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-690",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-689",
      0
     ],
     "destination": [
      "obj-665",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-673",
      10
     ],
     "destination": [
      "obj-691",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-691",
      0
     ],
     "destination": [
      "obj-692",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-692",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-691",
      0
     ],
     "destination": [
      "obj-693",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-693",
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
      "obj-673",
      11
     ],
     "destination": [
      "obj-694",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-694",
      0
     ],
     "destination": [
      "obj-695",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-695",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-694",
      0
     ],
     "destination": [
      "obj-696",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-696",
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
      "obj-673",
      12
     ],
     "destination": [
      "obj-697",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-697",
      0
     ],
     "destination": [
      "obj-698",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-698",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-697",
      0
     ],
     "destination": [
      "obj-699",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-699",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-673",
      13
     ],
     "destination": [
      "obj-700",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-700",
      0
     ],
     "destination": [
      "obj-701",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-701",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-700",
      0
     ],
     "destination": [
      "obj-702",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-702",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-673",
      14
     ],
     "destination": [
      "obj-703",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-703",
      0
     ],
     "destination": [
      "obj-704",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-704",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-703",
      0
     ],
     "destination": [
      "obj-705",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-705",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-673",
      15
     ],
     "destination": [
      "obj-706",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-706",
      0
     ],
     "destination": [
      "obj-707",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-707",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-706",
      0
     ],
     "destination": [
      "obj-708",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-708",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      1
     ],
     "destination": [
      "obj-663",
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
      "obj-663",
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
      "obj-663",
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
      "obj-663",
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
      "obj-663",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-680",
      0
     ],
     "destination": [
      "obj-663",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-683",
      0
     ],
     "destination": [
      "obj-663",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-686",
      0
     ],
     "destination": [
      "obj-663",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-688",
      0
     ],
     "destination": [
      "obj-663",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-690",
      0
     ],
     "destination": [
      "obj-663",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-692",
      0
     ],
     "destination": [
      "obj-663",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-695",
      0
     ],
     "destination": [
      "obj-663",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-698",
      0
     ],
     "destination": [
      "obj-663",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-701",
      0
     ],
     "destination": [
      "obj-663",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-704",
      0
     ],
     "destination": [
      "obj-663",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-707",
      0
     ],
     "destination": [
      "obj-663",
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
   1500.0,
   169.0
  ],
  "devicewidth": 1500.0,
  "description": "Octatrack Bridge \u2014 the Octatrack MKII's face in Live: T1-T8, the LCD, SRC/AMP/LFO/FX1/FX2 pages, LEVEL and knobs A-F, the crossfader with scenes A/B, 16 trig keys (mute/cue, scene, pattern, bank pick), transport and SYNC. Every controllable CC is an automatable Live parameter: 30 page knobs, level, cue level, mute, solo, cue and pickup levels per track, crossfader, scene slots, MIDI-track mute/solo, bank and pattern. The unit's own knob moves update the parameters (record them with REC). Nothing is sent on load. The face greys out while the Octatrack's USB MIDI port is missing."
 }
}