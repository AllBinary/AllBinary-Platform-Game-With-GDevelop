
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONEXPRESSION_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONEXPRESSION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDExtensionExpression.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Class.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/IllegalStateException.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Boolean.h"
        
            #include "java/lang/Double.h"
        
#include <java/lang/reflect/Array.h>

      
#include <java/util/ArrayList.h>

      
#include <java/util/Arrays.h>

      
#include <java/util/HashMap.h>

      
#include <java/util/Map.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layer/GDRichText.h>

      
#include <org/allbinary/game/layer/GDPrimitiveDrawing.h>

      
#include <org/allbinary/graphics/color/BasicColorFactory.h>

      
#include <org/allbinary/game/layout/GDNode.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGlobals.h")
#include "org/allbinary/game/canvas/GDGlobals.h"
#elif __has_include("GDGlobals.h")
#include "GDGlobals.h"
#endif
//#include "org/allbinary/game/canvas/Frame.h"
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#elif __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#elif __has_include("GDInstruction.h")
#include "GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDExtensionObjectList.h")
#include "org/allbinary/game/canvas/GDExtensionObjectList.h"
#elif __has_include("GDExtensionObjectList.h")
#include "GDExtensionObjectList.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionVariables.h")
#include "org/allbinary/game/canvas/GDInstructionVariables.h"
#elif __has_include("GDInstructionVariables.h")
#include "GDInstructionVariables.h"
#endif
#if __has_include("org/allbinary/game/canvas/UnsupportedOperationException.h")
#include "org/allbinary/game/canvas/UnsupportedOperationException.h"
#elif __has_include("UnsupportedOperationException.h")
#include "UnsupportedOperationException.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionOperands.h")
#include "org/allbinary/game/canvas/GDInstructionOperands.h"
#elif __has_include("GDInstructionOperands.h")
#include "GDInstructionOperands.h"
#endif
#if __has_include("org/allbinary/game/canvas/StringBuilder.h")
#include "org/allbinary/game/canvas/StringBuilder.h"
#elif __has_include("StringBuilder.h")
#include "StringBuilder.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDShadowClones.h")
#include "org/allbinary/game/canvas/GDShadowClones.h"
#elif __has_include("GDShadowClones.h")
#include "GDShadowClones.h"
#endif
// Event-based extension wrapper with a fresh parameter and object scope on every invocation. 

GDExtensionExpression::GDExtensionExpression(JavaBlank javaBlank) : GDNode(javaBlank) {
            (void) javaBlank;
        }

        
GDExtensionExpression::GDExtensionExpression(int32_t id, GDGlobals* game, Object* registry, JavaArray<std::string> names) : GDExtensionExpression(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(id, game, registry, names));
        }
        
auto GDExtensionExpression::javaConstruct(int32_t id, GDGlobals* game, Object* registry, JavaArray<std::string> names) -> void
            {
        (JavaTemps(), JavaSuper<GDNode>{this, id});
        (JavaTemps(), this->javaFields());


                            //For kotlin this is before the body of the constructor.
                    
this->game= game;
    
this->names= names;
    
(JavaTemps(), this->registry= javaFresh(JavaBoxes::toObject(registry)));
    
}


    auto GDExtensionExpression::processExtensionParams(JavaArray<Object*> objects, JavaArray<int32_t> ints, JavaArray<int64_t> longs, JavaArray<float> floats) -> bool{

    JavaFin<Frame*> frame = (JavaTemps(), javaFresh(JavaNew<Frame>(JavaTemps().keep(GDSceneGlobals::current()), javaRaw(this->game), javaRaw(this->registry)).get()));;
    

                        if((JavaTemps(), !cppDesktopNull(objects) && objects.javaLength() > 0 && 
                                    (javaIsRawMap<HashMap<Object*, Object*>>(JavaTemps().keep(objects[0])) != nullptr))
                                )
                        
                                    {
                                    
                        for (JavaFin<Map<Object*, Object*>::Entry*> entry : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(JavaTemps().keep((javaRawMap<HashMap<Object*, Object*>>(JavaTemps().keep(objects[0])))))->entrySet())); }))
                            {

                        if(
                                        (JavaTemps(), (dynamic_cast<const GDGameLayer*>(JavaTemps().keep(javaHere(entry)->getValue())) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), javaHere(frame)->bind(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(entry)->getKey()))), JavaTemps().keep(javaHere(entry)->getValue())));
    

                                    }
                                
}


                                    }
                                



        
                        for (
    int32_t i = 1;(JavaTemps(), i < this->names.javaLength()); i++)
        {

                        if((JavaTemps(), !cppDesktopNull(objects) && i < objects.javaLength() && objects[i] != 
                                    nullptr)
                                )
                        
                                    {
                                    (JavaTemps(), javaHere(frame)->bind(JavaTemps().keep(this->names[i]), JavaTemps().keep(objects[i])));
    

                                    }
                                
                             else 
                        if((JavaTemps(), !cppDesktopNull(ints) && i < ints.javaLength()))
                        
                                    {
                                    (JavaTemps(), javaHere(frame)->bind(JavaTemps().keep(this->names[i]), JavaTemps().keep(ints[i])));
    

                                    }
                                
}


        try {
            
                        if((JavaTemps(), !cppDesktopNull(objects) && objects.javaLength() > 0 && 
                                    (dynamic_cast<const JavaBox<JavaArray<JavaArray<std::string>>>*>(JavaTemps().keep(objects[0])) != nullptr))
                                )
                        
                                    {
                                    
                        for (JavaArray<std::string> entry : javaRange([&] { return javaIterable(JavaTemps().keep(JavaBoxes::unbox<JavaArray<JavaArray<std::string>>>(JavaTemps().keep(objects[0])))); }))
                            {
(JavaTemps(), javaHere(frame)->defaultValue(JavaTemps().keep(entry[0]), JavaTemps().keep(entry[1]), JavaTemps().keep(entry[2])));
    
}


                                    }
                                
(JavaTemps(), this->evaluate(javaRaw(frame)));
    
(JavaTemps(), this->result= javaFresh(javaHere(frame)->hasReturn
                        ?
                                JavaBoxes::toObject(JavaTemps().keep(javaHere(frame)->returned))
                                :

                            JavaBoxes::toObject(JavaTemps().keep(Double.valueOf(JavaTemps().keep(javaHere(frame)->result))))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                //: 
} catch(Exception& problem_javaThrown)
            { const auto problem_javaHeld = javaCaught(problem_javaThrown); Exception& problem = *problem_javaHeld.get(); (void) problem;
throw (JavaTemps(), IllegalStateException(&problem));
}

}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::applyTo(GDInstruction* caller, GDGameLayer* layer, JavaArray<JavaArray<std::string>> defaults) -> void{

    JavaArray<Object*> args = (JavaTemps(), JavaArray<Object*>(JavaTemps().keep(this->names.javaLength())));;
    
(JavaTemps(), args[0]= javaFresh(JavaBoxes::toObject(defaults)));
    
(JavaTemps(), args[1]= javaFresh(JavaBoxes::toObject(javaRaw(layer))));
    
(JavaTemps(), args[2]= javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(caller)->p(1)))));
    



        
                        for (
    int32_t i = 3;(JavaTemps(), i < args.javaLength()); i++)
        {

    std::string argument = (JavaTemps(), javaHere(caller)->p(i -1));;
    

                        if((JavaTemps(), this->numericParameter(i)))
                        
                                    {
                                    (JavaTemps(), args[i]= javaFresh(JavaBoxes::toObject(JavaTemps().keep(Double.valueOf(JavaTemps().keep(javaHere(caller)->n(i -1)))))));
    

                                    }
                                
                        else {
                            (JavaTemps(), args[i]= javaFresh(JavaBoxes::toObject(argument)));
    

                        }
                            
}

(JavaTemps(), this->processExtensionParams(args, JavaTemps().keep((JavaArray<int32_t>(JavaTemps().keep(args.javaLength())))), JavaTemps().keep((JavaArray<int64_t>(JavaTemps().keep(args.javaLength())))), JavaTemps().keep((JavaArray<float>(JavaTemps().keep(args.javaLength()))))));
    
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::processBehavior(GDSceneGlobals* scene, JavaArray<std::string> params, JavaArray<std::string> types, int32_t index, JavaArray<GDGameLayer*> picks, JavaArray<GDExtensionObjectList*> factories) -> bool{

    JavaFin<Frame*> frame = (JavaTemps(), javaFresh(JavaNew<Frame>(scene, javaRaw(this->game), javaRaw(this->registry)).get()));;
    

    JavaFin<ArrayList<GDGameLayer*>*> layers = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), javaHere(frame)->context= picks);
    
(JavaTemps(), javaHere(frame)->collect(JavaTemps().keep(params[0]), javaRaw(layers)));
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(layers)->size()); i++)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaHere(layers)->get(i)));;
    

                        if(index >= 0 && i != index)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), picks.javaLength() > 0 && !GDExtensionExpression::contains(picks, javaRaw(layer)) && GDExtensionExpression::hasSelection(picks, javaRaw(layers))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaArray<Object*> args = (JavaTemps(), JavaArray<Object*>(JavaTemps().keep(this->names.javaLength())));;
    
(JavaTemps(), args[1]= javaFresh(JavaBoxes::toObject(javaRaw(layer))));
    



        
                        for (
    int32_t p = 1;(JavaTemps(), p < types.javaLength() && p < params.javaLength()); p++)
        {

                        if((JavaTemps(), (JavaObjects::equals("objectListOrEmptyIfJustDeclared", JavaTemps().keep(types[p])) || JavaObjects::equals("objectList", JavaTemps().keep(types[p]))) && factories.javaLength() > 0))
                        
                                    {
                                    (JavaTemps(), args[p +1]= javaFresh(JavaBoxes::toObject(JavaTemps().keep(factories[0]))));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("expression", JavaTemps().keep(types[p]))))
                        
                                    {
                                    (JavaTemps(), args[p +1]= javaFresh(JavaBoxes::toObject(JavaTemps().keep(Double.valueOf(JavaTemps().keep(javaHere(frame)->number(JavaTemps().keep(params[p]))))))));
    

                                    }
                                
                        else {
                            (JavaTemps(), args[p +1]= javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(frame)->text(JavaTemps().keep(params[p]))))));
    

                        }
                            
}


                        if((JavaTemps(), args.javaLength() == types.javaLength() +2 && JavaObjects::equals("Value", JavaTemps().keep(this->names[this->names.javaLength() -1])) && params.javaLength() > types.javaLength()))
                        
                                    {
                                    
    int32_t valueIndex = (JavaTemps(), JavaObjects::equals("=", JavaTemps().keep(params[types.javaLength() -1]))
                        ?
                                types.javaLength()
                                :

                            types.javaLength() +1);;
    

                        if((JavaTemps(), valueIndex < params.javaLength()))
                        
                                    {
                                    (JavaTemps(), args[args.javaLength() -1]= javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(frame)->number(JavaTemps().keep(params[valueIndex]))))));
    

                                    }
                                

                                    }
                                
(JavaTemps(), this->processExtensionParams(args, JavaTemps().keep((JavaArray<int32_t>(JavaTemps().keep(args.javaLength())))), JavaTemps().keep((JavaArray<int64_t>(JavaTemps().keep(args.javaLength())))), JavaTemps().keep((JavaArray<float>(JavaTemps().keep(args.javaLength()))))));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDExtensionExpression::contains(JavaArray<GDGameLayer*> picks, GDGameLayer* layer) -> bool{

                        for (JavaFin<GDGameLayer*> picked : javaRange([&] { return javaIterable(picks); }))
                            {

                        if(picked == layer)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDExtensionExpression::hasSelection(JavaArray<GDGameLayer*> picks, ArrayList<GDGameLayer*>* layers) -> bool{

                        for (JavaFin<GDGameLayer*> picked : javaRange([&] { return javaIterable(picks); }))
                            {

                        if((JavaTemps(), javaHere(layers)->contains(javaRaw(picked))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::initializeBehavior(BasicArrayList* layers, std::string behavior, JavaArray<JavaArray<std::string>> defaults) -> void{

    JavaFin<GDInstructionVariables*> variables = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(GDSceneGlobals::current()))->instructions))->variables));;
    

    std::string initialized = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("__behavior.") +JavaString::valueOf(behavior))) +JavaString::valueOf(".__initialized"));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(layers)->size()); i++)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(layers)->get(i)))));;
    

                        if((JavaTemps(), variables->has(JavaTemps().keep(javaHere(layer)->gdObject), initialized)))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaArray<Object*> parameters = (JavaTemps(), JavaArray<Object*>{
                                                            JavaTemps().keep(JavaBoxes::toObject(defaults)),JavaTemps().keep(JavaBoxes::toObject(javaRaw(layer))),JavaTemps().keep(JavaBoxes::toObject(behavior))
                                                        });;
    
