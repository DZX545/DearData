import processing.sound.*;


ArrayList<Flower> flowers = new ArrayList<Flower>();       // STORES FLOWER OBJECTS
ArrayList<Petal> petals = new ArrayList<Petal>();         // STORES PETAL OBJECTS
ArrayList<RainDrop> rain = new ArrayList<RainDrop>();    // STORES RAINDROP OBJECTS
ArrayList<Bird> birds = new ArrayList<Bird>();          // STORES BIRD OBJECTS

//COLORS
color skyBlue = color(190, 220, 240);
color rainySky = color(155, 180, 195);
color bark = color(86, 57, 49);
color pink = color (232, 132, 163);      // MAIN CHERRY BLOSSOM COLOR
color palePink = color(250, 190, 205);    // LIGHTER CHERRY BLOSSOM COLOR
color whitePetal = color(255, 251, 247);   // PETAL HIGHLIGHTS
color gold = color(226, 170, 91);          // SUN AND FLOWER CENTRES

//ANIMATION VARIABLES
float rainAmount = 0;  // CONTROLS HOW VISIBLE THE RAIN ANIMATION IS
float sunAmount = 0;

int rainTimer = 0;  // COUNTS HOW LONG THE RAIN ANIMATION REMAINS ACTIVE
int sunTimer = 0;
int birdTimer = 0;

boolean showKey = false;   // CONTROLS WHETHER THE BLOSSOM MOOD KEY IS DISPLAYED

String message = "Click a blossom to explore its mood";

String[] moods = {
  "DOWN", "NEUTRAL", "HAPPY", "CANCELLED"
};

// 100 TRAIN DATA GLOBAL VARIABLES

int[] amDelay = new int[100];   // MORNING TRAIN DELAY
int[] pmDelay = new int[100];   // AFTERNOON TRAIN DELAY
int[] dailyMood = new int[100];   // OVERALL MOOD: 1,2,3,-1
int flowerIndex = 0;         // KEEPS TRACK OF WHICH DAY EACH BLOSSOM REPRESENTS

// SOUND CREDITS

// Rain sound: "Soft Window-Pattering Rain 46"
// Source: SFXMint
// https://sfxmint.com/sounds/ambience-rain-46
// Licence: CC0 1.0 (Public Domain)

// Bird sound: "Melodic Warbling Bird Chirping 44"
// Source: SFXMint
// https://sfxmint.com/sounds/animal-bird-44
// Licence: CC0 1.0 (Public Domain)

SoundFile rainSound;  // STORES THE RAIN AUDIO FILE
SoundFile birdSound;  // STORES THE BIRD TWEETING AUDIO FILE

void setup() {
  size(900, 650);
  smooth(8);    // SMOOTHS THE EDGES OF SHAPES AND LINES

  rainSound = new SoundFile(this, "rain.wav"); // LOADS THE RAIN AUDIO FILE FROM THE DATA FOLDER
  birdSound = new SoundFile(this, "birds.wav");  // LOADS THE BIRD AUDIO FILE FROM THE DATA FOLDER

  randomSeed(24);
  frameRate(60);

  enterTrainData();  // LOADS THE RECORDED TRAIN DELAYS AND DAILY MOODS INTO THE MAIN ARRAYS

  // CREATE 100 BLOSSOMS
  // MAIN BRANCH: 60 BLOSSOMS
  addBranchFlowers(
    15, 485, 220, 440, 500, 280, 875, 115, 60, 20
    );

  // FOUR OFFSHOOTS: 10 BLOSSOMS EACH
  addBranchFlowers(195, 445, 170, 400, 155, 350, 130, 305, 10, 20);
  addBranchFlowers(345, 370, 365, 325, 390, 285, 415, 245, 10, 15);
  addBranchFlowers(530, 270, 530, 235, 545, 200, 570, 170, 10, 20);
  addBranchFlowers(690, 190, 720, 205, 750, 230, 785, 245, 10, 20);


  // 160 RAIN DROPLETS
  // Creates raindrop objects
  for (int i = 0; i < 160; i++) {
    rain.add(new RainDrop());
  }

  // THREE BIRDS
  // Creates bird objects with with its own starting position and size/speed
  birds.add(new Bird(-35, 85, 0.85));
  birds.add(new Bird(-105, 125, 1.0));
  birds.add(new Bird(-175, 100, 0.72));
}

