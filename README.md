# Kitchen Robot Task Planning with PDDL

An automated planning project: a robot has to make a pot of coffee in a kitchen. The task is modelled in **PDDL** (STRIPS with negative preconditions), and a planner searches for the sequence of actions that gets the coffee from the shelf to the mug.

Developed as an assignment for the AI II course.

## The task

The robot starts at the table. To reach the goal, `served_coffee`, it has to:

1. Fetch the coffee jar from the shelf, open it and load the coffee into the grinder
2. Grind the coffee and move the grinder's container to the counter
3. Get the coffee pot out of the closet, unscrew it and remove its filter
4. Fill the pot with water at the tap and put it on the counter
5. Fill the filter with the ground coffee with a spoon and distribute it evenly
6. Screw the pot back together, heat it on the heater and serve the coffee in the mug

## Files

| File | Content |
|---|---|
| [`domain.pddl`](domain.pddl) | Predicates and the 20 actions of the kitchen domain |
| [`problem.pddl`](problem.pddl) | The objects, the initial state and the goal |

## The domain

The domain uses the `:strips` and `:negative-preconditions` requirements. It has no object types: the kind of each object is given by unary predicates such as `SPOT`, `JAR` or `POT`.

**Actions**

| Group | Actions |
|---|---|
| Navigation | `Move` |
| Grinding the coffee | `Pick`, `Open`, `Reload`, `Operate`, `Pick_Basket_from`, `Place_Basket_from` |
| Preparing the pot | `Open_` (the closet), `Carry`, `Close`, `Unscrew`, `Remove_Filtre_from_the`, `add_water`, `Place` |
| Brewing and serving | `Pick_up` (the spoon), `Fill_filtre`, `Distribute`, `Screw`, `Heat`, `Serve` |

**State predicates** describe where each object is (`Robot_at`, `jar_at`, `grinder_at`, ...) and the state of the task: whether the jar is open or closed, whether the robot is holding something, whether the coffee is ground, distributed, heated or served, and whether the pot is screwed, filled or has its filter.

## The problem

- 7 kitchen spots: table, counter, grinder, tap, shelf, closet and heater
- 10 objects: coffee jar, grinder, coffee, closet, pot, tap, counter, spoon, heater and mug
- **Initial state:** the robot is at the table; the closed jar with the coffee is on the shelf; the pot, screwed and with its filter, is in the closed closet; the mug is on the table
- **Goal:** `(served_coffee Coffee)`

## How to run

1. Open an online PDDL editor.
2. Paste the contents of `domain.pddl` into the domain file and `problem.pddl` into the problem file.
3. Choose the **BFWS** (Best-First Width Search) solver and run it.
4. Read the generated plan and check that the actions are in a sensible order.

Other planners should work as well, as long as they support `:strips` and `:negative-preconditions`.

## Example plan

A valid plan with 27 actions, the shortest one, found with a breadth-first search over the domain:

```
 1. Move Table_spot Shelf_spot
 2. Pick Coffee_jar Shelf_spot
 3. Move Shelf_spot Grinder_spot
 4. Open Coffee_jar
 5. Reload Grinder Coffee Coffee_jar Grinder_spot
 6. Operate Grinder Coffee
 7. Pick_Basket_from Grinder Grinder_spot Coffee
 8. Move Grinder_spot Counter_spot
 9. Place_Basket_from Grinder Counter Counter_spot
10. Move Counter_spot Closet_spot
11. Open_ Closet Closet_spot
12. Carry Pot Closet Closet_spot
13. Close Closet Closet_spot Pot
14. Move Closet_spot Tap_spot
15. Unscrew Pot Closet
16. Remove_Filtre_from_the Pot
17. add_water Pot Tap Tap_spot Grinder
18. Move Tap_spot Counter_spot
19. Place Pot Counter Counter_spot
20. Pick_up Spoon Counter_spot Pot
21. Move Counter_spot Heater_spot
22. Fill_filtre Pot Spoon Coffee
23. Distribute Coffee Spoon Pot
24. Screw Pot Coffee
25. Heat Coffee Pot Heater Heater_spot
26. Move Heater_spot Table_spot
27. Serve Coffee Mug Table_spot
```

## Course Goals 

- Modelling a real task as a planning domain: choosing predicates, and writing the preconditions and effects of each action
- Debugging a domain by reading the plans a planner produces
- How a heuristic search planner (BFWS) explores a state space

## Limitations

- The domain has no object types, and some ordering constraints are encoded with extra preconditions (for example, the pot can only be unscrewed while the closet is closed).
- Actions have no durations or costs, and there is a single robot.
- The model covers black coffee only: there is no milk.
