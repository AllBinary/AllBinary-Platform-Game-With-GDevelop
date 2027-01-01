
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDSETTINGSDIALOG_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDSETTINGSDIALOG_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDSettingsDialog.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/JavaStringRegex.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IndexOutOfBoundsException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Long.h"
        
            #include "java/lang/Double.h"
        
#include <java/util/ArrayList.h>

      
#include <java/util/HashMap.h>

      
#include <javax/microedition/lcdui/Font.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>

      
#include <org/json/me/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Item.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
//#include "org/allbinary/game/canvas/Row.h"
// Original dialog bounds and labels, shared settings by storage name. 

GDSettingsDialog::GDSettingsDialog(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDSettingsDialog::EMPTY_owner() -> JavaVar<GDSettingsDialog*>& { static JavaOnce<JavaVar<GDSettingsDialog*>> value; return value.get([](JavaVar<GDSettingsDialog*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDSettingsDialog>(javaOrdered(false),javaOrdered( false),javaOrdered( false),javaOrdered( false),javaOrdered( ""),javaOrdered( ""),javaOrdered( ""), JavaTemps().keep((JavaArray<int32_t>(0))), JavaTemps().keep((JavaArray<std::string>(0)))).get())); }); }
/*final*/JavaFin<GDSettingsDialog*> GDSettingsDialog::EMPTY = std::move(GDSettingsDialog::EMPTY_owner());

GDSettingsDialog::Values::Values() : Values(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDSettingsDialog::Values::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDSettingsDialog::Values::Values(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDSettingsDialog::Values::bind(AbeClientInformationInterface* client) -> void{
this->client= client;
    
}


    auto GDSettingsDialog::Values::clear() -> void{
(JavaTemps(), javaHere(this->settings)->clear());
    
this->active= "";
    
}


                //@Throws(Exception.constructor)
            
    auto GDSettingsDialog::Values::register_(GDInstructionState* state, GDSettingsDialog* dialog, Item* item) -> Item*{
(JavaTemps(), this->active= javaFresh(javaHere(dialog)->storage));
    

    std::string key = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(javaRaw(this->active)) +JavaString::valueOf("/"))) +JavaString::valueOf(JavaTemps().keep(javaHere(item)->id)));;
    

                        if((JavaTemps(), javaHere(this->settings)->containsKey(key)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->settings)->get(key));;

                                    }
                                

                        if((JavaTemps(), javaHere(dialog)->save && !JavaString::isEmpty(javaRaw(this->active))))
                        
                                    {
                                    
    JavaFin<JSONObject*> record = (JavaTemps(), javaFresh(javaHere(state)->load(javaRaw(this->active), javaRaw(this->client), true)));;
    

                        if((JavaTemps(), record->has(JavaTemps().keep(javaHere(item)->id))))
                        
                                    {
                                    
    JavaFin<Object*> entry = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(record->get(JavaTemps().keep(javaHere(item)->id))))));;
    

    JavaFin<Object*> number = 
                                        (JavaTemps(), javaFresh((dynamic_cast<const JSONObject*>(javaRaw(entry)) != nullptr)
                                    
                        ?
                                JavaBoxes::toObject(JavaTemps().keep(javaHere(JavaTemps().keep((javaCast<JSONObject*>(javaRaw(entry)))))->get("value")))
                                :

                            JavaBoxes::toObject(javaRaw(entry))));;
    
(JavaTemps(), javaHere(item)->assign(JavaTemps().keep(Double.parseDouble(JavaTemps().keep(JavaString::valueOf(javaRaw(number)))))));
    

                                    }
                                

                                    }
                                
