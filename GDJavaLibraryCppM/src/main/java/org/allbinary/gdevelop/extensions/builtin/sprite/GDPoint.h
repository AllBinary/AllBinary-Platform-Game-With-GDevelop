
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDPOINT_H
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDPOINT_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class GDProjectStrings;
class LogUtil;
class JSONObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDPoint
            : public virtual Object
             {

    /*protected*/ public: LogUtil* logUtil;

    public: std::string name = {};

    public: bool automatic= false;

    public: int32_t x= 0;

    public: int32_t y= 0;

public: GDPoint(JSONObject* jsonObject);

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDPOINT_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDPOINT_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_SPRITE_GDPOINT_H_COMPLETE
        #if __has_include(<org/allbinary/gdevelop/json/GDProjectStrings.h>)
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include(<org/json/JSONObject.h>)
#include <org/json/JSONObject.h>
#endif

        #endif
    
