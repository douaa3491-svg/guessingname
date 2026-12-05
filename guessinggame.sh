#!/usr/bin/env bash
# File: guessinggame.sh

function count_files {
  ls -1A | wc -l
}

actual=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"
read guess

while [[ $guess -ne $actual ]]
do
  if [[ $guess -lt $actual ]]
  then
    echo "Too low!"
  else
    echo "Too high!"
  fi
  echo "Try again:"
  read guess
done

echo "Congratulations! You guessed correctly."