(JavaTemps(), javaHere(this->settings)->put(key, javaRaw(item)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return item;
}


                //@Throws(Exception.constructor)
            
    auto GDSettingsDialog::Values::write(GDInstructionState* state, GDSettingsDialog* dialog, Item* item) -> void{
(JavaTemps(), this->active= javaFresh(javaHere(dialog)->storage));
    

                        if((JavaTemps(), javaHere(dialog)->save && !JavaString::isEmpty(javaRaw(this->active))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->active)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(state)->load(javaRaw(this->active), javaRaw(this->client), false))); return javaHere(state)->storeValue(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaHere(item)->id), JavaTemps().keep(javaHere(item)->value), javaRaw(this->client)); }());
    

                                    }
                                
}


    auto GDSettingsDialog::Values::number(std::string id) -> double{

    std::string key = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(javaRaw(this->active)) +JavaString::valueOf("/"))) +JavaString::valueOf(id));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->settings)->containsKey(key)
                        ?
                                javaRaw(javaHere(JavaTemps().keep(javaHere(this->settings)->get(key)))->value)
                                :

                            0);;
}


    auto GDSettingsDialog::Values::label(std::string id) -> std::string{

    std::string key = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(javaRaw(this->active)) +JavaString::valueOf("/"))) +JavaString::valueOf(id));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->settings)->containsKey(key)
                        ?
                                javaHere(JavaTemps().keep(javaHere(this->settings)->get(key)))->label()
                                :

                            "");;
}


    auto GDSettingsDialog::Values::javaFields() -> void{
(JavaTemps(), this->settings= javaFresh(JavaNew<HashMap<std::string, Item*>>().get()));
    
this->active= "";
    
}


GDSettingsDialog::Item::Item(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDSettingsDialog::Item::Item(int32_t kind, std::string id, double low, double high, double step, double initial, JavaArray<std::string> choices, std::string suffix) : Item(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(kind, id, low, high, step, initial, choices, suffix));
        }
        
auto GDSettingsDialog::Item::javaConstruct(int32_t kind, std::string id, double low, double high, double step, double initial, JavaArray<std::string> choices, std::string suffix) -> void
            {
this->kind= kind;
    
this->id= id;
    
this->low= low;
    
(JavaTemps(), this->high= javaFresh(Math::max(low, high)));
    
this->step= step > 0
                        ?
                                step
                                :

                            1;
    
this->initial= initial;
    
this->choices= choices;
    
this->suffix= suffix;
    
(JavaTemps(), this->assign(initial));
    
}


    auto GDSettingsDialog::Item::assign(double requested) -> void{

    double snapped = (JavaTemps(), this->low +Math::round(JavaTemps().keep((requested -this->low) /javaDivisor(javaRaw(this->step)))) *this->step);;
    
(JavaTemps(), this->value= javaFresh(Math::max(javaRaw(this->low), JavaTemps().keep(Math::min(javaRaw(this->high), JavaTemps().keep(Math::round(snapped *1000000.0) /1000000.0))))));
    
}


    auto GDSettingsDialog::Item::label() -> std::string{

                        if(this->kind == GDSettingsDialog::TOGGLE)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->value >= 0.5
                        ?
                                "On"
                                :

                            "Off";;

                                    }
                                

                        if((JavaTemps(), this->kind == GDSettingsDialog::CHOICE && this->choices.javaLength() > 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::trim(JavaTemps().keep(this->choices[javaNumberCast<int32_t>(javaRaw(this->value))])));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((this->value == javaNumberCast<int64_t>(javaRaw(this->value))
                        ?
                                JavaString::numberText(javaNumberCast<int64_t>(javaRaw(this->value)))
                                :

                            JavaString::numberText(javaRaw(this->value))) +this->suffix);
}


GDSettingsDialog::Row::Row(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDSettingsDialog::Row::Row(Item* item, std::string caption, std::string category) : Row(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(javaRaw(item), caption, category));
        }
        
auto GDSettingsDialog::Row::javaConstruct(Item* item, std::string caption, std::string category) -> void
            {
        (JavaTemps(), this->javaFields());
this->item= item;
    
this->caption= caption;
    
this->category= category;
    
}


    auto GDSettingsDialog::Row::javaFields() -> void{
this->description= "";
    
}


GDSettingsDialog::GDSettingsDialog(bool pause, bool freeze, bool save, bool closeOnEscape, std::string title, std::string storage, std::string resetLabel, JavaArray<int32_t> bounds, JavaArray<std::string> buttons) : GDSettingsDialog(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(pause, freeze, save, closeOnEscape, title, storage, resetLabel, bounds, buttons));
        }
        
