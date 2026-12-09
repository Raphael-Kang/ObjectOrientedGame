// Challenge 2: Implementing hit detection and target management
ArrayList<Target> targets;


int hits;
int misses;

void mousePressed() {
  // Only count clicks inside the game area
  if (mouseX < 20 || mouseX > 380 ||
      mouseY < 90 || mouseY > 340) {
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
