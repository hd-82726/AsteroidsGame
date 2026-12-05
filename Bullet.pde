class Bullet extends Floater {

  public Bullet(Spaceship theShip) {
    myCenterX = theShip.getX();
    myCenterY = theShip.getY();

    myXspeed = theShip.getXspeed();
    myYspeed = theShip.getYspeed();

    myPointDirection = theShip.getPointDirection();

    myColor = color(255);

    accelerate(6.0);
  }

  public void show() {
    fill(255);
    noStroke();
    ellipse((float)myCenterX, (float)myCenterY, 6, 6);
  }
}
