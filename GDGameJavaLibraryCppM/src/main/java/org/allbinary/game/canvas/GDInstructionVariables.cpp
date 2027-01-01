
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONVARIABLES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONVARIABLES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDInstructionVariables.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Class.h"
        
            #include "java/lang/Character.h"
        
            #include "java/lang/reflect/Field.h"
            #include "java/lang/NoSuchFieldException.h"
        
            #include "java/lang/Class.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Long.h"
        
            #include "java/lang/Boolean.h"
        
            #include "java/lang/Float.h"
        
            #include "java/lang/Double.h"
        
#include <java/lang/reflect/Array.h>

      
#include <java/lang/reflect/Field.h>

      
#include <java/lang/reflect/Modifier.h>

      
#include <java/util/ArrayList.h>

      
#include <java/util/Arrays.h>

      
#include <java/util/HashMap.h>

      
#include <java/util/Map.h>

      
#include <java/util/WeakHashMap.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDVariableNames.h")
#include "org/allbinary/game/canvas/GDVariableNames.h"
#elif __has_include("GDVariableNames.h")
#include "GDVariableNames.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDVariableNameUtil.h")
#include "org/allbinary/game/canvas/GDVariableNameUtil.h"
#elif __has_include("GDVariableNameUtil.h")
#include "GDVariableNameUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Short.h")
#include "org/allbinary/game/canvas/Short.h"
#elif __has_include("Short.h")
#include "Short.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#elif __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif


GDInstructionVariables::GDInstructionVariables() : GDInstructionVariables(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDInstructionVariables::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDInstructionVariables::GDInstructionVariables(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDInstructionVariables::reset() -> void{
(JavaTemps(), javaHere(this->dynamic)->clear());
    
}


    auto GDInstructionVariables::field(Object* owner, std::string key) -> Field*{

    JavaFin<Class*> type = (JavaTemps(), javaFresh(javaHere(owner)->getClass()));;
    

                        if((JavaTemps(), !javaHere(this->fields)->containsKey(javaRaw(type))))
                        
                                    {
                                    
    JavaFin<HashMap<std::string, Field*>*> names = (JavaTemps(), javaFresh(JavaNew<HashMap<std::string, Field*>>().get()));;
    

                        for (JavaFin<Field*> field : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(type)->getFields())); }))
                            {

                        if((JavaTemps(), !Modifier::isStatic(JavaTemps().keep(field->getModifiers()))))
                        
                                    {
                                    
    JavaFin<Field*> previous = (JavaTemps(), javaFresh(names->get(JavaTemps().keep(field->getName()))));;
    

                        if((JavaTemps(), previous == 
                                    nullptr
                                 || javaHere(JavaTemps().keep(javaHere(previous)->getDeclaringClass()))->isAssignableFrom(JavaTemps().keep(field->getDeclaringClass()))))
                        
                                    {
                                    (JavaTemps(), names->put(JavaTemps().keep(field->getName()), javaRaw(field)));
    

                                    }
                                

                                    }
                                
}

