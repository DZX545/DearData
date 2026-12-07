class Bird {

  float x, y;          // Bird's current horizontal and vertical position
  float startX, startY;   // Stores the bird's original starting position
  float speed;           // Controls how quickly the bird flies across the screen
  float birdScale;       // Controls the size of the bird
  float wingPhase;       // Controls the position of the bird's wings during flapping

  // CONSTRUCTOR: CREATES A NEW BIRD
  Bird(float startX, float startY, float s) {

    this.startX = startX;    // Bird's horizontal starting position
    this.startY = startY;    // Bird's vertical starting position

    birdScale = s;        // Sets the bird's size
    speed = random(1.35, 1.45);      // Gives the bird a slightly random flying speed

    wingPhase = random(TWO_PI);      // Gives the wings a random starting position

    x = startX;      // Places the bird at its starting horizontal position
    y = startY;     // Places the bird at its starting vertical position
  }

  // RESETS THE BIRD TO ITS STARTING POSITION
  void reset() {
    x = startX;      // Returns the bird to its original horizontal position
    y = startY;     // Returns the bird to its original vertical position

    wingPhase = random(TWO_PI);    // Resets the wing movement to a random starting phase
  }

  // UPDATES THE BIRD'S FLIGHT
  void update() {
    x += speed;           // Moves the bird towards the right side of the screen
    wingPhase += 0.13;    // Changes the wing phase to create a flapping movement


    y += sin(wingPhase) * 0.3;    // Moves the bird slightly up and down as it flies

    if (x > width + 30) {   // Checks whether the bird has flown past the right edge

      x = -30;                  // Moves the bird back to the left side of the screen
      y = random(75, 150);       // Gives the bird a new random flying height
    }   // Closes the if statement
  }    // Closes the update() method

  // DRAWS THE BIRD
  void display(float sunshine) {
    pushMatrix();         // Saves the current drawing posiitons
    translate(x, y);      // Moves the drawing origin to the bird's position
    scale(birdScale);    // Adjusts the bird's size


    stroke(111, 130, 116, 200 * sunshine);   // Sets the wing colour and links transparency to sunshine
    strokeWeight(1.8);   // Sets the thickness of the wing lines
    noFill();     // Prevents the wing shapes from being filled in

    float flap = sin(wingPhase) * 4.5;  // Calculates how far the wings move up and down

    // Left wing
    beginShape();   // Starts drawing the left wing
    vertex(-10, 0);   // Sets the starting point of the wing
    bezierVertex(-7, -flap, -4, -flap, 0, 0);    // Creates the curved shape of the wing
    endShape();        // Finishes drawing the left wing

    // Right wing
    beginShape();    // Starts drawing the right wing
    vertex(0, 0);     // Sets the starting point of the wing
    bezierVertex(4, -flap, 7, -flap, 10, 0);    // Creates the curved shape of the right wing
    endShape();          // Finishes drawing the right wing

    popMatrix();      // Restores the original drawing position and transformations
  }       // Closes display() method
}          // Closes the Bird class
