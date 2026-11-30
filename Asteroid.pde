class Asteroid extends Floater {
  
  private double rotation;
  public Asteroid() {
    corners = 6;
    xCorners = new int[corners];
    yCorners = new int[corners];

    xCorners[0] = -11;
    yCorners[0] = -8;
    xCorners[1] = 7;
    yCorners[1] = -8;
    xCorners[2] = 13;
    yCorners[2] = 0;
    xCorners[3] = 6;
    yCorners[3] = 10;
    xCorners[4] = -11;
    yCorners[4] = 8;
    xCorners[5] = -20;
    yCorners[5] = 0;


    myColor = color(255);
    myCenterX = random(width);
    myCenterY = random(height);
    myXspeed = random(-2, 2);
    myYspeed = random(-2, 2);
    myPointDirection = random(360);
    rotation = random(-3, 3);
  }

  public void move() {
    super.move();
    turn(rotation);
  }

  public double getMyCenterX() {
    return myCenterX;
  }

  public double getMyCenterY() {
    return myCenterY;
  }
}
