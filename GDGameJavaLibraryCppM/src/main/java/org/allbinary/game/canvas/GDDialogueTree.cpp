
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUETREE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUETREE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDDialogueTree.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/JavaStringRegex.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Boolean.h"
        
#include <java/io/IOException.h>

      
#include <java/util/ArrayList.h>

      
#include <java/util/HashMap.h>

      
#include <java/util/HashSet.h>

      
#include <org/json/me/JSONArray.h>

      
#include <org/json/me/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/StringBuilder.h")
#include "org/allbinary/game/canvas/StringBuilder.h"
#elif __has_include("StringBuilder.h")
#include "StringBuilder.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#elif __has_include("GDInstruction.h")
#include "GDInstruction.h"
#endif
// Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 

GDDialogueTree::GDDialogueTree() : GDDialogueTree(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDDialogueTree::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDDialogueTree::GDDialogueTree(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDDialogueTree::RESOURCES_owner() -> JavaVar<HashMap<std::string, std::string>*>& { static JavaOnce<JavaVar<HashMap<std::string, std::string>*>> value; return value.get([](JavaVar<HashMap<std::string, std::string>*>& made) { made = (JavaTemps(), javaFresh(JavaNew<HashMap<std::string, std::string>>().get())); }); }
/*final*/JavaFin<HashMap<std::string, std::string>*> GDDialogueTree::RESOURCES __attribute__((init_priority(1000))) = std::move(GDDialogueTree::RESOURCES_owner());

                //@Throws(IOException.constructor)
            
    auto GDDialogueTree::register_(std::string name, JavaArray<std::string> chunks) -> void{

    int32_t count = 0;;
    

                        for (std::string chunk : javaRange([&] { return javaIterable(chunks); }))
                            {

                        if((JavaTemps(), (JavaString::length(chunk)&1) != 0))
                        
                                    {
                                    throw (JavaTemps(), IOException("Incomplete dialogue data"));

                                    }
                                
(JavaTemps(), count += JavaString::length(chunk) /2);
    
}


    JavaArray<int8_t> bytes = (JavaTemps(), JavaArray<int8_t>(count));;
    

    int32_t index = 0;;
    

                        for (std::string chunk : javaRange([&] { return javaIterable(chunks); }))
                            {



        
                        for (
    int32_t i = 0;(JavaTemps(), i < JavaString::length(chunk)); i += 2)
        {

    int32_t high = (JavaTemps(), JavaString::indexOf(javaRaw(GDDialogueTree::HEX), JavaTemps().keep(JavaString::charAt(chunk, i))));;
    

    int32_t low = (JavaTemps(), JavaString::indexOf(javaRaw(GDDialogueTree::HEX), JavaTemps().keep(JavaString::charAt(chunk, i +1))));;
    

                        if(high < 0 || low < 0)
                        
                                    {
                                    throw (JavaTemps(), IOException("Invalid dialogue data"));

                                    }
                                
(JavaTemps(), bytes[index++]= javaNumberCast<int8_t>(((high<<4) | low)));
    
}

}

(JavaTemps(), javaHere(GDDialogueTree::RESOURCES)->put(name, JavaTemps().keep(JavaString::fromChars(bytes, "UTF-8"))));
    
}


                //@Throws(Exception.constructor)
            
    auto GDDialogueTree::load(std::string file) -> void{

                        if((JavaTemps(), JavaString::isEmpty(file) || JavaString::contains(file, "..") || JavaString::contains(file, ":") || JavaString::contains(file, "/") || JavaString::contains(file, "\\")))
                        
                                    {
                                    throw (JavaTemps(), IOException("Expected a local dialogue resource"));

                                    }
                                

                        if((JavaTemps(), !javaHere(GDDialogueTree::RESOURCES)->containsKey(file)))
                        
                                    {
                                    throw (JavaTemps(), IOException(JavaTemps().keep(JavaString::valueOf("Missing dialogue file ") +JavaString::valueOf(file))));

                                    }
                                
(JavaTemps(), this->read(JavaTemps().keep(javaHere(GDDialogueTree::RESOURCES)->get(file))));
    
}


                //@Throws(Exception.constructor)
            
    auto GDDialogueTree::read(std::string data) -> void{

    JavaFin<JSONArray*> tree = (JavaTemps(), javaFresh(JavaNew<JSONArray>(javaRaw(data)).get()));;
    
(JavaTemps(), javaHere(this->branches)->clear());
    
this->kind= "";
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < tree->length()); i++)
        {

    JavaFin<JSONObject*> node = (JavaTemps(), javaFresh(tree->getJSONObject(i)));;
    
(JavaTemps(), javaHere(this->branches)->put(JavaTemps().keep(JavaString::trim(JavaTemps().keep(node->getString("title")))), JavaTemps().keep(node->getString("body"))));
    
}

}


    auto GDDialogueTree::condition(std::string text) -> bool{

    int32_t and_ = (JavaTemps(), JavaString::indexOf(javaRaw(text), " and "));;
    

                        if(and_ >= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->condition(JavaTemps().keep(JavaString::substring(javaRaw(text), int32_t(0), and_))) && this->condition(JavaTemps().keep(JavaString::substring(javaRaw(text), and_ +5))));

                                    }
                                

    int32_t eq = (JavaTemps(), JavaString::indexOf(javaRaw(text), "=="));;
    

    std::string key = (JavaTemps(), JavaString::trim(JavaTemps().keep(JavaString::replace(JavaTemps().keep((eq < 0
                        ?
                                javaRaw(text)
                                :

                            JavaString::substring(javaRaw(text), int32_t(0), eq))), "$", ""))));;
    

    bool expected = (JavaTemps(), eq < 0 || JavaString::equalsIgnoreCase("true", JavaTemps().keep(JavaString::trim(JavaTemps().keep(JavaString::substring(javaRaw(text), eq +2))))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->flags)->getOrDefault(javaRaw(key), false) == expected);
}


    auto GDDialogueTree::active() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::isEmpty(javaRaw(this->enabled)) || javaHere(this->enabled)->get(JavaTemps().keep(javaHere(this->enabled)->size() -1)));
}


    auto GDDialogueTree::start(std::string title, int64_t frame) -> void{
this->kind= "";
    

                        if((JavaTemps(), !javaHere(this->branches)->containsKey(title)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), javaHere(this->visited)->add(title));
    
(JavaTemps(), javaHere(this->lines)->clear());
    
(JavaTemps(), javaHere(this->enabled)->clear());
    
(JavaTemps(), javaHere(this->choices)->clear());
    
(JavaTemps(), javaHere(this->destinations)->clear());
    
this->cursor= 0;
    
this->waitUntil= 0;
    
this->line= "";
    
this->visible= 0;
    

    std::string body = (JavaTemps(), javaHere(this->branches)->get(title));;
    



        
                        for (
    int32_t at = 0;(JavaTemps(), at < JavaString::length(body)); )
        {

    int32_t end = (JavaTemps(), JavaString::indexOf(body, '\n', at));;
    

    std::string line = (JavaTemps(), JavaString::trim(JavaTemps().keep(JavaString::substring(body, at, JavaTemps().keep(end < 0
                        ?
                                JavaString::length(body)
                                :

                            end)))));;
    

                        if((JavaTemps(), !JavaString::isEmpty(line)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->lines)->add(line));
    

                                    }
                                
(JavaTemps(), at= end < 0
                        ?
                                JavaString::length(body)
                                :

                            end +1);
    
}

