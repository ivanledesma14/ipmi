//Pantalla de inicio de la presentación
void dibujaPantallaInicio() {
  //dibuja la pantalla de inicio con sus botones:
  background(255);
  fill(0);
  textAlign(CENTER);
  textFont(fuente);
  text("Conociendo In Rainbows sin escucharlo...", width*0.5, height*0.25);

  //Imagen de logo 
  image(imgLogo,width*0.5 - 200, 30, 400, 45);

  //Imagen de inicio
  image(imgInicio, 0, 150, 640, 426);

  //dibujo del boton:
  rectMode(CENTER);
  fill(240, 26, 26);
  noStroke();
  rect(237, 357, 66, 50);
  fill(0);
  textAlign(CENTER, CENTER);
  textSize(20);
  text("Ready?", 238, 357);
}
