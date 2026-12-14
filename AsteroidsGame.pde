//your variable declarations here
Spaceship myShip;
Star[] stars;
ArrayList<Asteroid> asteroids;
public void setup() 
{
  //your code here
  size(600, 600);

  // Create spaceship
  myShip = new Spaceship();

  // Create stars
  stars = new Star[100];

  for (int i = 0; i < stars.length; i++)
  {
    stars[i] = new Star();
  }

  // Create ArrayList of asteroids
  asteroids = new ArrayList<Asteroid>();

  // Add 5 asteroids
  for (int i = 0; i < 5; i++)
  {
    asteroids.add(new Asteroid());
  }
}
public void draw() 
{
  //your code here
  background(0);

  // Display stars
  for (int i = 0; i < stars.length; i++)
  {
    stars[i].show();
  }

  // Move and display spaceship
  myShip.move();
  myShip.show();

  // Move, display, and check asteroids
  for (int i = asteroids.size() - 1; i >= 0; i--)
  {
    Asteroid a = asteroids.get(i);

    // Check collision with spaceship
    float distance = dist(
      (float)myShip.myCenterX,
      (float)myShip.myCenterY,
      (float)a.getMyCenterX(),
      (float)a.getMyCenterY()
    );

    if (distance < 20)
    {
      // Remove asteroid if hit
      asteroids.remove(i);
    }
    else
    {
      // Move and display asteroid
      a.move();
      a.show();
    }
  }
}

// Keyboard controls
public void keyPressed()
{
  if (keyCode == LEFT)
  {
    myShip.turn(-5);
  }

  if (keyCode == RIGHT)
  {
    myShip.turn(5);
  }

  if (keyCode == UP)
  {
    myShip.accelerate(0.2);
  }

  if (key == ' ')
  {
    myShip.hyperspace();
  }
}

