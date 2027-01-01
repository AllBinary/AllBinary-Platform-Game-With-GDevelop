
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTFACTORY_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/event/builtin/GDEventFactory.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>

      
#include <org/allbinary/gdevelop/json/event/GDEvent.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/json/event/builtin/GDEventTypeFactory.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDEventTypeFactory.h"
#elif __has_include("GDEventTypeFactory.h")
#include "GDEventTypeFactory.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDWhileEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDWhileEvent.h"
#elif __has_include("GDWhileEvent.h")
#include "GDWhileEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h"
#elif __has_include("GDStandardEvent.h")
#include "GDStandardEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDRepeatEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDRepeatEvent.h"
#elif __has_include("GDRepeatEvent.h")
#include "GDRepeatEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDLinkEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDLinkEvent.h"
#elif __has_include("GDLinkEvent.h")
#include "GDLinkEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDGroupEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDGroupEvent.h"
#elif __has_include("GDGroupEvent.h")
#include "GDGroupEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDForEachChildVariableEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDForEachChildVariableEvent.h"
#elif __has_include("GDForEachChildVariableEvent.h")
#include "GDForEachChildVariableEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDForEachEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDForEachEvent.h"
#elif __has_include("GDForEachEvent.h")
#include "GDForEachEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDCommentEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDCommentEvent.h"
#elif __has_include("GDCommentEvent.h")
#include "GDCommentEvent.h"
#endif


GDEventFactory::GDEventFactory() : GDEventFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDEventFactory::javaConstruct() -> void {
        }
        
GDEventFactory::GDEventFactory(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDEventFactory::instance_owner() -> JavaVar<GDEventFactory*>& { static JavaOnce<JavaVar<GDEventFactory*>> value; return value.get([](JavaVar<GDEventFactory*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDEventFactory>().get())); }); }
/*final*/JavaFin<GDEventFactory*> GDEventFactory::instance = std::move(GDEventFactory::instance_owner());

    auto GDEventFactory::getInstance() -> GDEventFactory* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto GDEventFactory::create(JSONObject* jsonObject) -> GDEvent*{

    JavaFin<GDProjectStrings*> gdProjectStrings = (JavaTemps(), javaFresh(GDProjectStrings::getInstance()));;
    

    JavaFin<GDEventTypeFactory*> eventTypeFactory = (JavaTemps(), javaFresh(GDEventTypeFactory::getInstance()));;
    

    std::string type = (JavaTemps(), javaHere(jsonObject)->getString(JavaTemps().keep(gdProjectStrings->TYPE)));;
    

                        if((JavaTemps(), JavaObjects::equals("BuiltinCommonInstructions::JsCode", type)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDEvent>(type, jsonObject).get());

                                    }
                                
(JavaTemps(), type= eventTypeFactory->get(type));
    

                        if((JavaTemps(), type == eventTypeFactory->COMMENT))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDCommentEvent>(type, jsonObject).get());

                                    }
                                
                             else 
                        if((JavaTemps(), type == eventTypeFactory->FOR_EACH))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDForEachEvent>(type, jsonObject).get());

                                    }
                                
                             else 
                        if((JavaTemps(), type == eventTypeFactory->FOR_EACH_CHILD))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDForEachChildVariableEvent>(type, jsonObject).get());

                                    }
                                
                             else 
                        if((JavaTemps(), type == eventTypeFactory->GROUP))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDGroupEvent>(type, jsonObject).get());

                                    }
                                
                             else 
                        if((JavaTemps(), type == eventTypeFactory->LINK))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDLinkEvent>(type, jsonObject).get());

                                    }
                                
                             else 
                        if((JavaTemps(), type == eventTypeFactory->REPEAT))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDRepeatEvent>(type, jsonObject).get());

                                    }
                                
                             else 
                        if((JavaTemps(), type == eventTypeFactory->STANDARD))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDStandardEvent>(type, jsonObject).get());

                                    }
                                
                             else 
                        if((JavaTemps(), type == eventTypeFactory->WHILE))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDWhileEvent>(type, jsonObject).get());

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDEvent::NULL_GDEVENT;
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTFACTORY_CPP
