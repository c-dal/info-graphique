PVector dir;
PShader monProgrammeShader;

PShape terrain;
PShape eolienne;
PShape pylone;

int nbPylones = 10;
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

boolean affichePylones = false;
boolean afficheEoliennes = false;

void setup(){
  size(1000, 800, P3D);
  background(100);
  
  terrain = loadShape("HYPERSIMPLE/hypersimple.obj");
  monProgrammeShader = loadShader("myFragmentShader.glsl", "myVertexShader.glsl");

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



float trouveZ(float x, float y) {
  /**
  * x : float; position en x du point à évaluer
  * y : float; position en y du point à évaluer
  * Renvoie le z du terrain le plus proche du point (x,y)
  **/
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
  /**
  * N : int; Nombre de points à évaluer
  * xd : float; position en x du premier point à évaluer
  * yd : float; position en y du premier point à évaluer
  * xa : float; position en x du dernier point à évaluer
  * ya : float; position en y du dernier point à évaluer
  * Renvoie un tableau contenant dans l'ordre des points leurs positions en z
  **/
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
  strokeWeight(2);
  float hauteur = 5;
  eolienne = MyEolienne(3*hauteur/2, fill, stroke);
  eolienne.rotateX(PI/2);
  pylone = MyPylone(hauteur);
  pylone.rotateX(PI/2);
  
  float xd = 20;
  float yd = 100;
  float xa = 40;
  float ya = -115;
  float ecartX = abs(xd-xa)/nbPylones;
  float ecartY = -abs(yd-ya)/nbPylones;
  
  if (affichePylones) {
    pushMatrix();
    affichePylones(xd, yd, ecartX, ecartY, hauteur);
    popMatrix();
  }
  
  if (afficheEoliennes) {
    pushMatrix();
    afficheEolienne(110, 90);
    popMatrix();
    pushMatrix();
    afficheEolienne(xa, ya);
    popMatrix();
    pushMatrix();
    afficheEolienne(xa+20, ya-3*ecartY);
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
    } else {
      if (key == 'm' || key == 'M') {
        eyeZ += 1.;
      } else if (key == 'd' || key == 'D') {
        eyeZ -= 1.;
      } else if (key == 'p' || key == 'P') {
        affichePylones = !affichePylones;
      } else if (key == 'e' || key == 'E') {
        afficheEoliennes = !afficheEoliennes;
      }
    }
}
