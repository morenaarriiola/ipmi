// RESIDENT EVIL 4 
//____________________

int pantalla = 0;
int tiempoCambio;

PFont titulo;
PFont texto;
PFont menu;

// IMAGENES
PImage fondo1;
PImage fondo2;
PImage fondo3;

PImage leon;
PImage ashley;

PImage ganado;
PImage salvador;

PImage saddler;

PImage ada;
PImage luis;

PImage logo;

// EFECTOS
float fade = 0;
int textoIndex = 0;
String visible = "";
boolean resetHecho = false;  // Para resetear el texto de Luis

float mouseMenuY = 300;

// Animación de Ada y Luis
float posAda = -500;
float posLuis = 1280;
float alphaAda = 0;
float alphaLuis = 0;

int botonX = 470;
int botonY = 610;
int botonW = 340;
int botonH = 70;
boolean hoverBoton = false;

void setup() {
  size(1280, 720);
  smooth(8);
  cursor();

  titulo = createFont("Georgia Bold", 42);
  texto = createFont("Trebuchet MS", 26);
  menu = createFont("Arial", 30);

  fondo1 = loadImage("fondo1.jpg");
  fondo2 = loadImage("fondo2.jpg");
  fondo3 = loadImage("fondo3.jpg");

  leon = loadImage("leon.png");
  ashley = loadImage("ashley.png");
  ganado = loadImage("ganado.png");
  salvador = loadImage("salvador.png");
  saddler = loadImage("saddler.png");
  ada = loadImage("ada.png");
  luis = loadImage("luis.png");
  logo = loadImage("logo.png");

  tiempoCambio = millis();
}

