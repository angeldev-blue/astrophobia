# Spacephobia - Project Summary

## Overview

Spacephobia is a Phasmophobia-inspired horror investigation game set in space, built with Godot 4. This project provides a complete foundation for a cooperative multiplayer ghost hunting experience.

## What's Included

### Core Systems (Fully Implemented)
1. **Game Manager** - Game state management, evidence tracking, round control
2. **Network Manager** - Multiplayer networking with ENet (up to 4 players)
3. **Event Manager** - Event broadcasting and history tracking

### Player Features
- First-person character controller
- WASD movement + mouse look
- Flashlight toggle
- Interaction system
- Sanity tracking (HUD display)
- Multiplayer synchronization

### Ghost AI
- State machine architecture (IDLE, ROAMING, HUNTING, HAUNTING, INTERACTING)
- Three ghost types: Phantom, Wraith, Specter
- Aggression-based behavior
- Player proximity detection
- Event triggering system
- NavigationAgent3D integration (ready for navmesh)

### Equipment System
- Base equipment class with pickup/interact system
- **EMF Scanner**: Detects electromagnetic fields, reports levels 1-5
- **Thermal Imager**: Detects temperature anomalies (-10°C cold spots)
- **Motion Tracker**: Detects ghost movement with distance/bearing
- **Voice Recorder**: Records ghost voices (3+ = evidence)

### Scenes
- **Main Menu**: Host game, join game, settings, quit
- **Game Scene**: Space station environment with equipment spawns
- **Player Scene**: Complete character with camera, collision, interaction areas
- **Ghost Scene**: Ghost entity with navigation, vision, and AI
- **4 Equipment Scenes**: Individual equipment prefabs

### UI Elements
- Sanity indicator (0-100%)
- Evidence counter (0/6)
- Interaction prompt
- Main menu with IP/port configuration

### Environment
- Basic space station room (20x20m)
- Floor, ceiling, 4 walls
- Player spawn point
- Ghost spawn point
- Equipment spawn locations

## Project Structure

```
Spacephobia/
├── scripts/                          # GDScript files
│   ├── game_manager.gd              # Game state & round management
│   ├── network_manager.gd           # Multiplayer networking
│   ├── event_manager.gd             # Event system
│   ├── player_controller.gd         # Player movement & interaction
│   ├── ghost_ai.gd                  # Ghost AI & behavior states
│   ├── equipment.gd                 # Base equipment class
│   ├── emf_scanner.gd               # EMF Scanner logic
│   ├── thermal_imager.gd            # Thermal Imager logic
│   ├── motion_tracker.gd            # Motion Tracker logic
│   ├── voice_recorder.gd            # Voice Recorder logic
│   ├── main_menu.gd                 # Main menu logic
│   └── game.gd                      # Main game scene logic
│
├── scenes/                          # Scene files
│   ├── main_menu.tscn               # Main menu UI
│   ├── game.tscn                    # Main game (environment + spawns)
│   ├── player.tscn                  # Player character
│   ├── ghost.tscn                   # Ghost entity
│   ├── emf_scanner.tscn             # EMF Scanner equipment
│   ├── thermal_imager.tscn          # Thermal Imager equipment
│   ├── motion_tracker.tscn          # Motion Tracker equipment
│   └── voice_recorder.tscn          # Voice Recorder equipment
│
├── project.godot                    # Godot project settings
├── input_map.cfg                    # Input bindings
├── icon.svg                         # Project icon
├── .gdignore                        # Godot ignore patterns
├── .gitignore                       # Git ignore patterns
├── export_presets.cfg.template      # Export configuration template
│
├── README.md                        # Main documentation
├── QUICKSTART.md                    # Developer quick start guide
├── CONTRIBUTING.md                  # Contribution guidelines
├── ROADMAP.md                       # Development roadmap
└── LICENSE                          # MIT License
```

## Technical Details

### Godot Version
- Minimum: Godot 4.3
- Rendering: Forward+ with compatibility mode

### Networking
- Engine: ENetMultiplayerPeer
- Architecture: Server-authoritative
- Max Players: 4 (configurable)
- Default Port: 7000

