
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMERTRAJECTORY_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMERTRAJECTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDPlatformerTrajectory.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 

GDPlatformerTrajectory::GDPlatformerTrajectory(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDPlatformerTrajectory::GDPlatformerTrajectory() : GDPlatformerTrajectory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDPlatformerTrajectory::javaConstruct() -> void
            {
}


    auto GDPlatformerTrajectory::jumpY(double time, double sustain, double speed, double gravity, double maxFall) -> double{

                        if(gravity <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -speed *time;

                                    }
                                

    double fallTime = (JavaTemps(), Math::min(time, JavaTemps().keep(maxFall /javaDivisor(gravity))));;
    

    double falling = gravity *fallTime *fallTime /2 +maxFall *(time -fallTime);;
    

    double held = (JavaTemps(), Math::min(time, sustain));;
    

    double decay = (JavaTemps(), Math::min(time -held, JavaTemps().keep(speed /javaDivisor(gravity))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return falling -speed *(held +decay) +gravity *decay *decay /2;
}


    auto GDPlatformerTrajectory::peakTime(double sustain, double speed, double gravity, double maxFall) -> double{

                        if(gravity <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

                        if((JavaTemps(), speed <= Math::min(maxFall, gravity *sustain)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(speed /javaDivisor(gravity));

                                    }
                                

    double peak = (JavaTemps(), (sustain +speed /javaDivisor(gravity)) /2);;
    

                        if((JavaTemps(), peak <= maxFall /javaDivisor(gravity)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return peak;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(sustain +(speed -maxFall) /javaDivisor(gravity));
}


    auto GDPlatformerTrajectory::speedForHeight(double height, double sustain, double gravity, double maxFall) -> double{

                        if(gravity <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    double energy = (JavaTemps(), 2 *Math::abs(height) *gravity);;
    

    double heldSpeed = (JavaTemps(), Math::sqrt(energy));;
    

    double change = gravity *sustain;;
    

                        if((JavaTemps(), heldSpeed <= Math::min(change, maxFall)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return heldSpeed;

                                    }
                                

    double common = (JavaTemps(), Math::sqrt(2 *(change *change +energy)));;
    

                        if(common <= 2 *maxFall)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return common -change;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(maxFall -change +Math::sqrt(JavaTemps().keep(Math::max(int32_t(0), change *change +energy -maxFall *maxFall))));
}


    auto GDPlatformerTrajectory::crossingTime(double y, bool descending, double sustain, double speed, double gravity, double maxFall) -> double{

                        if(gravity <= 0 || maxFall <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    double peak = (JavaTemps(), GDPlatformerTrajectory::peakTime(sustain, speed, gravity, maxFall));;
    

                        if((JavaTemps(), y <= GDPlatformerTrajectory::jumpY(peak, sustain, speed, gravity, maxFall)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return peak;

                                    }
                                

                        if(!descending && y >= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    double left = descending
                        ?
                                peak
                                :

                            0;;
    

    double right = (JavaTemps(), descending
                        ?
                                [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(sustain +speed /javaDivisor(gravity))); return Math::max(std::move(javaOrdered1), JavaTemps().keep(maxFall /javaDivisor(gravity))); }()
                                :

                            peak);;
    

                        if(descending)
                        
                                    {
                                    
    double terminalY = (JavaTemps(), GDPlatformerTrajectory::jumpY(right, sustain, speed, gravity, maxFall));;
    

                        if(y >= terminalY)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(right +(y -terminalY) /javaDivisor(maxFall));

                                    }
                                

                                    }
                                



        
                        for (
    int32_t i = 0;i < 48; i++)
        {

    double middle = (left +right) /2;;
    

                        if((JavaTemps(), (GDPlatformerTrajectory::jumpY(middle, sustain, speed, gravity, maxFall) < y) == descending))
                        
                                    {
                                    left= middle;
    

                                    }
                                
                        else {
                            right= middle;
    

                        }
                            
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return (left +right) /2;
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMERTRAJECTORY_CPP