// STORES THE RECORDED TRAIN JOURNEY DATA
void enterTrainData() {

  // AM TRAIN DELAYS FOR ALL 100 DAYS IN MINUTES
  int[] amData = {
    0, 3, 0, 3, 1, 7, 0, 2, 2, 3,
    3, 2, 0, 3, 1, 0, 2, 0, 3, 4,
    0, 4, 0, 0, 3, 2, 4, -1, 0, -1,
    1, 0, 2, 2, 0, 4, 3, 0, 2, 5,
    0, 7, 2, 0, 4, 1, 3, 7, 2, 0,
    7, 4, 2, 0, 3, 0, 2, 0, 2, 2,
    0, 0, 2, 3, 0, 2, 7, 3, 4, 5,
    5, 3, 2, 2, 3, 0, 1, 0, 0, 4,
    0, 3, 2, 7, 0, 1, 2, 0, 1, 2,
    7, 4, 7, 4, -1, 2, 0, 0, 9, 3
  };

  // PM TRAIN DELAYS FOR ALL 100 DAYS IN MINUTES
  int[] pmData = {
    5, 15, 0, 24, 0, 2, 45, -1, 5, 17,
    8, 0, 5, 10, 14, 10, 0, 16, 17, 6,
    12, 29, 8, 22, 14, 3, 0, 0, 0, 11,
    0, 7, 4, 6, 28, 9, 1, 5, 13, 3,
    0, 0, -1, 7, 0, 10, 17, 0, 0, 5,
    0, 7, 1, 0, 9, 7, 0, 9, 0, 7,
    4, 0, 9, 15, 0, 11, 20, 0, 2, 0,
    -1, 9, 15, 11, 7, 0, 2, 5, 3, 18,
    2, 7, 15, 0, 0, 21, 0, 4, 3, 3,
    15, 1, 10, 6, 3, 5, 0, 0, 12, 5
  };

  // RECORDED DAILY MOOFS FOR ALL 100 DAYS
  int[] moodData = {
    2, 1, 3, 1, 2, 2, 1, -1, 3, 1,
    1, 3, 3, 1, 1, 1, 3, 1, 1, 2,
    1, 1, 2, 1, 1, 3, 2, -1, 3, -1,
    3, 2, 2, 2, 1, 2, 3, 3, 1, 2,
    3, 2, -1, 2, 3, 1, 1, 2, 3, 3,
    2, 1, 3, 3, 1, 2, 3, 1, 3, 2,
    2, 3, 1, 1, 3, 1, 1, 3, 2, 3,
    -1, 1, 1, 1, 2, 3, 3, 2, 2, 1,
    3, 2, 1, 2, 3, 1, 3, 3, 2, 2,
    1, 3, 1, 2, -1, 2, 3, 3, 1, 2
  };

  // COPIES THE SPREADSHEET DATA INTO THE MAIN ARRAYS
  for (int i = 0; i < 100; i++) {
    amDelay[i] = amData [i];
    pmDelay[i] = pmData [i];
    dailyMood[i] = moodData [i];
  }  // Closes the for loop
}    // Closes the enterTrainData() method

