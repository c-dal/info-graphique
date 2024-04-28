
PShape face(float grandeL, float petiteL, float petiteH) {
  /**
  * grandeL : float; largeur en bas du trapèze
  * petiteL : float; largeur en haut du trapèze
  * petiteH : float; hauteur du trapèze
  * Renvoie un PShape regroupant la forme de trapèze et les croisillons du pylône
  **/
  PShape shape = createShape(GROUP);
  
  PShape s = createShape();
  s.beginShape();
  s.vertex(-petiteL, petiteH, -petiteL);
  s.vertex(-grandeL, 0, -grandeL);
  s.vertex(grandeL,  0, -grandeL);
  s.vertex(petiteL, petiteH, -petiteL);
  s.vertex(-petiteL, petiteH, -petiteL);
  s.endShape();
  
  shape.addChild(croisillons(grandeL, petiteL, petiteH));
  shape.addChild(s);
  
  return shape;
}


PShape structure(float grandeL, float petiteL, float petiteH){
  /**
  * grandeL : float; largeur en bas de la structure
  * petiteL : float; largeur en haut de la structure
  * petiteH : float; hauteur de la structure (sans la pyramide du haut)
  * Renvoie un PShape regroupant les 4 faces du pylônes
  **/
  PShape shape = createShape(GROUP);
  
  PShape avant = face(grandeL, petiteL, petiteH);
  
  PShape arriere = face(grandeL, petiteL, petiteH);
  arriere.rotateY(PI);
  
  PShape gauche = face(grandeL, petiteL, petiteH);
  gauche.rotateY(-PI/2);
  
  PShape droite = face(grandeL, petiteL, petiteH);
  droite.rotateY(PI/2);
    
  shape.addChild(avant);
  shape.addChild(arriere);
  shape.addChild(gauche);
  shape.addChild(droite);
  
  return shape;
}


PShape faceTriangle(float hauteur, float petiteL, float petiteH){
  /**
  * hauteur : float; hauteur du pylone auquel sera rattaché le triangle
  * petiteL : float; largeur du triangle (la même que celle du haut de la structure du pylône)
  * petiteH : float; hauteur de la structure (sans la pyramide du haut)
  * Renvoie un PShape de forme triangulaire 
  **/
  PShape shape = createShape();
  
  shape.beginShape();
  shape.vertex(petiteL, petiteH, petiteL);
  shape.vertex(0, hauteur, 0);
  shape.vertex(-petiteL, petiteH, petiteL);
  shape.endShape();
  
  return shape;
}


PShape pyramide(float hauteur, float petiteL, float petiteH){
  /**
  * hauteur : float; hauteur du pylone auquel sera rattaché la pyramide
  * petiteL : float; largeur en haut de la structure
  * petiteH : float; hauteur de la structure (sans la pyramide du haut)
  * Renvoie un PShape regroupant les 4 faces de la pyramide
  **/
  PShape shape = createShape(GROUP);
  
  PShape avant = faceTriangle(hauteur, petiteL, petiteH);
  
  PShape arriere = faceTriangle(hauteur, petiteL, petiteH);
  arriere.rotateY(PI);
  
  PShape gauche = faceTriangle(hauteur, petiteL, petiteH);
  gauche.rotateY(-PI/2);
  
  PShape droite = faceTriangle(hauteur, petiteL, petiteH);
  droite.rotateY(PI/2);
  
  shape.addChild(avant);
  shape.addChild(arriere);
  shape.addChild(gauche);
  shape.addChild(droite);
  
  return shape;
}


