
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONOPERANDS_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONOPERANDS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDInstructionOperands.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Character.h"
        
            #include "java/lang/Class.h"
        
            #include "java/lang/JavaStringRegex.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/NumberFormatException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Long.h"
        
            #include "java/lang/Boolean.h"
        
            #include "java/lang/Double.h"
        
#include <org/allbinary/logic/io/file/FileSystem.h>

      
#include <java/lang/reflect/Array.h>

      
#include <java/text/NumberFormat.h>

      
#include <java/util/ArrayList.h>

      
#include <java/util/HashMap.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layer/GDRichText.h>

      
#include <org/allbinary/game/layer/SoftJoystickInterface.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/game/layout/GDUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#elif __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobals.h")
#include "org/allbinary/game/canvas/GDGlobals.h"
#elif __has_include("GDGlobals.h")
#include "GDGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionVariables.h")
#include "org/allbinary/game/canvas/GDInstructionVariables.h"
#elif __has_include("GDInstructionVariables.h")
#include "GDInstructionVariables.h"
#endif
//#include "org/allbinary/game/canvas/PositionFilter.h"
#if __has_include("org/allbinary/game/canvas/StringBuilder.h")
#include "org/allbinary/game/canvas/StringBuilder.h"
#elif __has_include("StringBuilder.h")
#include "StringBuilder.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDDialogueBox.h")
#include "org/allbinary/game/canvas/GDDialogueBox.h"
#elif __has_include("GDDialogueBox.h")
#include "GDDialogueBox.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDCharacterSelector.h")
#include "org/allbinary/game/canvas/GDCharacterSelector.h"
#elif __has_include("GDCharacterSelector.h")
#include "GDCharacterSelector.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDShopDialog.h")
#include "org/allbinary/game/canvas/GDShopDialog.h"
#elif __has_include("GDShopDialog.h")
#include "GDShopDialog.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDDirectories.h")
#include "org/allbinary/game/canvas/GDDirectories.h"
#elif __has_include("GDDirectories.h")
#include "GDDirectories.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDFieldPath.h")
#include "org/allbinary/game/canvas/GDFieldPath.h"
#elif __has_include("GDFieldPath.h")
#include "GDFieldPath.h"
#endif
#if __has_include("org/allbinary/game/canvas/UnsupportedOperationException.h")
#include "org/allbinary/game/canvas/UnsupportedOperationException.h"
#elif __has_include("UnsupportedOperationException.h")
#include "UnsupportedOperationException.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDRecolorizer.h")
#include "org/allbinary/game/canvas/GDRecolorizer.h"
#elif __has_include("GDRecolorizer.h")
#include "GDRecolorizer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#elif __has_include("GDInstruction.h")
#include "GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDLinkedGrid.h")
#include "org/allbinary/game/canvas/GDLinkedGrid.h"
#elif __has_include("GDLinkedGrid.h")
#include "GDLinkedGrid.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDWeaponHud.h")
#include "org/allbinary/game/canvas/GDWeaponHud.h"
#elif __has_include("GDWeaponHud.h")
#include "GDWeaponHud.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDUpgradePicker.h")
#include "org/allbinary/game/canvas/GDUpgradePicker.h"
#elif __has_include("GDUpgradePicker.h")
#include "GDUpgradePicker.h"
#endif
// Resolve operands against the selected instance and the generated scene and game globals. 

GDInstructionOperands::GDInstructionOperands(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDInstructionOperands::cardColor(double id) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return id <= 2 *GDInstructionOperands::RANKS_PER_SUIT -1
                        ?
                                "Red"
                                :

                            "Black";;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::cardId(GDGameLayer* layer, std::string behavior) -> double{

    std::string path = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("__behavior.") +JavaString::valueOf(behavior))) +JavaString::valueOf(".CardId"));;
    

                        if((JavaTemps(), !javaHere(this->variables)->has(JavaTemps().keep(javaHere(layer)->gdObject), javaRaw(path))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->numericVariable(JavaTemps().keep(javaHere(layer)->gdObject), javaRaw(path)));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::setCardId(GDGameLayer* layer, std::string behavior, double id) -> void{
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(javaHere(layer)->gdObject), JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("__behavior.") +JavaString::valueOf(behavior))) +JavaString::valueOf(".CardId")), id));
    
}


    auto GDInstructionOperands::cardNumber(double id, std::string member) -> double{

                        if((JavaTemps(), JavaObjects::equals("Value", member)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaRemainder(id, javaRaw(GDInstructionOperands::RANKS_PER_SUIT)));

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("SuiteId", member)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::floor(JavaTemps().keep(id /javaDivisor(javaRaw(GDInstructionOperands::RANKS_PER_SUIT)))));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("Id", member)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return id;

                                    }
                                
throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Unknown card property ") +JavaString::valueOf(member))));
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::checkCard(GDGameLayer* layer, std::string type, std::string behavior, std::string expression) -> bool{

    double id = (JavaTemps(), this->cardId(javaRaw(layer), behavior));;
    

                        if((JavaTemps(), JavaString::endsWith(type, "::CheckColor")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(GDInstructionOperands::cardColor(id))); return JavaObjects::equals(std::move(javaOrdered1), JavaTemps().keep(this->text(expression))); }());;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(GDInstructionOperands::cardNumber(id, JavaTemps().keep(JavaString::substring(type, JavaTemps().keep(JavaString::lastIndexOf(type, "::Check") +7)))))); return javaOrdered1 == this->number(expression); }());
}

decltype(GDInstructionOperands::NO_FILTERS) GDInstructionOperands::NO_FILTERS __attribute__((init_priority(1000))) = (JavaTemps(), JavaArray<int32_t>(0));

    auto GDInstructionOperands::sourceLayer(ArrayList<GDGameLayer*>* candidates) -> GDGameLayer*{

                        if(this->pointerSource)
                        
                                    {
                                    
                        for (JavaFin<GDGameLayer*> candidate : javaRange([&] { return javaIterable(candidates); }))
                            {

                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); return javaHere(this->state)->overPointer(javaRaw(candidate), std::move(javaOrdered1), JavaTemps().keep(javaHere(this->util)->MouseY())); }()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(candidate);

                                    }
                                
}


                                    }
                                

                        if((JavaTemps(), this->nearestNode >= 0 && javaHere(JavaTemps().keep(javaHere(this->state)->nearestByNode))->containsKey(javaRaw(this->nearestNode))))
                        
                                    {
                                    
    JavaFin<GDGameLayer*> nearest = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->state)->nearestByNode))->get(javaRaw(this->nearestNode))));;
    

                        if((JavaTemps(), javaHere(candidates)->contains(javaRaw(nearest))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(nearest);

                                    }
                                

                                    }
                                

                        if((JavaTemps(), this->selected < javaHere(this->selection)->size() && javaHere(candidates)->contains(JavaTemps().keep(javaHere(this->selection)->get(javaRaw(this->selected))))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->selection)->get(javaRaw(this->selected)));;

                                    }
                                

                        for (JavaFin<GDGameLayer*> candidate : javaRange([&] { return javaIterable(javaRaw(this->context)); }))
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
                        
                        
                        return JavaTemps().keep(javaHere(candidates)->get(int32_t(0)));;
}


GDInstructionOperands::PositionFilter::PositionFilter(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDInstructionOperands::PositionFilter::PositionFilter(std::string target, bool horizontal, std::string op, std::string threshold, bool inverted) : PositionFilter(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(javaRaw(target), horizontal, op, threshold, inverted));
        }
        
auto GDInstructionOperands::PositionFilter::javaConstruct(std::string target, bool horizontal, std::string op, std::string threshold, bool inverted) -> void
            {
this->target= target;
    
this->horizontal= horizontal;
    
this->op= op;
    
this->threshold= threshold;
    
this->inverted= inverted;
    
}


    auto GDInstructionOperands::addPositionFilter(std::string target, bool horizontal, std::string op, std::string threshold, bool inverted) -> void{
(JavaTemps(), javaHere(this->positionFilters)->add(JavaTemps().keep(JavaNew<PositionFilter>(javaRaw(target), horizontal, op, threshold, inverted).get())));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::pickedCount(std::string target, ArrayList<GDGameLayer*>* candidates) -> int32_t{

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->positionFilters))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(candidates)->size());;

                                    }
                                

    int32_t count = 0;;
    

                        for (JavaFin<GDGameLayer*> candidate : javaRange([&] { return javaIterable(candidates); }))
                            {

    bool picked = true;;
    

                        for (JavaFin<PositionFilter*> filter : javaRange([&] { return javaIterable(javaRaw(this->positionFilters)); }))
                            {

                        if((JavaTemps(), JavaObjects::equals(JavaTemps().keep(filter->target), javaRaw(target))))
                        
                                    {
                                    
    double position = (JavaTemps(), filter->horizontal
                        ?
                                javaHere(JavaTemps().keep(candidate->gdObject))->X()
                                :

                            javaHere(JavaTemps().keep(candidate->gdObject))->Y());;
    

                        if((JavaTemps(), filter->inverted == GDInstructionOperands::compare(position, JavaTemps().keep(filter->op), JavaTemps().keep(this->number(JavaTemps().keep(filter->threshold))))))
                        
                                    {
                                    picked= false;
    
break;

                    

                                    }
                                

                                    }
                                
}


                        if(picked)
                        
                                    {
                                    count++;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return count;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::countInstances(std::string target, bool picked) -> int32_t{

                        if(picked)
                        
                                    {
                                    (JavaTemps(), this->collect(javaRaw(target), javaRaw(this->countLayers)));
    

                                    }
                                
                        else {
                            (JavaTemps(), this->collectScene(javaRaw(target), javaRaw(this->countLayers)));
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(picked
                        ?
                                this->pickedCount(javaRaw(target), javaRaw(this->countLayers))
                                :

                            javaHere(this->countLayers)->size());;
}


GDInstructionOperands::GDInstructionOperands(GDSceneGlobals* scene, GDGlobals* game) : GDInstructionOperands(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(scene, game));
        }
        
auto GDInstructionOperands::javaConstruct(GDSceneGlobals* scene, GDGlobals* game) -> void
            {
        (JavaTemps(), this->javaFields());
this->scene= scene;
    
this->game= game;
    
(JavaTemps(), this->state= javaFresh(javaHere(scene)->instructions));
    
(JavaTemps(), this->variables= javaFresh(javaHere(this->state)->variables));
    
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::collect(std::string name, ArrayList<GDGameLayer*>* list) -> void{
(JavaTemps(), this->collectScene(name, list));
    

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->pointerSelection)) && JavaObjects::equals(javaRaw(this->pointerSelection), name)))
                        
                                    {
                                    


        
                        for (
    int32_t n = (JavaTemps(), javaHere(list)->size() -1);n >= 0; n--)
        {

                        if((JavaTemps(), ![&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(list)->get(n))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); return javaHere(this->state)->overPointer(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaHere(this->util)->MouseY())); }()))
                        
                                    {
                                    (JavaTemps(), javaHere(list)->remove(n));
    

                                    }
                                
}


                                    }
                                

                        for (int32_t node : javaRange([&] { return javaIterable(javaRaw(this->instanceFilters)); }))
                            {
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->picks(node)))->restrict(list));
    
}

}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::copyGridFields(GDGameLayer* source, GDGameLayer* target, JavaArray<JavaArray<std::string>> fields) -> bool{

                        if((JavaTemps(), source == 
                                    nullptr
                                 || target == 
                                    nullptr
                                 || javaHere(source)->isDestroyed() || javaHere(target)->isDestroyed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        for (JavaArray<std::string> field : javaRange([&] { return javaIterable(fields); }))
                            {

                        if((JavaTemps(), !JavaObjects::equals(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(source)->gdObject))->name), JavaTemps().keep(field[0]))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    std::string path = (JavaTemps(), field[1]);;
    

    JavaFin<Object*> value = (JavaTemps(), javaFresh(javaHere(this->variables)->has(JavaTemps().keep(javaHere(source)->gdObject), javaRaw(path))
                        ?
                                JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(JavaTemps().keep(javaHere(source)->gdObject), javaRaw(path))))
                                :

                            JavaBoxes::toObject(JavaTemps().keep(field[2]))));;
    
(JavaTemps(), javaHere(this->variables)->set(JavaTemps().keep(javaHere(target)->gdObject), javaRaw(path), javaRaw(value)));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::collectScene(std::string name, ArrayList<GDGameLayer*>* list) -> void{
(JavaTemps(), javaHere(list)->clear());
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->releasedGroups))->containsKey(name)))
                        
                                    {
                                    
    JavaFin<GDGameLayer*> picked = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->state)->releasedGroups))->get(name)));;
    

                        if((JavaTemps(), !javaHere(picked)->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), javaHere(list)->add(javaRaw(picked)));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), javaHere(this->variables)->collect(javaRaw(this->scene), name, list));
    

                        if((JavaTemps(), JavaString::isEmpty(list)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->variables)->collect(javaRaw(this->game), name, list));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::owner(std::string path) -> Object*{

    int32_t dot = (JavaTemps(), JavaString::indexOf(javaRaw(path), '.'));;
    

    int32_t bracket = (JavaTemps(), JavaString::indexOf(javaRaw(path), '['));;
    

    int32_t end = (JavaTemps(), bracket < 0
                        ?
                                dot
                                :

                            (dot < 0
                        ?
                                bracket
                                :

                            Math::min(dot, bracket)));;
    

    std::string root = (JavaTemps(), end < 0
                        ?
                                javaRaw(path)
                                :

                            JavaString::substring(javaRaw(path), int32_t(0), end));;
    

                        if((JavaTemps(), !javaHere(this->variables)->has(javaRaw(this->scene), root) && javaHere(this->variables)->has(javaRaw(this->game), root)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(this->game)));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(this->scene)));
}


    auto GDInstructionOperands::unquote(std::string value) -> std::string{

                        if((JavaTemps(), JavaString::length(javaRaw(value)) >= 2 && JavaString::startsWith(javaRaw(value), "\"") && JavaString::endsWith(javaRaw(value), "\"")))
                        
                                    {
                                    
    std::string literal = (JavaTemps(), JavaString::substring(javaRaw(value), 1, JavaTemps().keep(JavaString::length(javaRaw(value)) -1)));;
    

                        if((JavaTemps(), JavaString::indexOf(literal, '\\') < 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return literal;

                                    }
                                

    JavaFin<StringBuilder*> text = (JavaTemps(), javaFresh(JavaNew<StringBuilder>().get()));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < JavaString::length(literal)); i++)
        {

    char ch = (JavaTemps(), JavaString::charAt(literal, i));;
    

                        if((JavaTemps(), ch == '\\' && i +1 < JavaString::length(literal)))
                        
                                    {
                                    
    char escaped = (JavaTemps(), JavaString::charAt(literal, ++i));;
    

                        if(escaped != '\\' && escaped != '"')
                        
                                    {
                                    (JavaTemps(), javaHere(text)->append('\\'));
    

                                    }
                                
(JavaTemps(), javaHere(text)->append(escaped));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(text)->append(ch));
    

                        }
                            
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(javaRaw(text)));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(value);
}


    auto GDInstructionOperands::compare(double left, std::string op, double right) -> bool{



        switch ((JavaTemps(), JavaString::switchIndex(op, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"=", "==", "!=", "<>", "<", "<=", ">", ">="}; return labels; }))) {
            case 0 /* = */:  case 1 /* == */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return left == right;
}
case 2 /* != */:  case 3 /* <> */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return left != right;
}
case 4 /* < */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return left < right;
}
case 5 /* <= */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return left <= right;
}
case 6 /* > */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return left > right;
}
case 7 /* >= */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return left >= right;
}
default: {throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Comparison ") +JavaString::valueOf(op))));
}

        }       
        
    
}


    auto GDInstructionOperands::expressionProperty(GDObject* anyType, std::string name) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::property(javaRaw(anyType), name));;
}


    auto GDInstructionOperands::halfExtent(GDObject* anyType, bool horizontal) -> double{

    double width = (JavaTemps(), horizontal
                        ?
                                javaRaw(javaHere(anyType)->width)
                                :

                            javaRaw(javaHere(anyType)->height));;
    

    double height = (JavaTemps(), horizontal
                        ?
                                javaRaw(javaHere(anyType)->height)
                                :

                            javaRaw(javaHere(anyType)->width));;
    

    int32_t angle = (JavaTemps(), javaRemainder(JavaTemps().keep(javaHere(anyType)->Angle()), 180));;
    

                        if(angle == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return width *0.5;

                                    }
                                

                        if((JavaTemps(), Math::abs(angle) == 90))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return height *0.5;

                                    }
                                

    double radians = (JavaTemps(), Math::toRadians(angle));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((Math::abs(JavaTemps().keep(Math::cos(radians))) *width +Math::abs(JavaTemps().keep(Math::sin(radians))) *height) *0.5);
}


    auto GDInstructionOperands::edgeCoordinate(GDGameLayer* layer, std::string side) -> double{

    bool horizontal = (JavaTemps(), JavaObjects::equals("BoundingBoxLeft", side) || JavaObjects::equals("BoundingBoxRight", side));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(GDInstructionOperands::property(JavaTemps().keep(javaHere(layer)->gdObject), side))); return javaOrdered1 -(horizontal
                        ?
                                javaHere(layer)->spriteOriginX()
                                :

                            javaHere(layer)->spriteOriginY()); }());
}


    auto GDInstructionOperands::movingCenter(GDGameLayer* layer, bool horizontal) -> double{

    int32_t origin = (JavaTemps(), horizontal
                        ?
                                javaHere(layer)->spriteOriginX()
                                :

                            javaHere(layer)->spriteOriginY());;
    

                        if(origin == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::property(JavaTemps().keep(javaHere(layer)->gdObject), horizontal
                        ?
                                "BoundingBoxCenterX"
                                :

                            "BoundingBoxCenterY"));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((horizontal
                        ?
                                [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->X())); return javaOrdered1 +javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width *0.5; }()
                                :

                            [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->Y())); return javaOrdered1 +javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height *0.5; }()) -origin);
}


    auto GDInstructionOperands::distanceToClosestEdge(GDGameLayer* center, GDGameLayer* moving) -> double{

    double x = (JavaTemps(), GDInstructionOperands::movingCenter(moving, true));;
    

    double y = (JavaTemps(), GDInstructionOperands::movingCenter(moving, false));;
    

    double left = (JavaTemps(), GDInstructionOperands::edgeCoordinate(javaRaw(center), "BoundingBoxLeft"));;
    

    double right = (JavaTemps(), GDInstructionOperands::edgeCoordinate(javaRaw(center), "BoundingBoxRight"));;
    

    double top = (JavaTemps(), GDInstructionOperands::edgeCoordinate(javaRaw(center), "BoundingBoxTop"));;
    

    double bottom = (JavaTemps(), GDInstructionOperands::edgeCoordinate(javaRaw(center), "BoundingBoxBottom"));;
    

                        if(x >= left && x <= right && y >= top && y <= bottom)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::min(JavaTemps().keep(Math::min(x -left, right -x)), JavaTemps().keep(Math::min(y -top, bottom -y))));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::hypot(JavaTemps().keep(x -Math::max(left, JavaTemps().keep(Math::min(right, x)))), JavaTemps().keep(y -Math::max(top, JavaTemps().keep(Math::min(bottom, y))))));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::rectangleObjects(std::string name) -> void{

                        if(
                                        (JavaTemps(), (dynamic_cast<const GDGameLayer*>(JavaTemps().keep(javaHere(this->arguments)->get(name))) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), javaHere(this->other)->clear());
    
(JavaTemps(), javaHere(this->other)->add(JavaTemps().keep(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(this->arguments)->get(name))))));
    

                                    }
                                
                        else {
                            (JavaTemps(), this->collect(name, javaRaw(this->other)));
    

                        }
                            
}


    auto GDInstructionOperands::property(GDObject* anyType, std::string name) -> double{



        switch ((JavaTemps(), JavaString::switchIndex(name, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"Opacity", "CurrentTime", "Duration", "Volume", "PlaybackSpeed", "Width", "Height", "X", "Y", "BoundingBoxLeft", "BoundingBoxTop", "CenterX", "BoundingBoxCenterX", "CenterY", "BoundingBoxCenterY", "BoundingBoxRight", "BoundingBoxBottom", "Animation", "AnimationSpeedScale", "SpineObject::Animation", "SpineObject::SpineObject::Animation", "ZOrder", "Direction", "ScaleX", "ScaleY", "Angle"}; return labels; }))) {
            case 0 /* Opacity */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(anyType)->opacity);
}
case 1 /* CurrentTime */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(anyType)->video))->time());;
}
case 2 /* Duration */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(anyType)->video))->duration());;
}
case 3 /* Volume */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(anyType)->video))->volume());;
}
case 4 /* PlaybackSpeed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 1;
}
case 5 /* Width */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(anyType)->width);
}
case 6 /* Height */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(anyType)->height);
}
case 7 /* X */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(anyType)->X());;
}
case 8 /* Y */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(anyType)->Y());;
}
case 9 /* BoundingBoxLeft */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(anyType)->X())); return javaOrdered1_1 +javaHere(anyType)->width *0.5; }())); return javaOrdered1 -GDInstructionOperands::halfExtent(javaRaw(anyType), true); }());
}
case 10 /* BoundingBoxTop */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(anyType)->Y())); return javaOrdered1_1 +javaHere(anyType)->height *0.5; }())); return javaOrdered1 -GDInstructionOperands::halfExtent(javaRaw(anyType), false); }());
}
case 11 /* CenterX */:  case 12 /* BoundingBoxCenterX */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(anyType)->X())); return javaOrdered1 +javaHere(anyType)->width *(0.5 -javaHere(anyType)->maskAnchorX); }());
}
case 13 /* CenterY */:  case 14 /* BoundingBoxCenterY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(anyType)->Y())); return javaOrdered1 +javaHere(anyType)->height *(0.5 -javaHere(anyType)->maskAnchorY); }());
}
case 15 /* BoundingBoxRight */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(anyType)->X())); return javaOrdered1_1 +javaHere(anyType)->width *0.5; }())); return javaOrdered1 +GDInstructionOperands::halfExtent(javaRaw(anyType), true); }());
}
case 16 /* BoundingBoxBottom */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(anyType)->Y())); return javaOrdered1_1 +javaHere(anyType)->height *0.5; }())); return javaOrdered1 +GDInstructionOperands::halfExtent(javaRaw(anyType), false); }());
}
case 17 /* Animation */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(anyType)->animation);
}
case 18 /* AnimationSpeedScale */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(anyType)->timeScale);
}
case 19 /* SpineObject::Animation */:  case 20 /* SpineObject::SpineObject::Animation */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(anyType)->animationMixingDuration);
}
case 21 /* ZOrder */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(anyType)->zOrder -javaHere(anyType)->placementDepthBase);
}
case 22 /* Direction */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(anyType)->directionOrAngle());;
}
case 23 /* ScaleX */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(anyType)->scaleX);
}
case 24 /* ScaleY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(anyType)->scaleY);
}
case 25 /* Angle */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(anyType)->Angle());;
}
default: {throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Object property ") +JavaString::valueOf(name))));
}

        }       
        
    
}


    auto GDInstructionOperands::operator_(std::string expression, std::string operators) -> int32_t{

    int32_t depth = 0;;
    

    int32_t last =  -1;;
    

    bool quoted = false;;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < JavaString::length(expression)); i++)
        {

    char ch = (JavaTemps(), JavaString::charAt(expression, i));;
    

                        if(quoted && ch == '\\')
                        
                                    {
                                    i++;
    


                        continue;
                    

                                    }
                                

                        if(ch == '"')
                        
                                    {
                                    quoted= !quoted;
    

                                    }
                                

                        if(quoted)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if(ch == '(' || ch == '[')
                        
                                    {
                                    depth++;
    

                                    }
                                

                        if(ch == ')' || ch == ']')
                        
                                    {
                                    depth--;
    

                                    }
                                

                        if(depth < 0)
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Unbalanced expression ") +JavaString::valueOf(expression))));

                                    }
                                

                        if((JavaTemps(), depth == 0 && JavaString::indexOf(operators, ch) >= 0))
                        
                                    {
                                    
    int32_t previous = i -1;;
    

        while((JavaTemps(), previous >= 0 && Character::isWhitespace(JavaTemps().keep(JavaString::charAt(expression, previous)))))
        {
previous--;
    
}


                        if((JavaTemps(), previous < 0 || JavaString::indexOf("+-*/(", JavaTemps().keep(JavaString::charAt(expression, previous))) >= 0))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), previous > 0 && JavaString::indexOf("eE", JavaTemps().keep(JavaString::charAt(expression, previous))) >= 0 && Character::isDigit(JavaTemps().keep(JavaString::charAt(expression, previous -1))) && (ch == '+' || ch == '-')))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
