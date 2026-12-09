// Challenge 1: Designing an interactive restart button
class RestartButton {
  PVector position;
  float buttonWidth;
  float buttonHeight;
  boolean mouseOverButton;

  RestartButton(float x, float y, float w, float h) {
    position = new PVector(x, y);
    buttonWidth = w;
    buttonHeight = h;
    mouseOverButton = false;
  }

  void update() {
    // Check whether the mouse is over the button
    mouseOverButton = isMouseOver();
  }

  void display() {
    rectMode(CORNER);
    stroke(0);
    strokeWeight(1);

    // Change button color when hovered
    if (mouseOverButton) {
      fill(120, 220, 140);
    } else {
      fill(180);
    }

    rect(position.x, position.y, buttonWidth, buttonHeight);

    // Calculate the center of the button
    float centerX = position.x + buttonWidth / 2;
    float centerY = position.y + buttonHeight / 2;

    // Draw the circular restart arrow
    noFill();
    stroke(0);
    strokeWeight(2);

    arc(centerX, centerY, 16, 16, radians(50), radians(400));

    // Draw the arrowhead
    fill(0);
    noStroke();
   
    triangle(centerX + 2, centerY - 0, centerX + 12, centerY - 0, centerX + 7, centerY + 5);
  }

  boolean isMouseOver() {
    return mouseX >= position.x && mouseX <= position.x + buttonWidth && mouseY >= position.y && mouseY <= position.y + buttonHeight;
  }
}
