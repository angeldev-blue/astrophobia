# Contributing to Spacephobia

Thank you for your interest in contributing to Spacephobia! This document provides guidelines and information for contributing to the project.

## Getting Started

1. Fork the repository
2. Clone your fork locally
3. Create a new branch for your feature or bugfix
4. Make your changes
5. Test thoroughly
6. Submit a pull request

## Code Style

- Follow GDScript naming conventions (snake_case for files and variables, PascalCase for classes)
- Use descriptive variable names
- Add comments for complex logic
- Keep functions focused and under 50 lines when possible
- Use type hints for function parameters and return values

## Project Structure

- `scripts/` - All GDScript files
- `scenes/` - Scene files (.tscn)
- `assets/` - 3D models, textures, sounds, music (to be added)
- `project.godot` - Project settings

## Development Guidelines

### Equipment System
When adding new equipment:
1. Extend `equipment.gd` base class
2. Implement `perform_action()` method
3. Add evidence collection logic
4. Create corresponding scene file
5. Add to game scene

### Ghost Types
When adding new ghost types:
1. Add type to `setup_ghost_type()` in `ghost_ai.gd`
2. Configure unique behaviors and aggression
3. Add specific evidence patterns
4. Test AI behavior thoroughly

### Networking
- Use `@rpc` annotations for multiplayer functions
- Test with both host and client
- Ensure proper authority management
- Handle disconnections gracefully

## Testing

- Test multiplayer functionality with multiple clients
- Verify equipment interactions work correctly
- Test ghost AI in various states
- Check UI displays and updates
- Test edge cases (sanity at 0, multiple ghosts, etc.)

## Bug Reports

When reporting bugs, include:
- Steps to reproduce
- Expected behavior
- Actual behavior
- Screenshots/videos if applicable
- Godot version
- System specs

## Feature Requests

When requesting features, include:
- Description of the feature
- Use case / why it's needed
- Potential implementation approach
- Examples from other games if relevant

## Pull Request Guidelines

- Write clear, descriptive commit messages
- Update documentation if needed
- Add tests for new features
- Ensure all existing tests pass
- Request review from at least one maintainer
- Be responsive to feedback

## Questions or Issues?

Feel free to:
- Open an issue on GitHub
- Start a discussion
- Contact the maintainers

Thank you for contributing to Spacephobia!
