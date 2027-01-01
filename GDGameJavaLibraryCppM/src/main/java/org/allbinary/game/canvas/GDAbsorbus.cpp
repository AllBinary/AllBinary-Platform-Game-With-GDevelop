
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDABSORBUS_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDABSORBUS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDAbsorbus.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/ArrayList.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#elif __has_include("GDPhysicsWorld.h")
#include "GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#elif __has_include("GDInstruction.h")
#include "GDInstruction.h"
#endif
// Native implementation of the supplied Absorbus event functions. 

GDAbsorbus::GDAbsorbus(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDAbsorbus::GDAbsorbus() : GDAbsorbus(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDAbsorbus::javaConstruct() -> void
            {
}


    auto GDAbsorbus::selected(ArrayList<GDGameLayer*>* candidates, JavaArray<GDGameLayer*> picked, int32_t slot, bool newest) -> GDGameLayer*{

                        if((JavaTemps(), slot >= 0 && slot < picked.javaLength() && javaHere(candidates)->contains(JavaTemps().keep(picked[slot]))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(picked[slot]);

                                    }
                                

                        for (JavaFin<GDGameLayer*> candidate : javaRange([&] { return javaIterable(picked); }))
                            {

                        if((JavaTemps(), candidate != 
                                    nullptr
                                 && javaHere(candidates)->contains(javaRaw(candidate))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(candidate);

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(candidates)->get(JavaTemps().keep(newest
                        ?
                                javaHere(candidates)->size() -1
                                :

                            0)));;
}


                //@Throws(Exception.constructor)
            
    auto GDAbsorbus::execute(GDInstruction* data, std::string action, JavaArray<GDGameLayer*> picked, int32_t sourceSlot, int32_t targetSlot) -> bool{

    bool place = (JavaTemps(), JavaObjects::equals(action, "Absorbus::PlaceImage"));;
    

    bool remove = (JavaTemps(), JavaObjects::equals(action, "Absorbus::RemoveWithImage"));;
    

    JavaFin<ArrayList<GDGameLayer*>*> sources = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    

    JavaFin<ArrayList<GDGameLayer*>*> targets = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), javaHere(data)->collect(JavaTemps().keep(javaHere(data)->p(1)), javaRaw(sources)));
    
(JavaTemps(), javaHere(data)->collect(JavaTemps().keep(javaHere(data)->p(place || remove
                        ?
                                2
                                :

                            3)), javaRaw(targets)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(sources)) || JavaString::isEmpty(javaRaw(targets))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<GDGameLayer*> first = (JavaTemps(), javaFresh(GDAbsorbus::selected(javaRaw(sources), picked, sourceSlot, place)));;
    

                        if((JavaTemps(), first->isDestroyed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if(remove)
                        
                                    {
                                    
    bool attached = false;;
    

                        for (JavaFin<GDGameLayer*> image : javaRange([&] { return javaIterable(javaRaw(targets)); }))
                            {

                        if((JavaTemps(), !image->isDestroyed() && javaHere(JavaTemps().keep(javaHere(data)->state))->attached(javaRaw(image), javaRaw(first))))
                        
                                    {
                                    (JavaTemps(), image->setDestroyed(true));
    
attached= true;
    

                                    }
                                
}


                        if(attached)
                        
                                    {
                                    (JavaTemps(), first->setDestroyed(true));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return attached;

                                    }
                                

    JavaFin<GDGameLayer*> second = (JavaTemps(), javaFresh(GDAbsorbus::selected(javaRaw(targets), picked, targetSlot, place)));;
    

                        if((JavaTemps(), second == first || second->isDestroyed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if(place)
                        
                                    {
                                    
    float scale = (JavaTemps(), javaHere(JavaTemps().keep(first->gdObject))->width /javaDivisor(javaRaw(GDAbsorbus::REFERENCE_DIAMETER)));;
    
(JavaTemps(), javaHere(JavaTemps().keep(second->gdObject))->scaleX= scale);
    
(JavaTemps(), javaHere(JavaTemps().keep(second->gdObject))->scaleY= scale);
    
(JavaTemps(), second->setScalable());
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(first->gdObject))->CenterX())); return GDAbsorbus::center(javaRaw(second), std::move(javaOrdered1), JavaTemps().keep(javaHere(JavaTemps().keep(first->gdObject))->CenterY())); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

    JavaFin<GDPhysicsWorld*> physics = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(data)->state))->physics()));;
    

                        if((JavaTemps(), !javaHere(physics)->ready()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    double dx = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(second->gdObject))->CenterX())); return javaOrdered1 -javaHere(JavaTemps().keep(first->gdObject))->CenterX(); }());;
    

    double dy = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(second->gdObject))->CenterY())); return javaOrdered1 -javaHere(JavaTemps().keep(first->gdObject))->CenterY(); }());;
    

    double vx = (JavaTemps(), javaHere(physics)->velocity(javaRaw(first), true));;
    

    double vy = (JavaTemps(), javaHere(physics)->velocity(javaRaw(first), false));;
    

    double otherX = (JavaTemps(), javaHere(physics)->velocity(javaRaw(second), true));;
    

    double otherY = (JavaTemps(), javaHere(physics)->velocity(javaRaw(second), false));;
    

                        if((JavaTemps(), JavaObjects::equals(action, "Absorbus::AreGoingNearer")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dx *(vx -otherX) +dy *(vy -otherY) > 0;

                                    }
                                

    double diameter = (JavaTemps(), javaHere(JavaTemps().keep(first->gdObject))->width);;
    

    double other = (JavaTemps(), javaHere(JavaTemps().keep(second->gdObject))->width);;
    

    double reduced = (JavaTemps(), Math::max(int32_t(0), JavaTemps().keep(2 *Math::hypot(dx, dy) -diameter)));;
    

                        if(reduced >= other || diameter <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    double original = diameter *diameter;;
    

    double transferred = other *other -reduced *reduced;;
    

    double total = original +transferred;;
    
(JavaTemps(), GDAbsorbus::resize(javaRaw(physics), javaRaw(first), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(Math::sqrt(total))))))));
    