(JavaTemps(), this->processExtensionParams(parameters, JavaTemps().keep((JavaArray<int32_t>(3))), JavaTemps().keep((JavaArray<int64_t>(3))), JavaTemps().keep((JavaArray<float>(3)))));
    
(JavaTemps(), variables->set(JavaTemps().keep(javaHere(layer)->gdObject), initialized, true));
    
}

}


    auto GDExtensionExpression::stepBehavior(BasicArrayList* layers, std::string behavior, JavaArray<JavaArray<std::string>> defaults) -> void{



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(layers)->size()); i++)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(layers)->get(i)))));;
    

                        if((JavaTemps(), !javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(GDSceneGlobals::current()))->instructions))->enabled(javaRaw(layer), behavior)))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaArray<Object*> parameters = (JavaTemps(), JavaArray<Object*>{
                                                            JavaTemps().keep(JavaBoxes::toObject(defaults)),JavaTemps().keep(JavaBoxes::toObject(javaRaw(layer))),JavaTemps().keep(JavaBoxes::toObject(behavior))
                                                        });;
    
(JavaTemps(), this->processExtensionParams(parameters, JavaTemps().keep((JavaArray<int32_t>(3))), JavaTemps().keep((JavaArray<int64_t>(3))), JavaTemps().keep((JavaArray<float>(3)))));
    
}

}


    auto GDExtensionExpression::operatorGetter() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";
}


    auto GDExtensionExpression::numericParameter(int32_t position) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::evaluate(Frame* frame) -> void{
throw (JavaTemps(), UnsupportedOperationException("Missing expression body"));
}


    auto GDExtensionExpression::getReturnValue() -> Object*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(this->result)));
}


GDExtensionExpression::Frame::Frame(JavaBlank javaBlank) : GDInstructionOperands(javaBlank) {
            (void) javaBlank;
        }

        
    auto GDExtensionExpression::Frame::canContinue() -> bool{

                        if(++this->iterationCount > 1000000)
                        
                                    {
                                    throw (JavaTemps(), IllegalStateException("Extension loop did not finish"));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::repetitions(std::string expression) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(expression))))));;
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::indexedPath(std::string path) -> std::string{

    int32_t start = (JavaTemps(), JavaString::indexOf(path, '['));;
    

                        if(start < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return path;

                                    }
                                

    JavaFin<StringBuilder*> result = (JavaTemps(), javaFresh(JavaNew<StringBuilder>(JavaTemps().keep(JavaString::substring(path, int32_t(0), start))).get()));;
    

        while(start >= 0)
        {

    int32_t end = (JavaTemps(), JavaString::indexOf(path, ']', start +1));;
    

                        if(end < 0)
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException(path));

                                    }
                                

    std::string key = (JavaTemps(), JavaString::substring(path, start +1, end));;
    

                        if((JavaTemps(), JavaString::contains(javaRaw(key), "GetArgumentAsString(")))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(result->append('.')))->append(JavaTemps().keep(this->text(javaRaw(key)))));
    

                                    }
                                
                             else 
                        if(
                                        (JavaTemps(), (dynamic_cast<const JavaStringObject*>(JavaTemps().keep(javaHere(this->arguments)->get(javaRaw(key)))) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(result->append('.')))->append(JavaTemps().keep(javaHere(this->arguments)->get(javaRaw(key)))));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(JavaTemps().keep(result->append('.')))->append(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(javaRaw(key)))))));
    

                        }
                            
(JavaTemps(), start= JavaString::indexOf(path, '[', end +1));
    
(JavaTemps(), result->append(path, end +1, JavaTemps().keep(start < 0
                        ?
                                JavaString::length(path)
                                :

                            start)));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(javaRaw(result)));;
}


GDExtensionExpression::Frame::Frame(GDSceneGlobals* scene, GDGlobals* game, Object* registry) : Frame(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(scene, game, registry));
        }
        
auto GDExtensionExpression::Frame::javaConstruct(GDSceneGlobals* scene, GDGlobals* game, Object* registry) -> void
            {
        (JavaTemps(), JavaSuper<GDInstructionOperands>{this, scene, game});
        (JavaTemps(), this->javaFields());


                            //For kotlin this is before the body of the constructor.
                    
(JavaTemps(), this->registry= javaFresh(JavaBoxes::toObject(registry)));
    
}


    auto GDExtensionExpression::Frame::bind(std::string name, Object* value) -> void{

    JavaFin<ArrayList<GDGameLayer*>*> layers = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    

                        if(
                                        (JavaTemps(), (dynamic_cast<const GDExtensionObjectList*>(javaRaw(value)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<GDExtensionObjectList*> factory = (JavaTemps(), javaFresh(javaCast<GDExtensionObjectList*>(javaRaw(value))));;
    
(JavaTemps(), javaHere(this->factories)->put(name, javaRaw(factory)));
    
(JavaTemps(), this->bind(name, JavaTemps().keep(factory->instances)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const BasicArrayList*>(javaRaw(value)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<BasicArrayList*> group = (JavaTemps(), javaFresh(javaCast<BasicArrayList*>(javaRaw(value))));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < group->size()); i++)
        {
(JavaTemps(), javaHere(layers)->add(JavaTemps().keep(javaCast<GDGameLayer*>(JavaTemps().keep(group->get(i))))));
    
}


                                    }
                                
                             else 
                        if(
                                        (JavaTemps(), (dynamic_cast<const JavaBox<JavaArray<GDGameLayer*>>*>(javaRaw(value)) != nullptr))
                                    )
                        
                                    {
                                    
                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(JavaTemps().keep(JavaBoxes::unbox<JavaArray<GDGameLayer*>>(javaRaw(value)))); }))
                            {

                        if(layer != 
                                    nullptr
                                )
                        
                                    {
                                    (JavaTemps(), javaHere(layers)->add(javaRaw(layer)));
    

                                    }
                                
}


                                    }
                                
                             else 
                        if(
                                        (JavaTemps(), (dynamic_cast<const GDGameLayer*>(javaRaw(value)) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), javaHere(layers)->add(JavaTemps().keep(javaCast<GDGameLayer*>(javaRaw(value)))));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(this->arguments)->put(name, javaRaw(value)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                        }
                            
(JavaTemps(), javaHere(this->groups)->put(name, javaRaw(layers)));
    

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(layers))))
                        
                                    {
                                    (JavaTemps(), this->select(name, JavaTemps().keep(javaHere(layers)->get(int32_t(0)))));
    

                                    }
                                
}


    auto GDExtensionExpression::Frame::layers(std::string name) -> ArrayList<GDGameLayer*>*{

                        if((JavaTemps(), !javaHere(this->groups)->containsKey(name)))
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("No object argument ") +JavaString::valueOf(name))));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->groups)->get(name));;
}


    auto GDExtensionExpression::Frame::snapshot(std::string name) -> ArrayList<GDGameLayer*>*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<ArrayList<GDGameLayer*>>(JavaTemps().keep(this->layers(name))).get());
}


    auto GDExtensionExpression::Frame::select(std::string name, GDGameLayer* layer) -> void{
(JavaTemps(), javaHere(this->arguments)->put(name, javaRaw(layer)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::collect(std::string name, ArrayList<GDGameLayer*>* list) -> void{

                        if((JavaTemps(), javaHere(this->groups)->containsKey(name)))
                        
                                    {
                                    (JavaTemps(), javaHere(list)->clear());
    

                        if(
                                        (JavaTemps(), (dynamic_cast<const GDGameLayer*>(JavaTemps().keep(javaHere(this->arguments)->get(name))) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), javaHere(list)->add(JavaTemps().keep(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(this->arguments)->get(name))))));
    

                                    }
                                

                                    }
                                
                        else {
                            (JavaTemps(), GDInstructionOperands::collect(name, list));
    

                        }
                            
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::countInstances(std::string name, bool picked) -> int32_t{

                        if((JavaTemps(), javaHere(this->groups)->containsKey(name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->groups)->get(name)))->size());;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::countInstances(name, javaRaw(picked)));;
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::childKeys(std::string source) -> ArrayList<std::string>*{

    JavaFin<ArrayList<std::string>*> keys = (JavaTemps(), javaFresh(JavaNew<ArrayList<std::string>>().get()));;
    

    JavaFin<Object*> container = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(this->scene), javaRaw(source))))));;
    

                        if(
                                        (JavaTemps(), (javaIsRawMap<Map<Object*, Object*>>(javaRaw(container)) != nullptr))
                                    )
                        
                                    {
                                    
                        for (auto&& key_element : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(JavaTemps().keep((javaRawMap<Map<Object*, Object*>>(javaRaw(container)))))->keySet())); })) {
                            JavaFin<Object*> key = (JavaTemps(), javaFresh(JavaBoxes::toObject(std::move(key_element))));
                            {
(JavaTemps(), keys->add(JavaTemps().keep(JavaString::valueOf(javaRaw(key)))));
    
}

                        }
                    

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(JavaTemps().keep(container->getClass()))->isArray()))
                        
                                    {
                                    


        
                        for (
    int32_t i = 0;(JavaTemps(), i < Array::getLength(javaRaw(container))); i++)
        {
(JavaTemps(), keys->add(JavaTemps().keep(JavaString::numberText(i))));
    
}


                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(keys);
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::bindChild(std::string source, std::string key, std::string keyName, std::string valueName) -> void{

    JavaFin<Object*> container = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(this->scene), javaRaw(source))))));;
    

    JavaFin<Object*> child = 
                                        (JavaTemps(), javaFresh((javaIsRawMap<Map<Object*, Object*>>(javaRaw(container)) != nullptr)
                                    
                        ?
                                JavaBoxes::toObject(JavaTemps().keep(javaHere(JavaTemps().keep((javaRawMap<Map<Object*, Object*>>(javaRaw(container)))))->get(javaRaw(key))))
                                :

                            JavaBoxes::toObject(JavaTemps().keep(Array::get(javaRaw(container), JavaTemps().keep(Integer.parseInt(javaRaw(key))))))));;
    

                        if((JavaTemps(), !JavaString::isEmpty(keyName)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->arguments)->put(keyName, javaRaw(key)));
    

                                    }
                                

                        if((JavaTemps(), !JavaString::isEmpty(valueName)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->arguments)->put(valueName, javaRaw(child)));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::animateClones() -> void{

    JavaFin<GDGameLayer*> source = (JavaTemps(), javaFresh(this->target("Object")));;
    

                        if((JavaTemps(), javaHere(source)->isDestroyed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaVar<GDShadowClones*> shadows = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->state)->shadows))->get(javaRaw(source))));;
    

                        if(shadows == 
                                    nullptr
                                )
                        
                                    {
                                    (JavaTemps(), shadows= javaFresh(JavaNew<GDShadowClones>(javaRaw(source)).get()));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->shadows))->put(javaRaw(source), javaRaw(shadows)));
    

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(this->factories)->get("Clone"))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number("ClonesCount"))))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number("FramesGap"))))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->number("OpacityStart"))); auto&& javaOrdered6 = javaOrdered(JavaTemps().keep(this->number("OpacityEnd"))); auto&& javaOrdered7 = javaOrdered(JavaTemps().keep(this->number("ScaleEnd"))); auto&& javaOrdered8 = javaOrdered(JavaTemps().keep(JavaObjects::equals(javaRaw(Boolean::TRUE), JavaTemps().keep(this->behaviorField("MatchScaleX"))))); auto&& javaOrdered9 = javaOrdered(JavaTemps().keep(JavaObjects::equals(javaRaw(Boolean::TRUE), JavaTemps().keep(this->behaviorField("MatchScaleY"))))); auto&& javaOrdered10 = javaOrdered(JavaTemps().keep(JavaObjects::equals(javaRaw(Boolean::TRUE), JavaTemps().keep(this->behaviorField("MatchAngle"))))); auto&& javaOrdered11 = javaOrdered(JavaTemps().keep(JavaObjects::equals(javaRaw(Boolean::TRUE), JavaTemps().keep(this->behaviorField("MatchAnimation"))))); auto&& javaOrdered12 = javaOrdered(JavaTemps().keep(JavaObjects::equals(javaRaw(Boolean::TRUE), JavaTemps().keep(this->behaviorField("MatchAnimationFrame"))))); auto&& javaOrdered13 = javaOrdered(JavaTemps().keep(JavaObjects::equals(javaRaw(Boolean::TRUE), JavaTemps().keep(this->behaviorField("MatchHorizontalFlip"))))); return shadows->animate(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), std::move(javaOrdered6), std::move(javaOrdered7), std::move(javaOrdered8), std::move(javaOrdered9), std::move(javaOrdered10), std::move(javaOrdered11), std::move(javaOrdered12), std::move(javaOrdered13), JavaTemps().keep(JavaObjects::equals(javaRaw(Boolean::TRUE), JavaTemps().keep(this->behaviorField("MatchVerticalFlip"))))); }());
    
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::snapPointyGrid() -> void{

    double width = (JavaTemps(), this->number("CellWidth"));;
    

    double height = (JavaTemps(), this->number("CellHeight"));;
    

                        if(width <= 0 || height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    double offsetX = (JavaTemps(), this->number("OffsetX"));;
    

    double offsetY = (JavaTemps(), this->number("OffsetY"));;
    

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(JavaTemps().keep(this->layers("Object"))); }))
                            {

    double z = (JavaTemps(), (javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->Y() -offsetY) *4 /javaDivisor((3 *height)));;
    

    double x = (JavaTemps(), (javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->X() -offsetX) /javaDivisor(width) -0.5 *z);;
    

    double y =  -x -z;;
    

    double column = (JavaTemps(), Math::floor(x +0.5));;
    

    double row = (JavaTemps(), Math::floor(z +0.5));;
    

    double diagonal = (JavaTemps(), Math::floor(y +0.5));;
    

    double dx = (JavaTemps(), Math::abs(column -x));;
    

    double dy = (JavaTemps(), Math::abs(diagonal -y));;
    

    double dz = (JavaTemps(), Math::abs(row -z));;
    

                        if(dx > dy && dx > dz)
                        
                                    {
                                    column=  -diagonal -row;
    

                                    }
                                
                             else 
                        if(dy <= dz)
                        
                                    {
                                    row=  -column -diagonal;
    

                                    }
                                

    int32_t px = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round((column +row *0.5) *width +offsetX))));;
    

    int32_t py = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(row *0.75 *height +offsetY))));;
    
