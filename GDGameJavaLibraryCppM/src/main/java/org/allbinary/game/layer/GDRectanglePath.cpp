
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDRECTANGLEPATH_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDRECTANGLEPATH_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDRectanglePath.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/IllegalStateException.h"
        
            #include "java/lang/Math.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif
// Clockwise phase follows the four edge durations, with a movable origin. 

GDRectanglePath::GDRectanglePath(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDRectanglePath::EMPTY_owner() -> JavaVar<GDRectanglePath*>& { static JavaOnce<JavaVar<GDRectanglePath*>> value; return value.get([](JavaVar<GDRectanglePath*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDRectanglePath>().get())); }); }
/*final*/JavaFin<GDRectanglePath*> GDRectanglePath::EMPTY = std::move(GDRectanglePath::EMPTY_owner());

GDRectanglePath::GDRectanglePath() : GDRectanglePath(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDRectanglePath::javaConstruct() -> void
            {
        (JavaTemps(), this->javaFields());
}


GDRectanglePath::GDRectanglePath(GDGameLayer* layer, double width, double height, double horizontal, double vertical, bool clockwise, std::string corner, std::string easing) : GDRectanglePath(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(layer, width, height, horizontal, vertical, clockwise, corner, easing));
        }
        
auto GDRectanglePath::javaConstruct(GDGameLayer* layer, double width, double height, double horizontal, double vertical, bool clockwise, std::string corner, std::string easing) -> void
            {
        (JavaTemps(), this->javaFields());
(JavaTemps(), this->previousX= javaFresh(javaHere(layer)->getXP()));
    
(JavaTemps(), this->previousY= javaFresh(javaHere(layer)->getYP()));
    
(JavaTemps(), this->left= javaFresh(this->previousX -(JavaString::contains(corner, "right")
                        ?
                                width
                                :

                            0)));
    
(JavaTemps(), this->top= javaFresh(this->previousY -(JavaString::startsWith(corner, "Bottom")
                        ?
                                height
                                :

                            0)));
    
this->right= this->left +width;
    
this->bottom= this->top +height;
    
(JavaTemps(), this->horizontal= javaFresh(Math::max(0.001, horizontal)));
    
(JavaTemps(), this->vertical= javaFresh(Math::max(0.001, vertical)));
    
this->clockwise= clockwise;
    
this->easing= easing;
    
(JavaTemps(), this->corner(corner));
    
}


    auto GDRectanglePath::duration() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 2 *(this->horizontal +this->vertical);
}


    auto GDRectanglePath::nearestCorner(double x, double y) -> void{

    bool rightSide = (JavaTemps(), Math::abs(this->right -x) < Math::abs(this->left -x));;
    

    bool bottomSide = (JavaTemps(), Math::abs(this->bottom -y) < Math::abs(this->top -y));;
    

                        if(bottomSide)
                        
                                    {
                                    (JavaTemps(), this->corner(rightSide
                        ?
                                "Bottom-right corner"
                                :

                            "Bottom-left corner"));
    

                                    }
                                
                        else {
                            (JavaTemps(), this->corner(rightSide
                        ?
                                "Top-right corner"
                                :

                            "Top-left corner"));
    

                        }
                            
}


    auto GDRectanglePath::corner(std::string corner) -> void{



        switch ((JavaTemps(), JavaString::switchIndex(corner, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"Top-right corner", "Bottom-right corner", "Bottom-left corner"}; return labels; }))) {
            case 0 /* Top-right corner */: {(JavaTemps(), this->progress= javaFresh([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->horizontal)); return javaOrdered1 /javaDivisor(JavaTemps().keep(this->duration())); }()));
    
break;

                    
}
case 1 /* Bottom-right corner */: {this->progress= 0.5;
    
break;

                    
}
case 2 /* Bottom-left corner */: {(JavaTemps(), this->progress= javaFresh(0.5 +[&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->horizontal)); return javaOrdered1 /javaDivisor(JavaTemps().keep(this->duration())); }()));
    
