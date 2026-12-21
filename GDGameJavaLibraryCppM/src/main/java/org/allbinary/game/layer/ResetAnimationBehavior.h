
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2025 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_RESETANIMATIONBEHAVIOR_H
        #define ORG_ALLBINARY_GAME_LAYER_RESETANIMATIONBEHAVIOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class IndexedAnimation;




















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class ResetAnimationBehavior
            : public virtual Object
             {

    private: static ResetAnimationBehavior* instance_owner();
    private: static ResetAnimationBehavior* instance;

    public: static ResetAnimationBehavior* getInstance();


            
    public: ResetAnimationBehavior();
        
    public: void resetAnimation(std::vector<IndexedAnimation*> indexedAnimationInterfaceArray, int32_t animationIndex);

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_RESETANIMATIONBEHAVIOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_RESETANIMATIONBEHAVIOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_RESETANIMATIONBEHAVIOR_H_COMPLETE
        #if __has_include(<org/allbinary/animation/IndexedAnimation.h>)
#include <org/allbinary/animation/IndexedAnimation.h>
#endif





        #endif
    
