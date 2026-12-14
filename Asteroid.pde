class Asteroid extends Floater
{
  private double turnSpeed;

  public Asteroid()
  {
    // Number of corners
    corners = 8;

    // Asteroid shape
    xCorners = new int[] {20, 10, -5, -18, -20, -10, 5, 18};
    yCorners = new int[] {0, 15, 20, 12, -5, -18, -15, -8};

    // Color
    myColor = color(150);

    // Random starting position
    myCenterX = Math.random() * width;
    myCenterY = Math.random() * height;

    // Random movement speed
    myXspeed = Math.random() * 4 - 2;
    myYspeed = Math.random() * 4 - 2;

    // Random starting direction
    myPointDirection = Math.random() * 360;

    // Random turning speed (positive or negative)
    turnSpeed = Math.random() * 6 - 3;
  }

  // Move and rotate asteroid
  public void move()
  {
    super.move();
    turn(turnSpeed);
  }

  // Accessor for center X
  public double getMyCenterX()
  {
    return myCenterX;
  }

  // Accessor for center Y
  public double getMyCenterY()
  {
    return myCenterY;
  }
}
