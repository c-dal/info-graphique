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

void draw(){
  background(200);
  strokeWeight(3);
  noFill();
  translate(width/2, 3*height/4);
  rotateX(PI);
  //shape(MyPylone(300));
  shape(MyEolienne(300, 0, 0, 0));
}