void draw() {
  if (rainTimer > 0) rainTimer--;  // Decreases the rain timer by one frame
  // CHECKS WHETHER ANY DOWN PETALS ARE STILL FALLING
  for (Petal p : petals) {
    if (!p.landed && p.owner != null && p.owner.mood == 1) {
      rainTimer = max(rainTimer, 15);  // Keeps the rain active while a DOWN petal is falling
      break;  // Stops checking once a falling DOWN petal is found
    }  // Closes the if statement
  }    // Closes the for loop

  // STOPS THE RAIN SOUND WHEN THE RAIN TIMER FINISHES
  if (rainTimer <= 0 && rainSound != null && rainSound.isPlaying()) {
    rainSound.stop();
  }

  if (sunTimer > 0)
    sunTimer--;            // DECREASES THE SUN TIMER BY ONE IN EACH FRAME

  birdTimer = sunTimer;

  // STOPS THE BIRD SOUND WHEN THE BIRD TIMER FINISHES
  if (birdTimer <= 0 && birdSound != null && birdSound.isPlaying()) {
    birdSound.stop();
  }

  float targetRain = rainTimer > 0 ? 1.0 : 0.0; // Makes the rain visible while its timer is active
  float targetSun = sunTimer > 0 ? 1.0 : 0.0;  // Makes the sunshine visible while its timer is active

  rainAmount = lerp(rainAmount, targetRain, 0.10);  // Gradually fades the rain in or out
  sunAmount = lerp(sunAmount, targetSun, 0.035);   // Gradually fades the sunshine in or out

  // DRAW BACKGROUND
  // BLENDS THE NORMAL SKY WITH THE RAINY SKY
  color sky = lerpColor(skyBlue, rainySky, rainAmount);
  // ADDS A WARM TINT WHEN THE SUN APPEARS
  sky = lerpColor(sky, color(255, 246, 215), sunAmount * 0.30);
  background(sky);


  // DRAW THEM BEHIND THE SUN, TREE AND FLOWERS
  if (sunAmount > 0.01) {   // Checks whether sunshine is visible
    for (Bird b : birds) {
      b.update();            // Updates each bird's position and wing movement
      b.display(sunAmount);  // Birds only fly when the sun is visible
    }
  }

  //DRAW OBJECTS
  drawSun();
  drawRain();
  drawTree();
  drawGround();

  // UPDATE AND DISPLAY EVERY BLOSSOM
  for (Flower f : flowers) {       // Takes each flower object from the flowers ArrayList one at a time
    f.update();                   // Changes what the flower looks like/its movement
    f.display();                 // Draws it onto the screen
  }
  // UPDATE AND DISPLAY FALLEN PETALS
  for (Petal p : petals) {      // Takes each petal object one at a time
    p.update();                // Updates its movement and landing position
    p.display();              // Draws it onto the screen
  }

  // DRAW INSTRUCTIONS
  drawInstructions();   // Shows the instructions at the top of the sketch

  if (showKey) {
    drawKey();
  }
}

void drawTree() {
  noFill();             // Prevents the branch shapes from being filled in
  stroke(bark);        // Sets the branch outline colour to brown
  strokeCap(ROUND);      // Makes the ends of branch lines rounded
  strokeJoin(ROUND);    // Makes connected branch lines corners smoother

  // MAIN BRANCH
  strokeWeight(10);    // Sets the main branch thickness to 10 pixels
  bezier(15, 485, 220, 440, 500, 280, 875, 115);  // Draws the main curved branch using four control points

  // FOUR MAIN OFFSHOOTS
  strokeWeight(5);  // Makes the smaller branches thinner than the main branch
  bezier(195, 445, 170, 400, 155, 350, 130, 305);
  bezier(345, 370, 365, 325, 390, 285, 415, 245);
  bezier(530, 270, 530, 235, 545, 200, 570, 170);
  bezier(690, 190, 720, 205, 750, 230, 785, 245);

  // SMALLER BRANCHES
  strokeWeight(3);    // Makes the smaller branches thinner
  bezier(130, 310, 105, 290, 95, 265, 100, 240);
  bezier(160, 365, 195, 350, 220, 330, 235, 300);
  bezier(400, 270, 430, 250, 450, 220, 450, 195);
  bezier(385, 300, 350, 285, 330, 260, 325, 235 );
  bezier(550, 215, 580, 225, 605, 225, 625, 215);
  bezier(735, 220, 745, 190, 765, 170, 790, 160);

  // TINY BRANCH TIPS

  strokeWeight(2);  // Makes the smallest branch tips thinner
  line(100, 240, 85, 225);
  line(235, 300, 255, 282);
  line(450, 195, 465, 180);
  line(325, 235, 310, 218);
  line(625, 215, 645, 200);
  line(790, 160, 810, 150);

  noStroke();   // Removes the branch outline settings before drawing other objects
}

void drawSun() {
  if (sunAmount < 0.01) return;  // Stops drawing the sun when it is almost invisible

  pushMatrix(); // Saves the current drawing position and transformations
  translate(105, 115);  // Moves the drawing origin to the sun's position


  noStroke();
  fill(255, 213, 118, 35 * sunAmount); // Sets a transparent outer glow
  ellipse(0, 0, 125, 125);  // Draws the largest glow around the sun

  fill(255, 218, 128, 65 * sunAmount);  // Sets a brighter inner glow
  ellipse(0, 0, 95, 95); // Draws the smaller glow

  stroke(235, 177, 91, 210 * sunAmount); // Sets the colour and transparency of the sun rays
  strokeWeight(2);  // Sets the thickness of the rays

  // DRAWS 12 SUN RAYS
  for (int i = 0; i < 12; i++) {
    float a = TWO_PI * i / 12.0;  // Calculates the angle for each ray
    line(
      cos(a) * 30, sin(a) * 30, // Calculates the starting point of the ray
      cos(a) * 39, sin(a) * 39    // Calculates the ending point of the ray
      );
  }

  noStroke();
  fill(255, 218, 128, 245 * sunAmount);  // Sets the main sun colour
  ellipse(0, 0, 54, 54);         // Draws the main sun circle

  fill(255, 235, 176, 180 * sunAmount);  // Sets a lighter colour for the highlight
  ellipse(-8, -8, 22, 22);        // Draws the small highlight inside the sun


  popMatrix();   // Restores the original drawing position and transformations
}

