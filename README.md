# Spacephobia

A Phasmophobia-inspired horror investigation game set in an abandoned space station. Work together with up to 4 players to identify alien entities using sci-fi equipment while managing your sanity and surviving increasing paranormal activity.

## Features

### Core Systems
- **Multiplayer Coop**: Up to 4 players investigating together
- **Ghost AI**: Different entity types with unique behaviors
- **Equipment System**: EMF Scanner, Thermal Imager, Motion Tracker, Voice Recorder
- **Evidence System**: Collect evidence to identify the ghost type
- **Sanity System**: Manage sanity in dark environments
- **Event System**: Dynamic paranormal events

### Gameplay Mechanics
- First-person investigation gameplay
- Dark, atmospheric space station environments
- Real-time equipment interaction
- Sanity management (drains in darkness)
- Ghost hunting phases with increasing aggression
- Evidence-based ghost identification

## Controls

- **WASD**: Move
- **Mouse**: Look
- **E**: Interact
- **F**: Toggle Flashlight
- **Space**: Jump
- **Left Shift**: Sprint
- **Right Click**: Use Equipment
- **ESC**: Release Mouse Cursor

## Equipment

### EMF Scanner
- Detects electromagnetic fields from nearby ghosts
- Higher readings indicate closer proximity
- EMF Level 5 is evidence

### Thermal Imager
- Detects temperature anomalies
- Can find cold spots (-10°C or lower)
- Freezing temperatures are evidence

### Motion Tracker
- Detects ghost movement
- Shows distance and bearing to motion
- Motion detected is evidence

### Voice Recorder
- Records ghost voices
- Can capture spirit box responses
- Voice recordings are evidence

## Ghost Types

- **Phantom**: Low aggression, slow-moving
- **Wraith**: High aggression, fast-moving
- **Specter**: Balanced behavior

## Evidence Types

1. EMF Level 5
2. Freezing Temperatures
3. Ghost Writing
4. Spirit Box
5. D.O.T.S Projector
6. Ultraviolet

## Project Structure

```
Spacephobia/
├── scripts/
│   ├── game_manager.gd          # Game state and round management
│   ├── network_manager.gd       # Multiplayer networking
│   ├── event_manager.gd         # Event handling system
│   ├── player_controller.gd     # Player movement and interaction
│   ├── ghost_ai.gd              # Ghost AI and behavior
│   ├── equipment.gd             # Base equipment class
│   ├── emf_scanner.gd           # EMF Scanner implementation
│   ├── thermal_imager.gd        # Thermal Imager implementation
│   ├── motion_tracker.gd        # Motion Tracker implementation
│   ├── voice_recorder.gd        # Voice Recorder implementation
│   ├── main_menu.gd             # Main menu logic
│   └── game.gd                  # Main game scene logic
├── scenes/
│   ├── main_menu.tscn           # Main menu scene
│   ├── game.tscn                # Main game scene
│   ├── player.tscn              # Player character scene
│   └── ghost.tscn               # Ghost entity scene
└── project.godot                # Godot project settings
```

## How to Run

1. Open the project in Godot 4.3+
2. Press F5 or click Play Project
3. Select "Host Game" to host a server or "Join Game" to connect
4. For multiplayer, other players can connect to the host's IP address

## Development Roadmap

### Phase 1: Foundation ✓
- [x] Basic project structure
- [x] Player controller
- [x] Multiplayer networking
- [x] Basic environment
- [x] Core equipment (EMF, Thermal, Motion, Voice)

### Phase 2: Core Mechanics
- [ ] Navigation mesh for ghost AI
- [ ] Full ghost behavior states
- [ ] Evidence gathering system
- [ ] Sanity system implementation
- [ ] Objective tracking

### Phase 3: Horror Elements
- [ ] Audio system (spatial, filters)
- [ ] Lighting effects and darkness
- [ ] Ghost interactions
- [ ] Haunt escalation system

### Phase 4: Polish
- [ ] Multiple ghost types
- [ ] Complete equipment suite
- [ ] Station systems (power, oxygen)
- [ ] Voice chat integration
- [ ] UI improvements
- [ ] Performance optimization

## System Requirements

- Godot 4.3 or higher
- Multiplayer requires port 7000 (or custom port) to be open

## Contributing

This is a demonstration project. Feel free to expand on the foundation to create a full horror investigation game.

## License

This project is provided as-is for educational and development purposes.
