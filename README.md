<div align="center">
  <h1>Space Shooter — Processing</h1>
 <p>
    <img src="https://img.shields.io/badge/JAVA-74070D?style=for-the-badge&logo=openjdk&logoColor=FCF7E9" alt="Java" />
    <img src="https://img.shields.io/badge/PROCESSING-46462A?style=for-the-badge&logo=processingfoundation&logoColor=FCF7E9" alt="Processing" />
    <img src="https://img.shields.io/badge/FINITE_STATE_MACHINE-240B0C?style=for-the-badge" alt="Finite State Machine" />
    <img src="https://img.shields.io/badge/2D_ARCADE-74070D?style=for-the-badge" alt="2D Arcade" />
  </p>
  <p>
    <strong>A 2D arcade space survival game built from scratch in Processing (Java), featuring vision-cone enemy AI state machines, dynamic asteroid hazards, and defensive power-ups.</strong>
  </p>
</div>

---

### Overview


**Space Shooter** challenges the player to pilot a starfighter through deep space and survive for **3 minutes** against autonomous enemy ships and incoming asteroid fields while collecting temporary energy shields.

> **Note:** This is an early university project originally built during my **3rd semester**. It is preserved here as an archive of foundational work in **object-oriented game architecture**, **2D vector math**, **custom render loops**, and **AI finite state machines** built without a commercial game engine.


<p align="center">
  <img src="docs/gameplay.gif" alt="Space Shooter Gameplay" width="50%" />
  <br />
  <sub>In-game capture showing vision-cone enemy AI, screen-wrapping movement, and shield power-ups.</sub>
</p>

---

### Gameplay & Mechanics

* **Enemy AI State Machines (`EnemyState`):**
  * **Chaser Enemy (`ChaserEnemy.pde`):** Patrols in a `WANDERING` state until the player enters its vision cone (`300px` radius, `60°` field of view), transitioning to `CHASING` to pursue and fire projectiles.
  * **Evader Enemy (`EvaderEnemy.pde`):** Roams the arena and dynamically switches to `FLEEING` steering behavior when detecting the player within its vision cone, awarding bonus points (`+150`) when intercepted.
* **Dynamic Asteroid Spawning:** Asteroids spawn off-screen from all four edges with randomized trajectories, velocities, and angular rotation speeds.
* **Shield Power-Ups:** Collectible star power-ups grant a temporary energy barrier that absorbs incoming projectiles, asteroid impacts, and enemy collisions.
* **Full Game State Loop:** Complete state management across `MENU`, `PLAYING`, `CREDITS`, `VICTORY` (3-minute survival), and `DEFEAT` screens.

---

### Architecture

The project follows an object-oriented inheritance hierarchy built around delta-time (`dt`) frame-independent updates:

```text
space-shooter-processing/
├── space_shooter_processing.pde   # Main game loop, state router & collision detection
├── Entity.pde                     # Abstract Entity & BaseShip classes (screen-wrapping physics)
├── PlayerShip.pde                 # Player movement, rotation, shooting & shield logic
├── ChaserEnemy.pde                # Aggressive FSM enemy with vision cone & ranged attack
├── EvaderEnemy.pde                # Evasive FSM enemy with flee steering behavior
├── Asteroid.pde                   # Off-screen spawning hazards with angular velocity
├── Projectile.pde                 # Player and enemy projectiles with ownership tags
├── ShieldPowerUp.pde              # Timed collectible defensive power-up
├── UIButton.pde                   # Interactive menu button component
├── GameScreens.pde                # Menu, Credits, Victory, Defeat & HUD rendering
├── data/                          # Sprites, backgrounds & UI icons
└── docs/                          # Gameplay capture GIF
```

---

### Controls

| Input | Action |
| :--- | :--- |
| **Left / Right Arrow** | Rotate ship counter-clockwise / clockwise |
| **Left Mouse Click** or **Space** | Fire laser projectile |
| **Mouse Cursor** | Navigate menu buttons |

---

### How to Run

1. Install **[Processing 4](https://processing.org/download)**.
2. Clone this repository: git clone [https://github.com/gaiakaa/space-shooter-processing.git](https://github.com/gaiakaa/space-shooter-processing.git)
3. Open `space_shooter_processing.pde` inside the Processing IDE.
4. Click **Run** (`Ctrl + R` / `Cmd + R`) to launch the game.

---

### Credits

* **Programming & Game Design:** [Giovana Mocelin (gaiakaa)](https://github.com/gaiakaa)
* **Co-Creator / Art & Design:** [Lara Foggiatto (laralata)](https://github.com/laralata)
