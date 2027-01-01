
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
        #if __has_include("org/allbinary/game/layer/form/GDForm.h")
#include "org/allbinary/game/layer/form/GDForm.h"
#elif __has_include("GDForm.h")
#include "GDForm.h"
#endif
#if __has_include("org/allbinary/game/layer/form/GDFormInput.h")
#include "org/allbinary/game/layer/form/GDFormInput.h"
#elif __has_include("GDFormInput.h")
#include "GDFormInput.h"
#endif


GDFormInputProcessor::GDFormInputProcessor() : GDFormInputProcessor(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDFormInputProcessor::javaConstruct() -> void {
        }
        
GDFormInputProcessor::GDFormInputProcessor(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDFormInputProcessor::instance_owner() -> JavaVar<GDFormInputProcessor*>& { static JavaOnce<JavaVar<GDFormInputProcessor*>> value; return value.get([](JavaVar<GDFormInputProcessor*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDFormInputProcessor>().get())); }); }
/*final*/JavaFin<GDFormInputProcessor*> GDFormInputProcessor::instance = std::move(GDFormInputProcessor::instance_owner());
auto GDFormInputProcessor::gdForm_owner() -> JavaVar<GDForm*>& { static JavaOnce<JavaVar<GDForm*>> value; return value.get([](JavaVar<GDForm*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDForm>().get())); }); }
/*final*/JavaFin<GDForm*> GDFormInputProcessor::gdForm = std::move(GDFormInputProcessor::gdForm_owner());

    auto GDFormInputProcessor::getInstance() -> GDFormInputProcessor* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto GDFormInputProcessor::append(GDFormInput* gdFormInput) -> void{
}


    auto GDFormInputProcessor::open() -> void{
}


    auto GDFormInputProcessor::close() -> void{
}


    auto GDFormInputProcessor::reset() -> void{
}




        #endif //ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUTPROCESSOR_CPP
