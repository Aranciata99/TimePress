class MachPart {

  float dotWidth = 80;
  float stpDotWidth = 10;
  float stpUiWidth = 60;
  float spacing = 20;
  float xMPos;
  float xSPos;
  float yPosMachPartTop = 0;
  float yPosMachPartBottom = height/2+dotWidth/2;
  float yPosStepDot;
  float hgt = height/2-dotWidth/2-spacing;
  float wdt;
  float pressSpeed = 10;
  boolean pressed = false;
  color colWhite = #F0F0F0;
  color col1 = #1E1E1E;
  color machCol = col1;

  MachPart (float xM, float xS, float w) {
    xMPos = xM;
    xSPos = xS;
    yPosStepDot = height/2;
    wdt = w;
  }

  float display () {
    noStroke();
    fill(machCol);
    //MachPart
    rect(xMPos, yPosMachPartTop, wdt, hgt);
    //StepsDots
    ellipseMode(CENTER);
    fill(machCol);
    ellipse(xSPos, yPosStepDot, stpDotWidth, stpDotWidth);
    //Bottom Grid
    noFill();
    stroke(colWhite);
    strokeWeight(2);
    //MachPartBottom
    rect(xMPos, yPosMachPartBottom+18, wdt, hgt+100);
    return xSPos;
  }

  boolean Press () {
    if (yPosMachPartTop > dotWidth+spacing+50) {
      pressSpeed = -5;
    }
    if (yPosMachPartTop < 0) {
      pressed = true;
      pressSpeed = 0;
    }
    yPosMachPartTop += pressSpeed;
    return pressed;
  }
}
