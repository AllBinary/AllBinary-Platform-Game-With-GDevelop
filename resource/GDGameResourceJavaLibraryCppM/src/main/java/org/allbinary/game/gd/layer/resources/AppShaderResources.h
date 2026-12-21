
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
        



        #ifndef ORG_ALLBINARY_GAME_GD_LAYER_RESOURCES_APPSHADERRESOURCES_H
        #define ORG_ALLBINARY_GAME_GD_LAYER_RESOURCES_APPSHADERRESOURCES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class AppShaderResources
            : public virtual Object
             {

    private: static AppShaderResources* instance_owner();
    private: static AppShaderResources* instance;

    public: static AppShaderResources* getInstance();


            
    public: AppShaderResources();
        
    public: const std::string LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER = "like2_fixed_pipeline_lighting_vertex_shader_glsl";

    public: const std::string LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER = "like2_fixed_pipeline_lighting_fragment_shader_glsl";

    private: std::vector<std::string> VERTEX_ARRAY;

    private: std::vector<std::string> FRAGMENT_ARRAY;

    public: std::string getVertexShader(int32_t shaderIndex);

    public: std::string getFragmentShader(int32_t shaderIndex);

};

            


        #endif //ORG_ALLBINARY_GAME_GD_LAYER_RESOURCES_APPSHADERRESOURCES_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_GD_LAYER_RESOURCES_APPSHADERRESOURCES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_GD_LAYER_RESOURCES_APPSHADERRESOURCES_H_COMPLETE
        
        #endif
    
