PShape pylone;
PShape poteau;
PShape pale;
PShape rotor;
PShape eolienne;
int N;



void setup(){
  size(1000, 800);
  background(200);
  eolienne = createShape(GROUP);
  N = 25;
}

void myPylone(int hauteur){
  beginShape();
  int grandeL = hauteur/8;
  int petiteL = hauteur/30;
  int petiteH = hauteur - hauteur/15;
  
  vertex(-petiteL, petiteH);
  vertex(-grandeL, 0);
  vertex(grandeL,  0);
  vertex(petiteL, petiteH);
  vertex(-petiteL, petiteH);

  vertex(petiteL, petiteH);
  vertex(0, hauteur);
  vertex(-petiteL, petiteH);
  
  vertex(-grandeL, 0);
  croisillons(300, grandeL, petiteL, petiteH);
  endShape();

}

void croisillons(int hauteur, int grandeL, int petiteL, int petiteH) {
  int nbPts = 5;
  int y0 = 0;
  int y1 = hauteur/3;
  int y2 = hauteur/2;
  int y3 = 3*hauteur/4;
  int y4 = hauteur;
  int x0 = 0;
  
  float hypothenuse = sqrt(pow(hauteur,2) + pow(grandeL, 2));
  float x1 = grandeL * (hypothenuse-y1)/hypothenuse;
  
  vertex(-grandeL, 0);
  vertex(x1, y1);

  }

void draw(){
  background(200);
  strokeWeight(3);
  noFill();
  translate(width/2, height/2);
  rotate(PI);
  myPylone(300);
  
}