last= i;
    

                                    }
                                
}


                        if(depth != 0 || quoted)
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Unbalanced expression ") +JavaString::valueOf(expression))));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return last;
}


    auto GDInstructionOperands::term(std::string value) -> std::string{

    std::string term = (JavaTemps(), JavaString::trim(javaRaw(value)));;
    

                        if((JavaTemps(), JavaString::startsWith(term, "this.gdUtil.")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::substring(term, javaTemps([&] { return std::string("this.gdUtil.").length(); })));;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(term, "gdUtil.")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::substring(term, javaTemps([&] { return std::string("gdUtil.").length(); })));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return term;
}


    auto GDInstructionOperands::path(std::string value) -> std::string{

    std::string name = (JavaTemps(), JavaString::trim(javaRaw(value)));;
    

                        if((JavaTemps(), JavaString::startsWith(name, "this.globals.")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::substring(name, javaTemps([&] { return std::string("this.globals.").length(); })));;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(name, "this.gameGlobals.")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::substring(name, javaTemps([&] { return std::string("this.gameGlobals.").length(); })));;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(name, "globals.")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::substring(name, javaTemps([&] { return std::string("globals.").length(); })));;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(name, "gameGlobals.")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::substring(name, javaTemps([&] { return std::string("gameGlobals.").length(); })));;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(name, "this.")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::substring(name, javaTemps([&] { return std::string("this.").length(); })));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return name;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::scope(std::string expression) -> Object*{

                        if((JavaTemps(), JavaString::startsWith(expression, "this.gameGlobals.") || JavaString::startsWith(expression, "gameGlobals.")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(this->game)));

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(expression, "this.") || JavaString::startsWith(expression, "globals.")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(this->scene)));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(this->owner(expression))));
}


    auto GDInstructionOperands::stringValue(Object* value) -> std::string{

                        if(
                                        (JavaTemps(), (dynamic_cast<const JavaNumber*>(javaRaw(value)) != nullptr))
                                    )
                        
                                    {
                                    
    JavaFin<Object*> number = value;;
    

                        if((JavaTemps(), JavaBoxes::value<double>(javaRaw(number)) == JavaBoxes::value<int64_t>(javaRaw(number))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::numberText(JavaTemps().keep(JavaBoxes::value<int64_t>(javaRaw(number)))));;

                                    }
                                

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(javaRaw(value)));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::variableText(Object* owner, std::string path) -> std::string{

    int32_t open = (JavaTemps(), JavaString::indexOf(javaRaw(path), '['));;
    

                        if((JavaTemps(), open > 0 && JavaString::endsWith(javaRaw(path), "]") && !JavaString::contains(javaRaw(path), "][")))
                        
                                    {
                                    
    std::string base = (JavaTemps(), JavaString::substring(javaRaw(path), int32_t(0), open));;
    

                        if((JavaTemps(), javaHere(this->variables)->has(javaRaw(owner), base)))
                        
                                    {
                                    
    JavaFin<Object*> array = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(owner), base)))));;
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(array->getClass()))->isArray()))
                        
                                    {
                                    
    int32_t index = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(javaRaw(path), open +1, JavaTemps().keep(JavaString::length(javaRaw(path)) -1)))))));;
    

                        if((JavaTemps(), index < 0 || index >= Array::getLength(javaRaw(array))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::stringValue(JavaTemps().keep(Array::get(javaRaw(array), index))));;

                                    }
                                

                                    }
                                

                                    }
                                

                        if((JavaTemps(), !javaHere(this->variables)->has(javaRaw(owner), javaRaw(path))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::stringValue(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(owner), javaRaw(path)))));;
}


    auto GDInstructionOperands::channel(double hue, double saturation, double lightness, int32_t offset) -> int32_t{

    double k = (JavaTemps(), javaRemainder((offset +hue /30), 12));;
    

    double amplitude = (JavaTemps(), saturation *Math::min(lightness, 1 -lightness));;
    

    double factor = (JavaTemps(), Math::max( -1, JavaTemps().keep(Math::min(1, JavaTemps().keep(Math::min(k -3, 9 -k))))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(255 *(lightness -amplitude *factor)))));
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::rgbMean(std::string arguments) -> std::string{

    int32_t last = (JavaTemps(), GDInstructionOperands::operator_(arguments, ","));;
    

    int32_t first = (JavaTemps(), GDInstructionOperands::operator_(JavaTemps().keep(JavaString::substring(arguments, int32_t(0), last)), ","));;
    

    int32_t low = (JavaTemps(), GDRichText::rgb(JavaTemps().keep(this->text(JavaTemps().keep(JavaString::substring(arguments, int32_t(0), first))))));;
    

    int32_t high = (JavaTemps(), GDRichText::rgb(JavaTemps().keep(this->text(JavaTemps().keep(JavaString::substring(arguments, first +1, last))))));;
    

    double ratio = (JavaTemps(), this->number(JavaTemps().keep(JavaString::substring(arguments, last +1))));;
    

    JavaFin<StringBuilder*> color = (JavaTemps(), javaFresh(JavaNew<StringBuilder>().get()));;
    



        
                        for (
    int32_t shift = 16;shift >= 0; shift -= 8)
        {

                        if(shift < 16)
                        
                                    {
                                    (JavaTemps(), color->append(';'));
    

                                    }
                                

    int32_t a = (JavaTemps(), (low>> JavaUnsignedShift() >>shift)&255);;
    

    int32_t b = (JavaTemps(), (high>> JavaUnsignedShift() >>shift)&255);;
    
(JavaTemps(), color->append(JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(Math::min(255, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(a +ratio *(b -a)))))))))));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(javaRaw(color)));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::hslToRgb(std::string arguments) -> std::string{

    int32_t last = (JavaTemps(), GDInstructionOperands::operator_(arguments, ","));;
    

                        if(last <= 0)
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException("Expected HSL components"));

                                    }
                                

    int32_t first = (JavaTemps(), GDInstructionOperands::operator_(JavaTemps().keep(JavaString::substring(arguments, int32_t(0), last)), ","));;
    

                        if((JavaTemps(), first <= 0 || GDInstructionOperands::operator_(JavaTemps().keep(JavaString::substring(arguments, int32_t(0), first)), ",") >= 0))
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException("Expected three HSL components"));

                                    }
                                

    double hue = (JavaTemps(), javaRemainder(JavaTemps().keep((javaRemainder(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arguments, int32_t(0), first)))), 360) +360)), 360));;
    

    double saturation = (JavaTemps(), Math::max(int32_t(0), JavaTemps().keep(Math::min(100, JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arguments, first +1, last))))))) /100);;
    

    double lightness = (JavaTemps(), Math::max(int32_t(0), JavaTemps().keep(Math::min(100, JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arguments, last +1))))))) /100);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(GDInstructionOperands::channel(hue, saturation, lightness, int32_t(0)))) +JavaString::valueOf(";"))); return JavaString::valueOf(std::move(javaOrdered1_1)) +JavaString::valueOf(JavaTemps().keep(GDInstructionOperands::channel(hue, saturation, lightness, 8))); }())) +JavaString::valueOf(";"))); return JavaString::valueOf(std::move(javaOrdered1)) +JavaString::valueOf(JavaTemps().keep(GDInstructionOperands::channel(hue, saturation, lightness, 4))); }());
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::cameraLayer(std::string arguments) -> std::string{

    int32_t comma = (JavaTemps(), GDInstructionOperands::operator_(arguments, ","));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->text(JavaTemps().keep(comma < 0
                        ?
                                arguments
                                :

                            JavaString::substring(arguments, int32_t(0), comma))));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::structurePath(std::string raw) -> std::string{

    std::string path = (JavaTemps(), GDInstructionOperands::path(raw));;
    

    JavaFin<StringBuilder*> result = (JavaTemps(), javaFresh(JavaNew<StringBuilder>().get()));;
    

    int32_t start = 0;;
    

    int32_t open = (JavaTemps(), JavaString::indexOf(javaRaw(path), '['));;
    

        while(open >= 0)
        {

    int32_t end = (JavaTemps(), JavaString::indexOf(javaRaw(path), ']', open));;
    

                        if(end ==  -1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return path;

                                    }
                                

    std::string identifier = (JavaTemps(), JavaString::substring(javaRaw(path), open +1, end));;
    

    std::string base = (JavaTemps(), JavaString::substring(javaRaw(path), int32_t(0), open));;
    

    JavaFin<Object*> arrayOwner = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->owner(base)))));;
    

                        if((JavaTemps(), start == 0 && javaHere(this->variables)->has(javaRaw(arrayOwner), base) && javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(arrayOwner), base)))->getClass()))->isArray()))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(result->append(base)))->append('.')))->append(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(identifier))))));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaString::indexOf(identifier, '.') > 0 && !JavaString::startsWith(identifier, "\"")))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(result->append(javaRaw(path), start, open)))->append('.')))->append(JavaTemps().keep(this->text(identifier))));
    

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(this->arguments)->containsKey(identifier)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(result->append(javaRaw(path), start, open)))->append('.')))->append(JavaTemps().keep(javaHere(this->arguments)->get(identifier))));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaString::startsWith(identifier, "\"") || JavaString::endsWith(identifier, ")")))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(result->append(javaRaw(path), start, open)))->append('.')))->append(JavaTemps().keep(this->text(identifier))));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(result->append(javaRaw(path), start, open)))->append('.')))->append(identifier));
    

                        }
                            
