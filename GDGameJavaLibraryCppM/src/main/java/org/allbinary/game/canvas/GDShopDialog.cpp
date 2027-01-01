
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDSHOPDIALOG_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDSHOPDIALOG_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDShopDialog.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
#include <java/util/ArrayList.h>

      
#include <java/util/HashMap.h>

      
#include <javax/microedition/lcdui/Font.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layer/GDWorldImage.h>

      
#include <org/json/me/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Item.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#elif __has_include("GDSettingsDialog.h")
#include "GDSettingsDialog.h"
#endif
// An in-memory inventory and dialog for game tokens, with no payment or network API. 

GDShopDialog::GDShopDialog(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDShopDialog::EMPTY_owner() -> JavaVar<GDShopDialog*>& { static JavaOnce<JavaVar<GDShopDialog*>> value; return value.get([](JavaVar<GDShopDialog*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDShopDialog>(javaOrdered(""),javaOrdered( false),javaOrdered( false), JavaTemps().keep((JavaArray<int32_t>(0)))).get())); }); }
/*final*/JavaFin<GDShopDialog*> GDShopDialog::EMPTY = std::move(GDShopDialog::EMPTY_owner());

GDShopDialog::Item::Item(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDShopDialog::Item::Item(std::string id, std::string title, std::string description, int32_t price, std::string icon_, std::string category) : Item(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(id, title, description, price, icon_, category));
        }
        
auto GDShopDialog::Item::javaConstruct(std::string id, std::string title, std::string description, int32_t price, std::string icon_, std::string category) -> void
            {
        (JavaTemps(), this->javaFields());
this->id= id;
    
this->title= title;
    
this->description= description;
    
(JavaTemps(), this->base= javaFresh(Math::max(int32_t(0), price)));
    
this->icon_= icon_;
    
this->category= category;
    
}


    auto GDShopDialog::Item::price() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::min(javaRaw(Integer.MAX_VALUE), JavaTemps().keep(Math::round(JavaTemps().keep(this->base *Math::pow(javaRaw(this->multiplier), javaRaw(this->level_)))))))));
}


    auto GDShopDialog::Item::maxed() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->max > 0 && this->level_ >= this->max;
}


    auto GDShopDialog::Item::javaFields() -> void{
this->currency= "Coins";
    
this->lockReason= "";
    
this->multiplier= 1;
    
this->max= 1;
    
}


GDShopDialog::GDShopDialog(std::string title, bool counter, bool autoEquip, JavaArray<int32_t> bounds) : GDShopDialog(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(title, counter, autoEquip, bounds));
        }
        
