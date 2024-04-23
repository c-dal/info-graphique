PVector dir;
PShader monProgrammeShader;

PShape terrain;
PShape eolienne;
PShape pylone;

int nbPylones = 15;
float[] tabZ;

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
float midX = (minX + maxX)/2.;
float midY = (minY + maxY)/2.;
float midZ = (minZ + maxZ)/2.;

void setup(){
  size(1000, 800, P3D);
  background(100);
  
  terrain = loadShape("HYPERSIMPLE/hypersimple.obj");
  monProgrammeShader = 
    loadShader("myFragmentShader.glsl",
               "myVertexShader.glsl");

  eyeY = 0.;
  eyeZ = -188.;
  dir = new PVector(3., 3.0, 0.);
  dirX = dir.x;
  dirY = dir.y;
  dirZ = dir.z;
  upX = 0;
  upY = 0;
  upZ = -1;
  
  tabZ = trouveTousZ(nbPylones, 20, 100, 40, -115);
}


void grilleSimple(){
  stroke(0);
  strokeWeight(5);
  stroke(255, 0, 0);
  line(2*minX, midY, midZ, 2*maxX, midY, midZ);
  stroke(0, 255, 0);
  line(midX, 2*minY, midZ, midX, 2*maxY, midZ);
  stroke(0, 0, 255);
  line(midX, midY, 2*minZ, midX, midY, 100);
}


float trouveZ(float x, float y) {
  float minDist = 1000;
  float minZ = -195;
  for (int i = 0; i < terrain.getChildCount(); i++) {
    for (int j = 0; j < terrain.getChild(i).getVertexCount(); j++) {
      PVector v = terrain.getChild(i).getVertex(j);
      float dist = dist(x, y, v.x, v.y);
      if (dist < minDist) {
        minDist = dist;
        minZ = v.z;
      }
    }
  }
  return minZ;
}


float[] trouveTousZ(int N, float xd, float yd, float xa, float ya) {
  float distTot = dist(xd, yd, xa, ya);
  float ecartX = abs(xd-xa)/nbPylones;
  float ecartY = abs(yd-ya)/nbPylones;
  
  float[] tabZ = new float[N];

  for (int k = 0; k < nbPylones; k++) {
    float x = k*ecartX;
    float y = -k*ecartY;
    float z = trouveZ(xd+x, yd+y);
    tabZ[k] = z;
  }
  
  return tabZ;
}


void draw(){
  shader(monProgrammeShader);
  background(145., 210., 250.);
  camera(eyeX, eyeY, eyeZ, eyeX+dir.x, eyeY+dir.y, eyeZ+dir.z, upX, upY, upZ);
  float fov = PI/3.0;
  float cameraZ = (height/2.0) / tan(fov/2.0);
  perspective(fov, float(width)/float(height), 
              cameraZ/100.0, cameraZ*10.0);  
  shape(terrain);
  resetShader();
  grilleSimple();
  
  color fill = color(230);
  color stroke = color(0, 8);
  noFill();
  stroke(0);
  strokeWeight(1);
  float hauteur = 3;
  eolienne = MyEolienne(hauteur, fill, stroke);
  pylone = MyPylone(hauteur);
  pylone.rotateX(PI/2);
  
  float xd = 20;
  float yd = 100;
  float xa = 40;
  float ya = -115;
  float ecartX = abs(xd-xa)/nbPylones;
  float ecartY = abs(yd-ya)/nbPylones;
  
  for (int p = 0; p < nbPylones; p++) {
    pushMatrix();
    translate(xd+p*ecartX, yd-p*ecartY, tabZ[p]);
    shape(pylone);
    if (p>=1) {
      shape(filAttache(0, 0, 0, -ecartX, ecartY, -tabZ[p-1], hauteur));
    }
    popMatrix();
  }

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
