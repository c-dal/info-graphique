void myPylone(int hauteur, float x, float y, float z){
  stroke(0);
  noFill();
  pushMatrix();
  translate(x, y, z);
  rotateX(PI/2);
  float grandeL = hauteur/8.;
  float petiteL = hauteur/30.;
  float hautTriangle = hauteur/20.;
  float petiteH = hauteur - hautTriangle;
  
  // La structure du pylône
  structure(hauteur, grandeL, petiteL, petiteH);
  
  // Les bras du pylône
  bras(petiteH, grandeL, petiteL);
  
  // La structure pour attacher les fils électriques
  attaches(grandeL, petiteH, hautTriangle, petiteL);
  attaches(-grandeL, petiteH, hautTriangle, petiteL);
  
  // Les croisillons à l'intérieur du poteau  
  croisillons(hauteur, grandeL, petiteL, petiteH);

  attaches(grandeL, petiteH, hautTriangle, petiteL);
  attaches(-grandeL, petiteH, hautTriangle, petiteL);
  
  popMatrix();
}


void structure(float hauteur, float grandeL, float petiteL, float petiteH){
  beginShape();
  vertex(-petiteL, petiteH);
  vertex(-grandeL, 0);
  vertex(grandeL,  0);
  vertex(petiteL, petiteH);
  vertex(-petiteL, petiteH);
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