start= end +1;
    
(JavaTemps(), open= JavaString::indexOf(javaRaw(path), '[', start));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(result->append(JavaTemps().keep(JavaString::substring(javaRaw(path), start))))));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::objectText(std::string name, std::string field) -> std::string{
(JavaTemps(), this->collect(name, javaRaw(this->other)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->other))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";

                                    }
                                

    JavaFin<GDObject*> owner = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->sourceLayer(javaRaw(this->other))))->gdObject));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->variables)->has(javaRaw(owner), field)
                        ?
                                this->variableText(javaRaw(owner), field)
                                :

                            "");;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::choose(std::string argument) -> std::string{

    JavaArray<std::string> choices = (JavaTemps(), JavaString::split(JavaTemps().keep(this->text(argument)), ",",  -1));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(choices[javaHere(this->util)->Random(JavaTemps().keep(choices.javaLength() -1))]);
}


    auto GDInstructionOperands::parseChoice(std::string raw) -> double{

    std::string value = (JavaTemps(), JavaString::trim(raw));;
    

    int32_t index = (JavaTemps(), JavaString::startsWith(javaRaw(value), "+") || JavaString::startsWith(javaRaw(value), "-")
                        ?
                                1
                                :

                            0);;
    

    int32_t start = index;;
    

        while((JavaTemps(), index < JavaString::length(javaRaw(value)) && JavaString::charAt(javaRaw(value), index) >= '0' && JavaString::charAt(javaRaw(value), index) <= '9'))
        {
index++;
    
}


    int32_t digits = index -start;;
    

                        if((JavaTemps(), index < JavaString::length(javaRaw(value)) && JavaString::charAt(javaRaw(value), index) == '.'))
                        
                                    {
                                    index++;
    

        while((JavaTemps(), index < JavaString::length(javaRaw(value)) && JavaString::charAt(javaRaw(value), index) >= '0' && JavaString::charAt(javaRaw(value), index) <= '9'))
        {
index++;
    
digits++;
    
}


                                    }
                                

                        if(digits == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return Double.NaN;

                                    }
                                

                        if((JavaTemps(), index < JavaString::length(javaRaw(value)) && (JavaString::charAt(javaRaw(value), index) == 'E' || JavaString::charAt(javaRaw(value), index) == 'e')))
                        
                                    {
                                    
    int32_t exp = index++;;
    

                        if((JavaTemps(), index < JavaString::length(javaRaw(value)) && (JavaString::charAt(javaRaw(value), index) == '-' || JavaString::charAt(javaRaw(value), index) == '+')))
                        
                                    {
                                    index++;
    

                                    }
                                

    int32_t after = index;;
    

        while((JavaTemps(), index < JavaString::length(javaRaw(value)) && JavaString::charAt(javaRaw(value), index) >= '0' && JavaString::charAt(javaRaw(value), index) <= '9'))
        {
index++;
    
}


                        if(index == after)
                        
                                    {
                                    index= exp;
    

                                    }
                                

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Double.parseDouble(JavaTemps().keep(JavaString::substring(javaRaw(value), int32_t(0), index))));;
}


    auto GDInstructionOperands::digits(int64_t value, int32_t size) -> std::string{

    std::string text = (JavaTemps(), JavaString::numberText(javaRaw(value)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::length(javaRaw(text)) < size
                        ?
                                JavaString::valueOf(JavaTemps().keep(JavaString::substring("000", int32_t(0), JavaTemps().keep(size -JavaString::length(javaRaw(text)))))) +JavaString::valueOf(javaRaw(text))
                                :

                            javaRaw(text));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::text(std::string value) -> std::string{

    std::string expression = (JavaTemps(), GDInstructionOperands::term(javaRaw(value)));;
    

                        if((JavaTemps(), JavaString::isEmpty(expression) || JavaObjects::equals(expression, "EMPTY_STRING")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";

                                    }
                                

    int32_t plus = (JavaTemps(), GDInstructionOperands::operator_(expression, "+"));;
    

                        if(plus > 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->text(JavaTemps().keep(JavaString::substring(expression, int32_t(0), plus))))); return javaOrdered1 +this->text(JavaTemps().keep(JavaString::substring(expression, plus +1))); }());

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(expression, "\"")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::unquote(expression));;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(expression, ".ClickedButtonId()")))
                        
                                    {
                                    
    std::string objectName = (JavaTemps(), GDInstructionOperands::path(JavaTemps().keep(JavaString::substring(expression, int32_t(0), JavaTemps().keep(JavaString::indexOf(expression, ".ClickedButtonId()"))))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->titleClicks))->getOrDefault(objectName, ""));;

                                    }
                                

    int32_t open = (JavaTemps(), JavaString::indexOf(expression, '('));;
    

                        if((JavaTemps(), open >= 0 && JavaString::endsWith(expression, ")")))
                        
                                    {
                                    
    std::string function = (JavaTemps(), JavaString::substring(expression, int32_t(0), open));;
    

    std::string arg = (JavaTemps(), JavaString::trim(JavaTemps().keep(JavaString::substring(expression, open +1, JavaTemps().keep(JavaString::length(expression) -1)))));;
    

                        if((JavaTemps(), JavaString::startsWith(function, "DialogueTree::")))
                        
                                    {
                                    
    std::string operation = (JavaTemps(), GDInstructionOperands::term(JavaTemps().keep(JavaString::substring(function, javaTemps([&] { return std::string("DialogueTree::").length(); })))));;
    

                        if((JavaTemps(), JavaObjects::equals("Option", operation)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->dialogue))->option(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(arg))))));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("OptionsCount", operation)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::numberText(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->dialogue))->optionCount())));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->dialogue))->expression(operation, JavaTemps().keep(GDInstructionOperands::unquote(arg))));;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(function, ".PickedChoice") || JavaString::endsWith(function, ".FocusedChoice") || JavaString::endsWith(function, ".Speaker") || JavaString::endsWith(function, ".Portrait")))
                        
                                    {
                                    (JavaTemps(), this->collect(JavaTemps().keep(JavaString::substring(function, int32_t(0), JavaTemps().keep(JavaString::indexOf(function, '.')))), javaRaw(this->other)));
    

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->other))))
                        
                                    {
                                    
    JavaFin<GDDialogueBox*> box = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->sourceLayer(javaRaw(this->other))))->dialogueBox));;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(box)) != dynamic_cast<const void*>(javaRaw(GDDialogueBox::EMPTY)))))
                        
                                    {
                                    
                        if((JavaTemps(), JavaString::endsWith(function, ".PickedChoice")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(box->picked(JavaTemps().keep(javaHere(this->state)->frameIndex())));;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(function, ".FocusedChoice")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(box->focusedChoice());;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(function, ".Speaker")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(box->speaker());;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(box->portrait());;

                                    }
                                

                                    }
                                

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(function, ".SelectedItem") || JavaString::endsWith(function, ".LockedItemChoice") || JavaString::endsWith(function, ".FocusedItem")))
                        
                                    {
                                    (JavaTemps(), this->collect(JavaTemps().keep(JavaString::substring(function, int32_t(0), JavaTemps().keep(JavaString::indexOf(function, '.')))), javaRaw(this->other)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->other))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";

                                    }
                                

    JavaFin<GDGameLayer*> owner = (JavaTemps(), javaFresh(this->sourceLayer(javaRaw(this->other))));;
    

                        if((JavaTemps(), javaHere(owner)->characterSelector != GDCharacterSelector::EMPTY))
                        
                                    {
                                    
                        if((JavaTemps(), JavaString::endsWith(function, ".LockedItemChoice")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(owner)->characterSelector))->lockedChoice());;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(function, ".FocusedItem")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(owner)->characterSelector))->focused());;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(owner)->characterSelector))->selected());;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->variableText(JavaTemps().keep(javaHere(owner)->gdObject), "SelectedItemId"));;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(function, ".ItemIcon") || JavaString::endsWith(function, ".EquippedItem") || JavaString::endsWith(function, ".FailureReason")))
                        
                                    {
                                    (JavaTemps(), this->collect(JavaTemps().keep(JavaString::substring(function, int32_t(0), JavaTemps().keep(JavaString::indexOf(function, '.')))), javaRaw(this->other)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->other))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";

                                    }
                                

    JavaFin<GDShopDialog*> shop = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->other)->get(int32_t(0))))->shop));;
    

                        if((JavaTemps(), JavaString::endsWith(function, ".FailureReason")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(shop->failure());;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::endsWith(function, ".ItemIcon")
                        ?
                                shop->image(JavaTemps().keep(this->text(arg)))
                                :

                            shop->equipped(JavaTemps().keep(this->text(arg))));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(function, "SettingsDialog::ChoiceValue") || JavaObjects::equals(function, "SettingsDialog::this.gdUtil.ChoiceValue")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->dialogs))->label(JavaTemps().keep(this->text(arg))));;

                                    }
                                

                        if((JavaTemps(), JavaString::contains(function, ".Swipe::") && JavaString::endsWith(function, "Average4Direction")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->objectSwipe))->average(false));;

                                    }
                                

                        if((JavaTemps(), JavaString::contains(function, ".Swipe::") && JavaString::endsWith(function, "Average8Direction")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->objectSwipe))->average(true));;

                                    }
                                



        switch ((JavaTemps(), JavaString::switchIndex(function, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"", "FileSystem.DesktopPath", "FileSystem::DesktopPath", "FileSystem::this.gdUtil.DesktopPath", "FileSystem.DocumentsPath", "FileSystem::DocumentsPath", "FileSystem::this.gdUtil.DocumentsPath", "FileSystem.PathDelimiter", "FileSystem::PathDelimiter", "FileSystem::this.gdUtil.PathDelimiter", "FileSystem.UserHomePath", "FileSystem::UserHomePath", "FileSystem::this.gdUtil.UserHomePath", "FileSystem.DirectoryName", "FileSystem::DirectoryName", "FileSystem::this.gdUtil.DirectoryName", "FileSystem.ExtensionName", "FileSystem::ExtensionName", "FileSystem::this.gdUtil.ExtensionName", "LastPressedKey", "Toolbar::SelectedTool", "Toolbar::this.gdUtil.SelectedTool", "NewLine", "GetArgumentAsString", "VariableString", "GlobalVariableString", "Choose::RandomString", "Choose::this.gdUtil.RandomString", "ArrayTools::Join", "ArrayTools::this.gdUtil.Join", "StrReplaceAll", "StrReplaceOne", "SubStr", "VoiceRecognition::RetrieveStatus", "VoiceRecognition::this.gdUtil.RetrieveStatus", "VoiceRecognition::RetrieveError", "VoiceRecognition::this.gdUtil.RetrieveError", "VoiceRecognition::RetrievetResultText", "VoiceRecognition::this.gdUtil.RetrievetResultText", "Gamepads::this.gdUtil.GamepadType", "Gamepads::this.gdUtil.LastButtonString", "CommonUtils::this.gdUtil.ToLocaleString", "TimeFormatter::ClipTime", "TimeFormatter::this.gdUtil.ClipTime", "TimeFormatter::this.gdUtil.SecondsToHHMMSS000", "PlayerAuthentication::this.gdUtil.Username", "SwipeGesture::Layer", "SwipeGesture::this.gdUtil.Layer", "LargeNumberToString", "ToString", "PlayingCard::Color", "PlayingCard::this.gdUtil.Color", "ColorConversion::HslToRgb", "ColorConversion::this.gdUtil.HslToRgb", "ColorConversion::RgbMean", "ColorConversion::this.gdUtil.RgbMean"}; return labels; }))) {
            case 0 /*  */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->text(arg));;
}
case 1 /* FileSystem.DesktopPath */:  case 2 /* FileSystem::DesktopPath */:  case 3 /* FileSystem::this.gdUtil.DesktopPath */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(GDDirectories::getInstance()))->desktopPath());;
}
case 4 /* FileSystem.DocumentsPath */:  case 5 /* FileSystem::DocumentsPath */:  case 6 /* FileSystem::this.gdUtil.DocumentsPath */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(GDDirectories::getInstance()))->documentsPath());;
}
case 7 /* FileSystem.PathDelimiter */:  case 8 /* FileSystem::PathDelimiter */:  case 9 /* FileSystem::this.gdUtil.PathDelimiter */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(FileSystem::PathDelimiter())));;
}
case 10 /* FileSystem.UserHomePath */:  case 11 /* FileSystem::UserHomePath */:  case 12 /* FileSystem::this.gdUtil.UserHomePath */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(FileSystem::UserHomePath());;
}
case 13 /* FileSystem.DirectoryName */:  case 14 /* FileSystem::DirectoryName */:  case 15 /* FileSystem::this.gdUtil.DirectoryName */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(FileSystem::DirectoryName(JavaTemps().keep(this->text(arg))));;
}
case 16 /* FileSystem.ExtensionName */:  case 17 /* FileSystem::ExtensionName */:  case 18 /* FileSystem::this.gdUtil.ExtensionName */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(FileSystem::ExtensionName(JavaTemps().keep(this->text(arg))));;
}
case 19 /* LastPressedKey */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->lastPressedKey());;
}
case 20 /* Toolbar::SelectedTool */:  case 21 /* Toolbar::this.gdUtil.SelectedTool */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->selectedTool);
}
case 22 /* NewLine */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "\n";
}
case 23 /* GetArgumentAsString */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::stringValue(JavaTemps().keep(javaHere(this->arguments)->getOrDefault(JavaTemps().keep(GDInstructionOperands::unquote(arg)), ""))));;
}
case 24 /* VariableString */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->scope(arg))); return this->variableText(std::move(javaOrdered1), JavaTemps().keep(JavaString::contains(arg, "[")
                        ?
                                this->structurePath(arg)
                                :

                            GDInstructionOperands::path(arg))); }());;
}
case 25 /* GlobalVariableString */: {
    std::string globalTextPath = (JavaTemps(), JavaString::contains(arg, "][") || JavaString::contains(arg, ".")
                        ?
                                this->structurePath(arg)
                                :

                            GDInstructionOperands::path(arg));;
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->game)->implicitStructureStrings))->containsKey(globalTextPath)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->game)->implicitStructureStrings))->get(globalTextPath));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->variableText(javaRaw(this->game), globalTextPath));;
}
case 26 /* Choose::RandomString */:  case 27 /* Choose::this.gdUtil.RandomString */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->choose(arg));;
}
case 28 /* ArrayTools::Join */:  case 29 /* ArrayTools::this.gdUtil.Join */: {
    int32_t comma = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    

    std::string source = (JavaTemps(), JavaString::trim(JavaTemps().keep(JavaString::substring(arg, int32_t(0), comma))));;
    

    JavaFin<Object*> values = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->scope(source))); return javaHere(this->variables)->get(std::move(javaOrdered1), JavaTemps().keep(GDInstructionOperands::path(source))); }()))));;
    

                        if((JavaTemps(), !((dynamic_cast<const JavaBox<JavaArray<std::string>>*>(javaRaw(values)) != nullptr))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::join(JavaTemps().keep(this->text(JavaTemps().keep(JavaString::substring(arg, comma +1)))), JavaTemps().keep(JavaBoxes::unbox<JavaArray<std::string>>(javaRaw(values)))));;
}
case 30 /* StrReplaceAll */:  case 31 /* StrReplaceOne */: {
    int32_t last = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    

    int32_t first = (JavaTemps(), GDInstructionOperands::operator_(JavaTemps().keep(JavaString::substring(arg, int32_t(0), last)), ","));;
    

    std::string whole = (JavaTemps(), this->text(JavaTemps().keep(JavaString::substring(arg, int32_t(0), first))));;
    

    std::string find = (JavaTemps(), this->text(JavaTemps().keep(JavaString::substring(arg, first +1, last))));;
    

    std::string replacement = (JavaTemps(), this->text(JavaTemps().keep(JavaString::substring(arg, last +1))));;
    

                        if((JavaTemps(), JavaObjects::equals(function, "StrReplaceAll")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::replace(whole, find, replacement));;

                                    }
                                

    int32_t found = (JavaTemps(), JavaString::indexOf(whole, find));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(found < 0
                        ?
                                whole
                                :

                            JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::substring(whole, int32_t(0), found))) +JavaString::valueOf(replacement))) +JavaString::valueOf(JavaTemps().keep(JavaString::substring(whole, JavaTemps().keep(found +JavaString::length(find))))));;
}
case 32 /* SubStr */: {
    int32_t end = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    

    int32_t split = (JavaTemps(), GDInstructionOperands::operator_(JavaTemps().keep(JavaString::substring(arg, int32_t(0), end)), ","));;
    

    std::string original = (JavaTemps(), this->text(JavaTemps().keep(JavaString::substring(arg, int32_t(0), split))));;
    

    int32_t begin = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::length(original))); return Math::min(std::move(javaOrdered1), JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, split +1, end))))))))); }());;
    

    int32_t length = (JavaTemps(), Math::max(int32_t(0), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, end +1))))))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::substring(original, begin, JavaTemps().keep(begin +Math::min(length, JavaTemps().keep(JavaString::length(original) -begin)))));;
}
case 33 /* VoiceRecognition::RetrieveStatus */:  case 34 /* VoiceRecognition::this.gdUtil.RetrieveStatus */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->voiceRecognition))->status());;
}
case 35 /* VoiceRecognition::RetrieveError */:  case 36 /* VoiceRecognition::this.gdUtil.RetrieveError */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->voiceRecognition))->error());;
}
case 37 /* VoiceRecognition::RetrievetResultText */:  case 38 /* VoiceRecognition::this.gdUtil.RetrievetResultText */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->voiceRecognition))->result());;
}
case 39 /* Gamepads::this.gdUtil.GamepadType */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->gamepadType(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(arg))))));;
}
case 40 /* Gamepads::this.gdUtil.LastButtonString */: {
    int32_t layoutComma = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), layoutComma))))))); return javaHere(this->state)->lastGamepadButton(std::move(javaOrdered1), JavaTemps().keep(this->text(JavaTemps().keep(JavaString::substring(arg, layoutComma +1))))); }());;
}
case 41 /* CommonUtils::this.gdUtil.ToLocaleString */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(NumberFormat::getNumberInstance()))->format(JavaTemps().keep(this->number(arg))));;
}
case 42 /* TimeFormatter::ClipTime */:  case 43 /* TimeFormatter::this.gdUtil.ClipTime */: 

                            {
                            
    int64_t seconds = (JavaTemps(), Math::max(javaNumberCast<int64_t>(0), JavaTemps().keep(Math::round(JavaTemps().keep(this->number(arg))))));;
    

    std::string partial = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(this->digits(JavaTemps().keep(javaRemainder(seconds /60, 60)), 2))) +JavaString::valueOf(":"))); return JavaString::valueOf(std::move(javaOrdered1)) +JavaString::valueOf(JavaTemps().keep(this->digits(seconds % 60, 2))); }());;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(seconds < 3600
                        ?
                                partial
                                :

                            JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(this->digits(seconds /3600, 2))) +JavaString::valueOf(":"))) +JavaString::valueOf(partial));;

                            }
                    

