
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDLAYER_H
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDLAYER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Integer.h"
        
class BasicColor;
class BasicColorFactory;
class BasicColorUtil;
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

        
class GDLayer
            : public virtual Object
             {

    public: using JavaTwoStep = void;
    public: explicit GDLayer(JavaBlank javaBlank);
        
    public: /*final*/std::string name = {};

    public: /*final*/bool isVisible = {};

    public: /*final*/bool isLightingLayer = {};

    public: /*final*/bool followBaseLayerCamera = {};

    public: /*final*/JavaFin<BasicColor*> ambientLightBasicColor = {};

    public: /*final*/JavaFin<BasicArrayList*> cameraList = {};

    public: /*final*/JavaFin<BasicArrayList*> effectsList = {};

public: GDLayer(JSONObject* jsonObject);
public: void javaConstruct(JSONObject* jsonObject);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDLAYER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_JSON_GDLAYER_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDLAYER_H_COMPLETE
        #if __has_include(<org/allbinary/graphics/color/BasicColor.h>)
#include <org/allbinary/graphics/color/BasicColor.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColorFactory.h>)
#include <org/allbinary/graphics/color/BasicColorFactory.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColorUtil.h>)
#include <org/allbinary/graphics/color/BasicColorUtil.h>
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
    
