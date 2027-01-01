
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECT_H
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECT_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class PointFactory;
class Rectangle;
class RectangleFactory;
class LogUtil;
class StringUtil;
class BasicArrayList;
class BasicArrayListD;
class JSONArray;
class JSONException;
class JSONObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/gdevelop/json/GDIde.h") && __has_include("GDIde.h")
#include "GDIde.h"
#else
class GDIde;
#endif
#if !__has_include("org/allbinary/gdevelop/json/GDResourcesManager.h") && __has_include("GDResourcesManager.h")
#include "GDResourcesManager.h"
#else
class GDResourcesManager;
#endif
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
#if !__has_include("org/allbinary/gdevelop/json/GDVariable.h") && __has_include("GDVariable.h")
#include "GDVariable.h"
#else
class GDVariable;
#endif
#if !__has_include("org/allbinary/gdevelop/json/GDLayout.h") && __has_include("GDLayout.h")
#include "GDLayout.h"
#else
class GDLayout;
#endif
#if !__has_include("org/allbinary/gdevelop/json/GDExternalLayout.h") && __has_include("GDExternalLayout.h")
#include "GDExternalLayout.h"
#else
class GDExternalLayout;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDProject
            : public virtual Object
             {


            
    public: GDProject();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDProject(JavaBlank javaBlank);
        
    /*protected*/ public: /*final*/JavaFin<LogUtil*> logUtil = {};

    private: const /*final*/std::string LOAD = "load";

    private: const /*final*/std::string OBJECTS = "GDObjects: ";

    private: const /*final*/std::string VARIABLES = "GDVariables: ";

    private: const /*final*/std::string LAYOUTS = "GDLayouts: ";

    private: const /*final*/std::string EXTERNAL_LAYOUT = "GDExternalLayouts: ";

    public: /*final*/JavaFin<GDIde*> gdIde = {};

    public: std::string packageName = {};

    public: std::string name = {};

    public: std::string version = {};

    public: JavaVar<Rectangle*> gameResolutionSize = {};

    public: int32_t maxFPS = {};

    public: int32_t minFPS = {};

    public: bool verticalSyncActivatedByDefault = {};

    public: std::string scaleMode = {};

    public: bool adaptGameResolutionAtRuntime = {};

    public: std::string sizeOnStartupMode = {};

    public: std::string projectUuid = {};

    public: JavaVar<GDResourcesManager*> resourcesManager = {};

    public: /*final*/JavaFin<BasicArrayList*> objectList = {};

    public: /*final*/JavaFin<BasicArrayList*> variableList = {};

    public: /*final*/JavaFin<BasicArrayList*> layoutList = {};

    public: /*final*/JavaFin<BasicArrayList*> externalLayoutList = {};

                //@Throws(JSONException.constructor)
            
    public: virtual void load(JSONObject* gameAsConfiguration);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECT_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECT_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDPROJECT_H_COMPLETE
        #if __has_include(<org/allbinary/graphics/PointFactory.h>)
#include <org/allbinary/graphics/PointFactory.h>
#endif
#if __has_include(<org/allbinary/graphics/Rectangle.h>)
#include <org/allbinary/graphics/Rectangle.h>
#endif
#if __has_include(<org/allbinary/graphics/RectangleFactory.h>)
#include <org/allbinary/graphics/RectangleFactory.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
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
#if __has_include(<org/json/JSONException.h>)
#include <org/json/JSONException.h>
#endif
#if __has_include(<org/json/JSONObject.h>)
#include <org/json/JSONObject.h>
#endif
#if __has_include("org/allbinary/gdevelop/json/GDIde.h")
#include "org/allbinary/gdevelop/json/GDIde.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDResourcesManager.h")
#include "org/allbinary/gdevelop/json/GDResourcesManager.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDObjectFactory.h")
#include "org/allbinary/gdevelop/json/GDObjectFactory.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDVariable.h")
#include "org/allbinary/gdevelop/json/GDVariable.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDLayout.h")
#include "org/allbinary/gdevelop/json/GDLayout.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDExternalLayout.h")
#include "org/allbinary/gdevelop/json/GDExternalLayout.h"
#endif

        #endif
    
