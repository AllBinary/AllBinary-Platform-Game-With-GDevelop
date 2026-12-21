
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
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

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


GDEventFactory::GDEventFactory() {
        }
        auto GDEventFactory::instance_owner() -> GDEventFactory* { static std::unique_ptr<GDEventFactory> value(new GDEventFactory()); return value.get(); }
GDEventFactory* GDEventFactory::instance = nullptr;

    auto GDEventFactory::getInstance() -> GDEventFactory* { return instance_owner(); }


    auto GDEventFactory::create(JSONObject* jsonObject) -> GDEvent*{

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    

    GDEventTypeFactory* eventTypeFactory = GDEventTypeFactory::getInstance();;
    

    std::string type = jsonObject->getString(gdProjectStrings->TYPE);;
    
type= eventTypeFactory->get(type);
    

                        if(type == eventTypeFactory->COMMENT)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDCommentEvent(type, jsonObject);

                                    }
                                
                             else 
                        if(type == eventTypeFactory->FOR_EACH)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDForEachEvent(type, jsonObject);

                                    }
                                
                             else 
                        if(type == eventTypeFactory->FOR_EACH_CHILD)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDForEachChildVariableEvent(type, jsonObject);

                                    }
                                
                             else 
                        if(type == eventTypeFactory->GROUP)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDGroupEvent(type, jsonObject);

                                    }
                                
                             else 
                        if(type == eventTypeFactory->LINK)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDLinkEvent(type, jsonObject);

                                    }
                                
                             else 
                        if(type == eventTypeFactory->REPEAT)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDRepeatEvent(type, jsonObject);

                                    }
                                
                             else 
                        if(type == eventTypeFactory->STANDARD)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDStandardEvent(type, jsonObject);

                                    }
                                
                             else 
                        if(type == eventTypeFactory->WHILE)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDWhileEvent(type, jsonObject);

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDEvent::NULL_GDEVENT;
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTFACTORY_CPP
