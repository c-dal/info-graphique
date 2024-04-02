PShape terrain;
float ry = 0;
float eyeX = width/2.0;
float eyeY, eyeZ;
float dirX, dirY, dirZ;
float upX, upY, upZ;
PVector dir;

void setup(){
  size(1000, 800, P3D);
  background(100);
  eyeY = 0.;//width/2.;
  eyeZ = 0.;//700.; 
  dir = new PVector(300., 0., 0.);
  dirX = dir.x;
  dirY = dir.y;
  dirZ = dir.z;
  upX = 0;
  upY = 1;
  upZ = 0;
  
  terrain = loadShape("HYPERSIMPLE/hypersimple.obj");
}


void grilleSimple(){
  stroke(0);
  strokeWeight(1);
  float minX = -135;
  float maxX = 127;
  float minY = -158;
  float maxY = 159;
  float minZ = -202.09592;
  float maxZ =-179.59933;
  float midZ = (minZ + maxZ)/2.;
  for (float i = minX; i<=maxX; i+=25){
    for (float j= minY; j<=maxY; j+=25){
      line(i, minX, midZ, i, maxY, midZ);
      line(minX, j, midZ, maxX, j, midZ);
    }
  }
  /*
  for (int i = -w; i<=w; i+=25){
    for (int j = -h; j<=h; j+=25){
      line(i, h, -300, i, -h, -300);
      line(-w, j, -300, w, j, -300);
    }
  }
  */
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
  
  camera(eyeX, eyeY, eyeZ, dir.x, dir.y, dir.z, upX, upY, upZ);
}


void keyPressed(){
    if (key == CODED) {
      if (keyCode == UP) {
          eyeX += dir.x/50.; //= (eyeX + dirX)/10.;
          eyeY += dir.y/50.; //= (eyeY + dirY)/10.;
          eyeZ += dir.z/50.; //= (eyeZ + dirZ)/10.;
      } else if (keyCode == DOWN) {
          eyeX -= dir.x/50.; //= (eyeX - dirX)/10.;
          eyeY -= dir.y/50.; //= (eyeY - dirY)/10.;
          eyeZ -= dir.z/50.; //= (eyeZ - dirZ)/10.;
      } else if (keyCode == RIGHT) {
          dir.rotate(PI/10.);
      } else if (keyCode == LEFT) {
          dir.rotate(-PI/10.);
      }
    } else {
      if (key == 'u' || key == 'U') {
          dir.y -= 30.;
      } else if (key == 'd' || key == 'D') {
          dir.y += 30.;
      }
    }  
}
