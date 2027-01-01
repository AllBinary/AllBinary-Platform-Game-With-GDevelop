
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDLINKEDGRID_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDLINKEDGRID_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDLinkedGrid.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Boolean.h"
        
#include <java/util/ArrayList.h>

      
#include <java/util/IdentityHashMap.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Node.h"
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#elif __has_include("GDInstruction.h")
#include "GDInstruction.h"
#endif
//#include "org/allbinary/game/canvas/Motion.h"
#if __has_include("org/allbinary/game/canvas/GDInstanceSelection.h")
#include "org/allbinary/game/canvas/GDInstanceSelection.h"
#elif __has_include("GDInstanceSelection.h")
#include "GDInstanceSelection.h"
#endif
// LinkTools searches expand from the targets through the caller's eligible objects. 

GDLinkedGrid::GDLinkedGrid(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDLinkedGrid::GDLinkedGrid() : GDLinkedGrid(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDLinkedGrid::javaConstruct() -> void
            {
}


GDLinkedGrid::Node::Node(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDLinkedGrid::Node::Node(GDGameLayer* layer, double cost, int32_t depth) : Node(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(javaRaw(layer), cost, depth));
        }
        
auto GDLinkedGrid::Node::javaConstruct(GDGameLayer* layer, double cost, int32_t depth) -> void
            {
this->layer= layer;
    
this->cost= cost;
    
this->depth= depth;
    
}


    auto GDLinkedGrid::enqueue(ArrayList<Node*>* open, Node* node) -> void{

    int32_t left = 0;;
    

    int32_t right = (JavaTemps(), javaHere(open)->size());;
    

        while(left < right)
        {

    int32_t middle = (left +right) /2;;
    

    JavaFin<Node*> current = (JavaTemps(), javaFresh(javaHere(open)->get(middle)));;
    

                        if((JavaTemps(), current->cost < javaHere(node)->cost || (current->cost == javaHere(node)->cost && current->depth < javaHere(node)->depth)))
                        
                                    {
                                    right= middle;
    

                                    }
                                
                        else {
                            left= middle +1;
    

                        }
                            
}

(JavaTemps(), javaHere(open)->add(left, node));
    
}


GDLinkedGrid::Motion::Motion() : Motion(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDLinkedGrid::Motion::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDLinkedGrid::Motion::Motion(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDLinkedGrid::Motion::moving() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->next < javaHere(this->path)->size());
}


    auto GDLinkedGrid::Motion::arrived() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->atNode && !this->moving());
}


                //@Throws(Exception.constructor)
            
    auto GDLinkedGrid::Motion::route(GDInstruction* data, GDGameLayer* actor, ArrayList<GDGameLayer*>* terrain, ArrayList<GDGameLayer*>* destinations, std::string costClass) -> bool{
(JavaTemps(), javaHere(this->path)->clear());
    
this->next= 0;
    
this->atNode= false;
    
this->speed= 0;
    
(JavaTemps(), this->x= javaFresh(javaHere(JavaTemps().keep(javaHere(actor)->gdObject))->X()));
    
(JavaTemps(), this->y= javaFresh(javaHere(JavaTemps().keep(javaHere(actor)->gdObject))->Y()));
    

    JavaFin<IdentityHashMap<GDGameLayer*, GDGameLayer*>*> toward = (JavaTemps(), javaFresh(JavaNew<IdentityHashMap<GDGameLayer*, GDGameLayer*>>().get()));;
    

    JavaFin<IdentityHashMap<GDGameLayer*, bool>*> available = (JavaTemps(), javaFresh(JavaNew<IdentityHashMap<GDGameLayer*, bool>>().get()));;
    

                        for (JavaFin<GDGameLayer*> cell : javaRange([&] { return javaIterable(javaRaw(terrain)); }))
                            {

                        if((JavaTemps(), !cell->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), available->put(javaRaw(cell), javaRaw(Boolean::TRUE)));
    

                                    }
                                
}


    JavaFin<ArrayList<Node*>*> open = (JavaTemps(), javaFresh(JavaNew<ArrayList<Node*>>().get()));;
    

                        for (JavaVar<GDGameLayer*> destination : javaRange([&] { return javaIterable(javaRaw(destinations)); }))
                            {

                        if((JavaTemps(), !destination->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), javaHere(open)->add(JavaTemps().keep(JavaNew<Node>(javaOrdered(javaRaw(destination)),javaOrdered( int32_t(0)), int32_t(0)).get())));
    
(JavaTemps(), available->remove(javaRaw(destination)));
    

                                    }
                                
}


    std::string field = (JavaTemps(), JavaString::valueOf("linktools_Cost.") +JavaString::valueOf(costClass));;
    

        while((JavaTemps(), !JavaString::isEmpty(javaRaw(open)) && !toward->containsKey(javaRaw(actor))))
        {

    JavaFin<Node*> current = (JavaTemps(), javaFresh(javaHere(open)->remove(JavaTemps().keep(javaHere(open)->size() -1))));;
    

    JavaFin<BasicArrayList*> linked = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(current->layer))->linkedGDGameLayerList));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < linked->size()); i++)
        {

    JavaFin<GDGameLayer*> adjacent = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(linked->get(i)))));;
    

                        if(adjacent == actor)
                        
                                    {
                                    (JavaTemps(), toward->put(javaRaw(actor), JavaTemps().keep(current->layer)));
    
break;

                    

                                    }
                                

                        if((JavaTemps(), available->javaRemoveNullable(javaRaw(adjacent)) == 
                                    nullptr)
                                )
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), !JavaString::isEmpty(costClass) && !javaHere(JavaTemps().keep(javaHere(data)->variables))->has(JavaTemps().keep(adjacent->gdObject), field)))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double weight = (JavaTemps(), JavaString::isEmpty(costClass)
                        ?
                                1
                                :

                            javaHere(data)->numericVariable(JavaTemps().keep(adjacent->gdObject), field));;
    