case 44 /* TimeFormatter::this.gdUtil.SecondsToHHMMSS000 */: {
    int64_t millis = (JavaTemps(), Math::floorMod(JavaTemps().keep(javaNumberCast<int64_t>(JavaTemps().keep((this->number(arg) *1000)))), javaNumberCast<int64_t>(86400000)));;
    

    std::string clock = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered2_1 = javaOrdered(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(this->digits(millis /3600000, 2))) +JavaString::valueOf(":"))); return JavaString::valueOf(std::move(javaOrdered2_1)) +JavaString::valueOf(JavaTemps().keep(this->digits(JavaTemps().keep(javaRemainder(millis /60000, 60)), 2))); }())) +JavaString::valueOf(":"))); return JavaString::valueOf(std::move(javaOrdered1_1)) +JavaString::valueOf(JavaTemps().keep(this->digits(JavaTemps().keep(javaRemainder(millis /1000, 60)), 2))); }())) +JavaString::valueOf("."))); return JavaString::valueOf(std::move(javaOrdered1)) +JavaString::valueOf(JavaTemps().keep(this->digits(millis % 1000, 3))); }());;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(millis < 3600000
                        ?
                                JavaString::substring(clock, 3)
                                :

                            clock);;
}
case 45 /* PlayerAuthentication::this.gdUtil.Username */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";
}
case 46 /* SwipeGesture::Layer */:  case 47 /* SwipeGesture::this.gdUtil.Layer */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->swipe))->layer);
}
case 48 /* LargeNumberToString */:  case 49 /* ToString */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::stringValue(JavaTemps().keep(this->number(arg))));;
}
case 50 /* PlayingCard::Color */:  case 51 /* PlayingCard::this.gdUtil.Color */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::cardColor(JavaTemps().keep(this->number(arg))));;
}
case 52 /* ColorConversion::HslToRgb */:  case 53 /* ColorConversion::this.gdUtil.HslToRgb */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->hslToRgb(arg));;
}
case 54 /* ColorConversion::RgbMean */:  case 55 /* ColorConversion::this.gdUtil.RgbMean */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->rgbMean(arg));;
}
default: {
                        if((JavaTemps(), JavaString::endsWith(function, ".VariableString") && this->selected < javaHere(this->selection)->size()))
                        
                                    {
                                    
    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->selection)->get(javaRaw(this->selected))))->gdObject));;
    

                        if((JavaTemps(), JavaObjects::equals(function, JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(anyType)->name)) +JavaString::valueOf(".VariableString")))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->variableText(javaRaw(anyType), JavaTemps().keep(GDInstructionOperands::path(arg))));;

                                    }
                                

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(function, ".AnimationName")))
                        
                                    {
                                    (JavaTemps(), this->collect(JavaTemps().keep(JavaString::substring(function, int32_t(0), javaTemps([&] { return JavaString::length(function) -std::string(".AnimationName").length(); }))), javaRaw(this->other)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->other))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";

                                    }
                                

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->sourceLayer(javaRaw(this->other))))->gdObject));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(anyType)->getAnimationFromIndex(JavaTemps().keep(javaHere(anyType)->animation)));;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(function, ".ObjectName")))
                        
                                    {
                                    (JavaTemps(), this->collect(JavaTemps().keep(JavaString::substring(function, int32_t(0), javaTemps([&] { return JavaString::length(function) -std::string(".ObjectName").length(); }))), javaRaw(this->other)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::isEmpty(javaRaw(this->other))
                        ?
                                ""
                                :

                            javaRaw(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->other)->get(int32_t(0))))->gdObject))->name));;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(function, ".String")))
                        
                                    {
                                    (JavaTemps(), this->collect(JavaTemps().keep(JavaString::substring(function, int32_t(0), javaTemps([&] { return JavaString::length(function) -std::string(".String").length(); }))), javaRaw(this->other)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::isEmpty(javaRaw(this->other))
                        ?
                                ""
                                :

                            javaHere(JavaTemps().keep(javaHere(this->other)->get(int32_t(0))))->Text());;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(function, "GDGameLayer.Text")))
                        
                                    {
                                    (JavaTemps(), this->collect(JavaTemps().keep(JavaString::substring(function, int32_t(0), javaTemps([&] { return JavaString::length(function) -std::string("GDGameLayer.Text").length(); }))), javaRaw(this->other)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::isEmpty(javaRaw(this->other))
                        ?
                                ""
                                :

                            javaHere(JavaTemps().keep(this->sourceLayer(javaRaw(this->other))))->Text());;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(function, ".VariableString")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->objectText(JavaTemps().keep(JavaString::substring(function, int32_t(0), JavaTemps().keep(JavaString::indexOf(function, '.')))), arg));;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(function, ".Animation::Name") || JavaString::endsWith(function, ".Animation::this.gdUtil.Name")))
                        
                                    {
                                    (JavaTemps(), this->collect(JavaTemps().keep(JavaString::substring(function, int32_t(0), JavaTemps().keep(JavaString::indexOf(function, '.')))), javaRaw(this->other)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->other))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";

                                    }
                                

    JavaFin<GDObject*> animated = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->sourceLayer(javaRaw(this->other))))->gdObject));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(animated->getAnimationFromIndex(JavaTemps().keep(animated->animation)));;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(function, ".AnimationName")))
                        
                                    {
                                    (JavaTemps(), this->collect(JavaTemps().keep(JavaString::substring(function, int32_t(0), javaTemps([&] { return JavaString::length(function) -std::string(".AnimationName").length(); }))), javaRaw(this->other)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->other))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";

                                    }
                                

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->sourceLayer(javaRaw(this->other))))->gdObject));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(anyType)->getAnimationFromIndex(JavaTemps().keep(javaHere(anyType)->animation)));;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(function, ".ObjectName")))
                        
                                    {
                                    
                        if((JavaTemps(), !JavaString::isEmpty(JavaTemps().keep(javaHere(this->state)->clickedObject))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->clickedObject);

                                    }
                                
(JavaTemps(), this->collect(JavaTemps().keep(JavaString::substring(function, int32_t(0), JavaTemps().keep(JavaString::length(function) -11))), javaRaw(this->other)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::isEmpty(javaRaw(this->other))
                        ?
                                ""
                                :

                            javaRaw(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->other)->get(int32_t(0))))->gdObject))->name));;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(function, ".Layer")))
                        
                                    {
                                    
    std::string name = (JavaTemps(), JavaString::substring(function, int32_t(0), JavaTemps().keep(JavaString::length(function) -6)));;
    

                        if(
                                        (JavaTemps(), (dynamic_cast<const GDGameLayer*>(JavaTemps().keep(javaHere(this->arguments)->get(name))) != nullptr))
                                    )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep((javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(this->arguments)->get(name))))))->gdObject))->gdLayerName);

                                    }
                                

                        if((JavaTemps(), this->selected < javaHere(this->selection)->size() && JavaObjects::equals(name, JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->selection)->get(javaRaw(this->selected))))->gdObject))->name))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->selection)->get(javaRaw(this->selected))))->gdObject))->gdLayerName);

                                    }
                                
(JavaTemps(), this->collect(name, javaRaw(this->other)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::isEmpty(javaRaw(this->other))
                        ?
                                ""
                                :

                            javaRaw(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->other)->get(int32_t(0))))->gdObject))->gdLayerName));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::stringValue(JavaTemps().keep(this->number(expression))));;
}

        }       
        
    

                                    }
                                

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventNumbers))->containsKey(expression)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::stringValue(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->eventNumbers))->get(expression))));;

                                    }
                                

                        if((JavaTemps(), javaHere(this->arguments)->containsKey(expression)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::stringValue(JavaTemps().keep(javaHere(this->arguments)->get(expression))));;

                                    }
                                

    std::string name = (JavaTemps(), GDInstructionOperands::path(expression));;
    

    int32_t separator = (JavaTemps(), JavaString::indexOf(expression, '.'));;
    

                        if((JavaTemps(), separator > 0 && !JavaString::startsWith(expression, "this.") && !JavaString::startsWith(expression, "globals.") && !JavaString::startsWith(expression, "gameGlobals.")))
                        
                                    {
                                    (JavaTemps(), this->collect(JavaTemps().keep(JavaString::substring(expression, int32_t(0), separator)), javaRaw(this->other)));
    

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->other))))
                        
                                    {
                                    
    JavaFin<GDObject*> data = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->sourceLayer(javaRaw(this->other))))->gdObject));;
    

    std::string property = (JavaTemps(), JavaString::substring(expression, separator +1));;
    

    int32_t arrayStart = (JavaTemps(), JavaString::indexOf(property, '['));;
    

                        if((JavaTemps(), arrayStart > 0 && JavaString::endsWith(property, "]") && javaHere(this->variables)->has(javaRaw(data), JavaTemps().keep(JavaString::substring(property, int32_t(0), arrayStart)))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->variableText(javaRaw(data), property));;

                                    }
                                

                        if((JavaTemps(), javaHere(this->variables)->has(javaRaw(data), property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->variableText(javaRaw(data), property));;

                                    }
                                

                                    }
                                

                                    }
                                

    int32_t bracket = (JavaTemps(), JavaString::indexOf(name, '['));;
    

                        if((JavaTemps(), bracket > 0 && JavaString::endsWith(name, "]") && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->owner(name))); return javaHere(this->variables)->has(std::move(javaOrdered1), JavaTemps().keep(JavaString::substring(name, int32_t(0), bracket))); }()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->variableText(JavaTemps().keep(this->owner(name)), name));;

                                    }
                                

    int32_t close = (JavaTemps(), JavaString::indexOf(name, "].", bracket +1));;
    

                        if(bracket > 0 && close > bracket)
                        
                                    {
                                    
    int32_t index = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(name, bracket +1, close))))));;
    

    std::string field = (JavaTemps(), JavaString::substring(name, int32_t(0), bracket +1) +index +JavaString::substring(name, close));;
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->structureStrings))->containsKey(field)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->structureStrings))->get(field));;

                                    }
                                

    std::string childPath = (JavaTemps(), this->structurePath(field));;
    

    JavaFin<Object*> childOwner = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->scope(expression)))));;
    

                        if((JavaTemps(), javaHere(this->variables)->has(javaRaw(childOwner), childPath)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->variableText(javaRaw(childOwner), childPath));;

                                    }
                                

                                    }
                                

    JavaFin<Object*> scope = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->scope(expression)))));;
    

                        if((JavaTemps(), javaHere(this->variables)->has(javaRaw(scope), name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->variableText(javaRaw(scope), name));;

                                    }
                                

    int32_t field = (JavaTemps(), JavaString::indexOf(expression, '.'));;
    

                        if((JavaTemps(), field > 0 && Character::isJavaIdentifierStart(JavaTemps().keep(JavaString::charAt(expression, int32_t(0))))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->objectText(JavaTemps().keep(JavaString::substring(expression, int32_t(0), field)), JavaTemps().keep(JavaString::substring(expression, field +1))));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return expression;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::numericVariable(Object* scope, std::string path) -> double{

                        if((JavaTemps(), scope == this->scene && javaHere(JavaTemps().keep(javaHere(this->state)->sliderNumbers))->containsKey(javaRaw(path))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->sliderNumbers))->get(javaRaw(path)));;

                                    }
                                

                        if((JavaTemps(), !javaHere(this->variables)->has(javaRaw(scope), javaRaw(path))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    JavaFin<Object*> value = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(scope), javaRaw(path))))));;
    

                        if(
                                        (JavaTemps(), (dynamic_cast<const JavaNumber*>(javaRaw(value)) != nullptr))
                                    )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::value<double>(javaRaw((value))));;

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const JavaBox<bool>*>(javaRaw(value)) != nullptr))
                                    )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaObjects::equals(javaRaw(Boolean::TRUE), javaRaw(value))
                        ?
                                1
                                :

                            0);;

                                    }
                                

    std::string literal = (JavaTemps(), JavaString::trim(JavaTemps().keep(javaHere(value)->toString())));;
    

                        if((JavaTemps(), JavaString::isEmpty(literal)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Double.parseDouble(literal));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::behaviorValue(GDGameLayer* layer, std::string function, std::string argument) -> double{

    std::string method = (JavaTemps(), JavaString::replace(function, "::this.gdUtil.", "::"));;
    

                        if((JavaTemps(), JavaString::contains(method, ".PlayingCard::")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->cardId(javaRaw(layer), "PlayingCard"))); return GDInstructionOperands::cardNumber(std::move(javaOrdered1), JavaTemps().keep(JavaString::substring(method, JavaTemps().keep(JavaString::lastIndexOf(method, "::") +2)))); }());;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(method, "::AimingAngle")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->turret(JavaTemps().keep(JavaString::substring(method, JavaTemps().keep(JavaString::indexOf(method, '.') +1), JavaTemps().keep(JavaString::indexOf(method, "::")))))))->angle());;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(method, ".PathPainter::IntersectionX") || JavaString::endsWith(method, ".PathPainter::IntersectionY")))
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->fieldPaths))->containsKey(javaRaw(layer))))
                        
                                    {
                                    
    JavaFin<GDFieldPath*> path = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->state)->fieldPaths))->get(javaRaw(layer))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::endsWith(method, "IntersectionX")
                        ?
                                javaRaw(javaHere(path)->hitX)
                                :

                            javaRaw(javaHere(path)->hitY));;

                                    }
                                

    std::string field = (JavaTemps(), JavaString::valueOf("__behavior.PathPainter.MarchingSquare") +JavaString::valueOf(JavaTemps().keep(JavaString::substring(method, JavaTemps().keep(JavaString::indexOf(method, "::") +2)))));;
    

                        if((JavaTemps(), javaHere(this->variables)->has(JavaTemps().keep(javaHere(layer)->gdObject), field)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->numericVariable(JavaTemps().keep(javaHere(layer)->gdObject), field));;

                                    }
                                

                                    }
                                
throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Unknown behavior expression ") +JavaString::valueOf(function))));
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::groupCenter(std::string group, bool horizontal) -> double{

    JavaFin<ArrayList<GDGameLayer*>*> layers = (JavaTemps(), javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));;
    
(JavaTemps(), this->collect(JavaTemps().keep(JavaString::trim(group)), javaRaw(layers)));
    

    double min = Double.POSITIVE_INFINITY;;
    

    double max = Double.NEGATIVE_INFINITY;;
    

                        for (JavaFin<GDGameLayer*> layer : javaRange([&] { return javaIterable(javaRaw(layers)); }))
                            {

                        if((JavaTemps(), javaHere(layer)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), min= Math::min(min, JavaTemps().keep(GDInstructionOperands::property(JavaTemps().keep(javaHere(layer)->gdObject), horizontal
                        ?
                                "BoundingBoxLeft"
                                :

                            "BoundingBoxTop"))));
    
(JavaTemps(), max= Math::max(max, JavaTemps().keep(GDInstructionOperands::property(JavaTemps().keep(javaHere(layer)->gdObject), horizontal
                        ?
                                "BoundingBoxRight"
                                :

                            "BoundingBoxBottom"))));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return min <= max
                        ?
                                (min +max) *0.5
                                :

                            0;;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::betweenPositions(std::string coordinates, bool distance) -> double{

    int32_t third = (JavaTemps(), GDInstructionOperands::operator_(coordinates, ","));;
    

    int32_t second = (JavaTemps(), GDInstructionOperands::operator_(JavaTemps().keep(JavaString::substring(coordinates, int32_t(0), third)), ","));;
    

    int32_t first = (JavaTemps(), GDInstructionOperands::operator_(JavaTemps().keep(JavaString::substring(coordinates, int32_t(0), second)), ","));;
    

    double x1 = (JavaTemps(), this->number(JavaTemps().keep(JavaString::substring(coordinates, int32_t(0), first))));;
    

    double y1 = (JavaTemps(), this->number(JavaTemps().keep(JavaString::substring(coordinates, first +1, second))));;
    

    double x2 = (JavaTemps(), this->number(JavaTemps().keep(JavaString::substring(coordinates, second +1, third))));;
    

    double y2 = (JavaTemps(), this->number(JavaTemps().keep(JavaString::substring(coordinates, third +1))));;
    

                        if(distance)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::hypot(x2 -x1, y2 -y1));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toDegrees(JavaTemps().keep(Math::atan2(y2 -y1, x2 -x1))));;
}


                //@Throws(Exception.constructor)
            
    auto GDInstructionOperands::number(std::string value) -> double{

    std::string expression = (JavaTemps(), GDInstructionOperands::term(javaRaw(value)));;
    

                        if((JavaTemps(), JavaString::isEmpty(expression)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(expression, "gameTickTimeDelayHelper.startTime") || JavaObjects::equals(expression, "this.gameTickTimeDelayHelper.startTime")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->util)->globalsGameTickTimeDelayHelper))->startTime);

                                    }
                                

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Double.parseDouble(expression));;

                //: 
} catch(NumberFormatException& notLiteral_javaThrown)
            { const auto notLiteral_javaHeld = javaCaught(notLiteral_javaThrown); NumberFormatException& notLiteral = *notLiteral_javaHeld.get(); (void) notLiteral;
}


    int32_t split = (JavaTemps(), GDInstructionOperands::operator_(expression, "+-"));;
    

                        if(split < 0)
                        
                                    {
                                    (JavaTemps(), split= GDInstructionOperands::operator_(expression, "*/"));
    

                                    }
                                

                        if(split > 0)
                        
                                    {
                                    
    double left = (JavaTemps(), this->number(JavaTemps().keep(JavaString::substring(expression, int32_t(0), split))));;
    

    double right = (JavaTemps(), this->number(JavaTemps().keep(JavaString::substring(expression, split +1))));;
    



        switch ((JavaTemps(), JavaString::charAt(expression, split))) {
            case '+': {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return left +right;
}
case '-': {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return left -right;
}
case '*': {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return left *right;
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(left /javaDivisor(right));
}

        }       
        
    

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(expression, "-")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(-this->number(JavaTemps().keep(JavaString::substring(expression, 1))));;

                                    }
                                

    int32_t open = (JavaTemps(), JavaString::indexOf(expression, '('));;
    

                        if((JavaTemps(), open >= 0 && JavaString::endsWith(expression, ")")))
                        
                                    {
                                    
    std::string function = (JavaTemps(), JavaString::substring(expression, int32_t(0), open));;
    

    std::string arg = (JavaTemps(), JavaString::substring(expression, open +1, JavaTemps().keep(JavaString::length(expression) -1)));;
    

                        if((JavaTemps(), JavaString::contains(function, ".Swipe::")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->objectSwipe))->measure(function));;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(function, "SwipeGesture::")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->swipe))->value(function, JavaTemps().keep(javaHere(this->state)->sceneTime())));;

                                    }
                                



        switch ((JavaTemps(), JavaString::switchIndex(function, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"Gamepads::GamepadCount", "Gamepads::this.gdUtil.GamepadCount", "SpriteMultitouchJoystick::StickAngle", "SpriteMultitouchJoystick::this.gdUtil.StickAngle", "SpriteMultitouchJoystick::StickForce", "SpriteMultitouchJoystick::this.gdUtil.StickForce", "Gamepads::StickAngle", "Gamepads::this.gdUtil.StickAngle", "Gamepads::StickForce", "Gamepads::this.gdUtil.StickForce", "Gamepads::LastButtonID", "Gamepads::this.gdUtil.LastButtonID", "Gamepads::AxisValue", "Gamepads::this.gdUtil.AxisValue", "SettingsDialog::NumberValue", "SettingsDialog::this.gdUtil.NumberValue", "StrFind", "StrLength", "DistanceBetweenPositions", "DeviceSensors::OrientationAlpha", "DeviceSensors::this.gdUtil.OrientationAlpha", "DeviceSensors::OrientationBeta", "DeviceSensors::this.gdUtil.OrientationBeta", "DeviceSensors::OrientationGamma", "DeviceSensors::this.gdUtil.OrientationGamma", "SaveState::TimeSinceLastSave", "SaveState::this.gdUtil.TimeSinceLastSave", "SaveState::TimeSinceLastLoad", "SaveState::this.gdUtil.TimeSinceLastLoad", "ToRad", "ToDeg", "cos", "sign", "sin", "atan2", "AngleBetweenPositions", "FindCenterOfObjects::CenterOfObjectsX", "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX", "FindCenterOfObjects::CenterOfObjectsY", "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY", "DungeonGenerator::RoomID", "DungeonGenerator::this.gdUtil.RoomID", "DungeonGenerator::NeighborCount", "DungeonGenerator::this.gdUtil.NeighborCount", "MinesweeperFunctions::NeighborCount", "MinesweeperFunctions::this.gdUtil.NeighborCount", "Count", "", "Variable", "VariableNumber", "GlobalVariable", "GetArgumentAsNumber", "SceneWindowWidth", "CameraWidth", "ScreenHeight", "SceneWindowHeight", "CameraHeight", "MouseX", "CursorX", "MouseY", "CursorY", "min", "max", "lerp", "clamp", "PinchGesture::CurrentCenterX", "PinchGesture::this.gdUtil.CurrentCenterX", "PinchGesture::CurrentCenterY", "PinchGesture::this.gdUtil.CurrentCenterY", "StartedTouchOrMouseCount", "StartedTouchCount", "StartedTouchOrMouseId", "StartedTouchId", "TouchX", "TouchY", "ToNumber", "sqrt", "mod", "pow", "floor", "ReadPixels::this.gdUtil.ReadPixelRed", "ReadPixels::this.gdUtil.ReadPixelGreen", "ReadPixels::this.gdUtil.ReadPixelBlue", "ReadPixels::this.gdUtil.ReadPixelAlpha", "ReadPixels::ReadPixelRed", "ReadPixels::ReadPixelGreen", "ReadPixels::ReadPixelBlue", "ReadPixels::ReadPixelAlpha", "roundTo", "round", "ceil", "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX", "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY", "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX", "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY", "PlayingCard::Value", "PlayingCard::this.gdUtil.Value", "PlayingCard::SuiteId", "PlayingCard::this.gdUtil.SuiteId", "PlayingCard::Count", "PlayingCard::this.gdUtil.Count", "RectangleMovement::DistanceToClosestEdge", "RectangleMovement::this.gdUtil.DistanceToClosestEdge", "PlayingCard::MaxValue", "PlayingCard::this.gdUtil.MaxValue", "CurvedMovement::PathEndX", "CurvedMovement::PathEndY", "CurvedMovement::this.gdUtil.PathEndX", "CurvedMovement::this.gdUtil.PathEndY", "XFromAngleAndDistance", "YFromAngleAndDistance", "Choose::RandomNumber", "Choose::this.gdUtil.RandomNumber", "RandomWithStep", "Noise::Seed", "Noise::this.gdUtil.Seed", "Noise::Simplex2", "Noise::this.gdUtil.Simplex2", "Noise::Noise2d", "Noise::this.gdUtil.Noise2d", "ExtendedMath::Map", "ExtendedMath::this.gdUtil.Map", "RandomFloat", "RandomFloatInRange", "RandomInRange", "Random", "DialogueTree::OptionsCount", "DialogueTree::this.gdUtil.OptionsCount", "AngleDifference", "exp", "abs", "MousePointerLock::MovementX", "MousePointerLock::this.gdUtil.MovementX", "MousePointerLock::MovementY", "MousePointerLock::this.gdUtil.MovementY", "MousePointerLock::TouchSpeedFactor", "MousePointerLock::this.gdUtil.TouchSpeedFactor", "MousePointerLock::TouchX", "MousePointerLock::this.gdUtil.TouchX", "MousePointerLock::TouchY", "MousePointerLock::this.gdUtil.TouchY", "WithThreeJS::this.gdUtil.CameraAngle", "TimerElapsedTime", "Raycaster3D::IntersectionX", "Raycaster3D::this.gdUtil.IntersectionX", "Raycaster3D::IntersectionY", "Raycaster3D::this.gdUtil.IntersectionY", "ColorConversion::Hue", "ColorConversion::this.gdUtil.Hue", "ColorConversion::Saturation", "ColorConversion::this.gdUtil.Saturation", "ColorConversion::Lightness", "ColorConversion::this.gdUtil.Lightness", "LinkTools::CostSum", "LinkTools::this.gdUtil.CostSum", "FPS::FPS", "FPS::PreciseFPS", "TimeDelta", "SoundChannelVolume", "MusicChannelVolume", "MusicChannelPlayingOffset", "TimeFromStart", "TimeScale", "LayerTimeScale", "Time", "CameraZoom", "CameraX", "CameraCenterX", "CameraY", "CameraCenterY", "CameraRotation", "VueRotation", "CameraAngle", "CameraBorderLeft", "CameraBorderTop", "CameraBorderRight", "CameraBorderBottom", "ArrayTools::IndexOf", "ArrayTools::this.gdUtil.IndexOf", "Inventory::Count", "Inventories::ItemCount", "Inventories::this.gdUtil.ItemCount", "Inventories::ItemCapacity", "Inventories::this.gdUtil.ItemCapacity", "SceneInstancesCount", "PickedInstancesCount", "VariableChildCount", "GlobalVariableChildCount"}; return labels; }))) {
            case 0 /* Gamepads::GamepadCount */:  case 1 /* Gamepads::this.gdUtil.GamepadCount */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->gamepadCount());;
}
case 2 /* SpriteMultitouchJoystick::StickAngle */:  case 3 /* SpriteMultitouchJoystick::this.gdUtil.StickAngle */:  case 4 /* SpriteMultitouchJoystick::StickForce */:  case 5 /* SpriteMultitouchJoystick::this.gdUtil.StickForce */: 

                            {
                            
    int32_t separator = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    

                        if(separator < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), separator))))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->text(JavaTemps().keep(JavaString::substring(arg, separator +1))))); return javaHere(this->state)->touchStick(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(JavaString::endsWith(function, "StickAngle"))); }());;

                            }
                    

case 6 /* Gamepads::StickAngle */:  case 7 /* Gamepads::this.gdUtil.StickAngle */:  case 8 /* Gamepads::StickForce */:  case 9 /* Gamepads::this.gdUtil.StickForce */: 

                            {
                            
    int32_t stickComma = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), stickComma))))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->text(JavaTemps().keep(JavaString::substring(arg, stickComma +1))))); return javaHere(this->state)->stick(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(JavaString::endsWith(function, "StickAngle"))); }());;

                            }
                    

case 10 /* Gamepads::LastButtonID */:  case 11 /* Gamepads::this.gdUtil.LastButtonID */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->lastButtonId(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(arg))))));;
}
case 12 /* Gamepads::AxisValue */:  case 13 /* Gamepads::this.gdUtil.AxisValue */: 

                            {
                            
    int32_t lastComma = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    

    int32_t firstComma = (JavaTemps(), GDInstructionOperands::operator_(JavaTemps().keep(JavaString::substring(arg, int32_t(0), lastComma)), ","));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), firstComma))))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->text(JavaTemps().keep(JavaString::substring(arg, firstComma +1, lastComma))))); return javaHere(this->state)->axisValue(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->text(JavaTemps().keep(JavaString::substring(arg, lastComma +1))))); }());;

                            }
                    

case 14 /* SettingsDialog::NumberValue */:  case 15 /* SettingsDialog::this.gdUtil.NumberValue */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->dialogs))->number(JavaTemps().keep(this->text(arg))));;
}
case 16 /* StrFind */: 

                            {
                            
    int32_t separator = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    

                        if(separator < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;

                                    }
                                

    std::string searched = (JavaTemps(), this->text(JavaTemps().keep(JavaString::substring(arg, int32_t(0), separator))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::indexOf(searched, JavaTemps().keep(this->text(JavaTemps().keep(JavaString::substring(arg, separator +1))))));;

                            }
                    

case 17 /* StrLength */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::length(JavaTemps().keep(this->text(arg))));;
}
case 18 /* DistanceBetweenPositions */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->betweenPositions(arg, true));;
}
case 19 /* DeviceSensors::OrientationAlpha */:  case 20 /* DeviceSensors::this.gdUtil.OrientationAlpha */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->orientationAlpha());;
}
case 21 /* DeviceSensors::OrientationBeta */:  case 22 /* DeviceSensors::this.gdUtil.OrientationBeta */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->orientationBeta());;
}
case 23 /* DeviceSensors::OrientationGamma */:  case 24 /* DeviceSensors::this.gdUtil.OrientationGamma */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->orientationGamma());;
}
case 25 /* SaveState::TimeSinceLastSave */:  case 26 /* SaveState::this.gdUtil.TimeSinceLastSave */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->saves))->elapsed(true, JavaTemps().keep(javaHere(this->state)->sceneTime())));;
}
case 27 /* SaveState::TimeSinceLastLoad */:  case 28 /* SaveState::this.gdUtil.TimeSinceLastLoad */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->saves))->elapsed(false, JavaTemps().keep(javaHere(this->state)->sceneTime())));;
}
case 29 /* ToRad */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toRadians(JavaTemps().keep(this->number(arg))));;
}
case 30 /* ToDeg */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toDegrees(JavaTemps().keep(this->number(arg))));;
}
case 31 /* cos */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::cos(JavaTemps().keep(this->number(arg))));;
}
case 32 /* sign */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::signum(JavaTemps().keep(this->number(arg))));;
}
case 33 /* sin */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::sin(JavaTemps().keep(this->number(arg))));;
}
case 34 /* atan2 */: {
    int32_t axes = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), axes))))); return Math::atan2(std::move(javaOrdered1), JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, axes +1))))); }());;
}
case 35 /* AngleBetweenPositions */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->betweenPositions(arg, false));;
}
case 36 /* FindCenterOfObjects::CenterOfObjectsX */:  case 37 /* FindCenterOfObjects::this.gdUtil.CenterOfObjectsX */:  case 38 /* FindCenterOfObjects::CenterOfObjectsY */:  case 39 /* FindCenterOfObjects::this.gdUtil.CenterOfObjectsY */: 

                            {
                            (JavaTemps(), this->collect(JavaTemps().keep(GDInstructionOperands::path(arg)), javaRaw(this->other)));
    

    bool horizontal = (JavaTemps(), JavaString::endsWith(function, "X"));;
    

    int32_t min = Integer.MAX_VALUE;;
    

    int32_t max = Integer.MIN_VALUE;;
    

                        for (JavaVar<GDGameLayer*> item : javaRange([&] { return javaIterable(javaRaw(this->other)); }))
                            {

                        if((JavaTemps(), !javaHere(item)->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), min= Math::min(min, JavaTemps().keep(horizontal
                        ?
                                javaHere(item)->getXP()
                                :

                            javaHere(item)->getYP())));
    
(JavaTemps(), max= Math::max(max, JavaTemps().keep(horizontal
                        ?
                                javaHere(item)->getX2()
                                :

                            javaHere(item)->getY2())));
    

                                    }
                                
}


                        if(max < min)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((horizontal
                        ?
                                [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->cameraLeft(""))); return javaOrdered1 +javaHere(this->util)->SceneWindowWidth() /2; }()
                                :

                            [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->cameraTop(""))); return javaOrdered1 +javaHere(this->util)->SceneWindowHeight() /2; }()));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return (max +static_cast<double>(min)) /2;

                            }
                    