(JavaTemps(), javaHere(this->fields)->put(javaRaw(type), javaRaw(names)));
    

                                    }
                                

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(key)) && Character::isDigit(JavaTemps().keep(JavaString::charAt(javaRaw(key), int32_t(0))))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->fields)->get(javaRaw(type))))->get(JavaTemps().keep(JavaString::valueOf("_") +JavaString::valueOf(javaRaw(key)))));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->fields)->get(javaRaw(type))))->get(javaRaw(key)));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionVariables::get(Object* owner, std::string path) -> Object*{

                        if(owner == 
                                    nullptr
                                 || owner == this->removed)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(this->removed)));

                                    }
                                

    int32_t dot = (JavaTemps(), JavaString::indexOf(path, '.'));;
    

                        if(dot > 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(this->get(JavaTemps().keep(this->get(owner, JavaTemps().keep(JavaString::substring(path, int32_t(0), dot)))), JavaTemps().keep(JavaString::substring(path, dot +1))))));

                                    }
                                

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(owner)->getClass()))->isArray() && !JavaString::isEmpty(path) && Character::isDigit(JavaTemps().keep(JavaString::charAt(path, int32_t(0))))))
                        
                                    {
                                    
    int32_t index = (JavaTemps(), Integer.parseInt(path));;
    

                        if((JavaTemps(), index >= 0 && index < Array::getLength(owner)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(Array::get(owner, index))));

                                    }
                                

                                    }
                                

                        if((JavaTemps(), (
                                    (dynamic_cast<const ArrayList<Object*>*>(owner) != nullptr)
                                 || 
                                    (dynamic_cast<const BasicArrayList*>(javaRaw(owner)) != nullptr)
                                ) && !JavaString::isEmpty(path) && Character::isDigit(JavaTemps().keep(JavaString::charAt(path, int32_t(0))))))
                        
                                    {
                                    
    int32_t index = (JavaTemps(), Integer.parseInt(path));;
    

                        if(
                                        (JavaTemps(), (dynamic_cast<const ArrayList<Object*>*>(owner) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<ArrayList<Object*>*> list = (JavaTemps(), javaFresh(dynamic_cast<ArrayList<Object*>*>(owner)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(index < javaHere(list)->size() ? JavaBoxes::toObject(JavaTemps().keep(javaHere(list)->get(index))) : JavaBoxes::toObject(javaRaw(this->removed)));

                                    }
                                

    JavaFin<BasicArrayList*> list = (JavaTemps(), javaFresh(javaCast<BasicArrayList*>(javaRaw(owner))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(index < javaHere(list)->size() ? JavaBoxes::toObject(JavaTemps().keep(javaHere(list)->get(index))) : JavaBoxes::toObject(javaRaw(this->removed)));

                                    }
                                

                        if(
                                        (JavaTemps(), (javaIsRawMap<Map<Object*, Object*>>(owner) != nullptr))
                                    )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(javaHere(JavaTemps().keep((javaRawMap<Map<Object*, Object*>>(owner))))->get(path))));

                                    }
                                

                        if((JavaTemps(), javaHere(this->dynamic)->containsKey(owner) && javaHere(JavaTemps().keep(javaHere(this->dynamic)->get(owner)))->containsKey(path)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->dynamic)->get(owner)))->get(path))));

                                    }
                                

    JavaFin<Field*> field = (JavaTemps(), javaFresh(this->field(owner, path)));;
    

                        if(field == 
                                    nullptr
                                )
                        
                                    {
                                    
                        if(
                                        (JavaTemps(), (dynamic_cast<const GDVariableNames*>(javaRaw(owner)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<Object*> value = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(JavaTemps().keep((javaCast<GDVariableNames*>(javaRaw(owner)))))->getVariableByName(path)))));;
    

                        if((JavaTemps(), !JavaObjects::equals(javaRaw(value), JavaTemps().keep(javaHere(JavaTemps().keep(GDVariableNameUtil::getInstance()))->NOT_FOUND))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(value)));

                                    }
                                

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(this->removed)));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(field->get(owner))));
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionVariables::has(Object* owner, std::string path) -> bool{

                        if((JavaTemps(), JavaString::indexOf(path, '.') > 0))
                        
                                    {
                                    
    int32_t dot = (JavaTemps(), JavaString::indexOf(path, '.'));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->has(owner, JavaTemps().keep(JavaString::substring(path, int32_t(0), dot))) && this->has(JavaTemps().keep(this->get(owner, JavaTemps().keep(JavaString::substring(path, int32_t(0), dot)))), JavaTemps().keep(JavaString::substring(path, dot +1))));

                                    }
                                

    JavaFin<Object*> value = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->get(owner, path)))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return value != this->removed && value != 
                                    nullptr
                                ;
}


    auto GDInstructionVariables::convert(Class* type, Object* value) -> Object*{

                        if((JavaTemps(), type == 
                                    Class::forType(typeid(std::string)))
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(JavaString::valueOf(javaRaw(value)))));

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const JavaNumber*>(javaRaw(value)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<Object*> number = value;;
    

                        if(type == Integer.TYPE)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(JavaBoxes::value<int32_t>(javaRaw(number)))));

                                    }
                                

                        if(type == Long.TYPE)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(JavaBoxes::value<int64_t>(javaRaw(number)))));

                                    }
                                

                        if(type == Float.TYPE)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(JavaBoxes::value<float>(javaRaw(number)))));

                                    }
                                

                        if(type == Double.TYPE)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(JavaBoxes::value<double>(javaRaw(number)))));

                                    }
                                

                        if(type == Short::TYPE)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(JavaBoxes::value<int16_t>(javaRaw(number)))));

                                    }
                                

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(value)));
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionVariables::set(Object* owner, std::string path, Object* value) -> void{

                        if((JavaTemps(), JavaString::isEmpty(path)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t dot = (JavaTemps(), JavaString::indexOf(path, '.'));;
    

                        if(dot > 0)
                        
                                    {
                                    
    std::string name = (JavaTemps(), JavaString::substring(path, int32_t(0), dot));;
    

                        if((JavaTemps(), !this->has(owner, name)))
                        
                                    {
                                    (JavaTemps(), this->set(owner, name, JavaTemps().keep(JavaNew<HashMap<std::string, Object*>>().get())));
    

                                    }
                                
(JavaTemps(), this->set(JavaTemps().keep(this->get(owner, name)), JavaTemps().keep(JavaString::substring(path, dot +1)), javaRaw(value)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(owner)->getClass()))->isArray() && Character::isDigit(JavaTemps().keep(JavaString::charAt(path, int32_t(0)))) && value != this->removed))
                        
                                    {
                                    
    int32_t index = (JavaTemps(), Integer.parseInt(path));;
    

                        if((JavaTemps(), index >= 0 && index < Array::getLength(owner)))
                        
                                    {
                                    (JavaTemps(), Array::set(owner, index, JavaTemps().keep(GDInstructionVariables::convert(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(owner)->getClass()))->getComponentType()), javaRaw(value)))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                                    }
                                

                        if(
                                        (JavaTemps(), (javaIsRawMap<Map<Object*, Object*>>(owner) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<Map<std::string, Object*>*> values = (JavaTemps(), javaFresh(dynamic_cast<Map<std::string, Object*>*>(owner)));;
    

                        if(value == this->removed)
                        
                                    {
                                    (JavaTemps(), values->remove(path));
    

                                    }
                                
                        else {
                            (JavaTemps(), values->put(path, javaRaw(value)));
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Field*> field = (JavaTemps(), javaFresh(this->field(owner, path)));;
    

                        if((JavaTemps(), field == 
                                    nullptr
                                 && value != this->removed && 
                                    (dynamic_cast<const GDVariableNames*>(javaRaw(owner)) != nullptr)
                                 && javaHere(JavaTemps().keep((javaCast<GDVariableNames*>(javaRaw(owner)))))->setVariableByName(path, javaRaw(value))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), field != 
                                    nullptr
                                 && value != this->removed && !Modifier::isFinal(JavaTemps().keep(field->getModifiers())) && (!javaHere(JavaTemps().keep(field->getType()))->isPrimitive() || !((dynamic_cast<const JavaStringObject*>(javaRaw(value)) != nullptr))) && (!javaHere(JavaTemps().keep(javaHere(value)->getClass()))->isArray() || javaHere(JavaTemps().keep(field->getType()))->isAssignableFrom(JavaTemps().keep(javaHere(value)->getClass())))))
                        
                                    {
                                    (JavaTemps(), field->set(owner, JavaTemps().keep(GDInstructionVariables::convert(JavaTemps().keep(field->getType()), javaRaw(value)))));
    

                        if((JavaTemps(), javaHere(this->dynamic)->containsKey(owner)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->dynamic)->get(owner)))->remove(path));
    

                                    }
                                

                                    }
                                
                        else {
                            (JavaTemps(), this->putDynamic(owner, path, javaRaw(value)));
    

                        }
                            
}


    auto GDInstructionVariables::putDynamic(Object* owner, std::string path, Object* value) -> void{

                        if((JavaTemps(), !javaHere(this->dynamic)->containsKey(owner)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->dynamic)->put(owner, JavaTemps().keep(JavaNew<HashMap<std::string, Object*>>().get())));
    

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->dynamic)->get(owner)))->put(path, javaRaw(value)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionVariables::appendAll(Object* owner, std::string source, std::string name) -> void{

    JavaFin<Object*> array = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->get(owner, source)))));;
    

    JavaFin<Object*> target = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->get(owner, name)))));;
    

                        if(
                                    (JavaTemps(), (dynamic_cast<const JavaBox<JavaArray<JavaArray<std::string>>>*>(javaRaw(array)) != nullptr)
                                 && 
                                    (dynamic_cast<const JavaBox<JavaArray<JavaArray<std::string>>>*>(javaRaw(target)) != nullptr))
                                )
                        
                                    {
                                    
    JavaArray<JavaArray<std::string>> rows = (JavaTemps(), JavaBoxes::unbox<JavaArray<JavaArray<std::string>>>(javaRaw(array)));;
    

    JavaArray<JavaArray<std::string>> previous = (JavaTemps(), JavaBoxes::unbox<JavaArray<JavaArray<std::string>>>(javaRaw(target)));;
    

    JavaArray<JavaArray<std::string>> joined = (JavaTemps(), JavaArray<JavaArray<std::string>>(JavaTemps().keep(previous.javaLength() +rows.javaLength())));;
    
(JavaTemps(), System.arraycopy(javaRaw(previous), int32_t(0), joined, int32_t(0), JavaTemps().keep(previous.javaLength())));
    



        
                        for (
    int32_t index = 0;(JavaTemps(), index < rows.javaLength()); index++)
        {
(JavaTemps(), joined[previous.javaLength() +index]= javaFresh(Arrays::copyOf(JavaTemps().keep(rows[index]), JavaTemps().keep(rows[index].javaLength()))));
    
}

(JavaTemps(), this->set(owner, name, joined));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t start = (JavaTemps(), Array::getLength(javaRaw(target)));;
    

    int32_t size = (JavaTemps(), Array::getLength(javaRaw(array)));;
    

    JavaFin<Object*> result = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(Array::newInstance(JavaTemps().keep(javaHere(JavaTemps().keep(target->getClass()))->getComponentType()), start +size)))));;
    
