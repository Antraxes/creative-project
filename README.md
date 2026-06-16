### Creative Project

- Essay included as part of repository

#### Initial Thoughts

- I want to create something related to queerness
- Maybe make it relate to bias or representation
- I think a lot of what makes queer people different from non-queers is to do with language and culture
- Identity is to do with performance and how that performance is viewed by those around you such as the way a person speaks or acts
- their morals and values, the things they enjoy or dislike etc. are personal, and is also part of their own internal identity. so the big question is what makes someone queer, truly? Difficult to answer that and it might be too philosphical. It's the equivalent of asking what makes someone a woman in terms of complexity and nuance.
- could I use text based AI/ML to create a "queer AI" or chatbot? how would I identify what it produces as queer?
- Maybe I could compare a non-queer chatbot to a queer chatbot and discuss the meaning of queerness using this as a medium to display perception of queerness
- See if it possible to train AI on voices, maybe I could use that as an idea too.
- queering the dataset

#### Refining previous thoughts

- Train a model on non-queer media, and queer media, and analyse the difference

- Could be based on queer literature vs non-queer literature. Look for datasets or free books perhaps. Maybe I ask the bot to produce a love poem, and compare the two?

- Could be based on audio/videos? I could identify what makes someone "sound" queer, and how the lack of that "sound" is what denotes straightness/cisness

- Oral history of queer people? See if there are transcripts of interviews or anything similar
https://hollisarchives.lib.harvard.edu/catalog/wid00003 - this provided a csv containing interviews, between 2002-2015, with queer people involved with ACT UP, an activist org which originated in NYC late in the 1980s in respone to the AIDS epidemic and crisis
ACT UP Oral History Project digital collection [electronic resource]: coordinated by Jim Hubbard and Sarah Schulman. New York: ACT UP Oral History Project, 2002-2015. Widener Library, Harvard University.

- https://github.com/kwaldenphd/Trans-Oral-History this repository contains plain text files for interview transcripts as part of The Tretter Transgender Oral History Project (TTOHP) at the University of Minnesota Libraries

To start with I will extract the info provided in the files and convert the interviews into a csv file
- My initial idea was to use LLM chatbots. I wanted to ask the chatbot a series of questions such as "Describe a family." or "What can cause emotional anguish." I would them finetune the chatbot by feeding it the interviews I found, and then ask the same questions again.
This doesnt feel "artistic" enough for me and just sounds more like a tool to show how a LLM can change

I want to use these interviews in a way that the emotions of the interviewees are displayed to the observer.
See if there is any ML/AI that can detect emotions from text
- https://github.com/cjhutto/vadersentiment - VADER can convert text into "how positive" it scores between 0 and 1

To start with, I could not figure out how to use ML/AI tools in jupyter and so I used chatGPT provide me with this start code. From this, I would be able to start with my idea. 

![alt text](image.png)

I also coded a python script that reads each text file in the cleaned-txt folder and outputs it to output.csv
```python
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
```


Since it produced the result I wanted, I asked ChatGPT to write some code that could make use of these results. I then adapted the jupyter code to use the lines in output.csv to generate a valence value which denotes level of positive from -1 to 1. It also uses a machine learning emotion classification model (found here: https://huggingface.co/j-hartmann/emotion-english-distilroberta-base) to provide an arousal score for each line, which is the intensity of the emotion as a score between 0 and 1.

Jochen Hartmann, "Emotion English DistilRoBERTa-base". https://huggingface.co/j-hartmann/emotion-english-distilroberta-base/, 2022.


I have since discovered that the emotion classification model was not creating an "arousal" score, but a confidence score. It outputs one of five emotions as a string, and the provides a score between 0 and 1 of how confident it was with its result. It produced a pretty image though (the image was achieved by plotting valence by arousal in an x,y coordinate system within Processing):
![confidence not arousal](image-1.png)

I have since scrapped the use of VADER and Emotion English DistilRoBERTa-base by Jochen Hartmann, and I am instead using https://huggingface.co/Mavdol/NPC-Valence-Arousal-Prediction


I asked chatGPT to rewrite the code and after fixing a few errors, such as the ONNX version of the model being used instead of the normal one (because I selected the wrong one on hugging face), I managed to produce a CSV file containing valence and arousal for each interview line. I tested these lines against the random lines in the interviews fed manually to the model, and they matched with their corresponding line in the csv file.

I forgot to switch the arousal to be -1 to 1 again instead of 0-1 from when I was using the Emotion English DistilRoBERTa-base , meaning some of the point were off screen

![arousal only set to 0-1](image-2.png)

This is how it looked after fixing it

![full transcripts](image-3.png)

All of the coding done in processing was created by me

```processing
Table table;
PaintPoint[] points;

void setup() {
  size(1200, 1200);
  colorMode(HSB, 360, 100, 100, 100); // hue, saturation, brightness, alpha
  noStroke();
  
  table = loadTable("points.csv", "header");
  points = new PaintPoint[table.getRowCount()];
  
  background(0);
  int i = 0;
  for (TableRow row : table.rows()) {
    float valence = row.getFloat("valence");
    float arousal = row.getFloat("arousal");
    points[i] = new PaintPoint(valence, arousal);
    i++;
  }
  
  for (PaintPoint point : points) {
    point.display();
  }
}
class PaintPoint {
  
  float valence; // level of positivity from -1 to 1
  float arousal; // level of intensity from 0 to 1
  
  PaintPoint(float _valence, float _arousal) {
    valence = _valence;
    arousal = _arousal;
  }
  
  void display() {
    float x = map(valence, -1, 1, 0, width);
    float y = map(arousal, -1, 1, height, 0);
    float hue = map(valence, -1, 1, 0, 120); //0 is red for negative, 120 is green for pos
    float saturation = map(arousal, -1, 1, 10, 100); //min is 10 so theres at least some colour
    fill(hue,saturation,100,15);
    ellipse(x,y,3,3);
  }
}
```
Changed code so I removed the interviewers transcripts from the plot 
```Processing
Table table;
PaintPoint[] points;


void setup() {
  size(1200, 1200);
  colorMode(HSB, 360, 100, 100, 100); // hue, saturation, brightness, alpha
  noStroke();
  
  table = loadTable("points.csv", "header");
  points = new PaintPoint[(table.getRowCount()/2)];
  
  background(0);
  
  int i = 0;
  int row_num = 0; // tracking rows seperately to prevent out of bounds
  
  for (TableRow row : table.rows()) {
    if (row_num % 2 != 0) { // all 
      float valence = row.getFloat("valence");
      float arousal = row.getFloat("arousal");
      points[i] = new PaintPoint(valence, arousal);
      i++;
    }
    row_num++;

  }
  
  for (PaintPoint point : points) {
    point.display();
  }
}
```
![interviewees only](image-4.png)
changed it again so that only the interviewer's lines are included
```Processing
Table table;
PaintPoint[] points;


void setup() {
  size(1200, 1200);
  colorMode(HSB, 360, 100, 100, 100); // hue, saturation, brightness, alpha
  noStroke();
  
  table = loadTable("points.csv", "header");
  points = new PaintPoint[(table.getRowCount()/2)+1];
  
  background(0);
  
  int i = 0;
  int row_num = 0;
  
  for (TableRow row : table.rows()) {
    if (row_num % 2 == 0) {
      float valence = row.getFloat("valence");
      float arousal = row.getFloat("arousal");
      points[i] = new PaintPoint(valence, arousal);
      i++;
    }
    row_num++;

  }
  
  for (PaintPoint point : points) {
    point.display();
  }
}
```
![interviewer lines only](image-5.png)