from pathlib import Path
import csv

transcript_folder = Path("cleaned-txt")

def convert_all_transcripts(folder):
    lines = []

    for file in folder.glob("*.txt"):
        # https://stackoverflow.com/questions/14674275/skip-first-linefield-in-loop-using-csv-file
        with open(file, encoding="utf-8", errors="replace") as f: 
            transcript_lines = [line.rstrip() for line in f][3:]  # skip first 3 lines

        lines.extend(transcript_lines)

    return lines


lines = convert_all_transcripts(transcript_folder)

with open("output.csv", "w", newline="", encoding="utf-8") as csvfile:
    writer = csv.writer(csvfile)

    for line in lines:
        writer.writerow([line])

