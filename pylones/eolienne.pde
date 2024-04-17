
PShape cone(float hauteur, float rayonB, float rayonH, int red, int green, int blue){
  int nbCotes = int(max(rayonB, rayonH));
  float a = 360./nbCotes;
  
  PShape cone = createShape(GROUP);
  fill((red+20)%255, (green+20)%255, (blue+20)%255);
  stroke(red, green, blue);
  
  // La base du cylindre
  PShape base = createShape();
  base.beginShape();
  for (int i = 0; i<=nbCotes; i++){
    base.vertex(cos(radians(i*a))*rayonB, 0, sin(radians(i*a))*rayonB);
  }
  base.endShape();
  
  // Le haut du cylindre
  PShape haut = createShape();
  haut.beginShape();
  for (int i = 0; i<=nbCotes; i++){
    haut.vertex(cos(radians(i*a))*rayonH, hauteur, sin(radians(i*a))*rayonH);
  }
  haut.endShape();
  
  // Le tour du cylindre
  PShape tour = createShape();
  tour.beginShape(TRIANGLE_STRIP);
  tour.fill(red, green, blue);
  for (int i = 0; i<=nbCotes; i++){
    tour.vertex(cos(radians(i*a))*rayonH, hauteur, sin(radians(i*a))*rayonH);
    tour.vertex(cos(radians(i*a))*rayonB, 0, sin(radians(i*a))*rayonB);
  }
  tour.endShape();
  
  cone.addChild(base);
  cone.addChild(haut);
  cone.addChild(tour);
  
  return cone;
}


PShape poteau(float hauteur, int red, int green, int blue){
  rotateX(-PI/4);

  return cone(hauteur, hauteur/10., hauteur/10., red, green, blue);
}


PShape pale(float hauteur, float petitR, int red, int green, int blue){
  PShape pale = createShape();

  pale.beginShape(TRIANGLE_STRIP);
  
  pale.fill((red+20)%255, (green+20)%255, (blue+20)%255);
  pale.stroke(red, green, blue);
  
  pale.vertex(0, petitR);
  pale.vertex(10., petitR);
  pale.vertex(0, petitR + hauteur/2);
  pale.vertex(-10., petitR);
  pale.vertex(0, petitR);
  
  pale.endShape();
  
  return pale;
}


PShape rotor(float hauteur, float rayon, int red, int green, int blue){
  PShape cylindre = cone(hauteur, rayon, rayon, red, green, blue);
  
  cylindre.rotateX(PI/2);
  cylindre.translate(0, rayon-rayon/10.);

  return cylindre;
}


PShape tete(float hauteur, int red, int green, int blue) {
  PShape tete = createShape(GROUP);
  float grandR = hauteur/10.;
  float petitR = grandR/2.;
  
  PShape pale1 = pale(hauteur, petitR, red, green, blue);
  tete.addChild(pale1);
  
  PShape pale2 = pale(hauteur, petitR, red, green, blue);
  pale2.rotateZ(2*PI/3);
  tete.addChild(pale2);
  
  PShape pale3 = pale(hauteur, petitR, red, green, blue);
  pale3.rotateZ(4*PI/3);
  tete.addChild(pale3);
  
  //PShape pour le rotor et le faire avancer
  tete.addChild(rotor(2*grandR, petitR, red, green, blue));
  
  PShape cone = cone(petitR, petitR, 0, red, green, blue);
  cone.rotateX(-PI/2);
  cone.translate(0, petitR);
  tete.addChild(cone);

  tete.translate(0, hauteur);
  
  return tete;
}


PShape MyEolienne(float hauteur, int red, int green, int blue) {
  PShape eole = createShape(GROUP); //eole c'est un dieu du vent dans la mythologie grecque ! :)
  
  eole.addChild(poteau(hauteur, red, green, blue));
  eole.addChild(tete(hauteur, red, green, blue));

  return eole;
}
