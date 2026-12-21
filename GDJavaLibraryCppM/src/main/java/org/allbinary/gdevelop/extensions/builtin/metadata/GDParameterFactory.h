
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERFACTORY_H
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/RuntimeException.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDParameterFactory
            : public virtual Object
             {

    private: static GDParameterFactory* instance_owner();
    private: static GDParameterFactory* instance;

    public: static GDParameterFactory* getInstance();


            
    public: GDParameterFactory();
        
    public: const std::string OBJECT = "anyType";

    public: const std::string OBJECT_PTR = "objectPtr";

    public: const std::string OBJECT_LIST = "objectList";

    public: const std::string OBJECT_LIST_WITHOUT_PICKING = "objectListWithoutPicking";

    public: const std::string BEHAVIOR = "behavior";

    public: const std::string NUMBER = "number";

    public: const std::string EXPRESSION = "expression";

    public: const std::string CAMERA = "camera";

    public: const std::string FORCE_MULTIPLIER = "forceMultiplier";

    public: const std::string STRING = "string";

    public: const std::string LAYER = "layer";

    public: const std::string COLOR = "color";

    public: const std::string FILE = "file";

    public: const std::string JOY_AXIS = "joyaxis";

    public: const std::string STRING_WITH_SELECTOR = "stringWithSelector";

    public: const std::string SCENE_NAME = "sceneName";

    public: const std::string OBJECT_POINT_NAME = "objectPointName";

    public: const std::string OBJECT_ANIMATION_NAME = "objectAnimationName";

    public: const std::string VARIABLE = "variable";

    public: const std::string OBJECT_VAR = "objectvar";

    public: const std::string GLOBAL_VAR = "globalvar";

    public: const std::string SCENE_VAR = "scenevar";

    public: const std::string RELATIONAL_OPERATOR = "relationalOperator";

    public: const std::string OPERATOR = "operator";

    public: const std::string TRUE_OR_FALSE = "trueorfale";

    public: const std::string YES_OR_NO = "yesorno";

    public: std::string get(std::string parameterType);

    public: bool isObject(std::string parameterType);

    public: bool isBehavior(std::string parameterType);

    public: bool isExpression(std::string type, std::string parameterType);

};

            


        #endif //ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERFACTORY_H_COMPLETE
        
        #endif
    
