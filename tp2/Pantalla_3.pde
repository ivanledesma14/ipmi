//Segunda pantalla de la presentación
void dibujaPantallaDos() {
  background(0);
  contador++;
  if ( contador>=60*13 ) {
    estado = 3;
    contador=0;
    textoY = 600;
    imagenY = 750;
    textoYFinal = 130;
    return;
  }
  if (textoX < textoXFinal) {
    textoX += velocidadX;
  }
  if (imagenX > imagenXFinal) {
    imagenX -= velocidadX;
  }
  
  fill(255);
  textAlign(LEFT);
  textFont(fuentemin);
  text("Su primer sencillo Creep fue lanzado \nen 1992 y su primer álbum en 1993. \nDesde ese entonces y hasta la fecha de \neste trabajo la banda cuenta con 9 \nálbumes de estudio, 26 sencillos, 6 EP, \nun álbum directo y un álbum recopilatorio.", textoX, height*0.5);
  image(imgMuñeco, imagenX, height*0.5 - 165, 320, 320);
}