auto GDSettingsDialog::javaConstruct(bool pause, bool freeze, bool save, bool closeOnEscape, std::string title, std::string storage, std::string resetLabel, JavaArray<int32_t> bounds, JavaArray<std::string> buttons) -> void
            {
        (JavaTemps(), this->javaFields());
this->pause= pause;
    
this->freeze= freeze;
    
this->save= save;
    
this->closeOnEscape= closeOnEscape;
    
this->title= title;
    
this->storage= storage;
    
this->resetLabel= resetLabel;
    
this->bounds= bounds;
    
this->buttons= buttons;
    
}


                //@Throws(Exception.constructor)
            
    auto GDSettingsDialog::add(GDInstructionState* state, Item* item, std::string caption, std::string category) -> void{

                        for (JavaFin<Row*> row : javaRange([&] { return javaIterable(javaRaw(this->rows)); }))
                            {

                        if((JavaTemps(), JavaObjects::equals(JavaTemps().keep(javaHere(JavaTemps().keep(row->item))->id), JavaTemps().keep(javaHere(item)->id))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
}


    JavaFin<Item*> shared = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(state)->dialogs))->register_(state, this, javaRaw(item))));;
    
(JavaTemps(), javaHere(this->rows)->add(JavaTemps().keep(JavaNew<Row>(javaRaw(shared), caption, category).get())));
    

                        if((JavaTemps(), !javaHere(this->categories)->contains(category)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->categories)->add(category));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDSettingsDialog::slider(GDInstructionState* state, std::string id, std::string label, double low, double high, double initial, double step, std::string suffix, std::string group) -> void{
(JavaTemps(), this->add(state, JavaTemps().keep(JavaNew<Item>(javaOrdered(javaRaw(GDSettingsDialog::SLIDER)),javaOrdered( id),javaOrdered( low),javaOrdered( high),javaOrdered( step),javaOrdered( initial), JavaTemps().keep((JavaArray<std::string>(0))), suffix).get()), label, group));
    
}


                //@Throws(Exception.constructor)
            
    auto GDSettingsDialog::toggle(GDInstructionState* state, std::string id, std::string label, bool on, std::string group) -> void{
(JavaTemps(), this->add(state, JavaTemps().keep(JavaNew<Item>(javaOrdered(javaRaw(GDSettingsDialog::TOGGLE)),javaOrdered( id),javaOrdered( int32_t(0)),javaOrdered( 1),javaOrdered( 1),javaOrdered( on
                        ?
                                1
                                :

                            0), JavaTemps().keep((JavaArray<std::string>(0))), "").get()), label, group));
    
}


                //@Throws(Exception.constructor)
            
    auto GDSettingsDialog::choice(GDInstructionState* state, std::string id, std::string label, std::string values, int32_t initial, std::string group) -> void{

    JavaArray<std::string> options = (JavaTemps(), JavaString::split(values, ","));;
    
(JavaTemps(), this->add(state, JavaTemps().keep(JavaNew<Item>(javaOrdered(javaRaw(GDSettingsDialog::CHOICE)),javaOrdered( id),javaOrdered( int32_t(0)), JavaTemps().keep(options.javaLength() -1), 1, initial, options, "").get()), label, group));
    
}


    auto GDSettingsDialog::describe(std::string id, std::string text) -> void{

                        for (JavaFin<Row*> row : javaRange([&] { return javaIterable(javaRaw(this->rows)); }))
                            {

                        if((JavaTemps(), JavaObjects::equals(JavaTemps().keep(javaHere(JavaTemps().keep(row->item))->id), id)))
                        
                                    {
                                    (JavaTemps(), row->description= text);
    

                                    }
                                
}

}


    auto GDSettingsDialog::reset(GDGameLayer* layer) -> void{
(JavaTemps(), javaHere(this->rows)->clear());
    
(JavaTemps(), javaHere(this->categories)->clear());
    
this->lastInput=  -1;
    
this->closed=  -1;
    
this->moved_=  -1;
    
this->changed_=  -1;
    
this->clicked_= "";
    
(JavaTemps(), javaHere(layer)->setVisible(false));
    
}


    auto GDSettingsDialog::open(GDInstructionState* state, GDGameLayer* layer) -> void{

                        if((JavaTemps(), !javaHere(layer)->isVisible() && this->freeze))
                        
                                    {
                                    (JavaTemps(), this->previousScale= javaFresh(javaHere(state)->timeScale));
    
(JavaTemps(), javaHere(state)->timeScale= 0);
    

                                    }
                                

                        if(!this->pause)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->dialogs))->active= this->storage);
    

                                    }
                                