(JavaTemps(), System.arraycopy(javaRaw(target), int32_t(0), javaRaw(result), int32_t(0), start));
    



        
                        for (
    int32_t i = 0;i < size; i++)
        {

    JavaFin<Object*> value = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(Array::get(javaRaw(array), i)))));;
    

                        if(
                                        (JavaTemps(), (dynamic_cast<const JavaBox<JavaArray<std::string>>*>(javaRaw(value)) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), Array::set(javaRaw(result), start +i, JavaTemps().keep(Arrays::copyOf(JavaTemps().keep(JavaBoxes::unbox<JavaArray<std::string>>(javaRaw(value))), javaTemps([&] { return (JavaBoxes::unbox<JavaArray<std::string>>(javaRaw(value))).javaLength(); })))));
    

                                    }
                                
                        else {
                            (JavaTemps(), Array::set(javaRaw(result), start +i, javaRaw(value)));
    

                        }
                            
}

(JavaTemps(), this->set(owner, name, javaRaw(result)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionVariables::reorder(Object* owner, std::string name, bool shuffle) -> void{

    JavaFin<Object*> array = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->get(owner, name)))));;
    



        
                        for (
    int32_t i = (JavaTemps(), Array::getLength(javaRaw(array)) -1);i > 0; i--)
        {

                        if(shuffle)
                        
                                    {
                                    
    int32_t pick = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep((Math::random() *(i +1)))));;
    

    JavaFin<Object*> value = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(Array::get(javaRaw(array), i)))));;
    
