class Car{
  PVector Pos_Car;
  PVector Vel_Car;
  color carColor;
  float size = 80;
Car(){
Pos_Car = new PVector(500,280);
Vel_Car = new PVector(-5,0);


}

void setRandomCarColor() {
carColor = color(random(255),random(255),random(255));
}


void drawCar(){
 fill(carColor);
 rectMode(CENTER);
  rect(Pos_Car.x, Pos_Car.y, 80, 15);
  rect(Pos_Car.x, Pos_Car.y-10, 60, 20);

}
void moveCar(){ 

  Pos_Car.x += Vel_Car.x;
if( Pos_Car.x <= -30){
  Pos_Car.x = 450;
  Vel_Car.x = random(-5,-22);
carColor = color(random(255),random(255),random(255));

}

}
}
