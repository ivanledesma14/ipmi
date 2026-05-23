//declaracion de una funcion:
void inicializar() {
  estado = 0;
}

boolean mouseSobreRectangulo( float x_, float y_, float ancho_, float alto_  ) {
  //determina si el mouse al hacer clic está dentro del botón que acciona el avance del proyecto
  if ( mouseX>x_-ancho_/2 && mouseX<x_+ancho_/2 &&
    mouseY>y_-alto_/2 && mouseY<y_+alto_/2 ) {
    return true;
  } else {
    return false;
  }
}
