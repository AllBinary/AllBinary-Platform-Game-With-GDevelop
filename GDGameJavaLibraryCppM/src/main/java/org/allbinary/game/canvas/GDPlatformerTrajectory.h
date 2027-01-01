
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMERTRAJECTORY_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMERTRAJECTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
class GDPlatformerTrajectory
            : public virtual Object
             {

    public: static double jumpY(double time, double sustain, double speed, double gravity, double maxFall);

    public: static double peakTime(double sustain, double speed, double gravity, double maxFall);

    public: static double speedForHeight(double height, double sustain, double gravity, double maxFall);

    public: static double crossingTime(double y, bool descending, double sustain, double speed, double gravity, double maxFall);

    public: using JavaTwoStep = void;
    public: explicit GDPlatformerTrajectory(JavaBlank javaBlank);
        
private: GDPlatformerTrajectory();
public: void javaConstruct();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMERTRAJECTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMERTRAJECTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMERTRAJECTORY_H_COMPLETE
        
        #endif
    
