character Char;
Car[] cars;
PImage building;
int timer;
int counter;
boolean alive = false;
boolean jumping = false;


void setup() {
  size(400, 400);
    cars= new Car[40];
  
  imageMode(CENTER);
  Char = new character(280);

 for (int i=0; i < cars.length; i++){
 cars[i] = new Car(); 
}

  //bleble ble
}


void draw() {
  background(255);
 for (int i=0; i < cars.length; i++){
   cars[i].moveCar();
  cars[i].drawCar();




  // Character


  Char.display();

  //character jumping action

  Char.move();



  //floor
  fill(0);
  rect(200, 400, 3000, 200);

  // Score / timer //
  counter += 1;
  if (counter ==15) {
    timer += 25;
    counter= 0;
  }


  textSize(48);
  text(timer, 40, 60);
  fill(#DE7A10);

  ///////////////////////
}


// jumping action check
}

void keyPressed() {
  if (key == ' ') {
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
