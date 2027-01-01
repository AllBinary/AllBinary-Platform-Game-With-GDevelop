
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONOBJECTLIST_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONOBJECTLIST_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
class GDGameLayer;
class GDGameLayerFactory;
class GDWorldImage;
class GDConditionWithGroupActions;
class GDObject;
class GDObjectFactory;
class BasicArrayList;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDInstructionState.h") && __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#else
class GDInstructionState;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Creation bindings for an object-list parameter, including when the live list is empty. 
class GDExtensionObjectList
            : public virtual Object
             {

    public: using JavaTwoStep = void;
    public: explicit GDExtensionObjectList(JavaBlank javaBlank);
        
    private: /*final*/int32_t layout = {};

    private: /*final*/std::string name = {};

    private: /*final*/JavaFin<GDObjectFactory*> objects = {};

    private: /*final*/JavaFin<GDGameLayerFactory*> layers = {};

    private: /*final*/int32_t width = {};

    private: /*final*/int32_t height = {};

    private: /*final*/float scale = {};

    public: /*final*/JavaFin<BasicArrayList*> instances = {};

    private: int32_t sequence = {};

public: GDExtensionObjectList(int32_t layout, std::string name, GDObjectFactory* objects, GDGameLayerFactory* layers, BasicArrayList* instances, int32_t width, int32_t height, float scale);
public: void javaConstruct(int32_t layout, std::string name, GDObjectFactory* objects, GDGameLayerFactory* layers, BasicArrayList* instances, int32_t width, int32_t height, float scale);

                //@Throws(Exception.constructor)
            
    public: void createGrid(GDInstructionState* state, int32_t rows, int32_t columns, double x, double y, double rowSpacing, double columnSpacing, std::string batch, std::string layer, int32_t depth);

                //@Throws(Exception.constructor)
            
    public: void fill(GDInstructionState* state, GDObject* target, double rowSpacing, double columnSpacing, std::string layer, int32_t depth);

                //@Throws(Exception.constructor)
            
    public: GDGameLayer* create(GDInstructionState* state, int32_t x, int32_t y, std::string layer);

                //@Throws(Exception.constructor)
            
    public: GDGameLayer* createSized(GDInstructionState* state, int32_t x, int32_t y, std::string layer, int32_t width, int32_t height, JavaArray<GDWorldImage*> frame);
    public: //array parameters by reference: temporaries

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONOBJECTLIST_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONOBJECTLIST_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONOBJECTLIST_H_COMPLETE
        #if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayerFactory.h>)
#include <org/allbinary/game/layer/GDGameLayerFactory.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDWorldImage.h>)
#include <org/allbinary/game/layer/GDWorldImage.h>
#endif
#if __has_include(<org/allbinary/game/layer/special/GDConditionWithGroupActions.h>)
#include <org/allbinary/game/layer/special/GDConditionWithGroupActions.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObjectFactory.h>)
#include <org/allbinary/game/layout/GDObjectFactory.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif

        #endif
    