this->page_= 0;
    
this->selection= 0;
    
this->first= 0;
    
(JavaTemps(), this->lastInput= javaFresh(javaHere(state)->frameIndex()));
    
this->closed=  -1;
    
this->clicked_= "";
    
(JavaTemps(), javaHere(layer)->setVisible(true));
    
}


    auto GDSettingsDialog::close(GDInstructionState* state, GDGameLayer* layer) -> void{

                        if(this->freeze)
                        
                                    {
                                    (JavaTemps(), javaHere(state)->timeScale= this->previousScale);
    

                                    }
                                
(JavaTemps(), this->closed= javaFresh(javaHere(state)->frameIndex()));
    
(JavaTemps(), javaHere(layer)->setVisible(false));
    
}


    auto GDSettingsDialog::page() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->page_;
}


    auto GDSettingsDialog::rowCount() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->rows)->size());;
}


    auto GDSettingsDialog::wasClosed(int64_t frame) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->closed == frame;
}


    auto GDSettingsDialog::moved(int64_t frame) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->moved_ == frame;
}


    auto GDSettingsDialog::changed(int64_t frame) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->changed_ == frame;
}


    auto GDSettingsDialog::clicked(std::string name) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!JavaString::isEmpty(name) && JavaString::equalsIgnoreCase(javaRaw(this->clicked_), name));
}


    auto GDSettingsDialog::count() -> int32_t{

                        if(this->pause)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->buttons.javaLength());

                                    }
                                

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->categories))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    int32_t count = 0;;
    

    std::string category = (JavaTemps(), javaHere(this->categories)->get(javaRaw(this->page_)));;
    

                        for (JavaFin<Row*> row : javaRange([&] { return javaIterable(javaRaw(this->rows)); }))
                            {

                        if((JavaTemps(), JavaObjects::equals(JavaTemps().keep(row->category), category)))
                        
                                    {
                                    count++;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return count;
}


    auto GDSettingsDialog::row(int32_t index) -> Row*{

    std::string category = (JavaTemps(), javaHere(this->categories)->get(javaRaw(this->page_)));;
    

    int32_t current = 0;;
    

                        for (JavaFin<Row*> row : javaRange([&] { return javaIterable(javaRaw(this->rows)); }))
                            {

                        if((JavaTemps(), JavaObjects::equals(JavaTemps().keep(row->category), category) && current++ == index))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(row);

                                    }
                                
}

throw (JavaTemps(), IndexOutOfBoundsException(JavaTemps().keep(JavaString::valueOf("Settings row ") +JavaString::valueOf(index))));
}


    auto GDSettingsDialog::capacity() -> int32_t{

                        if(this->pause)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->buttons.javaLength());

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::max(1, JavaTemps().keep((this->bounds[22] +this->bounds[2]) /javaDivisor(JavaTemps().keep((this->bounds[6] +this->bounds[2]))))));;
}


    auto GDSettingsDialog::top(int32_t index) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->bounds[4] +(index -this->first) *(this->bounds[6] +this->bounds[2]));
}


    auto GDSettingsDialog::contains(JavaArray<int32_t> bounds, int32_t offset, int32_t x, int32_t y) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(x >= bounds[offset] && y >= bounds[offset +1] && x < bounds[offset] +bounds[offset +2] && y < bounds[offset +1] +bounds[offset +3]);
}


                //@Throws(Exception.constructor)
            
    auto GDSettingsDialog::adjust(GDInstructionState* state, Item* item, double desired) -> void{

    double previous = (JavaTemps(), javaHere(item)->value);;
    
(JavaTemps(), javaHere(item)->assign(desired));
    

                        if((JavaTemps(), previous != javaHere(item)->value))
                        
                                    {
                                    (JavaTemps(), this->changed_= javaFresh(javaHere(state)->frameIndex()));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->dialogs))->write(state, this, javaRaw(item)));
    

                                    }
                                
}


    auto GDSettingsDialog::select(GDInstructionState* state, int32_t index) -> void{

                        if(this->selection != index)
                        
                                    {
                                    (JavaTemps(), this->moved_= javaFresh(javaHere(state)->frameIndex()));
    

                                    }
                                
this->selection= index;
    
(JavaTemps(), this->first= javaFresh(Math::max(int32_t(0), JavaTemps().keep(Math::min(javaRaw(this->first), index)))));
    

                        if((JavaTemps(), index >= [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->first)); return javaOrdered1 +this->capacity(); }()))
                        
                                    {
                                    (JavaTemps(), this->first= javaFresh(index -this->capacity() +1));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDSettingsDialog::input(GDInstructionState* state, GDGameLayer* layer) -> void{

    int64_t frame = (JavaTemps(), javaHere(state)->frameIndex());;
    

                        if(this->lastInput == frame)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->lastInput= frame;
    
this->clicked_= "";
    

                        if((JavaTemps(), !javaHere(layer)->isVisible()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t px = (JavaTemps(), javaHere(state)->dialogCoordinate(layer, true));;
    

    int32_t py = (JavaTemps(), javaHere(state)->dialogCoordinate(layer, false));;
    

                        if((JavaTemps(), (this->closeOnEscape && javaHere(state)->justPressed("Escape")) || (!this->pause && GDSettingsDialog::contains(javaRaw(this->bounds), 11, px, py))))
                        
                                    {
                                    (JavaTemps(), this->close(state, layer));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(!this->pause)
                        
                                    {
                                    
                        if((JavaTemps(), GDSettingsDialog::contains(javaRaw(this->bounds), 15, px, py)))
                        
                                    {
                                    
                        for (JavaFin<Row*> row : javaRange([&] { return javaIterable(javaRaw(this->rows)); }))
                            {
(JavaTemps(), this->adjust(state, JavaTemps().keep(row->item), JavaTemps().keep(javaHere(JavaTemps().keep(row->item))->initial)));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), javaHere(this->categories)->size() > 1 && py >= this->bounds[8] && py < this->bounds[8] +this->bounds[10] && px >= this->bounds[7]))
                        
                                    {
                                    
    int32_t requested = (JavaTemps(), (px -this->bounds[7]) /javaDivisor(JavaTemps().keep((this->bounds[9] +this->bounds[2]))));;
    

                        if((JavaTemps(), requested < javaHere(this->categories)->size() && requested != this->page_))
                        
                                    {
                                    this->page_= requested;
    
this->first= 0;
    
this->selection= 0;
    
this->moved_= frame;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                                    }
                                

    int32_t count = (JavaTemps(), this->count());;
    

                        if(count == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), javaHere(state)->justPressed("Up") || javaHere(state)->justPressed("w")))
                        
                                    {
                                    (JavaTemps(), this->select(state, JavaTemps().keep(javaRemainder((this->selection +count -1), count))));
    

                                    }
                                

                        if((JavaTemps(), javaHere(state)->justPressed("Down") || javaHere(state)->justPressed("s")))
                        
                                    {
                                    (JavaTemps(), this->select(state, JavaTemps().keep(javaRemainder((this->selection +1), count))));
    

                                    }
                                

    int32_t left = (JavaTemps(), this->bounds[3]);;
    

    int32_t width = (JavaTemps(), this->bounds[5]);;
    

    bool hit = false;;
    

                        if(px >= left && px < left +width)
                        
                                    {
                                    


        
                        for (
    int32_t i = this->first;(JavaTemps(), i < Math::min(count, JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->first)); return javaOrdered1 +this->capacity(); }()))); i++)
        {

                        if((JavaTemps(), py >= this->top(i) && py < [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->top(i))); return javaOrdered1 +this->bounds[6]; }()))
                        
                                    {
                                    (JavaTemps(), this->select(state, i));
    
hit= true;
    
break;

                    

                                    }
                                
}


                                    }
                                

    bool confirm = (JavaTemps(), javaHere(state)->justPressed("Return") || javaHere(state)->justPressed("Space"));;
    

                        if(this->pause)
                        
                                    {
                                    
                        if(hit || confirm)
                        
                                    {
                                    (JavaTemps(), this->clicked_= javaFresh(this->buttons[this->selection]));
    
(JavaTemps(), this->close(state, layer));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    bool previous = (JavaTemps(), javaHere(state)->justPressed("Left") || javaHere(state)->justPressed("a"));;
    

    bool next = (JavaTemps(), javaHere(state)->justPressed("Right") || javaHere(state)->justPressed("d"));;
    

                        if(!hit && !previous && !next && !confirm)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Item*> item = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->row(javaRaw(this->selection))))->item));;
    

                        if((JavaTemps(), javaHere(item)->kind == GDSettingsDialog::TOGGLE))
                        
                                    {
                                    (JavaTemps(), this->adjust(state, javaRaw(item), JavaTemps().keep(javaHere(item)->value >= 0.5
                        ?
                                0
                                :

                            1)));
    

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(item)->kind == GDSettingsDialog::CHOICE))
                        
                                    {
                                    
    int32_t step = previous || hit && px < left +width *3 /5
                        ?
                                 -1
                                :

                            1;;
    

    int32_t size = (JavaTemps(), javaHere(item)->choices.javaLength());;
    

                        if(size > 0)
                        
                                    {
                                    (JavaTemps(), this->adjust(state, javaRaw(item), JavaTemps().keep(javaRemainder(JavaTemps().keep((javaNumberCast<int32_t>(JavaTemps().keep(javaHere(item)->value)) +size +step)), size))));
    

                                    }
                                

                                    }
                                
                             else 
                        if(hit)
                        
                                    {
                                    
    int32_t sliderLeft = left +width /2;;
    

    double fraction = (JavaTemps(), (px -sliderLeft) /javaDivisor(JavaTemps().keep(static_cast<double>(JavaTemps().keep(Math::max(1, width /2 -100))))));;
    
(JavaTemps(), this->adjust(state, javaRaw(item), JavaTemps().keep(javaHere(item)->low +(javaHere(item)->high -javaHere(item)->low) *Math::max(int32_t(0), JavaTemps().keep(Math::min(1, fraction))))));
    

                                    }
                                
                             else 
                        if(!confirm)
                        
                                    {
                                    (JavaTemps(), this->adjust(state, javaRaw(item), JavaTemps().keep(javaHere(item)->value +(previous
                        ?
                                 -javaHere(item)->step
                                :

                            javaRaw(javaHere(item)->step)))));
    

                                    }
                                
}


    auto GDSettingsDialog::box(Graphics* g, int32_t left, int32_t top, int32_t w, int32_t h, int32_t color) -> void{

                        if(w <= 0 || h <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), javaHere(g)->setColor((-16777216 /*0xff000000*/) | color));
    

                        if(w < 12 || h < 12)
                        
                                    {
                                    (JavaTemps(), javaHere(g)->fillRect(left, top, w, h));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), javaHere(g)->fillRect(left, top +4, w, h -8));
    
