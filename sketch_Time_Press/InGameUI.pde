class InGameUI {

  float hgt;
  float xPos = width/2;
  float yPos = height/2;
  float wdt = 200;
  float fontSize = 16;
  String BtnText;

  InGameUI() {
    hgt = 80;
  }

  void display () {
    fill (colWhite);
    rectMode(CENTER);
    rect (xPos, yPos, wdt, 80);
    textFont(HelveticaBold);
    textAlign(CENTER);
    fill (col1);
    textSize(fontSize);
    text("PRESS SPACE TO START", xPos, yPos+7);
    rectMode(CORNER);
  }

  void moveIn () {
    yPos = height/2;
  }

  void moveOut () {
    yPos = height + 200;
  }
}
