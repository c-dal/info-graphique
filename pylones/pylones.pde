PShape terrain;
float ry = 0;
float eyeX = width/2.0;
float eyeY, eyeZ;
float dirX, dirY, dirZ;
float upX, upY, upZ;

void setup(){
  size(1000, 800, P3D);
  background(100);
  eyeY = width/2.;
  eyeZ = 0.; 
  dirX = width/2.0;
  dirY = height/2.0;
  dirZ = 0;
  upX = 0;
  upY = 1;
  upZ = 0;
  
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

void draw(){
  background(100);
  lights();
  
  pushMatrix();
  rotateX(PI/2);
  translate(width/2, 700, -height/3);//, 800);
  
  shape(terrain);
  grilleSimple();
  
  //(height/2.0) / tan(PI*30.0 / 180.0);

  println(eyeX);  
  popMatrix();
  
  camera(eyeX, eyeY, eyeZ, dirX, dirY, dirZ, upX, upY, upZ);
}


void keyPressed(){
    if (key == CODED) {
      if (keyCode == UP) {
          //eyeY -= dirY/2.;
          // LE CUBE IL EST BIZARRE
          eyeY += 20.;
          dirY += 20.;
      } else if (keyCode == DOWN) {
          //eyeY += dirY/2.;
      } else if (keyCode == RIGHT) {
          dirZ += 20.;
          //eyeX += dirX/2.;
      } else if (keyCode == LEFT) {
          dirZ -= 20.;
          //eyeX -= dirX/2.;
      }
    } else {
      if (key == 'u' || key == 'U') {
          dirY -= 20.;
      } else if (key == 'd' || key == 'D') {
          dirY += 20.;
      }
    }  
}
