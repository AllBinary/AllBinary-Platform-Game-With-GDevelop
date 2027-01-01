
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2022 AllBinary 
                *   
                *  By agreeing to this license you and any business entity you represent are 
                *  legally bound to the AllBinary Open License Version 1 legal agreement. 
                *   
                *  You may obtain the AllBinary Open License Version 1 legal agreement from 
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
                *   
                *  Created By: Travis Berthelot    
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMAPMOVEMENTBEHAVIOR_H
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMAPMOVEMENTBEHAVIOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/layer/special/TempMovementBehavior.h"

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class TempMapMovementBehavior: public TempMovementBehavior {

    private: static JavaVar<TempMapMovementBehavior*>& instance_owner();
    private: static /*final*/JavaFin<TempMapMovementBehavior*> instance;

    public: static TempMapMovementBehavior* getInstance();


            
    public: TempMapMovementBehavior();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit TempMapMovementBehavior(JavaBlank javaBlank);
        

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMAPMOVEMENTBEHAVIOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMAPMOVEMENTBEHAVIOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPMAPMOVEMENTBEHAVIOR_H_COMPLETE
        #if __has_include("org/allbinary/game/layer/special/TempMovementBehavior.h")
#include "org/allbinary/game/layer/special/TempMovementBehavior.h"
#endif

        #endif
    