auto GDShopDialog::javaConstruct(std::string title, bool counter, bool autoEquip, JavaArray<int32_t> bounds) -> void
            {
        (JavaTemps(), this->javaFields());
this->title= title;
    
this->counter= counter;
    
this->autoEquip= autoEquip;
    
this->bounds= bounds;
    
}


    auto GDShopDialog::icon(std::string key, JavaArray<GDWorldImage*> texture) -> void{
(JavaTemps(), javaHere(this->icons)->put(key, texture));
    
}


    auto GDShopDialog::money(std::string currency) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->balances)->getOrDefault(currency, int32_t(0)));;
}


    auto GDShopDialog::amount() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->amount_;
}


    auto GDShopDialog::count() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->items)->size());;
}


    auto GDShopDialog::level(std::string id) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->byId)->containsKey(id)
                        ?
                                javaRaw(javaHere(JavaTemps().keep(javaHere(this->byId)->get(id)))->level_)
                                :

                            0);;
}


    auto GDShopDialog::image(std::string id) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->byId)->containsKey(id)
                        ?
                                javaRaw(javaHere(JavaTemps().keep(javaHere(this->byId)->get(id)))->icon_)
                                :

                            "");;
}


    auto GDShopDialog::equipped(std::string group) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->equipped_)->getOrDefault(group, ""));;
}


    auto GDShopDialog::failure() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->failure_;
}


    auto GDShopDialog::bought() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->bought_;
}


    auto GDShopDialog::closed(int64_t frame) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->closed_ == frame;
}


    auto GDShopDialog::known(std::string id) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->byId)->containsKey(id));;
}


    auto GDShopDialog::item(std::string id) -> Item*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->byId)->get(id));;
}


    auto GDShopDialog::money(std::string currency, int32_t total) -> void{
(JavaTemps(), javaHere(this->balances)->put(currency, JavaTemps().keep(Math::max(int32_t(0), total))));
    
}


    auto GDShopDialog::amount(int32_t total) -> void{
(JavaTemps(), this->amount_= javaFresh(Math::max(int32_t(0), total)));
    
}


    auto GDShopDialog::reset(GDGameLayer* layer) -> void{
(JavaTemps(), javaHere(this->items)->clear());
    
(JavaTemps(), javaHere(this->groups)->clear());
    
(JavaTemps(), javaHere(this->byId)->clear());
    
(JavaTemps(), javaHere(this->equipped_)->clear());
    
(JavaTemps(), javaHere(this->balances)->clear());
    
this->amount_= 0;
    
this->closed_=  -1;
    
this->last=  -1;
    
this->bought_= "";
    
this->failure_= "";
    
(JavaTemps(), javaHere(layer)->setVisible(javaRaw(this->counter)));
    
}


    auto GDShopDialog::add(std::string id, std::string title, std::string description, int32_t price, std::string icon_, std::string category) -> void{

                        if((JavaTemps(), JavaString::isEmpty(id) || javaHere(this->byId)->containsKey(id)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Item*> item = (JavaTemps(), javaFresh(JavaNew<Item>(id, title, description, price, icon_, category).get()));;
    
(JavaTemps(), javaHere(this->items)->add(javaRaw(item)));
    
(JavaTemps(), javaHere(this->byId)->put(id, javaRaw(item)));
    

                        if((JavaTemps(), !javaHere(this->groups)->contains(category)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->groups)->add(category));
    

                                    }
                                
}


    auto GDShopDialog::equip(Item* item) -> void{

                        if((JavaTemps(), javaHere(item)->equip_ && javaHere(item)->level_ > 0))
                        
                                    {
                                    (JavaTemps(), javaHere(this->equipped_)->put(JavaTemps().keep(javaHere(item)->category), JavaTemps().keep(javaHere(item)->id)));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDShopDialog::save() -> std::string{

    JavaFin<JSONObject*> data = (JavaTemps(), javaFresh(JavaNew<JSONObject>().get()));;
    

                        for (JavaFin<Item*> item : javaRange([&] { return javaIterable(javaRaw(this->items)); }))
                            {

                        if((JavaTemps(), javaHere(item)->level_ <= 0))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<JSONObject*> state = (JavaTemps(), javaFresh(JavaNew<JSONObject>().get()));;
    
(JavaTemps(), javaHere(state)->put("level", JavaTemps().keep(javaHere(item)->level_)));
    
(JavaTemps(), javaHere(state)->put("equipped", JavaTemps().keep(JavaObjects::equals(JavaTemps().keep(javaHere(item)->id), JavaTemps().keep(this->equipped(JavaTemps().keep(javaHere(item)->category)))))));
    
(JavaTemps(), data->put(JavaTemps().keep(javaHere(item)->id), javaRaw(state)));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(javaRaw(data)));;
}


                //@Throws(Exception.constructor)
            
    auto GDShopDialog::load(std::string saved) -> void{

                        if((JavaTemps(), JavaString::isEmpty(saved)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<JSONObject*> data = (JavaTemps(), javaFresh(JavaNew<JSONObject>(saved).get()));;
    

                        for (JavaFin<Item*> item : javaRange([&] { return javaIterable(javaRaw(this->items)); }))
                            {

                        if((JavaTemps(), !data->has(JavaTemps().keep(javaHere(item)->id))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<JSONObject*> fields = (JavaTemps(), javaFresh(data->getJSONObject(JavaTemps().keep(javaHere(item)->id))));;
    
(JavaTemps(), javaHere(item)->level_= javaFresh(Math::max(int32_t(0), JavaTemps().keep(fields->getInt("level")))));
    

                        if((JavaTemps(), fields->getBoolean("equipped")))
                        
                                    {
                                    (JavaTemps(), this->equip(javaRaw(item)));
    

                                    }
                                
}

}


    auto GDShopDialog::open(GDGameLayer* layer, int64_t frame) -> void{
this->page= 0;
    
this->offset= 0;
    
this->bought_= "";
    
this->failure_= "";
    
this->last= frame;
    
this->closed_=  -1;
    
(JavaTemps(), javaHere(layer)->setVisible(true));
    
}


    auto GDShopDialog::spendTokens(Item* item) -> void{

                        if((JavaTemps(), javaHere(item)->locked))
                        
                                    {
                                    this->failure_= "Locked";
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), javaHere(item)->maxed()))
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(item)->equip_))
                        
                                    {
                                    (JavaTemps(), this->equip(javaRaw(item)));
    

                                    }
                                
                        else {
                            this->failure_= "MaxLevel";
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t funds = (JavaTemps(), this->money(JavaTemps().keep(javaHere(item)->currency)));;
    

    int32_t price = (JavaTemps(), javaHere(item)->price());;
    

                        if(funds < price)
                        
                                    {
                                    this->failure_= "NotEnoughMoney";
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), this->money(JavaTemps().keep(javaHere(item)->currency), funds -price));
    
(JavaTemps(), javaHere(item)->level_++);
    

                        if(this->autoEquip)
                        
                                    {
                                    (JavaTemps(), this->equip(javaRaw(item)));
    

                                    }
                                
(JavaTemps(), this->bought_= javaFresh(javaHere(item)->id));
    
}


    auto GDShopDialog::current(Item* item) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::isEmpty(javaRaw(this->groups)) || JavaObjects::equals(JavaTemps().keep(javaHere(this->groups)->get(javaRaw(this->page))), JavaTemps().keep(javaHere(item)->category)));
}


    auto GDShopDialog::columns() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::max(1, JavaTemps().keep(this->bounds[2])));;
}


    auto GDShopDialog::rowHeight() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->columns() > 1
                        ?
                                Math::min(JavaTemps().keep(this->bounds[8]), JavaTemps().keep((this->bounds[20] -this->bounds[3]) /2))
                                :

                            javaRaw(this->bounds[8]));;
}


    auto GDShopDialog::capacity() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->columns())); return javaOrdered1 *Math::max(1, JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep((this->bounds[20] +this->bounds[3]))); return javaOrdered1_1 /javaDivisor(JavaTemps().keep(([&]() -> decltype(auto) { auto&& javaOrdered2_1 = javaOrdered(JavaTemps().keep(this->rowHeight())); return javaOrdered2_1 +this->bounds[3]; }()))); }())); }());
}


    auto GDShopDialog::left(int32_t index) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->bounds[5])); return javaOrdered1 +[&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaRemainder(index, JavaTemps().keep(this->columns())))); return javaOrdered1_1 *(this->bounds[7] +this->bounds[4]); }(); }());
}


    auto GDShopDialog::top(int32_t index) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->bounds[6])); return javaOrdered1 +[&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(index /javaDivisor(JavaTemps().keep(this->columns())))); return javaOrdered1_1 *([&]() -> decltype(auto) { auto&& javaOrdered2_1 = javaOrdered(JavaTemps().keep(this->rowHeight())); return javaOrdered2_1 +this->bounds[3]; }()); }(); }());
}


    auto GDShopDialog::visibleCount() -> int32_t{

    int32_t size = 0;;
    

                        for (JavaFin<Item*> item : javaRange([&] { return javaIterable(javaRaw(this->items)); }))
                            {

                        if((JavaTemps(), this->current(javaRaw(item))))
                        
                                    {
                                    size++;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return size;
}


    auto GDShopDialog::input(GDInstructionState* state, GDGameLayer* layer) -> void{

                        if((JavaTemps(), this->counter || [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->last)); return javaOrdered1 == javaHere(state)->frameIndex(); }()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), this->last= javaFresh(javaHere(state)->frameIndex()));
    
this->bought_= "";
    
this->failure_= "";
    

                        if((JavaTemps(), !javaHere(layer)->isVisible()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t x = (JavaTemps(), javaHere(state)->dialogCoordinate(layer, true));;
    

    int32_t y = (JavaTemps(), javaHere(state)->dialogCoordinate(layer, false));;
    

                        if((JavaTemps(), javaHere(state)->justPressed("Escape") || (x >= this->bounds[13] && x < this->bounds[13] +this->bounds[15] && y >= this->bounds[14] && y < this->bounds[14] +this->bounds[16])))
                        
                                    {
                                    this->closed_= this->last;
    
(JavaTemps(), javaHere(layer)->setVisible(false));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), javaHere(this->groups)->size() > 1 && x >= this->bounds[9] && y >= this->bounds[10] && y < this->bounds[10] +this->bounds[12]))
                        
                                    {
                                    
    int32_t tab = (JavaTemps(), (x -this->bounds[9]) /javaDivisor(JavaTemps().keep((this->bounds[11] +this->bounds[4]))));;
    

                        if((JavaTemps(), tab < javaHere(this->groups)->size()))
                        
                                    {
                                    this->page= tab;
    
this->offset= 0;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t size = (JavaTemps(), this->visibleCount());;
    

                        if((JavaTemps(), size > this->capacity()))
                        
                                    {
                                    
    bool edge = (JavaTemps(), x >= this->bounds[0] -66 && x < this->bounds[0] && y >= this->bounds[6]);;
    

                        if((JavaTemps(), javaHere(state)->justPressed("Up") || (edge && y < this->bounds[1] /2)))
                        
                                    {
                                    (JavaTemps(), this->offset= javaFresh(Math::max(int32_t(0), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->offset)); return javaOrdered1 -this->columns(); }()))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), javaHere(state)->justPressed("Down") || edge))
                        
                                    {
                                    
                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->offset)); return javaOrdered1 +this->capacity(); }() < size))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto javaBefore = this->offset; auto&& javaValue = javaOrdered(JavaTemps().keep(this->columns())); this->offset = javaBefore; return this->offset += javaValue; }());
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                                    }
                                

                        if(x < 0 || y < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t available = 0;;
    

                        for (JavaFin<Item*> item : javaRange([&] { return javaIterable(javaRaw(this->items)); }))
                            {

                        if((JavaTemps(), !this->current(javaRaw(item))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t index = available++ -this->offset;;
    

                        if(index < 0)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), index >= this->capacity()))
                        
                                    {
                                    break;

                    

                                    }
                                

    int32_t left = (JavaTemps(), this->left(index));;
    

    int32_t top = (JavaTemps(), this->top(index));;
    

                        if((JavaTemps(), x >= left && x < left +this->bounds[7] && y >= top && y < top +this->rowHeight()))
                        
                                    {
                                    (JavaTemps(), this->spendTokens(javaRaw(item)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
}

}


    auto GDShopDialog::glyph(Graphics* g, std::string key, int32_t x, int32_t y, int32_t size) -> void{

                        if((JavaTemps(), javaHere(this->icons)->containsKey(key)))
                        
                                    {
                                    (JavaTemps(), javaHere(javaTemps([&] { return javaHere(this->icons)->get(key)[0]; }))->draw(g, x, y, int32_t(0), size, size));
    

                                    }
                                
}


    auto GDShopDialog::paintRow(Graphics* g, Item* item, int32_t left, int32_t top) -> void{

    int32_t w = (JavaTemps(), this->bounds[7]);;
    

    int32_t h = (JavaTemps(), this->rowHeight());;
    
(JavaTemps(), GDSettingsDialog::box(g, left, top, w, h, JavaTemps().keep(javaHere(item)->locked
                        ?
                                0x503b54
                                :

                            0x283f5e)));
    

    std::string state = (JavaTemps(), javaHere(item)->locked
                        ?
                                javaRaw(javaHere(item)->lockReason)
                                :

                            (javaHere(item)->maxed()
                        ?
                                (JavaObjects::equals(JavaTemps().keep(javaHere(item)->id), JavaTemps().keep(this->equipped(JavaTemps().keep(javaHere(item)->category))))
                        ?
                                "Equipped"
                                :

                            (javaHere(item)->equip_
                        ?
                                "Equip"
                                :

                            "Owned"))
                                :

                            [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(item)->price())) +JavaString::valueOf(" "))); return JavaString::valueOf(std::move(javaOrdered1)) +JavaString::valueOf(JavaTemps().keep(javaHere(item)->currency)); }()));;
    

                        if((JavaTemps(), this->columns() == 1))
                        
                                    {
                                    (JavaTemps(), this->glyph(g, JavaTemps().keep(javaHere(item)->icon_), left +14, top +(h -54) /2, 54));
    
(JavaTemps(), GDSettingsDialog::text(g, JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(item)->title)) +JavaString::valueOf(JavaTemps().keep((javaHere(item)->max > 1
                        ?
                                JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("   ") +JavaString::valueOf(JavaTemps().keep(javaHere(item)->level_)))) +JavaString::valueOf("/"))) +JavaString::valueOf(JavaTemps().keep(javaHere(item)->max))
                                :

                            "")))), left +86, top +h /3, 0xffffff));
    
