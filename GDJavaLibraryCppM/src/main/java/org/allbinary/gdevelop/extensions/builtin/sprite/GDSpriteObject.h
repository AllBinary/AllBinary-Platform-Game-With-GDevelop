
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDSPRITEOBJECT_H
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDSPRITEOBJECT_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <org/allbinary/gdevelop/json/GDObject.h>
class GDProjectStrings;
class BasicArrayList;
class BasicArrayListD;
class JSONArray;
class JSONObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/gdevelop/extensions/builtin/sprite/GDAnimation.h") && __has_include("GDAnimation.h")
#include "GDAnimation.h"
#else
class GDAnimation;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDSpriteObject: public GDObject {

    private: BasicArrayList* animationList;

public: GDSpriteObject(std::string type, JSONObject* jsonObject);


};

            


        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDSPRITEOBJECT_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDSPRITEOBJECT_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDSPRITEOBJECT_H_COMPLETE
        #if __has_include(<org/allbinary/gdevelop/json/GDObject.h>)
#include <org/allbinary/gdevelop/json/GDObject.h>
#endif
#if __has_include(<org/allbinary/gdevelop/json/GDProjectStrings.h>)
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>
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
#if __has_include("org/allbinary/gdevelop/extensions/builtin/sprite/GDAnimation.h")
#include "org/allbinary/gdevelop/extensions/builtin/sprite/GDAnimation.h"
#endif

        #endif
    
