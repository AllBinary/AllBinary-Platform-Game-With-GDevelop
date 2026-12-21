
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDGROUPEVENT_H
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDGROUPEVENT_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
class GDProjectStrings;
#include <org/allbinary/gdevelop/json/event/GDEvent.h>
class GDExpression;
class BasicArrayList;
class BasicArrayListD;
class JSONArray;
class JSONObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/gdevelop/json/event/builtin/GDEventFactory.h") && __has_include("GDEventFactory.h")
#include "GDEventFactory.h"
#else
class GDEventFactory;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGroupEvent: public GDEvent {

    public: std::string name = {};

    public: std::string source = {};

    public: int32_t creationTime= 0;

    public: int32_t colorR= 0;

    public: int32_t colorG= 0;

    public: int32_t colorB= 0;

    public: BasicArrayList* parametersExpressionList;

    public: BasicArrayList* eventList;

public: GDGroupEvent(std::string type, JSONObject* jsonObject);


};

            


        #endif //ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDGROUPEVENT_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDGROUPEVENT_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDGROUPEVENT_H_COMPLETE
        #if __has_include(<org/allbinary/gdevelop/json/GDProjectStrings.h>)
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>
#endif
#if __has_include(<org/allbinary/gdevelop/json/event/GDEvent.h>)
#include <org/allbinary/gdevelop/json/event/GDEvent.h>
#endif
#if __has_include(<org/allbinary/gdevelop/json/event/GDExpression.h>)
#include <org/allbinary/gdevelop/json/event/GDExpression.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListD.h>)
#include <org/allbinary/util/BasicArrayListD.h>
#endif
#if __has_include(<org/json/JSONArray.h>)
#include <org/json/JSONArray.h>
#endif
#if __has_include(<org/json/JSONObject.h>)
#include <org/json/JSONObject.h>
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDEventFactory.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDEventFactory.h"
#endif

        #endif
    
