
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASEFACTORY_H
        #define ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASEFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h") && __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#else
class GDAnimationBehaviorBase;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDAnimationBehaviorBaseFactory
            : public virtual Object
             {

    private: static JavaVar<GDAnimationBehaviorBaseFactory*>& instance_owner();
    private: static /*final*/JavaFin<GDAnimationBehaviorBaseFactory*> instance;

    public: static GDAnimationBehaviorBaseFactory* getInstance();


            
    public: GDAnimationBehaviorBaseFactory();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDAnimationBehaviorBaseFactory(JavaBlank javaBlank);
        
    public: virtual GDAnimationBehaviorBase* create();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASEFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASEFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASEFACTORY_H_COMPLETE
        #if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif

        #endif
    
