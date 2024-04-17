PShape poteau(float hauteur, int cotes, int red, int green, int blue){
  rotateX(-PI/4);
  PShape poteau = createShape(GROUP);
  fill((red+20)%255, (green+20)%255, (blue+20)%255);
  stroke(red, green, blue);
    
  float r = hauteur/10;
  float a = 360./cotes;
  
  // La base du poteau
  PShape base = createShape();
  base.beginShape();
  for (int i = 0; i<=cotes; i++){
    base.vertex(cos(radians(i*a))*r, 0, sin(radians(i*a))*r);
  }
  base.endShape();
  
  // Le haut du poteau
  PShape haut = createShape();
  haut.beginShape();
  for (int i = 0; i<=cotes; i++){
    haut.vertex(cos(radians(i*a))*r, hauteur, sin(radians(i*a))*r);
  }
  haut.endShape();
  
  // Le tour du poteau
  PShape tour = createShape();
  tour.beginShape(TRIANGLE_STRIP);
  tour.fill(red, green, blue);
  for (int i = 0; i<=cotes; i++){
    tour.vertex(cos(radians(i*a))*r, hauteur, sin(radians(i*a))*r);
    tour.vertex(cos(radians(i*a))*r, 0, sin(radians(i*a))*r);
  }
  tour.endShape();
  
  poteau.addChild(base);
  poteau.addChild(haut);
  poteau.addChild(tour);
  
  return poteau;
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

PShape rotor(float hauteur){
  PShape rotor = createShape();
  
  return rotor;
}

PShape tete(float hauteur, int red, int green, int blue) {
  PShape tete = createShape(GROUP);
  
  tete.addChild(pale(hauteur, red, green, blue));
  tete.rotateZ(2*PI/3);
  tete.addChild(pale(hauteur, red, green, blue));
  
  return tete;
}

PShape MyEolienne(float hauteur, int red, int green, int blue) {
  PShape eole = createShape(GROUP); //eole c'est un dieu du vent dans la mythologie grecque ! :)
  
  //eole.addChild(poteau(hauteur, 30, red, green, blue));
  //eole.addChild(pale(hauteur, red, green, blue));
  eole.addChild(tete(hauteur, red, green, blue));
  return eole;
}
