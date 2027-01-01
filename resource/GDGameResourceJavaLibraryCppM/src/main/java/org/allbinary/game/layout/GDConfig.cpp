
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
        

GDConfig::GDConfig() : GDConfig(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDConfig::javaConstruct() -> void {
        }
        
GDConfig::GDConfig(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDConfig::instance_owner() -> JavaVar<GDConfig*>& { static JavaOnce<JavaVar<GDConfig*>> value; return value.get([](JavaVar<GDConfig*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDConfig>().get())); }); }
/*final*/JavaFin<GDConfig*> GDConfig::instance = std::move(GDConfig::instance_owner());

    auto GDConfig::getInstance() -> GDConfig* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto GDConfig::getScale() -> float{

                        if((JavaTemps(), AndroidUtil::isAndroid()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0.75f;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 1.0f;

                        }
                            
}


    auto GDConfig::getScale2() -> float{

                        if((JavaTemps(), AndroidUtil::isAndroid()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0.75f;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 2.0f;

                        }
                            
}


    auto GDConfig::getInverseScale() -> float{

                        if((JavaTemps(), AndroidUtil::isAndroid()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 1.0f;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0.75f;

                        }
                            
}


    auto GDConfig::getScaleHack() -> int32_t{

                        if((JavaTemps(), SWTUtil::isSWT || AndroidUtil::isAndroid()))
                        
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

                        if((JavaTemps(), AndroidUtil::isAndroid()))
                        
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

                        if((JavaTemps(), AndroidUtil::isAndroid()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return androidScale;

                                    }
                                
                        else {
                            
                        if((JavaTemps(), J2MEUtil::isHTML()))
                        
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


    auto GDConfig::setFingerControls(bool fingerControls) -> void{
this->fingerControls= fingerControls;
    
}


    auto GDConfig::isFingerControls() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->fingerControls;
}


    auto GDConfig::setExactText(bool exactText) -> void{
this->exactText= exactText;
    
}


    auto GDConfig::getTextScale(float layoutScale) -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->exactText
                        ?
                                1.0f
                                :

                            this->getScaleThreed(layoutScale));;
}


    auto GDConfig::getScaleThreed(float layoutScale) -> float{

    JavaFin<Features*> features = (JavaTemps(), javaFresh(Features::getInstance()));;
    

    JavaFin<OpenGLFeatureFactory*> openGLFeatureFactory = (JavaTemps(), javaFresh(OpenGLFeatureFactory::getInstance()));;
    

    bool isThreed = false;;
    

                        if((JavaTemps(), features->isFeature(JavaTemps().keep(openGLFeatureFactory->OPENGL_2D_AND_3D)) || features->isFeature(JavaTemps().keep(openGLFeatureFactory->OPENGL_3D))))
                        
                                    {
                                    isThreed= true;
    

                                    }
                                

                        if((JavaTemps(), AndroidUtil::isAndroid() && isThreed))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return layoutScale;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 1.0f;

                        }
                            
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDCONFIG_CPP