(JavaTemps(), javaHere(layer)->setPosition(px, py, JavaTemps().keep(javaHere(layer)->getZP())));
    
(JavaTemps(), javaHere(layer)->updateGDObject(int32_t(0)));
    
}

}


    auto GDExtensionExpression::Frame::setNoiseFrequency() -> void{

    std::string name = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(javaRaw(this->extension)) +JavaString::valueOf("/"))) +JavaString::valueOf(JavaTemps().keep(javaHere(this->arguments)->get("Name"))));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->noiseFrequencies))->put(name, JavaTemps().keep(Double.parseDouble(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(this->arguments)->get("Frequency"))))))));
    
}


    auto GDExtensionExpression::Frame::readNoiseFrequency() -> void{

    std::string name = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(javaRaw(this->extension)) +JavaString::valueOf("/"))) +JavaString::valueOf(JavaTemps().keep(javaHere(this->arguments)->get("Name"))));;
    
(JavaTemps(), this->result= javaFresh(javaHere(JavaTemps().keep(javaHere(this->state)->noiseFrequencies))->getOrDefault(name, 0.0)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::assign(std::string path, std::string op, std::string source) -> void{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->scene)); return this->assign(std::move(javaOrdered1), JavaTemps().keep(this->indexedPath(path)), op, javaRaw(source)); }());
    
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::assign(Object* owner, std::string path, std::string op, std::string source) -> void{

    double right = (JavaTemps(), this->number(javaRaw(source)));;
    

                        if((JavaTemps(), JavaObjects::equals("=", op)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->variables)->set(javaRaw(owner), path, right));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    double left = (JavaTemps(), javaHere(this->variables)->has(javaRaw(owner), path)
                        ?
                                JavaBoxes::value<double>(JavaTemps().keep((javaHere(this->variables)->get(javaRaw(owner), path))))
                                :

                            0);;
    



        switch ((JavaTemps(), JavaString::switchIndex(op, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"+", "-", "*", "/"}; return labels; }))) {
            case 0 /* + */: {(JavaTemps(), javaHere(this->variables)->set(javaRaw(owner), path, left +right));
    
break;

                    
}
case 1 /* - */: {(JavaTemps(), javaHere(this->variables)->set(javaRaw(owner), path, left -right));
    
break;

                    
}
case 2 /*  */: {(JavaTemps(), javaHere(this->variables)->set(javaRaw(owner), path, left *right));
    
break;

                    
}
case 3 /* / */: {(JavaTemps(), javaHere(this->variables)->set(javaRaw(owner), path, JavaTemps().keep(left /javaDivisor(right))));
    
break;

                    
}
default: {throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Assignment ") +JavaString::valueOf(op))));
}

        }       
        
    
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::firstStep(std::string event) -> bool{

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(this->target("Object")));;
    

    std::string key = (JavaTemps(), this->propertyPath(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(this->arguments)->get("Behavior")))), JavaTemps().keep(JavaString::valueOf("firstStep") +JavaString::valueOf(event))));;
    

                        if((JavaTemps(), javaHere(this->variables)->has(JavaTemps().keep(javaHere(layer)->gdObject), javaRaw(key))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(javaHere(layer)->gdObject), javaRaw(key), javaRaw(Boolean::TRUE)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::timerSeconds(JavaArray<std::string> params) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->target(JavaTemps().keep(params[0])))); return javaHere(this->state)->objectSeconds(std::move(javaOrdered1), JavaTemps().keep(this->text(JavaTemps().keep(params[1])))); }());;
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::dispatch(std::string type, JavaArray<std::string> parameters) -> Object*{

    JavaFin<GDNode*> function = (JavaTemps(), javaFresh(javaHere(this->game)->extensionNode(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::replace(type, "::", "__"))) +JavaString::valueOf("GDNode")), javaRaw(this->registry))));;
    

    bool callerSlot = 
                                    (JavaTemps(), (dynamic_cast<const GDExtensionExpression*>(javaRaw(function)) != nullptr)
                                 && JavaString::indexOf(type, "::") == JavaString::lastIndexOf(type, "::") && parameters.javaLength() > javaHere(JavaTemps().keep((javaCast<GDExtensionExpression*>(javaRaw(function)))))->names.javaLength() && 
                                    (dynamic_cast<const GDGameLayer*>(JavaTemps().keep(javaHere(this->arguments)->get(JavaTemps().keep(parameters[0])))) != nullptr))
                                ;;
    

    int32_t start = (JavaTemps(), parameters.javaLength() > 0 && (JavaString::isEmpty(JavaTemps().keep(parameters[0])) || callerSlot)
                        ?
                                1
                                :

                            0);;
    

    JavaArray<Object*> args = (JavaTemps(), JavaArray<Object*>(JavaTemps().keep(parameters.javaLength() +1)));;
    



        
                        for (
    int32_t i = start;(JavaTemps(), i < parameters.javaLength()); i++)
        {

    std::string token = (JavaTemps(), parameters[i]);;
    

    int32_t dot = (JavaTemps(), JavaString::indexOf(token, '.'));;
    

                        if((JavaTemps(), javaHere(this->factories)->containsKey(token)))
                        
                                    {
                                    (JavaTemps(), args[i -start +1]= javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->factories)->get(token)))));
    

                                    }
                                
                             else 
                        if((JavaTemps(), dot > 0 && 
                                    (javaIsRawMap<Map<Object*, Object*>>(JavaTemps().keep(javaHere(this->arguments)->get(JavaTemps().keep(JavaString::substring(token, int32_t(0), dot))))) != nullptr))
                                )
                        
                                    {
                                    (JavaTemps(), args[i -start +1]= javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(JavaTemps().keep(javaHere(this->arguments)->get(JavaTemps().keep(JavaString::substring(token, int32_t(0), dot)))), JavaTemps().keep(JavaString::substring(token, dot +1)))))));
    

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(this->arguments)->containsKey(token)))
                        
                                    {
                                    (JavaTemps(), args[i -start +1]= javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->arguments)->get(token)))));
    

                                    }
                                
                             else 
                        if(
                                    (JavaTemps(), (dynamic_cast<const GDExtensionExpression*>(javaRaw(function)) != nullptr)
                                 && javaHere(JavaTemps().keep((javaCast<GDExtensionExpression*>(javaRaw(function)))))->numericParameter(i -start +1) && !JavaString::isEmpty(token)))
                        
                                    {
                                    (JavaTemps(), args[i -start +1]= javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->number(token)))));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaString::contains(token, "::")))
                        
                                    {
                                    (JavaTemps(), args[i -start +1]= javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->property(JavaTemps().keep(JavaString::replace(token, "::this.gdUtil.", "::")))))));
    

                                    }
                                
                        else {
                            (JavaTemps(), args[i -start +1]= javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->text(token)))));
    

                        }
                            
}


                        if(
                                        (JavaTemps(), (dynamic_cast<const GDExtensionExpression*>(javaRaw(function)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<GDExtensionExpression*> action = (JavaTemps(), javaFresh(javaCast<GDExtensionExpression*>(javaRaw(function))));;
    

    std::string getterName = (JavaTemps(), action->operatorGetter());;
    

                        if((JavaTemps(), !JavaString::isEmpty(getterName) && args.javaLength() > 2 && parameters.javaLength() >= start +2))
                        
                                    {
                                    
    std::string operator_ = (JavaTemps(), parameters[start]);;
    

    double operand = (JavaTemps(), this->number(JavaTemps().keep(parameters[start +1])));;
    

    int32_t target = (JavaTemps(), action->names.javaLength() -1);;
    
(JavaTemps(), System.arraycopy(args, 3, args, 1, target -1));
    

    double value = operand;;
    

                        if((JavaTemps(), !JavaObjects::equals("=", operator_)))
                        
                                    {
                                    
    JavaFin<GDNode*> getter = (JavaTemps(), javaFresh(javaHere(this->game)->extensionNode(getterName, javaRaw(this->registry))));;
    
(JavaTemps(), getter->processExtensionParams(args, JavaTemps().keep((JavaArray<int32_t>(JavaTemps().keep(args.javaLength())))), JavaTemps().keep((JavaArray<int64_t>(JavaTemps().keep(args.javaLength())))), JavaTemps().keep((JavaArray<float>(JavaTemps().keep(args.javaLength()))))));
    

    double previous = (JavaTemps(), JavaBoxes::value<double>(JavaTemps().keep((getter->getReturnValue()))));;
    



        switch ((JavaTemps(), JavaString::switchIndex(operator_, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"+", "-", "*", "/"}; return labels; }))) {
            case 0 /* + */: {value= previous +operand;
    
break;

                    
}
case 1 /* - */: {value= previous -operand;
    
break;

                    
}
case 2 /*  */: {value= previous *operand;
    
break;

                    
}
case 3 /* / */: {(JavaTemps(), value= javaFresh(previous /javaDivisor(operand)));
    
break;

                    
}
default: {throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Unsupported operator ") +JavaString::valueOf(operator_))));
}

        }       
        
    

                                    }
                                
(JavaTemps(), args[target]= javaFresh(JavaBoxes::toObject(javaRaw(value))));
    

                                    }
                                

                                    }
                                
(JavaTemps(), function->processExtensionParams(args, JavaTemps().keep((JavaArray<int32_t>(JavaTemps().keep(args.javaLength())))), JavaTemps().keep((JavaArray<int64_t>(JavaTemps().keep(args.javaLength())))), JavaTemps().keep((JavaArray<float>(JavaTemps().keep(args.javaLength()))))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(function->getReturnValue())));
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::condition(std::string type, bool inverted, JavaArray<std::string> parameters) -> bool{

                        if(this->receiverDeleted)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(type, "PlayingCard::PlayingCard::Check")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0])))); return this->checkCard(std::move(javaOrdered1), type, JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(this->arguments)->getOrDefault(JavaTemps().keep(parameters[1]), JavaTemps().keep(parameters[1]))))), JavaTemps().keep(parameters[2])); }());

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("GlobalVolume", type)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->game)->masterVolume())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(parameters[1])); return GDInstructionOperands::compare(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->number(JavaTemps().keep(parameters[2])))); }());

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked", type) || JavaObjects::equals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked", type)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0])))); return javaHere(this->state)->justSwitched(std::move(javaOrdered1), JavaTemps().keep(JavaString::endsWith(type, "BeenChecked"))); }());

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered", type)))
                        
                                    {
                                    
    JavaFin<GDGameLayer*> button = (JavaTemps(), javaFresh(this->target(JavaTemps().keep(parameters[0]))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != (button->isVisible() && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); return javaHere(this->state)->hovered(javaRaw(button), std::move(javaOrdered1), JavaTemps().keep(javaHere(this->util)->MouseY())); }()));

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("ObjectTimer", type)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != ([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->timerSeconds(parameters))); return javaOrdered1 > this->number(JavaTemps().keep(parameters[2])); }()));

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("CompareObjectTimer", type)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->timerSeconds(parameters))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(parameters[2])); return GDInstructionOperands::compare(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->number(JavaTemps().keep(parameters[3])))); }());

                                    }
                                



        switch ((JavaTemps(), JavaString::switchIndex(type, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"VarGlobal", "NumberVariable", "BuiltinCommonInstructions::CompareNumbers", "BehaviorActivated", "Speed", "Vitesse", "MouseButtonPressed", "IsCursorOnObject", "CompareObjectText", "TextObject::String", "VarObjet", "VariableChildExists2", "BooleanVariable", "StringVariable", "CompareArgumentAsString", "TiledSpriteObject::Opacity", "SceneVariableAsBoolean", "DepartScene", "KeyFromTextPressed", "KeyFromTextReleased", "CollisionNP", "FlippableCapability::FlippableBehavior::FlippedY", "FlippedY", "FlippableCapability::FlippableBehavior::FlippedX", "FlippedX", "Distance", "ObjectVariableAsBoolean", "PosX", "PosY", "BoundingBoxCenterX", "BoundingBoxLeft", "BoundingBoxRight", "BoundingBoxCenterY", "BoundingBoxTop", "BoundingBoxBottom", "PickedInstancesCount", "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle", "PlatformBehavior::CanJump", "PlatformBehavior::IsJumping", "GetArgumentAsBoolean"}; return labels; }))) {
            case 0 /* VarGlobal */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->numericVariable(javaRaw(this->game), JavaTemps().keep(this->indexedPath(JavaTemps().keep(parameters[0])))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(parameters[1])); return GDInstructionOperands::compare(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->number(JavaTemps().keep(parameters[2])))); }());
}
case 1 /* NumberVariable */:  case 2 /* BuiltinCommonInstructions::CompareNumbers */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(parameters[0])))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(parameters[1])); return GDInstructionOperands::compare(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->number(JavaTemps().keep(parameters[2])))); }());
}
case 3 /* BehaviorActivated */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0])))); return javaHere(this->state)->enabled(std::move(javaOrdered1), JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(this->arguments)->getOrDefault(JavaTemps().keep(parameters[1]), JavaTemps().keep(parameters[1])))))); }());
}
case 4 /* Speed */:  case 5 /* Vitesse */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->speed(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0])))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(parameters[1])); return GDInstructionOperands::compare(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->number(JavaTemps().keep(parameters[2])))); }());
}
case 6 /* MouseButtonPressed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != javaHere(this->state)->pointerDown());
}
case 7 /* IsCursorOnObject */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0])))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); return javaHere(this->state)->hovered(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaHere(this->util)->MouseY())); }());
}
case 8 /* CompareObjectText */:  case 9 /* TextObject::String */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0]))))->Text())); return JavaString::compareTo(std::move(javaOrdered1_1), JavaTemps().keep(this->text(JavaTemps().keep(parameters[2])))); }())); return GDInstructionOperands::compare(std::move(javaOrdered1), JavaTemps().keep(parameters[1]), int32_t(0)); }());
}
case 10 /* VarObjet */: {
    JavaVar<GDGameLayer*> layer = (JavaTemps(), javaFresh(this->target(JavaTemps().keep(parameters[0]))));;
    

    std::string path = (JavaTemps(), this->indexedPath(JavaTemps().keep(parameters[1])));;
    

    JavaFin<Object*> current = (JavaTemps(), javaFresh(javaHere(this->variables)->has(JavaTemps().keep(javaHere(layer)->gdObject), path)
                        ?
                                JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(JavaTemps().keep(javaHere(layer)->gdObject), path)))
                                :

                            JavaBoxes::toObject(0)));;
    

    std::string numericText = (JavaTemps(), JavaString::trim(JavaTemps().keep(JavaString::valueOf(javaRaw(current)))));;
    

    double number = (JavaTemps(), JavaString::isEmpty(numericText)
                        ?
                                0
                                :

                            Double.parseDouble(numericText));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(parameters[2])); return GDInstructionOperands::compare(number, std::move(javaOrdered1), JavaTemps().keep(this->number(JavaTemps().keep(parameters[3])))); }());
}
case 11 /* VariableChildExists2 */: {
                        if((JavaTemps(), javaHere(this->arguments)->containsKey(JavaTemps().keep(parameters[0]))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->arguments)->get(JavaTemps().keep(parameters[0])))); return javaHere(this->variables)->has(std::move(javaOrdered1), JavaTemps().keep(this->text(JavaTemps().keep(parameters[1])))); }());

                                    }
                                
