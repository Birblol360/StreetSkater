boolean gameWon = false;
boolean menu = true;
int score = 0;
boolean passed = false;
boolean gameOver = false;
Skater player;
ArrayList<Obstacle> obstacles = new ArrayList<Obstacle>();
void setup() {
  size(600, 400);
  frameRate(60);
  player = new Skater(120, 320);
  // Create three obstacles with space between
obstacles.add(new Obstacle(650));
obstacles.add(new Obstacle(1000));
obstacles.add(new Obstacle(1350));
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
// Update every obstacle in the ArrayList
for (Obstacle obstacle : obstacles) {
  obstacle.update();
  obstacle.display();

  // Check if the player hits an obstacle
  if (player.position.x + 25 > obstacle.x &&
      player.position.x - 25 < obstacle.x + obstacle.w &&
      player.position.y > obstacle.y &&
      player.position.y - 75 < obstacle.y + obstacle.h) {
    gameOver = true;
  }

  // Award a point for passing an obstacle
  if (obstacle.x + obstacle.w < player.position.x - 25 &&
      !obstacle.passed && !gameOver) {
    score++;
    obstacle.passed = true;
  }
}

// Win after passing 50 obstacles
if (score >= 50 && !gameOver) {
  gameWon = true;
}
// Display score
fill(255);
textAlign(LEFT);
textSize(24);
// Progress bar background
fill(50);
rect(20, 20, 200, 15);

// Progress towards 50 obstacles
fill(50, 200, 100);
rect(20, 20, map(score, 0, 50, 0, 200), 15);
// Game over or victory screen
if (gameOver || gameWon) {
  fill(0, 180);
  rect(0, 0, width, height);
  fill(255);
  textAlign(CENTER);
  textSize(40);
  if (gameWon) {
    text("YOU WIN!", width/2, height/2);
  } else {
    text("GAME OVER", width/2, height/2);
  }
  noLoop();
}
}
void keyPressed() {
  // Start the game
  if (menu && key == ENTER) {
    menu = false;
    return;
  }

  // Jump during gameplay
  if (key == ' ' && !menu && !gameOver && !gameWon) {
    player.jump();
  }

  // Restart after winning or losing
  if ((key == 'r' || key == 'R') && (gameOver || gameWon)) {
    player = new Skater(120, 320);

    // Reset all obstacles
    obstacles.clear();
    obstacles.add(new Obstacle(650));
    obstacles.add(new Obstacle(1000));
    obstacles.add(new Obstacle(1350));

    score = 0;
    gameOver = false;
    gameWon = false;
    loop();
  }
}
