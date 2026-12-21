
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDCONFIG_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_GDCONFIG_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/GDConfig.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/AndroidUtil.h>

      
#include <org/allbinary/J2MEUtil.h>

      
#include <org/allbinary/game/configuration/feature/Features.h>

      
#include <org/allbinary/game/layer/SWTUtil.h>

      
#include <org/allbinary/graphics/opengles/OpenGLFeatureFactory.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDConfig::GDConfig() {
        }
        auto GDConfig::instance_owner() -> GDConfig* { static std::unique_ptr<GDConfig> value(new GDConfig()); return value.get(); }
GDConfig* GDConfig::instance = nullptr;

    auto GDConfig::getInstance() -> GDConfig* { return instance_owner(); }


    auto GDConfig::getScale() -> float{

                        if(AndroidUtil::isAndroid())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0.75;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 1.0;

                        }
                            
}


    auto GDConfig::getScale2() -> float{

                        if(AndroidUtil::isAndroid())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0.75;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 2.0;

                        }
                            
}


    auto GDConfig::getInverseScale() -> float{

                        if(AndroidUtil::isAndroid())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 1.0;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0.75;

                        }
                            
}


    auto GDConfig::getScaleHack() -> int32_t{

                        if(SWTUtil::isSWT || AndroidUtil::isAndroid())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 2;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 3;

                        }
                            
}


    auto GDConfig::getFontScale(float fontSize) -> float{

                        if(AndroidUtil::isAndroid())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return fontSize;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return fontSize /2;

                        }
                            
}


    auto GDConfig::getGameScale(float androidScale, float htmlScale, float j2seScale) -> float{

                        if(AndroidUtil::isAndroid())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return androidScale;

                                    }
                                
                        else {
                            
                        if(J2MEUtil::isHTML())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return htmlScale;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return j2seScale;

                        }
                            

                        }
                            
}


    auto GDConfig::getScaleThreed(float layoutScale) -> float{

    Features* features = Features::getInstance();;
    

    OpenGLFeatureFactory* openGLFeatureFactory = OpenGLFeatureFactory::getInstance();;
    

    bool isThreed = false;;
    

                        if(features->isFeature(openGLFeatureFactory->OPENGL_2D_AND_3D) || features->isFeature(openGLFeatureFactory->OPENGL_3D))
                        
                                    {
                                    isThreed= true;
    

                                    }
                                

                        if(AndroidUtil::isAndroid() && isThreed)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return layoutScale;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 1.0;

                        }
                            
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDCONFIG_CPP
