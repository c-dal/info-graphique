PShape terrain;
float ry = 0;

void setup(){
  size(1000, 1000, P3D);
  background(100);
  
  terrain = loadShape("HYPERSIMPLE/hypersimple.obj");
}

void grilleSimple(){
  stroke(0);
  strokeWeight(1);
  int w = width/2;
  int h = 3*height/4;
  for (int i = -w; i<=w; i+=25){
    for (int j = -h; j<=h; j+=25){
      line(i, h, -300, i, -h, -300);
      line(-w, j, -300, w, j, -300);
    }
  }
}

void setCamera(){
  float eyeX, eyeY, eyeZ;
  float dirX, dirY, dirZ;
  float upX, upY, upZ;
  eyeX = width/2.0;
  eyeY = 0.;
  eyeZ = 0.; //(height/2.0) / tan(PI*30.0 / 180.0);
  camera(eyeX, eyeY, eyeZ, width/2.0, height/2.0, 0, 0, 1, 0);
}

void draw(){
  background(100);
  lights();
  
  pushMatrix();
  rotateX(PI/2);
  translate(width/2, 700, -height/3);//, 800);
  
  shape(terrain);
  grilleSimple();
  
  //La caméra est trop bizarre, cf feuille pour voir le repère 
  float eyeX, eyeY, eyeZ;
  float dirX, dirY, dirZ;
  float upX, upY, upZ;
  eyeX = width/2.0;
  eyeY = 0.;
  eyeZ = 0.; //(height/2.0) / tan(PI*30.0 / 180.0);
  camera(eyeX, eyeY, eyeZ, width/2.0, height/2.0, 0, 0, 1, 0);
  
  popMatrix();
}
