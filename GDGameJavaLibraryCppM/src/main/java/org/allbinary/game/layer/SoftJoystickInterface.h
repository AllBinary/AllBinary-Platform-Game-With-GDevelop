
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2025 AllBinary 
                *   
                *  By agreeing to this license you and any business entity you represent are 
                *  legally bound to the AllBinary Open License Version 1 legal agreement. 
                *   
                *  You may obtain the AllBinary Open License Version 1 legal agreement from 
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
                *   
                *  Created By: Travis Berthelot    
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_SOFTJOYSTICKINTERFACE_H
        #define ORG_ALLBINARY_GAME_LAYER_SOFTJOYSTICKINTERFACE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
class GPoint;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class SoftJoystickInterface
            : public virtual Object
             {

    public: virtual void setId(int32_t id) = 0;

    public: virtual int32_t getId() = 0;

    public: virtual void setPoint(GPoint* point) = 0;

    public: virtual GPoint* getPoint() = 0;

    public: virtual void setStickForceX(float stickForceX) = 0;

    public: virtual void setStickForceY(float stickForceY) = 0;

    public: virtual float StickForceX() = 0;

    public: virtual float StickForceY() = 0;

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_SOFTJOYSTICKINTERFACE_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_SOFTJOYSTICKINTERFACE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_SOFTJOYSTICKINTERFACE_H_COMPLETE
        #if __has_include(<org/allbinary/graphics/GPoint.h>)
#include <org/allbinary/graphics/GPoint.h>
#endif

        #endif
    
