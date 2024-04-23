PShape fil(float xd, float yd, float xa, float ya){
  float dist = dist(xa, ya, xd, yd);
  PShape fil = createShape();
  fil.beginShape();
  fil.vertex(xd, yd);
  fil.bezierVertex((xd+xa)/2., (ya+yd)/2.-sq(dist/100)*5, (xd+xa)/2., (ya+yd)/2.-sq(dist/100)*5, xa, ya);
  fil.endShape();

  return fil;
}


PShape filAttache(float xd, float yd, float xa, float ya, float h) {
  PShape fil = fil(xd, yd, xa, ya);
  float h2 = h/20;
  fil.translate(0, 19*h2 + 2*h2, 0);
  return fil;
}