case 40 /* DungeonGenerator::RoomID */:  case 41 /* DungeonGenerator::this.gdUtil.RoomID */:  case 42 /* DungeonGenerator::NeighborCount */:  case 43 /* DungeonGenerator::this.gdUtil.NeighborCount */: {(JavaTemps(), this->collect(JavaTemps().keep(GDInstructionOperands::path(arg)), javaRaw(this->other)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::isEmpty(javaRaw(this->other))
                        ?
                                0
                                :

                            [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(this->sourceLayer(javaRaw(this->other))))->gdObject)); return this->numericVariable(std::move(javaOrdered1), JavaTemps().keep(JavaString::endsWith(function, "RoomID")
                        ?
                                "__DungeonGenerator.RoomID"
                                :

                            "__DungeonGenerator.Neighbors")); }());;
}
case 44 /* MinesweeperFunctions::NeighborCount */:  case 45 /* MinesweeperFunctions::this.gdUtil.NeighborCount */: {(JavaTemps(), this->collect(JavaTemps().keep(GDInstructionOperands::path(arg)), javaRaw(this->other)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::isEmpty(javaRaw(this->other))
                        ?
                                0
                                :

                            this->numericVariable(JavaTemps().keep(javaHere(JavaTemps().keep(this->sourceLayer(javaRaw(this->other))))->gdObject), javaRaw(GDInstructionOperands::GRID_NEIGHBORS)));;
}
case 46 /* Count */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->countInstances(JavaTemps().keep(GDInstructionOperands::path(arg)), true));;
}
case 47 /*  */:  case 48 /* Variable */:  case 49 /* VariableNumber */: {
                        if((JavaTemps(), JavaString::contains(arg, "][") || JavaString::contains(arg, "].") || JavaString::contains(arg, ".VariableString(") || JavaString::contains(arg, "[\"")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->scope(arg))); return this->numericVariable(std::move(javaOrdered1), JavaTemps().keep(this->structurePath(arg))); }());;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->number(arg));;
}
case 50 /* GlobalVariable */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->numericVariable(javaRaw(this->game), JavaTemps().keep(GDInstructionOperands::path(arg))));;
}
case 51 /* GetArgumentAsNumber */: 

                            {
                            
    std::string argument = (JavaTemps(), JavaString::trim(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->arguments)->getOrDefault(JavaTemps().keep(GDInstructionOperands::unquote(arg)), int32_t(0))))->toString())));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::isEmpty(argument)
                        ?
                                0.0
                                :

                            Double.parseDouble(argument));;

                            }
                    

case 52 /* SceneWindowWidth */:  case 53 /* CameraWidth */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->util)->SceneWindowWidth());;
}
case 54 /* ScreenHeight */:  case 55 /* SceneWindowHeight */:  case 56 /* CameraHeight */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->util)->SceneWindowHeight());;
}
case 57 /* MouseX */:  case 58 /* CursorX */: {
    double centerX = (JavaTemps(), javaHere(this->util)->SceneWindowWidth() /2.0);;
    

    std::string mouseLayerX = (JavaTemps(), this->cameraLayer(arg));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->projectedOrigin(mouseLayerX, true) +centerX)); return javaOrdered1 +[&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep((javaHere(this->util)->MouseX() -centerX))); return javaOrdered1_1 /javaDivisor(JavaTemps().keep(javaHere(this->state)->cameraZoom(mouseLayerX))); }(); }());
}
case 59 /* MouseY */:  case 60 /* CursorY */: {
    double centerY = (JavaTemps(), javaHere(this->util)->SceneWindowHeight() /2.0);;
    

    std::string mouseLayerY = (JavaTemps(), this->cameraLayer(arg));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->projectedOrigin(mouseLayerY, false) +centerY)); return javaOrdered1 +[&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep((javaHere(this->util)->MouseY() -centerY))); return javaOrdered1_1 /javaDivisor(JavaTemps().keep(javaHere(this->state)->cameraZoom(mouseLayerY))); }(); }());
}
case 61 /* min */:  case 62 /* max */: {
    int32_t divider = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    

    double lhs = (JavaTemps(), this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), divider))));;
    

    double rhs = (JavaTemps(), this->number(JavaTemps().keep(JavaString::substring(arg, divider +1))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaObjects::equals("min", function)
                        ?
                                Math::min(lhs, rhs)
                                :

                            Math::max(lhs, rhs));;
}
case 63 /* lerp */: {
    int32_t weight = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    

    int32_t boundary = (JavaTemps(), GDInstructionOperands::operator_(JavaTemps().keep(JavaString::substring(arg, int32_t(0), weight)), ","));;
    

    double from = (JavaTemps(), this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), boundary))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(from +[&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep((this->number(JavaTemps().keep(JavaString::substring(arg, boundary +1, weight))) -from))); return javaOrdered1 *this->number(JavaTemps().keep(JavaString::substring(arg, weight +1))); }());
}
case 64 /* clamp */: {
    int32_t last = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    

    int32_t first = (JavaTemps(), GDInstructionOperands::operator_(JavaTemps().keep(JavaString::substring(arg, int32_t(0), last)), ","));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, first +1, last))))); return Math::max(std::move(javaOrdered1), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, last +1))))); return Math::min(std::move(javaOrdered1_1), JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), first))))); }())); }());;
}
case 65 /* PinchGesture::CurrentCenterX */:  case 66 /* PinchGesture::this.gdUtil.CurrentCenterX */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->pinchCenter(true, JavaTemps().keep(this->text(arg))));;
}
case 67 /* PinchGesture::CurrentCenterY */:  case 68 /* PinchGesture::this.gdUtil.CurrentCenterY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->pinchCenter(false, JavaTemps().keep(this->text(arg))));;
}
case 69 /* StartedTouchOrMouseCount */:  case 70 /* StartedTouchCount */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->startedTouches());;
}
case 71 /* StartedTouchOrMouseId */:  case 72 /* StartedTouchId */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->startedId(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(arg))))));;
}
case 73 /* TouchX */:  case 74 /* TouchY */: {
    std::string idExpression = arg;;
    

    int32_t touchSeparator = (JavaTemps(), GDInstructionOperands::operator_(idExpression, ","));;
    

        while(touchSeparator >= 0)
        {
(JavaTemps(), idExpression= JavaString::substring(idExpression, int32_t(0), touchSeparator));
    
(JavaTemps(), touchSeparator= GDInstructionOperands::operator_(idExpression, ","));
    
}


    int32_t touchId = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->number(idExpression))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->touchCoordinate(touchId, JavaTemps().keep(JavaObjects::equals("TouchX", function))));;
}
case 75 /* ToNumber */: {
        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Double.parseDouble(JavaTemps().keep(this->text(arg))));;

                //: 
} catch(NumberFormatException& invalid_javaThrown)
            { const auto invalid_javaHeld = javaCaught(invalid_javaThrown); NumberFormatException& invalid = *invalid_javaHeld.get(); (void) invalid;



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}

}
case 76 /* sqrt */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::sqrt(JavaTemps().keep(this->number(arg))));;
}
case 77 /* mod */: {
    int32_t moduloComma = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    

    double divisor = (JavaTemps(), this->number(JavaTemps().keep(JavaString::substring(arg, moduloComma +1))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(divisor == 0
                        ?
                                0
                                :

                            javaRemainder(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), moduloComma)))), divisor));;
}
case 78 /* pow */: {
    int32_t powerComma = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), powerComma))))); return Math::pow(std::move(javaOrdered1), JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, powerComma +1))))); }());;
}
case 79 /* floor */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::floor(JavaTemps().keep(this->number(arg))));;
}
case 80 /* ReadPixels::this.gdUtil.ReadPixelRed */:  case 81 /* ReadPixels::this.gdUtil.ReadPixelGreen */:  case 82 /* ReadPixels::this.gdUtil.ReadPixelBlue */:  case 83 /* ReadPixels::this.gdUtil.ReadPixelAlpha */:  case 84 /* ReadPixels::ReadPixelRed */:  case 85 /* ReadPixels::ReadPixelGreen */:  case 86 /* ReadPixels::ReadPixelBlue */:  case 87 /* ReadPixels::ReadPixelAlpha */: {
    int32_t pixelComma = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    

    int32_t px = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), pixelComma))))));;
    

    int32_t py = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, pixelComma +1))))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->channel(function, px, py));;
}
case 88 /* roundTo */: {
    int32_t roundSeparator = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    

    double precision = (JavaTemps(), Math::pow(10, JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, roundSeparator +1))))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::floor(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), roundSeparator))) *precision +0.5)) /javaDivisor(precision));
}
case 89 /* round */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::floor(JavaTemps().keep(this->number(arg) +0.5)));;
}
case 90 /* ceil */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::ceil(JavaTemps().keep(this->number(arg))));;
}
case 91 /* ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX */:  case 92 /* ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY */:  case 93 /* ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX */:  case 94 /* ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->groupCenter(arg, JavaTemps().keep(JavaString::endsWith(function, "X"))));;
}
case 95 /* PlayingCard::Value */:  case 96 /* PlayingCard::this.gdUtil.Value */:  case 97 /* PlayingCard::SuiteId */:  case 98 /* PlayingCard::this.gdUtil.SuiteId */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(arg))); return GDInstructionOperands::cardNumber(std::move(javaOrdered1), JavaTemps().keep(JavaString::replace(JavaTemps().keep(JavaString::substring(function, JavaTemps().keep(JavaString::lastIndexOf(function, "::") +2))), "this.gdUtil.", ""))); }());;
}
case 99 /* PlayingCard::Count */:  case 100 /* PlayingCard::this.gdUtil.Count */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDInstructionOperands::RANKS_PER_SUIT *GDInstructionOperands::SUITS;
}
case 101 /* RectangleMovement::DistanceToClosestEdge */:  case 102 /* RectangleMovement::this.gdUtil.DistanceToClosestEdge */: 

                            {
                            
    int32_t edgeSeparator = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    

                        if(edgeSeparator < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                
(JavaTemps(), this->rectangleObjects(JavaTemps().keep(JavaString::trim(JavaTemps().keep(JavaString::substring(arg, int32_t(0), edgeSeparator))))));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->other))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    JavaFin<GDGameLayer*> center = (JavaTemps(), javaFresh(this->sourceLayer(javaRaw(this->other))));;
    
(JavaTemps(), this->rectangleObjects(JavaTemps().keep(JavaString::trim(JavaTemps().keep(JavaString::substring(arg, edgeSeparator +1))))));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->other))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::distanceToClosestEdge(javaRaw(center), JavaTemps().keep(this->sourceLayer(javaRaw(this->other)))));;

                            }
                    

case 103 /* PlayingCard::MaxValue */:  case 104 /* PlayingCard::this.gdUtil.MaxValue */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDInstructionOperands::RANKS_PER_SUIT -1;
}
case 105 /* CurvedMovement::PathEndX */:  case 106 /* CurvedMovement::PathEndY */:  case 107 /* CurvedMovement::this.gdUtil.PathEndX */:  case 108 /* CurvedMovement::this.gdUtil.PathEndY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->text(arg))); return javaHere(JavaTemps().keep(javaHere(this->state)->curves))->endpoint(std::move(javaOrdered1), JavaTemps().keep(JavaString::endsWith(function, "X"))); }());;
}
case 109 /* XFromAngleAndDistance */:  case 110 /* YFromAngleAndDistance */: 

                            {
                            
    int32_t splitAt = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    

                        if(splitAt < 0)
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException("Expected angle and distance"));

                                    }
                                

    double radians = (JavaTemps(), Math::toRadians(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), splitAt))))));;
    

    double distance = (JavaTemps(), this->number(JavaTemps().keep(JavaString::substring(arg, splitAt +1))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(distance *(JavaString::startsWith(function, "X")
                        ?
                                Math::cos(radians)
                                :

                            Math::sin(radians)));

                            }
                    

case 111 /* Choose::RandomNumber */:  case 112 /* Choose::this.gdUtil.RandomNumber */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDInstructionOperands::parseChoice(JavaTemps().keep(this->choose(arg))));;
}
case 113 /* RandomWithStep */: {
    int32_t stepSeparator = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    

    int32_t limitSeparator = (JavaTemps(), GDInstructionOperands::operator_(JavaTemps().keep(JavaString::substring(arg, int32_t(0), stepSeparator)), ","));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), limitSeparator))))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, limitSeparator +1, stepSeparator))))))); return javaHere(this->util)->RandomWithStep(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, stepSeparator +1))))))); }());;
}
case 114 /* Noise::Seed */:  case 115 /* Noise::this.gdUtil.Seed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->noise))->seed());;
}
case 116 /* Noise::Simplex2 */:  case 117 /* Noise::this.gdUtil.Simplex2 */: 

                            {
                            
    int32_t noiseSeparator = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), noiseSeparator))))); return javaHere(this->state)->noise2d("", std::move(javaOrdered1), JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, noiseSeparator +1))))); }());;

                            }
                    

case 118 /* Noise::Noise2d */:  case 119 /* Noise::this.gdUtil.Noise2d */: 

                            {
                            
    int32_t noiseSecondComma = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    

    int32_t noiseFirstComma = (JavaTemps(), GDInstructionOperands::operator_(JavaTemps().keep(JavaString::substring(arg, int32_t(0), noiseSecondComma)), ","));;
    

    std::string generator = (JavaTemps(), this->text(JavaTemps().keep(JavaString::substring(arg, int32_t(0), noiseFirstComma))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, noiseFirstComma +1, noiseSecondComma))))); return javaHere(this->state)->noise2d(generator, std::move(javaOrdered1), JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, noiseSecondComma +1))))); }());;

                            }
                    

case 120 /* ExtendedMath::Map */:  case 121 /* ExtendedMath::this.gdUtil.Map */: 

                            {
                            
    JavaArray<double> numbers = (JavaTemps(), JavaArray<double>(5));;
    

    int32_t end = (JavaTemps(), JavaString::length(arg));;
    



        
                        for (
    int32_t index = 4;index >= 0; index--)
        {

    int32_t start = (JavaTemps(), GDInstructionOperands::operator_(JavaTemps().keep(JavaString::substring(arg, int32_t(0), end)), ","));;
    
(JavaTemps(), numbers[index]= javaFresh(this->number(JavaTemps().keep(JavaString::substring(arg, start +1, end)))));
    
end= start;
    
}


                        if((JavaTemps(), numbers[2] == numbers[1]))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(numbers[3]);

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(numbers[3] +(numbers[0] -numbers[1]) *(numbers[4] -numbers[3]) /javaDivisor(JavaTemps().keep((numbers[2] -numbers[1]))));

                            }
                    