(JavaTemps(), GDSettingsDialog::text(g, JavaTemps().keep(javaHere(item)->description), left +86, top +2 *h /3, 0x99c4ef));
    
(JavaTemps(), GDSettingsDialog::box(g, left +w -177, top +16, 158, h -32, JavaTemps().keep(javaHere(item)->locked
                        ?
                                0x7e4863
                                :

                            0x1b7260)));
    
(JavaTemps(), GDSettingsDialog::center(g, javaRaw(state), left +w -98, top +h /2));
    

                                    }
                                
                        else {
                            
    int32_t center = left +w /2;;
    
(JavaTemps(), this->glyph(g, JavaTemps().keep(javaHere(item)->icon_), center -40, top +22, 80));
    
(JavaTemps(), GDSettingsDialog::center(g, JavaTemps().keep(javaHere(item)->title), center, top +122));
    
(JavaTemps(), GDSettingsDialog::box(g, left +8, top +h -63, w -16, 50, 0x1b7260));
    
(JavaTemps(), GDSettingsDialog::center(g, javaRaw(state), center, top +h -38));
    

                        }
                            
}


    auto GDShopDialog::paintNotice(Graphics* g, int32_t x, int32_t y, std::string message) -> void{

    JavaFin<Font*> font = (JavaTemps(), javaFresh(javaHere(g)->getFont()));;
    

    int32_t color = (JavaTemps(), javaHere(g)->getColor());;
    

        {
        
        auto finallyFunction_N76762 = [&]() {
            (JavaTemps(), javaHere(g)->setFont(javaRaw(font)));
    
(JavaTemps(), javaHere(g)->setColor(color));
    

        };
        
        struct FinallyGuard_N76762 { decltype(finallyFunction_N76762)& function; bool active; ~FinallyGuard_N76762() noexcept(false) { if (active) function(); } } finallyGuard_N76762{finallyFunction_N76762, true};
        try {
        
        {
            (JavaTemps(), javaHere(g)->setFont(JavaTemps().keep(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_BOLD), 26))));
    

    int32_t w = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(g)->getFont()))->stringWidth(message) +22);;
    
