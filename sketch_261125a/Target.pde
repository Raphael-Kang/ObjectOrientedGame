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
    position = new PVector(
      random(45, 355),
      random(115, 315)
    );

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
