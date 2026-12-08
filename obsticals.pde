class Obstacle {
  float x;
  float y;
  float w = 30;
  float h = 40;
  float speed = 5;

  Obstacle(float startX) {
    x = startX;
    y = 320 - h;
  }

  void update() {
    x -= speed;

    if (x + w < 0) {
      x = width + random(100, 300);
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
