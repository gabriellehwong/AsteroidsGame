//your variable declarations here
Spaceship myShip;
Star[] stars;
ArrayList<Asteroid> asteroids;
ArrayList<Bullet> bullets;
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

  // Create empty bullet list
  bullets = new ArrayList<Bullet>();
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

  // Check spaceship collisions with asteroids
  for (int i = asteroids.size() - 1; i >= 0; i--)
  {
    Asteroid a = asteroids.get(i);

    float distance = dist(
      (float)myShip.myCenterX,
      (float)myShip.myCenterY,
      (float)a.getMyCenterX(),
      (float)a.getMyCenterY()
    );

    if (distance < 20)
    {
      asteroids.remove(i);
    }
  }

  // Move bullets and check bullet collisions
  for (int i = bullets.size() - 1; i >= 0; i--)
  {
    Bullet b = bullets.get(i);

    b.move();

    boolean hit = false;

    // Check each asteroid
    for (int j = asteroids.size() - 1; j >= 0; j--)
    {
      Asteroid a = asteroids.get(j);

      float distance = dist(
        (float)b.myCenterX,
        (float)b.myCenterY,
        (float)a.getMyCenterX(),
        (float)a.getMyCenterY()
      );

      if (distance < 18)
      {
        // Remove asteroid and bullet
        asteroids.remove(j);
        bullets.remove(i);

        hit = true;

        // Stop checking this bullet
        break;
      }
    }

    // Display bullet if it did not hit anything
    if (!hit)
    {
      b.show();
    }
  }

  // Move and display remaining asteroids
  for (int i = 0; i < asteroids.size(); i++)
  {
    asteroids.get(i).move();
    asteroids.get(i).show();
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

  // Shoot bullets
  if (key == 'z' || key == 'Z')
  {
    bullets.add(new Bullet(myShip));
  }
}