void draw() {
  background(0);

  if (pantalla > 0 && pantalla < 7) {
    if (millis() - tiempoCambio > 12000) {
      pantalla++;
      tiempoCambio = millis();
      textoIndex = 0;
      fade = 0;
      posAda = -500;
      posLuis = 1280;
      alphaAda = 0;
      alphaLuis = 0;
      resetHecho = false;
    }
  }

  // PANTALLA 0 
  if (pantalla == 0) {
    image(fondo1, 0, 0, width, height);
    fill(0, 220);
    rect(0, 0, width, height);
    image(logo, 170, 20, 930, 300);

    textAlign(CENTER);
    textFont(menu);
    textSize(34);

    if (mouseMenuY > 260 && mouseMenuY < 340) {
      fill(180, 20, 20);
    } else {
      fill(255);
    }
    text("INICIAR", width/2, 330);

    if (mouseMenuY > 340 && mouseMenuY < 420) {
      fill(180, 20, 20);
    } else {
      fill(180);
    }
    text("OPCIONES", width/2, 390);

    if (mouseMenuY > 420 && mouseMenuY < 500) {
      fill(180, 20, 20);
    } else {
      fill(180);
    }
    text("CREDITOS", width/2, 450);

    if (mouseMenuY > 500 && mouseMenuY < 580) {
      fill(180, 20, 20);
    } else {
      fill(180);
    }
    text("SALIR", width/2, 510);

    fill(255);
    ellipse(width/2 - 170, mouseMenuY, 10, 10);

    if (millis() - tiempoCambio < 1000) {
      mouseMenuY = 320;
    }
    if (millis() - tiempoCambio > 1000 && millis() - tiempoCambio < 2000) {
      mouseMenuY = 380;
    }
    if (millis() - tiempoCambio > 2000 && millis() - tiempoCambio < 3000) {
      mouseMenuY = 440;
    }
    if (millis() - tiempoCambio > 3000 && millis() - tiempoCambio < 4000) {
      mouseMenuY = 500;
    }
    if (millis() - tiempoCambio > 4000 && millis() - tiempoCambio < 5500) {
      mouseMenuY = 320;
    }

    if (millis() - tiempoCambio > 6500) {
      pantalla = 1;
      tiempoCambio = millis();
      textoIndex = 0;
    }
    textAlign(LEFT);
  }

  // PANTALLA 1 
  if (pantalla == 1) {
    image(fondo1, 0, 0, width, height);
    fill(0, 190);
    rect(0, 0, width, height);
    image(logo, 250, 70, 760, 250);
    fill(255);
    textFont(texto);

    String texto1 = "Resident Evil 4 es un videojuego de terror y accion.\n\n"+
      "La historia sigue a Leon S. Kennedy,\n"+
      "un agente enviado a rescatar a la hija del presidente\n"+
      "en un pueblo infectado por un misterioso parasito.";

    if (textoIndex < texto1.length()) {
      textoIndex += 4;
    }
    if (textoIndex > texto1.length()) {
      textoIndex = texto1.length();
    }
    visible = texto1.substring(0, textoIndex);
    textAlign(CENTER);
    text(visible, 240, 430, 800, 300);
    textAlign(LEFT);
  }

  // PANTALLA 2 
  if (pantalla == 2) {
    image(fondo2, 0, 0, width, height);
    fill(0, 190);
    rect(0, 0, width, height);
    image(leon, 760, 60, 430, 620);
    fill(180, 20, 20);
    textFont(titulo);
    text("LEON KENNEDY", 70, 110);
    fill(255);
    textFont(texto);

    String texto2 = "Leon S. Kennedy es el protagonista principal.\n\n"+
      "Luego de sobrevivir al desastre de Raccoon City,\n"+
      "se convirtió en un agente especial entrenado.\n\n"+
      "Durante la aventura enfrenta enemigos infectados\n"+
      "mientras intenta cumplir su misión.";

    if (textoIndex < texto2.length()) {
      textoIndex += 4;
    }
    if (textoIndex > texto2.length()) {
      textoIndex = texto2.length();
    }
    visible = texto2.substring(0, textoIndex);
    text(visible, 70, 180, 650, 400);
  }

  // PANTALLA 3 
  if (pantalla == 3) {
    image(fondo2, 0, 0, width, height);
    fill(0, 190);
    rect(0, 0, width, height);
    image(ashley, 770, 100, 380, 560);
    fill(180, 20, 20);
    textFont(titulo);
    text("ASHLEY GRAHAM", 70, 110);
    fill(255);
    textFont(texto);

    String texto3 = "Ashley Graham es la hija del presidente\n"+
      "de Estados Unidos.\n\n"+
      "Fue secuestrada por Los Iluminados\n"+
      "y llevada a un pueblo remoto.\n\n"+
      "Leon debe protegerla mientras ambos\n"+
      "intentan escapar.";

    if (textoIndex < texto3.length()) {
      textoIndex += 4;
    }
    if (textoIndex > texto3.length()) {
      textoIndex = texto3.length();
    }
    visible = texto3.substring(0, textoIndex);
    text(visible, 70, 180, 650, 400);
  }

  // PANTALLA 4 - LAS PLAGAS
  if (pantalla == 4) {
    image(fondo3, 0, 0, width, height);
    fill(0, 220);
    rect(0, 0, width, height);
    textAlign(CENTER);
    fill(180, 20, 20);
    textFont(titulo);
    text("LAS PLAGAS", width/2, 80);

    if (millis() - tiempoCambio > 1000) {
      image(ganado, 230, 140, 240, 340);
    }
    if (millis() - tiempoCambio > 3000) {
      image(salvador, 760, 120, 260, 370);
    }

    fill(255);
    textFont(texto);
    String texto4 = "Los enemigos del juego están controlados\n"+
      "por un parásito llamado Las Plagas.\n\n"+
      "Los infectados pueden hablar, usar armas\n"+
      "y obedecer órdenes de Los Iluminados.";

    if (textoIndex < texto4.length()) {
      textoIndex += 4;
    }
    if (textoIndex > texto4.length()) {
      textoIndex = texto4.length();
    }
    visible = texto4.substring(0, textoIndex);
    text(visible, width/2, 590);
    textAlign(LEFT);
  }

  // PANTALLA 5 - ADA Y LUIS
  if (pantalla == 5) {
    image(fondo2, 0, 0, width, height);
    fill(0, 210);
    rect(0, 0, width, height);

    fill(180, 20, 20);
    textFont(titulo);
    textAlign(CENTER);
    text("ALIADOS Y SECRETOS", width/2, 80);

    // ADA - primeros 6 segundos
    if (millis() - tiempoCambio < 6000) {
      if (posAda < 90) posAda += 20;
      if (alphaAda < 255) alphaAda += 12;
      
      tint(255, alphaAda);
      image(ada, posAda, 140, 430, 560);
      noTint();

      fill(255, alphaAda);
      textFont(texto);
      String textoAda = "Ada Wong aparece varias veces\ndurante la misión para ayudar\na Leon.\n\nSin embargo, sus verdaderas\nintenciones siguen siendo\nmisteriosas.";

      if (textoIndex < textoAda.length()) textoIndex += 4;
      if (textoIndex > textoAda.length()) textoIndex = textoAda.length();
      visible = textoAda.substring(0, textoIndex);
      textAlign(LEFT);
      text(visible, 650, 260);
    }

    // LUIS - después de 6 segundos
    if (millis() - tiempoCambio > 6000) {
      if (!resetHecho) {
        textoIndex = 0;
        resetHecho = true;
      }

      if (posLuis > 760) posLuis -= 20;
      if (alphaLuis < 255) alphaLuis += 12;
      
      tint(255, alphaLuis);
      image(luis, posLuis, 140, 430, 560);
      noTint();

      fill(255, alphaLuis);
      textFont(texto);
      String textoLuis = "Luis Sera es un ex investigador\nque conoce la verdad sobre\nLas Plagas.\n\nDurante la historia ayuda a Leon\nentregándole información sobre\nla infección.";

      if (textoIndex < textoLuis.length()) textoIndex += 4;
      if (textoIndex > textoLuis.length()) textoIndex = textoLuis.length();
      visible = textoLuis.substring(0, textoIndex);
      textAlign(LEFT);
      text(visible, 120, 260);
    }
    textAlign(LEFT);
  }

  // PANTALLA 6 
  if (pantalla == 6) {
    image(fondo3, 0, 0, width, height);
    fill(0, 220);
    rect(0, 0, width, height);
    image(saddler, 760, 80, 350, 540);
    fill(180, 20, 20);
    textFont(titulo);
    text("OSMUND SADDLER", 70, 120);
    fill(255);
    textFont(texto);

    String texto6 = "Saddler es el líder de Los Iluminados,\n"+
      "la organización responsable de la infección.\n\n"+
      "Su objetivo es controlar a las personas\n"+
      "utilizando el parásito Las Plagas.\n\n"+
      "Es el principal enemigo de Leon.";

    if (textoIndex < texto6.length()) {
      textoIndex += 4;
    }
    if (textoIndex > texto6.length()) {
      textoIndex = texto6.length();
    }
    visible = texto6.substring(0, textoIndex);
    text(visible, 70, 200, 620, 400);
  }

  // PANTALLA 7 
  if (pantalla == 7) {
    background(0);
    textAlign(CENTER);
    fill(180, 20, 20);
    textFont(titulo);

    String finalTexto = "LA PESADILLA CONTINUA...";
    if (textoIndex < finalTexto.length()) {
      textoIndex += 2;
    }
    if (textoIndex > finalTexto.length()) {
      textoIndex = finalTexto.length();
    }
    visible = finalTexto.substring(0, textoIndex);
    text(visible, width/2, 320);

    if (millis() - tiempoCambio > 5000) {
      fill(0);
      rect(0, 0, width, height);
    }

    if (millis() - tiempoCambio > 7000) {
      botonX = width/2 - 170;
      if (mouseX > botonX && mouseX < botonX + botonW && mouseY > botonY && mouseY < botonY + botonH) {
        hoverBoton = true;
      } else {
        hoverBoton = false;
      }

      if (hoverBoton) {
        fill(180, 20, 20);
      } else {
        fill(40);
      }
      rect(botonX, botonY, botonW, botonH, 12);
      fill(255);
      textSize(28);
      text("VER NUEVAMENTE", width/2, botonY + 45);
    }
    textAlign(LEFT);
  }
}

// CLICK
void mousePressed() {
  if (pantalla == 7 && mouseX > botonX && mouseX < botonX + botonW && mouseY > botonY && mouseY < botonY + botonH) {
    pantalla = 0;
    tiempoCambio = millis();
    textoIndex = 0;
    posAda = -500;
    posLuis = 1280;
    alphaAda = 0;
    alphaLuis = 0;
    resetHecho = false;
    mouseMenuY = 300;
  }
}
