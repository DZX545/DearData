class Flower {
  float x, y;            // Stores the blossom's horizontal and vertical position
  float branchX, branchY; // Stores the original horizontal and vertical position of the branch
  float size;            // Stores the blossom's original size
  float sizeNow;            // Stores its current size during animations
  float openAmount = 1;        // Controls how open the blossom's petals are
  float colourAmount = 1;    // Controls the strength of the blossom's colour
  float targetSize;        // Stores the size the blossom is moving towards
  float targetOpen;         // Stores how open the blossom is moving towards
  float targetColour;     // Stores the colour strength the blossom is moving towards

  int mood;     // Stores the blossom's mood from the train data: 1, 2, 3 or -1

  boolean activated = false;    // Stops the same blossom from being activated repeatedly
  boolean disappeared = false;   // Records whether the original blossom has disappeared
  int petalsLanded = 0;         // Counts how many petals have reached the ground

  // CONSTRUCTOR: CREATES A NEW BLOSSOM
  Flower(float startX, float startY, int flowerMood, float flowerSize, float branchX, float branchY) {
    x = startX;   // Sets the blossom's horizontal position
    y = startY;   // Sets the blossom's vertical position

    this.branchX = branchX;   // Stores the original branch X position
    this.branchY = branchY;   // Stores the original branch Y position

    mood = flowerMood;   // Assign mood based on train data

    size = flowerSize;    // Stores the blossom's original size
    sizeNow = flowerSize;   // Sets its starting size to its original size

    targetSize = size;   // Sets the initial target size
    targetOpen = 1;      // Starts with the petals fully open

    targetColour = 1;    // Starts with the original colour strength
  }

  // ACTIVATES THE BLOSSOM ACCORDING TO ITS MOOD
  void activate() {
    if (activated) {
      return;      // Stops the blossom from being activated a second time
    }

    activated = true;     // Records that the blossom has been activated
    println("Flower mood: " + mood);   // Prints the blossom's mood in the Processing console

    // STOPS THE SUN AND BIRDS FOR NON-HAPPY BLOSSOMS

    if (mood != 3) {

      sunTimer = 0;        // Stops the sunshine timer
      birdTimer = 0;      // Stops the bird sound timer

      sunAmount = 0;    // Removes the sunshine effect immediately

      if (birdSound.isPlaying()) birdSound.stop();  // Stops the bird audio if it is playing
    }

    if (mood == 3) {      // Checks whether its mood is HAPPY

      sunTimer = 240;        // Keeps the sunshine active for 240 frames
      birdTimer = sunTimer;    // Keeps the bird sound active for 240 frames


      if (birdSound.isPlaying()) birdSound.stop();   // Stops any previous bird audio before restarting it

      birdSound.loop();   // Repeats the bird tweeting while the HAPPY effect is active

      targetSize = size * 1.4;  // Makes the blossom grow to 1.4 times its original size
    }
    // NEUTRAL MOOD: BLOSSOM FADES BUT REMAINS OPEN
    else if (mood == 2) {

      targetColour = 0.4;    // Reduces the strength of the blossom's colour
      targetOpen = 1;     // Keeps the petals fully open
    }
    // DOWN MOOD: BLOSSOM BREAKS APART AND RAIN STARTS
    else if (mood == 1) {
      rainSound.play();    // Plays the rain audio

      targetOpen = 0.05;     // Makes the blossom close almost completely

      // CREATES 18 FALLING PETALS
      for (int i = 0; i < 18; i++) {
        // Creates a new petal oject and stores each object in the petals ArrayList
        petals.add(new Petal(x, y, this));  // Connects each petal to the Flower object that created it
      }

      startRain(20); // Starts the rain timer for 20 frames
    }
    // CANCELLED MOOD: BLOSSOM CLOSES AND REMAINS ON THE BRANCH
    else if (mood == -1) {   // Checks whether the train was cancelled
      targetOpen = 0.05;     // Closes the blossom without creating falling petals
    }     // Closes CANCELLED condition
  }     //  Closes activate() method


  // MAKES A DOWN BLOSSOM DISAPPEAR WHEN ACTIVATED
  void update() {

    sizeNow = lerp(sizeNow, targetSize, 0.08);   // Gradually changes the blossom's size towards its target
    openAmount = lerp(openAmount, targetOpen, 0.5);   // Gradually changes how open the petals are
    colourAmount = lerp(colourAmount, targetColour, 0.05);  // Gradually changes the strength of the blossom's colour

    // MAKES A DOWN BLOSSOM DISAPPEAR WHEN ACTIVATED
    if (mood == 1 && activated) {
      disappeared = true;   // Hides the original blossom while its individual petals fall
    }
  }
  // DRAWS THE BLOSSOM
  void display() {
    if (disappeared) return;    // Stops drawing the blossom if it has disappears

    pushMatrix();    // Saves the current drawing position and transformations
    translate(x, y);   // Moves the drawing origin to the flower's position
    noStroke();    // Removes outlines from the blossom


    fill(232, 132, 163, 18);   // Sets the faint pink halo colour
    ellipse( 0, 0, sizeNow * 2.5, sizeNow * 2.5);  // Draws the soft glow around the blossom

    // CHOOSES WHETHER TO DRAW A BUD OR AN OPEN BLOSSOM
    if (openAmount < 0.3) {    // Checks whether the blossom is mostly closed
      if (mood == -1) {
        // Moves the cancelled blossom down so its stem touches the branch
        translate(branchX - x, branchY - y + 18);
        rotate(PI);   // Rotates the blossom 180 degrees so it hangs upside down
      }
      drawBud();     // Draws the closed blossom bud
    } else {
      drawBlossom();    // Draws the fully or partially open blossom
    }

    popMatrix();    // Restores the original drawing position and transformations
  }


  // DRAWS THE FIVE PETALS OF THE BLOSSOM
  void drawBlossom() {

    color petalColour = lerpColor(whitePetal, pink, colourAmount);      // Blends the petal colour according to the colour strength
    color innerColour = lerpColor(whitePetal, palePink, colourAmount);   // Blends the inner highlight colour

    // REPEATS THE PROCESS TO CREATE FIVE PETALS
    for (int i = 0; i < 5; i++) {

      pushMatrix();   // Saves the current drawing transformations
      rotate(TWO_PI * i / 5.0);   // Rotates each petal evenly around the blossom centre

      float petalLength = sizeNow * openAmount;         // Calculates the current petal length
      float petalWidth = sizeNow * 0.68 * openAmount;   // Calculates the current petal width

      fill(petalColour, 245);   // Sets the main petal colour
      ellipse(0, -petalLength * 0.48, petalWidth, petalLength * 0.78);  // Draws the main rounded petal

      // LIGHTER HIGHLIGHT INSIDE EACH PETAL
      fill(innerColour, 160);   // Sets the lighter highlight colour
      ellipse(0, -petalLength * 0.55, petalWidth * 0.48, petalLength * 0.35);    // Draws the smaller highlight

      popMatrix();   // Restores the drawing transformations before the next petal
    }

    // FLOWER CENTRE
    fill(gold);   // Sets the blossom centre to gold
    // Draws the golden centre
    ellipse(0, 0, max(2, sizeNow * 0.32), max(2, sizeNow * 0.32));

    // FlOWER STAMENS
    stroke(gold);   // Sets the stamen colour to gold
    strokeWeight(0.7);   // Sets the stamen line thickness

    for (int i = 0; i < 5; i++) {
      float a = TWO_PI * i / 5.0;    // Calculates the angle for each stamen

      line(cos(a) * 1.5, sin(a) * 1.5, // Calculates the starting point of the stamen
        cos(a) * 3.0, sin(a) * 3.0);  // Calculates the ending point of the stamen
    }

    noStroke();    // Removes the stamen outline settings
  }

  // DRAWS A CLOSED FLOWER BUD
  void drawBud() {

    fill(190, 94, 124, 240);    // Sets the darker pink bud colour

    ellipse(0, 0, sizeNow * 0.75, sizeNow * 1.5);   // Draws the main closed bud shape

    fill(lerpColor(whitePetal, palePink, colourAmount));  // Sets the lighter highlight colour
    // Draws the highlight on the bud
    ellipse(-sizeNow * 0.12, -sizeNow * 0.2, sizeNow * 0.35, sizeNow * 0.65);

    stroke(bark);                        // Sets the stem colour to brown
    strokeWeight(1);                    // Sets the stem thickness
    line(0, sizeNow * 0.5, 1, sizeNow);   // Draws the small stem underneath the bud

    noStroke();    // Removes the outline settings
  }
  // CHECKS WHETHER THE MOUSE CLICKED CLOSE ENOUGH TO THE BLOSSOM
  boolean isClicked(float mouseX, float mouseY) {

    float distance = dist(mouseX, mouseY, x, y);

    /*
  dist - calculates the distance between two points
     mouseX and mouseY - are the coordinates of the mouse click
     x and y are the coordinates of the blossom
     */

    return distance < sizeNow;  // Returns true if the mouse is within the blossom's clickable area
  }   // Closes isClicked()
}   // Closes class Flower
