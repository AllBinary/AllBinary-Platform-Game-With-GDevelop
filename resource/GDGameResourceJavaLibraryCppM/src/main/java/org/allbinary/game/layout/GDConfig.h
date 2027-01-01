
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2026 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDCONFIG_H
        #define ORG_ALLBINARY_GAME_LAYOUT_GDCONFIG_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
class AndroidUtil;
class J2MEUtil;
class Features;
class SWTUtil;
class OpenGLFeatureFactory;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDConfig
            : public virtual Object
             {

    private: static JavaVar<GDConfig*>& instance_owner();
    private: static /*final*/JavaFin<GDConfig*> instance;

    public: static GDConfig* getInstance();


            
    public: GDConfig();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDConfig(JavaBlank javaBlank);
        
    public: virtual float getScale();

    public: virtual float getScale2();

    public: virtual float getInverseScale();

    public: virtual int32_t getScaleHack();

    public: virtual float getFontScale(float fontSize);

    public: virtual float getGameScale(float androidScale, float htmlScale, float j2seScale);

    private: bool fingerControls = {};

    public: virtual void setFingerControls(bool fingerControls);

    public: virtual bool isFingerControls();

    private: bool exactText = {};

    public: virtual void setExactText(bool exactText);

    public: virtual float getTextScale(float layoutScale);

    public: virtual float getScaleThreed(float layoutScale);

};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDCONFIG_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_GDCONFIG_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_GDCONFIG_H_COMPLETE
        #if __has_include(<org/allbinary/AndroidUtil.h>)
#include <org/allbinary/AndroidUtil.h>
#endif
#if __has_include(<org/allbinary/J2MEUtil.h>)
#include <org/allbinary/J2MEUtil.h>
#endif
#if __has_include(<org/allbinary/game/configuration/feature/Features.h>)
#include <org/allbinary/game/configuration/feature/Features.h>
#endif
#if __has_include(<org/allbinary/game/layer/SWTUtil.h>)
#include <org/allbinary/game/layer/SWTUtil.h>
#endif
#if __has_include(<org/allbinary/graphics/opengles/OpenGLFeatureFactory.h>)
#include <org/allbinary/graphics/opengles/OpenGLFeatureFactory.h>
#endif

        #endif
    
