# Box Circles - Combat Simulation

A modular combat simulation built in Godot, designed to explore procedural scaling and object-oriented design patterns in GDScript. Inspired by viral "stat-scaling" simulation trends, this project demonstrates a flexible arena system where autonomous fighters evolve unique capabilities the longer they survive.


https://github.com/user-attachments/assets/6ec36d17-fa5f-4891-b505-b8cfc81f83dc


# Technical Highlights

This project focuses on writing clean, extensible GDScript, utilizing inheritance and signals, which lets me put in any number of fighters in the arena at a time

## 1. Object-Oriented Weapon System

The core of the combat variety lies in a strict inheritance hierarchy using class_name for type safety and extensibility.

    Base Class (Weapon): Handles common logic like rotation physics, collision detection, and signal dispatching (hit_fighter, stat_changed).

    Polymorphic Scaling: Each weapon subclass overrides the scale_power() method to implement unique evolution logic:

        Sword: Linear damage scaling (damage += 1).

        Dagger: Angular velocity scaling (rotation_speed increases), making the hitbox harder to dodge.

        Bow: Projectile scaling (spawn_quantity increases), modifying the attack pattern to fire multi-shot volleys.
        
<img width="122" height="83" alt="Screenshot 2026-01-16 at 9 22 12 AM" src="https://github.com/user-attachments/assets/cb00baad-4f1a-4dda-8c1a-3cbf339cf42a" />

<img width="123" height="122" alt="Screenshot 2026-01-16 at 9 22 19 AM" src="https://github.com/user-attachments/assets/bf64e361-72a3-4f33-baa4-7e70c8fdb074" />

<img width="113" height="100" alt="Screenshot 2026-01-16 at 9 22 27 AM" src="https://github.com/user-attachments/assets/f33d01bd-37dd-48dd-8e85-d6e5821b552d" />


## 2. Event-Driven Architecture

The project avoids tight coupling between systems by heavily utilizing Godot's Signal system.

    Decoupled UI: The main.gd script does not poll for data. Instead, Weapons emit a stat_changed signal. 
    The UI then listens for this event and updates labels dynamically, ensuring the interface is only redrawn when state actually changes.

    Combat Logic: Hit registration is handled via signals (hit_fighter) passed from Weapons/Projectiles to the Fighter
    This allows for modular reaction logic (like "hit stop" effects) without the weapon needing to know the internal workings of the target.

## 3. Dynamic UI Generation

To support the modular arena concept where any combination of fighters can be dropped in:

    The UI is not hard-coded in the editor.

    main.gd iterates through the Fighters container at runtime.

    It automatically generates and assigns status labels for every active fighter, applying dynamic color coding (fighter.set_color) to match the entity with its stats.

## 4. "Game Feel" & Polish

Despite being a simulation, significant effort went into visual and audio feedback to make the mechanics feel tactile.

    Hit Stop (Freeze Frames): The Fighter class implements a freeze() method that momentarily slows Engine.time_scale upon impact, adding weight to every hit.

    Procedural Particles: A BleedManager singleton instantiates particle systems at exact impact points. It dynamically alters the particle color by programmatically darkening the victim's base color (darken_color()), ensuring visual consistency without creating unique assets for every fighter.

    Audio Coordination: Integrated AudioManager to handle spatial sound effects for parries, impacts, and projectile launches.

## Project Structure

    Fighters/: Contains the base Fighter class (CharacterBody2D) which handles movement physics, health management, and weapon attachment.

    Weapons/:

        Weapon.gd (Base logic)

        Sword.gd, Bow.gd, Dagger.gd (Specialized behaviors)

        Arrow.gd (Projectile logic with independent hit detection)

    Environment/: Manages visual feedback systems like BleedManager.gd.

    Main.gd: The simulation director responsible for arena initialization and UI orchestration.

## How It Works

    Instantiation: Fighters are spawned with randomized vectors and assigned a specific weapon scene.

    Simulation: The _physics_process loop drives the movement, while custom logic handles wall bounces and "dash" mechanics upon collision.

    Evolution: Every successful hit triggers the specific scale_power() function for that weapon, immediately updating the fighter's capabilities and the UI readout.

## Learning Outcomes

This project served as a technical playground to deepen knowledge in:

    Godot Physics: Managing KinematicCollision2D, bounce vectors, and layer masking.

    Control Nodes: Generating dynamic HBoxContainers and Labels via code.

    GDScript Best Practices: Using strictly typed variables and inheritance to create maintainable codebases.