(JavaTemps(), javaHere(g)->fillRect(left +1, top +2, w -2, 2));
    
(JavaTemps(), javaHere(g)->fillRect(left +1, top +h -4, w -2, 2));
    
(JavaTemps(), javaHere(g)->fillRect(left +2, top +1, w -4, 1));
    
(JavaTemps(), javaHere(g)->fillRect(left +2, top +h -2, w -4, 1));
    
(JavaTemps(), javaHere(g)->fillRect(left +4, top, w -8, 1));
    
(JavaTemps(), javaHere(g)->fillRect(left +4, top +h -1, w -8, 1));
    
}


    auto GDSettingsDialog::text(Graphics* g, std::string label, int32_t left, int32_t middle, int32_t color) -> void{
(JavaTemps(), javaHere(g)->setColor((-16777216 /*0xff000000*/) | color));
    
(JavaTemps(), javaHere(g)->drawString(label, left, JavaTemps().keep(middle -javaHere(JavaTemps().keep(javaHere(g)->getFont()))->getHeight() /2), Graphics::TOP | Graphics::LEFT));
    
}


    auto GDSettingsDialog::center(Graphics* g, std::string label, int32_t x, int32_t middle) -> void{
(JavaTemps(), GDSettingsDialog::text(g, label, JavaTemps().keep(x -javaHere(JavaTemps().keep(javaHere(g)->getFont()))->stringWidth(label) /2), middle, 0xffffff));
    
}


    auto GDSettingsDialog::paint(Graphics* graphics, int32_t x, int32_t y) -> void{

    JavaFin<Font*> original = (JavaTemps(), javaFresh(javaHere(graphics)->getFont()));;
    

    int32_t color = (JavaTemps(), javaHere(graphics)->getColor());;
    

    int32_t width = (JavaTemps(), this->bounds[0]);;
    

    int32_t height = (JavaTemps(), this->bounds[1]);;
    

    int32_t accent = this->pause
                        ?
                                0x9959ba
                                :

                            0x316eaf;;
    

        {
        
        auto finallyFunction_N81162 = [&]() {
            (JavaTemps(), javaHere(graphics)->setFont(javaRaw(original)));
    
(JavaTemps(), javaHere(graphics)->setColor(color));
    

        };
        
        struct FinallyGuard_N81162 { decltype(finallyFunction_N81162)& function; bool active; ~FinallyGuard_N81162() noexcept(false) { if (active) function(); } } finallyGuard_N81162{finallyFunction_N81162, true};
        try {
        
        {
            (JavaTemps(), GDSettingsDialog::box(graphics, x +16, y +16, width -32, height -32, 0x172640));
    
(JavaTemps(), javaHere(graphics)->setFont(JavaTemps().keep(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_BOLD), 30))));
    
(JavaTemps(), GDSettingsDialog::center(graphics, javaRaw(this->title), x +width /2, y +58));
    
(JavaTemps(), javaHere(graphics)->setFont(JavaTemps().keep(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_BOLD), 22))));
    

                        if(!this->pause)
                        
                                    {
                                    (JavaTemps(), GDSettingsDialog::box(graphics, JavaTemps().keep(x +this->bounds[11]), JavaTemps().keep(y +this->bounds[12]), JavaTemps().keep(this->bounds[13]), JavaTemps().keep(this->bounds[14]), 0x953a64));
    
(JavaTemps(), GDSettingsDialog::center(graphics, "X", JavaTemps().keep(x +this->bounds[11] +this->bounds[13] /2), JavaTemps().keep(y +this->bounds[12] +this->bounds[14] /2)));
    

                        if((JavaTemps(), javaHere(this->categories)->size() > 1))
                        
                                    {
                                    


        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(this->categories)->size()); i++)
        {

    int32_t left = (JavaTemps(), x +this->bounds[7] +i *(this->bounds[9] +this->bounds[2]));;
    
(JavaTemps(), GDSettingsDialog::box(graphics, left, JavaTemps().keep(y +this->bounds[8]), JavaTemps().keep(this->bounds[9]), JavaTemps().keep(this->bounds[10]), i == this->page_
                        ?
                                accent
                                :

                            0x324763));
    
(JavaTemps(), GDSettingsDialog::center(graphics, JavaTemps().keep(javaHere(this->categories)->get(i)), JavaTemps().keep(left +this->bounds[9] /2), JavaTemps().keep(y +this->bounds[8] +this->bounds[10] /2)));
    
}


                                    }
                                
