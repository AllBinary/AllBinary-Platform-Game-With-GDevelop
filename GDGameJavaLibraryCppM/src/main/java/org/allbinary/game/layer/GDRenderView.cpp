
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDRENDERVIEW_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDRENDERVIEW_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDRenderView.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/game/canvas/GDProjectEditor.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/AllBinaryGameLayerManager.h")
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#elif __has_include("AllBinaryGameLayerManager.h")
#include "AllBinaryGameLayerManager.h"
#endif
#if __has_include("org/allbinary/game/layer/GDCameraProjection.h")
#include "org/allbinary/game/layer/GDCameraProjection.h"
#elif __has_include("GDCameraProjection.h")
#include "GDCameraProjection.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif
// Render a camera snapshot into the bounds of an existing sprite at its own draw order. 

GDRenderView::GDRenderView() : GDRenderView(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDRenderView::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDRenderView::GDRenderView(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDRenderView::EMPTY_owner() -> JavaVar<GDRenderView*>& { static JavaOnce<JavaVar<GDRenderView*>> value; return value.get([](JavaVar<GDRenderView*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDRenderView>().get())); }); }
/*final*/JavaFin<GDRenderView*> GDRenderView::EMPTY = std::move(GDRenderView::EMPTY_owner());

    auto GDRenderView::showProject(std::string part, int32_t width, int32_t height) -> void{
this->width= width;
    
this->height= height;
    
this->projectPart= part;
    
}


    auto GDRenderView::capture(AllBinaryGameLayerManager* layers, int32_t left, int32_t top, int32_t width, int32_t height, std::string excluded) -> void{
this->layers= layers;
    
this->left= left;
    
this->top= top;
    
this->width= width;
    
this->height= height;
    
this->excluded= excluded;
    
}


                //@Throws(Exception.constructor)
            
    auto GDRenderView::paint(Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height) -> bool{

                        if((JavaTemps(), JavaString::length(javaRaw(this->projectPart)) > 0))
                        
                                    {
                                    
    int32_t color = (JavaTemps(), javaHere(graphics)->getColor());;
    
(JavaTemps(), javaHere(JavaTemps().keep(GDProjectEditor::getInstance()))->paintPart(graphics, javaRaw(this->projectPart), x, y, javaRaw(this->width), javaRaw(this->height)));
    
(JavaTemps(), javaHere(graphics)->setColor(color));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if(this->width <= 0 || this->height <= 0 || width <= 0 || height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    int32_t clipX = (JavaTemps(), javaHere(graphics)->getClipX());;
    

    int32_t clipY = (JavaTemps(), javaHere(graphics)->getClipY());;
    

    int32_t clipW = (JavaTemps(), javaHere(graphics)->getClipWidth());;
    

    int32_t clipH = (JavaTemps(), javaHere(graphics)->getClipHeight());;
    

                        if(x >= clipX +clipW || y >= clipY +clipH || x +width <= clipX || y +height <= clipY)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

    JavaFin<GDCameraProjection*> projection = (JavaTemps(), javaFresh(GDCameraProjection::getInstance()));;
    

    int32_t saved = (JavaTemps(), projection->clipViewport(graphics, x, y, width, height));;
    

    bool mapped = false;;
    

        {
        
        auto finallyFunction_N67246 = [&]() {
            
                        if(mapped)
                        
                                    {
                                    (JavaTemps(), projection->transform(graphics, 1.0));
    

                                    }
                                
(JavaTemps(), projection->restoreViewport(graphics, saved, clipX, clipY, clipW, clipH));
    

        };
        
        struct FinallyGuard_N67246 { decltype(finallyFunction_N67246)& function; bool active; ~FinallyGuard_N67246() noexcept(false) { if (active) function(); } } finallyGuard_N67246{finallyFunction_N67246, true};
        try {
        
        {
            (JavaTemps(), mapped= [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(static_cast<float>(width) /javaDivisor(javaRaw(this->width)))); return projection->viewport(graphics, x, y, std::move(javaOrdered1), JavaTemps().keep(static_cast<float>(height) /javaDivisor(javaRaw(this->height)))); }());
    

                        if(!mapped)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                



        
                        for (
    int32_t i = (JavaTemps(), javaHere(this->layers)->getSize() -1);i >= 0; i--)
        {

                        if((JavaTemps(), !((dynamic_cast<const GDGameLayer*>(JavaTemps().keep(javaHere(this->layers)->getLayerAt(i))) != nullptr))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<GDGameLayer*> item = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(this->layers)->getLayerAt(i)))));;
    

                        if((JavaTemps(), !item->isVisible() || item->isDestroyed() || item->renderView != GDRenderView::EMPTY || JavaObjects::equals(javaRaw(this->excluded), JavaTemps().keep(javaHere(JavaTemps().keep(item->gdObject))->name))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), item->paintView(graphics, javaRaw(this->left), javaRaw(this->top), true));
    
}


        }

        } catch (...) {
            finallyGuard_N67246.active = false;
            (JavaTemps(), finallyFunction_N67246());
            throw;
        }
        }




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDRenderView::javaFields() -> void{
(JavaTemps(), this->layers= javaFresh(AllBinaryGameLayerManager::getNullInstance()));
    
this->excluded= "";
    
this->projectPart= "";
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDRENDERVIEW_CPP