(JavaTemps(), toward->put(javaRaw(adjacent), JavaTemps().keep(current->layer)));
    
(JavaTemps(), GDLinkedGrid::enqueue(javaRaw(open), JavaTemps().keep(JavaNew<Node>(javaRaw(adjacent), JavaTemps().keep(current->cost +weight), JavaTemps().keep(current->depth +1)).get())));
    
}

}


    JavaVar<GDGameLayer*> step = actor;;
    

        while((JavaTemps(), toward->containsKey(javaRaw(step))))
        {

    JavaFin<GDGameLayer*> destination = (JavaTemps(), javaFresh(toward->get(javaRaw(step))));;
    

                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(destination->gdObject))->X())); return javaOrdered1 != javaHere(JavaTemps().keep(step->gdObject))->X(); }() || [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(destination->gdObject))->Y())); return javaOrdered1 != javaHere(JavaTemps().keep(step->gdObject))->Y(); }()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->path)->add(JavaTemps().keep((JavaArray<int32_t>{JavaTemps().keep(javaHere(JavaTemps().keep(destination->gdObject))->X()), JavaTemps().keep(javaHere(JavaTemps().keep(destination->gdObject))->Y())}))));
    

                                    }
                                
step= destination;
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->moving());;
}


                //@Throws(Exception.constructor)
            
    auto GDLinkedGrid::Motion::step(GDGameLayer* actor, int64_t millis, double acceleration, double maximum, bool rotate, double rotationSpeed, double offset) -> void{

                        if((JavaTemps(), !this->moving()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    double dt = millis /1000.0;;
    
(JavaTemps(), this->speed= javaFresh(Math::min(maximum, this->speed +acceleration *dt)));
    

    JavaArray<int32_t> target = (JavaTemps(), javaHere(this->path)->get(javaRaw(this->next)));;
    

    double dx = (JavaTemps(), target[0] -this->x);;
    

    double dy = (JavaTemps(), target[1] -this->y);;
    

    double remaining = (JavaTemps(), Math::hypot(dx, dy));;
    

    double travel = this->speed *dt;;
    
this->atNode= remaining <= travel;
    

                        if(this->atNode)
                        
                                    {
                                    (JavaTemps(), this->x= javaFresh(target[0]));
    
(JavaTemps(), this->y= javaFresh(target[1]));
    
this->next++;
    

                        if((JavaTemps(), !this->moving()))
                        
                                    {
                                    this->speed= 0;
    

                                    }
                                

                                    }
                                
                        else {
                            (JavaTemps(), this->x += dx *travel /javaDivisor(remaining));
    
(JavaTemps(), this->y += dy *travel /javaDivisor(remaining));
    

                        }
                            

                        if(rotate)
                        
                                    {
                                    
    double heading = (JavaTemps(), Math::toDegrees(JavaTemps().keep(Math::atan2(dy, dx))) +offset);;
    

    double angle = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(actor)->gdObject))->Angle());;
    

    double turn = (JavaTemps(), Math::IEEEremainder(heading -angle, 360));;
    

    double maxTurn = rotationSpeed *dt;;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(actor)->gdObject))->setAngle(JavaTemps().keep(javaNumberCast<int16_t>(JavaTemps().keep(Math::round(JavaTemps().keep(angle +Math::max( -maxTurn, JavaTemps().keep(Math::min(maxTurn, turn)))))))), javaRaw(actor)));
    

                                    }
                                