(JavaTemps(), GDSettingsDialog::box(graphics, JavaTemps().keep(x +this->bounds[15]), JavaTemps().keep(y +this->bounds[16]), JavaTemps().keep(this->bounds[17]), JavaTemps().keep(this->bounds[18]), 0x804666));
    
(JavaTemps(), GDSettingsDialog::center(graphics, javaRaw(this->resetLabel), JavaTemps().keep(x +this->bounds[15] +this->bounds[17] /2), JavaTemps().keep(y +this->bounds[16] +this->bounds[18] /2)));
    

                        if((JavaTemps(), this->count() > 0 && !JavaString::isEmpty(JavaTemps().keep(javaHere(JavaTemps().keep(this->row(javaRaw(this->selection))))->description)) && width > 700))
                        
                                    {
                                    (JavaTemps(), javaHere(graphics)->setFont(JavaTemps().keep(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_PLAIN), 18))));
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(this->row(javaRaw(this->selection))))->description)); return GDSettingsDialog::text(graphics, std::move(javaOrdered1), JavaTemps().keep(x +this->bounds[15] +this->bounds[17] +14), JavaTemps().keep(y +this->bounds[16] +this->bounds[18] /2), 0xbbcde4); }());
    
(JavaTemps(), javaHere(graphics)->setFont(JavaTemps().keep(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_BOLD), 22))));
    

                                    }
                                

                                    }
                                

    int32_t left = (JavaTemps(), x +this->bounds[3]);;
    

    int32_t w = (JavaTemps(), this->bounds[5]);;
    

    int32_t h = (JavaTemps(), this->bounds[6]);;
    



        
                        for (
    int32_t i = this->first;(JavaTemps(), i < [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->count())); return Math::min(std::move(javaOrdered1), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(javaRaw(this->first)); return javaOrdered1_1 +this->capacity(); }())); }()); i++)
        {

    int32_t top = (JavaTemps(), y +this->top(i));;
    

    int32_t middle = top +h /2;;
    
(JavaTemps(), GDSettingsDialog::box(graphics, left, top, w, h, i == this->selection
                        ?
                                accent
                                :

                            0x2a415e));
    

                        if(this->pause)
                        
                                    {
                                    (JavaTemps(), GDSettingsDialog::center(graphics, JavaTemps().keep(this->buttons[i]), left +w /2, middle));
    

                                    }
                                
                        else {
                            
    JavaFin<Row*> row = (JavaTemps(), javaFresh(this->row(i)));;
    

    JavaFin<Item*> item = (JavaTemps(), javaFresh(row->item));;
    
(JavaTemps(), GDSettingsDialog::text(graphics, JavaTemps().keep(row->caption), left +16, middle, 0xffffff));
    

                        if((JavaTemps(), javaHere(item)->kind == GDSettingsDialog::SLIDER))
                        
                                    {
                                    
    int32_t track = left +w /2;;
    

    int32_t range = w /2 -100;;
    

    int32_t fill = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(range *(javaHere(item)->value -javaHere(item)->low) /javaDivisor(JavaTemps().keep(Math::max(0.000001, JavaTemps().keep(javaHere(item)->high -javaHere(item)->low)))))))));;
    
