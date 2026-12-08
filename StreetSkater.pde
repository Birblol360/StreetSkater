Skater player;

void setup() {
  size(600, 400);
  frameRate(60);
  player = new Skater(120, 320);
}

void draw() {
  // Sunset sky
  background(235, 175, 145);

  // Sun
  noStroke();
  fill(255, 220, 140);
  ellipse(480, 90, 90, 90);

  // City buildings
  fill(120, 110, 135);
  rect(0, 150, 80, 170);
  rect(100, 100, 80, 220);
  rect(200, 180, 80, 140);
  rect(300, 130, 80, 190);
  rect(400, 160, 80, 160);
  rect(500, 110, 80, 210);

  // Ground
  fill(50, 50, 60);
  rect(0, 320, 600, 80);

  // Pavement
  fill(180);
  rect(0, 320, 600, 5);
  player.update();
player.display();
}
void keyPressed() {
  if (key == ' ') {
    player.jump();
  }
}
