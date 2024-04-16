PShape structure(float grandeL, float petiteL, float petiteH){
  PShape shape = createShape();
  shape.beginShape();
  
  shape.vertex(-petiteL, petiteH, 0);
  shape.vertex(-grandeL, 0, 0);
  shape.vertex(grandeL,  0, 0);
  shape.vertex(petiteL, petiteH, 0);
  shape.vertex(-petiteL, petiteH, 0);
  
  shape.endShape();
  
  return shape;
}

PShape pyramide(float hauteur, float petiteL, float petiteH){
  // Le petit triangle en haut du pylone
  PShape shape = createShape();
  shape.beginShape();
  
  shape.vertex(petiteL, petiteH);
  shape.vertex(0, hauteur);
  shape.vertex(-petiteL, petiteH);
  
  shape.endShape();
  
  return shape;
}

PShape bras(float petiteH, float grandeL, float petiteL){
  float y3 = 4.*petiteH/5.;
  float hypothenuse = sqrt(pow(petiteH,2) + pow(grandeL, 2));
  float x3 = grandeL * (hypothenuse-y3)/hypothenuse + 3.*petiteL/4.;
  
  // La barre horizontale et les bras en haut du pylône
  PShape shape = createShape();
  shape.beginShape();
  
  shape.vertex(-3*grandeL, petiteH);
  shape.vertex(3*grandeL, petiteH);
  shape.vertex(3.*grandeL/2., petiteH);
  shape.vertex(x3, y3);
  shape.vertex(3.*grandeL/2., petiteH);
  shape.vertex(-3.*grandeL/2., petiteH);
  shape.vertex(-x3, y3);
  
  shape.endShape();
  
  return shape;
}

PShape attaches(float grandeL, float petiteH, float hautTriangle, float petiteL) {
  PShape shape = createShape(GROUP);
  
  PShape s1 = createShape();
  s1.beginShape();
  s1.vertex(3.*grandeL/2., petiteH);
  s1.vertex(3.*grandeL/2., petiteH + 2.*hautTriangle);
  s1.vertex(3.*grandeL/2., petiteH);
  s1.endShape();
  
  PShape s2 = createShape();
  s2.beginShape();
  s2.vertex(3.*grandeL/2. - petiteL, petiteH + hautTriangle/2.);
  s2.vertex(3.*grandeL/2. + petiteL, petiteH + hautTriangle/2.);
  s2.vertex(3.*grandeL/2. - petiteL, petiteH + hautTriangle/2.);
  s2.endShape();  
  
  PShape s3 = createShape();
  s3.beginShape();
  s3.vertex(3.*grandeL/2. - petiteL, petiteH + hautTriangle);
  s3.vertex(3.*grandeL/2. + petiteL, petiteH + hautTriangle);
  s3.vertex(3.*grandeL/2. - petiteL, petiteH + hautTriangle);
  s3.endShape();
  
  PShape s4 = createShape();
  s4.beginShape();
  s4.vertex(3.*grandeL/2. - petiteL, petiteH + 3.*hautTriangle/2.);
  s4.vertex(3.*grandeL/2. + petiteL, petiteH + 3.*hautTriangle/2.);
  s4.vertex(3.*grandeL/2. - petiteL, petiteH + 3.*hautTriangle/2.);
  s4.endShape();
  
  PShape s5 = createShape();
  s5.beginShape();
  s5.vertex(5.*grandeL/2., petiteH);
  s5.vertex(5.*grandeL/2., petiteH + 2.*hautTriangle);
  s5.vertex(5.*grandeL/2., petiteH);
  s5.endShape();
  
  PShape s6 = createShape();
  s6.beginShape();
  s6.vertex(5.*grandeL/2. - petiteL, petiteH + hautTriangle/2.);
  s6.vertex(5.*grandeL/2. + petiteL, petiteH + hautTriangle/2.);
  s6.vertex(5.*grandeL/2. - petiteL, petiteH + hautTriangle/2.);
  s6.endShape();  
  
  PShape s7 = createShape();
  s7.beginShape();
  s7.vertex(5.*grandeL/2. - petiteL, petiteH + hautTriangle);
  s7.vertex(5.*grandeL/2. + petiteL, petiteH + hautTriangle);
  s7.vertex(5.*grandeL/2. - petiteL, petiteH + hautTriangle);
  s7.endShape();
  
  PShape s8 = createShape();
  s8.beginShape();
  s8.vertex(5.*grandeL/2. - petiteL, petiteH + 3.*hautTriangle/2.);
  s8.vertex(5.*grandeL/2. + petiteL, petiteH + 3.*hautTriangle/2.);
  s8.vertex(5.*grandeL/2. - petiteL, petiteH + 3.*hautTriangle/2.);
  s8.endShape();
  
  shape.addChild(s1);
  shape.addChild(s2);
  shape.addChild(s3);
  shape.addChild(s4);
  shape.addChild(s5);
  shape.addChild(s6);
  shape.addChild(s7);
  shape.addChild(s8);
  
  return shape;
}

PShape croisillons(float grandeL, float petiteL, float petiteH) {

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
  
  PShape shape = createShape(GROUP);
  
  PShape s1 = createShape();
  s1.beginShape();
  s1.vertex(-x0, y0);
  s1.vertex(x1, y1);
  s1.vertex(-x2, y2);
  s1.vertex(x3, y3);
  s1.vertex(-x4, y4);
  s1.endShape();
  
  PShape s2 = createShape();
  s2.beginShape();
  s2.vertex(x4, y4);
  s2.vertex(-x3, y3);
  s2.vertex(x2, y2);
  s2.vertex(-x1, y1);
  s2.vertex(x0, 0);
  s2.endShape();
  
  shape.addChild(s1);
  shape.addChild(s2);
    
  return shape;
}

PShape MyPylone(float hauteur, float x, float y, float z){
  stroke(0);
  noFill();
  //pushMatrix();
  translate(x, y, z);
  rotateX(PI/2);
  float grandeL = hauteur/8;
  float petiteL = hauteur/30;
  float hautTriangle = hauteur/20;
  float petiteH = hauteur - hautTriangle;
  
  PShape pylone = createShape(GROUP);
  pylone.addChild(structure(grandeL, petiteL, petiteH));
  pylone.addChild(bras(petiteH, grandeL, petiteL));
  pylone.addChild(attaches(grandeL, petiteH, hautTriangle, petiteL));
  pylone.addChild(attaches(-grandeL, petiteH, hautTriangle, petiteL));
  pylone.addChild(croisillons(grandeL, petiteL, petiteH));
  
  //popMatrix();
  return pylone;
}