case 122 /* RandomFloat */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->util)->RandomFloat(JavaTemps().keep(this->number(arg))));;
}
case 123 /* RandomFloatInRange */: {
    int32_t floatComma = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), floatComma))))); return javaHere(this->util)->RandomFloatInRange(std::move(javaOrdered1), JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, floatComma +1))))); }());;
}
case 124 /* RandomInRange */: {
    int32_t comma = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), comma))))))); return javaHere(this->util)->RandomInRange(std::move(javaOrdered1), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, comma +1))))))); }());;
}
case 125 /* Random */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->util)->Random(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(arg))))));;
}
case 126 /* DialogueTree::OptionsCount */:  case 127 /* DialogueTree::this.gdUtil.OptionsCount */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->dialogue))->optionCount());;
}
case 128 /* AngleDifference */: {
    int32_t angleSeparator = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::IEEEremainder(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), angleSeparator))))); return javaOrdered1 -this->number(JavaTemps().keep(JavaString::substring(arg, angleSeparator +1))); }()), 360.0));;
}
case 129 /* exp */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::exp(JavaTemps().keep(this->number(arg))));;
}
case 130 /* abs */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::abs(JavaTemps().keep(this->number(arg))));;
}
case 131 /* MousePointerLock::MovementX */:  case 132 /* MousePointerLock::this.gdUtil.MovementX */:  case 133 /* MousePointerLock::MovementY */:  case 134 /* MousePointerLock::this.gdUtil.MovementY */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->util)->MouseX())); return javaHere(JavaTemps().keep(javaHere(this->state)->relativePointer))->hover(std::move(javaOrdered1), JavaTemps().keep(javaHere(this->util)->MouseY())); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::endsWith(function, "MovementX")
                        ?
                                javaRaw(javaHere(JavaTemps().keep(javaHere(this->state)->relativePointer))->dx)
                                :

                            javaRaw(javaHere(JavaTemps().keep(javaHere(this->state)->relativePointer))->dy));;
}
case 135 /* MousePointerLock::TouchSpeedFactor */:  case 136 /* MousePointerLock::this.gdUtil.TouchSpeedFactor */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->relativePointer))->touchSpeed);
}
case 137 /* MousePointerLock::TouchX */:  case 138 /* MousePointerLock::this.gdUtil.TouchX */:  case 139 /* MousePointerLock::TouchY */:  case 140 /* MousePointerLock::this.gdUtil.TouchY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(arg))))); return javaHere(this->state)->touchCoordinate(std::move(javaOrdered1), JavaTemps().keep(JavaString::endsWith(function, "TouchX"))); }());;
}
case 141 /* WithThreeJS::this.gdUtil.CameraAngle */: {
    std::string axis = (JavaTemps(), this->text(arg));;
    

                        if((JavaTemps(), JavaObjects::equals("X", axis)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(-Math::IEEEremainder(JavaTemps().keep(javaHere(this->state)->cameraPitch), 360));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("Y", axis)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::IEEEremainder(JavaTemps().keep(javaHere(this->state)->cameraYaw), 360));;

                                    }
                                
throw (JavaTemps(), UnsupportedOperationException(JavaTemps().keep(JavaString::valueOf("Camera axis ") +JavaString::valueOf(axis))));
}
case 142 /* TimerElapsedTime */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->timerSeconds(JavaTemps().keep(this->text(arg))));;
}
case 143 /* Raycaster3D::IntersectionX */:  case 144 /* Raycaster3D::this.gdUtil.IntersectionX */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->intersectionX);
}
case 145 /* Raycaster3D::IntersectionY */:  case 146 /* Raycaster3D::this.gdUtil.IntersectionY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->intersectionY);
}
case 147 /* ColorConversion::Hue */:  case 148 /* ColorConversion::this.gdUtil.Hue */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep((JavaNew<GDRecolorizer::Hsl>(JavaTemps().keep(GDInstruction::tintColor(JavaTemps().keep(this->text(arg))))).get())))->hue *360);
}
case 149 /* ColorConversion::Saturation */:  case 150 /* ColorConversion::this.gdUtil.Saturation */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep((JavaNew<GDRecolorizer::Hsl>(JavaTemps().keep(GDInstruction::tintColor(JavaTemps().keep(this->text(arg))))).get())))->saturation *100);
}
case 151 /* ColorConversion::Lightness */:  case 152 /* ColorConversion::this.gdUtil.Lightness */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep((JavaNew<GDRecolorizer::Hsl>(JavaTemps().keep(GDInstruction::tintColor(JavaTemps().keep(this->text(arg))))).get())))->lightness *100);
}
case 153 /* LinkTools::CostSum */:  case 154 /* LinkTools::this.gdUtil.CostSum */: {(JavaTemps(), this->collect(JavaTemps().keep(JavaString::trim(arg)), javaRaw(this->other)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->other))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->numericVariable(JavaTemps().keep(javaHere(JavaTemps().keep(this->sourceLayer(javaRaw(this->other))))->gdObject), javaRaw(GDLinkedGrid::DISTANCE)));;
}
case 155 /* FPS::FPS */:  case 156 /* FPS::PreciseFPS */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->frameRate());;
}
case 157 /* TimeDelta */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->util)->TimeDelta());;
}
case 158 /* SoundChannelVolume */:  case 159 /* MusicChannelVolume */: 

                            {
                            
    JavaFin<GDGlobals::Channel*> volumeChannel = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep((JavaObjects::equals("SoundChannelVolume", function)
                        ?
                                javaRaw(javaHere(this->game)->soundChannels)
                                :

                            javaRaw(javaHere(this->game)->musicChannels))))->get(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(arg)))))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(volumeChannel == 
                                    nullptr
                                
                        ?
                                0
                                :

                            volumeChannel->volume +volumeChannel->volumeFraction);;

                            }
                    

