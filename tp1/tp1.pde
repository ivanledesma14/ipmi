/*
Nombre: Iván Ledesma
Comisión: 3
Tp N°1 - Abril 2026
*/

PImage miImage; 

void setup(){
  size(800,400);
  miImage = loadImage("mural.jpeg");
}

void draw(){
  background(96, 171, 133);
  image(miImage, 0, 0, 400, 400);
  //cuadrado naranja
  fill(230, 142, 73);
  noStroke();
  quad(642, 201, 799, 201, 799, 362, 642, 360);
  
  //círculo celeste clarito
  fill(169,196,193);
  noStroke();
  ellipse(722, 280, 156, 156);
  
  //rectángulo gris inferior
  fill(154, 154, 154);
  noStroke();
  rect(400, 361, 400, 40);

  //rectángulo bordó
  fill(138, 36, 36);
  noStroke();
  rect(400, 373, 330, 20); 
  
  //rectángulo celeste
  fill(57, 159, 227);  
  noStroke();
  rect(400, 1, 400, 200);

  //rectángulo gris superior
  fill(154, 154, 154);
  noStroke();
  rect(400, 1, 400, 25);
  
  //rectángulo verde agua
  fill(144,214,197);
  noStroke();
  rect(400, 45, 360, 156);

  //medio círculo lima
  fill(194,209,128);
  noStroke();
  ellipse(530, 190, 200, 200);

  //medio círculo verde
  fill(96, 171, 133);
  noStroke();
  ellipse(530,190,100,100);

  //medio círculo rosa
  fill(204, 165, 190);
  noStroke();
  ellipse(530, 190, 50, 50);

  //rectángulo verde para tapar los medio círculos
  fill(96, 171, 133);
  noStroke();
  rect(400, 200, 240, 160);

  //triángulo esquina superior derecha
  fill(96, 171, 133);
  noStroke();
  triangle(800, 26, 740, 26, 800, 90);

  //rayos de sol negros
  fill(0, 0, 0);
  noStroke();
  quad(580,  185, 578, 196, 800, 182, 800, 150);
  quad(570, 160, 576, 172, 794, 84, 764, 51);
  quad(555, 147, 565, 154,747, 27, 712, 26);
  quad(538, 141, 550, 145, 650, 26, 613, 26);
  quad(523, 140, 534, 140, 552, 26, 521, 26);
  quad(516, 142, 506, 146, 464, 26, 488, 26);
  quad(499, 151, 492, 157, 399, 60, 400, 26);
  quad(482, 177, 486, 165, 400, 113, 400,132);
  quad(480, 200, 481, 187, 400, 179, 400, 200);

  //franja violeta abajo del sol
  fill(123, 77, 158);
  noStroke();
  quad(553, 200, 472, 361, 512, 361, 620, 200);

  //franja azul abajo del sol
  fill(41, 30, 176);
  noStroke();
  quad(478, 200, 400, 361, 472, 361, 553, 200);

  //franja crema abajo del sol
  fill(255, 240, 189);
  noStroke();
  quad(434, 200, 400, 244, 400, 360, 478, 200);

  //franja anranja abajo del sol
  fill(230, 142, 73);
  noStroke();
  triangle(434, 200, 400, 200, 400, 244);



  //código usado para sacar las coordenadas
  println("X:");
  println(mouseX);
  println("Y:");
  println(mouseY);
  
}
