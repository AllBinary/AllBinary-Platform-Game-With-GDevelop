
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDCURVEPATH_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDCURVEPATH_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDCurvePath.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Character.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Double.h"
        
#include <java/util/ArrayList.h>

      
#include <java/util/HashMap.h>

      
#include <java/util/WeakHashMap.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Track.h"
//#include "org/allbinary/game/canvas/Motion.h"
// Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 

GDCurvePath::GDCurvePath() : GDCurvePath(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDCurvePath::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDCurvePath::GDCurvePath(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDCurvePath::Track::Track() : Track(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDCurvePath::Track::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDCurvePath::Track::Track(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDCurvePath::Track::add(double x, double y) -> void{

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->points))))
                        
                                    {
                                    (JavaTemps(), this->length += Math::hypot(x -this->x, y -this->y));
    

                                    }
                                
this->x= x;
    
this->y= y;
    
(JavaTemps(), javaHere(this->points)->add(JavaTemps().keep((JavaArray<double>{x,y,javaRaw(this->length)}))));
    
}


    auto GDCurvePath::Track::cubic(double a, double b, double c, double d, double e, double f) -> void{

    double startX = this->x;;
    

    double startY = this->y;;
    



        
                        for (
    int32_t i = 1;i <= 48; i++)
        {

    double t = i /48.0;;
    

    double u = 1 -t;;
    
(JavaTemps(), this->add(u *u *u *startX +3 *u *u *t *a +3 *u *t *t *c +t *t *t *e, u *u *u *startY +3 *u *u *t *b +3 *u *t *t *d +t *t *t *f));
    
}

this->cx= c;
    
this->cy= d;
    
}


    auto GDCurvePath::Track::parse(std::string svg) -> void{

    int32_t index = 0;;
    

    char mode = 'M';;
    

    JavaArray<double> values = (JavaTemps(), JavaArray<double>(6));;
    

    int32_t count = 0;;
    

        while((JavaTemps(), index < JavaString::length(svg)))
        {

    char first = (JavaTemps(), JavaString::charAt(svg, index));;
    

                        if((JavaTemps(), Character::isWhitespace(first) || first == ','))
                        
                                    {
                                    index++;
    


                        continue;
                    

                                    }
                                

                        if((JavaTemps(), Character::isLetter(first)))
                        
                                    {
                                    mode= first;
    
index++;
    

                        if(mode == 'z' || mode == 'Z')
                        
                                    {
                                    (JavaTemps(), this->add(javaTemps([&] { return javaHere(this->points)->get(int32_t(0))[0]; }), javaTemps([&] { return javaHere(this->points)->get(int32_t(0))[1]; })));
    

                                    }
                                


                        continue;
                    

                                    }
                                

    int32_t start = index;;
    

                        if(first == '-' || first == '+')
                        
                                    {
                                    index++;
    

                                    }
                                

        while((JavaTemps(), index < JavaString::length(svg) && Character::isDigit(JavaTemps().keep(JavaString::charAt(svg, index)))))
        {
index++;
    
}


                        if((JavaTemps(), index < JavaString::length(svg) && JavaString::charAt(svg, index) == '.'))
                        
                                    {
                                    index++;
    

        while((JavaTemps(), index < JavaString::length(svg) && Character::isDigit(JavaTemps().keep(JavaString::charAt(svg, index)))))
        {
index++;
    
}


                                    }
                                

    double base = (JavaTemps(), Character::isLowerCase(mode)
                        ?
                                (count % 2 == 0
                        ?
                                javaRaw(this->x)
                                :

                            javaRaw(this->y))
                                :

                            0);;
    
(JavaTemps(), values[count++]= javaFresh(base +Double.parseDouble(JavaTemps().keep(JavaString::substring(svg, start, index)))));
    



        switch ((JavaTemps(), Character::toUpperCase(mode))) {
            case 'M':  case 'L': {
                        if(count == 2)
                        
                                    {
                                    (JavaTemps(), this->add(JavaTemps().keep(values[0]), JavaTemps().keep(values[1])));
    
count= 0;
    

                                    }
                                
break;

                    
}
case 'C': {
                        if(count == 6)
                        
                                    {
                                    (JavaTemps(), this->cubic(JavaTemps().keep(values[0]), JavaTemps().keep(values[1]), JavaTemps().keep(values[2]), JavaTemps().keep(values[3]), JavaTemps().keep(values[4]), JavaTemps().keep(values[5])));
    
count= 0;
    

                                    }
                                
break;

                    
}
case 'S': {
                        if(count == 4)
                        
                                    {
                                    (JavaTemps(), this->cubic(2 *this->x -this->cx, 2 *this->y -this->cy, JavaTemps().keep(values[0]), JavaTemps().keep(values[1]), JavaTemps().keep(values[2]), JavaTemps().keep(values[3])));
    
count= 0;
    

                                    }
                                
break;

                    
}
default: {throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Unsupported SVG command ") +JavaString::valueOf(mode))));
}

        }       
        
    
}


                        if(count != 0 || this->length == 0)
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException("Incomplete SVG path"));

                                    }
                                
}


    auto GDCurvePath::Track::javaFields() -> void{
(JavaTemps(), this->points= javaFresh(JavaNew<ArrayList<JavaArray<double>>>().get()));
    
}