(JavaTemps(), javaHere(actor)->setPosition(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(javaRaw(this->x))))), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(javaRaw(this->y))))), JavaTemps().keep(javaHere(actor)->getZP())));
    
(JavaTemps(), javaHere(actor)->updateGDObject(int32_t(0)));
    
}


    auto GDLinkedGrid::Motion::javaFields() -> void{
(JavaTemps(), this->path= javaFresh(JavaNew<ArrayList<JavaArray<int32_t>>>().get()));
    
}


                //@Throws(Exception.constructor)
            
    auto GDLinkedGrid::pathAction(GDInstruction* data, std::string operation) -> bool{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(data)->p(int32_t(0)))); return javaHere(data)->collect(std::move(javaOrdered1), JavaTemps().keep(javaHere(data)->selection)); }());
    

    JavaFin<ArrayList<GDGameLayer*>*> terrain = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    

    JavaFin<ArrayList<GDGameLayer*>*> destinations = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    

                        if((JavaTemps(), JavaObjects::equals(operation, "MoveTo")))
                        
                                    {
                                    (JavaTemps(), javaHere(data)->collect(JavaTemps().keep(javaHere(data)->p(2)), javaRaw(terrain)));
    
(JavaTemps(), javaHere(data)->collect(JavaTemps().keep(javaHere(data)->p(3)), javaRaw(destinations)));
    

                                    }
                                

    bool result = false;;
    



        
                        for (
    (JavaTemps(), javaHere(data)->selected= 0); (JavaTemps(), javaHere(data)->selected < javaHere(JavaTemps().keep(javaHere(data)->selection))->size()); (JavaTemps(), javaHere(data)->selected++))
        {

    JavaFin<GDGameLayer*> actor = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(data)->selection))->get(JavaTemps().keep(javaHere(data)->selected))));;
    

                        if((JavaTemps(), javaHere(actor)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(operation, "MoveTo")))
                        
                                    {
                                    
    JavaFin<Motion*> motion = (JavaTemps(), javaFresh(JavaNew<Motion>().get()));;
    

                        if((JavaTemps(), motion->route(data, javaRaw(actor), javaRaw(terrain), javaRaw(destinations), JavaTemps().keep(javaHere(data)->text(JavaTemps().keep(javaHere(data)->p(4)))))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(data)->state))->linkMotion))->put(javaRaw(actor), javaRaw(motion)));
    
result= true;
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(data)->state))->linkMotion))->remove(javaRaw(actor)));
    

                        }
                            


                        continue;
                    

                                    }
                                

    JavaFin<Motion*> motion = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(data)->state))->linkMotion))->get(javaRaw(actor))));;
    

                        if(motion == 
                                    nullptr
                                )
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(operation, "ForgetPath")))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(data)->state))->linkMotion))->remove(javaRaw(actor)));
    
result= true;
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(operation, "HasReachedNode") && motion->atNode || JavaObjects::equals(operation, "HasReachedDestination") && motion->arrived() || JavaObjects::equals(operation, "IsMoving") && motion->moving()))
                        
                                    {
                                    result= true;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}


                //@Throws(Exception.constructor)
            
    auto GDLinkedGrid::reach(GDInstruction* data, int32_t node, bool weighted) -> bool{

    JavaFin<GDInstanceSelection*> matches = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(data)->state))->picks(node)));;
    
(JavaTemps(), matches->reset());
    

    JavaFin<ArrayList<GDGameLayer*>*> candidates = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), javaHere(data)->collectScene(JavaTemps().keep(javaHere(data)->p(1)), javaRaw(candidates)));
    

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(javaRaw(candidates)); }))
                            {
(JavaTemps(), matches->consider(javaRaw(layer)));
    
}

