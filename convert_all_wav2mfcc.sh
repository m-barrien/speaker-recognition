#!/bin/bash

#Load all files in the input directory
# and convert them to MFCC format using ./bin/wav2mfcc-json
# The output files will be saved in the output directory provided
# by the user
# Usage: ./convert_all_wav2mfcc.sh <input_dir> <output_dir>
# Example: ./convert_all_wav2mfcc.sh /path/to/input/dir /path/to/output/dir

# Check if the correct number of arguments is provided
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <input_dir> <output_dir>"
    exit 1
fi
# Get the input and output directories from the command line arguments
input_dir=$1
output_dir=$2
# Create the output directory if it doesn't exist
mkdir -p "$output_dir"
# Loop through all the .wav files in the input directory
for file in "$input_dir"/*.wav; do
    # Check if the file exists
    if [ ! -f "$file" ]; then
        echo "No .wav files found in $input_dir"
        exit 1
    fi
    # Get the base name of the file (without the directory and extension)
    base_name=$(basename "$file" .wav)
    # Convert the .wav file to MFCC format using ./bin/wav2mfcc-json
    ./bin/wav2mfcc-json "$file" > "$output_dir/$base_name.json"
done