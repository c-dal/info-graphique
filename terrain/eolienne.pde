
PShape cone(float hauteur, float rayonB, float rayonH, color fill, color stroke){
  /**
  * hauteur : float; hauteur du cône
  * rayonB : float; rayon pour la base du cône
  * rayonH : float; rayon pour le haut du cône (le même que rayonB si on veut un cylindre)
  * fill, stroke : color; couleurs souhaitée pour le trait et le remplissage du cône
  * Renvoie un PShape en forme de cône selon les paramètres donnés
  **/
  int nbCotes = 30;
  float a = 360./nbCotes;
  
  PShape cylindre = createShape(GROUP);
  
  // Le tour du cylindre
  PShape tour = createShape();
  tour.beginShape(TRIANGLE_STRIP);
  tour.fill(fill);
  tour.stroke(stroke);
  for (int i = 0; i<=nbCotes; i++){
    tour.vertex(cos(radians(i*a))*rayonH, hauteur, sin(radians(i*a))*rayonH);
    tour.vertex(cos(radians(i*a))*rayonB, 0, sin(radians(i*a))*rayonB);
  }
  tour.endShape();
  
  // La base du cone
  PShape base = createShape();
  base.beginShape();
  base.fill(fill);
  base.stroke(stroke);
  for (int i = 0; i<=nbCotes; i++){
    base.vertex(cos(radians(i*a))*rayonB, 0, sin(radians(i*a))*rayonB);
  }
  base.endShape();
  
  // Le haut du cone
  PShape haut = createShape();
  haut.beginShape();
  haut.fill(fill);
  haut.stroke(stroke);
  for (int i = 0; i<=nbCotes; i++){
    haut.vertex(cos(radians(i*a))*rayonH, hauteur, sin(radians(i*a))*rayonH);
  }
  haut.endShape();
  
  cylindre.addChild(base);
  cylindre.addChild(haut);
  cylindre.addChild(tour);
  
  return cylindre;
}


PShape poteau(float hauteur, color fill, color stroke){
  /**
  * hauteur : float; hauteur du poteau
  * fill, stroke : color; couleurs souhaitée pour le trait et le remplissage du poteau
  * Renvoie un PShape en forme de cylindre selon les paramètres donnés, le rayon du cylindre est proportionnel à sa hauteur
  **/
  return cone(hauteur, hauteur/20., hauteur/20., fill, stroke);
}


PShape pale(float hauteur, float petitR, color fill, color stroke){
  /**
  * hauteur : float; hauteur de l'éolienne à laquelle sera rattachée la pale
  * petitR : float; Rayon du rotor de l'éolienne, pour le décalage des pales par rapport au centre
  * fill, stroke : color; couleurs souhaitée pour le trait et le remplissage des pales
  * Renvoie un PShape en forme de pale selon les paramètres donnés
  **/
  PShape pale = createShape();

  pale.beginShape(TRIANGLE_STRIP);
  
  pale.fill(fill);
  pale.stroke(stroke);
  
  pale.vertex(0, petitR, 0);
  pale.vertex(hauteur/25., petitR, 0);
  pale.vertex(0, petitR + hauteur/2, 0);
  pale.vertex(-hauteur/25., petitR, 0);
  pale.vertex(0, petitR, 0);
  
  pale.endShape();
  
  return pale;
}


PShape rotor(float hauteur, float rayon, color fill, color stroke){
  /**
  * hauteur : float; hauteur de l'éolienne à laquelle sera rattaché le rotor
  * rayon : float; rayon du rotor
  * fill, stroke : color; couleurs souhaitée pour le trait et le remplissage du rotor
  * Renvoie un PShape en forme de cylindre selon les paramètres donnés, la hauteur du rotor est proportionnelle à celle de l'éolienne
  **/
  PShape cylindre = cone(hauteur, rayon, rayon, fill, stroke);

  return cylindre;
}


PShape tete(float hauteur, color fill, color stroke) {
  /**
  * hauteur : float; hauteur de l'éolienne à laquelle sera rattaché la tête
  * fill, stroke : color; couleurs souhaitée pour le trait et le remplissage de la tête
  * Renvoie un PShape contenant le rotor, les 3 pales, et un cône 'retenant' les pales
  **/
  PShape tete = createShape(GROUP);
  float grandR = hauteur/10.;
  float petitR = grandR/2.;
  
  PShape pale1 = pale(hauteur, petitR, fill, stroke);
  pale1.translate(0, -petitR/2., 0);
  tete.addChild(pale1);
  
  PShape pale2 = pale(hauteur, petitR, fill, stroke);
  pale2.translate(0, -petitR/2., 0);
  pale2.rotateZ(2*PI/3);
  tete.addChild(pale2);
  
  PShape pale3 = pale(hauteur, petitR, fill, stroke);
  pale3.translate(0, -petitR/2.);
  pale3.rotateZ(4*PI/3);
  tete.addChild(pale3);
  
  PShape rotor = rotor(2*grandR, petitR, fill, stroke);
  rotor.rotateX(PI/2);
  tete.addChild(rotor);
  
  PShape cone = cone(petitR, petitR, 0, fill, stroke);
  cone.rotateX(-PI/2);
  tete.addChild(cone);
  
  tete.rotateZ(frameCount/(20.0));

  tete.translate(0, hauteur, -grandR);
  
  return tete;
}


PShape MyEolienne(float hauteur, color fill, color stroke) {
  /**
  * hauteur : float; hauteur de l'éolienne
  * fill, stroke : color; couleurs souhaitée pour le trait et le remplissage de l'éolienne
  * Renvoie un PShape qui regroupe le poteau et la tête de l'éolienne
  **/
  PShape eole = createShape(GROUP); //eole c'est un dieu du vent dans la mythologie grecque ! :)
  
  eole.addChild(poteau(hauteur, fill, stroke));
  eole.addChild(tete(hauteur, fill, stroke));

  return eole;
}