case 160 /* MusicChannelPlayingOffset */: {
    JavaFin<GDGlobals::Channel*> music = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->game)->musicChannels))->get(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(arg)))))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(music == 
                                    nullptr
                                
                        ?
                                0
                                :

                            javaHere(JavaTemps().keep(music->player))->getMediaTime() /1000000.0);;
}
case 161 /* TimeFromStart */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->sceneTime() *0.001);
}
case 162 /* TimeScale */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->timeScale);
}
case 163 /* LayerTimeScale */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->layerTimeScale))->getOrDefault(JavaTemps().keep(this->text(arg)), 1.0));;
}
case 164 /* Time */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->util)->Time(JavaTemps().keep(this->text(arg))));;
}
case 165 /* CameraZoom */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->cameraZoom(JavaTemps().keep(this->cameraLayer(arg))));;
}
case 166 /* CameraX */:  case 167 /* CameraCenterX */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->cameraLeft(JavaTemps().keep(this->cameraLayer(arg))))); return javaOrdered1 +javaHere(this->util)->SceneWindowWidth() /2.0; }());
}
case 168 /* CameraY */:  case 169 /* CameraCenterY */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->cameraTop(JavaTemps().keep(this->cameraLayer(arg))))); return javaOrdered1 +javaHere(this->util)->SceneWindowHeight() /2.0; }());
}
case 170 /* CameraRotation */:  case 171 /* VueRotation */:  case 172 /* CameraAngle */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->cameraAngles))->getOrDefault(JavaTemps().keep(this->cameraLayer(arg)), 0.0));;
}
case 173 /* CameraBorderLeft */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->cameraLeft(JavaTemps().keep(this->cameraLayer(arg))));;
}
case 174 /* CameraBorderTop */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->cameraTop(JavaTemps().keep(this->cameraLayer(arg))));;
}
case 175 /* CameraBorderRight */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->cameraLeft(JavaTemps().keep(this->cameraLayer(arg))))); return javaOrdered1 +javaHere(this->util)->SceneWindowWidth(); }());
}
case 176 /* CameraBorderBottom */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->cameraTop(JavaTemps().keep(this->cameraLayer(arg))))); return javaOrdered1 +javaHere(this->util)->SceneWindowHeight(); }());
}
case 177 /* ArrayTools::IndexOf */:  case 178 /* ArrayTools::this.gdUtil.IndexOf */: {
    int32_t splitAt = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    

                        if(splitAt < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;

                                    }
                                

    std::string sourceName = (JavaTemps(), GDInstructionOperands::path(JavaTemps().keep(JavaString::trim(JavaTemps().keep(JavaString::substring(arg, int32_t(0), splitAt))))));;
    

    JavaFin<Object*> items = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(JavaTemps().keep(this->scope(sourceName)), sourceName)))));;
    

                        if((JavaTemps(), !javaHere(JavaTemps().keep(items->getClass()))->isArray()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;

                                    }
                                

    double sought = (JavaTemps(), this->number(JavaTemps().keep(JavaString::substring(arg, splitAt +1))));;
    



        
                        for (
    int32_t at = 0;(JavaTemps(), at < Array::getLength(javaRaw(items))); at++)
        {

    JavaVar<Object*> item = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(Array::get(javaRaw(items), at)))));;
    

                        if(
                                    (JavaTemps(), (dynamic_cast<const JavaNumber*>(javaRaw(item)) != nullptr)
                                 && JavaBoxes::value<double>(javaRaw((item))) == sought))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return at;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;
}
case 179 /* Inventory::Count */:  case 180 /* Inventories::ItemCount */:  case 181 /* Inventories::this.gdUtil.ItemCount */:  case 182 /* Inventories::ItemCapacity */:  case 183 /* Inventories::this.gdUtil.ItemCapacity */: {
    int32_t separator = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    

                        if(separator < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    std::string inventoryName = (JavaTemps(), this->text(JavaTemps().keep(JavaString::substring(arg, int32_t(0), separator))));;
    

    std::string itemName = (JavaTemps(), this->text(JavaTemps().keep(JavaString::substring(arg, separator +1))));;
    

                        if((JavaTemps(), JavaString::isEmpty(itemName)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->numericVariable(javaRaw(this->scene), JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("Inventories.") +JavaString::valueOf(inventoryName))) +JavaString::valueOf("."))) +JavaString::valueOf(itemName))) +JavaString::valueOf(JavaTemps().keep((JavaString::endsWith(function, "ItemCapacity")
                        ?
                                ".Capacity"
                                :

                            ".Count"))))));;
}
case 184 /* SceneInstancesCount */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->countInstances(JavaTemps().keep(GDInstructionOperands::path(arg)), false));;
}
case 185 /* PickedInstancesCount */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->countInstances(JavaTemps().keep(GDInstructionOperands::path(arg)), true));;
}
case 186 /* VariableChildCount */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->scope(arg))); return javaHere(this->variables)->count(std::move(javaOrdered1), JavaTemps().keep(JavaString::contains(arg, "][")
                        ?
                                this->structurePath(arg)
                                :

                            GDInstructionOperands::path(arg))); }());;
}
case 187 /* GlobalVariableChildCount */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->variables)->count(javaRaw(this->game), JavaTemps().keep(GDInstructionOperands::path(arg))));;
}
default: {
    int32_t dot = (JavaTemps(), JavaString::indexOf(function, '.'));;
    

                        if(dot > 0)
                        
                                    {
                                    
    std::string name = (JavaTemps(), JavaString::substring(function, int32_t(0), dot));;
    

    std::string method = (JavaTemps(), JavaString::substring(function, dot +1));;
    

    JavaVar<GDGameLayer*> layer;;
    

                        if((JavaTemps(), this->selected < javaHere(this->selection)->size() && JavaObjects::equals(name, JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->selection)->get(javaRaw(this->selected))))->gdObject))->name))))
                        
                                    {
                                    (JavaTemps(), layer= javaFresh(javaHere(this->selection)->get(javaRaw(this->selected))));
    

                                    }
                                
                        else {
                            (JavaTemps(), this->collect(name, javaRaw(this->other)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->other))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                
(JavaTemps(), layer= javaFresh(this->sourceLayer(javaRaw(this->other))));
    

                        }
                            

    int32_t behaviorSeparator = (JavaTemps(), JavaString::indexOf(method, "::"));;
    

                        if((JavaTemps(), javaHere(layer)->dialogueBox != GDDialogueBox::EMPTY))
                        
                                    {
                                    
                        if((JavaTemps(), JavaObjects::equals(method, "LineCount")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->dialogueBox))->lineCount());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(method, "CurrentLineIndex")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->dialogueBox))->lineIndex());;

                                    }
                                

                                    }
                                

                        if((JavaTemps(), javaHere(layer)->weaponHud != GDWeaponHud::EMPTY && JavaObjects::equals(method, "ActiveSlot")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->weaponHud))->selected());;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(method, "FireBullet::")))
                        
                                    {
                                    
    std::string stat = (JavaTemps(), GDInstructionOperands::term(JavaTemps().keep(JavaString::substring(method, javaTemps([&] { return std::string("FireBullet::").length(); })))));;
    

                        if((JavaTemps(), JavaObjects::equals(stat, "ReloadTimeLeft")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->numericVariable(JavaTemps().keep(javaHere(layer)->gdObject), "__behavior.FireBullet.ReloadDuration"))); return javaOrdered1 -javaHere(this->state)->readObjectTimer(javaRaw(layer), "__FireBullet.ReloadingTimer"); }())));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(stat, "ShotsPerReload") || JavaObjects::equals(stat, "ShotsBeforeNextReload") || JavaObjects::equals(stat, "AmmoQuantity") || JavaObjects::equals(stat, "ReloadDuration")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->numericVariable(JavaTemps().keep(javaHere(layer)->gdObject), JavaTemps().keep(JavaString::valueOf("__behavior.FireBullet.") +JavaString::valueOf(stat))));;

                                    }
                                

                                    }
                                

                        if((JavaTemps(), javaHere(layer)->upgradePicker != GDUpgradePicker::EMPTY))
                        
                                    {
                                    
                        if((JavaTemps(), JavaObjects::equals(method, "RerollCount") || JavaObjects::equals(method, "this.gdUtil.RerollCount")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->upgradePicker))->rerolls);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(method, "CardCount") || JavaObjects::equals(method, "this.gdUtil.CardCount")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->upgradePicker))->count());;

                                    }
                                

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(method, "PlayingCard::")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->behaviorValue(javaRaw(layer), function, arg));;

                                    }
                                

                        if((JavaTemps(), behaviorSeparator > 0 && JavaString::endsWith(method, "Id") && JavaString::isEmpty(arg)))
                        
                                    {
                                    
    std::string behavior = (JavaTemps(), JavaString::substring(method, int32_t(0), behaviorSeparator +2));;
    

    std::string property = (JavaTemps(), GDInstructionOperands::term(JavaTemps().keep(JavaString::substring(method, behaviorSeparator +2))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->numericVariable(JavaTemps().keep(javaHere(layer)->gdObject), JavaTemps().keep(JavaString::valueOf(behavior) +JavaString::valueOf(property))));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(method, "TweenBehavior::Progress") || JavaObjects::equals(method, "TweenBehavior::this.gdUtil.Progress")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->text(arg))); return javaHere(JavaTemps().keep(javaHere(this->state)->tweens))->progress(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(javaHere(this->state)->sceneTime())); }());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("JoystickAngle", method) || JavaObjects::equals("JoystickForce", method) || JavaObjects::equals("StickAngle", method)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->joystick(javaRaw(layer), JavaTemps().keep(!JavaObjects::equals("JoystickForce", method))));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("StickForce", method) && 
                                    (dynamic_cast<const SoftJoystickInterface*>(JavaTemps().keep(javaHere(layer)->gdObject)) != nullptr))
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->joystick(javaRaw(layer), false));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(method, "PlatformerObject::MaxSpeed") || JavaObjects::equals(method, "PlatformerObject::this.gdUtil.MaxSpeed")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->maximumSpeed(javaRaw(layer)));;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(method, "PlatformerObject::")))
                        
                                    {
                                    
    std::string setting = (JavaTemps(), JavaString::replace(JavaTemps().keep(JavaString::substring(method, behaviorSeparator +2)), "this.gdUtil.", ""));;
    



        switch ((JavaTemps(), JavaString::switchIndex(setting, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"Gravity", "MaxFallingSpeed", "JumpSustainTime", "JumpSpeed"}; return labels; }))) {
            case 0 /* Gravity */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->gravity(javaRaw(layer)));;
}
case 1 /* MaxFallingSpeed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->maxFall(javaRaw(layer)));;
}
case 2 /* JumpSustainTime */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->sustain(javaRaw(layer)));;
}
case 3 /* JumpSpeed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->jumpSpeed(javaRaw(layer)));;
}

        }       
        
    

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(method, "PlatformerEvaluator::")))
                        
                                    {
                                    
    std::string measurement = (JavaTemps(), JavaString::replace(JavaTemps().keep(JavaString::substring(method, behaviorSeparator +2)), "this.gdUtil.", ""));;
    

    int32_t jumpSeparator = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    

                        if((JavaTemps(), JavaObjects::equals(measurement, "JumpPeakY") || JavaObjects::equals(measurement, "JumpPeakTime")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->evaluateJump(javaRaw(layer), measurement, int32_t(0), JavaTemps().keep(this->number(arg))));;

                                    }
                                

                        if((JavaTemps(), jumpSeparator >= 0 && (JavaObjects::equals(measurement, "JumpY") || JavaObjects::equals(measurement, "JumpUpTime") || JavaObjects::equals(measurement, "JumpDownTime"))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), jumpSeparator))))); return javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->evaluateJump(javaRaw(layer), measurement, std::move(javaOrdered1), JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, jumpSeparator +1))))); }());;

                                    }
                                

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(method, "::CurrentSpeed") || JavaString::endsWith(method, "::this.gdUtil.CurrentSpeed")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->horizontalSpeed(javaRaw(layer)));;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(method, "Physics2::") || JavaString::startsWith(method, "Physics2Behavior::")))
                        
                                    {
                                    
    std::string property = (JavaTemps(), JavaString::replace(JavaTemps().keep(JavaString::substring(method, JavaTemps().keep(JavaString::indexOf(method, "::") +2))), "this.gdUtil.", ""));;
    

                        if((JavaTemps(), JavaObjects::equals(property, "TimeScale")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->timeScale());;

                                    }
                                

                        if((JavaTemps(), JavaString::contains(property, "Joint") && !JavaObjects::equals(property, "JointReactionForce")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->jointValue(property, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(arg))))));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(property, "Mass")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->mass(javaRaw(layer)));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(property, "MassCenterX")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->massCenter(javaRaw(layer), true));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(property, "MassCenterY")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->massCenter(javaRaw(layer), false));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(property, "LinearVelocityAngle")))
                        
                                    {
                                    
                        if((JavaTemps(), !javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->ready()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toDegrees(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->velocity(javaRaw(layer), false))); return Math::atan2(std::move(javaOrdered1), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->velocity(javaRaw(layer), true))); }())));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(property, "LinearVelocity") || JavaObjects::equals(property, "LinearVelocityLength")))
                        
                                    {
                                    
                        if((JavaTemps(), !javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->ready()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->velocity(javaRaw(layer), true))); return Math::hypot(std::move(javaOrdered1), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->velocity(javaRaw(layer), false))); }());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(property, "LinearVelocityX") || JavaObjects::equals(property, "LinearVelocityY")))
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->ready()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->velocity(javaRaw(layer), JavaTemps().keep(JavaString::endsWith(property, "X"))));;

                                    }
                                

                                    }
                                

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(method, "::JointReactionForce") || JavaString::endsWith(method, "::this.gdUtil.JointReactionForce")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->reactionForce(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->number(arg))))));;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(method, "RectangleMovement::")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->rectanglePath))->value(JavaTemps().keep(JavaString::replace(JavaTemps().keep(JavaString::substring(method, JavaTemps().keep(JavaString::lastIndexOf(method, ':') +1))), "this.gdUtil.", ""))));;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(method, "SpeedPathMovement::") && JavaString::endsWith(method, "MovementAngle")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->curves))->angle(javaRaw(layer)));;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(method, "SpeedPathMovement::") && JavaString::endsWith(method, "Speed")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->curves))->speed(javaRaw(layer)));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("TopDownMovement::Angle", method) || JavaObjects::equals("TopDownMovement::this.gdUtil.Angle", method)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->topDown))->angle(javaRaw(layer)));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(method, "Territory::Completion") || JavaObjects::equals(method, "Territory::this.gdUtil.Completion")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->field))->completion());;

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(method, "MarchingSquaresBehavior::")))
                        
                                    {
                                    
    std::string fieldMethod = (JavaTemps(), GDInstructionOperands::term(JavaTemps().keep(JavaString::substring(method, JavaTemps().keep(JavaString::indexOf(method, "::") +2)))));;
    

                        if((JavaTemps(), JavaObjects::equals("CellWidth", fieldMethod)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->field))->cellWidth());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("CellHeight", fieldMethod)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->field))->cellHeight());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("ContourThreshold", fieldMethod)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->field))->threshold());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("DimensionX", fieldMethod)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->field))->columns());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("DimensionY", fieldMethod)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->field))->rows());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("AreaLeft", fieldMethod) || JavaObjects::equals("AreaTop", fieldMethod)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("AreaRight", fieldMethod)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->field))->width());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("AreaBottom", fieldMethod)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->field))->height());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("NormalX", fieldMethod) || JavaObjects::equals("NormalY", fieldMethod) || JavaObjects::equals("NormalZ", fieldMethod)))
                        
                                    {
                                    
    int32_t normalSeparator = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), normalSeparator))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, normalSeparator +1))))); return javaHere(JavaTemps().keep(javaHere(layer)->field))->normal(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(JavaString::charAt(fieldMethod, 6) -'X')); }());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("FieldValue", fieldMethod)))
                        
                                    {
                                    
    int32_t pointComma = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), pointComma))))); return javaHere(JavaTemps().keep(javaHere(layer)->field))->valueAt(std::move(javaOrdered1), JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, pointComma +1))))); }());;

                                    }
                                

                                    }
                                

                        if((JavaTemps(), JavaString::contains(method, "::") && !JavaString::startsWith(method, "DraggableSliderControl::") && !JavaString::startsWith(method, "Physics2::this.gdUtil.LinearVelocity")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->behaviorValue(javaRaw(layer), function, arg));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(method, "Charges") || JavaObjects::equals(method, "this.gdUtil.Charges")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->abilities))->charges(JavaTemps().keep(this->text(arg))));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(method, "ForceLength")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->speed(javaRaw(layer)));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(method, "ForceX") || JavaObjects::equals(method, "ForceY")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaObjects::equals(method, "ForceX"))); return javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->component(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(javaHere(this->state)->frameIndex())); }());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(method, "ForceAngle")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->eventForces))->angle(javaRaw(layer)));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(method, "ObjectTimerElapsedTime")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->readObjectTimer(javaRaw(layer), JavaTemps().keep(this->text(arg))));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(method, "AngleToObject")))
                        
                                    {
                                    (JavaTemps(), this->collect(JavaTemps().keep(JavaString::trim(arg)), javaRaw(this->other)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->other))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    JavaFin<GDObject*> center = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->sourceLayer(javaRaw(this->other))))->gdObject));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toDegrees(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(center)->CenterY())); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterY(); }())); return Math::atan2(std::move(javaOrdered1), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(center)->CenterX())); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterX(); }())); }())));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(method, "AngleToPosition")))
                        
                                    {
                                    
    int32_t angleSeparatorForPoint = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toDegrees(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, angleSeparatorForPoint +1))))); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterY(); }())); return Math::atan2(std::move(javaOrdered1), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), angleSeparatorForPoint))))); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterX(); }())); }())));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(method, "VariableChildCount")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(layer)->gdObject)); return javaHere(this->variables)->count(std::move(javaOrdered1), JavaTemps().keep(GDInstructionOperands::path(arg))); }());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(method, "Sprite")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->getIndexedAnimationInterface()))->getFrame());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(method, "XOffset")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(layer)->textureOffsetX);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(method, "YOffset")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(layer)->textureOffsetY);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(method, "ClaimedReward")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->numericVariable(JavaTemps().keep(javaHere(layer)->gdObject), "ClaimedAmount"));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(method, "ActiveSlot")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->numericVariable(JavaTemps().keep(javaHere(layer)->gdObject), "ActiveSlotNum"));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(method, "Variable")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->numericVariable(JavaTemps().keep(javaHere(layer)->gdObject), arg));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("Physics2::this.gdUtil.LinearVelocityX", method)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(layer)->isMovingX());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("Physics2::this.gdUtil.LinearVelocityY", method)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(layer)->isMovingY());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("DistanceToPosition", method)))
                        
                                    {
                                    
    int32_t distanceComma = (JavaTemps(), GDInstructionOperands::operator_(arg, ","));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, int32_t(0), distanceComma))))); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterX(); }())); return Math::hypot(std::move(javaOrdered1), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(arg, distanceComma +1))))); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterY(); }())); }());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("Distance", method)))
                        
                                    {
                                    (JavaTemps(), this->collect(arg, javaRaw(this->other)));
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->other))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    JavaFin<GDObject*> target = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->other)->get(int32_t(0))))->gdObject));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(target)->CenterX())); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterX(); }())); return Math::hypot(std::move(javaOrdered1), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(target)->CenterY())); return javaOrdered1_1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterY(); }())); }());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("ChosenLevel", method)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->selector))->chosen);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("ItemLevel", method)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->shop))->level(JavaTemps().keep(this->text(arg))));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("Money", method)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->shop))->money(JavaTemps().keep(this->text(arg))));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("Scale::Value", method) || JavaObjects::equals("Scale::this.gdUtil.Value", method)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleX);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("Value", method) || JavaObjects::equals("this.gdUtil.Value", method)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->panelControls))->get(javaRaw(layer)));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("DraggableSliderControl::this.gdUtil.Value", method) || JavaObjects::equals("DraggableSliderControl::Value", method)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->sliderValues))->getOrDefault(javaRaw(layer), 0.0));;

                                    }
                                

                        if((JavaTemps(), (JavaObjects::equals("PointX", method) || JavaObjects::equals("PointY", method)) && javaHere(this->state)->hasPhysics() && javaHere(JavaTemps().keep(javaHere(this->state)->physics()))->hasAnchor(javaRaw(layer), JavaTemps().keep(GDInstructionOperands::path(JavaTemps().keep(GDInstructionOperands::unquote(arg)))))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->state)->physics())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(GDInstructionOperands::path(JavaTemps().keep(GDInstructionOperands::unquote(arg))))); return javaHere(javaOrdered1)->anchorValue(javaRaw(layer), std::move(javaOrdered2), JavaTemps().keep(JavaObjects::equals("PointX", method))); }());;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("PointX", method) || JavaObjects::equals("PointY", method)))
                        
                                    {
                                    
    bool horizontal = (JavaTemps(), JavaObjects::equals("PointX", method));;
    

    std::string point = (JavaTemps(), GDInstructionOperands::path(JavaTemps().keep(GDInstructionOperands::unquote(arg))));;
    

                        if((JavaTemps(), javaHere(this->state)->hasOffsetOrigin(JavaTemps().keep(javaHere(layer)->gdObject), point) && !javaHere(JavaTemps().keep(javaHere(this->state)->platforms))->usesLayerBounds(javaRaw(layer))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->state)->spriteWorldPoint(JavaTemps().keep(javaHere(layer)->gdObject), point, horizontal));;

                                    }
                                

    int32_t coordinate = (JavaTemps(), javaHere(this->state)->pointOffset(javaRaw(layer), point, horizontal
                        ?
                                0
                                :

                            1, JavaTemps().keep(horizontal
                        ?
                                javaRaw(this->pointOffsetX)
                                :

                            javaRaw(this->pointOffsetY))));;
    

    float scale = (JavaTemps(), horizontal
                        ?
                                javaRaw(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleX)
                                :

                            javaRaw(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleY));;
    

    int32_t offset = (JavaTemps(), Math::round(JavaTemps().keep(Math::abs(scale) *coordinate)));;
    

    int32_t dimension = (JavaTemps(), horizontal
                        ?
                                javaRaw(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width)
                                :

                            javaRaw(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((horizontal
                        ?
                                javaHere(layer)->getXP()
                                :

                            javaHere(layer)->getYP()) +(scale < 0
                        ?
                                dimension -offset
                                :

                            offset));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->expressionProperty(JavaTemps().keep(javaHere(layer)->gdObject), method));;

                                    }
                                
}

        }       
        
    
throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Unsupported numeric expression ") +JavaString::valueOf(expression))));

                                    }
                                

                        if((JavaTemps(), javaHere(this->arguments)->containsKey(expression)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Double.parseDouble(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(this->arguments)->get(expression))))));;

                                    }
                                

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->eventNumbers))->containsKey(expression)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->state)->eventNumbers))->get(expression));;

                                    }
                                

    int32_t arrayStart = (JavaTemps(), JavaString::indexOf(expression, '['));;
    

    int32_t arrayEnd = (JavaTemps(), JavaString::indexOf(expression, "].", arrayStart +1));;
    

                        if((JavaTemps(), arrayStart > 0 && arrayEnd > arrayStart && !JavaString::isEmpty(JavaTemps().keep(javaHere(this->state)->structureStrings))))
                        
                                    {
                                    
    std::string arrayName = (JavaTemps(), GDInstructionOperands::path(JavaTemps().keep(JavaString::substring(expression, int32_t(0), arrayStart))));;
    

    int32_t item = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(expression, arrayStart +1, arrayEnd))))));;
    

    std::string key = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(arrayName) +JavaString::valueOf('['))) +JavaString::valueOf(javaRaw(item)))) +JavaString::valueOf(JavaTemps().keep(JavaString::substring(expression, arrayEnd))));;
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->structureStrings))->containsKey(key)))
                        
                                    {
                                    
    std::string valueText = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->state)->structureStrings))->get(key));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::isEmpty(valueText)
                        ?
                                0
                                :

                            Double.parseDouble(valueText));;

                                    }
                                

                                    }
                                

    int32_t dot = (JavaTemps(), JavaString::indexOf(expression, '.'));;
    

                        if((JavaTemps(), dot > 0 && !JavaString::startsWith(expression, "this.")))
                        
                                    {
                                    (JavaTemps(), this->collect(JavaTemps().keep(JavaString::substring(expression, int32_t(0), dot)), javaRaw(this->other)));
    

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->other))))
                        
                                    {
                                    
    JavaFin<GDObject*> owner = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->sourceLayer(javaRaw(this->other))))->gdObject));;
    

    std::string path = (JavaTemps(), JavaString::substring(expression, dot +1));;
    

    int32_t bracket = (JavaTemps(), JavaString::indexOf(javaRaw(path), '['));;
    

                        if((JavaTemps(), bracket > 0 && JavaString::endsWith(javaRaw(path), "]")))
                        
                                    {
                                    
    std::string fieldName = (JavaTemps(), JavaString::substring(javaRaw(path), int32_t(0), bracket));;
    

                        if((JavaTemps(), !javaHere(this->variables)->has(javaRaw(owner), fieldName)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    JavaFin<Object*> array = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(owner), fieldName)))));;
    

    int32_t index = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(javaRaw(path), bracket +1, JavaTemps().keep(JavaString::length(javaRaw(path)) -1)))))));;
    

                        if((JavaTemps(), !javaHere(JavaTemps().keep(array->getClass()))->isArray() || index < 0 || index >= Array::getLength(javaRaw(array))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Double.parseDouble(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(Array::get(javaRaw(array), index))))));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->numericVariable(javaRaw(owner), javaRaw(path)));;

                                    }
                                

                                    }
                                

    int32_t bracketStart = (JavaTemps(), JavaString::indexOf(expression, '['));;
    

                        if((JavaTemps(), bracketStart > 0 && JavaString::endsWith(expression, "]")))
                        
                                    {
                                    
    std::string container = (JavaTemps(), JavaString::substring(expression, int32_t(0), bracketStart));;
    

    JavaFin<Object*> parent = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(this->scope(container)))));;
    

    std::string field = (JavaTemps(), GDInstructionOperands::path(container));;
    

                        if((JavaTemps(), !javaHere(this->variables)->has(javaRaw(parent), field)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    JavaFin<Object*> values = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(this->variables)->get(javaRaw(parent), field)))));;
    

                        if((JavaTemps(), !javaHere(JavaTemps().keep(values->getClass()))->isArray() && JavaString::contains(JavaTemps().keep(JavaString::substring(expression, bracketStart)), ".")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->numericVariable(javaRaw(parent), JavaTemps().keep(this->structurePath(expression))));;

                                    }
                                

    int32_t nested = (JavaTemps(), JavaString::indexOf(expression, "][", bracketStart +1));;
    

                        if((JavaTemps(), nested > 0 && 
                                    (dynamic_cast<const JavaBox<JavaArray<JavaArray<std::string>>>*>(javaRaw(values)) != nullptr))
                                )
                        
                                    {
                                    
    int32_t row = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(expression, bracketStart +1, nested))))));;
    

    int32_t col = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(expression, nested +2, JavaTemps().keep(JavaString::length(expression) -1)))))));;
    

    JavaArray<JavaArray<std::string>> rows = (JavaTemps(), JavaBoxes::unbox<JavaArray<JavaArray<std::string>>>(javaRaw(values)));;
    

                        if((JavaTemps(), row < 0 || row >= rows.javaLength() || col < 0 || col >= rows[row].javaLength()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Double.parseDouble(JavaTemps().keep(rows[row][col])));;

                                    }
                                

    int32_t index = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(this->number(JavaTemps().keep(JavaString::substring(expression, bracketStart +1, JavaTemps().keep(JavaString::length(expression) -1)))))));;
    

                        if((JavaTemps(), !javaHere(JavaTemps().keep(values->getClass()))->isArray() || index < 0 || index >= Array::getLength(javaRaw(values))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    JavaFin<Object*> entry = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(Array::get(javaRaw(values), index)))));;
    

                        if(entry == 
                                    nullptr
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

                        if(
                                        (JavaTemps(), (dynamic_cast<const JavaNumber*>(javaRaw(entry)) != nullptr))
                                    )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::value<double>(javaRaw((entry))));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Double.parseDouble(JavaTemps().keep(JavaString::valueOf(javaRaw(entry)))));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->scope(expression))); return this->numericVariable(std::move(javaOrdered1), JavaTemps().keep(GDInstructionOperands::path(expression))); }());;
}


    auto GDInstructionOperands::javaFields() -> void{
(JavaTemps(), this->util= javaFresh(GDUtil::getInstance()));
    
(JavaTemps(), this->arguments= javaFresh(JavaNew<HashMap<std::string, Object*>>().get()));
    
(JavaTemps(), this->selection= javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));
    
(JavaTemps(), this->other= javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));
    
(JavaTemps(), this->context= javaFresh(JavaArray<GDGameLayer*>(0)));
    
this->nearestNode=  -1;
    
this->instanceFilters= GDInstructionOperands::NO_FILTERS;
    
this->pointerSelection= "";
    
(JavaTemps(), this->countLayers= javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));
    
(JavaTemps(), this->positionFilters= javaFresh(JavaNew<ArrayList<PositionFilter*>>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONOPERANDS_CPP
