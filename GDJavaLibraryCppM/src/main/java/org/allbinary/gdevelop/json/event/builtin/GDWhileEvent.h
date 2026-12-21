
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDWHILEEVENT_H
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDWHILEEVENT_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
class GDProjectStrings;

class GDInstruction;
class BasicArrayList;
class BasicArrayListD;
class JSONObject;
class JSONArray;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h"

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDWhileEvent: public GDStandardEvent {

    public: BasicArrayList* whileConditionInstructionList;

    public: bool infiniteLoopWarning= false;

    public: bool justCreatedByTheUser= false;

public: GDWhileEvent(std::string type, JSONObject* jsonObject);


};

            


        #endif //ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDWHILEEVENT_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDWHILEEVENT_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDWHILEEVENT_H_COMPLETE
        #if __has_include(<org/allbinary/gdevelop/json/GDProjectStrings.h>)
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>
#endif

#if __has_include(<org/allbinary/gdevelop/json/event/GDInstruction.h>)
#include <org/allbinary/gdevelop/json/event/GDInstruction.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListD.h>)
#include <org/allbinary/util/BasicArrayListD.h>
#endif
#if __has_include(<org/json/JSONObject.h>)
#include <org/json/JSONObject.h>
#endif
#if __has_include(<org/json/JSONArray.h>)
#include <org/json/JSONArray.h>
#endif
#if __has_include("org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h"
#endif

        #endif
    