break;

                    
}
case 12 /* BooleanVariable */: {
                        if((JavaTemps(), JavaString::contains(JavaTemps().keep(parameters[0]), "[")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != ([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaObjects::equals(javaRaw(Boolean::TRUE), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(javaRaw(this->scene)); return javaHere(this->variables)->get(std::move(javaOrdered1_1), JavaTemps().keep(this->indexedPath(JavaTemps().keep(parameters[0])))); }())))); return javaOrdered1 == this->truth(JavaTemps().keep(parameters[1])); }()));

                                    }
                                

                        if((JavaTemps(), javaHere(this->arguments)->containsKey(JavaTemps().keep(parameters[0]))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != ([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->truth(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(this->arguments)->get(JavaTemps().keep(parameters[0])))))))); return javaOrdered1 == this->truth(JavaTemps().keep(parameters[1])); }()));

                                    }
                                

                        if((JavaTemps(), this->hasBehaviorField(JavaTemps().keep(parameters[0]))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != ([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaObjects::equals(javaRaw(Boolean::TRUE), JavaTemps().keep(this->behaviorField(JavaTemps().keep(parameters[0])))))); return javaOrdered1 == this->truth(JavaTemps().keep(parameters[1])); }()));

                                    }
                                
break;

                    
}
case 13 /* StringVariable */: {
                        if((JavaTemps(), javaHere(this->arguments)->containsKey(JavaTemps().keep(parameters[0])) || this->hasBehaviorField(JavaTemps().keep(parameters[0]))))
                        
                                    {
                                    
    JavaFin<Object*> source = (JavaTemps(), javaFresh(javaHere(this->arguments)->containsKey(JavaTemps().keep(parameters[0]))
                        ?
                                JavaBoxes::toObject(JavaTemps().keep(javaHere(this->arguments)->get(JavaTemps().keep(parameters[0]))))
                                :

                            JavaBoxes::toObject(JavaTemps().keep(this->behaviorField(JavaTemps().keep(parameters[0]))))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::compareTo(JavaTemps().keep(JavaString::valueOf(javaRaw(source))), JavaTemps().keep(this->text(JavaTemps().keep(parameters[2])))))); return GDInstructionOperands::compare(std::move(javaOrdered1), JavaTemps().keep(parameters[1]), int32_t(0)); }());

                                    }
                                
