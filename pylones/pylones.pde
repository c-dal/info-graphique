PShape pylone;
PShape poteau;
PShape pale;
PShape rotor;
PShape eolienne;
int N;

/*
void setup(){
  size(800, 600, P3D);
  background(200);
  eolienne = createShape(GROUP);
  N = 25;
}
*/

void myPylone(int hauteur){
  int grandeL = hauteur/8;
  int petiteL = hauteur/30;
  int hautTriangle = hauteur/20;
  int petiteH = hauteur - hautTriangle;
  
  // La structure du pylône
  structure(hauteur, grandeL, petiteL, petiteH);
  
  // Les bras du pylône
  bras(petiteH, grandeL, petiteL);
  
  // La structure pour attacher les fils électriques
  attaches(grandeL, petiteH, hautTriangle, petiteL);
  attaches(-grandeL, petiteH, hautTriangle, petiteL);
  
  // Les croisillons à l'intérieur du poteau  
  croisillons(300, grandeL, petiteL, petiteH);

  attaches(grandeL, petiteH, hautTriangle, petiteL);
  attaches(-grandeL, petiteH, hautTriangle, petiteL);

}


void structure(float hauteur, float grandeL, float petiteL, float petiteH){
  beginShape();
  vertex(-petiteL, petiteH, 0);
  vertex(-grandeL, 0, 0);
  vertex(grandeL,  0, 0);
  vertex(petiteL, petiteH, 0);
  vertex(-petiteL, petiteH, 0);
  endShape();

  // Le petit triangle en haut du pylone
  beginShape();
  vertex(petiteL, petiteH);
  vertex(0, hauteur);
  vertex(-petiteL, petiteH);
  endShape();
}


void bras(float petiteH, float grandeL, float petiteL){
  float y3 = 4.*petiteH/5.;
  float hypothenuse = sqrt(pow(petiteH,2) + pow(grandeL, 2));
  float x3 = grandeL * (hypothenuse-y3)/hypothenuse + 3.*petiteL/4.;
  // La barre horizontale et les bras en haut du pylône
  beginShape();
  vertex(-3*grandeL, petiteH);
  vertex(3*grandeL, petiteH);
  vertex(3.*grandeL/2., petiteH);
  vertex(x3, y3);
  vertex(3.*grandeL/2., petiteH);
  vertex(-3.*grandeL/2., petiteH);
  vertex(-x3, y3);
  endShape();
}


void attaches(float grandeL, float petiteH, float hautTriangle, float petiteL) {
  beginShape();
  vertex(3.*grandeL/2., petiteH);
  vertex(3.*grandeL/2., petiteH + 2.*hautTriangle);
  vertex(3.*grandeL/2., petiteH);
  endShape();
  
  beginShape();
  vertex(3.*grandeL/2. - petiteL, petiteH + hautTriangle/2.);
  vertex(3.*grandeL/2. + petiteL, petiteH + hautTriangle/2.);
  vertex(3.*grandeL/2. - petiteL, petiteH + hautTriangle/2.);
  endShape();  
  
  beginShape();
  vertex(3.*grandeL/2. - petiteL, petiteH + hautTriangle);
  vertex(3.*grandeL/2. + petiteL, petiteH + hautTriangle);
  vertex(3.*grandeL/2. - petiteL, petiteH + hautTriangle);
  endShape();
  
  beginShape();
  vertex(3.*grandeL/2. - petiteL, petiteH + 3.*hautTriangle/2.);
  vertex(3.*grandeL/2. + petiteL, petiteH + 3.*hautTriangle/2.);
  vertex(3.*grandeL/2. - petiteL, petiteH + 3.*hautTriangle/2.);
  endShape();
  
  beginShape();
  vertex(5.*grandeL/2., petiteH);
  vertex(5.*grandeL/2., petiteH + 2.*hautTriangle);
  vertex(5.*grandeL/2., petiteH);
  endShape();
   
  beginShape();
  vertex(5.*grandeL/2. - petiteL, petiteH + hautTriangle/2.);
  vertex(5.*grandeL/2. + petiteL, petiteH + hautTriangle/2.);
  vertex(5.*grandeL/2. - petiteL, petiteH + hautTriangle/2.);
  endShape();  
  
  beginShape();
  vertex(5.*grandeL/2. - petiteL, petiteH + hautTriangle);
  vertex(5.*grandeL/2. + petiteL, petiteH + hautTriangle);
  vertex(5.*grandeL/2. - petiteL, petiteH + hautTriangle);
  endShape();
  
  beginShape();
  vertex(5.*grandeL/2. - petiteL, petiteH + 3.*hautTriangle/2.);
  vertex(5.*grandeL/2. + petiteL, petiteH + 3.*hautTriangle/2.);
  vertex(5.*grandeL/2. - petiteL, petiteH + 3.*hautTriangle/2.);
  endShape();
}


void croisillons(float hauteur, float grandeL, float petiteL, float petiteH) {
  float y0 = 0.;
  float y1 = petiteH/3.;
  float y2 = 3.*petiteH/5.;
  float y3 = 4.*petiteH/5.;
  float y4 = petiteH;
  
  float hypothenuse = sqrt(pow(petiteH,2) + pow(grandeL, 2));
  
  float x0 = grandeL;
  float x1 = grandeL * (hypothenuse-y1)/hypothenuse + petiteL/3.;
  float x2 = grandeL * (hypothenuse-y2)/hypothenuse + petiteL/2.;
  float x3 = grandeL * (hypothenuse-y3)/hypothenuse + 3.*petiteL/4.;
  float x4 = petiteL;
  
  beginShape();
  vertex(-x0, y0);
  vertex(x1, y1);
  vertex(-x2, y2);
  vertex(x3, y3);
  vertex(-x4, y4);
  endShape();
  
  beginShape();
  vertex(x4, y4);
  vertex(-x3, y3);
  vertex(x2, y2);
  vertex(-x1, y1);
  vertex(x0, 0);
  endShape();
}

void draw(){
  background(200);
  strokeWeight(3);
  noFill();
  translate(width/2, 3*height/4);
  rotateX(PI);
  myPylone(300);
  
}
