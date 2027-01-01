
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
        



        #ifndef ORG_ALLBINARY_GAME_GD_LAYER_RESOURCES_APPSHADERRESOURCES_CPP
        #define ORG_ALLBINARY_GAME_GD_LAYER_RESOURCES_APPSHADERRESOURCES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/gd/layer/resources/AppShaderResources.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

AppShaderResources::AppShaderResources() : AppShaderResources(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto AppShaderResources::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
AppShaderResources::AppShaderResources(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto AppShaderResources::instance_owner() -> JavaVar<AppShaderResources*>& { static JavaOnce<JavaVar<AppShaderResources*>> value; return value.get([](JavaVar<AppShaderResources*>& made) { made = (JavaTemps(), javaFresh(JavaNew<AppShaderResources>().get())); }); }
/*final*/JavaFin<AppShaderResources*> AppShaderResources::instance = std::move(AppShaderResources::instance_owner());

    auto AppShaderResources::getInstance() -> AppShaderResources* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto AppShaderResources::getVertexShader(int32_t shaderIndex) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->VERTEX_ARRAY[shaderIndex]);
}


    auto AppShaderResources::getFragmentShader(int32_t shaderIndex) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->FRAGMENT_ARRAY[shaderIndex]);
}


    auto AppShaderResources::javaFields() -> void{
this->VERTEX_ARRAY= 
                                                {
                                                    javaRaw(this->LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER)
                                                };
    
this->FRAGMENT_ARRAY= 
                                                {
                                                    javaRaw(this->LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER)
                                                };
    
}




        #endif //ORG_ALLBINARY_GAME_GD_LAYER_RESOURCES_APPSHADERRESOURCES_CPP
