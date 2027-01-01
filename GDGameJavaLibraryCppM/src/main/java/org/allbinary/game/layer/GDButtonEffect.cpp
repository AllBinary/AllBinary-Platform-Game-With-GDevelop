
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDBUTTONEFFECT_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDBUTTONEFFECT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDButtonEffect.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Double.h"
        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <javax/microedition/lcdui/Image.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDRichText.h")
#include "org/allbinary/game/layer/GDRichText.h"
#elif __has_include("GDRichText.h")
#include "GDRichText.h"
#endif
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#elif __has_include("GDWorldImage.h")
#include "GDWorldImage.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif
// State transitions for built-in sprite button effects with a single idle frame. 

GDButtonEffect::GDButtonEffect(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDButtonEffect::EMPTY_owner() -> JavaVar<GDButtonEffect*>& { static JavaOnce<JavaVar<GDButtonEffect*>> value; return value.get([](JavaVar<GDButtonEffect*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDButtonEffect>().get())); }); }
/*final*/JavaFin<GDButtonEffect*> GDButtonEffect::EMPTY = std::move(GDButtonEffect::EMPTY_owner());

GDButtonEffect::GDButtonEffect() : GDButtonEffect(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDButtonEffect::javaConstruct() -> void
            {
        (JavaTemps(), this->javaFields());
}


GDButtonEffect::GDButtonEffect(std::string mode, std::string asset, int32_t thickness, std::string outline) : GDButtonEffect(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(mode, asset, thickness, outline));
        }
        
