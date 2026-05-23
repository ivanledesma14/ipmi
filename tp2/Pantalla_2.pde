//Primer pantalla de la presentación
void dibujaPantallaUno() {
  //dibuja la pantalla uno.
  contador++;
  if ( contador>=60*13 ) {
    estado = 2;
    contador=0;
  }

  float rojo = map( contador, 0, 60*6, 255, 0) ;

  background(rojo, 0, 0);
  //título
  fill(255);
  textFont(fuente);
  textAlign(CENTER);
  text("Primero y principal", 323, 80);
  //Subtítulo
  fill(200);
  textFont(fuente);
  textAlign(CENTER);
  text(" ¿Qué es Radiohead?", width*0.5, 120);

  if (textoY > textoYFinal) {
    textoY -= velocidad;
  }
  if (imagenY > textoYFinal + 100) {
    imagenY -= velocidad;
  }

  fill(255);
  textSize(20);
  textAlign(CENTER);
  text("Radiohead es una banda británica de rock alternativo \nformada en 1985 en Abingdon, Reino Unido.\nIntegrada por Thom Yorke, Jonny Greenwood, \nEd O'Brien, Colling Greenwood y Phil Selway.", width*0.5, textoY );
  image(imgBanda, width*0.5 - 200, imagenY, 400, 240);
}
