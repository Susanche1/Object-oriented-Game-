character Char;
Car[] cars;
PImage building;
building[] Buildings;
PVector B_Pos;
int timer;
int counter;
boolean isAlive = false;
boolean jumping = false;


void setup() {
  size(400, 400);
  cars= new Car[1];      //car constructor

  imageMode(CENTER);
  Char = new character(280);

  for (int i = 0; i < cars.length; i++) {
    cars[i] = new Car();
    cars[i].setRandomCarColor();
  }
  // buildings constructor
  Buildings = new building[8];
  for (int x = 0; x < 8; x++) {
    Buildings[x] = new building();
  }
}


void draw() {
  background(255);
  // ACTUAL GAME

  if (isAlive == true) {
    // sky
    rectMode(CORNER);
    noStroke();
    fill(#83C7FA);
    rect(0, 220, 400, 400);
    fill(#6E9FDE);
    rect(0, 120, 400, 110);
    fill(#5778BC);
    rect(0, 0, 400, 120);

    //display buildings
    for (int i = 0; i< 8; i++) {
      Buildings[i].display();
      Buildings[i].move();
    }
    // call for cars
    for (int i=0; i < cars.length; i++) {
      cars[i].moveCar();
      cars[i].drawCar();
    }



    // Character


    Char.display();

    //character jumping action

    Char.move();



    //floor
    fill(#1D1D2E);
    rect(200, 400, 3000, 200);

    // Score / timer //  // the counter makes it so that the timer only increases every 15 franes, creating a more retro incremental score
    counter += 1;
    if (counter ==15) {
      timer += 25;
      counter= 0;
    }


    textSize(48);
    text(timer, 40, 60);
    fill(#DE7A10);

     //check for hitbox
  if (isCarHitting() == true) {
    isAlive = false;
    timer=0;
    counter = 0;
    cars[0].Pos_Car.x = 1000;
  }

    ///////////////////////
  } else {         //death state
    background(180);

    textSize(48);
    text("press space", 10, 200);
  }
}

// jumping action check


void keyPressed() {
  if (key == ' ') {

    // game start

    isAlive = true;




    if (Char.Pos_C.y < 280 || Char.Pos_C.y > 150) {
      Char.jumping = true;
    } else {
      Char.jumping = false;
    }
  }
}
void keyReleased() {

  if (key == ' ') {

    Char.jumping = false;
  }
}

boolean isCarHitting() {




   for (int i = 0; i < cars.length; i++) {

    if (Char.Pos_C.x + 20 > cars[i].Pos_Car.x - 30 &&
      Char.Pos_C.x - 20 < cars[i].Pos_Car.x + 30 &&
      Char.Pos_C.y + 20 > cars[i].Pos_Car.y - 20 &&
     Char.Pos_C.y - 20 < cars[i].Pos_Car.y) {



      return true;
    }
  }

  return false;
}