break;

                    
}
case 14 /* CompareArgumentAsString */: {
    std::string argument = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(javaHere(this->arguments)->getOrDefault(JavaTemps().keep(this->text(JavaTemps().keep(parameters[0]))), ""))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::compareTo(argument, JavaTemps().keep(this->text(JavaTemps().keep(parameters[2])))))); return GDInstructionOperands::compare(std::move(javaOrdered1), JavaTemps().keep(parameters[1]), int32_t(0)); }());
}
case 15 /* TiledSpriteObject::Opacity */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0]))))->gdObject))->opacity)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(parameters[1])); return GDInstructionOperands::compare(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->number(JavaTemps().keep(parameters[2])))); }());
}
case 16 /* SceneVariableAsBoolean */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != ([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaObjects::equals(javaRaw(Boolean::TRUE), JavaTemps().keep(javaHere(this->variables)->get(javaRaw(this->scene), JavaTemps().keep(parameters[0])))))); return javaOrdered1 == this->truth(JavaTemps().keep(parameters[1])); }()));
}
case 17 /* DepartScene */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != javaHere(this->state)->sceneStarted);
}
case 18 /* KeyFromTextPressed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != javaHere(this->state)->held(JavaTemps().keep(this->text(JavaTemps().keep(parameters[1])))));
}
case 19 /* KeyFromTextReleased */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != javaHere(this->state)->justReleased(JavaTemps().keep(this->text(JavaTemps().keep(parameters[1])))));
}
case 20 /* CollisionNP */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != this->collides(JavaTemps().keep(parameters[0]), JavaTemps().keep(parameters[1])));
}
case 21 /* FlippableCapability::FlippableBehavior::FlippedY */:  case 22 /* FlippedY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != (javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0]))))->gdObject))->scaleY < 0));
}
case 23 /* FlippableCapability::FlippableBehavior::FlippedX */:  case 24 /* FlippedX */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != (javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0]))))->gdObject))->scaleX < 0));
}
case 25 /* Distance */: {
    double dx = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(parameters[0])) +JavaString::valueOf(".CenterX()"))))); return javaOrdered1 -this->number(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(parameters[1])) +JavaString::valueOf(".CenterX()"))); }());;
    

    double dy = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(parameters[0])) +JavaString::valueOf(".CenterY()"))))); return javaOrdered1 -this->number(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(parameters[1])) +JavaString::valueOf(".CenterY()"))); }());;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != ([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(Math::hypot(dx, dy))); return javaOrdered1 <= this->number(JavaTemps().keep(parameters[2])); }()));
}
case 26 /* ObjectVariableAsBoolean */: {
    JavaFin<Object*> flag = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0]))))->gdObject)); return javaHere(this->variables)->get(std::move(javaOrdered1), JavaTemps().keep(parameters[1])); }()))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != ([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaObjects::equals(javaRaw(Boolean::TRUE), javaRaw(flag)))); return javaOrdered1 == this->truth(JavaTemps().keep(parameters[2])); }()));
}
case 27 /* PosX */:  case 28 /* PosY */: {
    double position = (JavaTemps(), this->number(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(parameters[0])) +JavaString::valueOf("."))) +JavaString::valueOf(JavaTemps().keep(JavaString::substring(type, 3))))) +JavaString::valueOf("()"))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(parameters[1])); return GDInstructionOperands::compare(position, std::move(javaOrdered1), JavaTemps().keep(this->number(JavaTemps().keep(parameters[2])))); }());
}
case 29 /* BoundingBoxCenterX */:  case 30 /* BoundingBoxLeft */:  case 31 /* BoundingBoxRight */:  case 32 /* BoundingBoxCenterY */:  case 33 /* BoundingBoxTop */:  case 34 /* BoundingBoxBottom */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(GDInstructionOperands::property(JavaTemps().keep(javaHere(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0]))))->gdObject), type))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(parameters[1])); return GDInstructionOperands::compare(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->number(JavaTemps().keep(parameters[2])))); }());
}
case 35 /* PickedInstancesCount */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(this->layers(JavaTemps().keep(parameters[0]))))->size())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(parameters[1])); return GDInstructionOperands::compare(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->number(JavaTemps().keep(parameters[2])))); }());
}
case 36 /* PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->scene)->instructions))->platforms))->moving(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0])))));
}
case 37 /* PlatformBehavior::CanJump */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->canJump(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0])))));
}
case 38 /* PlatformBehavior::IsJumping */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->jumping(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0])))));
}
case 39 /* GetArgumentAsBoolean */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != this->truth(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(this->arguments)->get(JavaTemps().keep(GDInstructionOperands::unquote(JavaTemps().keep(parameters[0])))))))));
}
default: {break;

                    
}

        }       
        
    

                        if((JavaTemps(), JavaObjects::equals(type, "LayerVisible")))
                        
                                    {
                                    
    JavaVar<GDGameLayer*> layer = (JavaTemps(), javaFresh(this->target("Object")));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != (javaHere(layer)->isVisible() && JavaObjects::equals(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->gdLayerName), JavaTemps().keep(this->text(JavaTemps().keep(parameters[1]))))));

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(type, "Visible")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != javaHere(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0]))))->isVisible());

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(type, "SourisX") || JavaObjects::equals(type, "SourisY")))
                        
                                    {
                                    
    std::string layer = (JavaTemps(), this->text(JavaTemps().keep(parameters[3])));;
    

    double coordinate = (JavaTemps(), JavaObjects::equals(type, "SourisX")
                        ?
                                [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); return javaOrdered1 +javaHere(this->state)->cameraLeft(javaRaw(layer)); }()
                                :

                            [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseY())); return javaOrdered1 +javaHere(this->state)->cameraTop(javaRaw(layer)); }());;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(parameters[1])); return GDInstructionOperands::compare(coordinate, std::move(javaOrdered1), JavaTemps().keep(this->number(JavaTemps().keep(parameters[2])))); }());

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(type, "SourisBouton")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != javaHere(this->state)->touchStarted);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(type, "Egal")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(parameters[0])))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(parameters[1])); return GDInstructionOperands::compare(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->number(JavaTemps().keep(parameters[2])))); }());

                                    }
                                

    int32_t property = (JavaTemps(), JavaString::lastIndexOf(type, "::Property"));;
    

                        if(property > 0)
                        
                                    {
                                    
    std::string name = (JavaTemps(), this->propertyPath(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(this->arguments)->get(JavaTemps().keep(parameters[1]))))), JavaTemps().keep(JavaString::substring(type, property +10))));;
    

    JavaFin<Object*> value = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(JavaTemps().keep(javaHere(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0]))))->gdObject), name)))));;
    

                        if((JavaTemps(), parameters.javaLength() == 2))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != JavaObjects::equals(javaRaw(Boolean::TRUE), javaRaw(value)));

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const JavaStringObject*>(javaRaw(value)) != nullptr))
                                    )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::compareTo(JavaTemps().keep((JavaBoxes::unbox<std::string>(javaRaw(value)))), JavaTemps().keep(this->text(JavaTemps().keep(parameters[3])))))); return GDInstructionOperands::compare(std::move(javaOrdered1), JavaTemps().keep(parameters[2]), int32_t(0)); }());

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaBoxes::value<double>(javaRaw((value))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(parameters[2])); return GDInstructionOperands::compare(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->number(JavaTemps().keep(parameters[3])))); }());

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(type, JavaTemps().keep(JavaString::valueOf(javaRaw(this->extension)) +JavaString::valueOf("::")))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != JavaObjects::equals(javaRaw(Boolean::TRUE), JavaTemps().keep(this->dispatch(type, parameters))));

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("VarScene", type)))
                        
                                    {
                                    
                        if((JavaTemps(), JavaString::endsWith(JavaTemps().keep(parameters[0]), "]")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(parameters[0])))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(parameters[1])); return GDInstructionOperands::compare(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->number(JavaTemps().keep(parameters[2])))); }());

                                    }
                                

    std::string path = (JavaTemps(), this->indexedPath(JavaTemps().keep(parameters[0])));;
    

    JavaFin<Object*> left = (JavaTemps(), javaFresh(javaHere(this->variables)->has(javaRaw(this->scene), path)
                        ?
                                JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(this->scene), path)))
                                :

                            JavaBoxes::toObject(0)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaBoxes::value<double>(javaRaw((left))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(parameters[1])); return GDInstructionOperands::compare(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->number(JavaTemps().keep(parameters[2])))); }());

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("Angle", type)))
                        
                                    {
                                    
    JavaVar<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(this->arguments)->get(JavaTemps().keep(parameters[0]))))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(inverted != [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->Angle())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(parameters[1])); return GDInstructionOperands::compare(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->number(JavaTemps().keep(parameters[2])))); }());

                                    }
                                

    JavaFin<GDInstruction*> instruction = (JavaTemps(), javaFresh(JavaNew<GDInstruction>(javaOrdered(javaRaw(this->scene)),javaOrdered( javaRaw(this->game)), JavaTemps().keep((JavaArray<BasicArrayList*>(0))), type, inverted, parameters).get()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(instruction->arguments))->putAll(javaRaw(this->arguments)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(instruction->execute());;
}


    auto GDExtensionExpression::Frame::truth(std::string value) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::equalsIgnoreCase("true", javaRaw(value)) || JavaString::equalsIgnoreCase("yes", javaRaw(value)) || JavaObjects::equals("1", javaRaw(value)));
}


    auto GDExtensionExpression::Frame::overlap(GDGameLayer* a, GDGameLayer* b) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(a != b && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(a)->gdObject))->X())); return javaOrdered1 < javaHere(JavaTemps().keep(javaHere(b)->gdObject))->X2(); }() && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(a)->gdObject))->X2())); return javaOrdered1 > javaHere(JavaTemps().keep(javaHere(b)->gdObject))->X(); }() && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(a)->gdObject))->Y())); return javaOrdered1 < javaHere(JavaTemps().keep(javaHere(b)->gdObject))->Y2(); }() && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(a)->gdObject))->Y2())); return javaOrdered1 > javaHere(JavaTemps().keep(javaHere(b)->gdObject))->Y(); }());
}


    auto GDExtensionExpression::Frame::collides(std::string first, std::string second) -> bool{

                        if((JavaTemps(), !javaHere(this->arguments)->containsKey(first)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<GDGameLayer*> a = (JavaTemps(), javaFresh(this->target(first)));;
    

                        for (JavaFin<GDGameLayer*> b : javaRange([&] { return javaIterable(JavaTemps().keep(this->layers(second))); }))
                            {

                        if((JavaTemps(), this->overlap(javaRaw(a), javaRaw(b))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDExtensionExpression::Frame::separate(GDGameLayer* a, GDGameLayer* b) -> void{

                        if((JavaTemps(), !this->overlap(javaRaw(a), javaRaw(b))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t left = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(b)->gdObject))->X())); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(a)->gdObject))->X2(); }());;
    

    int32_t right = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(b)->gdObject))->X2())); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(a)->gdObject))->X(); }());;
    

    int32_t top = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(b)->gdObject))->Y())); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(a)->gdObject))->Y2(); }());;
    

    int32_t bottom = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(b)->gdObject))->Y2())); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(a)->gdObject))->Y(); }());;
    

    int32_t dx = (JavaTemps(), Math::abs(javaRaw(left)) < Math::abs(right)
                        ?
                                javaRaw(left)
                                :

                            right);;
    

    int32_t dy = (JavaTemps(), Math::abs(top) < Math::abs(bottom)
                        ?
                                top
                                :

                            bottom);;
    

    bool horizontal = (JavaTemps(), Math::abs(dx) < Math::abs(dy));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(a)->gdObject))->X() +(horizontal
                        ?
                                dx
                                :

                            0))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(a)->gdObject))->Y() +(horizontal
                        ?
                                0
                                :

                            dy))); return javaHere(a)->setPosition(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaHere(a)->getZP())); }());
    
(JavaTemps(), javaHere(a)->updateGDObject(int32_t(0)));
    
}


    auto GDExtensionExpression::Frame::target(std::string name) -> GDGameLayer*{

    JavaFin<Object*> value = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->arguments)->get(name)))));;
    

                        if((JavaTemps(), !((dynamic_cast<const GDGameLayer*>(javaRaw(value)) != nullptr))))
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Missing object ") +JavaString::valueOf(name))));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaCast<GDGameLayer*>(javaRaw(value)));
}


    auto GDExtensionExpression::Frame::propertyPath(std::string behavior, std::string property) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("__behavior.") +JavaString::valueOf(behavior))) +JavaString::valueOf("."))) +JavaString::valueOf(property));
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::defaultValue(std::string key, std::string type, std::string value) -> void{

    std::string path = (JavaTemps(), this->propertyPath(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(this->arguments)->get("Behavior")))), javaRaw(key)));;
    

    JavaFin<GDGameLayer*> owner = (JavaTemps(), javaFresh(this->target("Object")));;
    

                        if((JavaTemps(), !javaHere(this->variables)->has(JavaTemps().keep(javaHere(owner)->gdObject), path)))
                        
                                    {
                                    
    JavaVar<Object*> initial;;
    

                        if((JavaTemps(), JavaObjects::equals(type, "Number")))
                        
                                    {
                                    (JavaTemps(), initial= javaFresh(JavaString::isEmpty(javaRaw(value))
                        ?
                                JavaBoxes::toObject(0.0)
                                :

                            JavaBoxes::toObject(JavaTemps().keep(Double.parseDouble(JavaTemps().keep(JavaString::replace(javaRaw(value), ',', '.')))))));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(type, "Boolean")))
                        
                                    {
                                    (JavaTemps(), initial= javaFresh(JavaBoxes::toObject(JavaTemps().keep(Boolean::valueOf(javaRaw(value))))));
    

                                    }
                                
                        else {
                            (JavaTemps(), initial= javaFresh(JavaBoxes::toObject(javaRaw(value))));
    

                        }
                            
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(javaHere(owner)->gdObject), path, javaRaw(initial)));
    

                                    }
                                
}


    auto GDExtensionExpression::Frame::fieldPath(std::string key) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->propertyPath(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(this->arguments)->get("Behavior")))), javaRaw(key)));;
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::hasBehaviorField(std::string key) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->arguments)->containsKey("Behavior") && 
                                    (dynamic_cast<const GDGameLayer*>(JavaTemps().keep(javaHere(this->arguments)->get("Object"))) != nullptr)
                                 && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(this->target("Object")))->gdObject)); return javaHere(this->variables)->has(std::move(javaOrdered1), JavaTemps().keep(this->fieldPath(javaRaw(key)))); }());
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::behaviorField(std::string key) -> Object*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(this->target("Object")))->gdObject)); return javaHere(this->variables)->get(std::move(javaOrdered1), JavaTemps().keep(this->fieldPath(javaRaw(key)))); }())));
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::text(std::string value) -> std::string{

    std::string expression = (JavaTemps(), JavaString::trim(javaRaw(value)));;
    

                        if((JavaTemps(), !javaHere(this->arguments)->containsKey(expression) && this->hasBehaviorField(expression)))
                        
                                    {
                                    
    JavaFin<Object*> field = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->behaviorField(expression)))));;
    

                        if(
                                        (JavaTemps(), (dynamic_cast<const JavaStringObject*>(javaRaw(field)) != nullptr))
                                    )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::unbox<std::string>(javaRaw(field)));

                                    }
                                

                                    }
                                

    int32_t dot = (JavaTemps(), JavaString::indexOf(expression, '.'));;
    

    int32_t separator = (JavaTemps(), JavaString::indexOf(expression, "::"));;
    

                        if((JavaTemps(), dot > 0 && separator > dot && JavaString::endsWith(expression, "()") && JavaString::indexOf(expression, '(') == JavaString::length(expression) -2 && 
                                    (dynamic_cast<const GDGameLayer*>(JavaTemps().keep(javaHere(this->arguments)->get(JavaTemps().keep(JavaString::substring(expression, int32_t(0), dot))))) != nullptr)
                                 && JavaString::indexOf(expression, ' ') < 0 && JavaString::indexOf(expression, '+') < 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(this->property(JavaTemps().keep(JavaString::replace(expression, "::this.gdUtil.", "::"))))));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::text(javaRaw(value)));;
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::property(std::string expression) -> Object*{

    int32_t dot = (JavaTemps(), JavaString::indexOf(expression, '.'));;
    

    int32_t marker = (JavaTemps(), JavaString::indexOf(expression, "::"));;
    

    std::string name = (JavaTemps(), JavaString::substring(expression, dot +1, marker));;
    

    std::string behavior = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(javaHere(this->arguments)->getOrDefault(name, name))));;
    

    JavaFin<GDGameLayer*> owner = (JavaTemps(), javaFresh(this->target(JavaTemps().keep(JavaString::substring(expression, int32_t(0), dot)))));;
    

    std::string member = (JavaTemps(), JavaString::substring(expression, marker +2, JavaTemps().keep(JavaString::length(expression) -2)));;
    

                        if((JavaTemps(), JavaObjects::equals("PlayingCard", behavior) || (JavaObjects::equals("Behavior", name) && JavaObjects::equals("PlayingCard", javaRaw(this->behaviorType)))))
                        
                                    {
                                    
                        if((JavaTemps(), JavaObjects::equals("Value", member) || JavaObjects::equals("SuiteId", member) || JavaObjects::equals("Id", member)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(GDInstructionOperands::cardNumber(JavaTemps().keep(this->cardId(javaRaw(owner), behavior)), member))));

                                    }
                                

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(member, "MaxSpeed")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->maximumSpeed(javaRaw(owner)))));

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(member, "Property")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(owner)->gdObject)); return javaHere(this->variables)->get(std::move(javaOrdered1), JavaTemps().keep(this->propertyPath(behavior, JavaTemps().keep(JavaString::substring(member, 8))))); }())));

                                    }
                                

    std::string type = (JavaTemps(), JavaObjects::equals("Behavior", name) && !JavaString::isEmpty(javaRaw(this->behaviorType))
                        ?
                                javaRaw(this->behaviorType)
                                :

                            behavior);;
    

    JavaFin<GDNode*> node = (JavaTemps(), javaFresh(javaHere(this->game)->extensionNode(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(javaRaw(this->extension)) +JavaString::valueOf("__"))) +JavaString::valueOf(type))) +JavaString::valueOf("__"))) +JavaString::valueOf(member))) +JavaString::valueOf("GDNode")), javaRaw(this->registry))));;
    