GDCurvePath::Motion::Motion(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDCurvePath::Motion::Motion(Track* track, GDGameLayer* layer, bool repeat) : Motion(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(javaRaw(track), layer, repeat));
        }
        
auto GDCurvePath::Motion::javaConstruct(Track* track, GDGameLayer* layer, bool repeat) -> void
            {
this->track= track;
    
(JavaTemps(), this->x= javaFresh(javaHere(layer)->getXP() -javaHere(JavaTemps().keep(javaHere(track)->points))->get(int32_t(0))[0]));
    
(JavaTemps(), this->y= javaFresh(javaHere(layer)->getYP() -javaHere(JavaTemps().keep(javaHere(track)->points))->get(int32_t(0))[1]));
    
this->repeat= repeat;
    
}


    auto GDCurvePath::create(std::string name, std::string svg) -> void{

    JavaFin<Track*> track = (JavaTemps(), javaFresh(JavaNew<Track>().get()));;
    
(JavaTemps(), javaHere(track)->parse(svg));
    
(JavaTemps(), javaHere(this->paths)->put(name, javaRaw(track)));
    
}


    auto GDCurvePath::endpoint(std::string name, bool horizontal) -> double{

                        if((JavaTemps(), !javaHere(this->paths)->containsKey(name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    JavaFin<Track*> track = (JavaTemps(), javaFresh(javaHere(this->paths)->get(name)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(horizontal
                        ?
                                javaRaw(javaHere(track)->x)
                                :

                            javaRaw(javaHere(track)->y));;
}


    auto GDCurvePath::scale(std::string name, double x, double y) -> void{

    JavaFin<Track*> result = (JavaTemps(), javaFresh(JavaNew<Track>().get()));;
    

                        for (JavaArray<double> point : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->paths)->get(name)))->points)); }))
                            {
(JavaTemps(), result->add(JavaTemps().keep(x *point[0]), JavaTemps().keep(y *point[1])));
    
}