(JavaTemps(), Array::set(javaRaw(array), i, JavaTemps().keep(Array::get(javaRaw(array), pick))));
    
(JavaTemps(), Array::set(javaRaw(array), pick, javaRaw(value)));
    

                                    }
                                
                        else {
                            
    int32_t minimum = i;;
    



        
                        for (
    int32_t j = 0;j < i; j++)
        {

                        if((JavaTemps(), Double.parseDouble(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(Array::get(javaRaw(array), j))))) < Double.parseDouble(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(Array::get(javaRaw(array), minimum)))))))
                        
                                    {
                                    minimum= j;
    

                                    }
                                
}


    JavaFin<Object*> value = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(Array::get(javaRaw(array), i)))));;
    
(JavaTemps(), Array::set(javaRaw(array), i, JavaTemps().keep(Array::get(javaRaw(array), minimum))));
    
(JavaTemps(), Array::set(javaRaw(array), minimum, javaRaw(value)));
    

                        }
                            
}

}


                //@Throws(Exception.constructor)
            
    auto GDInstructionVariables::pushString(Object* owner, std::string path, std::string value) -> void{

    JavaFin<Object*> current = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->get(owner, path)))));;
    

    int32_t size = (JavaTemps(), current != 
                                    nullptr
                                 && javaHere(JavaTemps().keep(current->getClass()))->isArray()
                        ?
                                Array::getLength(javaRaw(current))
                                :

                            0);;
    

    JavaArray<std::string> result = (JavaTemps(), JavaArray<std::string>(size +1));;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), result[index]= javaFresh(JavaString::valueOf(JavaTemps().keep(Array::get(javaRaw(current), index)))));
    
}

