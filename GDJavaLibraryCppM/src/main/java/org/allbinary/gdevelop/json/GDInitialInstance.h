
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDINITIALINSTANCE_H
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDINITIALINSTANCE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Double.h"
        
template<typename T1, typename T2> class ABHashMap;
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
#if !__has_include("org/allbinary/gdevelop/json/GDVariable.h") && __has_include("GDVariable.h")
#include "GDVariable.h"
#else
class GDVariable;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDInitialInstance
            : public virtual Object
             {

    public: using JavaTwoStep = void;
    public: explicit GDInitialInstance(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<ABHashMap<std::string, double>*> numberPropertiesMap = {};

    public: /*final*/JavaFin<ABHashMap<std::string, std::string>*> stringPropertiesMap = {};

    public: /*final*/std::string name = {};

    public: /*final*/double x = {};

    public: /*final*/double y = {};

    public: /*final*/double angle = {};

    public: /*final*/int32_t zOrder = {};

    public: /*final*/std::string layer = {};

    public: /*final*/bool personalizedSize = {};

    public: /*final*/double width = {};

    public: /*final*/double height = {};

    public: /*final*/JavaFin<BasicArrayList*> initialVariableList = {};

    public: /*final*/std::string persistentUuid = {};

public: GDInitialInstance(JSONObject* jsonObject);
public: void javaConstruct(JSONObject* jsonObject);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDINITIALINSTANCE_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_JSON_GDINITIALINSTANCE_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDINITIALINSTANCE_H_COMPLETE
        #if __has_include(<org/allbinary/util/ABHashMap.h>)
#include <org/allbinary/util/ABHashMap.h>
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
#if __has_include("org/allbinary/gdevelop/json/GDVariable.h")
#include "org/allbinary/gdevelop/json/GDVariable.h"
#endif

        #endif
    
