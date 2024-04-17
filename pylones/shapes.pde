PShape pylone;
PShape poteau;
PShape pale;
PShape rotor;
PShape eolienne;
int N;

void setup(){
  size(800, 600, P3D);
  background(200);
  N = 25;
}

void grilleSimple(){
  stroke(0);
  strokeWeight(5);
  stroke(255, 0, 0);
  line(-100, 0, 0, 100, 0, 0);
  stroke(0, 255, 0);
  line(0, -100, 0, 0, 100, 0);
  stroke(0, 0, 255);
  line(0, 0, -100, 0, 0, 100);
}


void draw(){
  background(200);
  translate(width/2, 3*height/4);
  rotateX(PI);
  //rotateY(PI/4);
  //grilleSimple();
  color fill = color(100);
  color stroke = color(0);
  strokeWeight(2);
  stroke(stroke);
  noFill();
  
  shape(MyPylone(300));
  //shape(MyEolienne(300, fill, stroke));
}
