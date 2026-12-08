class Obstacle {
  float x;
  float y;
  float w = 30;
  float h = 40;
  float speed = 5;
  boolean passed = false;
  

  Obstacle(float startX) {
    x = startX;
    y = 320 - h;
  }

void update() {
  x -= speed;

  // Respawn the obstacle after it leaves the screen
  if (x + w < 0) {
    x += 1050;
    passed = false;
  }
}
  void display() {
    noStroke();
    fill(230, 120, 30);
    rect(x, y, w, h);

    fill(255);
    rect(x, y + 10, w, 8);
  }
}
