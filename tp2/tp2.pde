/*
Nombre: Iván ledesma
Comisión: 3
tp N°2 - Mayo 2026
 */

int estado;
int contador;
PImage imgInicio, imgCanciones, imgCierre, imgEnsayo, imgBanda, imgLogo, imgMuñeco, imgReci;
float imagenY;
float imagenYFinal = 360;
float textoY;
float textoYFinal = 170;
float textoX = -400;
float textoXFinal = 20;
float imagenX = 700;
float imagenXFinal = 350;
float velocidadX = 5;
float velocidad = 4;
float imgReciY = -200;
float imgReciYFinal = 10;
float imgCierreY = 600;
float imgCierreYFinal = 160;
float textoCierreY = -100;
float textoCierreYFinal = 80;
PFont fuente, fuentemin;

void setup() {
  size(640, 480);
  smooth();
  imgInicio = loadImage("inicio.jpg");
  imgLogo = loadImage("logo.png");
  imgMuñeco = loadImage("muñeco.png");
  imgBanda = loadImage("banda.jpg");
  imgCanciones = loadImage("canciones.jpg");
  imgEnsayo = loadImage("ensayo.jpg");
  imgReci = loadImage("reci.jpg");
  imgCierre = loadImage("cierre.jpg");
  fuente = createFont ("Constantia", 30);
  fuentemin = createFont ("Constantia", 20);
  inicializar();
}

void draw() {
  println("estado: " + estado);
  if ( estado==0 ) {
    //muestro pantalla de inicio.
    dibujaPantallaInicio();
  } else if ( estado==1 ) {
    //muestro pantalla 1.
    dibujaPantallaUno();
  } else if ( estado==2 ) {
    //muestro pantalla 2.
    dibujaPantallaDos();
  } else if ( estado==3 ) {
    //muestro pantalla 3.
    dibujaPantallaTres();
  } else if ( estado==4 ) {
    //muestro pantalla 4.
    dibujaPantallaCuatro();  
  } else if ( estado==5 ) {
    //muestro pantalla 5.
    dibujaPantallaCinco();
  } else if (estado==6){
    //muestro pantalla cierre.
    dibujaPantallaFinal();
  } else {
  }
  //código usado para sacar las coordenadas
  println("X:");
  println(mouseX);
  println("Y:");
  println(mouseY);
}


void mousePressed() {
    if ( estado==0 ) {
    if ( mouseSobreRectangulo (238, 357, 66, 50)) {
      //cambio de estado
      estado = 1;
      contador = 0;
      textoY = 550;
      imagenY = 750;
      textoYFinal = 170;
      textoX = -400;
      imagenX = 700;
      textoXFinal = 20;
      imagenXFinal = 350;
    }
  } else  if ( estado==6 ) {
    if (contador > 150 && mouseSobreRectangulo(width*0.5, 175, 160, 40)){
      estado = 0;
      contador = 0;
      imgCierreY = 600;
      textoCierreY = -100;
    }
  } 
}
