
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDLEVELSELECTOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDLEVELSELECTOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDLevelSelector.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <javax/microedition/lcdui/Image.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#elif __has_include("GDWorldImage.h")
#include "GDWorldImage.h"
#endif
// Grid and map buttons use the authored tile order, including snake layouts. 

GDLevelSelector::GDLevelSelector(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDLevelSelector::NONE_owner() -> JavaVar<GDLevelSelector*>& { static JavaOnce<JavaVar<GDLevelSelector*>> value; return value.get([](JavaVar<GDLevelSelector*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDLevelSelector>().get())); }); }
/*final*/JavaFin<GDLevelSelector*> GDLevelSelector::NONE = std::move(GDLevelSelector::NONE_owner());

GDLevelSelector::GDLevelSelector() : GDLevelSelector(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDLevelSelector::javaConstruct() -> void
            {
        (JavaTemps(), this->javaFields());
(JavaTemps(), this->positions= javaFresh(JavaArray<int32_t>(0)));
    
this->total= 0;
    
this->slots= 0;
    
(JavaTemps(), this->atlas= javaFresh(JavaArray<Image*>(0)));
    
this->showStars= false;
    
}


GDLevelSelector::GDLevelSelector(std::string resource, int32_t count, int32_t available, bool showStars, JavaArray<int32_t> positions) : GDLevelSelector(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(resource, count, available, showStars, positions));
        }
        
auto GDLevelSelector::javaConstruct(std::string resource, int32_t count, int32_t available, bool showStars, JavaArray<int32_t> positions) -> void
            {
        (JavaTemps(), this->javaFields());
this->positions= positions;
    
this->total= count;
    
this->unlocked= available;
    
(JavaTemps(), this->slots= javaFresh(positions.javaLength() /2 -3));
    
this->showStars= showStars;
    
(JavaTemps(), this->atlas= 
                                                {
                                                    JavaTemps().keep(GDWorldImage::load(resource))
                                                });
    
}


    auto GDLevelSelector::setStars(JavaArray<Object*> values) -> void{
this->stars= values;
    
}


    auto GDLevelSelector::goToLevel(int32_t level) -> void{

                        if(this->slots > 0)
                        
                                    {
                                    (JavaTemps(), this->page= javaFresh(Math::max(int32_t(0), JavaTemps().keep(Math::min(level, javaRaw(this->total)) -1)) /javaDivisor(javaRaw(this->slots))));
    

                                    }
                                
}


    auto GDLevelSelector::click(int32_t x, int32_t y) -> void{



        
                        for (
    int32_t i = 0;i < this->slots +2; i++)
        {

    int32_t dx = (JavaTemps(), x -this->positions[i *2]);;
    

    int32_t dy = (JavaTemps(), y -this->positions[i *2 +1]);;
    

    int32_t size = i < this->slots
                        ?
                                96
                                :

                            64;;
    

                        if(dx < 0 || dy < 0 || dx >= size || dy >= size)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if(i == this->slots)
                        
                                    {
                                    (JavaTemps(), this->page= javaFresh(Math::max(int32_t(0), this->page -1)));
    

                                    }
                                
                             else 
                        if(i > this->slots)
                        
                                    {
                                    
                        if((this->page +1) *this->slots < this->total)
                        
                                    {
                                    this->page++;
    

                                    }
                                

                                    }
                                
                        else {
                            
    int32_t level = this->page *this->slots +i +1;;
    

                        if(level <= this->unlocked && level <= this->total)
                        
                                    {
                                    this->chosen= level;
    

                                    }
                                

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}

}


    auto GDLevelSelector::region(Graphics* graphics, int32_t index, int32_t width, int32_t height, int32_t x, int32_t y) -> void{
(JavaTemps(), javaHere(graphics)->drawRegion(JavaTemps().keep(this->atlas[0]), index % 10 *96, index /10 *96, width, height, int32_t(0), x, y, Graphics::TOP | Graphics::LEFT));
    
}


    auto GDLevelSelector::paint(Graphics* graphics, int32_t x, int32_t y) -> void{



        
                        for (
    int32_t i = 0;i < this->slots; i++)
        {

    int32_t level = this->page *this->slots +i +1;;
    

                        if(level > this->total)
                        
                                    {
                                    break;

                    

                                    }
                                

    int32_t left = (JavaTemps(), x +this->positions[2 *i]);;
    

    int32_t top = (JavaTemps(), y +this->positions[2 *i +1]);;
    
(JavaTemps(), this->region(graphics, level <= this->unlocked
                        ?
                                level
                                :

                            0, 96, 96, left, top));
    

                        if(this->showStars)
                        
                                    {
                                    
    int32_t score = (JavaTemps(), level <= this->stars.javaLength() && 
                                    (dynamic_cast<const JavaNumber*>(JavaTemps().keep(this->stars[level -1])) != nullptr)
                                
                        ?
                                JavaBoxes::value<int32_t>(JavaTemps().keep((this->stars[level -1])))
                                :

                            0);;
    
(JavaTemps(), this->region(graphics, JavaTemps().keep(this->total +1 +Math::max(int32_t(0), JavaTemps().keep(Math::min(3, score)))), 91, 35, left +2, top +98));
    

                                    }
                                
}


                        if(this->total > this->slots)
                        
                                    {
                                    (JavaTemps(), this->region(graphics, this->total +7 +this->page, 96, 40, JavaTemps().keep(x +this->positions[this->positions.javaLength() -2]), JavaTemps().keep(y +this->positions[this->positions.javaLength() -1])));
    



        
                        for (
    int32_t i = 0;i < 2; i++)
        {

    int32_t offset = 2 *(this->slots +i);;
    
(JavaTemps(), this->region(graphics, this->total +5 +i, 64, 64, JavaTemps().keep(x +this->positions[offset]), JavaTemps().keep(y +this->positions[offset +1])));
    
}


                                    }
                                
}


    auto GDLevelSelector::javaFields() -> void{
(JavaTemps(), this->stars= javaFresh(JavaArray<Object*>(0)));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDLEVELSELECTOR_CPP
