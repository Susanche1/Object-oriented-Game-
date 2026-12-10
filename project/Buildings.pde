
class building {
  PVector position;
  PVector speed;
  float disp_v = 90;
  float disp_h = 60;


  building() {
    position = new PVector(random(500, 1200), random(-100, 200));
    speed = new PVector (random(-3, -5), 0);
    display();
    move();
  }


  void display() {
    rectMode(CORNER);
    //building construction
    fill(#474C55);
    rect(120+position.x, 60+position.y, 200, 400);
    fill(#2B2F39);
    rect(120+position.x, 60+position.y, 200, 10);
    fill(#474C55);
    rect(110+position.x, 50+position.y, 220, 10);
    //windows

    fill(#F2881D);
    for (int i = 0; i<4; i++) {
      rect(145 + position.x, 85 + disp_v*i + position.y, 30, 50);
      rect(145 + disp_h + position.x, 85 + disp_v*i + position.y, 30, 50);
      rect(145 + disp_h*2 + position.x, 85 + disp_v*i + position.y, 30, 50);
    }
  }
  void move() {

    position.add(speed);
    if(position.x <= -350){
    position.x = random(400, 1200);
    position.y = random(0, 200);
    
    
    
    }
    
  }
}
