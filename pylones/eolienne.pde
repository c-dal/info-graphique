
PShape cylindre(float hauteur, float rayon, int red, int green, int blue){
  int nbCotes = int(rayon);
  float a = 360./nbCotes;
  
  PShape cylindre = createShape(GROUP);
  fill((red+20)%255, (green+20)%255, (blue+20)%255);
  stroke(red, green, blue);
  
  // La base du cylindre
  PShape base = createShape();
  base.beginShape();
  for (int i = 0; i<=nbCotes; i++){
    base.vertex(cos(radians(i*a))*rayon, 0, sin(radians(i*a))*rayon);
  }
  base.endShape();
  
  // Le haut du cylindre
  PShape haut = createShape();
  haut.beginShape();
  for (int i = 0; i<=nbCotes; i++){
    haut.vertex(cos(radians(i*a))*rayon, hauteur, sin(radians(i*a))*rayon);
  }
  haut.endShape();
  
  // Le tour du cylindre
  PShape tour = createShape();
  tour.beginShape(TRIANGLE_STRIP);
  tour.fill(red, green, blue);
  for (int i = 0; i<=nbCotes; i++){
    tour.vertex(cos(radians(i*a))*rayon, hauteur, sin(radians(i*a))*rayon);
    tour.vertex(cos(radians(i*a))*rayon, 0, sin(radians(i*a))*rayon);
  }
  tour.endShape();
  
  cylindre.addChild(base);
  cylindre.addChild(haut);
  cylindre.addChild(tour);
  
  return cylindre;
}


PShape poteau(float hauteur, int cotes, int red, int green, int blue){
  rotateX(-PI/4);

  return cylindre(hauteur, hauteur/10, red, green, blue);
}


PShape pale(float hauteur, int red, int green, int blue){
  PShape pale = createShape();

  pale.beginShape(TRIANGLE_STRIP);
  
  pale.fill((red+20)%255, (green+20)%255, (blue+20)%255);
  pale.stroke(red, green, blue);
  
  pale.vertex(0, hauteur);
  pale.vertex(10., hauteur);
  pale.vertex(0, 3*hauteur/2);
  pale.vertex(-10., hauteur);
  pale.vertex(0, hauteur);
  
  pale.endShape();
  
  return pale;
}


PShape rotor(float hauteur, float rayon, int red, int green, int blue){
  return cylindre(hauteur, rayon, red, green, blue);
}


PShape tete(float hauteur, int red, int green, int blue) {
  PShape tete = createShape(GROUP);
  float grandR = hauteur/10.;
  float petitR = grandR/2.;
  
  tete.addChild(rotor(grandR, petitR, red, green, blue));
  tete.addChild(pale(hauteur, red, green, blue));
  tete.rotateX(PI/2);
  tete.addChild(pale(hauteur, red, green, blue));
  tete.translate(0, hauteur);
  
  return tete;
}


PShape MyEolienne(float hauteur, int red, int green, int blue) {
  PShape eole = createShape(GROUP); //eole c'est un dieu du vent dans la mythologie grecque ! :)
  
  eole.addChild(poteau(hauteur, 30, red, green, blue));
  //eole.addChild(pale(hauteur, red, green, blue));
  eole.addChild(tete(hauteur, red, green, blue));

  return eole;
}
