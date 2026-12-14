class Spaceship extends Floater  
{   
    //your code here
    public Spaceship()
    {
        // Number of corners
        corners = 4;
    
        // Shape of spaceship (pointing right)
        xCorners = new int[] {20, -10, -5, -10};
        yCorners = new int[] {0, -12, 0, 12};
    
        // Color
        myColor = color(255);
    
        // Starting position
        myCenterX = width / 2;
        myCenterY = height / 2;
    
        // Starting speed
        myXspeed = 0;
        myYspeed = 0;
    
        // Starting direction (right)
        myPointDirection = 0;
    }
    
    // Hyperspace feature
    public void hyperspace()
    {
        myCenterX = Math.random() * width;
        myCenterY = Math.random() * height;
    
        myXspeed = 0;
        myYspeed = 0;
    
        myPointDirection = Math.random() * 360;
    }
    
    public double getMyCenterX()
    {
        return myCenterX;
    }
    public double getMyCenterY()
    {
        return myCenterY;
    }
    public double getMyXspeed()
    {
        return myXspeed;
    }
    public double getMyYspeed()
    {
        return myYspeed;
    }
    public double getMyPointDirection()
    {
        return myPointDirection;
    }
}
