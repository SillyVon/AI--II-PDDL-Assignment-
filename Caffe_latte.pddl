(define (problem Caffe_Latte)

    (:domain Kitchen_Domain)
  
  
    ;introduce objects
    (:objects
        
        ; kitchen spots :
            Table_spot Counter_spot Grinder_spot Tap_spot
            Shelf_spot Closet_spot Heater_spot

        ; kitchen objects :
            Coffee_jar
            Grinder
            Coffee
            Closet
            Pot
            Tap
            Counter
            Spoon
            Heater
            Mug
    
    )

    ;initial state 
    (:init
        
        ;define the spots :
        (SPOT Table_spot) (SPOT Counter_spot) (SPOT Grinder_spot) (SPOT Tap_spot)
        (SPOT Shelf_spot) (SPOT Closet_spot) (SPOT Heater_spot)

        ;define the kitchen objects:
        (JAR Coffee_jar)
        (GRINDER Grinder)
        (COFFEE Coffee)
        (CLOSET Closet)
        (POT Pot)
        (TAP Tap)
        (COUNTER Counter)
        (SPOON Spoon)
        (HEATER Heater)
        (MUG Mug)
      
        

        ;the robot initially at the table 
        (Robot_at Table_spot)
        ;the jar is initially at the counter
        (Jar_at Coffee_jar Shelf_spot)
        ;the grinder is initially at the Grinder spot
        (Grinder_at Grinder Grinder_spot)
        ;the coffee is in the jar 
        (coffee_in_jar Coffee Coffee_jar)
        ;the jar is closed 
        (jar_closed Coffee_jar)
        ; the closet is at the closet spot
        (closet_at Closet Closet_spot)
        ;the closet is closed
        (closet_closed Closet)
        ; the pot is in the closet
        (pot_in_closet Pot Closet)
        ;pot is screwed
        (pot_screwed Pot)
        ; the filtre is equipped to the pot
        (filtre_equipped Pot)
        ; the tap is at the tap_spot
        (tap_at Tap Tap_spot)
        ; the counters is at the counter spot 
        (counter_at Counter Counter_spot)
        ; the spoon is at the counter
        (spoon_at Spoon Counter_spot)
        ; the heater is at the heater spot 
        (heater_at Heater Heater_spot)
        ; the mug is at the table
        (mug_at Mug Table_spot)

        
     
      
    )

    ;goal state
    (:goal
      (caffe_latte Coffee)
    )

)