(JavaTemps(), node->processExtensionParams(JavaTemps().keep((JavaArray<Object*>
                                                {
                                                    JavaTemps().keep(JavaBoxes::toObject(this)),JavaTemps().keep(JavaBoxes::toObject(javaRaw(owner))),JavaTemps().keep(JavaBoxes::toObject(behavior))
                                                })), JavaTemps().keep((JavaArray<int32_t>(3))), JavaTemps().keep((JavaArray<int64_t>(3))), JavaTemps().keep((JavaArray<float>(3)))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(node->getReturnValue())));
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::number(std::string source) -> double{

    std::string expression = (JavaTemps(), JavaString::replace(JavaTemps().keep(JavaString::replace(JavaTemps().keep(JavaString::trim(javaRaw(source))), "::this.gdUtil.", "::")), "this.gdUtil.", ""));;
    

                        if((JavaTemps(), JavaString::startsWith(expression, "PlayingCard::")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::number(expression));;

                                    }
                                

                        if((JavaTemps(), this->hasBehaviorField(expression) && 
                                    (dynamic_cast<const JavaNumber*>(JavaTemps().keep(this->behaviorField(expression))) != nullptr))
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::value<double>(JavaTemps().keep((this->behaviorField(expression)))));;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(expression, "Inventories[")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::number(JavaTemps().keep(this->structurePath(expression))));;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(expression, "round(") && JavaString::endsWith(expression, ")")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::round(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(expression, 6, JavaTemps().keep(JavaString::length(expression) -1)))))));;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(expression, "RandomFloatInRange(") && JavaString::endsWith(expression, ")")))
                        
                                    {
                                    
    std::string args = (JavaTemps(), JavaString::substring(expression, 19, JavaTemps().keep(JavaString::length(expression) -1)));;
    

    int32_t split = (JavaTemps(), GDInstructionOperands::operator_(args, ","));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(args, int32_t(0), split))))); return javaHere(this->util)->RandomFloatInRange(std::move(javaOrdered1), JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(args, split +1))))); }());;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(expression, "max(") && JavaString::endsWith(expression, ")")))
                        
                                    {
                                    
    std::string args = (JavaTemps(), JavaString::substring(expression, 4, JavaTemps().keep(JavaString::length(expression) -1)));;
    

    int32_t split = (JavaTemps(), GDInstructionOperands::operator_(args, ","));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(args, int32_t(0), split))))); return Math::max(std::move(javaOrdered1), JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(args, split +1))))); }());;

                                    }
                                

    int32_t dot = (JavaTemps(), JavaString::indexOf(expression, '.'));;
    

                        if((JavaTemps(), dot > 0 && JavaString::indexOf(expression, "::") > dot && 
                                    (dynamic_cast<const GDGameLayer*>(JavaTemps().keep(javaHere(this->arguments)->get(JavaTemps().keep(JavaString::substring(expression, int32_t(0), dot))))) != nullptr)
                                 && JavaString::endsWith(expression, "()") && JavaString::indexOf(expression, '(') == JavaString::length(expression) -2 && JavaString::indexOf(expression, '*') < 0 && JavaString::indexOf(expression, '/') < 0 && JavaString::indexOf(expression, '+') < 0 && JavaString::indexOf(expression, '-') < 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::value<double>(JavaTemps().keep((this->property(expression)))));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::number(expression));;
}


    auto GDExtensionExpression::Frame::paintColor(GDPrimitiveDrawing* drawing, std::string color, int32_t alpha) -> void{

    int32_t first = (JavaTemps(), JavaString::indexOf(color, ';'));;
    

    int32_t last = (JavaTemps(), JavaString::lastIndexOf(color, ';'));;
    

    int32_t rgb = (JavaTemps(), Integer.parseInt(JavaTemps().keep(JavaString::substring(color, int32_t(0), first))) *65536 +Integer.parseInt(JavaTemps().keep(JavaString::substring(color, first +1, last))) *256 +Integer.parseInt(JavaTemps().keep(JavaString::substring(color, last +1))));;
    
(JavaTemps(), javaHere(drawing)->addFillColor(JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->createInstanceA(alpha<<24, rgb))));
    
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::draw(std::string kind, JavaArray<std::string> args) -> void{

    JavaFin<GDPrimitiveDrawing*> drawing = (JavaTemps(), javaFresh(javaCast<GDPrimitiveDrawing*>(JavaTemps().keep(javaHere(JavaTemps().keep(this->target(JavaTemps().keep(args[0]))))->primitiveDrawing))));;
    



        switch ((JavaTemps(), JavaString::switchIndex(kind, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"FillOpacity", "OutlineOpacity", "OutlineSize", "FillColor", "OutlineColor", "Rectangle", "Circle"}; return labels; }))) {
            case 0 /* FillOpacity */: {(JavaTemps(), this->opacity= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(args[2]))))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 1 /* OutlineOpacity */: {(JavaTemps(), this->outlineOpacity= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(args[2]))))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 2 /* OutlineSize */: {(JavaTemps(), this->outlineWidth= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(args[2]))))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 3 /* FillColor */: {(JavaTemps(), this->fillColor= javaFresh(this->color(JavaTemps().keep(args[1]))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 4 /* OutlineColor */: {(JavaTemps(), this->outlineColor= javaFresh(this->color(JavaTemps().keep(args[1]))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 5 /* Rectangle */: {
    int32_t x = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(args[1])))));;
    

    int32_t y = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(args[2])))));;
    

    int32_t right = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(args[3])))));;
    

    int32_t bottom = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(args[4])))));;
    

    int32_t border = this->outlineWidth;;
    

                        if(border > 0)
                        
                                    {
                                    (JavaTemps(), this->paintColor(javaRaw(drawing), javaRaw(this->outlineColor), javaRaw(this->outlineOpacity)));
    
(JavaTemps(), javaHere(drawing)->addFillRectangle(x, y, right, bottom));
    

                                    }
                                
(JavaTemps(), this->paintColor(javaRaw(drawing), javaRaw(this->fillColor), javaRaw(this->opacity)));
    
(JavaTemps(), javaHere(drawing)->addFillRectangle(x +border, y +border, right -border, bottom -border));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 6 /* Circle */: {
    int32_t cx = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(args[1])))));;
    

    int32_t cy = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(args[2])))));;
    

    int32_t radius = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(args[3])))));;
    
(JavaTemps(), this->paintColor(javaRaw(drawing), javaRaw(this->fillColor), javaRaw(this->opacity)));
    



        
                        for (
    int32_t row =  -radius;row <= radius; row++)
        {

    int32_t chord = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::sqrt(static_cast<double>(radius) *radius -static_cast<double>(row) *row))));;
    
(JavaTemps(), javaHere(drawing)->addFillRectangle(cx -chord, cy +row, cx +chord +1, cy +row +1));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
default: {throw (JavaTemps(), UnsupportedOperationException(JavaTemps().keep(JavaString::valueOf("Primitive drawing ") +JavaString::valueOf(kind))));
}

        }       
        
    
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::color(std::string arg) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::contains(arg, "::")
                        ?
                                JavaString::valueOf(JavaTemps().keep(this->property(JavaTemps().keep(JavaString::replace(arg, "::this.gdUtil.", "::")))))
                                :

                            this->text(arg));;
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::action(std::string type, bool inverted, JavaArray<std::string> parameters) -> void{

                        if(this->receiverDeleted)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                



        switch ((JavaTemps(), JavaString::switchIndex(type, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"PlayingCard::PlayingCard::SetCardId", "Tween::TweenBehavior::AddObjectWidthTween2", "Tween::TweenBehavior::AddObjectHeightTween2", "TextObject::ChangeColor", "TextObject::ShowShadow", "TextObject::SetOutline", "TextObject::SetShadow", "TextObject::Text::SetFontSize", "TextObject::String", "TiledSpriteObject::Opacity", "SetX", "SetY", "RotateTowardAngle", "SetAngle", "AddForceTowardPosition", "RotateTowardPosition", "AddForceAL", "ClearForces", "Arreter", "SetNumberVariable", "SetBooleanVariable", "SetStringVariable", "PlaySound", "SceneVariablePushNumber", "SceneVariableRemoveAt", "GlobalVariableRemoveAt", "GlobalVariablePushString", "PushStringToObjectVariable", "CopyVariableToArgument", "CopyVariableToArgument2", "CopyArgumentToVariable", "CopyArgumentToVariable2", "SetZOrder", "VariableRemoveChild", "ResetTimer", "RemoveTimer", "ModVarGlobal", "ModVarGlobalTxt", "SetGlobalVariableAsBoolean", "ResetObjectTimer", "RemoveObjectTimer", "SetReturnBoolean", "SetReturnString", "EnableEffect", "SetEffectStringParameter", "SetSceneVariableAsBoolean", "Create", "ChangeWidth", "ChangeHeight", "Delete", "TopDownMovementBehavior::SimulateLeftKey", "TopDownMovementBehavior::SimulateRightKey", "TopDownMovementBehavior::SimulateUpKey", "TopDownMovementBehavior::SimulateDownKey", "PlatformBehavior::SimulateRightKey", "PlatformBehavior::SimulateLeftKey", "PlatformBehavior::MaxSpeed", "PlatformBehavior::IgnoreDefaultControls", "PlatformBehavior::ChangePlatformType", "SetBooleanObjectVariable", "SetObjectVariableAsBoolean", "SeparateFromObjects", "SetStringObjectVariable", "SetNumberObjectVariable", "ModVarObjet"}; return labels; }))) {
            case 0 /* PlayingCard::PlayingCard::SetCardId */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0])))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(this->arguments)->getOrDefault(JavaTemps().keep(parameters[1]), JavaTemps().keep(parameters[1])))))); return this->setCardId(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->number(JavaTemps().keep(parameters[2])))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 1 /* Tween::TweenBehavior::AddObjectWidthTween2 */:  case 2 /* Tween::TweenBehavior::AddObjectHeightTween2 */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0])))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->text(JavaTemps().keep(parameters[2])))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(JavaString::endsWith(type, "WidthTween2"))); auto&& javaOrdered4 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(parameters[3])))); auto&& javaOrdered5 = javaOrdered(JavaTemps().keep(this->text(JavaTemps().keep(parameters[4])))); auto&& javaOrdered6 = javaOrdered(JavaTemps().keep(javaHere(this->state)->sceneTime())); auto&& javaOrdered7 = javaOrdered(JavaTemps().keep(javaNumberCast<int64_t>(JavaTemps().keep((1000 *this->number(JavaTemps().keep(parameters[5]))))))); return javaHere(JavaTemps().keep(javaHere(this->state)->tweens))->startSize(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), std::move(javaOrdered4), std::move(javaOrdered5), std::move(javaOrdered6), std::move(javaOrdered7), JavaTemps().keep(this->truth(JavaTemps().keep(parameters[6])))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 3 /* TextObject::ChangeColor */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0]))))->textStyle())); return javaHere(javaOrdered1)->color= GDRichText::rgb(JavaTemps().keep(this->text(JavaTemps().keep(parameters[1])))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 4 /* TextObject::ShowShadow */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0]))))->textStyle())); return javaHere(javaOrdered1)->shadow= JavaObjects::equals("yes", JavaTemps().keep(parameters[1])) || Boolean::parseBoolean(JavaTemps().keep(parameters[1])); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 5 /* TextObject::SetOutline */: {
    JavaFin<GDRichText*> outline = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0]))))->textStyle()));;
    