### Controls
- WASD: Movement
- Mouse: Look around
- E: Interact
- F: Toggle flashlight
- Space: Jump
- Shift: Sprint
- Right Click: Use equipment
- ESC: Release mouse

### Evidence Types
1. EMF Level 5
2. Freezing Temperatures (-10°C)
3. Ghost Writing
4. Spirit Box
5. D.O.T.S Projector
6. Ultraviolet

### Ghost Types
- **Phantom**: Low aggression (0.3), slow (2.5 m/s)
- **Wraith**: High aggression (0.7), fast (4.0 m/s)
- **Specter**: Balanced (0.5), moderate (3.0 m/s)

## What Works

✅ **Fully Functional:**
- Main menu navigation
- Multiplayer hosting and joining
- Player movement and look
- Equipment pickup and interaction
- Ghost AI state machine
- Evidence collection (EMF Level 5, Freezing Temperatures, Spirit Box)
- Sanity tracking
- Basic environment
- HUD updates
- Event system

⚠️ **Partially Functional:**
- Ghost navigation (needs navmesh)
- Sanity drain (needs proper lighting system)
- Equipment detection (needs range tuning)
- Network synchronization (tested but needs optimization)

❌ **Not Yet Implemented:**
- Audio system
- Lighting effects
- Object interactions
- Hunt mechanics
- Hallucination effects
- Voice chat
- Multiple maps
- Full ghost behavior

## How to Run

1. **Install Godot 4.3 or higher**
   - Download from: https://godotengine.org/download

2. **Open the project**
   - Launch Godot
   - Click "Import"
   - Select `project.godot`

3. **Run the game**
   - Press F5 or click "Play Project"
   - Click "Host Game" to start
   - Or enter IP and click "Join Game"

4. **Test multiplayer**
   - Run multiple Godot instances
   - Host on first instance
   - Join with other instances using "127.0.0.1"

## Next Steps for Development

### Immediate Priorities
1. Add NavigationMesh3D to game scene for ghost pathfinding
2. Implement proper lighting system with darkness mechanics
3. Add audio files and spatial audio system
4. Implement hunt mechanics and player death
5. Add object interaction system

### Short-term Goals
1. Complete evidence system (all 6 types)
2. Implement full ghost behavior states
3. Add sanity effects (hallucinations)
4. Create multiple ghost types with unique behaviors
5. Add station systems (power, oxygen)

### Long-term Vision
1. Multiple space station maps
2. Voice chat integration
3. Procedural generation
4. Character customization
5. Achievements and progression

## Key Features

### Game Mechanics
- Cooperative 4-player gameplay
- Evidence-based ghost identification
- Sanity management
- Hunt phases with escalating danger
- Equipment-based investigation

### Technical Features
- Server-authoritative networking
- RPC-based multiplayer synchronization
- State machine AI
- Area-based detection systems
- Singleton autoload pattern

### Horror Elements (To Implement)
- Dynamic lighting
- Spatial audio
- Jump scares
- Psychological horror
- Environmental storytelling

## Architecture Patterns Used

### Singleton Pattern
- GameManager, NetworkManager, EventManager are autoloads
- Accessible from anywhere: `GameManager.sanity`

### State Machine
- Ghost AI uses enum-based states
- Clean state transitions and behavior separation

### Component-Based
- Equipment system extends base class
- Each equipment type implements `perform_action()`

### Observer Pattern
- Signal-based event system
- Decoupled communication between systems

## Performance Considerations

- Network traffic optimized with RPC calls
- Area-based detection instead of raycasts
- State machine reduces AI computation
- Singleton access avoids scene tree traversal

## Known Limitations

- No actual audio files included
- Basic geometry (no 3D models)
- Single room environment
- No voice chat
- Limited equipment variety
- Basic ghost AI

## License

MIT License - See LICENSE file for details

## Credits

Created with Godot Engine 4.3+
Inspired by Kinetic Games' Phasmophobia

---

This is a solid foundation for a complete horror investigation game. The core systems are in place and ready for expansion. Start with the items in ROADMAP.md to continue development!
