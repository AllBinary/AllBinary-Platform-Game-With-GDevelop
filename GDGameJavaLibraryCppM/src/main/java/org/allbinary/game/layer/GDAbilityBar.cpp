
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDABILITYBAR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDABILITYBAR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDAbilityBar.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Character.h"
        
            #include "java/lang/JavaStringRegex.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/IllegalStateException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Long.h"
        
#include <java/util/ArrayList.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
#include <javax/microedition/lcdui/Image.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/layer/Slot.h"
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#elif __has_include("GDWorldImage.h")
#include "GDWorldImage.h"
#endif
// Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 

GDAbilityBar::GDAbilityBar(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDAbilityBar::EMPTY_owner() -> JavaVar<GDAbilityBar*>& { static JavaOnce<JavaVar<GDAbilityBar*>> value; return value.get([](JavaVar<GDAbilityBar*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDAbilityBar>().get())); }); }
/*final*/JavaFin<GDAbilityBar*> GDAbilityBar::EMPTY = std::move(GDAbilityBar::EMPTY_owner());

GDAbilityBar::Slot::Slot() : Slot(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDAbilityBar::Slot::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDAbilityBar::Slot::Slot(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDAbilityBar::Slot::reset() -> void{
this->deadline= 0;
    
this->charges_= this->maximum;
    
}


    auto GDAbilityBar::Slot::advance(int64_t now) -> void{
this->triggered_= false;
    

                        if(this->deadline == 0 || this->deadline > now)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->maximum > 0 && this->charges_ < this->maximum)
                        
                                    {
                                    this->charges_++;
    

                                    }
                                
this->deadline= this->charges_ < this->maximum
                        ?
                                now +this->interval
                                :

                            0;
    
}


    auto GDAbilityBar::Slot::trigger(int64_t now) -> void{

                        if(this->locked_ || this->triggered_ || (this->maximum == 0
                        ?
                                this->deadline > now
                                :

                            this->charges_ == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->maximum > 0)
                        
                                    {
                                    this->charges_--;
    

                                    }
                                

                        if(this->interval > 0 && this->deadline == 0)
                        
                                    {
                                    this->deadline= now +this->interval;
    

                                    }
                                
this->triggered_= true;
    
}


    auto GDAbilityBar::Slot::javaFields() -> void{
this->id= "";
    
this->name= "";
    
this->key_= "";
    
}


GDAbilityBar::GDAbilityBar() : GDAbilityBar(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDAbilityBar::javaConstruct() -> void
            {
        (JavaTemps(), this->javaFields());
}


GDAbilityBar::GDAbilityBar(std::string atlas, std::string names, int32_t width, int32_t height, int32_t x, int32_t y, int32_t size, int32_t spacing, bool vertical, bool keys) : GDAbilityBar(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(atlas, names, width, height, x, y, size, spacing, vertical, keys));
        }
        
auto GDAbilityBar::javaConstruct(std::string atlas, std::string names, int32_t width, int32_t height, int32_t x, int32_t y, int32_t size, int32_t spacing, bool vertical, bool keys) -> void
            {
        (JavaTemps(), this->javaFields());
this->width= width;
    
this->height= height;
    
this->startX= x;
    
this->startY= y;
    
this->size= size;
    
this->stepX= vertical
                        ?
                                0
                                :

                            size +spacing;
    
this->stepY= vertical
                        ?
                                size +spacing
                                :

                            0;
    
this->useKeys= keys;
    

                        for (std::string icon : javaRange([&] { return javaIterable(JavaTemps().keep(JavaString::split(names, ","))); }))
                            {
(JavaTemps(), javaHere(this->icons)->add(icon));
    
}


    JavaFin<Image*> image = (JavaTemps(), javaFresh(GDWorldImage::load(atlas)));;
    
(JavaTemps(), this->stride= javaFresh(image->getWidth()));
    
(JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(JavaTemps().keep(this->stride *image->getHeight()))));
    
(JavaTemps(), image->getRGB(javaRaw(this->pixels), int32_t(0), javaRaw(this->stride), int32_t(0), int32_t(0), javaRaw(this->stride), JavaTemps().keep(image->getHeight())));
    
}


    auto GDAbilityBar::slot(std::string id) -> Slot*{

                        for (JavaFin<Slot*> slot : javaRange([&] { return javaIterable(javaRaw(this->slots)); }))
                            {

                        if((JavaTemps(), JavaObjects::equals(JavaTemps().keep(slot->id), id)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(slot);

                                    }
                                
}

throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Unknown ability ") +JavaString::valueOf(id))));
}


    auto GDAbilityBar::add(std::string id, std::string name, std::string icon, std::string key_, double seconds, int32_t maximum) -> void{

                        if(this == GDAbilityBar::EMPTY)
                        
                                    {
                                    throw (JavaTemps(), IllegalStateException("Uninitialized ability bar"));

                                    }
                                

    bool found = false;;
    

                        for (JavaFin<Slot*> existing : javaRange([&] { return javaIterable(javaRaw(this->slots)); }))
                            {

                        if((JavaTemps(), JavaObjects::equals(JavaTemps().keep(existing->id), id)))
                        
                                    {
                                    found= true;
    
break;

                    

                                    }
                                
}


    JavaFin<Slot*> slot = (JavaTemps(), javaFresh(found
                        ?
                                this->slot(id)
                                :

                            JavaNew<Slot>().get()));;
    
(JavaTemps(), slot->id= id);
    
(JavaTemps(), slot->name= name);
    
(JavaTemps(), slot->key_= key_);
    
(JavaTemps(), slot->icon= javaFresh(javaHere(this->icons)->indexOf(icon)));
    

                        if((JavaTemps(), slot->icon < 0))
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Missing ability icon ") +JavaString::valueOf(icon))));

                                    }
                                
(JavaTemps(), slot->interval= javaFresh(Math::max(javaNumberCast<int64_t>(0), JavaTemps().keep(Math::round(seconds *1000)))));
    
(JavaTemps(), slot->maximum= javaFresh(Math::max(int32_t(0), maximum)));
    
(JavaTemps(), slot->reset());
    

                        if(!found)
                        
                                    {
                                    (JavaTemps(), javaHere(this->slots)->add(javaRaw(slot)));
    

                                    }
                                
}


    auto GDAbilityBar::reset() -> void{

                        for (JavaFin<Slot*> item : javaRange([&] { return javaIterable(javaRaw(this->slots)); }))
                            {
(JavaTemps(), item->reset());
    
}

}


    auto GDAbilityBar::lock(std::string id, bool locked_) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(this->slot(id)))->locked_= locked_);
    
}


    auto GDAbilityBar::highlight(std::string id, bool active) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(this->slot(id)))->highlighted= active);
    
}


    auto GDAbilityBar::triggered(std::string id) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->slot(id)))->triggered_);
}


    auto GDAbilityBar::locked(std::string id) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->slot(id)))->locked_);
}


    auto GDAbilityBar::charges(std::string id) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->slot(id)))->charges_);
}


    auto GDAbilityBar::count() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->slots)->size());;
}


    auto GDAbilityBar::key(int32_t index) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->slots)->get(index)))->key_);
}


    auto GDAbilityBar::keys() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->useKeys;
}


    auto GDAbilityBar::remaining(std::string id) -> int64_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(this->slot(id)))->deadline)); return javaOrdered1 -this->time; }())));;
}


    auto GDAbilityBar::begin(int64_t now) -> void{
this->time= now;
    

                        for (JavaFin<Slot*> item : javaRange([&] { return javaIterable(javaRaw(this->slots)); }))
                            {
(JavaTemps(), item->advance(now));
    
}

}


    auto GDAbilityBar::input(int32_t index, bool held, bool pressed) -> void{

    JavaFin<Slot*> slot = (JavaTemps(), javaFresh(javaHere(this->slots)->get(index)));;
    

                        if((JavaTemps(), pressed || (held && !slot->held)))
                        
                                    {
                                    (JavaTemps(), slot->trigger(javaRaw(this->time)));
    

                                    }
                                
(JavaTemps(), slot->held= held);
    
}


    auto GDAbilityBar::at(int32_t x, int32_t y) -> int32_t{



        
                        for (
    int32_t index = 0;(JavaTemps(), index < javaHere(this->slots)->size()); index++)
        {

    int32_t dx = x -this->startX -index *this->stepX;;
    

    int32_t dy = y -this->startY -index *this->stepY;;
    

                        if(dx >= 0 && dx < this->size && dy >= 0 && dy < this->size)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return index;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;
}


    auto GDAbilityBar::click(int32_t x1, int32_t y1, int32_t x2, int32_t y2) -> void{

    int32_t index = (JavaTemps(), this->at(x1, y1));;
    

                        if((JavaTemps(), index >= 0 && index == this->at(x2, y2)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->slots)->get(index)))->trigger(javaRaw(this->time)));
    

                                    }
                                
}


    auto GDAbilityBar::draw(Graphics* graphics, int32_t index, int32_t x, int32_t y, int32_t rows) -> void{

    int32_t start = this->size -rows;;
    

                        if(rows > 0)
                        
                                    {
                                    
    int32_t offset = (this->height +index /4 *this->size +start) *this->stride +index % 4 *this->size;;
    
(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->pixels), offset, javaRaw(this->stride), x, y +start, javaRaw(this->size), rows, true));
    

                                    }
                                
}


    auto GDAbilityBar::label(Graphics* graphics, std::string value, int32_t kind, int32_t x, int32_t y) -> void{

    int32_t first = (JavaTemps(), this->height +this->size *((javaHere(this->icons)->size() +6) /4));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < JavaString::length(javaRaw(value))); i++)
        {

    int32_t glyph = (JavaTemps(), JavaString::indexOf("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", JavaTemps().keep(Character::toUpperCase(JavaTemps().keep(JavaString::charAt(javaRaw(value), i))))));;
    

                        if(glyph < 0)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t offset = (first +(kind +glyph /10) *30) *this->stride +glyph % 10 *28;;
    
(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->pixels), offset, javaRaw(this->stride), x +i *16, y, 28, 30, true));
    
}

}


    auto GDAbilityBar::paint(Graphics* graphics, int32_t x, int32_t y) -> void{
(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->pixels), int32_t(0), javaRaw(this->stride), x, y, javaRaw(this->width), javaRaw(this->height), true));
    



        
                        for (
    int32_t index = 0;(JavaTemps(), index < javaHere(this->slots)->size()); index++)
        {

    JavaFin<Slot*> slot = (JavaTemps(), javaFresh(javaHere(this->slots)->get(index)));;
    

    int32_t left = x +this->startX +index *this->stepX;;
    

    int32_t top = y +this->startY +index *this->stepY;;
    
(JavaTemps(), this->draw(graphics, JavaTemps().keep(slot->icon), left, top, javaRaw(this->size)));
    

                        if((JavaTemps(), slot->highlighted))
                        
                                    {
                                    (JavaTemps(), this->draw(graphics, JavaTemps().keep(javaHere(this->icons)->size() +1), left, top, javaRaw(this->size)));
    

                                    }
                                

                        if((JavaTemps(), slot->locked_))
                        
                                    {
                                    (JavaTemps(), this->draw(graphics, JavaTemps().keep(javaHere(this->icons)->size()), left, top, javaRaw(this->size)));
    

                                    }
                                

    int64_t remaining = (JavaTemps(), Math::max(int32_t(0), JavaTemps().keep(slot->deadline -this->time)));;
    

                        if((JavaTemps(), remaining > 0 && slot->interval > 0))
                        
                                    {
                                    (JavaTemps(), this->draw(graphics, JavaTemps().keep(javaHere(this->icons)->size() +2), left, top, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::min(javaRaw(this->size), JavaTemps().keep(remaining *this->size /javaDivisor(JavaTemps().keep(slot->interval)))))))));
    
(JavaTemps(), this->label(graphics, JavaTemps().keep(JavaString::numberText((remaining +999) /1000)), 5, left +this->size /2 -14, top +this->size /2 -12));
    

                                    }
                                

                        if(this->useKeys)
                        
                                    {
                                    (JavaTemps(), this->label(graphics, JavaTemps().keep(slot->key_), int32_t(0), left, top -3));
    

                                    }
                                

                        if((JavaTemps(), slot->maximum > 0))
                        
                                    {
                                    (JavaTemps(), this->label(graphics, JavaTemps().keep(JavaString::numberText(JavaTemps().keep(slot->charges_))), 4, left +this->size -29, top +this->size -31));
    

                                    }
                                
}

}


    auto GDAbilityBar::javaFields() -> void{
(JavaTemps(), this->slots= javaFresh(JavaNew<ArrayList<Slot*>>().get()));
    
(JavaTemps(), this->icons= javaFresh(JavaNew<ArrayList<std::string>>().get()));
    
(JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(0)));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDABILITYBAR_CPP
