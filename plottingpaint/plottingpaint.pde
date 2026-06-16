Table table;
PaintPoint[] points;


void setup() {
  size(1200, 1200);
  colorMode(HSB, 360, 100, 100, 100); // hue, saturation, brightness, alpha (i set SBA to 100 to represent percentages it just makes it easier in my head)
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