(JavaTemps(), this->next(frame));
    
}


    auto GDDialogueTree::command(std::string token, int64_t frame) -> void{

    int32_t space = (JavaTemps(), JavaString::indexOf(token, ' '));;
    

    std::string name = (JavaTemps(), space < 0
                        ?
                                token
                                :

                            JavaString::substring(token, int32_t(0), space));;
    

    std::string arguments = (JavaTemps(), space < 0
                        ?
                                ""
                                :

                            JavaString::trim(JavaTemps().keep(JavaString::substring(token, space +1))));;
    

                        if((JavaTemps(), JavaObjects::equals("if", name)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->enabled)->add(JavaTemps().keep(this->active() && this->condition(arguments))));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("else", name) && !JavaString::isEmpty(javaRaw(this->enabled))))
                        
                                    {
                                    
    bool prior = (JavaTemps(), javaHere(this->enabled)->remove(JavaTemps().keep(javaHere(this->enabled)->size() -1)));;
    
(JavaTemps(), javaHere(this->enabled)->add(JavaTemps().keep(this->active() && !prior)));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("endif", name) && !JavaString::isEmpty(javaRaw(this->enabled))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->enabled)->remove(JavaTemps().keep(javaHere(this->enabled)->size() -1)));
    

                                    }
                                
                             else 
                        if((JavaTemps(), this->active()))
                        
                                    {
                                    
    int32_t separator = (JavaTemps(), JavaString::indexOf(arguments, " to "));;
    

                        if((JavaTemps(), JavaObjects::equals("set", name) && separator > 0))
                        
                                    {
                                    (JavaTemps(), javaHere(this->flags)->put(JavaTemps().keep(JavaString::trim(JavaTemps().keep(JavaString::replace(JavaTemps().keep(JavaString::substring(arguments, int32_t(0), separator)), "$", "")))), JavaTemps().keep(Boolean::valueOf(JavaTemps().keep(JavaString::trim(JavaTemps().keep(JavaString::substring(arguments, separator +4))))))));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("wait", name)))
                        
                                    {
                                    (JavaTemps(), this->waitUntil= javaFresh(System.currentTimeMillis() +Integer.parseInt(arguments)));
    

                                    }
                                
                        else {
                            
                        if(this->called != frame)
                        
                                    {
                                    (JavaTemps(), javaHere(this->commands)->clear());
    

                                    }
                                
(JavaTemps(), javaHere(this->commands)->put(name, arguments));
    
this->command_= name;
    
this->parameters= arguments;
    
this->called= frame;
    

                        }
                            

                                    }
                                
}


    auto GDDialogueTree::next(int64_t frame) -> void{
this->kind= "";
    
(JavaTemps(), javaHere(this->choices)->clear());
    
(JavaTemps(), javaHere(this->destinations)->clear());
    

        while((JavaTemps(), this->cursor < javaHere(this->lines)->size()))
        {

    std::string value = (JavaTemps(), javaHere(this->lines)->get(this->cursor++));;
    

        while((JavaTemps(), JavaString::startsWith(javaRaw(value), "<<") && JavaString::contains(javaRaw(value), ">>")))
        {

    int32_t end = (JavaTemps(), JavaString::indexOf(javaRaw(value), ">>"));;
    
(JavaTemps(), this->command(JavaTemps().keep(JavaString::trim(JavaTemps().keep(JavaString::substring(javaRaw(value), 2, end)))), frame));
    
(JavaTemps(), value= javaFresh(JavaString::trim(JavaTemps().keep(JavaString::substring(javaRaw(value), end +2)))));
    
}


                        if((JavaTemps(), !this->active() || JavaString::isEmpty(javaRaw(value))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t option = (JavaTemps(), JavaString::indexOf(javaRaw(value), "[["));;
    

                        if(option > 0)
                        
                                    {
                                    (JavaTemps(), javaHere(this->lines)->add(javaRaw(this->cursor), JavaTemps().keep(JavaString::substring(javaRaw(value), option))));
    
(JavaTemps(), value= javaFresh(JavaString::trim(JavaTemps().keep(JavaString::substring(javaRaw(value), int32_t(0), option)))));
    

                                    }
                                

                        if((JavaTemps(), JavaString::startsWith(javaRaw(value), "[[") && JavaString::contains(javaRaw(value), "]]")))
                        
                                    {
                                    
        while((JavaTemps(), JavaString::startsWith(javaRaw(value), "[[") && JavaString::contains(javaRaw(value), "]]")))
        {

    int32_t close = (JavaTemps(), JavaString::indexOf(javaRaw(value), "]]"));;
    

    std::string item = (JavaTemps(), JavaString::trim(JavaTemps().keep(JavaString::substring(javaRaw(value), 2, close))));;
    

    int32_t bar = (JavaTemps(), JavaString::indexOf(item, '|'));;
    
(JavaTemps(), javaHere(this->choices)->add(JavaTemps().keep(bar < 0
                        ?
                                item
                                :

                            JavaString::trim(JavaTemps().keep(JavaString::substring(item, int32_t(0), bar))))));
    
(JavaTemps(), javaHere(this->destinations)->add(JavaTemps().keep(JavaString::trim(JavaTemps().keep(JavaString::substring(item, bar +1))))));
    
(JavaTemps(), value= javaFresh(JavaString::trim(JavaTemps().keep(JavaString::substring(javaRaw(value), close +2)))));
    
}


                        if((JavaTemps(), this->cursor < javaHere(this->lines)->size() && JavaString::startsWith(JavaTemps().keep(javaHere(this->lines)->get(javaRaw(this->cursor))), "[[")))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
this->kind= "options";
    
this->selected= 0;
    
this->changed= frame;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->kind= "text";
    
(JavaTemps(), javaHere(this->offsets)->clear());
    
(JavaTemps(), javaHere(this->directives)->clear());
    
this->nextDirective= 0;
    

    JavaFin<StringBuilder*> content = (JavaTemps(), javaFresh(JavaNew<StringBuilder>().get()));;
    

    int32_t start = 0;;
    

        while((JavaTemps(), start < JavaString::length(javaRaw(value))))
        {

    int32_t open = (JavaTemps(), JavaString::indexOf(javaRaw(value), "<<", start));;
    

    int32_t close = (JavaTemps(), open < 0
                        ?
                                 -1
                                :

                            JavaString::indexOf(javaRaw(value), ">>", open +2));;
    

                        if(close < 0)
                        
                                    {
                                    (JavaTemps(), content->append(JavaTemps().keep(JavaString::substring(javaRaw(value), start))));
    
break;

                    

                                    }
                                
(JavaTemps(), content->append(JavaTemps().keep(JavaString::substring(javaRaw(value), start, open))));
    
(JavaTemps(), javaHere(this->offsets)->add(JavaTemps().keep(content->length())));
    
(JavaTemps(), javaHere(this->directives)->add(JavaTemps().keep(JavaString::trim(JavaTemps().keep(JavaString::substring(javaRaw(value), open +2, close))))));
    
start= close +2;
    
}

(JavaTemps(), this->line= javaFresh(JavaString::valueOf(javaRaw(content))));
    
this->visible= 0;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}

}


    auto GDDialogueTree::optionCount() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->choices)->size());;
}


    auto GDDialogueTree::option(int32_t index) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(index >= 0 && index < javaHere(this->choices)->size()
                        ?
                                javaHere(this->choices)->get(index)
                                :

                            "");;
}


    auto GDDialogueTree::expression(std::string function, std::string argument) -> std::string{



        switch ((JavaTemps(), JavaString::switchIndex(function, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"LineText", "ClippedLineText", "CommandParameter", "VerticalOptionsList"}; return labels; }))) {
            case 0 /* LineText */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->line;
}
case 1 /* ClippedLineText */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::substring(javaRaw(this->line), int32_t(0), javaRaw(this->visible)));;
}
case 2 /* CommandParameter */: {
                        if((JavaTemps(), JavaObjects::equals("-1", argument)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->command_;

                                    }
                                

    JavaArray<std::string> parts = (JavaTemps(), JavaString::split(javaRaw(this->parameters), " "));;
    

    int32_t index = (JavaTemps(), Integer.parseInt(argument));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(index >= 0 && index < parts.javaLength()
                        ?
                                javaRaw(parts[index])
                                :

                            "");;
}
case 3 /* VerticalOptionsList */: {
    JavaFin<StringBuilder*> text = (JavaTemps(), javaFresh(JavaNew<StringBuilder>().get()));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(this->choices)->size()); i++)
        {

                        if(i > 0)
                        
                                    {
                                    (JavaTemps(), javaHere(text)->append('\n'));
    

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(text)->append(i == this->selected
                        ?
                                argument
                                :

                            " ")))->append(JavaTemps().keep(javaHere(this->choices)->get(i))));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(javaRaw(text)));;
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "";
}

        }       
        
    
}


    auto GDDialogueTree::select(int32_t index, int64_t frame) -> void{

    int32_t count = (JavaTemps(), javaHere(this->choices)->size());;
    

                        if(count == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t next = (JavaTemps(), javaRemainder(JavaTemps().keep(((index % javaDivisor(count)) +count)), count));;
    

                        if(this->selected != next)
                        
                                    {
                                    this->selected= next;
    
this->changed= frame;
    

                                    }
                                
}


    auto GDDialogueTree::runDirectives(int64_t frame) -> void{

        while((JavaTemps(), this->nextDirective < javaHere(this->offsets)->size() && javaHere(this->offsets)->get(javaRaw(this->nextDirective)) <= this->visible))
        {
(JavaTemps(), this->command(JavaTemps().keep(javaHere(this->directives)->get(this->nextDirective++)), frame));
    
}

}


                //@Throws(Exception.constructor)
            
    auto GDDialogueTree::saveState() -> std::string{

    JavaFin<JSONObject*> data = (JavaTemps(), javaFresh(JavaNew<JSONObject>().get()));;
    

    JavaFin<JSONObject*> variables = (JavaTemps(), javaFresh(JavaNew<JSONObject>().get()));;
    

    JavaFin<JSONObject*> seen = (JavaTemps(), javaFresh(JavaNew<JSONObject>().get()));;
    

                        for (std::string name : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->flags)->keySet())); }))
                            {
(JavaTemps(), variables->put(name, JavaTemps().keep(javaHere(this->flags)->get(name))));
    
}


                        for (std::string name : javaRange([&] { return javaIterable(javaRaw(this->visited)); }))
                            {
(JavaTemps(), seen->put(name, true));
    
}

