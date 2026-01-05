# Spacephobia Developer Quick Start

## Prerequisites

- Godot Engine 4.3 or higher
- Basic knowledge of GDScript
- Understanding of multiplayer networking concepts (recommended)

## Setup

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd astrophobia
   ```

2. **Open in Godot**
   - Launch Godot 4.3+
   - Click "Import" and select `project.godot`
   - The project will open with the main menu scene

3. **Run the project**
   - Press F5 or click the "Play Project" button
   - The main menu will appear

## Basic Development Workflow

### Testing Multiplayer

1. **Host a game**
   - Click "Host Game" in the main menu
   - Game will start with you as the host

2. **Join a game**
   - For local testing, you can run multiple Godot instances
   - In second instance, enter the host's IP (localhost for testing)
   - Click "Join Game"

### Adding New Equipment

```gdscript
# Create new script: scripts/new_equipment.gd
extends "res://scripts/equipment.gd"

func _ready():
    super._ready()
    equipment_name = "New Equipment Name"

func perform_action():
    # Your equipment logic here
    pass
```

### Adding New Ghost Type

```gdscript
# In ghost_ai.gd, add to setup_ghost_type():
ghost_type = "NewGhostType"
aggression = 0.5
max_speed = 3.0
```

## Project Structure Overview

```
scripts/
├── game_manager.gd         # Game state, round management
├── network_manager.gd      # Multiplayer networking
├── event_manager.gd        # Event system
├── player_controller.gd    # Player movement, interaction
├── ghost_ai.gd             # Ghost AI, behavior states
├── equipment.gd            # Base equipment class
├── emf_scanner.gd          # EMF Scanner implementation
├── thermal_imager.gd       # Thermal Imager implementation
├── motion_tracker.gd       # Motion Tracker implementation
├── voice_recorder.gd       # Voice Recorder implementation
├── main_menu.gd            # Main menu logic
└── game.gd                 # Main game scene logic

scenes/
├── main_menu.tscn          # Main menu
├── game.tscn               # Main game (environment, spawns)
├── player.tscn             # Player character
├── ghost.tscn              # Ghost entity
├── emf_scanner.tscn        # EMF Scanner equipment
├── thermal_imager.tscn      # Thermal Imager equipment
├── motion_tracker.tscn     # Motion Tracker equipment
└── voice_recorder.tscn     # Voice Recorder equipment
```

## Key Systems

### GameManager (Autoload)
- Manages game states (MENU, LOBBY, INVESTIGATING, GAME_OVER)
- Tracks evidence collected
- Controls round timing
- Singleton accessible from anywhere

### NetworkManager (Autoload)
- Handles multiplayer connections
- Server/client management
- Peer connection tracking
- Singleton accessible from anywhere

### EventManager (Autoload)
- Broadcasts game events
- Tracks event history
- Ghost event triggers
- Singleton accessible from anywhere

### Equipment System
- Base class in `equipment.gd`
- Equipment interactions via `perform_action()`
- Evidence collection triggers `GameManager.add_evidence()`

### Ghost AI
- State machine: IDLE, HUNTING, HAUNTING, ROAMING, INTERACTING
- Navigation via NavigationAgent3D
- Player detection via Area3D
- Activity levels based on proximity

## Common Tasks

### Debugging
- Use `print()` statements for console output
- Check Godot's Output panel
- Use `is_multiplayer_authority()` to verify ownership

### Testing Multiplayer
- Use `multiplayer.is_server()` to check if running as server
- Test with multiple Godot instances
- Verify RPC calls work correctly

### Adding New Scene
1. Create .tscn file in Godot editor
2. Create corresponding .gd script
3. Add to autoload if needed
4. Update project structure

## Performance Tips

- Limit number of active lights
- Use baked lighting when possible
- Optimize mesh collision
- Limit number of active NPCs

## Next Steps

1. Explore the existing code
2. Test the basic functionality
3. Modify equipment behavior
4. Experiment with ghost AI
5. Add new features

## Resources

- [Godot 4 Documentation](https://docs.godotengine.org/en/stable/)
- [GDScript Reference](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_basics.html)
- [Multiplayer Tutorial](https://docs.godotengine.org/en/stable/tutorials/networking/high_level_multiplayer.html)

Happy developing! 🚀
