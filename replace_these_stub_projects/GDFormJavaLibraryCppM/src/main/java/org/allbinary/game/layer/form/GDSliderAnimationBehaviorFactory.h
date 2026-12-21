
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDSLIDERANIMATIONBEHAVIORFACTORY_H
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDSLIDERANIMATIONBEHAVIORFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
class GDAnimationBehaviorBase;
#include <org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h>
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/form/GDSliderAnimationBehavior.h") && __has_include("GDSliderAnimationBehavior.h")
#include "GDSliderAnimationBehavior.h"
#else
class GDSliderAnimationBehavior;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDSliderAnimationBehaviorFactory: public GDAnimationBehaviorBaseFactory {

    private: static GDSliderAnimationBehaviorFactory* instance_owner();
    private: static GDSliderAnimationBehaviorFactory* instance;

    public: static GDSliderAnimationBehaviorFactory* getInstance();


            
    public: GDSliderAnimationBehaviorFactory();
        
    public: GDAnimationBehaviorBase* create();


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_FORM_GDSLIDERANIMATIONBEHAVIORFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_FORM_GDSLIDERANIMATIONBEHAVIORFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDSLIDERANIMATIONBEHAVIORFACTORY_H_COMPLETE
        #if __has_include(<org/allbinary/game/layer/GDAnimationBehaviorBase.h>)
#include <org/allbinary/game/layer/GDAnimationBehaviorBase.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h>)
#include <org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h>
#endif
#if __has_include("org/allbinary/game/layer/form/GDSliderAnimationBehavior.h")
#include "org/allbinary/game/layer/form/GDSliderAnimationBehavior.h"
#endif

        #endif
    
