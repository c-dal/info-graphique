PShape terrain;
float ry = 0;

void setup(){
  size(1000, 1000, P3D);
  background(0);
 
  terrain = loadShape("HYPERSIMPLE/hypersimple.obj");
}

void draw(){
  background(0);
  lights();
  
  translate(width/2, height/2 + 100);
  rotateZ(PI);
  rotateY(PI);
  shape(terrain);
 
}
