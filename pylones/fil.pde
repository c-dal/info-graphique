PShape fil(float xd, float yd, float xa, float ya){
  PShape fil = createShape();
  float longueur = dist(xd, yd, xa, ya);
  // Faire une courbe de bézier qui plus le fil est long, plus il tire vers le bas
  return fil;
}
