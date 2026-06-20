/*
Nombre: Ledesma Iván
Trabajo Práctico N°3 - OpArt con Funciones y Ciclo For
Comisión 3
Junio 2026
Link a YouTube: https://youtu.be/tqRpNBsg2eM 
Perdón por la mala calidad del video, mi inexperiencia y los recursos 
con los que cuento no fueron suficientes como para que se vea fluido.
*/

float cant = 10;
PImage obra;
int columnas = 400/40;
int filas = 400/10;
int columnasC = 24;
int filasC = 6;
int cont;
float anguloRotacion = 0;
color colorA = color(255);
color colorB = color(0);

void setup() {
  size (800, 400);
  rectMode(CENTER);
  obra = loadImage("data/obra.png");
  cont = 0;
}


void draw () {
  cont ++;
  background(200);
  image(obra, 0, 0, 400, 400);
  boolean mouseEnCentro = (mouseX > 480 && mouseX < 720 && mouseY > 90 && mouseY < 342);
  dibujarobra(mouseEnCentro);
}

void dibujarobra(boolean rotar) {
  if (rotar){
    anguloRotacion = 13;
  } else {
    anguloRotacion = 0;
}
  pushMatrix();
  translate(width*.5, 0); //corro a (400, 0) las coordenadas
  //Dibujo secuencia de rectángulos horizontales intercalados del fondo
  for (int j=0; j<filas; j++ ) {
    for ( int i=0; i<columnas; i++ ) {
      if ( j%2==0 ) {
        if ( i%2 == 0 ) {
          fill(colorA);
        } else {
          fill(colorB);
        }
      } else {
        if ( i%2 != 0 ) {
          fill(colorA);
        } else {
          fill(colorB);
        }
      }
      noStroke();
      rect(40*i + 20, 10*j + 5, 40, 10);
    }
  }
  stroke(colorB);
  line(0, 0, 400, 0);
  noStroke();
  popMatrix();

  //Dibujo secuencia de rectángulos verticales intercalados del centro
  for (int j=0; j<filasC; j++ ) {
    for ( int i=0; i<columnasC; i++ ) {
      if ( j%2==0 ) {
        if ( i%2 == 0 ) {
          fill(colorB);
        } else {
          fill(colorA);
        }
      } else {
        if ( i%2 != 0 ) {
          fill(colorB);
        } else {
          fill(colorA);
        }
      }
      pushMatrix();
      translate(480 + 10*i + 5, 90 + 42*j + 21);
      rotate(radians(anguloRotacion));
      rect(0, 0, 10, 42);
      popMatrix();
    }
  }
  stroke(colorB);
  line(480, 90, 720, 90);
  noStroke();
}

//Evento para qeu al hacer clic se cambien los colores de los rectángulos (random)
void mousePressed (){
  colorA = colorRandom(255);
  colorB = colorRandom(255);
}

//Evento para reiniciar el proyecto al momento original
void keyPressed(){
 if ( key == 'r'){
 colorA = color(255);
 colorB = color(0);
 }
}
