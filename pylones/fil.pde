PShape fil(float xd, float yd, float xa, float ya){
  float dist = dist(xa, ya, xd, yd);
  PShape fil = createShape();
  fil.beginShape();
  fil.vertex(xd, yd);
  fil.bezierVertex((xd+xa)/2., (ya+yd)/2.-sq(dist/100)*5, (xd+xa)/2., (ya+yd)/2.-sq(dist/100)*5, xa, ya);
  fil.endShape();

  return fil;
}
