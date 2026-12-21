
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUTPROCESSOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUTPROCESSOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/form/GDFormInputProcessor.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/form/GDFormInput.h")
#include "org/allbinary/game/layer/form/GDFormInput.h"
#elif __has_include("GDFormInput.h")
#include "GDFormInput.h"
#endif


GDFormInputProcessor::GDFormInputProcessor() {
        }
        auto GDFormInputProcessor::instance_owner() -> GDFormInputProcessor* { static std::unique_ptr<GDFormInputProcessor> value(new GDFormInputProcessor()); return value.get(); }
GDFormInputProcessor* GDFormInputProcessor::instance = nullptr;

    auto GDFormInputProcessor::getInstance() -> GDFormInputProcessor* { return instance_owner(); }


    auto GDFormInputProcessor::append(GDFormInput* gdFormInput) -> void{
}


    auto GDFormInputProcessor::open() -> void{
}


    auto GDFormInputProcessor::close() -> void{
}


    auto GDFormInputProcessor::reset() -> void{
}




        #endif //ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUTPROCESSOR_CPP