(JavaTemps(), result[size]= value);
    
(JavaTemps(), this->set(owner, path, javaRaw(result)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionVariables::removeChild(Object* owner, std::string path, std::string child) -> void{

                        if((JavaTemps(), this->has(owner, path)))
                        
                                    {
                                    (JavaTemps(), this->set(JavaTemps().keep(this->get(owner, path)), child, javaRaw(this->removed)));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionVariables::childKeys(Object* owner, std::string path) -> JavaArray<std::string>{

                        if((JavaTemps(), !this->has(owner, path)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaArray<std::string>(0));

                                    }
                                

    JavaFin<Object*> value = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->get(owner, path)))));;
    

                        if(
                                        (JavaTemps(), (javaIsRawMap<Map<Object*, Object*>>(javaRaw(value)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<ArrayList<std::string>*> names = (JavaTemps(), javaFresh(JavaNew<ArrayList<std::string>>().get()));;
    

                        for (auto&& key_element : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(JavaTemps().keep((javaRawMap<Map<Object*, Object*>>(javaRaw(value)))))->keySet())); })) {
                            JavaFin<Object*> key = (JavaTemps(), javaFresh(JavaBoxes::toObject(std::move(key_element))));
                            {
(JavaTemps(), names->add(JavaTemps().keep(JavaString::valueOf(javaRaw(key)))));
    
}

                        }
                    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(names->toArray(JavaTemps().keep((JavaArray<std::string>(0)))));;

                                    }
                                

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(value)->getClass()))->isArray() || 
                                    (dynamic_cast<const ArrayList<Object*>*>(javaRaw(value)) != nullptr)
                                 || 
                                    (dynamic_cast<const BasicArrayList*>(javaRaw(value)) != nullptr))
                                )
                        
                                    {
                                    
    JavaArray<std::string> indices = (JavaTemps(), JavaArray<std::string>(JavaTemps().keep(this->count(owner, path))));;
    



        
                        for (
    int32_t index = 0;(JavaTemps(), index < indices.javaLength()); index++)
        {
(JavaTemps(), indices[index]= javaFresh(JavaString::numberText(index)));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return indices;

                                    }
                                

                        if(
                                    (JavaTemps(), (dynamic_cast<const JavaStringObject*>(javaRaw(value)) != nullptr)
                                 || 
                                    (dynamic_cast<const JavaBox<bool>*>(javaRaw(value)) != nullptr)
                                 || 
                                    (dynamic_cast<const JavaNumber*>(javaRaw(value)) != nullptr))
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaArray<std::string>(0));

                                    }
                                

    JavaFin<ArrayList<std::string>*> names = (JavaTemps(), javaFresh(JavaNew<ArrayList<std::string>>().get()));;
    

                        for (JavaFin<Field*> field : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(value)->getClass()))->getFields())); }))
                            {

                        if((JavaTemps(), !Modifier::isStatic(JavaTemps().keep(field->getModifiers()))))
                        
                                    {
                                    (JavaTemps(), names->add(JavaTemps().keep(field->getName())));
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->structureKeys(javaRaw(value), JavaTemps().keep(names->toArray(JavaTemps().keep((JavaArray<std::string>(0)))))));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionVariables::structureKeys(Object* structure, JavaArray<std::string> declared) -> JavaArray<std::string>{

    JavaFin<ArrayList<std::string>*> names = (JavaTemps(), javaFresh(JavaNew<ArrayList<std::string>>().get()));;
    

                        for (std::string name : javaRange([&] { return javaIterable(declared); }))
                            {

                        if((JavaTemps(), this->has(structure, name)))
                        
                                    {
                                    (JavaTemps(), names->add(name));
    

                                    }
                                
}


                        if((JavaTemps(), javaHere(this->dynamic)->containsKey(structure)))
                        
                                    {
                                    
                        for (std::string name : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->dynamic)->get(structure)))->keySet())); }))
                            {

                        if((JavaTemps(), !names->contains(name) && this->has(structure, name)))
                        
                                    {
                                    (JavaTemps(), names->add(name));
    

                                    }
                                
}


                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(names->toArray(JavaTemps().keep((JavaArray<std::string>(0)))));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionVariables::count(Object* owner, std::string name) -> int32_t{

                        if((JavaTemps(), !this->has(owner, name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    JavaFin<Object*> value = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->get(owner, name)))));;
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(value)->getClass()))->isArray()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Array::getLength(javaRaw(value)));;

                                    }
                                

                        if(
                                        (JavaTemps(), (javaIsRawMap<Map<Object*, Object*>>(javaRaw(value)) != nullptr))
                                    )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep((javaRawMap<Map<Object*, Object*>>(javaRaw(value)))))->size());;

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const ArrayList<Object*>*>(javaRaw(value)) != nullptr))
                                    )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep((dynamic_cast<ArrayList<Object*>*>(javaRaw(value)))))->size());;

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const BasicArrayList*>(javaRaw(value)) != nullptr))
                                    )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep((javaCast<BasicArrayList*>(javaRaw(value)))))->size());;

                                    }
                                

                        if(
                                    (JavaTemps(), (dynamic_cast<const JavaNumber*>(javaRaw(value)) != nullptr)
                                 || 
                                    (dynamic_cast<const JavaStringObject*>(javaRaw(value)) != nullptr)
                                 || 
                                    (dynamic_cast<const JavaBox<bool>*>(javaRaw(value)) != nullptr))
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    int32_t count = 0;;
    

                        for (JavaFin<Field*> field : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(value)->getClass()))->getDeclaredFields())); }))
                            {

                        if((JavaTemps(), Modifier::isPublic(JavaTemps().keep(field->getModifiers())) && !Modifier::isStatic(JavaTemps().keep(field->getModifiers())) && this->has(javaRaw(value), JavaTemps().keep(field->getName()))))
                        
                                    {
                                    count++;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return count;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionVariables::removeAt(Object* owner, std::string path, int32_t index) -> void{

                        if((JavaTemps(), !this->has(owner, path)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Object*> current = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->get(owner, path)))));;
    

                        if((JavaTemps(), !javaHere(JavaTemps().keep(current->getClass()))->isArray() && !((dynamic_cast<const BasicArrayList*>(javaRaw(current)) != nullptr)) && !((dynamic_cast<const ArrayList<Object*>*>(javaRaw(current)) != nullptr))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t size = (JavaTemps(), this->count(owner, path));;
    

    int32_t position = (JavaTemps(), index < 0
                        ?
                                Math::max(int32_t(0), size +index)
                                :

                            index);;
    

                        if(position >= size)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const ArrayList<Object*>*>(javaRaw(current)) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep((dynamic_cast<ArrayList<Object*>*>(javaRaw(current)))))->remove(position));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), this->resize(owner, path, position, int32_t(0), false));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionVariables::resize(Object* owner, std::string name, int32_t index, double number, bool push) -> void{

                        if((JavaTemps(), !this->has(owner, name)))
                        
                                    {
                                    
                        if(push)
                        
                                    {
                                    (JavaTemps(), this->set(owner, name, JavaTemps().keep((JavaArray<double>{javaRaw(number)}))));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Object*> array = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->get(owner, name)))));;
    

    int32_t size = (JavaTemps(), this->count(owner, name));;
    

                        if(!push && (index < 0 || index >= size))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const BasicArrayList*>(javaRaw(array)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<BasicArrayList*> list = (JavaTemps(), javaFresh(javaCast<BasicArrayList*>(javaRaw(array))));;
    

                        if(push)
                        
                                    {
                                    (JavaTemps(), javaHere(list)->add(JavaTemps().keep(Double.valueOf(javaRaw(number)))));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(list)->remove(index));
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Class*> type = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(array->getClass()))->getComponentType()));;
    

                        if(type == 
                                    nullptr
                                )
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Expected array ") +JavaString::valueOf(name))));

                                    }
                                

    JavaFin<Object*> result = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(Array::newInstance(javaRaw(type), push
                        ?
                                size +1
                                :

                            size -1)))));;
    

                        if(push)
                        
                                    {
                                    (JavaTemps(), System.arraycopy(javaRaw(array), int32_t(0), javaRaw(result), int32_t(0), size));
    
(JavaTemps(), Array::set(javaRaw(result), size, JavaTemps().keep(GDInstructionVariables::convert(javaRaw(type), javaRaw(number)))));
    

                                    }
                                
                        else {
                            (JavaTemps(), System.arraycopy(javaRaw(array), int32_t(0), javaRaw(result), int32_t(0), index));
    
(JavaTemps(), System.arraycopy(javaRaw(array), index +1, javaRaw(result), index, size -index -1));
    

                        }
                            
