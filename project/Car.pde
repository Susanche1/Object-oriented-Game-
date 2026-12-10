class Car{
  PVector Pos_Car;
  PVector Vel_Car;
  color carColor
Car(){
Pos_Car = new PVector(500,500);
Vel_Car = new PVector(-5,0);


}

void setRandomCarColor() {
carColor = color(random(255),random(255),random(255));
}


void drawCar(){
 fill(carColor);
  rect(Pos_Car.x, Pos_Car.y, 80, 15);
  rect(Pos_Car.x, Pos_Car.y-10, 60, 20);

}


}
