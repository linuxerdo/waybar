#! /bin/bash

artist=$(playerctl metadata --format '{{artist}}') 
title=$(playerctl metadata --format '{{title}}') 

text="$artist - $title"

max=30
if [ ${#text} -gt $max ]; then
  text="${text:0:$max}..."
fi

echo "$text"
