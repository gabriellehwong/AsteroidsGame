class Star //note that this class does NOT extend Floater
{
  //your code here
  private double x;
  private double y;
  private int starSize;

  public Star()
  {
    x = Math.random() * width;
    y = Math.random() * height;
    starSize = (int)(Math.random() * 3) + 1;
  }

  public void show()
  {
    fill(255);
    noStroke();
    ellipse((float)x, (float)y, starSize, starSize);
  }
}
