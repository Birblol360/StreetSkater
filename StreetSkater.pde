boolean menu = true;
int score = 0;
boolean passed = false;
boolean gameOver = false;
Skater player;
Obstacle obstacle;
void setup() {
  size(600, 400);
  frameRate(60);
  player = new Skater(120, 320);
  obstacle = new Obstacle(650);
}

void draw() {
  if (menu) {
  background(245, 170, 140);

  fill(50);
  textAlign(CENTER);
  textSize(45);
  text("STREET SKATER", width/2, 150);

  textSize(20);
  text("Press ENTER to Start", width/2, 220);

  textSize(15);
  text("SPACE to jump over obstacles", width/2, 260);

  return;
}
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
obstacle.update();
obstacle.display();
// Increase score when passing an obstacle
if (obstacle.x + obstacle.w < player.position.x - 25 && !passed) {
  score++;
  passed = true;
}

// Reset when the obstacle respawns
if (obstacle.x > player.position.x) {
  passed = false;
}

// Display score
fill(255);
textAlign(LEFT);
textSize(24);
text("Score: " + score, 20, 35);
// Check collision
if (player.position.x + 25 > obstacle.x &&
    player.position.x - 25 < obstacle.x + obstacle.w &&
    player.position.y > obstacle.y &&
    player.position.y - 75 < obstacle.y + obstacle.h) {
  gameOver = true;
}

// Game over screen
if (gameOver) {
  fill(0, 180);
  rect(0, 0, width, height);

  fill(255);
  textAlign(CENTER);
  textSize(40);
  text("GAME OVER", width/2, height/2);
textSize(18);
text("Press R to Restart", width/2, height/2 + 40);
  noLoop();
}
}
void keyPressed() {
  if (menu && key == ENTER) {
  menu = false;
  return;
}
  if (key == ' ' && !gameOver) {
    player.jump();
  }

  if ((key == 'r' || key == 'R') && gameOver) {
    player = new Skater(120, 320);
    obstacle = new Obstacle(650);
    score = 0;
    passed = false;
    gameOver = false;
    loop();
  }
}