auto GDButtonEffect::javaConstruct(std::string mode, std::string asset, int32_t thickness, std::string outline) -> void
            {
        (JavaTemps(), this->javaFields());
this->mode= mode;
    
this->thickness= thickness;
    

                        if((JavaTemps(), !JavaString::isEmpty(outline)))
                        
                                    {
                                    (JavaTemps(), this->edge= javaFresh(GDRichText::rgb(outline)));
    

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(mode, "ButtonAnimationName") || JavaString::endsWith(mode, "ButtonAngleTween")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Image*> image = (JavaTemps(), javaFresh(GDWorldImage::load(asset)));;
    
(JavaTemps(), this->width= javaFresh(image->getWidth()));
    
(JavaTemps(), this->height= javaFresh(image->getHeight()));
    
(JavaTemps(), this->source= javaFresh(JavaArray<int32_t>(this->width *this->height)));
    
(JavaTemps(), image->getRGB(javaRaw(this->source), int32_t(0), javaRaw(this->width), int32_t(0), int32_t(0), javaRaw(this->width), javaRaw(this->height)));
    
}


    auto GDButtonEffect::target() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->target_;
}


    auto GDButtonEffect::value() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->value_;
}


    auto GDButtonEffect::color() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->color_;
}


    auto GDButtonEffect::ease(double t) -> double{

                        if((JavaTemps(), JavaObjects::equals("easeOutQuad", javaRaw(this->easing))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return t *(2 -t);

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
                                

                        if((JavaTemps(), JavaObjects::equals("easeOutBounce", javaRaw(this->easing))))
                        
                                    {
                                    
                        if(t < 1 /2.75)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 7.5625 *t *t;

                                    }
                                

    double shift = t < 2 /2.75
                        ?
                                1.5
                                :

                            (t < 2.5 /2.75
                        ?
                                2.25
                                :

                            2.625);;
    

    double bump = t -shift /2.75;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 7.5625 *bump *bump +(shift == 1.5
                        ?
                                0.75
                                :

                            (shift == 2.25
                        ?
                                0.9375
                                :

                            0.984375));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return t;
}


                //@Throws(Exception.constructor)
            
    auto GDButtonEffect::update(GDGameLayer* layer, std::string next, std::string requested, int64_t now, std::string easing, int64_t millis) -> void{

    bool changed = (JavaTemps(), !JavaObjects::equals(next, javaRaw(this->state)));;;
    

                        if(changed)
                        
                                    {
                                    (JavaTemps(), this->duration= javaFresh(JavaString::isEmpty(javaRaw(this->state))
                        ?
                                0
                                :

                            millis));
    
this->state= next;
    
this->start= now;
    
this->easing= easing;
    
this->target_= requested;
    

                        if((JavaTemps(), JavaString::endsWith(javaRaw(this->mode), "ButtonAnimationName")))
                        
                                    {
                                    
                        if((JavaTemps(), !JavaString::isEmpty(requested) && javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setAnimation(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->getAnimation(requested)))))
                        
                                    {
                                    (JavaTemps(), javaHere(layer)->resetAnimation());
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(javaRaw(this->mode), "ButtonColorTintTween")))
                        
                                    {
                                    this->fromColor= this->color_;
    
(JavaTemps(), this->toColor= javaFresh(GDRichText::rgb(requested)));
    

                                    }
                                
                             else 
                        if((JavaTemps(), !JavaString::endsWith(javaRaw(this->mode), "ButtonObjectEffects")))
                        
                                    {
                                    this->from= this->value_;
    
(JavaTemps(), this->to= javaFresh(Double.parseDouble(requested)));
    

                                    }
                                

                                    }
                                
                             else 
                        if(this->duration == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int64_t elapsed = (JavaTemps(), Math::max(int32_t(0), now -this->start));;
    

                        if(elapsed >= this->duration)
                        
                                    {
                                    this->duration= 0;
    

                                    }
                                

    double progress = (JavaTemps(), this->duration == 0
                        ?
                                1
                                :

                            this->ease(JavaTemps().keep(static_cast<double>(elapsed) /javaDivisor(javaRaw(this->duration)))));;
    
this->value_= this->from +(this->to -this->from) *progress;
    

                        if((JavaTemps(), JavaString::endsWith(javaRaw(this->mode), "ButtonAngleTween")))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setAngle(JavaTemps().keep(javaNumberCast<int16_t>(JavaTemps().keep(Math::round(javaRaw(this->value_))))), layer));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(javaRaw(this->mode), "ButtonScaleTween")))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleX= static_cast<float>(javaRaw(this->value_)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleY= static_cast<float>(javaRaw(this->value_)));
    

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(javaRaw(this->mode), "ButtonColorTintTween")))
                        
                                    {
                                    this->color_= 0;
    



        
                        for (
    int32_t shift = 0;shift <= 16; shift += 8)
        {

    int32_t a = (JavaTemps(), (this->fromColor>> JavaUnsignedShift() >>shift)&255);;
    

    int32_t b = (JavaTemps(), (this->toColor>> JavaUnsignedShift() >>shift)&255);;
    
(JavaTemps(), this->color_ |= javaNumberCast<int32_t>(JavaTemps().keep(Math::round(a +(b -a) *progress)))<<javaDistance(shift));
    
}


                                    }
                                
