import csv
import torch
from transformers import AutoTokenizer
from transformers import AutoModelForSequenceClassification

tokenizer = AutoTokenizer.from_pretrained(
    "Mavdol/NPC-Valence-Arousal-Prediction"
)

model = AutoModelForSequenceClassification.from_pretrained(
    "Mavdol/NPC-Valence-Arousal-Prediction"
)

model.eval()

BATCH_SIZE = 512

texts = []

with open("output.csv", encoding="utf-8") as f:
    reader = csv.reader(f)

    for row in reader:
        if row:
            texts.append(row[0])

print(f"Loaded {len(texts)} lines")

with open("points.csv", "w", newline="", encoding="utf-8") as outfile:

    writer = csv.writer(outfile)
    writer.writerow(["valence", "arousal"])

    for i in range(0, len(texts), BATCH_SIZE):

        batch = texts[i:i + BATCH_SIZE]

        inputs = tokenizer(
            batch,
            padding=True,
            truncation=True,
            max_length=512,
            return_tensors="pt"
        )

        with torch.no_grad():
            outputs = model(**inputs)

        predictions = outputs.logits.tolist()

        for valence, arousal in predictions:
            writer.writerow([valence, arousal])

        print(
            f"Processed {min(i + BATCH_SIZE, len(texts))}/{len(texts)}"
        )

print("Done.")