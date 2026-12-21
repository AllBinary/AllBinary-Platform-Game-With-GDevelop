
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDLINKEVENT_H
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDLINKEVENT_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
class GDProjectStrings;
#include <org/allbinary/gdevelop/json/event/GDEvent.h>
class CommonStrings;
class LogUtil;
class StringUtil;
class JSONObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/gdevelop/json/event/builtin/GDIncludeConfigFactory.h") && __has_include("GDIncludeConfigFactory.h")
#include "GDIncludeConfigFactory.h"
#else
class GDIncludeConfigFactory;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDLinkEvent: public GDEvent {

    /*protected*/ public: LogUtil* logUtil;

    public: std::string target = {};

    public: int32_t includeConfig= 0;

    public: std::string eventsGroupName = {};

    public: int32_t includeStart= 0;

    public: int32_t includeEnd= 0;

    public: bool linkWasInvalid= false;

public: GDLinkEvent(std::string type, JSONObject* jsonObject);


};

            


        #endif //ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDLINKEVENT_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDLINKEVENT_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDLINKEVENT_H_COMPLETE
        #if __has_include(<org/allbinary/gdevelop/json/GDProjectStrings.h>)
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>
#endif
#if __has_include(<org/allbinary/gdevelop/json/event/GDEvent.h>)
#include <org/allbinary/gdevelop/json/event/GDEvent.h>
#endif
#if __has_include(<org/allbinary/string/CommonStrings.h>)
#include <org/allbinary/string/CommonStrings.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
#endif
#if __has_include(<org/json/JSONObject.h>)
#include <org/json/JSONObject.h>
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDIncludeConfigFactory.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDIncludeConfigFactory.h"
#endif

        #endif
    
