
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDRESOURCESMANAGER_H
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDRESOURCESMANAGER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class GDResourceFactory;
class CommonStrings;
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

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDResourcesManager
            : public virtual Object
             {

    private: static GDResourcesManager* NULL_GDRESOURCEMANAGER_owner();
    public: static GDResourcesManager* NULL_GDRESOURCEMANAGER;

    /*protected*/ public: LogUtil* logUtil;

    private: const std::string RESOURCES = "GDResources: ";

    public: BasicArrayList* resourceList;

public: GDResourcesManager(JSONObject* jsonObject);

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDRESOURCESMANAGER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_JSON_GDRESOURCESMANAGER_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDRESOURCESMANAGER_H_COMPLETE
        #if __has_include(<org/allbinary/gdevelop/json/resource/GDResourceFactory.h>)
#include <org/allbinary/gdevelop/json/resource/GDResourceFactory.h>
#endif
#if __has_include(<org/allbinary/string/CommonStrings.h>)
#include <org/allbinary/string/CommonStrings.h>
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

        #endif
    
