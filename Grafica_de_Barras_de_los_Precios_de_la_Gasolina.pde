int dias = 29;
float[] preciosSuperior = new float[dias];
float[] preciosRegular = new float[dias];
PVector[] puntosSup = new PVector[dias];
PVector[] puntosReg = new PVector[dias];

void setup() {
  size(900, 500);
  float baseSup = 34.09; 
  float baseReg = 32.59;
  for (int i = 0; i < dias; i++) {
    float variacion = random(-0.15, 0.25); 
    preciosSuperior[i] = baseSup + (i * 0.08) + variacion;
    preciosRegular[i] = baseReg + (i * 0.07) + variacion;
    float x = map(i, 0, dias-1, 100, 800);
    float ySup = map(preciosSuperior[i], 30, 42, 400, 100);
    float yReg = map(preciosRegular[i], 30, 42, 400, 100);
    puntosSup[i] = new PVector(x, ySup);
    puntosReg[i] = new PVector(x, yReg);
  }
}

void draw() {
  background(245);
  dibujarEjes();
  noFill();
  strokeWeight(2);
  stroke(200, 0, 0);
  beginShape();
  for (PVector v : puntosSup) vertex(v.x, v.y);
  endShape();
  stroke(0, 0, 200);
  beginShape();
  for (PVector v : puntosReg) vertex(v.x, v.y);
  endShape();
  interaccion();
  fill(0);
  textSize(16);
  textAlign(LEFT);
  text("Tendencia de Precios Guatemala (Marzo - Abril 2026)", 100, 50);
  fill(200, 0, 0); text("● Superior (Q)", 600, 50);
  fill(0, 0, 200); text("● Regular (Q)", 720, 50);
}

void dibujarEjes() {
  stroke(150);
  line(100, 400, 800, 400);
  line(100, 100, 100, 400);  
  fill(100);
  textSize(10);
  for (int i = 0; i < dias; i += 5) {
    float x = map(i, 0, dias-1, 100, 800);
    text("Día " + (i+1), x, 420);
  }
  for (int p = 30; p <= 42; p += 2) {
    float y = map(p, 30, 42, 400, 100);
    text("Q" + p, 70, y);
  }
}
void interaccion() {
  for (int i = 0; i < dias; i++) {
    if (dist(mouseX, mouseY, puntosSup[i].x, puntosSup[i].y) < 10) {
      fill(0);
      rect(mouseX, mouseY - 40, 110, 35, 5);
      fill(255);
      text("Día " + (i+1) + ": Q" + nf(preciosSuperior[i], 1, 2), mouseX + 5, mouseY - 20);
    }
  }
}
