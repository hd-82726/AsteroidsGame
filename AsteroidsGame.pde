Spaceship bob;
ArrayList<Asteroid> asteroids = new ArrayList<Asteroid>();
ArrayList<Bullet> bullets = new ArrayList<Bullet>();
Star[] stars = new Star[100];

public void setup() {
  size(500, 500);

  for (int i = 0; i < 5; i++) {
    asteroids.add(new Asteroid());
  }

  bob = new Spaceship();

  for (int i = 0; i < stars.length; i++) {
    stars[i] = new Star();
  }
}

public void draw() {
  background(0, 0, 0);

  for (int i = 0; i < stars.length; i++) {
    stars[i].show();
  }

  bob.move();
  bob.show();

  for (int i = asteroids.size() - 1; i >= 0; i--) {
    Asteroid rock = asteroids.get(i);

    float distance = dist(
      (float)rock.getMyCenterX(),
      (float)rock.getMyCenterY(),
      (float)bob.myCenterX,
      (float)bob.myCenterY
    );

    if (distance < 20) {
      asteroids.remove(i);
    }
    else {
      rock.move();
      rock.show();
    }
  }
  for (int i = bullets.size() - 1; i >= 0; i--) {

    Bullet b = bullets.get(i);

    b.move();
    b.show();

    for (int j = asteroids.size() - 1; j >= 0; j--) {

      Asteroid rock = asteroids.get(j);

      float distance = dist(
        (float)b.myCenterX,
        (float)b.myCenterY,
        (float)rock.getMyCenterX(),
        (float)rock.getMyCenterY()
      );

      if (distance < 20) {
        asteroids.remove(j);
        bullets.remove(i);
        break;
      }
    }
  }
}

public void keyPressed() {
  if (keyCode == LEFT) {
    bob.turn(-10);
  }

  if (keyCode == RIGHT) {
    bob.turn(10);
  }

  if (keyCode == UP) {
    bob.accelerate(0.5);
  }

  if (keyCode == DOWN) {
    bob.accelerate(-0.5);
  }

  if (key == ' ') {
    bob.setXspeed(0);
    bob.setYspeed(0);
    bob.setX((int)(Math.random() * width));
    bob.setY((int)(Math.random() * height));
    bob.setPointDirection((int)(Math.random() * 360));
  }

  if (key == 's') {
    bob.setXspeed(0);
    bob.setYspeed(0);
  }

  if (key == 'b') {
    bullets.add(new Bullet(bob));
  }
}