(JavaTemps(), javaHere(data)->put("variables", javaRaw(variables)));
    
(JavaTemps(), javaHere(data)->put("visited", javaRaw(seen)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(javaRaw(data)));;
}


                //@Throws(Exception.constructor)
            
    auto GDDialogueTree::loadState(std::string value) -> void{

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(value))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<JSONObject*> data = (JavaTemps(), javaFresh(JavaNew<JSONObject>(javaRaw(value)).get()));;
    

    JavaFin<JSONObject*> variables = (JavaTemps(), javaFresh(javaHere(data)->getJSONObject("variables")));;
    

    JavaFin<JSONObject*> seen = (JavaTemps(), javaFresh(javaHere(data)->getJSONObject("visited")));;
    
(JavaTemps(), javaHere(this->flags)->clear());
    
(JavaTemps(), javaHere(this->visited)->clear());
    

                        for (auto&& key_element : javaRange([&] { return javaIterable(JavaTemps().keep(variables->keysAsArray())); })) {
                            JavaFin<Object*> key = (JavaTemps(), javaFresh(JavaBoxes::toObject(std::move(key_element))));
                            {
(JavaTemps(), javaHere(this->flags)->put(JavaTemps().keep(JavaString::valueOf(javaRaw(key))), JavaTemps().keep(Boolean::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(variables->get(JavaTemps().keep(JavaString::valueOf(javaRaw(key)))))))))));
    
}

                        }
                    

                        for (auto&& key_element : javaRange([&] { return javaIterable(JavaTemps().keep(seen->keysAsArray())); })) {
                            JavaFin<Object*> key = (JavaTemps(), javaFresh(JavaBoxes::toObject(std::move(key_element))));
                            {

                        if((JavaTemps(), Boolean::parseBoolean(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(seen->get(JavaTemps().keep(JavaString::valueOf(javaRaw(key))))))))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->visited)->add(JavaTemps().keep(JavaString::valueOf(javaRaw(key)))));
    

                                    }
                                
}

                        }
                    
}


                //@Throws(Exception.constructor)
            
    auto GDDialogueTree::execute(GDInstruction* instruction, std::string type, int64_t frame) -> bool{



        switch ((JavaTemps(), JavaString::switchIndex(type, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"KeyPressed", "KeyReleased", "LoadDialogueFromJsonFile", "StartDialogueFromBranch", "IsDialogueRunning", "IsDialogueLineType", "IsCommandCalled", "GoToNextLine", "HasClippedTextScrollingCompleted", "CompleteClippedTextScrolling", "ScrollClippedText", "SelectPreviousOption", "SelectNextOption", "SelectOption", "ConfirmSelectOption", "HasSelectedOptionChanged", "WasBranchVisited", "SetBooleanVariable", "CompareDialogueStateBooleanVariable", "SaveState", "LoadState", "ClearState"}; return labels; }))) {
            case 0 /* KeyPressed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(instruction)->state))->held(JavaTemps().keep(javaHere(instruction)->p(1))));;
}
case 1 /* KeyReleased */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(instruction)->state))->justReleased(JavaTemps().keep(javaHere(instruction)->p(1))));;
}
case 2 /* LoadDialogueFromJsonFile */: {(JavaTemps(), this->load(JavaTemps().keep(javaHere(instruction)->p(1))));
    
break;

                    
}
case 3 /* StartDialogueFromBranch */: {(JavaTemps(), this->start(JavaTemps().keep(javaHere(instruction)->text(JavaTemps().keep(javaHere(instruction)->p(int32_t(0))))), frame));
    
break;

                    
}
case 4 /* IsDialogueRunning */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!JavaString::isEmpty(javaRaw(this->kind)));;
}
case 5 /* IsDialogueLineType */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaObjects::equals(javaRaw(this->kind), JavaTemps().keep(javaHere(instruction)->text(JavaTemps().keep(javaHere(instruction)->p(int32_t(0)))))));;
}
case 6 /* IsCommandCalled */: {
    std::string requested = (JavaTemps(), javaHere(instruction)->text(JavaTemps().keep(javaHere(instruction)->p(int32_t(0)))));;
    

                        if((JavaTemps(), this->called != frame || !javaHere(this->commands)->containsKey(requested)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
this->command_= requested;
    
(JavaTemps(), this->parameters= javaFresh(javaHere(this->commands)->get(requested)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}
case 7 /* GoToNextLine */: {(JavaTemps(), this->next(frame));
    
break;

                    
}
case 8 /* HasClippedTextScrollingCompleted */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->visible >= JavaString::length(javaRaw(this->line)));
}
case 9 /* CompleteClippedTextScrolling */: {(JavaTemps(), this->visible= javaFresh(JavaString::length(javaRaw(this->line))));
    
(JavaTemps(), this->runDirectives(frame));
    
break;

                    
}
case 10 /* ScrollClippedText */: {
                        if((JavaTemps(), this->visible < JavaString::length(javaRaw(this->line)) && System.currentTimeMillis() >= this->waitUntil))
                        
                                    {
                                    
    char first = (JavaTemps(), JavaString::charAt(javaRaw(this->line), this->visible++));;
    

                        if((JavaTemps(), first >= 0xd800 && first <= 0xdbff && this->visible < JavaString::length(javaRaw(this->line))))
                        
                                    {
                                    this->visible++;
    

                                    }
                                
(JavaTemps(), this->runDirectives(frame));
    

                                    }
                                
break;

                    
}
case 11 /* SelectPreviousOption */: {(JavaTemps(), this->select(this->selected -1, frame));
    
break;

                    
}
case 12 /* SelectNextOption */: {(JavaTemps(), this->select(this->selected +1, frame));
    
break;

                    
}
case 13 /* SelectOption */: {(JavaTemps(), this->select(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(instruction)->n(int32_t(0))))), frame));
    
