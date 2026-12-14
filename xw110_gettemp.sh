#!/bin/bash

xmlbuf=$(curl -fsSk "http://10.0.42.32/state.xml")
echo "$(echo $xmlbuf |  cut -d '>' -f6 | cut -d '<' -f1) "