(JavaTemps(), GDSettingsDialog::box(graphics, track, middle -4, range, 8, 0x101c2b));
    

                        if(fill > 0)
                        
                                    {
                                    (JavaTemps(), GDSettingsDialog::box(graphics, track, middle -4, fill, 8, 0x88d9ed));
    

                                    }
                                
(JavaTemps(), javaHere(graphics)->setColor((-1 /*0xffffffff*/)));
    
(JavaTemps(), javaHere(graphics)->fillArc(track +fill -8, middle -8, 16, 16, int32_t(0), 360));
    
(JavaTemps(), GDSettingsDialog::center(graphics, JavaTemps().keep(javaHere(item)->label()), left +w -51, middle));
    

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(item)->kind == GDSettingsDialog::TOGGLE))
                        
                                    {
                                    (JavaTemps(), GDSettingsDialog::box(graphics, left +w -108, top +14, 90, h -28, JavaTemps().keep(javaHere(item)->value >= 0.5
                        ?
                                0x267958
                                :

                            0x536079)));
    
(JavaTemps(), GDSettingsDialog::center(graphics, JavaTemps().keep(javaHere(item)->label()), left +w -63, middle));
    

                                    }
                                
                        else {
                            (JavaTemps(), GDSettingsDialog::center(graphics, JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("<  ") +JavaString::valueOf(JavaTemps().keep(javaHere(item)->label())))) +JavaString::valueOf("  >")), left +3 *w /4, middle));
    

                        }
                            

                        }
                            
}


        }

        } catch (...) {
            finallyGuard_N81162.active = false;
            (JavaTemps(), finallyFunction_N81162());
            throw;
        }
        }

}


    auto GDSettingsDialog::javaFields() -> void{
(JavaTemps(), this->rows= javaFresh(JavaNew<ArrayList<Row*>>().get()));
    
(JavaTemps(), this->categories= javaFresh(JavaNew<ArrayList<std::string>>().get()));
    
this->previousScale= 1;
    
this->lastInput=  -1;
    
this->changed_=  -1;
    
this->moved_=  -1;
    
this->closed=  -1;
    
this->clicked_= "";
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDSETTINGSDIALOG_CPP
