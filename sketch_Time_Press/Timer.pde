class Timer {

  float hgt;
  float xPos;
  float yPos;
  float wdt = 200;
  float timerSize;
  float minusTimer = 1;
  String timerText;
  //Timer
  int timerStart = 0;
  int downTimer = 300;
  boolean timer0 = false;


  Timer () {
    hgt = 80;
    xPos = width/2;
    timerSize = height/2-dotWidth*2-20;
    yPos = height/2-dotWidth*2-10;
  }

  void display (int t) {
    fill (colWhite);
    textFont(HelveticaBold);
    textAlign(CENTER);
    fill (colWhite);
    textSize(timerSize);
    text((downTimer) + "." + (t), xPos, yPos+7);
  }

  boolean StartTimer () {
    if (timerStart < millis()) {
      if (downTimer > 0) {
        downTimer -= minusTimer;
      } else {
        timer0 = true;
        downTimer = 0;
      }
    }
    timerStart = millis();
    //println(timerStart);
    return timer0;
  }

  void StopTimer () {
    minusTimer = 0;
  }
}
