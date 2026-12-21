
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDLAYOUT_H
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDLAYOUT_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
class GDEvent;
class GDEventFactory;
class BasicColor;
class BasicColorFactory;
class BasicColorUtil;
class CommonStrings;
class StringUtil;
class LogUtil;
class BasicArrayList;
class BasicArrayListD;
class JSONArray;
class JSONObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/gdevelop/json/GDProjectStrings.h") && __has_include("GDProjectStrings.h")
#include "GDProjectStrings.h"
#else
class GDProjectStrings;
#endif
#if !__has_include("org/allbinary/gdevelop/json/GDObjectFactory.h") && __has_include("GDObjectFactory.h")
#include "GDObjectFactory.h"
#else
class GDObjectFactory;
#endif
#if !__has_include("org/allbinary/gdevelop/json/GDInitialInstance.h") && __has_include("GDInitialInstance.h")
#include "GDInitialInstance.h"
#else
class GDInitialInstance;
#endif
#if !__has_include("org/allbinary/gdevelop/json/GDVariable.h") && __has_include("GDVariable.h")
#include "GDVariable.h"
#else
class GDVariable;
#endif
#if !__has_include("org/allbinary/gdevelop/json/GDLayer.h") && __has_include("GDLayer.h")
#include "GDLayer.h"
#else
class GDLayer;
#endif
#if !__has_include("org/allbinary/gdevelop/json/GDBehavior.h") && __has_include("GDBehavior.h")
#include "GDBehavior.h"
#else
class GDBehavior;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDLayout
            : public virtual Object
             {

    /*protected*/ public: LogUtil* logUtil;

    public: std::string name = {};

    public: BasicColor* basicColor = {};

    public: std::string title = {};

    public: bool standardSortMethod= false;

    public: bool stopSoundsOnStartup= false;

    public: bool disableInputWhenNotFocused= false;

    public: BasicArrayList* objectList;

    public: BasicArrayList* initialInstanceList;

    public: BasicArrayList* layerList;

    private: BasicArrayList* variableList;

    public: BasicArrayList* behaviorContentList;

    public: BasicArrayList* eventList;

public: GDLayout(JSONObject* jsonObject);

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDLAYOUT_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_JSON_GDLAYOUT_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDLAYOUT_H_COMPLETE
        #if __has_include(<org/allbinary/gdevelop/json/event/GDEvent.h>)
#include <org/allbinary/gdevelop/json/event/GDEvent.h>
#endif
#if __has_include(<org/allbinary/gdevelop/json/event/builtin/GDEventFactory.h>)
#include <org/allbinary/gdevelop/json/event/builtin/GDEventFactory.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColor.h>)
#include <org/allbinary/graphics/color/BasicColor.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColorFactory.h>)
#include <org/allbinary/graphics/color/BasicColorFactory.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColorUtil.h>)
#include <org/allbinary/graphics/color/BasicColorUtil.h>
#endif
#if __has_include(<org/allbinary/string/CommonStrings.h>)
#include <org/allbinary/string/CommonStrings.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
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
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDObjectFactory.h")
#include "org/allbinary/gdevelop/json/GDObjectFactory.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDInitialInstance.h")
#include "org/allbinary/gdevelop/json/GDInitialInstance.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDVariable.h")
#include "org/allbinary/gdevelop/json/GDVariable.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDLayer.h")
#include "org/allbinary/gdevelop/json/GDLayer.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDBehavior.h")
#include "org/allbinary/gdevelop/json/GDBehavior.h"
#endif

        #endif
    
