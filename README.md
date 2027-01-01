# Save Energy

My first independent 2D game with Godot and GDScript.

## Aim
Find and turn off all three appliances before the robot runs out of power.

## Now

Click Start to begin a new game.

Use WASD or the arrow keys to move the robot in four directions.

The robot starts at the left end of a dark hallway. You can only see inside a circle of light that moves with the robot.

Each room has two possible appliance locations. Every game starts with three red squares at three different spots chosen at random from the eight locations.

Touch a red square to turn it off. It turns white and stays off until you restart.

You start at 100% power and spend one percentage point every 30 pixels you move. Shutting down an appliance restores 15 percentage points once, up to 100%.

Turn off all three appliances to win. Your final score is the battery percentage left after the last recharge. If your battery runs out while any appliance is still on, you lose.
