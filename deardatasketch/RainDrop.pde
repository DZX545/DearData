class RainDrop {
  float x, y;          // Horizontal/vertical position
  float length;       //  Raindrop length
  float speed;       //  How quickly raindrop falls down from the screen

  // CONSTRUCTOR: CREATES A NEW RAINDROP
  RainDrop() {
    reset();               // Gives the raindrop its initial properties
    y = random(height);     // Places the raindrop at a random vertical position on the screen
  }

  // RESETS THE RAINDROP
  void reset() {
    x = random(-50, width + 50);    // Places the raindrop at a random horizontal position
    y = random(-height, -10);        // Places the raindrop above the screen

    length = random(9, 19);      // Gives each raindrop a random length
    speed = random(5, 10);      // Gives each raindrop a random falling speed
  }

  // UPDATES THE RAINDROP'S MOVEMENT
  void update() {
    if (rainAmount < 0.01) return;

    y += speed * (0.35 + rainAmount);   // Moves the raindrop downwards adjusting its speed to the rain intensity
    x -= 1.0;                            // Moves the raindrop slightly to the left
    if (y > height + 20 || x < -50) {    // Checks whether the raindrop has moved outside the screen
      reset();                         // Sends the raindrop back above the screen
    }  // Closes the if statement
  }   // Closes the update() method
  // DRAWS THE RAINDROP
  void display() {
    if (rainAmount < 0.01) return;   // Prevents the raindrop from being drawn when rain is not visible

    stroke(105, 145, 165, 185 * rainAmount);  // Sets the raindrop colour and transparency
    strokeWeight(1.2);     // Sets the thickness of the raindrop

    line(
      x, y, // Sets the starting point of the raindrop
      x - 3.0, y + length * rainAmount);  // Sets the ending point and length of the raindrop

    noStroke();         // Removes the outline before drawing other objects
  }   // Closes the display() method
}   // Closes the RainDrop class
