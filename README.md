
# README : Making Caffe Latte with a Robot in a Kitchen Domain

## Overview

This project models a kitchen domain where a robot performs a sequence of actions to prepare a caffe latte. The domain and problem definitions are written in PDDL (Planning Domain Definition Language). We use the online PDDL editor and the BFWS (Best-First Width Search) solver to plan and execute the task.

## Domain Definition

The domain definition specifies the types of objects, predicates, and actions available in the kitchen. The robot can move between spots, pick and place objects, operate a grinder, fill a pot with water, and more.

# Problem Definition

The problem definition specifies the initial state and the goal state. The robot's goal is to prepare a caffe latte.

# Instructions

### Open the PDDL Editor:

Access the PDDL Editor online.
### Paste the Domain File:

Copy the domain definition into the domain file section of the editor.
### Paste the Problem File:

Copy the problem definition into the problem file section of the editor.
### Use BFWS Solver:

Select the BFWS (Best-First Width Search) solver from the available solvers.
### Run the solver to generate the plan.
### Analyze the Plan:

Review the generated plan to ensure the robot performs the correct sequence of actions to achieve the goal of making a caffe latte.