(JavaTemps(), GDAbsorbus::resize(javaRaw(physics), javaRaw(second), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(reduced))))));
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep((vx *original +otherX *transferred) /javaDivisor(total))); return javaHere(physics)->velocity(javaRaw(first), std::move(javaOrdered1), JavaTemps().keep((vy *original +otherY *transferred) /javaDivisor(total))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDAbsorbus::center(GDGameLayer* layer, int32_t x, int32_t y) -> void{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(layer)->getXP() +x)); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterX(); }())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(layer)->getYP() +y)); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterY(); }())); return javaHere(layer)->setPosition(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaHere(layer)->getZP())); }());
    
(JavaTemps(), javaHere(layer)->updateGDObject(int32_t(0)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDAbsorbus::resize(GDPhysicsWorld* physics, GDGameLayer* layer, int32_t size) -> void{

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(layer)->gdObject));;
    

    int32_t x = (JavaTemps(), anyType->CenterX());;
    

    int32_t y = (JavaTemps(), anyType->CenterY());;
    
(JavaTemps(), anyType->scaleX *= static_cast<float>(size) /javaDivisor(JavaTemps().keep(Math::max(1, JavaTemps().keep(anyType->width)))));
    
(JavaTemps(), anyType->scaleY *= static_cast<float>(size) /javaDivisor(JavaTemps().keep(Math::max(1, JavaTemps().keep(anyType->height)))));
    
(JavaTemps(), anyType->updateSize(size, size));
    
(JavaTemps(), javaHere(layer)->updateSize());
    
(JavaTemps(), javaHere(layer)->setScalable());
    
(JavaTemps(), GDAbsorbus::center(layer, x, y));
    
(JavaTemps(), javaHere(physics)->resizeCircle(layer, size));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDABSORBUS_CPP
