class Bullet extends Floater
{
  public Bullet(Spaceship theShip)
  {
    // Bullet starts at the spaceship's position
    myCenterX = theShip.getMyCenterX();
    myCenterY = theShip.getMyCenterY();

    // Copy spaceship speed
    myXspeed = theShip.getMyXspeed();
    myYspeed = theShip.getMyYspeed();

    // Copy spaceship direction
    myPointDirection = theShip.getMyPointDirection();

    // Bullet color
    myColor = color(255);

    // Give bullet an initial push
    accelerate(6.0);
  }

  // Draw circular bullet
  public void show()
  {
    fill(myColor);
    stroke(myColor);

    ellipse(
      (float)myCenterX,
      (float)myCenterY,
      6,
      6
    );
  }
}