PShape attaches(float grandeL, float petiteH, float hautTriangle, float petiteL) {
  /**
  * grandeL : float; largeur en bas de la structure du pylône auquel seront rattachées les attaches
  * petiteH : float; hauteur de la structure du pylône (sans la pyramide du haut)
  * hautTriangle : float; hauteur de la pyramide en haut du pylône 
  * petiteL : float; largeur en haut de la structure du pylône
  * Renvoie un PShape regroupant les formes pour les 2 attaches d'un côté du pylône
  **/
  PShape shape = createShape(GROUP);
  
  // Attache la plus proche de la structure
  // Baton vertical
  PShape s1 = createShape();
  s1.beginShape();
  s1.vertex(3.*grandeL/2., petiteH);
  s1.vertex(3.*grandeL/2., petiteH + 2.*hautTriangle);
  s1.vertex(3.*grandeL/2., petiteH);
  s1.endShape();
  
  // Baton horizontal le plus bas
  PShape s2 = createShape();
  s2.beginShape();
  s2.vertex(3.*grandeL/2. - petiteL, petiteH + hautTriangle/2.);
  s2.vertex(3.*grandeL/2. + petiteL, petiteH + hautTriangle/2.);
  s2.vertex(3.*grandeL/2. - petiteL, petiteH + hautTriangle/2.);
  s2.endShape();  
  
  // Baton horizontal du milieu
  PShape s3 = createShape();
  s3.beginShape();
  s3.vertex(3.*grandeL/2. - petiteL, petiteH + hautTriangle);
  s3.vertex(3.*grandeL/2. + petiteL, petiteH + hautTriangle);
  s3.vertex(3.*grandeL/2. - petiteL, petiteH + hautTriangle);
  s3.endShape();
  
  // Baton horizontal du haut
  PShape s4 = createShape();
  s4.beginShape();
  s4.vertex(3.*grandeL/2. - petiteL, petiteH + 3.*hautTriangle/2.);
  s4.vertex(3.*grandeL/2. + petiteL, petiteH + 3.*hautTriangle/2.);
  s4.vertex(3.*grandeL/2. - petiteL, petiteH + 3.*hautTriangle/2.);
  s4.endShape();
  
  // Attache la plus loin de la structure
  // Baton vertical
  PShape s5 = createShape();
  s5.beginShape();
  s5.vertex(5.*grandeL/2., petiteH);
  s5.vertex(5.*grandeL/2., petiteH + 2.*hautTriangle);
  s5.vertex(5.*grandeL/2., petiteH);
  s5.endShape();
  
  // Baton horizontal le plus bas
  PShape s6 = createShape();
  s6.beginShape();
  s6.vertex(5.*grandeL/2. - petiteL, petiteH + hautTriangle/2.);
  s6.vertex(5.*grandeL/2. + petiteL, petiteH + hautTriangle/2.);
  s6.vertex(5.*grandeL/2. - petiteL, petiteH + hautTriangle/2.);
  s6.endShape();  
  
  // Baton horizontal du milieu
  PShape s7 = createShape();
  s7.beginShape();
  s7.vertex(5.*grandeL/2. - petiteL, petiteH + hautTriangle);
  s7.vertex(5.*grandeL/2. + petiteL, petiteH + hautTriangle);
  s7.vertex(5.*grandeL/2. - petiteL, petiteH + hautTriangle);
  s7.endShape();
  
  // Baton horizontal du haut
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


PShape bras(float hauteur, float petiteH, float grandeL, float petiteL){
  /**
  * hauteur : float; hauteur du pylône auquel sera rattaché le bras
  * petiteH : float; hauteur de la structure du pylône (sans la pyramide du haut)
  * grandeL : float; largeur en bas de la structure du pylône
  * petiteL : float; largeur en haut de la structure du pylône
  * Renvoie un PShape représentant un bras du pylône, composé de sa barre horizontale, des 2 barres diagonales de support et des 2 attaches
  **/
  float y3 = 4.*petiteH/5.;
  float hypothenuse = sqrt(pow(petiteH,2) + pow(grandeL, 2));
  float x3 = grandeL * (hypothenuse-y3)/hypothenuse + 3.*petiteL/4.;
  
  PShape bras = createShape(GROUP);
  
  // La première barre en métal diagonale
  PShape s1 = createShape();
  s1.beginShape();
  s1.vertex(x3, y3, -x3);
  s1.vertex(3.*grandeL/2., petiteH);
  s1.vertex(x3, y3, -x3);
  s1.endShape();
  
  // La deuxième barre en métal diagonale
  PShape s2 = createShape();
  s2.beginShape();
  s2.vertex(x3, y3, x3);
  s2.vertex(3.*grandeL/2., petiteH);
  s2.vertex(x3, y3, x3);
  s2.endShape();
  
  // Le bras horizontal sur lequel on pose les attaches
  PShape horz = createShape();
  horz.beginShape();
  horz.vertex(0, petiteH, 0);
  horz.vertex(3*grandeL, petiteH, 0);
  horz.vertex(0, petiteH, 0);
  horz.endShape();
  
  bras.addChild(s1);
  bras.addChild(s2);
  bras.addChild(horz);
  bras.addChild(attaches(grandeL, petiteH, hauteur/20., petiteL));

  return bras;
}


PShape deuxBras(float hauteur, float petiteH, float grandeL, float petiteL){
  float y3 = 4.*petiteH/5.;
  float hypothenuse = sqrt(pow(petiteH,2) + pow(grandeL, 2));
  float x3 = grandeL * (hypothenuse-y3)/hypothenuse + 3.*petiteL/4.;
  
  // La barre horizontale et les bras en haut du pylône
  PShape shape = createShape(GROUP);
  
  PShape droite = bras(hauteur, petiteH, grandeL, petiteL);
  PShape gauche = bras(hauteur, petiteH, grandeL, petiteL);
  gauche.rotateY(PI);
  
  shape.addChild(droite);
  shape.addChild(gauche);
  
  return shape;
}


PShape croisillons(float grandeL, float petiteL, float petiteH) {
  /**
  * grandeL : float; largeur en bas de la structure du pylône auquel seront rattachés les croisillons
  * petiteL : float; largeur en haut de la structure du pylône
  * petiteH : float; hauteur de la structure du pylône (sans la pyramide du haut)
  * Renvoie un PShape représentant les croisillons qui décorent la structure du pylône
  **/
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
  s1.vertex(-x0, y0, -x0);
  s1.vertex(x1, y1, -x1);
  s1.vertex(-x2, y2, -x2);
  s1.vertex(x3, y3, -x3);
  s1.vertex(-x4, y4, -x4);
  s1.endShape();
  
  PShape s2 = createShape();
  s2.beginShape();
  s2.vertex(x4, y4, -x4);
  s2.vertex(-x3, y3, -x3);
  s2.vertex(x2, y2, -x2);
  s2.vertex(-x1, y1, -x1);
  s2.vertex(x0, 0, -x0);
  s2.endShape();
  
  shape.addChild(s1);
  shape.addChild(s2);
    
  return shape;
}


PShape MyPylone(float hauteur){
  /**
  * hauteur : float; hauteur du pylône
  * Renvoie un PShape qui regroupe la structure, la pyramide du haut, et les deux bras du pylône
  **/
  float petiteL = hauteur/30;
  float grandeL = hauteur/8;
  float hautTriangle = hauteur/20;
  float petiteH = hauteur - hautTriangle;
  
  PShape pylone = createShape(GROUP);
  pylone.addChild(structure(grandeL, petiteL, petiteH));
  pylone.addChild(pyramide(hauteur, petiteL, petiteH));
  pylone.addChild(deuxBras(hauteur, petiteH, grandeL, petiteL));
  
  return pylone;
}
