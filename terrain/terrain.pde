PShape terrain;
PVector dir;
PShader monProgrammeShader;

float eyeX = 0;
float eyeY, eyeZ;
float dirX, dirY, dirZ;
float upX, upY, upZ;

float minX = -135;
float maxX = 127;
float minY = -158;
float maxY = 159;
float minZ = -202.09592;
float maxZ =-179.59933;
float midZ = (minZ + maxZ)/2.;

void setup(){
  size(1000, 800, P3D);
  background(100);
  
  terrain = loadShape("HYPERSIMPLE/hypersimple.obj");
  monProgrammeShader = 
    loadShader("myFragmentShader.glsl",
               "myVertexShader.glsl"); //2//

  eyeY = 0.;
  eyeZ = -188.;
  dir = new PVector(3., 3.0, 0.);
  dirX = dir.x;
  dirY = dir.y;
  dirZ = dir.z;
  upX = 0;
  upY = 0;
  upZ = -1;
  

}


void grilleSimple(){
  stroke(0);
  strokeWeight(1);
  for (float i = minX; i<=maxX; i+=25){
    for (float j= minY; j<=maxY; j+=25){
      line(i, minY, midZ, i, maxY, midZ);
      line(minX, j, midZ, maxX, j, midZ);
    }
  }
}


void draw(){
  shader(monProgrammeShader);
  background(145., 210., 250.);
  noStroke();
  camera(eyeX, eyeY, eyeZ, eyeX+dir.x, eyeY+dir.y, eyeZ+dir.z, upX, upY, upZ);
  float fov = PI/3.0;
  float cameraZ = (height/2.0) / tan(fov/2.0);
  perspective(fov, float(width)/float(height), 
              cameraZ/100.0, cameraZ*10.0);  
  
  shape(terrain);
 // grilleSimple();
  //myPylone(1, 500, 1000, 0);
  
}


void keyPressed(){
    if (key == CODED) {
      if (keyCode == UP) {
          eyeX += dir.x/3.;
          eyeY += dir.y/3.;
          eyeZ += dir.z/3.;
      } else if (keyCode == DOWN) {
          eyeX -= dir.x/10.;
          eyeY -= dir.y/10.;
          eyeZ -= dir.z/10.;
      } else if (keyCode == RIGHT) {
          dir.rotate(PI/50.);
      } else if (keyCode == LEFT) {
          dir.rotate(-PI/50.);
      }
    } 
}
