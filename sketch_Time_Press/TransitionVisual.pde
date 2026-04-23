class TransitionVisual {

  float dotWidth = 80;
  float spacing = 20;
  float yPosB;
  float yPosT;
  float yPosSpeed;
  boolean TransVisualEnd = false;
  color col1 = #1E1E1E;
  color machCol = col1;
  color recCol = col1;

  TransitionVisual () {
    yPosT = 0-height;
    yPosB = height;
    yPosSpeed = 0;
  }
  void display () {
    noStroke();
    fill(col1);
    //rect Top
    rect(0, yPosT, width, height);
    //rect Bottom
    rect(0, yPosB, width, height);
    yPosT += yPosSpeed;
    yPosB -= yPosSpeed;
  }

  boolean moveClose () {
    if (yPosB <= height/3) {
      yPosSpeed = 3;
    } else if (yPosB <= height/4*3) {
      yPosSpeed = 5;
    } else {
      yPosSpeed = 10;
    }
    if (yPosB <= 150) {
      TransVisualEnd = true;
    }
    return TransVisualEnd;
  }
}