break;

                    
}
case 14 /* ConfirmSelectOption */: {
                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->destinations))))
                        
                                    {
                                    (JavaTemps(), this->start(JavaTemps().keep(javaHere(this->destinations)->get(javaRaw(this->selected))), frame));
    

                                    }
                                
break;

                    
}
case 15 /* HasSelectedOptionChanged */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return frame == this->changed;
}
case 16 /* WasBranchVisited */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->visited)->contains(JavaTemps().keep(javaHere(instruction)->text(JavaTemps().keep(javaHere(instruction)->p(int32_t(0)))))));;
}
case 17 /* SetBooleanVariable */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(instruction)->text(JavaTemps().keep(javaHere(instruction)->p(int32_t(0)))))); return javaHere(this->flags)->put(std::move(javaOrdered1), JavaTemps().keep(Boolean::valueOf(JavaTemps().keep(javaHere(instruction)->p(1))))); }());
    
break;

                    
}
case 18 /* CompareDialogueStateBooleanVariable */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(this->flags)->getOrDefault(JavaTemps().keep(javaHere(instruction)->text(JavaTemps().keep(javaHere(instruction)->p(int32_t(0))))), false))); return javaOrdered1 == Boolean::parseBoolean(JavaTemps().keep(javaHere(instruction)->p(1))); }());
}
case 19 /* SaveState */: {(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(instruction)->owner(JavaTemps().keep(javaHere(instruction)->p(int32_t(0)))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(instruction)->p(int32_t(0)))); return javaHere(JavaTemps().keep(javaHere(instruction)->variables))->set(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->saveState())); }());
    
