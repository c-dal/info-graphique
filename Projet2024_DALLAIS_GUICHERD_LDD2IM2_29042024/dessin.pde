
void grilleSimple(){
  /**
  * Dessine 3 axes (x, y, z)
  **/
  stroke(0);
  strokeWeight(5);
  stroke(255, 0, 0);
  line(2*minX, midY, midZ, 2*maxX, midY, midZ);
  stroke(0, 255, 0);
  line(midX, 2*minY, midZ, midX, 2*maxY, midZ);
  stroke(0, 0, 255);
  line(midX, midY, 2*minZ, midX, midY, 100);
}


void affichePylones(float xd, float yd, float ecartX, float ecartY, float hauteur) {
  /**
  * xd, yd : float; point de départ des pylones
  * ecartX : float; distance en x entre 2 pylones
  * ecartY : float; distance en y entre 2 pylones
  * Affiche nbPylones (variable globale) pylones à partir de (xd,yd) et affiche les fils qui les relient
  **/
  float grandeL = hauteur/8;
  float hautT = hauteur/20;
  for (int p = 0; p < nbPylones; p++) {
    pushMatrix();
    float x = xd+p*ecartX;
    float y = yd+p*ecartY;
    float z = tabZ[p] + (19*hautT + 2*hautT);
    translate(x, y, tabZ[p]);
    strokeWeight(2);
    shape(pylone);
    popMatrix();
    if (p < nbPylones-1) {
      strokeWeight(1);
      float zz = tabZ[p+1] + (19*hautT + 2*hautT);
      float dist = dist(x, y, z, x+ecartX, y+ecartY, zz);
      float xgg = x + 5*grandeL/2.;
      float xg = x + 3*grandeL/2.;
      float xdtdt = x - 5*grandeL/2.;
      float xdt = x - 3*grandeL/2.;
      
      float yy = y+ecartY;
      
      // Bout gauche
      float xx = xgg+ecartX;
      beginShape();
      vertex(xgg, y, z);
      bezierVertex((xgg+xx)/2., (y+yy)/2., (z+zz)/2.-sq(dist/100.)*50., (xgg+xx)/2., (y+yy)/2., (z+zz)/2.-sq(dist/100.)*50., xx, yy, zz);
      endShape();

      // Bout droite
      xx = xdtdt+ecartX;
      beginShape();
      vertex(xdtdt, y, z);
      bezierVertex((xdtdt+xx)/2., (y+yy)/2., (z+zz)/2.-sq(dist/100.)*50., (xdtdt+xx)/2., (y+yy)/2., (z+zz)/2.-sq(dist/100.)*50., xx, yy, zz);
      endShape();     
      
      // Milieu gauche
      xx = xg+ecartX;
      beginShape();
      vertex(xg, y, z);
      bezierVertex((xg+xx)/2., (y+yy)/2., (z+zz)/2.-sq(dist/100.)*50., (xg+xx)/2., (y+yy)/2., (z+zz)/2.-sq(dist/100.)*50., xx, yy, zz);
      endShape();
      
      // Milieu droite
      xx = xdt+ecartX;
      beginShape();
      vertex(xdt, y, z);
      bezierVertex((xdt+xx)/2., (y+yy)/2., (z+zz)/2.-sq(dist/100.)*50., (xdt+xx)/2., (y+yy)/2., (z+zz)/2.-sq(dist/100.)*50., xx, yy, zz);
      endShape();
    }
  }
}


void afficheEolienne(float x, float y) {
  /**
  * x, y : float; coordonnées pour le placement de l'éolienne
  * Affiche l'éolienne aux coordonnées souhaitées en trouvant la bonne altitude à laquelle la dessiner
  **/
  translate(x, y, trouveZ(x, y));
  strokeWeight(2);
  shape(eolienne);
}