(JavaTemps(), javaHere(data)->collect(JavaTemps().keep(javaHere(data)->p(1)), javaRaw(candidates)));
    

    JavaFin<IdentityHashMap<GDGameLayer*, bool>*> available = (JavaTemps(), javaFresh(JavaNew<IdentityHashMap<GDGameLayer*, bool>>().get()));;
    

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(javaRaw(candidates)); }))
                            {

                        if((JavaTemps(), !javaHere(layer)->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), available->put(javaRaw(layer), javaRaw(Boolean::TRUE)));
    

                                    }
                                
}


    JavaFin<ArrayList<GDGameLayer*>*> targets = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), javaHere(data)->collect(JavaTemps().keep(javaHere(data)->p(2)), javaRaw(targets)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(targets)) || JavaString::isEmpty(javaRaw(available))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    std::string initial = (JavaTemps(), weighted
                        ?
                                javaHere(data)->text(JavaTemps().keep(javaHere(data)->p(3)))
                                :

                            "");;
    

    double limit = (JavaTemps(), javaHere(data)->n(weighted
                        ?
                                4
                                :

                            3));;
    

    std::string costClass = (JavaTemps(), javaHere(data)->text(JavaTemps().keep(javaHere(data)->p(weighted
                        ?
                                5
                                :

                            4))));;
    

    double maxDepth = (JavaTemps(), weighted
                        ?
                                javaHere(data)->n(6)
                                :

                            javaRaw(Integer.MAX_VALUE));;
    

    bool skipFirst = (JavaTemps(), weighted && (JavaString::equalsIgnoreCase("yes", JavaTemps().keep(javaHere(data)->p(7))) || JavaString::equalsIgnoreCase("true", JavaTemps().keep(javaHere(data)->p(7)))));;
    

    std::string path = (JavaTemps(), JavaString::valueOf("linktools_Cost.") +JavaString::valueOf(costClass));;
    

    JavaFin<ArrayList<Node*>*> open = (JavaTemps(), javaFresh(JavaNew<ArrayList<Node*>>().get()));;
    

                        for (JavaFin<GDGameLayer*> target : javaRange([&] { return javaIterable(javaRaw(targets)); }))
                            {

                        if((JavaTemps(), javaHere(target)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double start = (JavaTemps(), JavaString::isEmpty(initial)
                        ?
                                0
                                :

                            javaHere(data)->numericVariable(JavaTemps().keep(javaHere(target)->gdObject), initial));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(data)->variables))->set(JavaTemps().keep(javaHere(target)->gdObject), javaRaw(GDLinkedGrid::DISTANCE), start));
    
(JavaTemps(), GDLinkedGrid::enqueue(javaRaw(open), JavaTemps().keep(JavaNew<Node>(javaOrdered(javaRaw(target)),javaOrdered( start), int32_t(0)).get())));
    
}


    bool found = false;;
    

        while((JavaTemps(), !JavaString::isEmpty(javaRaw(open))))
        {

    JavaFin<Node*> current = (JavaTemps(), javaFresh(javaHere(open)->remove(JavaTemps().keep(javaHere(open)->size() -1))));;
    

                        if((JavaTemps(), current->depth >= maxDepth))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<BasicArrayList*> links = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(current->layer))->linkedGDGameLayerList));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < links->size()); i++)
        {

    JavaFin<GDGameLayer*> next = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(links->get(i)))));;
    

                        if((JavaTemps(), !available->containsKey(javaRaw(next))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), !JavaString::isEmpty(costClass) && !javaHere(JavaTemps().keep(javaHere(data)->variables))->has(JavaTemps().keep(next->gdObject), path)))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double terrain = (JavaTemps(), JavaString::isEmpty(costClass)
                        ?
                                1
                                :

                            javaHere(data)->numericVariable(JavaTemps().keep(next->gdObject), path));;
    

    double cost = (JavaTemps(), terrain == 0 || weighted
                        ?
                                javaRaw(terrain)
                                :

                            1);;
    

                        if((JavaTemps(), current->cost +cost > limit))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double sum = (JavaTemps(), skipFirst && current->depth == 0
                        ?
                                javaRaw(current->cost)
                                :

                            current->cost +cost);;
    
(JavaTemps(), available->remove(javaRaw(next)));
    
(JavaTemps(), matches->include(javaRaw(next)));
    
found= true;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(data)->variables))->set(JavaTemps().keep(next->gdObject), javaRaw(GDLinkedGrid::DISTANCE), sum));
    
