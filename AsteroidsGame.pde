//your variable declarations here
Spaceship myShip;
Star[] stars;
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

