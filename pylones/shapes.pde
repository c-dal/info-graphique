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
  
  background(250);
  translate(width/2, 3*height/4+100);
  rotateX(PI);
  //grilleSimple();
  color fill = color(100);
  color stroke = color(0);
  strokeWeight(2);
  stroke(stroke);
  noFill();
  
  shape(MyPylone(100));
  //shape(MyEolienne(300, fill, stroke));
  shape(filAttache(0, 0, 100, 0, 100));
  /*
  PShape f1 = fil(0, 50, 100, 50);
  f1.setStroke(color(255,0,0));
  shape(f1);
  
  PShape f2 = fil(0, 200, 50, 200);
  f2.setStroke(color(0,255,0));
  shape(f2);
  */
}
