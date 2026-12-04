{
	"patcher" : {
		"fileversion" : 1,
		"appversion" : {
			"major" : 9,
			"minor" : 0,
			"revision" : 7,
			"architecture" : "x64",
			"modernui" : 1
		},
		"classnamespace" : "box",
		"rect" : [
			373.0,
			106.0,
			308.0,
			659.0
		],
		"openinpresentation" : 1,
		"gridsize" : [
			15.0,
			15.0
		],
		"assistshowspatchername" : 1,
		"boxes" : [
			{
				"box" : {
					"id" : "obj-9",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						311.0,
						211.0,
						39.0,
						22.0
					],
					"text" : "atodb"
				}
			},
			{
				"box" : {
					"fontface" : 1,
					"fontsize" : 18.0,
					"format" : 6,
					"id" : "obj-8",
					"maxclass" : "flonum",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						"bang"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						321.0,
						248.0,
						60.0,
						29.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						262.00000780820847,
						50.00000149011612,
						60.0,
						29.0
					],
					"tricolor" : [
						0.376470588235294,
						0.376470588235294,
						0.376470588235294,
						0.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-2",
					"maxclass" : "meter~",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						"float"
					],
					"patching_rect" : [
						309.08,
						191.56,
						80.0,
						13.0
					]
				}
			},
			{
				"box" : {
					"fontsize" : 7.0,
					"id" : "obj-4",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						"float"
					],
					"parameter_enable" : 1,
					"patching_rect" : [
						4.0,
						7.0,
						27.0,
						36.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						10.0,
						16.0,
						27.0,
						36.0
					],
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_exponent" : 1.6,
							"parameter_initial" : [
								285.99999999999994
							],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[1]",
							"parameter_mmax" : 340.0,
							"parameter_mmin" : 20.0,
							"parameter_modmode" : 4,
							"parameter_shortname" : "Gobal Freq",
							"parameter_type" : 0,
							"parameter_unitstyle" : 3
						}
					},
					"shownumber" : 0,
					"varname" : "globalfreq"
				}
			},
			{
				"box" : {
					"bgcolor" : [
						0.701960784313725,
						0.674509803921569,
						0.650980392156863,
						0.0
					],
					"fontsize" : 12.0,
					"format" : 6,
					"id" : "obj-15",
					"ignoreclick" : 1,
					"maxclass" : "flonum",
					"numdecimalplaces" : 1,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						"bang"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						-2.5641028881073,
						48.666668117046356,
						47.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						-2.0,
						51.0,
						51.0,
						22.0
					],
					"tricolor" : [
						0.376470588235294,
						0.376470588235294,
						0.376470588235294,
						0.0
					]
				}
			},
			{
				"box" : {
					"fontsize" : 8.0,
					"id" : "obj-19",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						35.0,
						153.0,
						32.94797444343567,
						15.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						259.25925076007843,
						34.814813673496246,
						32.9999977350235,
						15.0
					],
					"text" : "Drone",
					"textjustification" : 1
				}
			},
			{
				"box" : {
					"fontsize" : 8.0,
					"id" : "obj-13",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						103.0,
						68.69074559211731,
						33.0,
						15.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						332.0,
						31.0,
						33.0,
						15.0
					],
					"text" : "Output"
				}
			},
			{
				"box" : {
					"id" : "obj-12",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						"bang"
					],
					"patching_rect" : [
						4.046242475509644,
						115.6069278717041,
						58.0,
						22.0
					],
					"text" : "loadbang"
				}
			},
			{
				"box" : {
					"comment" : "drone",
					"id" : "obj-7",
					"index" : 0,
					"maxclass" : "outlet",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						54.00000160932541,
						262.66667449474335,
						30.0,
						30.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-6",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						"int"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						-2.312138557434082,
						194.66667246818542,
						24.0,
						24.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						262.2222136259079,
						8.888888597488403,
						27.50000113248825,
						27.50000113248825
					],
					"varname" : "toggle"
				}
			},
			{
				"box" : {
					"comment" : "Global Freq",
					"id" : "obj-3",
					"index" : 0,
					"maxclass" : "outlet",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						4.046242475509644,
						79.19074559211731,
						30.0,
						30.0
					]
				}
			},
			{
				"box" : {
					"comment" : "Signal In",
					"id" : "obj-1",
					"index" : 0,
					"maxclass" : "inlet",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						86.70519590377808,
						22.744699478149414,
						30.0,
						30.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-16",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						103.0,
						106.69074559211731,
						43.35259795188904,
						22.0
					],
					"text" : "set $1"
				}
			},
			{
				"box" : {
					"id" : "obj-10",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						102.0,
						132.6907455921173,
						47.39884042739868,
						22.0
					],
					"text" : "dac~ 4"
				}
			},
			{
				"box" : {
					"annotation_name" : "Output",
					"id" : "obj-20",
					"maxclass" : "live.menu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [
						"",
						"",
						"float"
					],
					"parameter_enable" : 1,
					"patching_rect" : [
						103.0,
						86.69074559211731,
						43.35259795188904,
						15.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						332.0,
						49.0,
						33.32761627435684,
						15.0
					],
					"saved_attribute_attributes" : {
						"valueof" : {
							"parameter_annotation_name" : "Output",
							"parameter_enum" : [
								"3",
								"4",
								"5",
								"6",
								"7",
								"8",
								"9",
								"10"
							],
							"parameter_longname" : "live.menu[1]",
							"parameter_mmax" : 7,
							"parameter_modmode" : 0,
							"parameter_shortname" : "live.menu",
							"parameter_type" : 2
						}
					},
					"varname" : "live.menu[1]"
				}
			},
			{
				"box" : {
					"automatic" : 1,
					"bufsize" : 48,
					"calccount" : 62,
					"id" : "obj-241",
					"maxclass" : "scope~",
					"numinlets" : 2,
					"numoutlets" : 0,
					"patching_rect" : [
						180.55556416511536,
						75.69074559211731,
						128.88889503479004,
						76.66667032241821
					],
					"presentation" : 1,
					"presentation_rect" : [
						54.0,
						7.0,
						200.0,
						72.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-14",
					"maxclass" : "panel",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						334.6820561885834,
						34.10404372215271,
						128.0,
						128.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-242",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						""
					],
					"patching_rect" : [
						160.0,
						300.0,
						92.0,
						22.0
					],
					"text" : "patcherargs 3"
				}
			},
			{
				"box" : {
					"id" : "obj-243",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [
						"int"
					],
					"patching_rect" : [
						160.0,
						332.0,
						32.0,
						22.0
					],
					"text" : "- 3"
				}
			},
			{
				"box" : {
					"fontsize" : 8.0,
					"id" : "obj-244",
					"linecount" : 2,
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						200.0,
						364.0,
						302.0,
						24.0
					],
					"presentation" : 1,
					"presentation_linecount" : 16,
					"presentation_rect" : [
						68.0,
						376.0,
						49.0,
						149.0
					],
					"text" : "Output channel comes from this bpatcher's creation argument (default 3). Channel number minus 3 = live.menu index. The menu still overrides at runtime."
				}
			},
			{
				"box" : {
					"comment" : "Global Freq set (Hz), from globaltune.js",
					"id" : "obj-50",
					"index" : 0,
					"maxclass" : "inlet",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						150.0,
						22.744699478149414,
						30.0,
						30.0
					]
				}
			},
			{
				"box" : {
					"comment" : "Drone on/off (0/1), from the Push track-below button",
					"id" : "obj-51",
					"index" : 0,
					"maxclass" : "inlet",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						200.0,
						22.744699478149414,
						30.0,
						30.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-245",
					"maxclass" : "newobj",
					"text" : "t i i",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"int",
						"int"
					],
					"patching_rect" : [
						200.0,
						60.0,
						40.0,
						22.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-246",
					"maxclass" : "message",
					"text" : "set $1",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						221.0,
						150.0,
						45.0,
						22.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-247",
					"maxclass" : "message",
					"text" : "1",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						70.0,
						150.0,
						29.5,
						22.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-248",
					"maxclass" : "outlet",
					"index" : 0,
					"numinlets" : 1,
					"numoutlets" : 0,
					"comment" : "clicked: on-screen Drone click (not set from outside)",
					"patching_rect" : [
						100.0,
						262.66667449474335,
						30.0,
						30.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-249",
					"maxclass" : "comment",
					"text" : "inlet values set the toggle silently; only a click comes out of 'clicked'",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						250.0,
						60.0,
						260.0,
						20.0
					]
				}
			}
		],
		"lines" : [
			{
				"patchline" : {
					"destination" : [
						"obj-10",
						0
					],
					"order" : 2,
					"source" : [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-2",
						0
					],
					"order" : 0,
					"source" : [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-241",
						0
					],
					"order" : 1,
					"source" : [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-242",
						0
					],
					"order" : 0,
					"source" : [
						"obj-12",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-10",
						0
					],
					"source" : [
						"obj-16",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-9",
						0
					],
					"source" : [
						"obj-2",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-16",
						0
					],
					"source" : [
						"obj-20",
						1
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-243",
						0
					],
					"source" : [
						"obj-242",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-20",
						0
					],
					"source" : [
						"obj-243",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-15",
						0
					],
					"order" : 1,
					"source" : [
						"obj-4",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-3",
						0
					],
					"order" : 0,
					"source" : [
						"obj-4",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-4",
						0
					],
					"source" : [
						"obj-50",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-7",
						0
					],
					"source" : [
						"obj-6",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-8",
						0
					],
					"source" : [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline" : {
					"source" : [
						"obj-12",
						0
					],
					"destination" : [
						"obj-247",
						0
					]
				}
			},
			{
				"patchline" : {
					"source" : [
						"obj-247",
						0
					],
					"destination" : [
						"obj-245",
						0
					]
				}
			},
			{
				"patchline" : {
					"source" : [
						"obj-51",
						0
					],
					"destination" : [
						"obj-245",
						0
					]
				}
			},
			{
				"patchline" : {
					"source" : [
						"obj-245",
						1
					],
					"destination" : [
						"obj-246",
						0
					]
				}
			},
			{
				"patchline" : {
					"source" : [
						"obj-246",
						0
					],
					"destination" : [
						"obj-6",
						0
					]
				}
			},
			{
				"patchline" : {
					"source" : [
						"obj-245",
						0
					],
					"destination" : [
						"obj-7",
						0
					]
				}
			},
			{
				"patchline" : {
					"source" : [
						"obj-6",
						0
					],
					"destination" : [
						"obj-248",
						0
					]
				}
			}
		],
		"parameters" : {
			"obj-20" : [
				"live.menu[1]",
				"live.menu",
				0
			],
			"obj-4" : [
				"live.dial[1]",
				"Gobal Freq",
				0
			],
			"obj-6" : [
				"toggle",
				"toggle",
				0
			],
			"parameterbanks" : {
				"0" : {
					"index" : 0,
					"name" : "",
					"parameters" : [
						"-",
						"-",
						"-",
						"-",
						"-",
						"-",
						"-",
						"-"
					]
				}
			},
			"inherited_shortname" : 1
		},
		"dependency_cache" : [],
		"autosave" : 0,
		"oscsendudpaddr" : "localhost"
	}
}