(JavaTemps(), GDSettingsDialog::box(g, x -w /2, y -20, w, 40, 0x18354e));
    
(JavaTemps(), GDSettingsDialog::center(g, message, x, y));
    

        }

        } catch (...) {
            finallyGuard_N76762.active = false;
            (JavaTemps(), finallyFunction_N76762());
            throw;
        }
        }

}


    auto GDShopDialog::paint(Graphics* g, int32_t x, int32_t y) -> void{

    JavaFin<Font*> original = (JavaTemps(), javaFresh(javaHere(g)->getFont()));;
    

    int32_t color = (JavaTemps(), javaHere(g)->getColor());;
    

    int32_t width = (JavaTemps(), this->bounds[0]);;
    

    int32_t height = (JavaTemps(), this->bounds[1]);;
    

        {
        
        auto finallyFunction_N77458 = [&]() {
            (JavaTemps(), javaHere(g)->setFont(javaRaw(original)));
    
(JavaTemps(), javaHere(g)->setColor(color));
    

        };
        
        struct FinallyGuard_N77458 { decltype(finallyFunction_N77458)& function; bool active; ~FinallyGuard_N77458() noexcept(false) { if (active) function(); } } finallyGuard_N77458{finallyFunction_N77458, true};
        try {
        
        {
            (JavaTemps(), javaHere(g)->setFont(JavaTemps().keep(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_BOLD), 22))));
    

                        if(this->counter)
                        
                                    {
                                    (JavaTemps(), GDSettingsDialog::box(g, x +5, y +5, width -10, height -10, 0x162944));
    
(JavaTemps(), this->glyph(g, javaRaw(this->title), x +13, y +7, 32));
    
(JavaTemps(), GDSettingsDialog::text(g, JavaTemps().keep(JavaString::numberText(javaRaw(this->amount_))), x +51, y +height /2, 0xffffff));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), GDSettingsDialog::box(g, x +15, y +15, width -30, height -30, 0x18263a));
    
(JavaTemps(), javaHere(g)->setFont(JavaTemps().keep(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_BOLD), 30))));
    
