
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONOBJECTLIST_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONOBJECTLIST_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDExtensionObjectList.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layer/GDGameLayerFactory.h>

      
#include <org/allbinary/game/layer/GDWorldImage.h>

      
#include <org/allbinary/game/layer/special/GDConditionWithGroupActions.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/game/layout/GDObjectFactory.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
// Creation bindings for an object-list parameter, including when the live list is empty. 

GDExtensionObjectList::GDExtensionObjectList(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDExtensionObjectList::GDExtensionObjectList(int32_t layout, std::string name, GDObjectFactory* objects, GDGameLayerFactory* layers, BasicArrayList* instances, int32_t width, int32_t height, float scale) : GDExtensionObjectList(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(layout, name, objects, layers, instances, width, height, scale));
        }
        
auto GDExtensionObjectList::javaConstruct(int32_t layout, std::string name, GDObjectFactory* objects, GDGameLayerFactory* layers, BasicArrayList* instances, int32_t width, int32_t height, float scale) -> void
            {
this->layout= layout;
    
this->name= name;
    
this->objects= objects;
    
this->layers= layers;
    
this->instances= instances;
    
this->width= width;
    
this->height= height;
    
this->scale= scale;
    
(JavaTemps(), this->sequence= javaFresh(javaHere(instances)->size()));
    
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionObjectList::createGrid(GDInstructionState* state, int32_t rows, int32_t columns, double x, double y, double rowSpacing, double columnSpacing, std::string batch, std::string layer, int32_t depth) -> void{

    double stepX = this->width +columnSpacing;;
    

    double stepY = this->height +rowSpacing;;
    

    int32_t creation = 0;;
    



        
                        for (
    int32_t row = 0;row < rows; row++)
        {



        
                        for (
    int32_t column = 0;column < columns; column++)
        {

    JavaFin<GDGameLayer*> item = (JavaTemps(), javaFresh(this->create(state, javaNumberCast<int32_t>((x +column *stepX)), javaNumberCast<int32_t>((y +row *stepY)), layer)));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->variables))->set(JavaTemps().keep(item->gdObject), "RowID", row +1));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->variables))->set(JavaTemps().keep(item->gdObject), "ColumnID", column +1));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->variables))->set(JavaTemps().keep(item->gdObject), "CreationID", ++creation));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->variables))->set(JavaTemps().keep(item->gdObject), "BatchID", batch));
    

                        if(depth != 0)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(item->gdObject))->zOrder= javaFresh(javaHere(JavaTemps().keep(item->gdObject))->placementDepthBase +depth));
    
(JavaTemps(), item->moveDXYZ(int32_t(0), int32_t(0), JavaTemps().keep(javaHere(JavaTemps().keep(item->gdObject))->zOrder -item->getZP())));
    
(JavaTemps(), javaHere(state)->updateDepth(javaRaw(item)));
    

                                    }
                                
}

}

}


                //@Throws(Exception.constructor)
            
    auto GDExtensionObjectList::fill(GDInstructionState* state, GDObject* target, double rowSpacing, double columnSpacing, std::string layer, int32_t depth) -> void{

    double stepX = this->width +columnSpacing;;
    

    double stepY = this->height +rowSpacing;;
    

                        if(stepX <= 0 || stepY <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t columns = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(JavaTemps().keep(javaHere(target)->width /javaDivisor(stepX))))));;
    

    int32_t rows = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(JavaTemps().keep(javaHere(target)->height /javaDivisor(stepY))))));;
    



        
                        for (
    int32_t row = 0;row < rows; row++)
        {



        
                        for (
    int32_t column = 0;column < columns; column++)
        {

    JavaFin<GDGameLayer*> item = (JavaTemps(), javaFresh([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(target)->X() +javaNumberCast<int32_t>((column *stepX)))); return this->create(state, std::move(javaOrdered1), JavaTemps().keep(javaHere(target)->Y() +javaNumberCast<int32_t>((row *stepY))), layer); }()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(item->gdObject))->zOrder= javaFresh(javaHere(JavaTemps().keep(item->gdObject))->placementDepthBase +depth));
    
(JavaTemps(), item->moveDXYZ(int32_t(0), int32_t(0), JavaTemps().keep(javaHere(JavaTemps().keep(item->gdObject))->zOrder -item->getZP())));
    
(JavaTemps(), javaHere(state)->updateDepth(javaRaw(item)));
    
}

}

}


                //@Throws(Exception.constructor)
            
    auto GDExtensionObjectList::create(GDInstructionState* state, int32_t x, int32_t y, std::string layer) -> GDGameLayer*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->createSized(state, x, y, layer, javaRaw(this->width), javaRaw(this->height), javaRaw(GDObject::NO_SHARED_FRAME)));;
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionObjectList::createSized(GDInstructionState* state, int32_t x, int32_t y, std::string layer, int32_t width, int32_t height, JavaArray<GDWorldImage*> frame) -> GDGameLayer*{

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(this->objects)->get(width, height, javaRaw(this->name))));;
    
(JavaTemps(), anyType->sharedFrame= frame);
    
(JavaTemps(), anyType->set("", x, y, JavaTemps().keep(javaHere(state)->creationDepth(layer))));
    
(JavaTemps(), anyType->gdLayerName= layer);
    
(JavaTemps(), anyType->placementDepthBase= javaFresh(javaHere(state)->layerDepthOffset(layer)));
    

    JavaFin<GDGameLayer*> instance = (JavaTemps(), javaFresh(javaHere(this->layers)->create(javaRaw(this->layout), JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(javaRaw(this->name)) +JavaString::valueOf("_extension_"))) +JavaString::valueOf(this->sequence++)), javaRaw(anyType), javaRaw(this->scale), javaRaw(this->scale), javaRaw(GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS))));;
    
(JavaTemps(), instance->setAllBinaryGameLayerManager(JavaTemps().keep(javaHere(state)->layerManager)));
    
(JavaTemps(), instance->updateGDObject(int32_t(0)));
    
(JavaTemps(), javaHere(this->instances)->add(javaRaw(instance)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->layerManager))->insert(javaRaw(instance)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(instance);
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONOBJECTLIST_CPP