(JavaTemps(), this->set(owner, name, javaRaw(result)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionVariables::collect(Object* owner, std::string anyType, ArrayList<GDGameLayer*>* layers) -> void{

    std::string list = (JavaTemps(), JavaString::valueOf(anyType) +JavaString::valueOf("GDGameLayerList"));;
    

                        if((JavaTemps(), this->has(owner, javaRaw(list))))
                        
                                    {
                                    (JavaTemps(), this->collectList(JavaTemps().keep(javaCast<BasicArrayList*>(JavaTemps().keep(this->get(owner, javaRaw(list))))), layers));
    

                                    }
                                
                             else 
                        if((JavaTemps(), this->has(owner, JavaTemps().keep(JavaString::valueOf(javaRaw(list)) +JavaString::valueOf("OfList")))))
                        
                                    {
                                    (JavaTemps(), this->collectList(JavaTemps().keep(javaCast<BasicArrayList*>(JavaTemps().keep(this->get(owner, JavaTemps().keep(JavaString::valueOf(javaRaw(list)) +JavaString::valueOf("OfList")))))), layers));
    

                                    }
                                
                             else 
                        if(
                                        (JavaTemps(), (dynamic_cast<const GDSceneGlobals*>(javaRaw(owner)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<GDInstructionState*> state = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep((javaCast<GDSceneGlobals*>(javaRaw(owner)))))->instructions));;
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(state->layerListMap))->containsKey(anyType)))
                        
                                    {
                                    (JavaTemps(), this->collectList(JavaTemps().keep(javaHere(JavaTemps().keep(state->layerListMap))->get(anyType)), layers));
    

                                    }
                                

                                    }
                                
}


    auto GDInstructionVariables::collectList(BasicArrayList* list, ArrayList<GDGameLayer*>* layers) -> void{



        
                        for (
    int32_t index = 0;(JavaTemps(), index < javaHere(list)->size()); index++)
        {

    JavaFin<Object*> element = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(list)->get(index)))));;
    

                        if(
                                        (JavaTemps(), (dynamic_cast<const GDGameLayer*>(javaRaw(element)) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), javaHere(layers)->add(JavaTemps().keep(javaCast<GDGameLayer*>(javaRaw(element)))));
    

                                    }
                                
                             else 
                        if(
                                        (JavaTemps(), (dynamic_cast<const BasicArrayList*>(javaRaw(element)) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), this->collectList(JavaTemps().keep(javaCast<BasicArrayList*>(javaRaw(element))), layers));
    

                                    }
                                
}

}


    auto GDInstructionVariables::javaFields() -> void{
(JavaTemps(), this->dynamic= javaFresh(JavaNew<WeakHashMap<Object*, HashMap<std::string, Object*>*>>().get()));
    
(JavaTemps(), this->fields= javaFresh(JavaNew<HashMap<Class*, HashMap<std::string, Field*>*>>().get()));
    
(JavaTemps(), this->removed= javaFresh(new Object()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONVARIABLES_CPP