(JavaTemps(), GDLinkedGrid::enqueue(javaRaw(open), JavaTemps().keep(JavaNew<Node>(javaRaw(next), sum, JavaTemps().keep(current->depth +1)).get())));
    
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return found;
}


                //@Throws(Exception.constructor)
            
    auto GDLinkedGrid::snap(GDInstruction* data) -> bool{

    double width = (JavaTemps(), javaHere(data)->n(2));;
    

    double height = (JavaTemps(), javaHere(data)->n(3));;
    

                        if(!(width > 0 && height > 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    double offsetX = (JavaTemps(), javaHere(data)->n(4));;
    

    double offsetY = (JavaTemps(), javaHere(data)->n(5));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(data)->p(1))); return javaHere(data)->collect(std::move(javaOrdered1), JavaTemps().keep(javaHere(data)->selection)); }());
    

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(data)->selection)); }))
                            {

                        if((JavaTemps(), javaHere(layer)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double x = (JavaTemps(), (javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->X() -offsetX) /javaDivisor(width));;
    

    double y = (JavaTemps(), (javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->Y() -offsetY) /javaDivisor(height));;
    

    int64_t col = (JavaTemps(), Math::round(2 *x));;
    

    int64_t row = (JavaTemps(), Math::round(2 *y));;
    

                        if((JavaTemps(), javaRemainder((col +row), 2) != 0))
                        
                                    {
                                    
    double dx = x -col *0.5;;
    

    double dy = y -row *0.5;;
    

                        if((JavaTemps(), Math::abs(dx) > Math::abs(dy)))
                        
                                    {
                                    col += dx > 0
                        ?
                                1
                                :

                             -1;
    

                                    }
                                
                        else {
                            row += dy > 0
                        ?
                                1
                                :

                             -1;
    

                        }
                            

                                    }
                                
(JavaTemps(), javaHere(layer)->setPosition(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(offsetX +col *0.5 *width)))), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(offsetY +row *0.5 *height)))), JavaTemps().keep(javaHere(layer)->getZP())));
    
(JavaTemps(), javaHere(layer)->updateGDObject(int32_t(0)));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDLinkedGrid::linkIsometric(GDInstruction* data) -> bool{

    double width = (JavaTemps(), javaHere(data)->n(3));;
    

    double height = (JavaTemps(), javaHere(data)->n(4));;
    

                        if(!(width > 0 && height > 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    bool diagonal = (JavaTemps(), JavaString::equalsIgnoreCase("yes", JavaTemps().keep(javaHere(data)->p(5))) || JavaString::equalsIgnoreCase("true", JavaTemps().keep(javaHere(data)->p(5))));;
    

    JavaFin<ArrayList<GDGameLayer*>*> neighbors = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(data)->p(1))); return javaHere(data)->collect(std::move(javaOrdered1), JavaTemps().keep(javaHere(data)->selection)); }());
    
(JavaTemps(), javaHere(data)->collect(JavaTemps().keep(javaHere(data)->p(2)), javaRaw(neighbors)));
    

                        for (JavaFin<GDGameLayer*> source : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(data)->selection)); }))
                            {

                        if((JavaTemps(), source->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        for (JavaFin<GDGameLayer*> neighbor : javaRange([&] { return javaIterable(javaRaw(neighbors)); }))
                            {

                        if((JavaTemps(), source == neighbor || neighbor->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double x = (JavaTemps(), Math::abs(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(source->gdObject))->X())); return javaOrdered1 -javaHere(JavaTemps().keep(neighbor->gdObject))->X(); }())));;
    

    double y = (JavaTemps(), Math::abs(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(source->gdObject))->Y())); return javaOrdered1 -javaHere(JavaTemps().keep(neighbor->gdObject))->Y(); }())));;
    

                        if((JavaTemps(), GDLinkedGrid::inCell(x -width *0.5, y -height *0.5, width, height) || (diagonal && (GDLinkedGrid::inCell(x -width, y, width, height) || GDLinkedGrid::inCell(x, y -height, width, height)))))
                        
                                    {
                                    (JavaTemps(), GDInstruction::link(javaRaw(source), javaRaw(neighbor)));
    

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDLinkedGrid::inCell(double x, double y, double width, double height) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(Math::abs(x) /javaDivisor(width))); return javaOrdered1 +Math::abs(y) /javaDivisor(height); }() < 0.5);
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDLINKEDGRID_CPP
