class Border {

  float dotWidth = 80;
  float spacing = 20;
  color colWhite = #F0F0F0;
  color col1 = #1E1E1E;
  float hgt;
  float wdt;

  Border () {
    hgt = height/2-dotWidth/2-spacing;
    wdt = width/16;
  }

  void display () {
    noStroke();
    fill(col1);
    rect(0, 0, width, hgt);
    rect(0, height/2+dotWidth/2+spacing, width, hgt);
  }
}
