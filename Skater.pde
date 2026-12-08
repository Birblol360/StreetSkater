class Skater {
  PVector position;
  PVector velocity;
  PVector acceleration;

  // Constructor
  Skater(float x, float y) {
    position = new PVector(x, y);
    velocity = new PVector(0, 0);
    acceleration = new PVector(0, 0.6);
  }

  // Update movement and gravity
  void update() {
    velocity.add(acceleration);
    position.add(velocity);

    // Stop the skater from falling through the ground
    if (position.y >= 320) {
      position.y = 320;
      velocity.y = 0;
    }
  }

  // Jump when touching the ground
  void jump() {
    if (position.y >= 320) {
      velocity.y = -12;
    }
  }

  // Draw the skateboarder
  void display() {
    pushMatrix();
    translate(position.x, position.y);
    noStroke();

    // Head
    fill(230, 185, 145);
    ellipse(0, -65, 22, 22);

    // Cool Hat
    fill(30);
    rect(-12, -77, 24, 8);
    rect(8, -72, 10, 4);

    // Swag Shirt
    fill(70, 120, 90);
    rect(-13, -54, 26, 27);

    // Archive Jeans
    fill(40, 45, 65);
    rect(-12, -27, 10, 17);
    rect(3, -27, 10, 17);

    // LV Skateboard
    fill(150, 85, 40);
    rect(-25, -10, 50, 5, 3);

    // Gucci Wheels
    fill(20);
    ellipse(-16, -4, 8, 8);
    ellipse(16, -4, 8, 8);

    popMatrix();
  }
}
