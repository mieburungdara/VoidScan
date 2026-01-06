# VoidScan Space Sim - Project Context

## Project Overview
VoidScan is a **Space God Simulator (RTS)** built with **Godot Engine 4.2+**. The game focuses on large-scale space combat simulation with minimalist, stylized visuals and deep mechanics like logistics, fuel management, and centralized AI command.

### Key Technologies
- **Godot Engine 4.2+** (Forward Plus / Mobile renderer).
- **GDScript** for all game logic.
- **State-Pattern AI** for modular and scalable unit behavior.
- **Component-Based Design** for math-heavy calculations (e.g., `CombatLogic`).

### Core Architecture
- **Centralized Command:** Units (Fighters, Tankers) do not search for targets individually to save performance. Instead, **Stations** (Structures) detect enemies via radar and broadcast orders to their fleet.
- **Unit Hierarchy:**
  - `BaseShip`: Abstract class handling physics, health, fuel, and the "Launching" sequence.
  - `Fighter`: Combat-focused unit with a complex State Machine.
  - `Tanker`: Logistics unit that rescues "Stranded" (out of fuel) ships.
- **State Machine:** Located in `units/states/`. Each state (Attack, Patrol, Return, Stranded) is an individual class inheriting from `ShipState`.
- **Combat Logic:** Math for dogfighting (orbiting, chasing, aiming) is isolated in `units/combat_logic.gd`.

---

## 🚀 Building and Running

### Prerequisites
- Godot Engine 4.2 or newer.

### Execution
- Open the project in Godot and press **F5** to run the main scene (`res://main.tscn`).
- **Controls:**
  - **Left Click:** Spawn a Red Faction Station.
  - **Right Click:** Spawn a Blue Faction Station.
  - **WASD:** Move camera pan.
  - **Mouse Wheel:** Zoom in/out.
  - **Mouse Hover (on Station):** Visualize Radar range.

---

## 🛠️ Development Conventions

### Coding Style
- **Indentation:** Use **Tabs** exclusively (Godot/GDScript standard).
- **Naming:** 
  - `PascalCase` for class names and scenes.
  - `snake_case` for variables, functions, and file names.
- **Architecture:** Keep AI logic within the state pattern. Do not add heavy processing to `_process` or `_physics_process` in the main unit scripts; delegate to states or components.

### Folder Structure
- `units/`: Core unit logic (`base_ship.gd`, `fighter.gd`, etc.) and `states/` subdirectory.
- `structures/`: Buildings and stationary objects (e.g., `station.tscn`).
- `projectiles/`: Weapon effects and bullet logic.
- `root`: Entry point scenes (`main.tscn`) and project configuration.

### Performance Rules
- **Group Scanning:** Avoid calling `get_tree().get_nodes_in_group()` frequently. Use the `Area2D` sensors or centralized management (Hive Mind) as implemented in the `Station`.
- **Inertia:** The game uses Newtonian-lite physics. Ships have momentum and only apply thrust forward.

---

## 📈 Current Roadmap (from KONSEP.md)
- **Fase 1:** Implement Mining/Economy loop (Tankers collecting resources).
- **Fase 2:** Performance optimization using `RenderingServer` for >10,000 units.
- **Fase 3:** Diplomacy systems and Hero units.
