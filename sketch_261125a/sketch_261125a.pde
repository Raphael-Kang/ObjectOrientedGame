// Challenge 2 & 3: Implementing hit detection and target management || Game states and restart logic
ArrayList<Target> targets;
RestartButton restartButton;

int hits;
int misses;
int startTime;
int timeLimit = 30000;
boolean gameActive;
boolean playerWon;

void setup() {
  size(400, 400);
  smooth();
  noCursor();

  restartButton = new RestartButton(340, 355, 45, 30);

  resetGame();
}

void draw() {
  background(255);

  // Update and display the restart button
  restartButton.update();
  restartButton.display();

  // Draw the game interface
  drawGrid();
  drawHUD();

  if (gameActive) {
    updateGame();
  }

  // Display all targets
  for (int i = 0; i < targets.size(); i++) {
    targets.get(i).display();
  }

  // Display the end screen
  if (!gameActive) {
    drawEndScreen();
  }

  // Draw the mouse crosshair
  drawCrosshair();
}

void resetGame() {
  targets = new ArrayList<Target>();

  hits = 0;
  misses = 0;

  startTime = millis();

  gameActive = true;
  playerWon = false;

  // Create three starting targets
  for (int i = 0; i < 3; i++) {
    targets.add(new Target());
  }
}

void updateGame() {
  int elapsedTime = millis() - startTime;

  // Check losing conditions
  if (elapsedTime >= timeLimit || misses >= 15) {
    gameActive = false;
    playerWon = false;
    return;
  }

  // Check winning condition
  if (hits >= 30) {
    gameActive = false;
    playerWon = true;
    return;
  }

  // Update every target
  for (int i = 0; i < targets.size(); i++) {
    targets.get(i).update();
  }
}

void drawGrid() {
  stroke(0);
  strokeWeight(1);

  // Vertical grid lines
  for (int x = 20; x <= 380; x += 30) {
    line(x, 90, x, 340);
  }

  // Horizontal grid lines
  for (int y = 90; y <= 340; y += 30) {
    line(20, y, 380, y);
  }

  noFill();
  strokeWeight(2);
  rect(20, 90, 360, 250);
}

void drawHUD() {
  int elapsedTime = millis() - startTime;
  int remainingTime = max(0, timeLimit - elapsedTime);

  // Hit progress bar
  noStroke();
  fill(220);
  rect(20, 15, 180, 14);

  fill(40, 180, 80);
  float hitWidth = map(hits, 0, 30, 0, 180);
  rect(20, 15, hitWidth, 14);

  // Divide hit bar into 30 sections
  stroke(255);
  strokeWeight(1);

  for (int i = 1; i < 30; i++) {
    float x = 20 + i * 6;
    line(x, 15, x, 29);
  }

  // Timer bar
  noStroke();
  fill(220);
  rect(220, 15, 160, 14);

  fill(50, 120, 230);
  float timerWidth = map(remainingTime, 0, timeLimit, 0, 160);
  rect(220, 15, timerWidth, 14);

  // Miss indicators
  for (int i = 0; i < 15; i++) {
    if (i < misses) {
      fill(220, 40, 40);
    } else {
      fill(220);
    }

    noStroke();
    ellipse(28 + i * 12, 55, 9, 9);
  }
}

void drawCrosshair() {
  stroke(30, 200, 80);
  strokeWeight(2);
  noFill();

  ellipse(mouseX, mouseY, 18, 18);

  line(mouseX - 14, mouseY, mouseX + 14, mouseY);
  line(mouseX, mouseY - 14, mouseX, mouseY + 14);
}

void drawEndScreen() {
  noStroke();
  fill(0, 180);
  rect(20, 90, 360, 250);

  textAlign(CENTER, CENTER);
  textSize(30);
  fill(255);

  if (playerWon) {
    text("YOU WIN", 200, 190);
  } else {
    text("GAME OVER", 200, 190);
  }
}

void mousePressed() {
  // Restart the game when the button is clicked
  if (restartButton.isMouseOver()) {
    resetGame();
    return;
  }

  if (!gameActive) {
    return;
  }

  // Only count clicks inside the game area
  if (mouseX < 20 || mouseX > 380 || mouseY < 90 || mouseY > 340) {
    return;
  }

  boolean targetHit = false;

  // Check targets from the end of the ArrayList
  for (int i = targets.size() - 1; i >= 0; i--) {
    if (targets.get(i).isHit(mouseX, mouseY)) {
      targets.remove(i);
      hits++;

      targetHit = true;

      // Create a replacement target
      if (hits < 30) {
        targets.add(new Target());
      }

      break;
    }
  }

  // Count a miss if no target was hit
  if (!targetHit) {
    misses++;
  }
}
