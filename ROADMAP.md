# Spacephobia Development Roadmap

## Phase 1: Foundation ✓ (COMPLETED)
- [x] Project structure setup
- [x] Basic player controller (movement, look, interaction)
- [x] Multiplayer networking architecture
- [x] Basic environment (floor, walls, ceiling)
- [x] Core equipment system (base class)
- [x] Four equipment types (EMF, Thermal, Motion, Voice)
- [x] Basic ghost AI structure
- [x] Game state management
- [x] Main menu with host/join
- [x] Basic HUD (sanity, evidence)

## Phase 2: Core Mechanics (IN PROGRESS)
- [ ] Navigation mesh for ghost pathfinding
- [ ] Full ghost behavior states (IDLE, ROAMING, HUNTING, HAUNTING, INTERACTING)
- [ ] Evidence gathering system (detect and record)
- [ ] Sanity system implementation
  - [ ] Sanity drain in darkness
  - [ ] Sanity effects on player (hallucinations, slower movement)
  - [ ] Sanity restoration mechanics
- [ ] Objective tracking system
  - [ ] Generate objectives based on ghost type
  - [ ] Display objectives in HUD
  - [ ] Complete objectives to earn points
- [ ] Ghost aggression scaling
  - [ ] Activity level increases over time
  - [ ] Hunt initiation logic
  - [ ] Hunt cooldown system

## Phase 3: Horror Elements
- [ ] Audio system
  - [ ] Spatial audio for ghost sounds
  - [ ] Equipment sounds (beeps, clicks)
  - [ ] Ambient space station sounds
  - [ ] Ghost vocalizations
  - [ ] Heartbeat based on sanity
  - [ ] Radio filter for player voice (spacesuit effect)
- [ ] Lighting effects
  - [ ] Flickering lights
  - [ ] Light switches
  - [ ] Circuit breaker mechanics
  - [ ] Emergency lighting system
- [ ] Ghost interactions
  - [ ] Object movement/throwing
  - [ ] Door slamming
  - [ ] Temperature changes
  - [ ] Visual manifestations
  - [ ] Shadow figures
- [ ] Haunt escalation system
  - [ ] Activity progression
  - [ ] Hunt phases
  - [ ] Death mechanics
  - [ ] Ghost room identification

## Phase 4: Advanced Systems
- [ ] Multiple ghost types (6+ unique types)
- [ ] Complete equipment suite
  - [ ] Spirit Box
  - [ ] D.O.T.S Projector
  - [ ] UV Light
  - [ ] Writing Book
  - [ ] Crucifix
  - [ ] Smudge Sticks
  - [ ] Salt
- [ ] Station systems
  - [ ] Power management
  - [ ] Oxygen/decompression
  - [ ] Airlock mechanics
  - [ ] Zero-g sections
  - [ ] Artificial gravity toggles
- [ ] Voice chat integration
  - [ ] Proximity voice chat
  - [ ] Radio communication
  - [ ] Ghost can hear voice
- [ ] Journal system
  - [ ] Evidence log
  - [ ] Event history
  - [ ] Ghost characteristics

## Phase 5: Content & Polish
- [ ] Multiple space station maps
  - [ ] Small (1-2 rooms)
  - [ ] Medium (3-5 rooms)
  - [ ] Large (6+ rooms)
- [ ] Procedural generation
  - [ ] Random equipment placement
  - [ ] Random ghost spawn
  - [ ] Random objectives
- [ ] UI improvements
  - [ ] Equipment inventory
  - [ ] Evidence board
  - [ ] Objective tracker
  - [ ] Settings menu
- [ ] Performance optimization
  - [ ] LOD system
  - [ ] Mesh optimization
  - [ ] Texture compression
  - [ ] Network optimization
- [ ] Accessibility options
  - [ ] Color blind modes
  - [ ] Subtitles
  - [ ] Sensitivity adjustments
  - [ ] Difficulty settings

## Phase 6: Launch
- [ ] Beta testing
- [ ] Bug fixes
- [ ] Balance adjustments
- [ ] Documentation
- [ ] Steam/Platform integration
- [ ] Achievements
- [ ] Release

## Future Enhancements
- [ ] Custom game modes
- [ ] Mod support
- [ ] Ghost editor
- [ ] Map editor
- [ ] Character customization
- [ ] Leaderboards
- [ ] Seasonal content
- [ ] New equipment
- [ ] New ghost types
- [ ] New environments
  - [ ] Abandoned mining colony
  - [ ] Derelict spaceship
  - [ ] Research station
  - [ ] Space hotel
  - [ ] Orbital prison

## Known Issues & Technical Debt

### Current Issues
- [ ] Navigation mesh not yet implemented
- [ ] Ghost AI doesn't move properly
- [ ] Equipment detection range needs tuning
- [ ] Sanity system not fully functional
- [ ] No audio implementation

### Technical Debt
- [ ] Need proper state machine architecture
- [ ] Equipment system needs refactoring
- [ ] Network replication needs optimization
- [ ] Code needs more comments
- [ ] Need unit tests for core systems

## Priority Matrix

### High Priority (Critical for core gameplay)
- Navigation mesh for ghost AI
- Evidence system complete
- Ghost hunt mechanics
- Basic audio system

### Medium Priority (Important for experience)
- Full ghost state machine
- Lighting effects
- Object interaction
- Station systems

### Low Priority (Nice to have)
- Voice chat
- Journal system
- Character customization
- Achievements

## Milestones

### Milestone 1: Playable Prototype
- Basic ghost AI moving
- Equipment detecting ghost
- Evidence collection working
- Basic hunts

### Milestone 2: Horror Experience
- Audio system
- Lighting effects
- Object interactions
- Sanity effects

### Milestone 3: Complete Game
- All ghost types
- All equipment
- Multiple maps
- Full objectives

### Milestone 4: Launch Ready
- Polished UI
- Performance optimized
- Bugs fixed
- Balanced gameplay
