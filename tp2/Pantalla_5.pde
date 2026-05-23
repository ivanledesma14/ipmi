//Cuarta pantalla de la presentación (estoy cansado jefe)
void dibujaPantallaCuatro() {
  background(0);
  contador++;
  if ( contador>=60*13 ) {
    estado = 5;
    contador=0;
    textoX = 700;
    imagenX = -400;
    textoY = 600;
    textoYFinal = 310;
    imgReciY = -200;
    return;
  }
  if (textoX > textoXFinal) {
    textoX -= velocidadX;
  }
  if (imagenX < imagenXFinal) {
    imagenX += velocidadX;
  }
  
  fill(255);
  textAlign(LEFT);
  textFont(fuentemin);
  text("Es mi disco favorito de la banda, \nme trae buenos recuerdos con amigos \ny acompaña mis viajes. \nLes recomiendo escuchar Nude, \nWeird Fishes/Arpeggi y Videotape.", textoX, height*0.5);

  image(imgCanciones, imagenX, height*0.5 - 200,300,450);
}
