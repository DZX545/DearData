class Petal {
  float x, y;             // Petal horizontal and vertical position
  float vx, vy;          //  Petals horizontal and vertical movement speeds
  float size;           //   Petal's size
  float rotation;      //    Petal's current rotation angle
  float alpha;        //     Controls petal's transparency
  boolean landed = false;  // Records whether a petal has reached the ground
  Flower owner;      // Stores the blossom this petal belongs to
  float groundY;    // Stores a small random adjustment to the petal's landing height

  // CONSTRUCTOR: CREATES A NEW PETAL
  Petal(float startX, float startY, Flower owner) {
    x = startX;     // Sets the petal's starting horizontal position
    y = startY;      // Sets the petal's starting vertical position
    this.owner = owner;    // Connects each petal to the blossom it belongs to

    vx = random(-2.2, 2.2);   // Random horizontal speed (left and right)
    vy = random(-1.5, 2.5);   // Random vertical speed (up and down)

    size = random(8, 14);        // Gives each petal a random size
    rotation = random(TWO_PI);    // Gives each petal a random starting rotation
    alpha = 255;                  // Makes the petal fully visible
    groundY = random(0, 6);      // Gives the petal a slightly different landing height
  }

  // UPDATES THE PETAL'S MOVEMENT
  void update() {
    if (! landed) {         // Only moves the petal if it has not reached the ground

      // DOWN: PETALS FALL TOWARDS THE GROUND
      x += vx;               // Moves the petal horizontally
      y += vy;              // Moves the petal vertically
      vy += 0.14;             // Makes DOWN petals accelerate as they fall
      rotation += 0.05;        // Gradually rotates the petal as it falls


      float t = constrain(x / width, 0, 1);    // Converts the horizontal position into a value between 0 and 1
      float hillSurfaceY = bezierPoint(582, 548, 605, 565, t) + groundY;    // Calculates the ground height at the petal's horizontal position

      if (y >= hillSurfaceY) {      // Checks whether the petal has reached the ground
        y = hillSurfaceY;          // Places the petal onto the ground
        landed = true;           // Marks the petal as landed so its movement stops


        if (owner != null) {
          owner.petalsLanded++;    // Increases the landed petal count of its original blossom
        }   // Closes the owner != null if statement
      }   // Closes the y >= hillSurfaceY if statement
    }    // Closes the !landed if statement
  }     // Closes the update() method

  // DRAWS THE PETAL
  void display() {
    pushMatrix();               // Saves the current drawing position and transformations
    translate(x, y);          // Moves the drawing origin to the petal's location
    rotate(rotation);        // Rotates the petal
    noStroke();             // Removes its outline
    fill(pink, alpha);       // Keeps petals pink while falling and after landing
    ellipse(0, 0, size, size * 0.6);   // Draws the petal as a small oval

    popMatrix();   // Restores the original drawing position and transformations
  }   // Closes the display() method
}    // Closes the Petal class
