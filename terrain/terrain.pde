PVector dir;
PShader monProgrammeShader;

PShape terrain;
PShape eolienne;
PShape pylone;

int nbPylones = 7;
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


float[][] trouveCollines() {
  // Pour pouvoir placer les éoliennes en haut des plus hautes collines (donc dans la neige haha)
  // Eventuellement rajouter un paramètre pour savoir le nombre d'éoliennes qu'on veut placer
  float[][] maxHaut = new float[3][3];
  for (int l = 0; l<maxHaut.length; l++) {
    for (int c = 0; c<maxHaut[l].length; c++) {
      maxHaut[l][c] = -500;
    }
  }
    
  for (int i = 0; i < terrain.getChildCount(); i++) {
    for (int j = 0; j < terrain.getChild(i).getVertexCount(); j++) {
      PVector v = terrain.getChild(i).getVertex(j);
      if (v.z > maxHaut[0][2]) {
        maxHaut[0][2] = v.z;
        maxHaut[0][0] = v.x;
        maxHaut[0][1] = v.y;
      } else if (v.z > maxHaut[1][2]) {
        maxHaut[1][2] = v.z;
        maxHaut[1][0] = v.x;
        maxHaut[1][1] = v.y;
      } else if (v.z > maxHaut[2][2]) {
        maxHaut[2][2] = v.z;
        maxHaut[1][0] = v.x;
        maxHaut[1][1] = v.y;
      }
    }
  }
  return maxHaut;
}


void affichePylones(float xd, float yd, float zd, float ecartX, float ecartY, float hauteur) {
  //Fonction pour dessiner les pylones et les fils qui les relient
  float grandeL = hauteur/8;
  float hautT = hauteur/20;
  float petiteH = hauteur - hautT;
  for (int p = 0; p < nbPylones; p++) {
    pushMatrix();
    float x = xd+p*ecartX;
    float y = yd+p*ecartY;
    float z = tabZ[p] + (19*hautT + 2*hautT);
    translate(x, y, tabZ[p]);
    strokeWeight(2);
    shape(pylone);
    popMatrix();
    if (p < nbPylones-1) {
      strokeWeight(1);
      float zz = tabZ[p+1] + (19*hautT + 2*hautT);
      float dist = dist(x, y, z, x+ecartX, y+ecartY, zz);
      float xgg = x + 5*grandeL/2.;
      float xg = x + 3*grandeL/2.;
      float xdtdt = x - 5*grandeL/2.;
      float xdt = x - 3*grandeL/2.;
      
      float yy = y+ecartY;
      
      // Bout gauche
      float xx = xgg+ecartX;
      beginShape();
      vertex(xgg, y, z);
      bezierVertex((xgg+xx)/2., (y+yy)/2., (z+zz)/2.-sq(dist/100.)*10., (xgg+xx)/2., (y+yy)/2., (z+zz)/2.-sq(dist/100.)*10., xx, yy, zz);
      endShape();

      // Bout droite
      xx = xdtdt+ecartX;
      beginShape();
      vertex(xdtdt, y, z);
      bezierVertex((xdtdt+xx)/2., (y+yy)/2., (z+zz)/2.-sq(dist/100.)*10., (xdtdt+xx)/2., (y+yy)/2., (z+zz)/2.-sq(dist/100.)*10., xx, yy, zz);
      endShape();     
      
      // Milieu gauche
      xx = xg+ecartX;
      beginShape();
      vertex(xg, y, z);
      bezierVertex((xg+xx)/2., (y+yy)/2., (z+zz)/2.-sq(dist/100.)*10., (xg+xx)/2., (y+yy)/2., (z+zz)/2.-sq(dist/100.)*10., xx, yy, zz);
      endShape();
      
      // Milieu droite
      xx = xdt+ecartX;
      beginShape();
      vertex(xdt, y, z);
      bezierVertex((xdt+xx)/2., (y+yy)/2., (z+zz)/2.-sq(dist/100.)*10., (xdt+xx)/2., (y+yy)/2., (z+zz)/2.-sq(dist/100.)*10., xx, yy, zz);
      endShape();
    }
  }
}


void afficheEolienne(float x, float y) {
  //Fonction pour dessiner les eoliennes aux coordonnées souhaitées
  translate(x, y, trouveZ(x, y));
  strokeWeight(2);
  shape(eolienne);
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
  float zd = tabZ[0];
  float xa = 40;
  float ya = -115;
  float za = tabZ[nbPylones-1];
  float ecartX = abs(xd-xa)/nbPylones;
  float ecartY = -abs(yd-ya)/nbPylones;
  
  if (affichePylones) {
    pushMatrix();
    affichePylones(xd, yd, zd, ecartX, ecartY, hauteur);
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
