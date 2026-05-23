//Tercera pantalla de la presentación
void dibujaPantallaTres() {
  background(0);
  contador++;
  if ( contador>=60*13 ) {
    estado = 4;
    contador=0;
    textoX = 700;
    imagenX = -400;
    textoXFinal = 310;
    imagenXFinal = 10;
    return;
  }
  textFont(fuente);
  textAlign(CENTER);
  text("En esta ocasión conoceremos In Rainbows", 323, 80);

  if (textoY > textoYFinal) {
    textoY -= velocidad;
  }
  if (imagenY > textoYFinal + 90) {
    imagenY -= velocidad;
  }

  fill(255);
  textSize(18);
  textAlign(CENTER);
  text("Es el séptimo disco de estudio de la banda, salió en formato digital \nel 10 de octubre de 2007 y en formato CD a fines de ese año. \nTrabajaron en el álbum durante dos años y su lanzamiento fue un éxito, \ningresando en el primer puesto de la UK Albums Chart y del Billboard 200.", width*0.5, textoY );
  image(imgEnsayo, width*0.5 - 200, imagenY, 400, 267);
}
