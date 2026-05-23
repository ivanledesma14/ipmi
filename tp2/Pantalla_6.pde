//Quinta pantalla de la presentación
void dibujaPantallaCinco() {
  background(0);
  contador++;
  if ( contador>=60*13 ) {
    estado = 6;
    contador=0;
    textoY = 600;
    textoYFinal = 310;
    imgReciY = -200;
    imgCierreY = 600;
    textoCierreY = -100;
    return;
  }
  if (textoY > textoYFinal) {
    textoY -= velocidad;
  }
  if (imgReciY < imgReciYFinal) {
    imgReciY += velocidad;
  }
  
  fill(255);
  textAlign(CENTER);
  textFont(fuentemin);
  text("En 2009 ganó dos premios Grammy al mejor álbum de música \nalternativa y al mejor paquete especial de edición limitada. \nEse mismo año se presentó por primera vez en Argentina \ny hubo un segundo show en 2018.", width*0.5 , textoY);

  image(imgReci, width*0.5 - 240, imgReciY, 480, 270);
}
