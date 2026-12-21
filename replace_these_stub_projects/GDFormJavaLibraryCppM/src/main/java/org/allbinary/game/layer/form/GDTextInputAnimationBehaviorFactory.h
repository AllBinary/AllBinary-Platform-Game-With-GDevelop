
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIORFACTORY_H
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIORFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
class GDAnimationBehaviorBase;
#include <org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h>
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/form/GDTextInputAnimationBehavior.h") && __has_include("GDTextInputAnimationBehavior.h")
#include "GDTextInputAnimationBehavior.h"
#else
class GDTextInputAnimationBehavior;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDTextInputAnimationBehaviorFactory: public GDAnimationBehaviorBaseFactory {

    private: static GDTextInputAnimationBehaviorFactory* instance_owner();
    private: static GDTextInputAnimationBehaviorFactory* instance;

    public: static GDTextInputAnimationBehaviorFactory* getInstance();


            
    public: GDTextInputAnimationBehaviorFactory();
        
    public: GDAnimationBehaviorBase* create();


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIORFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIORFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIORFACTORY_H_COMPLETE
        #if __has_include(<org/allbinary/game/layer/GDAnimationBehaviorBase.h>)
#include <org/allbinary/game/layer/GDAnimationBehaviorBase.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h>)
#include <org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h>
#endif
#if __has_include("org/allbinary/game/layer/form/GDTextInputAnimationBehavior.h")
#include "org/allbinary/game/layer/form/GDTextInputAnimationBehavior.h"
#endif

        #endif
    
