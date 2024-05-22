(define(domain Kitchen_Domain)

         (:requirements :strips :negative-preconditions)

        ;predicates
            (:predicates
                
                ;objectives
                (SPOT ?s) (JAR ?j) (GRINDER ?g) (COFFEE ?c) (POT ?p) (CLOSET ?cl)
                (TAP ?t) (COUNTER ?co) (SPOON ?sp) (HEATER ?h) (MUG ?m)


                ; locations :

                ; Robot is in a spot
                (Robot_at ?s)

                ; Jar is in a spot
                (jar_at ?j ?s)

                ; Coffee is in the jar 
                (coffee_in_jar ?c ?j)

                ; Grinder is in a spot
                (grinder_at ?g ?s)

                ; Pot is in the closet
                (pot_in_closet ?p ?cl)

                ; Closet is in a spot
                (Closet_at ?cl ?s)

                ; Tap is in a spot      
                (tap_at ?t ?s)

                ; Counter is in a spot
                (counter_at ?co ?s)

                ; Spoon is in a spot 
                (spoon_at ?sp ?s)

                ; Coffee mug is in a spot
                (mug_at ?m ?s)

                ; Heater is in a spot
                (heater_at ?h ?s)

                
                ; States

                ; pot states :

                ; Pot is on the counter
                (pot_on_counter ?p)

                ; Pot is screwed 
                (pot_screwed ?p)

                ; Pot is filled with coffee
                (coffee_in_pot ?p)

                ; Robot holding the pot
                (holding_the_pot ?p)

                ; Filtre is equipped to the pot
                (filtre_equipped ?p)

                ; Pot is filled with water from the tap
                (pot_filled ?p)

                ; jar states :

                ; Robot holding the jar
                (holding_the_jar ?j)

                ; Jar is closed 
                (jar_closed ?j)


                ; grinder states :

                ; Robot holding the grinder 
                (holding_the_grinder ?g)

                ; Grinder has coffee
                (coffee_in_grinder ?c ?g)

                ; Grinder on the counter
                (grinder_on_counter ?g)

                ; coffee states :

                ; Coffee is grounded
                (coffee_grounded ?c)

                ;coffee equally distributed in the pot
                (distributed_coffee ?c)

                ; Coffee is served
                (served_coffee ?c)

                ; Coffee in the pot is heated
                (heated_coffee ?c)

                ; Coffee has milk
                (caffe_latte ?c)

                ; closet states :

                ; Closet is closed
                (closet_closed ?cl)

                ; spoon states :

                ; Robot holding the spoon
                (holding_the_spoon ?sp)

            )

        ;operators 
            
            ;Move the robot from spot ? to spot ?
            (:action Move
                ; move the robot from room ? to room ?
                :parameters (?from ?to)
                :precondition (and (SPOT ?from) ( SPOT ?to) (Robot_at ?from))
                :effect (and (Robot_at ?to) (not (Robot_at ?from)))  
            )

            ;pick the jar
            (:action Pick
                :parameters (?j ?s)
                :precondition (and (JAR ?j) (jar_at ?j ?s) (Robot_at ?s))
                :effect (and (holding_the_jar ?j) (not (jar_at ?j ?s)))
            )

            ; open the jar 
            (:action Open
                :parameters (?j)
                :precondition (and (JAR ?j) (holding_the_jar ?j) (jar_closed ?j))
                :effect (and (holding_the_jar ?j) (not(jar_closed ?j)))
            )

            ;Relode the Grinder with coffee
            (:action Reload
                :parameters (?g ?c ?j ?s)
                :precondition (and(GRINDER ?g) (COFFEE ?c) (holding_the_jar ?j) (coffee_in_jar ?c ?j) (not(coffee_grounded ?c)) (not (jar_closed ?j)) (grinder_at ?g ?s) (Robot_at ?s))
                :effect (and  (Robot_at ?s) (coffee_in_grinder ?c ?g) (not(coffee_grounded ?c)) (not(coffee_in_jar ?c ?j)))
            )

            ; Operate the Grinder 
            (:action Operate
                :parameters (?g ?c)
                :precondition (and (GRINDER ?g) (COFFEE ?c) (coffee_in_grinder ?c ?g))
                :effect (and (coffee_grounded ?c))
            )

             ; Pick the grinder container
            (:action Pick_Basket_from
                :parameters (?g ?s ?c)
                :precondition (and  (grinder ?g) (grinder_at ?g ?s) (Robot_at ?s) (coffee_grounded ?c) (not(holding_the_grinder ?g)) )
                :effect (and (holding_the_grinder ?g) (not (grinder_at ?g ?s)))
            )

            ; Place the grinder container on the counter 
            (:action Place_Basket_from
                :parameters (?g ?co ?s)
                :precondition (and (grinder ?g) (Robot_at ?s) (counter_at ?co ?s) (holding_the_grinder ?g))
                :effect (and (grinder_on_counter ?g) (grinder_at ?g ?s) (not (holding_the_grinder ?g)))
            )   

            ; Open the closet 
            (:action Open_
                :parameters (?cl ?s)
                :precondition (and (CLOSET ?cl) (Closet_at ?cl ?s) (Robot_at ?s) (closet_closed ?cl))
                :effect (and (not (closet_closed ?cl)))
            )

            ; pick up the pot 
            (:action Carry
                :parameters (?p ?cl ?s)
                :precondition (and (POT ?p) (Robot_at ?s) (pot_in_closet ?p ?cl) (not (holding_the_pot ?p)) (not (closet_closed ?cl)))
                :effect (and (holding_the_pot ?p) (not (pot_in_closet ?p ?cl)))
            )

            ;close the closet
            (:action Close
                :parameters (?cl ?s ?p)
                :precondition (and (CLOSET ?cl) (Closet_at ?cl ?s) (Robot_at ?s) (holding_the_pot ?p) (not(closet_closed ?cl)))
                :effect (and (closet_closed ?cl))
            )

            ; unscrew the pot
            (:action Unscrew
                :parameters (?p ?cl)
                :precondition (and (closet_closed ?cl) (POT ?p) (holding_the_pot ?p) (pot_screwed ?p))
                :effect (and (not (pot_screwed ?p)))
            )

            ; remove the filtre 
            (:action Remove_Filtre_from_the
                :parameters (?p)
                :precondition (and (POT ?p) (holding_the_pot ?p) (not (pot_screwed ?p)) (filtre_equipped ?p))
                :effect (and (not (filtre_equipped ?p)))
            )

            ; fill the pot with water from the tap
            (:action add_water
                :parameters (?p ?t ?s ?g)
                :precondition (and (grinder_on_counter ?g) (POT ?p) (TAP ?t) (Robot_at ?s) (tap_at ?t ?s) (not(filtre_equipped ?p)) (not(pot_filled ?p)))
                :effect (and (pot_filled ?p))
            )

            ; place the pot on the counter
            (:action Place
                :parameters (?p ?co ?s )
                :precondition (and (POT ?p) (Robot_at ?s) (counter_at ?co ?s) (holding_the_pot ?p) (pot_filled ?p))
                :effect (and (pot_on_counter ?p) (not (holding_the_pot ?p)))
            )

            ; pick up the spoon
            (:action Pick_up
                :parameters (?sp ?s ?p)
                :precondition (and (pot_on_counter ?p) (SPOON ?sp) (Robot_at ?s) (spoon_at ?sp ?s) (not (holding_the_spoon ?sp)))
                :effect (and (holding_the_spoon ?sp) (not (spoon_at ?sp ?s)))
            )

            ; fill the filtre with coffee
            (:action Fill_filtre
                :parameters (?p ?sp ?c)
                :precondition (and (POT ?p) (SPOON ?sp) (COFFEE ?c) (holding_the_spoon ?sp) (coffee_grounded ?c) (pot_on_counter ?p))
                :effect (and (coffee_in_pot ?p) )
            )

            ; distrubite the coffee well
            (:action Distribute
                :parameters (?c ?sp ?p)
                :precondition (and (POT ?p) (SPOON ?sp) (holding_the_spoon ?sp) (coffee_in_pot ?p))
                :effect (and (distributed_coffee ?c))
            ) 

            ; screw the pot 
            (:action Screw
                :parameters (?p ?c)
                :precondition (and (POT ?p) (not (pot_screwed ?p)) (distributed_coffee ?c))
                :effect (and (pot_screwed ?p) (holding_the_pot ?p))
            )

            ; heat the coffee
            (:action Heat
                :parameters ( ?c ?p ?h ?s)
                :precondition (and (POT ?p) (HEATER ?h) (distributed_coffee ?c) (pot_screwed ?p) (heater_at ?h ?s) (Robot_at ?s))
                :effect (and (heated_coffee ?c))
            )

            ; serve the coffee
            (:action Serve
                :parameters (?c ?m ?s)
                :precondition (and (MUG ?m) (heated_coffee ?c) (mug_at ?m ?s) (Robot_at ?s))
                :effect (and (served_coffee ?c))
                
            )

            ; add milk to the coffee
            (:action Add_milk
                :parameters (?c ?m)
                :precondition (and (MUG ?m) (served_coffee ?c) )
                :effect (and  (caffe_latte ?c))
            )


          
           
            

          

            

            


        
)