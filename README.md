# Kai's Game

A Kirby-inspired 3D game built with Godot 4!

## Getting Started

1. Download **Godot 4.3+** from https://godotengine.org/download (standard version, NOT .NET)
2. Open Godot and click **Import** in the Project Manager
3. Navigate to this folder (`C:\Users\kthie\Desktop\Kai's Game`) and select `project.godot`
4. Click **Import & Edit**
5. Press **F5** to play!

## Controls

| Key | Action |
|-----|--------|
| W / Up Arrow | Move forward |
| S / Down Arrow | Move backward |
| A / Left Arrow | Move left |
| D / Right Arrow | Move right |
| Space | Jump |

## Project Structure

```
Kai's Game/
  project.godot          # Project settings
  main.tscn              # Main scene (ground + sky + lighting)
  icon.svg               # Project icon
  player/
    player.tscn           # Player character scene
    player.gd             # Movement script
```

## What Kai Can Do (No Code Required!)

- **Change colors** - Click any mesh in the editor, find the Material, change the color
- **Build the world** - Add new 3D shapes (boxes, spheres, cylinders) as obstacles
- **Design levels** - Sketch ideas on paper, then build them in the editor
- **Pick sounds** - Find fun sound effects at https://freesound.org

## Next Steps

1. Add collectibles (stars/coins that disappear when touched)
2. Add platforms to jump on
3. Add a simple enemy that moves back and forth
4. Import a real character model (free ones at https://kenney.nl)
5. Add sound effects for jumps and collecting
6. Design a full level together!

## Tips

- Save often! (Ctrl+S)
- Use Ctrl+Z to undo mistakes
- Press F5 to test your game anytime
- The 3D editor lets you click and drag objects around