break;

                    
}
default: {this->progress= 0;
    
}

        }       
        
    
}


    auto GDRectanglePath::edge() -> int32_t{

    double t = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->progress)); return javaOrdered1 *this->duration(); }());;
    

                        if(t < this->horizontal)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

                        if(t < this->horizontal +this->vertical)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 1;

                                    }
                                

                        if(t < 2 *this->horizontal +this->vertical)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 2;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 3;
}


    auto GDRectanglePath::matches(std::string condition) -> bool{

    int32_t edge = (JavaTemps(), this->edge());;
    

    int32_t moving = (JavaTemps(), javaRemainder((edge +(this->clockwise
                        ?
                                0
                                :

                            2)), 4));;
    



        switch ((JavaTemps(), JavaString::switchIndex(condition, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"IsMovingClockwise", "IsMovingRight", "IsMovingDown", "IsMovingLeft", "IsMovingUp", "IsOnTop", "IsOnRight", "IsOnBottom", "IsOnLeft"}; return labels; }))) {
            case 0 /* IsMovingClockwise */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->clockwise;
}
case 1 /* IsMovingRight */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return moving == 0;
}
case 2 /* IsMovingDown */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return moving == 1;
}
case 3 /* IsMovingLeft */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return moving == 2;
}
case 4 /* IsMovingUp */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return moving == 3;
}
case 5 /* IsOnTop */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return edge == 0;
}
case 6 /* IsOnRight */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return edge == 1;
}
case 7 /* IsOnBottom */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return edge == 2;
}
case 8 /* IsOnLeft */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return edge == 3;
}
default: {throw (JavaTemps(), IllegalArgumentException(condition));
}

        }       
        
    
}


    auto GDRectanglePath::value(std::string property) -> double{



        switch ((JavaTemps(), JavaString::switchIndex(property, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"HorizontalEdgeDuration", "VerticalEdgeDuration", "Left", "Right", "Top", "Bottom", "Width", "Height", "LoopDuration", "CurrentTime"}; return labels; }))) {
            case 0 /* HorizontalEdgeDuration */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->horizontal;
}
case 1 /* VerticalEdgeDuration */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->vertical;
}
case 2 /* Left */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->left;
}
case 3 /* Right */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->right;
}
case 4 /* Top */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->top;
}
case 5 /* Bottom */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->bottom;
}
case 6 /* Width */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->right -this->left;
}
case 7 /* Height */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->bottom -this->top;
}
case 8 /* LoopDuration */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->duration());;
}
case 9 /* CurrentTime */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->progress)); return javaOrdered1 *this->duration(); }());
}
default: {throw (JavaTemps(), IllegalArgumentException(property));
}

        }       
        
    
}


    auto GDRectanglePath::toggle() -> void{
this->clockwise= !this->clockwise;
    
}


    auto GDRectanglePath::set(std::string property, double value) -> void{



        switch ((JavaTemps(), JavaString::switchIndex(property, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"SetLeft", "SetRight", "SetTop", "SetBottom", "SetHorizontalEdgeDuration", "SetVerticalEdgeDuration"}; return labels; }))) {
            case 0 /* SetLeft */: {this->left= value;
    
break;

                    
}
case 1 /* SetRight */: {this->right= value;
    
break;

                    
}
case 2 /* SetTop */: {this->top= value;
    
break;

                    
}
case 3 /* SetBottom */: {this->bottom= value;
    
break;

                    
}
case 4 /* SetHorizontalEdgeDuration */: {(JavaTemps(), this->horizontal= javaFresh(Math::max(0.001, javaRaw(value))));
    
break;

                    
}
case 5 /* SetVerticalEdgeDuration */: {(JavaTemps(), this->vertical= javaFresh(Math::max(0.001, javaRaw(value))));
    
break;

                    
}
default: {throw (JavaTemps(), IllegalArgumentException(property));
}

        }       
        
    
}


    auto GDRectanglePath::ease(double t) -> double{

                        if((JavaTemps(), JavaObjects::equals("easeInOutSine", javaRaw(this->easing))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((1 -Math::cos(Math::PI *t)) *0.5);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("easeInOutBack", javaRaw(this->easing))))
                        
                                    {
                                    
    double s = 1.70158 *1.525;;
    

    double x = t < 0.5
                        ?
                                2 *t
                                :

                            2 *t -2;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return t < 0.5
                        ?
                                x *x *((s +1) *x -s) /2
                                :

                            (x *x *((s +1) *x +s) +2) /2;;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("easeInOutQuad", javaRaw(this->easing))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return t < 0.5
                        ?
                                2 *t *t
                                :

                            1 -2 *(1 -t) *(1 -t);;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return t;
}


                //@Throws(Exception.constructor)
            
    auto GDRectanglePath::step(GDGameLayer* layer, int64_t millis) -> void{

                        if(this == GDRectanglePath::EMPTY)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t dx = (JavaTemps(), javaHere(layer)->getXP() -this->previousX);;
    

    int32_t dy = (JavaTemps(), javaHere(layer)->getYP() -this->previousY);;
    
this->left += dx;
    
this->right += dx;
    
this->top += dy;
    
this->bottom += dy;
    

    double time = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->duration())); return javaOrdered1 *this->progress; }());;
    

    int32_t edge = (JavaTemps(), this->edge());;
    

    double x = this->left;;
    

    double y = this->top;;
    

    double width = this->right -this->left;;
    

    double height = this->bottom -this->top;;
    



        switch (edge) {
            case 0: {(JavaTemps(), x += width *this->ease(JavaTemps().keep(time /javaDivisor(javaRaw(this->horizontal)))));
    
break;

                    
}
case 1: {x= this->right;
    
(JavaTemps(), y += height *this->ease(JavaTemps().keep((time -this->horizontal) /javaDivisor(javaRaw(this->vertical)))));
    
break;

                    
}
case 2: {y= this->bottom;
    
(JavaTemps(), x= [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->right)); return javaOrdered1 -width *this->ease(JavaTemps().keep((time -this->horizontal -this->vertical) /javaDivisor(javaRaw(this->horizontal)))); }());
    
break;

                    
}
case 3: {(JavaTemps(), y= [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->bottom)); return javaOrdered1 -height *this->ease(JavaTemps().keep((time -2 *this->horizontal -this->vertical) /javaDivisor(javaRaw(this->vertical)))); }());
    
break;

                    
}
default: {throw (JavaTemps(), IllegalStateException());
}

        }       
        
    
(JavaTemps(), this->previousX= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(x)))));
    
(JavaTemps(), this->previousY= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(y)))));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setX(javaRaw(this->previousX)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setY(javaRaw(this->previousY)));
    
(JavaTemps(), javaHere(layer)->updatePosition());
    
(JavaTemps(), [&]() -> decltype(auto) { auto javaBefore = this->progress; auto&& javaValue = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered((this->clockwise
                        ?
                                1
                                :

                             -1) *millis); return javaOrdered1_1 /javaDivisor(JavaTemps().keep((1000 *this->duration()))); }())); this->progress = javaBefore; return this->progress += javaValue; }());
    
(JavaTemps(), this->progress -= Math::floor(javaRaw(this->progress)));
    
}


    auto GDRectanglePath::javaFields() -> void{
this->easing= "";
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDRECTANGLEPATH_CPP
