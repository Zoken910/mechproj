{
  "version": "1.2",
  "package": {
    "name": "spi_stream",
    "version": "1.0",
    "description": "spi_stream: SPI esclavo (modo 0) con la Raspberry Pi, en los dos sentidos (Paso 8).",
    "author": "Mechproj",
    "image": ""
  },
  "design": {
    "board": "alhambra-ii",
    "graph": {
      "blocks": [
        {
          "id": "a73a4ffd-494c-53c1-af85-18f36b7b387a",
          "type": "basic.input",
          "data": {
            "name": "clk",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true,
            "clock": false,
            "isParametric": false
          },
          "position": {
            "x": 0,
            "y": 0
          }
        },
        {
          "id": "78dad3e4-cc42-598c-8c09-f9df181b7227",
          "type": "basic.input",
          "data": {
            "name": "sck",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true,
            "clock": false,
            "isParametric": false
          },
          "position": {
            "x": 0,
            "y": 64
          }
        },
        {
          "id": "b6be4459-bdca-5675-8f58-c7f60143f535",
          "type": "basic.input",
          "data": {
            "name": "cs_n",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true,
            "clock": false,
            "isParametric": false
          },
          "position": {
            "x": 0,
            "y": 128
          }
        },
        {
          "id": "069cc191-99ef-508e-9faa-3303e6a981b7",
          "type": "basic.input",
          "data": {
            "name": "mosi",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true,
            "clock": false,
            "isParametric": false
          },
          "position": {
            "x": 0,
            "y": 192
          }
        },
        {
          "id": "1eac7baf-33e6-559c-9818-270e693c84ba",
          "type": "basic.input",
          "data": {
            "name": "datos",
            "range": "[191:0]",
            "pins": [
              {
                "index": "191",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "190",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "189",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "188",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "187",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "186",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "185",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "184",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "183",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "182",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "181",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "180",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "179",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "178",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "177",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "176",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "175",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "174",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "173",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "172",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "171",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "170",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "169",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "168",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "167",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "166",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "165",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "164",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "163",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "162",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "161",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "160",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "159",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "158",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "157",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "156",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "155",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "154",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "153",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "152",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "151",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "150",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "149",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "148",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "147",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "146",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "145",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "144",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "143",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "142",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "141",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "140",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "139",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "138",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "137",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "136",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "135",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "134",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "133",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "132",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "131",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "130",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "129",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "128",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "127",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "126",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "125",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "124",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "123",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "122",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "121",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "120",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "119",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "118",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "117",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "116",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "115",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "114",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "113",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "112",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "111",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "110",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "109",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "108",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "107",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "106",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "105",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "104",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "103",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "102",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "101",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "100",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "99",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "98",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "97",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "96",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "95",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "94",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "93",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "92",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "91",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "90",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "89",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "88",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "87",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "86",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "85",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "84",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "83",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "82",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "81",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "80",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "79",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "78",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "77",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "76",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "75",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "74",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "73",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "72",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "71",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "70",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "69",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "68",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "67",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "66",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "65",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "64",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "63",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "62",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "61",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "60",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "59",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "58",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "57",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "56",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "55",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "54",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "53",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "52",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "51",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "50",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "49",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "48",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "47",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "46",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "45",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "44",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "43",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "42",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "41",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "40",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "39",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "38",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "37",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "36",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "35",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "34",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "33",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "32",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "31",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "30",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "29",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "28",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "27",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "26",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "25",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "24",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "23",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "22",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "21",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "20",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "19",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "18",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "17",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "16",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "15",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "14",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "13",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "12",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "11",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "10",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "9",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "8",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "7",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "6",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "5",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "4",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "3",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "2",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "1",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true,
            "clock": false,
            "isParametric": false
          },
          "position": {
            "x": 0,
            "y": 256
          }
        },
        {
          "id": "6b731e66-5c40-5f7a-b8a1-a41805cb744d",
          "type": "basic.output",
          "data": {
            "name": "miso",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true
          },
          "position": {
            "x": 1088,
            "y": 0
          }
        },
        {
          "id": "1e1ffe3c-cc79-5a97-a99f-39563b6af10f",
          "type": "basic.output",
          "data": {
            "name": "rx0",
            "range": "[15:0]",
            "pins": [
              {
                "index": "15",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "14",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "13",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "12",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "11",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "10",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "9",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "8",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "7",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "6",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "5",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "4",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "3",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "2",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "1",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true
          },
          "position": {
            "x": 1088,
            "y": 64
          }
        },
        {
          "id": "7c48a686-8e99-587e-a81a-7fc896e01cb7",
          "type": "basic.output",
          "data": {
            "name": "rx1",
            "range": "[15:0]",
            "pins": [
              {
                "index": "15",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "14",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "13",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "12",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "11",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "10",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "9",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "8",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "7",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "6",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "5",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "4",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "3",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "2",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "1",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true
          },
          "position": {
            "x": 1088,
            "y": 128
          }
        },
        {
          "id": "c95e9089-8290-5c67-8111-7d4519960ece",
          "type": "basic.constant",
          "data": {
            "name": "PALABRAS",
            "value": "12",
            "local": false
          },
          "position": {
            "x": 296,
            "y": -168
          }
        },
        {
          "id": "71f5a78c-21a1-58a1-8a8b-ace84daeaa0e",
          "type": "basic.code",
          "data": {
            "ports": {
              "in": [
                {
                  "name": "clk"
                },
                {
                  "name": "sck"
                },
                {
                  "name": "cs_n"
                },
                {
                  "name": "mosi"
                },
                {
                  "name": "datos",
                  "range": "[191:0]",
                  "size": 192
                }
              ],
              "out": [
                {
                  "name": "miso"
                },
                {
                  "name": "rx0",
                  "range": "[15:0]",
                  "size": 16
                },
                {
                  "name": "rx1",
                  "range": "[15:0]",
                  "size": 16
                }
              ]
            },
            "params": [
              {
                "name": "PALABRAS"
              }
            ],
            "code": "// Copia de rtl/blocks/spi_stream.v: el .v manda (si cambia, correr tools/generar_icestudio.py)\nreg [15:0] rx0_q = 16'd512;\nassign rx0 = rx0_q;\nreg [15:0] rx1_q = 16'd512;\nassign rx1 = rx1_q;\n    reg [2:0] sck_s = 0, cs_s = 3'b111, mosi_s = 0;\n    always @(posedge clk) begin\n        sck_s  <= {sck_s[1:0],  sck};\n        cs_s   <= {cs_s[1:0],   cs_n};\n        mosi_s <= {mosi_s[1:0], mosi};\n    end\n    wire sck_baja = (sck_s[2:1] == 2'b10);\n    wire sck_sube = (sck_s[2:1] == 2'b01);\n    wire cs_sube  = (cs_s[2:1]  == 2'b01);\n    wire activo   = !cs_s[1];\n\n    // ---- salida hacia la Pi ----\n    reg [16*PALABRAS-1:0] sr = 0;\n    assign miso = sr[16*PALABRAS-1];                 // bit mas alto primero\n    integer i;\n    always @(posedge clk) begin\n        if (!activo)                                 // con CS en alto la foto se recarga siempre:\n            for (i = 0; i < PALABRAS; i = i + 1)     // al bajar CS el primer bit ya esta en MISO\n                sr[16*(PALABRAS-1-i) +: 16] <= datos[16*i +: 16];   // (palabra 0 hasta arriba)\n        else if (sck_baja)\n            sr <= sr << 1;                           // en modo 0 el dato cambia en la bajada\n    end\n\n    // ---- entrada desde la Pi ----\n    reg [47:0] rin = 0;\n    reg [5:0]  n   = 0;                              // bits recibidos (se detiene en 48)\n    always @(posedge clk) begin\n        if (!activo) n <= 0;                         // CS en alto: lista para la siguiente\n        else if (sck_sube && n < 48) begin           // en modo 0 se lee en la subida\n            rin <= {rin[46:0], mosi_s[1]};\n            n   <= n + 1;\n        end\n        if (cs_sube && n == 48 && rin[47:32] == 16'h5A5A) begin\n            rx0_q <= rin[31:16];\n            rx1_q <= rin[15:0];\n        end\n    end"
          },
          "position": {
            "x": 256,
            "y": 0
          },
          "size": {
            "width": 736,
            "height": 448
          }
        }
      ],
      "wires": [
        {
          "source": {
            "block": "a73a4ffd-494c-53c1-af85-18f36b7b387a",
            "port": "out"
          },
          "target": {
            "block": "71f5a78c-21a1-58a1-8a8b-ace84daeaa0e",
            "port": "clk"
          }
        },
        {
          "source": {
            "block": "78dad3e4-cc42-598c-8c09-f9df181b7227",
            "port": "out"
          },
          "target": {
            "block": "71f5a78c-21a1-58a1-8a8b-ace84daeaa0e",
            "port": "sck"
          }
        },
        {
          "source": {
            "block": "b6be4459-bdca-5675-8f58-c7f60143f535",
            "port": "out"
          },
          "target": {
            "block": "71f5a78c-21a1-58a1-8a8b-ace84daeaa0e",
            "port": "cs_n"
          }
        },
        {
          "source": {
            "block": "069cc191-99ef-508e-9faa-3303e6a981b7",
            "port": "out"
          },
          "target": {
            "block": "71f5a78c-21a1-58a1-8a8b-ace84daeaa0e",
            "port": "mosi"
          }
        },
        {
          "source": {
            "block": "1eac7baf-33e6-559c-9818-270e693c84ba",
            "port": "out"
          },
          "target": {
            "block": "71f5a78c-21a1-58a1-8a8b-ace84daeaa0e",
            "port": "datos"
          },
          "size": 192
        },
        {
          "source": {
            "block": "71f5a78c-21a1-58a1-8a8b-ace84daeaa0e",
            "port": "miso"
          },
          "target": {
            "block": "6b731e66-5c40-5f7a-b8a1-a41805cb744d",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "71f5a78c-21a1-58a1-8a8b-ace84daeaa0e",
            "port": "rx0"
          },
          "target": {
            "block": "1e1ffe3c-cc79-5a97-a99f-39563b6af10f",
            "port": "in"
          },
          "size": 16
        },
        {
          "source": {
            "block": "71f5a78c-21a1-58a1-8a8b-ace84daeaa0e",
            "port": "rx1"
          },
          "target": {
            "block": "7c48a686-8e99-587e-a81a-7fc896e01cb7",
            "port": "in"
          },
          "size": 16
        },
        {
          "source": {
            "block": "c95e9089-8290-5c67-8111-7d4519960ece",
            "port": "constant-out"
          },
          "target": {
            "block": "71f5a78c-21a1-58a1-8a8b-ace84daeaa0e",
            "port": "PALABRAS"
          }
        }
      ]
    }
  },
  "dependencies": {},
  "settings": {
    "version": 1,
    "tools": {
      "verify": {
        "override": false,
        "relaxRealToInt": false,
        "relaxIoPrimitives": false,
        "allowLogicLoops": false,
        "verilatorFlags": ""
      },
      "build": {
        "override": false,
        "yosysFlags": "",
        "nextpnrFlags": ""
      },
      "upload": {
        "override": false
      }
    }
  }
}