void drawRain() {
  if (rainAmount < 0.01) return;  // Stops drawing rain when the rain effect is almost invisible

  for (RainDrop r : rain) {
    r.update();      // Updates the position of each raindrop
    r.display();    // Draws each raindrop
  }
}

void startRain (int duration) {
  rainTimer = duration;    // Sets how many frames the rain should remain active
}


void addBranchFlowers(
  float x1, float y1, // Starting coordinates of the branch curve
  float x2, float y2,
  float x3, float y3,
  float x4, float y4, // Ending coordinates of the branch curve
  int count, float spread  // Number of blossoms and their maximum distance from the branch
  ) {

  // REPEATS THE PROCESS FOR THE REQUIRED NUMBER OF BLOSSOMS
  for (int i = 0; i < count; i++) {

    float t = (i + 1.0) / (count + 1.0);  // Calculates the position of each blossom along the branch

    t += random(-0.004, 0.004);     // Adds a small random variation to the blossom's position
    t = constrain(t, 0.02, 0.98);   // Keeps the blossom within the branch curve


    float x = bezierPoint(x1, x2, x3, x4, t);  // Calculates the blossom's X coordinates on the curve
    float y = bezierPoint(y1, y2, y3, y4, t);  // Calculates the blossom's Y coordinates on the curve

    float dx = bezierTangent(x1, x2, x3, x4, t);   // Finds the horizontal direction of the branch at the blossom's position
    float dy = bezierTangent(y1, y2, y3, y4, t);    // Finds the vertical direction of the branch at the blossom's position

    float len = sqrt(dx* dx + dy * dy);    // Calculates the length of the direction vector

    if (len > 0) {
      dx /= len;     // Normalises the horizontal direction value
      dy /= len;    // Normalises the vertical direction value
    }

    float side = (i % 2 == 0) ? 1 : -1;  // Alternates blossoms between opposite sides of the branch
    float offset = random(spread * 0.70, spread * 0.85);   // Randomly chooses how far each blossom sits from the branch


    float fx = x - dy * offset * side;   // Calculates the final horizontal position of the blossom
    float fy = y + dx * offset * side;   // Calculates the final vertical position of the blossom

    int flowerMood;    // Stores the mood assigned to the current blossom

    // CHECKS WHETHER EITHER TRAIN JOURNEY WAS CANCELLED
    if (amDelay[flowerIndex] == -1 || pmDelay[flowerIndex] == -1) {
      flowerMood = -1;    // Assigns CANCELLED if either journey was cancelled
    } else {
      flowerMood = dailyMood[flowerIndex];  // Otherwise uses the recorded daily mood
    }

    // CREATES THE BLOSSOM USING THE RECORDED TRAIN DATA
    //Creates a new flower object and adds it to the flowers ArrayList
    flowers.add(new Flower(
      fx, fy, flowerMood, // Creates a blossom with its position, mood and size
      random(10, 14), x, y
      ));

    flowerIndex++;    // Moves to the next day's train data for the next blossom
  }    // Closes the for loop
}    // Closes the addBranchFlowers() method

void drawGround() {
  noStroke();

  // DISTANT MISTY HILL
  fill(172, 198, 172);       // Sets the colour of the furthest hill
  beginShape();                // Starts drawing the hill shape
  vertex(0, height);         // Sets the bottom-left corner
  vertex(0, 582);            //  Sets the left edge of the hill
  bezierVertex(220, 548, 460, 605, width, 565); // Creates the curved top edge of the hill
  vertex(width, height);       // Sets the bottom-right cornerb
  endShape(CLOSE);           // Closes and fills the hill shape

  // MIDDLE ROLLING HILL
  fill(152, 184, 144);         // Sets the colour of the middle hill
  beginShape();              // Starts drawing the middle hill
  vertex(0, height);           // Sets the bottom-left corner
  vertex(0, 598);            // Sets the left edge of the hill
  bezierVertex(310, 620, 580, 558, width, 588);   // Creates the curved top edge
  vertex(width, height);          // Sets the bottom-right corner
  endShape(CLOSE);            // Closes and fills the hill shape

  // FOREGROUND HILL
  fill(130, 164, 122);        // Sets the colour of the closest hill
  beginShape();              // Starts drawing the foreground hill
  vertex(0, height);         // Sets the bottom-left corner
  vertex(0, 614);             // Sets the left edge of the hill
  bezierVertex(260, 592, 640, 632, width, 604);    // Creates the curved top edge
  vertex(width, height);        // Sets the bottom-right corner
  endShape(CLOSE);             // Closes and fills the foreground hill
}

