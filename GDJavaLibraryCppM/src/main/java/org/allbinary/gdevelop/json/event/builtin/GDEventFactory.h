
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTFACTORY_H
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class GDProjectStrings;
class GDEvent;
class JSONObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/gdevelop/json/event/builtin/GDEventTypeFactory.h") && __has_include("GDEventTypeFactory.h")
#include "GDEventTypeFactory.h"
#else
class GDEventTypeFactory;
#endif
#if !__has_include("org/allbinary/gdevelop/json/event/builtin/GDWhileEvent.h") && __has_include("GDWhileEvent.h")
#include "GDWhileEvent.h"
#else
class GDWhileEvent;
#endif
#if !__has_include("org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h") && __has_include("GDStandardEvent.h")
#include "GDStandardEvent.h"
#else
class GDStandardEvent;
#endif
#if !__has_include("org/allbinary/gdevelop/json/event/builtin/GDRepeatEvent.h") && __has_include("GDRepeatEvent.h")
#include "GDRepeatEvent.h"
#else
class GDRepeatEvent;
#endif
#if !__has_include("org/allbinary/gdevelop/json/event/builtin/GDLinkEvent.h") && __has_include("GDLinkEvent.h")
#include "GDLinkEvent.h"
#else
class GDLinkEvent;
#endif
#if !__has_include("org/allbinary/gdevelop/json/event/builtin/GDGroupEvent.h") && __has_include("GDGroupEvent.h")
#include "GDGroupEvent.h"
#else
class GDGroupEvent;
#endif
#if !__has_include("org/allbinary/gdevelop/json/event/builtin/GDForEachChildVariableEvent.h") && __has_include("GDForEachChildVariableEvent.h")
#include "GDForEachChildVariableEvent.h"
#else
class GDForEachChildVariableEvent;
#endif
#if !__has_include("org/allbinary/gdevelop/json/event/builtin/GDForEachEvent.h") && __has_include("GDForEachEvent.h")
#include "GDForEachEvent.h"
#else
class GDForEachEvent;
#endif
#if !__has_include("org/allbinary/gdevelop/json/event/builtin/GDCommentEvent.h") && __has_include("GDCommentEvent.h")
#include "GDCommentEvent.h"
#else
class GDCommentEvent;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDEventFactory
            : public virtual Object
             {

    private: static JavaVar<GDEventFactory*>& instance_owner();
    private: static /*final*/JavaFin<GDEventFactory*> instance;

    public: static GDEventFactory* getInstance();


            
    public: GDEventFactory();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDEventFactory(JavaBlank javaBlank);
        
    public: virtual GDEvent* create(JSONObject* jsonObject);

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDEVENTFACTORY_H_COMPLETE
        #if __has_include(<org/allbinary/gdevelop/json/GDProjectStrings.h>)
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>
#endif
#if __has_include(<org/allbinary/gdevelop/json/event/GDEvent.h>)
#include <org/allbinary/gdevelop/json/event/GDEvent.h>
#endif
#if __has_include(<org/json/JSONObject.h>)
#include <org/json/JSONObject.h>
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDEventTypeFactory.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDEventTypeFactory.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDWhileEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDWhileEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDRepeatEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDRepeatEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDLinkEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDLinkEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDGroupEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDGroupEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDForEachChildVariableEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDForEachChildVariableEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDForEachEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDForEachEvent.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDCommentEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDCommentEvent.h"
#endif

        #endif
    
