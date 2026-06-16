// IGNORE THIS - THIS WAS FOR A FLOW FIELD BUT IT LOOKED BAD
//class PaintParticle {
  
//  float x;
//  float y;
  
//  PaintParticle(float _x, float _y) {
//    x = _x;
//    y = _y;
//  }
  
//  void update() {
//    int grid_pos_col = int(map(x, 0, width, 0, 99));
//    int grid_pos_row = int(map(y, 0, height, 0, 99));
    
//    PVector cell_direction = flow_field[grid_pos_col][grid_pos_row];
    
//    float prev_x = x;
//    float prev_y = y;
    
//    x += cell_direction.x;
//    y += cell_direction.y;
    
    
//    boolean is_wrapped = false;
    
//    if (x < 0) {
//      x = width; 
//      is_wrapped = true;
//    };
//    if (x > width) { 
//      x = 0; 
//      is_wrapped = true;
//    };
//    if (y < 0) { 
//      y = height; 
//      is_wrapped = true;
//    };
//    if (y > height) {
//      y = 0; 
//      is_wrapped = true;
//    };
    
//    stroke(255, 5);
//    if(!is_wrapped) {
//      line(prev_x,prev_y,x,y);
//    }
//  }
  
//}
