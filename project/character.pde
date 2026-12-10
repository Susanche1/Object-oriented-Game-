class character {
  PVector Pos_C;
  PVector acc;
  PVector Vel_C;
  float jump;
  float jumpStrength = -15;
  float gravity = 5;
  boolean jumping = false;


  // Character constructor


  character(float y) {
    Pos_C = new PVector(width/2, y);
    Vel_C = new PVector(0, 0);
    gravity = 0.15;
    acc = new PVector(0, 0);
    
    
   
  }

  // Character display
  void display() {
    fill(20,200,65);
    rectMode(CENTER);
    rect(width/2, Pos_C.y, 40, 40);
  }

  // Jumping

  void move() {

    if (jumping == true && Pos_C.y > 260) {
    jump = jumpStrength;
  } else {
    jump = 0;
  }

  acc = new PVector(0, gravity + jump);

  Vel_C.add(acc);
  Vel_C.limit(5);

  Pos_C.add(Vel_C);

  // Keep character in its horizontal lane
  Pos_C.x = width/2;

  // Keeps character above the floor
  if (Pos_C.y > 280) {
    Pos_C.y = 280;
    Vel_C.y = 0;
  }
  }
}