(JavaTemps(), outline->outline= javaFresh(GDRichText::rgb(JavaTemps().keep(this->text(JavaTemps().keep(parameters[1]))))));
    
(JavaTemps(), outline->outlineWidth= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(parameters[2]))))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 6 /* TextObject::SetShadow */: {
    JavaFin<GDRichText*> shadow = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0]))))->textStyle()));;
    
(JavaTemps(), shadow->shadowColor= javaFresh(GDRichText::rgb(JavaTemps().keep(this->text(JavaTemps().keep(parameters[1]))))));
    
(JavaTemps(), shadow->distance= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(parameters[3]))))));
    
(JavaTemps(), shadow->direction= javaFresh(this->number(JavaTemps().keep(parameters[4]))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 7 /* TextObject::Text::SetFontSize */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0]))))->textStyle())); return javaHere(javaOrdered1)->size= Math::max(1, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(parameters[2])))))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 8 /* TextObject::String */: {
    JavaFin<GDGameLayer*> label = (JavaTemps(), javaFresh(this->target(JavaTemps().keep(parameters[0]))));;
    

    std::string content = (JavaTemps(), this->text(JavaTemps().keep(parameters[2])));;
    
(JavaTemps(), label->setText(JavaTemps().keep(JavaObjects::equals("+", JavaTemps().keep(parameters[1]))
                        ?
                                JavaString::valueOf(JavaTemps().keep(label->Text())) +JavaString::valueOf(content)
                                :

                            content)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 9 /* TiledSpriteObject::Opacity */:  case 10 /* SetX */:  case 11 /* SetY */: {
    std::string eventAction = (JavaTemps(), JavaObjects::equals(type, "SetX")
                        ?
                                "MettreX"
                                :

                            (JavaObjects::equals(type, "SetY")
                        ?
                                "MettreY"
                                :

                            (JavaObjects::equals(type, "TiledSpriteObject::Opacity")
                        ?
                                "Opacity"
                                :

                            type)));;
    

    JavaArray<std::string> actionArgs = (JavaTemps(), Arrays::copyOf(parameters, JavaTemps().keep(parameters.javaLength())));;
    

                        if((JavaTemps(), JavaObjects::equals(type, "SetX") || JavaObjects::equals(type, "SetY")))
                        
                                    {
                                    (JavaTemps(), actionArgs[2]= javaFresh(JavaString::numberText(JavaTemps().keep(this->number(JavaTemps().keep(parameters[2]))))));
    

                                    }
                                

    JavaFin<GDInstruction*> action = (JavaTemps(), javaFresh(JavaNew<GDInstruction>(javaOrdered(javaRaw(this->scene)),javaOrdered( javaRaw(this->game)), JavaTemps().keep((JavaArray<BasicArrayList*>(0))), eventAction, false, actionArgs).get()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(action->arguments))->putAll(javaRaw(this->arguments)));
    
(JavaTemps(), action->execute());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 12 /* RotateTowardAngle */: {
    JavaFin<GDGameLayer*> turning = (JavaTemps(), javaFresh(this->target(JavaTemps().keep(parameters[0]))));;
    

    double difference = (JavaTemps(), Math::IEEEremainder(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(parameters[1])))); return javaOrdered1 -javaHere(JavaTemps().keep(turning->gdObject))->Angle(); }()), 360.0));;
    

    double speedLimit = (JavaTemps(), Math::abs(JavaTemps().keep(this->number(JavaTemps().keep(parameters[2])))));;
    

    double maxTurn = (JavaTemps(), speedLimit == 0
                        ?
                                180
                                :

                            speedLimit *javaHere(this->util)->TimeDelta());;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->rotate(javaRaw(turning), JavaTemps().keep(Math::max( -maxTurn, JavaTemps().keep(Math::min(maxTurn, difference))))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 13 /* SetAngle */: {
    JavaFin<GDGameLayer*> rotated = (JavaTemps(), javaFresh(this->target(JavaTemps().keep(parameters[0]))));;
    
(JavaTemps(), javaHere(JavaTemps().keep(rotated->gdObject))->setAngle(JavaTemps().keep(javaNumberCast<int16_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->number(JavaTemps().keep(parameters[2]))))))), javaRaw(rotated)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 14 /* AddForceTowardPosition */:  case 15 /* RotateTowardPosition */: {
    JavaFin<GDGameLayer*> aimed = (JavaTemps(), javaFresh(this->target(JavaTemps().keep(parameters[0]))));;
    

    double dx = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(parameters[1])))); return javaOrdered1 -javaHere(JavaTemps().keep(aimed->gdObject))->CenterX(); }());;
    

    double dy = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(parameters[2])))); return javaOrdered1 -javaHere(JavaTemps().keep(aimed->gdObject))->CenterY(); }());;
    

                        if(dx == 0 && dy == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    double direction = (JavaTemps(), Math::toDegrees(JavaTemps().keep(Math::atan2(dy, dx))));;
    

                        if((JavaTemps(), JavaObjects::equals("AddForceTowardPosition", type)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->add(javaRaw(aimed), direction, JavaTemps().keep(this->number(JavaTemps().keep(parameters[3])))));
    

                                    }
                                
                        else {
                            
    double current = (JavaTemps(), javaHere(JavaTemps().keep(aimed->gdObject))->Angle());;
    

    double speed = (JavaTemps(), Math::abs(JavaTemps().keep(this->number(JavaTemps().keep(parameters[3])))));;
    

    double limit = (JavaTemps(), speed == 0
                        ?
                                180
                                :

                            speed *javaHere(this->util)->TimeDelta());;
    

    double turn = (JavaTemps(), Math::IEEEremainder(direction -current, 360));;
    
(JavaTemps(), javaHere(JavaTemps().keep(aimed->gdObject))->setAngle(JavaTemps().keep(javaNumberCast<int16_t>(JavaTemps().keep(Math::round(JavaTemps().keep(current +Math::max( -limit, JavaTemps().keep(Math::min(limit, turn)))))))), javaRaw(aimed)));
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 16 /* AddForceAL */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0])))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(parameters[1])))); return javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->add(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->number(JavaTemps().keep(parameters[2])))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 17 /* ClearForces */:  case 18 /* Arreter */: {(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->stop(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0])))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 19 /* SetNumberVariable */: {
                        if((JavaTemps(), this->hasBehaviorField(JavaTemps().keep(parameters[0]))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(this->target("Object")))->gdObject)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->fieldPath(JavaTemps().keep(parameters[0])))); return this->assign(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(parameters[1]), JavaTemps().keep(parameters[2])); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), this->assign(JavaTemps().keep(parameters[0]), JavaTemps().keep(parameters[1]), JavaTemps().keep(parameters[2])));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 20 /* SetBooleanVariable */: {
                        if((JavaTemps(), this->hasBehaviorField(JavaTemps().keep(parameters[0]))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(this->target("Object")))->gdObject)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->fieldPath(JavaTemps().keep(parameters[0])))); return javaHere(this->variables)->set(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->truth(JavaTemps().keep(parameters[1])))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
break;

                    
}
case 21 /* SetStringVariable */: {
                        if((JavaTemps(), !this->hasBehaviorField(JavaTemps().keep(parameters[0])) && JavaObjects::equals("=", JavaTemps().keep(parameters[1]))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->scene)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->indexedPath(JavaTemps().keep(parameters[0])))); return javaHere(this->variables)->set(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->text(JavaTemps().keep(parameters[2])))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), this->hasBehaviorField(JavaTemps().keep(parameters[0]))))
                        
                                    {
                                    
    std::string prefix = (JavaTemps(), JavaObjects::equals("+", JavaTemps().keep(parameters[1]))
                        ?
                                JavaString::valueOf(JavaTemps().keep(this->behaviorField(JavaTemps().keep(parameters[0]))))
                                :

                            "");;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(this->target("Object")))->gdObject)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->fieldPath(JavaTemps().keep(parameters[0])))); return javaHere(this->variables)->set(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(JavaString::valueOf(prefix) +JavaString::valueOf(JavaTemps().keep(this->text(JavaTemps().keep(parameters[2])))))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
break;

                    
}
case 22 /* PlaySound */: {(JavaTemps(), javaHere(this->game)->playExtensionSound(JavaTemps().keep(parameters[1])));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 23 /* SceneVariablePushNumber */:  case 24 /* SceneVariableRemoveAt */:  case 25 /* GlobalVariableRemoveAt */:  case 26 /* GlobalVariablePushString */:  case 27 /* PushStringToObjectVariable */:  case 28 /* CopyVariableToArgument */:  case 29 /* CopyVariableToArgument2 */:  case 30 /* CopyArgumentToVariable */:  case 31 /* CopyArgumentToVariable2 */:  case 32 /* SetZOrder */:  case 33 /* VariableRemoveChild */: {
    std::string operation = (JavaTemps(), JavaObjects::equals("CopyArgumentToVariable", type)
                        ?
                                "CopyArgumentToVariable2"
                                :

                            type);;
    

    bool copyOut = (JavaTemps(), JavaObjects::equals(type, "CopyVariableToArgument") || JavaObjects::equals(type, "CopyVariableToArgument2"));;
    

    JavaArray<std::string> operands = (JavaTemps(), copyOut
                        ?
                                JavaArray<std::string>{JavaTemps().keep(parameters[0]),JavaTemps().keep(this->indexedPath(JavaTemps().keep(parameters[1])))}
                                :

                            parameters);;
    

    JavaFin<GDInstruction*> instruction = (JavaTemps(), javaFresh(JavaNew<GDInstruction>(javaOrdered(javaRaw(this->scene)),javaOrdered( javaRaw(this->game)), JavaTemps().keep((JavaArray<BasicArrayList*>(0))), operation, false, operands).get()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(instruction->arguments))->putAll(javaRaw(this->arguments)));
    
(JavaTemps(), instruction->execute());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 34 /* ResetTimer */: {(JavaTemps(), javaHere(this->state)->resetTimer(JavaTemps().keep(this->text(JavaTemps().keep(parameters[1])))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 35 /* RemoveTimer */: {(JavaTemps(), javaHere(this->state)->removeTimer(JavaTemps().keep(this->text(JavaTemps().keep(parameters[1])))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 36 /* ModVarGlobal */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->indexedPath(JavaTemps().keep(parameters[0])))); return this->assign(javaRaw(this->game), std::move(javaOrdered1), JavaTemps().keep(parameters[1]), JavaTemps().keep(parameters[2])); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 37 /* ModVarGlobalTxt */: 

                            {
                            
    std::string path = (JavaTemps(), this->indexedPath(JavaTemps().keep(parameters[0])));;
    

    std::string before = (JavaTemps(), JavaObjects::equals("+", JavaTemps().keep(parameters[1])) && javaHere(this->variables)->has(javaRaw(this->game), path)
                        ?
                                JavaString::valueOf(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(this->game), path)))
                                :

                            "");;
    
(JavaTemps(), javaHere(this->variables)->set(javaRaw(this->game), path, JavaTemps().keep(JavaString::valueOf(before) +JavaString::valueOf(JavaTemps().keep(this->text(JavaTemps().keep(parameters[2])))))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                            }
                    

case 38 /* SetGlobalVariableAsBoolean */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->indexedPath(JavaTemps().keep(parameters[0])))); return javaHere(this->variables)->set(javaRaw(this->game), std::move(javaOrdered1), JavaTemps().keep(this->truth(JavaTemps().keep(parameters[1])))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 39 /* ResetObjectTimer */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0])))); return javaHere(this->state)->resetObjectTimer(std::move(javaOrdered1), JavaTemps().keep(this->text(JavaTemps().keep(parameters[1])))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 40 /* RemoveObjectTimer */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0])))); return javaHere(this->state)->removeObjectTimer(std::move(javaOrdered1), JavaTemps().keep(this->text(JavaTemps().keep(parameters[1])))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 41 /* SetReturnBoolean */: {(JavaTemps(), this->returned= javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->truth(JavaTemps().keep(parameters[0]))))));
    
