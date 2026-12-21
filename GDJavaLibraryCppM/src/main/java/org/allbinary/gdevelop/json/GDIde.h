
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDIDE_H
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDIDE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class StringUtil;
class JSONArray;
class JSONException;
class JSONObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/gdevelop/json/GDProjectStrings.h") && __has_include("GDProjectStrings.h")
#include "GDProjectStrings.h"
#else
class GDProjectStrings;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDIde
            : public virtual Object
             {


            
    public: GDIde();
        
    public: int32_t major= 0;

    public: int32_t minor= 0;

    public: int32_t build= 0;

    public: int32_t revision= 0;

    public: std::string author;

    public: std::string packageName;

    public: std::string orientation;

    public: bool folderProject= false;

    public: std::string latestCompilationDirectory;

    public: JSONObject* platformSpecificAssets;

    public: JSONObject* loadingScreen;

    public: JSONArray* extensionProperties;

    public: std::string currentPlatformName;

    public: JSONArray* platforms;

    public: JSONArray* objectsGroups;

    public: JSONArray* externalEvents;

    public: JSONArray* eventsFunctionsExtensions;

                //@Throws(JSONException.constructor)
            
    public: void load(JSONObject* gameAsConfiguration);

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDIDE_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_JSON_GDIDE_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDIDE_H_COMPLETE
        #if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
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
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif

        #endif
    
