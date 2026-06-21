#!/bin/bash
llama-server --models-preset /opt/presets.ini --mlock -fa auto --host 0.0.0.0 --port 8033 -lv 3
