class GameButtons {

  float btnRadius = 30;
  float spacing = 20;
  float xPos;
  float yPos;
  float xPosStart;
  float yPosStart;
  float buttonSpeedX = 1;
  float buttonSpeedY = buttonSpeedX*random(5);
  float buttonSpeedTitelX = 0.85;
  float buttonSpeedTitelY = 1;
  float hgt = height/2-dotWidth/2-spacing;
  float wdt;
  color colWhite = #F0F0F0;
  color col1 = #1E1E1E;
  color btnColor = col1;
  color colFont = colWhite;
  float fontSize = 50;
  String[] keys = {"×"};
  int index = int(random(keys.length));
  boolean pressed = false;
  boolean inButton = false;

  GameButtons (float x) {
    xPos = x;
    yPos = height/3*2;
    xPosStart = x;
    yPosStart = height/3*3;
  }

  float display () {
    //StepsUi
    noStroke();
    //Button
    fill(btnColor);
    ellipseMode(RADIUS);
    circle(xPos, yPos, btnRadius);
    //Font
    fill (colFont);
    textFont(HelveticaLight);
    textSize(fontSize);
    textAlign(CENTER);
    text(keys[index], xPos, yPos+12);
    //println("y", yPos);
    return xPos;
  }

  void moveButton () {
    //println("X-Start", xPosStart);
    //println("X-Button", xPos);
    if (yPos+btnRadius*2 > height || yPos < height/2+btnRadius*4) {
      buttonSpeedY = buttonSpeedY*-1;
    }
    if (xPos > xPosStart+GameWidth/2/numberOfParts-btnRadius*1.5 || xPos < xPosStart-GameWidth/2/numberOfParts+btnRadius*1.5) {
      buttonSpeedX = buttonSpeedX*-1;
    }
    yPos += buttonSpeedY;
    xPos += buttonSpeedX;
  }
  
  float moveButtonStart () {
    //println("X-Start", xPosStart);
    //println("X-Button", xPos);
    if (yPos+btnRadius > height || yPos-btnRadius < 0) {
      buttonSpeedTitelY = buttonSpeedTitelY*-1;
    }
    if (xPos+btnRadius > width || xPos-btnRadius < 0) {
      buttonSpeedTitelX = buttonSpeedTitelX*-1;
    }
    yPos += buttonSpeedTitelY;
    xPos += buttonSpeedTitelX;
    return xPos;
  }

  void initializeSpeed (float btnSp) {
    buttonSpeedX = random(btnSp);
  }

  boolean buttonPress () {
    if (dist(xPos, yPos, mouseX, mouseY) < btnRadius) {
      inButton = true;
    } else {
      inButton = false;
    }

    if (inButton == true) {
      btnColor = colWhite;
      if (mousePressed) {
        pressed = true;
      }
      if (pressed == true) {
        btnColor = col1;
        colFont = col1;
      }
    } else {
      btnColor = col1;
    }
    return pressed;
  }
}
