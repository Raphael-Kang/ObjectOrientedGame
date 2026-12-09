// Make the class Target
class Target {

  PVector position;
  PVector velocity;
  PVector acceleration;

  float radius;
  color targetColor;
  
// Set the basic movement and color change for the targets
  Target() {
    // Create a random starting position
    position = new PVector(random(45, 355), random(115, 315));

    // Give the target an initial velocity
    velocity = PVector.random2D();
    velocity.mult(random(0.8, 1.2));

    // Start with zero acceleration
    acceleration = new PVector(0, 0);

    radius = 15;

    // Randomly choose blue or red
    if (random(1) < 0.5) {
      targetColor = color(40, 120, 230);
    } else {
      targetColor = color(220, 50, 50);
    }
  }
  
// Movement and boundary bouncing
  void update() {
    // Apply a small random acceleration
    acceleration.set(
      random(-0.02, 0.02),
      random(-0.02, 0.02)
    );

    velocity.add(acceleration);
    velocity.limit(1.3);

    position.add(velocity);

    // Bounce off the left and right boundaries
    if (position.x - radius < 20) {
      position.x = 20 + radius;
      velocity.x *= -1;
    }

    if (position.x + radius > 380) {
      position.x = 380 - radius;
      velocity.x *= -1;
    }

    // Bounce off the top and bottom boundaries
    if (position.y - radius < 90) {
      position.y = 90 + radius;
      velocity.y *= -1;
    }

    if (position.y + radius > 340) {
      position.y = 340 - radius;
      velocity.y *= -1;
    }
  }
  
// Draw the basic target
  void display() {
    noStroke();

    // Draw the target
    fill(targetColor);
    ellipse(position.x, position.y, radius * 2, radius * 2);

    // Draw the inner target circle
    fill(255);
    ellipse(position.x, position.y, radius, radius);

    fill(targetColor);
    ellipse(position.x, position.y, 7, 7);
  }
  
// Check whether the mouse click hits the target, then return
  boolean isHit(float mouseX, float mouseY) {
    float distance = dist(mouseX, mouseY, position.x, position.y);

    return distance <= radius;
  }
}