break;

                    
}
case 20 /* LoadState */: {
    std::string path = (JavaTemps(), javaHere(instruction)->p(int32_t(0)));;
    

    JavaFin<Object*> owner = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(instruction)->owner(path)))));;
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(instruction)->variables))->has(javaRaw(owner), path)))
                        
                                    {
                                    (JavaTemps(), this->loadState(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(instruction)->variables))->get(javaRaw(owner), path))))));
    

                                    }
                                
break;

                    
}
case 21 /* ClearState */: {(JavaTemps(), javaHere(this->flags)->clear());
    
(JavaTemps(), javaHere(this->visited)->clear());
    
break;

                    
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

        }       
        
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDDialogueTree::javaFields() -> void{
(JavaTemps(), this->branches= javaFresh(JavaNew<HashMap<std::string, std::string>>().get()));
    
(JavaTemps(), this->visited= javaFresh(JavaNew<HashSet<std::string>>().get()));
    
(JavaTemps(), this->flags= javaFresh(JavaNew<HashMap<std::string, bool>>().get()));
    
(JavaTemps(), this->lines= javaFresh(JavaNew<ArrayList<std::string>>().get()));
    
(JavaTemps(), this->choices= javaFresh(JavaNew<ArrayList<std::string>>().get()));
    
(JavaTemps(), this->destinations= javaFresh(JavaNew<ArrayList<std::string>>().get()));
    
(JavaTemps(), this->enabled= javaFresh(JavaNew<ArrayList<bool>>().get()));
    
(JavaTemps(), this->offsets= javaFresh(JavaNew<ArrayList<int32_t>>().get()));
    
(JavaTemps(), this->directives= javaFresh(JavaNew<ArrayList<std::string>>().get()));
    
(JavaTemps(), this->commands= javaFresh(JavaNew<HashMap<std::string, std::string>>().get()));
    
this->kind= "";
    
this->line= "";
    
this->command_= "";
    
this->parameters= "";
    
this->changed=  -1;
    
this->called=  -1;
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUETREE_CPP
