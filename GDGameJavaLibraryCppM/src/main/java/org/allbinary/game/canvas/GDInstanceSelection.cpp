
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDINSTANCESELECTION_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDINSTANCESELECTION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDInstanceSelection.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Boolean.h"
        
#include <java/util/ArrayList.h>

      
#include <java/util/IdentityHashMap.h>

      
#include <java/util/Random.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Picks are scoped by the generated condition/action IDs, including parent event picks. 

GDInstanceSelection::GDInstanceSelection() : GDInstanceSelection(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDInstanceSelection::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDInstanceSelection::GDInstanceSelection(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDInstanceSelection::reset() -> void{
(JavaTemps(), javaHere(this->members)->clear());
    
}


    auto GDInstanceSelection::include(GDGameLayer* layer) -> void{
(JavaTemps(), javaHere(this->members)->put(javaRaw(layer), javaRaw(Boolean::TRUE)));
    
}


    auto GDInstanceSelection::includes(GDGameLayer* layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaObjects::equals(javaRaw(Boolean::TRUE), JavaTemps().keep(javaHere(this->members)->get(javaRaw(layer)))));;
}


    auto GDInstanceSelection::consider(GDGameLayer* layer) -> void{

                        if((JavaTemps(), !javaHere(this->members)->containsKey(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->members)->put(javaRaw(layer), javaRaw(Boolean::FALSE)));
    

                                    }
                                
}


    auto GDInstanceSelection::restrict(ArrayList<GDGameLayer*>* layers) -> void{



        
                        for (
    int32_t i = (JavaTemps(), javaHere(layers)->size() -1);i >= 0; i--)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaHere(layers)->get(i)));;
    

                        if((JavaTemps(), JavaObjects::equals(javaRaw(Boolean::FALSE), JavaTemps().keep(javaHere(this->members)->get(javaRaw(layer))))))
                        
                                    {
                                    (JavaTemps(), javaHere(layers)->remove(i));
    

                                    }
                                
}

}


                //@Throws(Exception.constructor)
            
    auto GDInstanceSelection::choose(ArrayList<GDGameLayer*>* layers, Random* random) -> bool{

    int32_t live = 0;;
    

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(layers); }))
                            {
(JavaTemps(), this->consider(javaRaw(layer)));
    

                        if((JavaTemps(), !javaHere(layer)->isDestroyed()))
                        
                                    {
                                    live++;
    

                                    }
                                
}


                        if(live == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    int32_t index = (JavaTemps(), javaHere(random)->nextInt(live));;
    

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(layers); }))
                            {

                        if((JavaTemps(), !javaHere(layer)->isDestroyed() && index-- == 0))
                        
                                    {
                                    (JavaTemps(), this->include(javaRaw(layer)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDInstanceSelection::facing(ArrayList<GDGameLayer*>* subjects, ArrayList<GDGameLayer*>* targets, double tolerance, bool inverted) -> bool{

    bool matched = false;;
    

                        if(!inverted)
                        
                                    {
                                    
                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(targets); }))
                            {
(JavaTemps(), this->consider(javaRaw(layer)));
    
}


                                    }
                                

                        for (JavaFin<GDGameLayer*> first : javaRange([&] { return javaIterable(subjects); }))
                            {
(JavaTemps(), this->consider(javaRaw(first)));
    

                        if((JavaTemps(), first->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<GDObject*> subject = (JavaTemps(), javaFresh(first->gdObject));;
    

    double x = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(subject->X())); return javaOrdered1 +subject->width *0.5; }());;
    

    double y = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(subject->Y())); return javaOrdered1 +subject->height *0.5; }());;
    

    bool any = false;;
    

                        for (JavaFin<GDGameLayer*> second : javaRange([&] { return javaIterable(targets); }))
                            {

                        if((JavaTemps(), first == second || second->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<GDObject*> target = (JavaTemps(), javaFresh(second->gdObject));;
    

    double dx = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(target->X())); return javaOrdered1 +target->width *0.5; }() -x);;
    

    double dy = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(target->Y())); return javaOrdered1 +target->height *0.5; }() -y);;
    

    double angle = (JavaTemps(), Math::toDegrees(JavaTemps().keep(Math::atan2(dy, dx))));;
    

    double delta = (JavaTemps(), Math::IEEEremainder(JavaTemps().keep(subject->Angle() -angle), 360.0));;
    

                        if((JavaTemps(), Math::abs(delta) <= tolerance *0.5))
                        
                                    {
                                    any= true;
    

                        if(!inverted)
                        
                                    {
                                    (JavaTemps(), this->include(javaRaw(second)));
    

                                    }
                                

                                    }
                                
}


                        if(any != inverted)
                        
                                    {
                                    (JavaTemps(), this->include(javaRaw(first)));
    
matched= true;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return matched;
}


    auto GDInstanceSelection::javaFields() -> void{
(JavaTemps(), this->members= javaFresh(JavaNew<IdentityHashMap<GDGameLayer*, bool>>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDINSTANCESELECTION_CPP
