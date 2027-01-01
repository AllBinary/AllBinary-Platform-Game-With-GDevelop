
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPNOMAPMOVEMENTBEHAVIOR_H
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPNOMAPMOVEMENTBEHAVIOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/layer/special/TempMovementBehavior.h"

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class TempNoMapMovementBehavior: public TempMovementBehavior {

    private: static JavaVar<TempNoMapMovementBehavior*>& instance_owner();
    private: static /*final*/JavaFin<TempNoMapMovementBehavior*> instance;

    public: static TempNoMapMovementBehavior* getInstance();


            
    public: TempNoMapMovementBehavior();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit TempNoMapMovementBehavior(JavaBlank javaBlank);
        

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPNOMAPMOVEMENTBEHAVIOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPNOMAPMOVEMENTBEHAVIOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPNOMAPMOVEMENTBEHAVIOR_H_COMPLETE
        #if __has_include("org/allbinary/game/layer/special/TempMovementBehavior.h")
#include "org/allbinary/game/layer/special/TempMovementBehavior.h"
#endif

        #endif
    
