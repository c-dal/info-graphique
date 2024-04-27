PShape fil(float xd, float yd, float zd, float xa, float ya, float za){
  float dist = dist(xa, ya, za, xd, yd, zd);
  PShape fil = createShape();
  fil.beginShape();
  fil.vertex(xd, yd, zd);
  fil.bezierVertex((xd+xa)/2., (ya+yd)/2.-sq(dist/100)*5, (xd+xa)/2., (ya+yd)/2.-sq(dist/100)*5, xa, ya);
  fil.endShape();

  return fil;
}


PShape filAttache(float xd, float yd, float zd, float xa, float ya, float za, float h) {
  float h2 = h/20.;
  PShape fil = fil(xd, yd, zd + (19*h2 + 2*h2), xa, ya, za + (19*h2 + 2*h2));

  return fil;
}