(JavaTemps(), this->rasterize(layer));
    
}


    auto GDButtonEffect::rasterize(GDGameLayer* layer) -> void{

                        if((JavaTemps(), this->source.javaLength() == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    bool scale = (JavaTemps(), JavaString::endsWith(javaRaw(this->mode), "ButtonScaleTween"));;
    
(JavaTemps(), this->drawWidth= javaFresh(Math::max(1, JavaTemps().keep(scale
                        ?
                                javaNumberCast<int32_t>(JavaTemps().keep(Math::round(this->width *this->value_)))
                                :

                            javaRaw(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width)))));
    
(JavaTemps(), this->drawHeight= javaFresh(Math::max(1, JavaTemps().keep(scale
                        ?
                                javaNumberCast<int32_t>(JavaTemps().keep(Math::round(this->height *this->value_)))
                                :

                            javaRaw(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height)))));
    

    int32_t count = this->drawWidth *this->drawHeight;;
    

                        if((JavaTemps(), this->output.javaLength() < count))
                        
                                    {
                                    (JavaTemps(), this->output= javaFresh(JavaArray<int32_t>(count)));
    

                                    }
                                

    bool grey = (JavaTemps(), JavaObjects::equals("BlackAndWhite", javaRaw(this->target_)));;
    

    double brightness = (JavaTemps(), JavaString::endsWith(javaRaw(this->mode), "ButtonObjectEffectTween")
                        ?
                                javaRaw(this->value_)
                                :

                            1);;
    

    double red = (this->color_>>16&255) *brightness /255;;
    

    double green = (this->color_>>8&255) *brightness /255;;
    

    double blue = (this->color_&255) *brightness /255;;
    



        
                        for (
    int32_t y = 0;y < this->drawHeight; y++)
        {

    int32_t row = (JavaTemps(), (y *this->height /javaDivisor(javaRaw(this->drawHeight))) *this->width);;
    



        
                        for (
    int32_t x = 0;x < this->drawWidth; x++)
        {

    int32_t px = (JavaTemps(), this->source[row +x *this->width /javaDivisor(javaRaw(this->drawWidth))]);;
    

    int32_t r = (JavaTemps(), Math::min(255, javaNumberCast<int32_t>(((px>>16&255) *red))));;
    

    int32_t g = (JavaTemps(), Math::min(255, javaNumberCast<int32_t>(((px>>8&255) *green))));;
    

    int32_t b = (JavaTemps(), Math::min(255, javaNumberCast<int32_t>(((px&255) *blue))));;
    

    int32_t rgb = grey
                        ?
                                ((r *299 +g *587 +b *114) /1000) *0x010101
                                :

                            r<<16 | g<<8 | b;;
    
(JavaTemps(), this->output[y *this->drawWidth +x]= (px&(-16777216 /*0xff000000*/)) | rgb);
    
}

}

(JavaTemps(), this->outlined= javaFresh(JavaObjects::equals("Outline", javaRaw(this->target_))));
    

                        if(this->outlined)
                        
                                    {
                                    
                        if((JavaTemps(), this->outline.javaLength() != count))
                        
                                    {
                                    (JavaTemps(), this->outline= javaFresh(JavaArray<int32_t>(count)));
    

                                    }
                                



        
                        for (
    int32_t i = 0;i < count; i++)
        {
(JavaTemps(), this->outline[i]= javaFresh((this->output[i]&(-16777216 /*0xff000000*/)) | this->edge));
    
}


                                    }
                                
}


    auto GDButtonEffect::paint(Graphics* graphics, int32_t x, int32_t y) -> bool{

                        if((JavaTemps(), this->output.javaLength() == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if(this->outlined)
                        
                                    {
                                    


        
                        for (
    int32_t step = 0;step < 16; step++)
        {

    int32_t dx = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->thickness *Math::cos(step *Math::PI /8))))));;
    

    int32_t dy = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->thickness *Math::sin(step *Math::PI /8))))));;
    
(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->outline), int32_t(0), javaRaw(this->drawWidth), x +dx, y +dy, javaRaw(this->drawWidth), javaRaw(this->drawHeight), true));
    
}


                                    }
                                
(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->output), int32_t(0), javaRaw(this->drawWidth), x, y, javaRaw(this->drawWidth), javaRaw(this->drawHeight), true));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDButtonEffect::javaFields() -> void{
this->mode= "";
    
this->state= "";
    
this->target_= "";
    
this->easing= "";
    
this->color_= 0xffffff;
    
(JavaTemps(), this->source= javaFresh(JavaArray<int32_t>(0)));
    
(JavaTemps(), this->output= javaFresh(JavaArray<int32_t>(0)));
    
(JavaTemps(), this->outline= javaFresh(JavaArray<int32_t>(0)));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDBUTTONEFFECT_CPP