(JavaTemps(), GDSettingsDialog::text(g, javaRaw(this->title), JavaTemps().keep(x +this->bounds[5]), y +64, 0xffffff));
    
(JavaTemps(), javaHere(g)->setFont(JavaTemps().keep(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_BOLD), 22))));
    
(JavaTemps(), GDSettingsDialog::text(g, JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("Coins ") +JavaString::valueOf(JavaTemps().keep(this->money("Coins"))))) +JavaString::valueOf("     Gems "))); return JavaString::valueOf(std::move(javaOrdered1)) +JavaString::valueOf(JavaTemps().keep(this->money("Gems"))); }()), x +width /2, y +64, 0xfadb77));
    
(JavaTemps(), GDSettingsDialog::box(g, JavaTemps().keep(x +this->bounds[13]), JavaTemps().keep(y +this->bounds[14]), JavaTemps().keep(this->bounds[15]), JavaTemps().keep(this->bounds[16]), 0x9b4564));
    
(JavaTemps(), GDSettingsDialog::center(g, "X", JavaTemps().keep(x +this->bounds[13] +this->bounds[15] /2), JavaTemps().keep(y +this->bounds[14] +this->bounds[16] /2)));
    

                        if((JavaTemps(), javaHere(this->groups)->size() > 1))
                        
                                    {
                                    


        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(this->groups)->size()); i++)
        {

    int32_t tab = (JavaTemps(), x +this->bounds[9] +i *(this->bounds[11] +this->bounds[4]));;
    
(JavaTemps(), GDSettingsDialog::box(g, tab, JavaTemps().keep(y +this->bounds[10]), JavaTemps().keep(this->bounds[11]), JavaTemps().keep(this->bounds[12]), this->page == i
                        ?
                                0x3574aa
                                :

                            0x324763));
    
(JavaTemps(), GDSettingsDialog::center(g, JavaTemps().keep(javaHere(this->groups)->get(i)), JavaTemps().keep(tab +this->bounds[11] /2), JavaTemps().keep(y +this->bounds[10] +this->bounds[12] /2)));
    
}


                                    }
                                

    int32_t available = 0;;
    

                        for (JavaFin<Item*> item : javaRange([&] { return javaIterable(javaRaw(this->items)); }))
                            {

                        if((JavaTemps(), !this->current(javaRaw(item))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t index = available++ -this->offset;;
    

                        if(index < 0)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), index >= this->capacity()))
                        
                                    {
                                    break;

                    

                                    }
                                
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(x +this->left(index))); return this->paintRow(g, javaRaw(item), std::move(javaOrdered1), JavaTemps().keep(y +this->top(index))); }());
    
}


    int32_t count = (JavaTemps(), this->visibleCount());;
    

                        if((JavaTemps(), count > this->capacity()))
                        
                                    {
                                    
    int32_t edge = x +width -61;;
    
(JavaTemps(), GDSettingsDialog::box(g, edge, JavaTemps().keep(y +this->bounds[6]), 39, 50, 0x316eaf));
    
(JavaTemps(), GDSettingsDialog::center(g, "^", edge +20, JavaTemps().keep(y +this->bounds[6] +25)));
    
(JavaTemps(), GDSettingsDialog::box(g, edge, y +height -89, 39, 50, 0x316eaf));
    
(JavaTemps(), GDSettingsDialog::center(g, "v", edge +20, y +height -64));
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(JavaString::valueOf((this->offset +1)) +JavaString::valueOf(" - "))); return JavaString::valueOf(std::move(javaOrdered1_1)) +JavaString::valueOf(JavaTemps().keep(Math::min(count, JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered2_1 = javaOrdered(javaRaw(this->offset)); return javaOrdered2_1 +this->capacity(); }())))); }())) +JavaString::valueOf(" / "))) +JavaString::valueOf(count))); return GDSettingsDialog::text(g, std::move(javaOrdered1), JavaTemps().keep(x +this->bounds[5]), y +139, 0xb5deff); }());
    

                                    }
                                

        }

        } catch (...) {
            finallyGuard_N77458.active = false;
            (JavaTemps(), finallyFunction_N77458());
            throw;
        }
        }

}


    auto GDShopDialog::javaFields() -> void{
(JavaTemps(), this->items= javaFresh(JavaNew<ArrayList<Item*>>().get()));
    
(JavaTemps(), this->groups= javaFresh(JavaNew<ArrayList<std::string>>().get()));
    
(JavaTemps(), this->byId= javaFresh(JavaNew<HashMap<std::string, Item*>>().get()));
    
(JavaTemps(), this->equipped_= javaFresh(JavaNew<HashMap<std::string, std::string>>().get()));
    
(JavaTemps(), this->balances= javaFresh(JavaNew<HashMap<std::string, int32_t>>().get()));
    
(JavaTemps(), this->icons= javaFresh(JavaNew<HashMap<std::string, JavaArray<GDWorldImage*>>>().get()));
    
this->last=  -1;
    
this->closed_=  -1;
    
this->bought_= "";
    
this->failure_= "";
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDSHOPDIALOG_CPP
