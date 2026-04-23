class Dot {

  float dotWidth = 80;
  float spacing = 20;
  float xPos;
  float yPos;
  float speedGameX;
  color colWhite = #F0F0F0;
  color col1 = #1E1E1E;

  Dot () {

    dotColor = col1;
    yPos = height/2;
    xPos = dotWidth/2+spacing/2;
  }

  float display (color c) {
    noStroke();
    fill(c);
    ellipseMode(CENTER);
    ellipse(xPos, yPos, dotWidth, dotWidth);
    return xPos;
  }

  void moveStartCycle (float speed) {
    speedGameX = speed;
    xPos += speedGameX;
  }

  void endGameCycle () {
    xPos = dotWidth;
  }

  void moveStartScreen (float x) {
    xPos = x+100;
  }
}