this->hasReturn= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 42 /* SetReturnString */: {(JavaTemps(), this->returned= javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->text(JavaTemps().keep(parameters[0]))))));
    
this->hasReturn= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 43 /* EnableEffect */:  case 44 /* SetEffectStringParameter */: {
    JavaFin<GDInstruction*> effect = (JavaTemps(), javaFresh(JavaNew<GDInstruction>(javaOrdered(javaRaw(this->scene)),javaOrdered( javaRaw(this->game)), JavaTemps().keep((JavaArray<BasicArrayList*>(0))), type, false, parameters).get()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(effect->arguments))->putAll(javaRaw(this->arguments)));
    
(JavaTemps(), effect->execute());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 45 /* SetSceneVariableAsBoolean */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->scene)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->indexedPath(JavaTemps().keep(parameters[0])))); return javaHere(this->variables)->set(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->truth(JavaTemps().keep(parameters[1])))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 46 /* Create */: {
    std::string name = (JavaTemps(), parameters[1]);;
    

                        if((JavaTemps(), !javaHere(this->factories)->containsKey(name)))
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("No creation binding for ") +JavaString::valueOf(name))));

                                    }
                                

    JavaFin<GDGameLayer*> created = (JavaTemps(), javaFresh([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->state)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(parameters[2])))))); auto&& javaOrdered3 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(parameters[3])))))); return javaHere(JavaTemps().keep(javaHere(this->factories)->get(name)))->create(std::move(javaOrdered1), std::move(javaOrdered2), std::move(javaOrdered3), JavaTemps().keep(this->text(JavaTemps().keep(parameters[4])))); }()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(this->layers(name)))->add(javaRaw(created)));
    
(JavaTemps(), this->select(name, javaRaw(created)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 47 /* ChangeWidth */:  case 48 /* ChangeHeight */: {
    JavaFin<GDGameLayer*> target = (JavaTemps(), javaFresh(this->target(JavaTemps().keep(parameters[0]))));;
    

    int32_t size = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(parameters[2])))));;
    

                        if((JavaTemps(), !JavaObjects::equals("=", JavaTemps().keep(parameters[1]))))
                        
                                    {
                                    throw (JavaTemps(), UnsupportedOperationException(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(type) +JavaString::valueOf(" "))) +JavaString::valueOf(JavaTemps().keep(parameters[1])))));

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(target)->gdObject))->updateSize(JavaTemps().keep(JavaObjects::equals(type, "ChangeWidth")
                        ?
                                size
                                :

                            javaRaw(javaHere(JavaTemps().keep(javaHere(target)->gdObject))->width)), JavaTemps().keep(JavaObjects::equals(type, "ChangeHeight")
                        ?
                                size
                                :

                            javaRaw(javaHere(JavaTemps().keep(javaHere(target)->gdObject))->height))));
    
(JavaTemps(), javaHere(target)->updateSize());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 49 /* Delete */: {
                        for (JavaFin<GDGameLayer*> anyType : javaRange([&] { return javaIterable(JavaTemps().keep(this->layers(JavaTemps().keep(parameters[0])))); }))
                            {

                        if((JavaTemps(), !anyType->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), anyType->setDestroyed(true));
    

                                    }
                                
}

(JavaTemps(), javaHere(JavaTemps().keep(this->layers(JavaTemps().keep(parameters[0]))))->clear());
    

                        if((JavaTemps(), JavaObjects::equals("Object", JavaTemps().keep(parameters[0])) && javaHere(this->arguments)->containsKey("Behavior")))
                        
                                    {
                                    this->receiverDeleted= true;
    

                                    }
                                
(JavaTemps(), javaHere(this->arguments)->remove(JavaTemps().keep(parameters[0])));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 50 /* TopDownMovementBehavior::SimulateLeftKey */:  case 51 /* TopDownMovementBehavior::SimulateRightKey */:  case 52 /* TopDownMovementBehavior::SimulateUpKey */:  case 53 /* TopDownMovementBehavior::SimulateDownKey */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0])))); return javaHere(JavaTemps().keep(javaHere(this->state)->topDown))->control(std::move(javaOrdered1), JavaTemps().keep(JavaString::substring(type, JavaTemps().keep(JavaString::indexOf(type, "::Simulate") +10), JavaTemps().keep(JavaString::length(type) -3)))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 54 /* PlatformBehavior::SimulateRightKey */:  case 55 /* PlatformBehavior::SimulateLeftKey */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0])))); return javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->control(std::move(javaOrdered1), JavaTemps().keep(JavaString::endsWith(type, "RightKey")
                        ?
                                "Right"
                                :

                            "Left")); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 56 /* PlatformBehavior::MaxSpeed */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0])))); return javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->setMaximumSpeed(std::move(javaOrdered1), JavaTemps().keep(this->number(JavaTemps().keep(parameters[3])))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 57 /* PlatformBehavior::IgnoreDefaultControls */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0])))); return javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->ignoreControls(std::move(javaOrdered1), JavaTemps().keep(this->truth(JavaTemps().keep(parameters[2])))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 58 /* PlatformBehavior::ChangePlatformType */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0])))); return javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->jumpThrough(std::move(javaOrdered1), JavaTemps().keep(JavaObjects::equals("Jumpthru", JavaTemps().keep(this->text(JavaTemps().keep(parameters[2])))))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 59 /* SetBooleanObjectVariable */:  case 60 /* SetObjectVariableAsBoolean */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0]))))->gdObject)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(parameters[1])); return javaHere(this->variables)->set(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->truth(JavaTemps().keep(parameters[2])))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 61 /* SeparateFromObjects */: {
                        for (JavaFin<GDGameLayer*> other : javaRange([&] { return javaIterable(JavaTemps().keep(this->layers(JavaTemps().keep(parameters[1])))); }))
                            {
(JavaTemps(), this->separate(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0]))), javaRaw(other)));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 62 /* SetStringObjectVariable */: {
    JavaFin<GDGameLayer*> ownerLayer = (JavaTemps(), javaFresh(this->target(JavaTemps().keep(parameters[0]))));;
    

    std::string fieldName = (JavaTemps(), this->indexedPath(JavaTemps().keep(parameters[1])));;
    

    std::string prefix = (JavaTemps(), JavaObjects::equals("+", JavaTemps().keep(parameters[2])) && javaHere(this->variables)->has(JavaTemps().keep(ownerLayer->gdObject), fieldName)
                        ?
                                JavaString::valueOf(JavaTemps().keep(javaHere(this->variables)->get(JavaTemps().keep(ownerLayer->gdObject), fieldName)))
                                :

                            "");;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(ownerLayer->gdObject)); return javaHere(this->variables)->set(std::move(javaOrdered1), fieldName, JavaTemps().keep(JavaString::valueOf(prefix) +JavaString::valueOf(JavaTemps().keep(this->text(JavaTemps().keep(parameters[3])))))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
case 63 /* SetNumberObjectVariable */:  case 64 /* ModVarObjet */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0]))))->gdObject)); return this->assign(std::move(javaOrdered1), JavaTemps().keep(parameters[1]), JavaTemps().keep(parameters[2]), JavaTemps().keep(parameters[3])); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}
default: {break;

                    
}

        }       
        
    

                        if((JavaTemps(), JavaString::startsWith(type, "PrimitiveDrawing::")))
                        
                                    {
                                    (JavaTemps(), this->draw(JavaTemps().keep(JavaString::substring(type, javaTemps([&] { return std::string("PrimitiveDrawing::").length(); }))), parameters));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(type, "Montre") || JavaObjects::equals(type, "Cache") || JavaObjects::equals(type, "Show") || JavaObjects::equals(type, "Hide")))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0]))))->setVisible(JavaTemps().keep(JavaObjects::equals(type, "Montre") || JavaObjects::equals(type, "Show"))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t separator = (JavaTemps(), JavaString::lastIndexOf(type, "::"));;
    

                        if(separator > 0)
                        
                                    {
                                    
    std::string member = (JavaTemps(), JavaString::substring(type, separator +2));;
    

                        if((JavaTemps(), JavaString::startsWith(member, "SetProperty") && parameters.javaLength() == 3))
                        
                                    {
                                    
    std::string behavior = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(javaHere(this->arguments)->getOrDefault(JavaTemps().keep(parameters[1]), JavaTemps().keep(parameters[1])))));;
    

    std::string path = (JavaTemps(), this->propertyPath(behavior, JavaTemps().keep(JavaString::substring(member, javaTemps([&] { return std::string("SetProperty").length(); })))));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0]))))->gdObject)); return javaHere(this->variables)->set(std::move(javaOrdered1), path, JavaTemps().keep(this->truth(JavaTemps().keep(parameters[2])))); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(member, "SetProperty") && parameters.javaLength() == 4))
                        
                                    {
                                    
    std::string behavior = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(javaHere(this->arguments)->getOrDefault(JavaTemps().keep(parameters[1]), JavaTemps().keep(parameters[1])))));;
    

    std::string path = (JavaTemps(), this->propertyPath(behavior, JavaTemps().keep(JavaString::substring(member, javaTemps([&] { return std::string("SetProperty").length(); })))));;
    

    JavaFin<Object*> owner = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0]))))->gdObject));;
    

                        if(
                                        (JavaTemps(), (dynamic_cast<const JavaStringObject*>(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(owner), path))) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), javaHere(this->variables)->set(javaRaw(owner), path, JavaTemps().keep(this->text(JavaTemps().keep(parameters[3])))));
    

                                    }
                                
                        else {
                            (JavaTemps(), this->assign(javaRaw(owner), path, JavaTemps().keep(parameters[2]), JavaTemps().keep(parameters[3])));
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), parameters.javaLength() >= 4 && JavaObjects::equals(JavaTemps().keep(parameters[2]), "=")))
                        
                                    {
                                    
    JavaFin<GDNode*> node = (JavaTemps(), javaFresh(javaHere(this->game)->extensionNode(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::replace(type, "::", "__"))) +JavaString::valueOf("GDNode")), javaRaw(this->registry))));;
    

    JavaArray<Object*> objects = (JavaTemps(), JavaArray<Object*>{
                                                            JavaTemps().keep(JavaBoxes::toObject(this)),JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(this->target(JavaTemps().keep(parameters[0]))))),JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(parameters[1]))),JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(Double.valueOf(JavaTemps().keep(this->number(JavaTemps().keep(parameters[3])))))))
                                                        });;
    
(JavaTemps(), node->processExtensionParams(objects, JavaTemps().keep((JavaArray<int32_t>(4))), JavaTemps().keep((JavaArray<int64_t>(4))), JavaTemps().keep((JavaArray<float>(4)))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(type, JavaTemps().keep(JavaString::valueOf(javaRaw(this->extension)) +JavaString::valueOf("::")))))
                        
                                    {
                                    (JavaTemps(), this->dispatch(type, parameters));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
throw (JavaTemps(), UnsupportedOperationException(JavaTemps().keep(JavaString::valueOf("Extension action ") +JavaString::valueOf(type))));
}


                //@Throws(Exception.constructor)
            
    auto GDExtensionExpression::Frame::setResult(std::string expression) -> void{
(JavaTemps(), this->result= javaFresh(this->number(expression)));
    
}


    auto GDExtensionExpression::Frame::javaFields() -> void{
(JavaTemps(), this->groups= javaFresh(JavaNew<HashMap<std::string, ArrayList<GDGameLayer*>*>>().get()));
    
(JavaTemps(), this->factories= javaFresh(JavaNew<HashMap<std::string, GDExtensionObjectList*>>().get()));
    
this->returned= 0;
    
this->extension= "";
    
this->behaviorType= "";
    
this->opacity= 255;
    
this->outlineOpacity= 255;
    
this->fillColor= "255;255;255";
    
this->outlineColor= "0;0;0";
    
}


    auto GDExtensionExpression::javaFields() -> void{
this->result= 0;
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONEXPRESSION_CPP
