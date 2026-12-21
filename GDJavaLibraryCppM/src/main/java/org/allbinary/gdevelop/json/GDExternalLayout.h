
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDEXTERNALLAYOUT_H
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDEXTERNALLAYOUT_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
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
#if !__has_include("org/allbinary/gdevelop/json/GDInitialInstance.h") && __has_include("GDInitialInstance.h")
#include "GDInitialInstance.h"
#else
class GDInitialInstance;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDExternalLayout
            : public virtual Object
             {

    public: std::string name = {};

    public: BasicArrayList* initialInstanceList;

    public: std::string associatedLayout = {};

public: GDExternalLayout(JSONObject* jsonObject);

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDEXTERNALLAYOUT_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_JSON_GDEXTERNALLAYOUT_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDEXTERNALLAYOUT_H_COMPLETE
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
#if __has_include("org/allbinary/gdevelop/json/GDInitialInstance.h")
#include "org/allbinary/gdevelop/json/GDInitialInstance.h"
#endif

        #endif
    
