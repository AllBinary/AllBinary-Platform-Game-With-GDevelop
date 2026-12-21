
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERFACTORY_CPP
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/RuntimeException.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDParameterFactory::GDParameterFactory() {
        }
        auto GDParameterFactory::instance_owner() -> GDParameterFactory* { static std::unique_ptr<GDParameterFactory> value(new GDParameterFactory()); return value.get(); }
GDParameterFactory* GDParameterFactory::instance = nullptr;

    auto GDParameterFactory::getInstance() -> GDParameterFactory* { return instance_owner(); }


    auto GDParameterFactory::get(std::string parameterType) -> std::string{

                        if(parameterType.compare(this->OBJECT) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->OBJECT;

                                    }
                                
                             else 
                        if(parameterType.compare(this->OBJECT_PTR) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->OBJECT_PTR;

                                    }
                                
                             else 
                        if(parameterType.compare(this->OBJECT_LIST) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->OBJECT_LIST;

                                    }
                                
                             else 
                        if(parameterType.compare(this->OBJECT_LIST_WITHOUT_PICKING) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->OBJECT_LIST_WITHOUT_PICKING;

                                    }
                                
                             else 
                        if(parameterType.compare(this->BEHAVIOR) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->BEHAVIOR;

                                    }
                                
                             else 
                        if(parameterType.compare(this->NUMBER) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->NUMBER;

                                    }
                                
                             else 
                        if(parameterType.compare(this->EXPRESSION) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->EXPRESSION;

                                    }
                                
                             else 
                        if(parameterType.compare(this->CAMERA) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->CAMERA;

                                    }
                                
                             else 
                        if(parameterType.compare(this->FORCE_MULTIPLIER) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->FORCE_MULTIPLIER;

                                    }
                                
                             else 
                        if(parameterType.compare(this->STRING) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->STRING;

                                    }
                                
                             else 
                        if(parameterType.compare(this->LAYER) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->LAYER;

                                    }
                                
                             else 
                        if(parameterType.compare(this->COLOR) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->COLOR;

                                    }
                                
                             else 
                        if(parameterType.compare(this->FILE) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->FILE;

                                    }
                                
                             else 
                        if(parameterType.compare(this->JOY_AXIS) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->JOY_AXIS;

                                    }
                                
                             else 
                        if(parameterType.compare(this->STRING_WITH_SELECTOR) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->STRING_WITH_SELECTOR;

                                    }
                                
                             else 
                        if(parameterType.compare(this->SCENE_NAME) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->SCENE_NAME;

                                    }
                                
                             else 
                        if(parameterType.compare(this->OBJECT_POINT_NAME) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->OBJECT_POINT_NAME;

                                    }
                                
                             else 
                        if(parameterType.compare(this->OBJECT_ANIMATION_NAME) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->OBJECT_ANIMATION_NAME;

                                    }
                                
                             else 
                        if(parameterType.compare(this->VARIABLE) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->VARIABLE;

                                    }
                                
                             else 
                        if(parameterType.compare(this->OBJECT_VAR) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->OBJECT_VAR;

                                    }
                                
                             else 
                        if(parameterType.compare(this->GLOBAL_VAR) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->GLOBAL_VAR;

                                    }
                                
                             else 
                        if(parameterType.compare(this->SCENE_VAR) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->SCENE_VAR;

                                    }
                                
                             else 
                        if(parameterType.compare(this->RELATIONAL_OPERATOR) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->RELATIONAL_OPERATOR;

                                    }
                                
                        else {
                            


                            throw RuntimeException();
                    

                        }
                            
}


    auto GDParameterFactory::isObject(std::string parameterType) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return parameterType == this->OBJECT || parameterType == this->OBJECT_PTR || parameterType == this->OBJECT_LIST || parameterType == this->OBJECT_LIST_WITHOUT_PICKING;
}


    auto GDParameterFactory::isBehavior(std::string parameterType) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return parameterType == this->BEHAVIOR;
}


    auto GDParameterFactory::isExpression(std::string type, std::string parameterType) -> bool{

                        if(type == this->NUMBER)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return parameterType == this->EXPRESSION || parameterType == this->CAMERA || parameterType == this->FORCE_MULTIPLIER;

                                    }
                                
                             else 
                        if(type == "string")
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return parameterType == this->STRING || parameterType == this->LAYER || parameterType == this->COLOR || parameterType == this->FILE || parameterType == this->JOY_AXIS || parameterType == this->STRING_WITH_SELECTOR || parameterType == this->SCENE_NAME || parameterType == this->OBJECT_POINT_NAME || parameterType == this->OBJECT_ANIMATION_NAME;

                                    }
                                
                             else 
                        if(type == this->VARIABLE)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return parameterType == this->OBJECT_VAR || parameterType == this->GLOBAL_VAR || parameterType == this->SCENE_VAR;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}




        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERFACTORY_CPP