(JavaTemps(), javaHere(this->paths)->put(name, javaRaw(result)));
    
}


    auto GDCurvePath::assign(GDGameLayer* owner, std::string name, bool repeat) -> void{
(JavaTemps(), javaHere(this->motions)->put(owner, JavaTemps().keep(JavaNew<Motion>(JavaTemps().keep(javaHere(this->paths)->get(name)), owner, repeat).get())));
    
}


    auto GDCurvePath::position(GDGameLayer* owner, double offset) -> void{

                        if((JavaTemps(), javaHere(this->motions)->containsKey(owner)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->motions)->get(owner)))->offset= offset);
    

                                    }
                                
}


    auto GDCurvePath::accelerate(GDGameLayer* owner, double target, double amount) -> void{

                        if((JavaTemps(), !javaHere(this->motions)->containsKey(owner)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Motion*> motion = (JavaTemps(), javaFresh(javaHere(this->motions)->get(owner)));;
    
(JavaTemps(), motion->target= target);
    
(JavaTemps(), motion->acceleration= javaFresh(Math::abs(amount)));
    
}


    auto GDCurvePath::speed(GDGameLayer* owner) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->motions)->containsKey(owner)
                        ?
                                javaRaw(javaHere(JavaTemps().keep(javaHere(this->motions)->get(owner)))->speed_)
                                :

                            0);;
}


    auto GDCurvePath::angle(GDGameLayer* owner) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->motions)->containsKey(owner)
                        ?
                                javaRaw(javaHere(JavaTemps().keep(javaHere(this->motions)->get(owner)))->angle_)
                                :

                            0);;
}


                //@Throws(Exception.constructor)
            
    auto GDCurvePath::step(GDGameLayer* layer, int64_t delta) -> void{

                        if((JavaTemps(), !javaHere(this->motions)->containsKey(layer)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Motion*> motion = (JavaTemps(), javaFresh(javaHere(this->motions)->get(layer)));;
    

    double change = (JavaTemps(), motion->acceleration *delta /1000.0);;
    
(JavaTemps(), motion->speed_ += javaAdded(JavaTemps().keep(Math::max( -change, JavaTemps().keep(Math::min(change, JavaTemps().keep(motion->target -motion->speed_)))))));
    

    JavaFin<Track*> track = (JavaTemps(), javaFresh(motion->track));;
    
(JavaTemps(), motion->offset += javaAdded(JavaTemps().keep(motion->speed_ *delta /1000.0)));
    

                        if((JavaTemps(), motion->repeat))
                        
                                    {
                                    (JavaTemps(), motion->offset -= Math::floor(JavaTemps().keep(motion->offset /javaDivisor(JavaTemps().keep(javaHere(track)->length)))) *javaHere(track)->length);
    

                                    }
                                
                        else {
                            (JavaTemps(), motion->offset= javaFresh(Math::max(int32_t(0), JavaTemps().keep(Math::min(JavaTemps().keep(javaHere(track)->length), JavaTemps().keep(motion->offset))))));
    

                        }
                            

    int32_t high = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(track)->points))->size() -1);;
    

    int32_t low = 0;;
    

        while(high -low > 1)
        {

    int32_t middle = (high +low) /2;;
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(track)->points))->get(middle)[2] < motion->offset))
                        
                                    {
                                    low= middle;
    

                                    }
                                
                        else {
                            high= middle;
    

                        }
                            
}


    JavaArray<double> a = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(track)->points))->get(low));;
    

    JavaArray<double> b = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(track)->points))->get(high));;
    

    double t = (JavaTemps(), (motion->offset -a[2]) /javaDivisor(JavaTemps().keep(Math::max(0.000001, JavaTemps().keep(b[2] -a[2])))));;
    
(JavaTemps(), motion->angle_= javaFresh(Math::toDegrees(JavaTemps().keep(Math::atan2(JavaTemps().keep(b[1] -a[1]), JavaTemps().keep(b[0] -a[0])))) +(motion->speed_ < 0
                        ?
                                180
                                :

                            0)));
    

                        if((JavaTemps(), motion->angle_ < 0))
                        
                                    {
                                    (JavaTemps(), motion->angle_ += javaAdded(360));
    

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setX(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(motion->x +a[0] +(b[0] -a[0]) *t)))))));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setY(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(motion->y +a[1] +(b[1] -a[1]) *t)))))));
    
(JavaTemps(), javaHere(layer)->updatePosition());
    
}


    auto GDCurvePath::javaFields() -> void{
(JavaTemps(), this->paths= javaFresh(JavaNew<HashMap<std::string, Track*>>().get()));
    
(JavaTemps(), this->motions= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, Motion*>>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDCURVEPATH_CPP
