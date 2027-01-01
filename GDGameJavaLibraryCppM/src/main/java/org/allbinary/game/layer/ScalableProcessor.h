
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_SCALABLEPROCESSOR_H
        #define ORG_ALLBINARY_GAME_LAYER_SCALABLEPROCESSOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
class IndexedAnimation;
class GDObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/layer/ScalableBaseProcessor.h"
#if !__has_include("org/allbinary/game/layer/GDGameLayer.h") && __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#else
class GDGameLayer;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class ScalableProcessor: public ScalableBaseProcessor {

    private: static JavaVar<ScalableProcessor*>& instance_owner();
    private: static /*final*/JavaFin<ScalableProcessor*> instance;

    public: static ScalableProcessor* getInstance();


            
    public: ScalableProcessor();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit ScalableProcessor(JavaBlank javaBlank);
        
    public: virtual void process(GDGameLayer* gameLayer, IndexedAnimation* initIndexedAnimationInterface);


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_SCALABLEPROCESSOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_SCALABLEPROCESSOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_SCALABLEPROCESSOR_H_COMPLETE
        #if __has_include(<org/allbinary/animation/IndexedAnimation.h>)
#include <org/allbinary/animation/IndexedAnimation.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include("org/allbinary/game/layer/ScalableBaseProcessor.h")
#include "org/allbinary/game/layer/ScalableBaseProcessor.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif

        #endif
    
