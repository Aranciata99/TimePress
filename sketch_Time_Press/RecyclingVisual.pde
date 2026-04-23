class RecycleVisual {

  float dotWidth = 80;
  float spacing = 20;
  float yPosB;
  float yPosT;
  float yPosSpeedB;
  float yPosSpeedT;
  boolean endReyVisEnd = false;
  boolean endReyVisStart = false;
  color col1 = #1E1E1E;
  color machCol = col1;
  color recCol = col1;

  RecycleVisual () {
    yPosB = height/2+dotWidth/2+spacing;
    yPosT = dotWidth*2;
    yPosSpeedB = 0;
    yPosSpeedT = yPosSpeedB;
  }

  void display () {
    noStroke();
    fill(recCol);
    //rect Bottom
    rect(0, yPosB, width, height);
    //rect Top
    rect(0, yPosT, width, height/2-dotWidth/2-spacing/2);
    yPosT -= yPosSpeedT;
    yPosB += yPosSpeedB;
    println("RESTART");
  }

  boolean moveOpen () {
    if (yPosT > 0) {
      yPosSpeedT = 5;
    } else {
      yPosSpeedT = 0;
    }
    if (yPosT <= 0) {
      if (yPosB < height-10) {
        yPosSpeedB = 10;
      } else {
        endReyVisStart = true;
        yPosSpeedB = 0;
      }
    }
    return endReyVisStart;
  }

  boolean moveClose () {
    if (yPosB > height/2+dotWidth/2+spacing) {
      yPosSpeedB = -15;
    } else {
      yPosSpeedB = 0;
    }
    if (yPosB <= height/2+dotWidth/2+spacing) {
      if (yPosT <= dotWidth*2) {
        yPosSpeedT = -20;
      } else {
        yPosSpeedT = 0;
        endReyVisEnd = true;
      }
    }
    return endReyVisEnd;
  }
}