void drawInstructions() {
  fill(70);
  textAlign(LEFT);    // Aligns text from the left
  textSize(14);       // Font size

  text("Click a blossom to explore its mood", 25, 35);
  text("K = Show/hide mood key", 25, 55);
  text("R = Reset the tree", 25, 75);
}

void keyPressed() {
  // K KEY SHOWS OR HIDES THE BLOSSOM MOOD KEY
  if (key == 'k' || key == 'K') {
    showKey = !showKey;
  }

  // R KEY RESETS THE TREE
  if (key == 'r' || key == 'R') {
    resetTree();
  }
}   // Ends keyPressed()

// RESETS THE TREE AND ITS ANIMATIONS
void resetTree() {
  // RESETS EVERY BLOSSOM
  for (Flower f : flowers) {
    f.activated = false;        // Allows the blossom to be activated again
    f.disappeared = false;     // Makes the blossom visible again
    f.petalsLanded = 0;        // Resets the number of petals that have landed

    f.sizeNow = f.size;        // Restores the blossom's original size
    f.targetSize = f.size;     // Resets its target size

    f.openAmount = 1;       // Restores the blossom to its fully open state
    f.targetOpen = 1;       // Sets the target opening to fully open

    f.colourAmount = 1;       // Restores the blossom's original colour strength
    f.targetColour = 1;        // Sets the target colour strength
  }

  // REMOVES FALLEN PETALS AND RESETS THE BIRDS
  petals.clear();
  for (Bird b : birds) {
    b.reset();
  }

  // STOPS ALL ANIMATION TIMERS
  rainTimer = 0;
  sunTimer = 0;
  birdTimer = 0;

  rainAmount = 0;
  sunAmount = 0;

  // STOPS ANY SOUND THAT IS STILL PLAYING
  if (rainSound.isPlaying()) rainSound.stop();
  if (birdSound.isPlaying()) birdSound.stop();
}

// DISPLAYS THE BLOSSOM MOOD KEY
void drawKey() {
  noStroke();
  fill(255, 247, 235, 235);
  rect(540, 350, 340, 250, 15);   // Draws the rounded rectangle behind the key

  fill(86, 57, 49);       // Sets the heading colour to dark brown
  textAlign(CENTER);      // Centres the heading
  textSize(20);
  text("BLOSSOM MOOD KEY", 710, 385);

  textAlign(LEFT);   // Aligns the mood descriptions to the left
  textSize(14);

  fill(100);
  text("DOWN - Blossom breaks and rain starts", 590, 500);
  fill(150);
  text("NEUTRAL - Blossom fades", 590, 465);
  fill(220, 120, 150);
  text("HAPPY - Blossom grows, sunshine, and birds fly", 590, 430);
  fill(100);
  text("CANCELLED - Blossom closes", 590, 535);

  textSize(12);
  fill(86, 57, 49);
  text("1 = Down | 2 = Neutral | 3 = Happy | -1 = Cancelled", 590, 570);
}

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

void mousePressed() {
  if (rainSound.isPlaying()) rainSound.stop(); // Stops the rain sound whenever the mouse is clicked
  if (birdSound.isPlaying()) birdSound.stop();  // Stops the bird sound whenever the mouse is clicked

  // CHECKS EACH BLOSSOM TO FIND THE ONE THAT WAS CLICKED
  for (Flower f : flowers) {
    if (f.isClicked(mouseX, mouseY)) {  // Checks whether the mouse was clicked close enough to that particular blossom
      f.activate();  // Activates the blossom's animation according to its recorded mood
      break;    // Stops checking other blossoms after finding the first clicked blossom
    }   // Closes the if statement
  }   // Closes the for loop
}   // Closes void mousePressed()

