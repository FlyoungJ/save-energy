# Save Energy

My first independent 2D game with Godot and GDScript.

## Aim
Control the robot to shut down electrical device in the room, before power run off.

## Now

Use WASD or the arrow keys to move the robot in four directions.

The robot starts at the left of the hallway. Each room has two possible spots for the appliance. The game picks one of the eight spots at random each time you start.

Touch the red square to turn off the appliance. It turns white and stays off until you restart.

You start at 100% power and spend one percentage point every 60 pixels you move. Shutting down an appliance restores 20 percentage points once, up to 100%.

You can still move at 0% in this version.
