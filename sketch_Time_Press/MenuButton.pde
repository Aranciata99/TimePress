class MenuButton {

  float hgt;
  float xPos;
  float yPos;
  float wdt;
  float fontSize = 20;
  String BtnText;
  color btnColor = col1;
  boolean inButton = false;
  boolean pressed = false;
  PFont Text;

  MenuButton() {
    hgt = 30;
  }

  void display (float x, float y, float w, String t) {
    xPos = x;
    yPos = y;
    wdt = w;
    Text = HelveticaBold;
    //Button
    if (mouseX > xPos-wdt/2 && mouseX < xPos+wdt/2 && mouseY > yPos-hgt/2 && mouseY < yPos+hgt/2) {
      inButton = true;
    } else {
      inButton = false;
    }
    if (inButton == true) {
      Text = HelveticaItalic;
      if (mousePressed) {
        pressed = true;
      }
    } else {
    }
    //Draw
    fill (btnColor);
    noStroke();
    rectMode(CENTER);
    rect(xPos, yPos, wdt, hgt);
    textFont(Text);
    textAlign(CENTER);
    fill (colWhite);
    text(t, xPos, yPos+7);
    rectMode(CORNER);
  }

  boolean pressed () {
    return pressed;
  }
}
