#!/bin/bash
llama-server -m ./gpt-oss-20b-GGUF/gpt-oss-20b-mxfp4.gguf  --ctx-size 0 --jinja -b 4096 -ub 4096 -ngl 99 -fa auto --host 0.0.0.0 --port 8033
