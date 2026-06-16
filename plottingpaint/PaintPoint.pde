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
    float hue = map(valence, -1, 1, 0, 120); //0 is red for neg, 120 is green for pos
    float arousal_normalized = map(arousal, -1, 1, 0, 1);
    float saturation = 10 + 90 * pow(arousal_normalized, 3);
    float alpha = 5 + 30 * pow(arousal_normalized, 2); //min is 10 so theres at least some colour
    fill(hue,saturation,100,alpha);
    ellipse(x,y,3,3);
  }
}
