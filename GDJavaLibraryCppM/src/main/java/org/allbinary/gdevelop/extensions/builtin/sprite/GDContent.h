
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDCONTENT_H
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDCONTENT_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Double.h"
        
class GDProjectStrings;
class BasicArrayList;
class BasicArrayListD;
class JSONObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDContent
            : public virtual Object
             {

    public: using JavaTwoStep = void;
    public: explicit GDContent(JavaBlank javaBlank);
        
    public: /*final*/std::string tilemapJsonFile = {};

    public: /*final*/std::string tilesetJsonFile = {};

    public: /*final*/std::string tilemapAtlasImage = {};

    public: /*final*/std::string displayMode = {};

    public: /*final*/int32_t layerIndex = {};

    public: /*final*/int32_t levelIndex = {};

    public: /*final*/JavaFin<Object*> animationSpeedScale = {};

    public: /*final*/JavaFin<Object*> animationFps = {};

    public: /*final*/JavaFin<BasicArrayList*> directionList = {};

public: GDContent(JSONObject* jsonObject);
public: void javaConstruct(JSONObject* jsonObject);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDCONTENT_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDCONTENT_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDCONTENT_H_COMPLETE
        #if __has_include(<org/allbinary/gdevelop/json/GDProjectStrings.h>)
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>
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

        #endif
    
