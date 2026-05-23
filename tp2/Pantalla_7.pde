//Pantalla de cierre y retorno al inicio
void dibujaPantallaFinal(){
  background(0);
  contador++;
  
  if (imgCierreY > imgCierreYFinal){
    imgCierreY -= velocidad; 
  }
  
  if (textoCierreY < textoCierreYFinal){
    textoCierreY += velocidad;
  }
  
  fill(255);
  textAlign(CENTER);
  textFont(fuentemin);
  text("El año que viene salen de gira nuevamente por Europa. \nSerán temporadas de 20 recitales por continente. \n¡Esperemos la tercera llegue pronto!", width*0.5, textoCierreY);
  
  image(imgCierre, width*0.5 - 240, imgCierreY, 480, 320);
  
  if (contador > 150) {
    rectMode(CENTER);
    fill (240, 26, 26);
    rect (width*0.5, 175, 100, 40);
    fill(255);
    textAlign(CENTER, CENTER);
    textFont(fuentemin);
    text("Vamos?", width*0.5,175);
  }
}
