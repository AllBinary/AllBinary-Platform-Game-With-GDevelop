
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDRECOLORIZER_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDRECOLORIZER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDRecolorizer.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/JavaStringRegex.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/HashMap.h>

      
#include <javax/microedition/lcdui/Image.h>

      
#include <org/allbinary/game/layer/GDWorldImage.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Rule.h"
//#include "org/allbinary/game/canvas/Hsl.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionOperands.h")
#include "org/allbinary/game/canvas/GDInstructionOperands.h"
#elif __has_include("GDInstructionOperands.h")
#include "GDInstructionOperands.h"
#endif
// Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 

GDRecolorizer::GDRecolorizer(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDRecolorizer::EMPTY_owner() -> JavaVar<GDRecolorizer*>& { static JavaOnce<JavaVar<GDRecolorizer*>> value; return value.get([](JavaVar<GDRecolorizer*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDRecolorizer>().get())); }); }
/*final*/JavaFin<GDRecolorizer*> GDRecolorizer::EMPTY = std::move(GDRecolorizer::EMPTY_owner());

GDRecolorizer::GDRecolorizer() : GDRecolorizer(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDRecolorizer::javaConstruct() -> void
            {
        (JavaTemps(), this->javaFields());
(JavaTemps(), this->rules= javaFresh(JavaArray<Rule*>(0)));
    
(JavaTemps(), this->sources= javaFresh(JavaArray<JavaArray<GDWorldImage*>>(0, JavaTemps().keep(JavaArray<GDWorldImage*>(0)))));
    
}


GDRecolorizer::GDRecolorizer(GDRecolorizer* previous, JavaArray<JavaArray<GDWorldImage*>> sources, Rule* rule) : GDRecolorizer(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(previous, sources, rule));
        }
        
auto GDRecolorizer::javaConstruct(GDRecolorizer* previous, JavaArray<JavaArray<GDWorldImage*>> sources, Rule* rule) -> void
            {
        (JavaTemps(), this->javaFields());
this->sources= sources;
    
(JavaTemps(), this->rules= javaFresh(JavaArray<Rule*>(JavaTemps().keep(javaHere(previous)->rules.javaLength() +1))));
    
(JavaTemps(), System.arraycopy(JavaTemps().keep(javaHere(previous)->rules), int32_t(0), javaRaw(this->rules), int32_t(0), JavaTemps().keep(javaHere(previous)->rules.javaLength())));
    
(JavaTemps(), this->rules[javaHere(previous)->rules.javaLength()]= rule);
    
}


GDRecolorizer::Hsl::Hsl(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDRecolorizer::Hsl::Hsl(int32_t color) : Hsl(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(color));
        }
        
auto GDRecolorizer::Hsl::javaConstruct(int32_t color) -> void
            {
(JavaTemps(), this->set(color));
    
}


    auto GDRecolorizer::Hsl::set(int32_t color) -> void{

    double r = (color>>16&255) /255.0;;
    

    double g = (color>>8&255) /255.0;;
    

    double b = (color&255) /255.0;;
    

    double high = (JavaTemps(), Math::max(r, JavaTemps().keep(Math::max(g, b))));;
    

    double low = (JavaTemps(), Math::min(r, JavaTemps().keep(Math::min(g, b))));;
    

    double range = high -low;;
    
this->lightness= (high +low) /2;
    

                        if(range == 0)
                        
                                    {
                                    this->hue= 0;
    
this->saturation= 0;
    

                                    }
                                
                        else {
                            (JavaTemps(), this->saturation= javaFresh(range /javaDivisor((this->lightness > 0.5
                        ?
                                2 -high -low
                                :

                            high +low))));
    

                        if(high == r)
                        
                                    {
                                    (JavaTemps(), this->hue= javaFresh((g -b) /javaDivisor(range) +(g < b
                        ?
                                6
                                :

                            0)));
    

                                    }
                                
                             else 
                        if(high == g)
                        
                                    {
                                    (JavaTemps(), this->hue= javaFresh((b -r) /javaDivisor(range) +2));
    

                                    }
                                
                        else {
                            (JavaTemps(), this->hue= javaFresh((r -g) /javaDivisor(range) +4));
    

                        }
                            
this->hue /= 6;
    

                        }
                            
}


GDRecolorizer::Rule::Rule(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDRecolorizer::Rule::Rule(int32_t from, int32_t to, double hue, double saturation, double lightness) : Rule(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(from, to, hue, saturation, lightness));
        }
        
auto GDRecolorizer::Rule::javaConstruct(int32_t from, int32_t to, double hue, double saturation, double lightness) -> void
            {
(JavaTemps(), this->from= javaFresh(JavaNew<Hsl>(from).get()));
    
(JavaTemps(), this->to= javaFresh(JavaNew<Hsl>(to).get()));
    
(JavaTemps(), this->hueScope= javaFresh(Math::max(int32_t(0), hue /360)));
    
(JavaTemps(), this->saturationScope= javaFresh(Math::max(int32_t(0), saturation /100)));
    
(JavaTemps(), this->lightnessScope= javaFresh(Math::max(int32_t(0), lightness /100)));
    
}


    auto GDRecolorizer::Rule::clamp(double value) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(Math::min(1, javaRaw(value)))));;
}


    auto GDRecolorizer::Rule::wrap(double value) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(value -Math::floor(javaRaw(value)));
}


    auto GDRecolorizer::Rule::matches(Hsl* pixel) -> bool{

    double difference = (JavaTemps(), Rule::wrap(JavaTemps().keep(javaHere(pixel)->hue -javaHere(this->from)->hue +0.5)) -0.5);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((this->hueScope >= 0.5 || Math::abs(difference) <= this->hueScope) && Math::abs(JavaTemps().keep(javaHere(pixel)->saturation -javaHere(this->from)->saturation)) <= this->saturationScope && Math::abs(JavaTemps().keep(javaHere(pixel)->lightness -javaHere(this->from)->lightness)) <= this->lightnessScope);
}


    auto GDRecolorizer::Rule::rgb(Hsl* pixel) -> int32_t{

    double hue = (JavaTemps(), 360 *(javaHere(pixel)->saturation == 0
                        ?
                                javaRaw(javaHere(this->to)->hue)
                                :

                            Rule::wrap(JavaTemps().keep(javaHere(pixel)->hue -javaHere(this->from)->hue +javaHere(this->to)->hue))));;
    

    double saturation = (JavaTemps(), javaHere(pixel)->lightness > 0.999
                        ?
                                javaRaw(javaHere(this->to)->saturation)
                                :

                            Rule::clamp(JavaTemps().keep(javaHere(pixel)->saturation +javaHere(this->to)->saturation -javaHere(this->from)->saturation)));;
    

    double lightness = (JavaTemps(), Rule::clamp(JavaTemps().keep(javaHere(pixel)->lightness +javaHere(this->to)->lightness -javaHere(this->from)->lightness)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(GDInstructionOperands::channel(hue, saturation, lightness, int32_t(0))<<16)); return javaOrdered1_1 | GDInstructionOperands::channel(hue, saturation, lightness, 8)<<8; }())); return javaOrdered1 | GDInstructionOperands::channel(hue, saturation, lightness, 4); }());
}


    auto GDRecolorizer::apply(JavaArray<int32_t> pixels, JavaArray<Rule*> rules) -> void{

    JavaFin<Hsl*> pixel = (JavaTemps(), javaFresh(JavaNew<Hsl>(int32_t(0)).get()));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < pixels.javaLength()); i++)
        {

    int32_t color = (JavaTemps(), pixels[i]);;
    

                        if((JavaTemps(), (color>> JavaUnsignedShift() >>24) == 0))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), javaHere(pixel)->set(color));
    



        
                        for (
    int32_t j = (JavaTemps(), rules.javaLength() -1);j >= 0; j--)
        {

                        if((JavaTemps(), JavaString::matches(JavaTemps().keep(rules[j]), javaRaw(pixel))))
                        
                                    {
                                    (JavaTemps(), pixels[i]= javaFresh((color&(-16777216 /*0xff000000*/)) | javaHere(JavaTemps().keep(rules[j]))->rgb(javaRaw(pixel))));
    
break;

                    

                                    }
                                
}

}

}


    auto GDRecolorizer::frame(int32_t animation, int32_t frame) -> GDWorldImage*{

    JavaArray<GDWorldImage*> frames = (JavaTemps(), this->sources[Math::max(int32_t(0), JavaTemps().keep(Math::min(animation, JavaTemps().keep(this->sources.javaLength() -1))))]);;
    

    JavaFin<GDWorldImage*> source = (JavaTemps(), javaFresh(frames[Math::floorMod(frame, JavaTemps().keep(frames.javaLength()))]));;
    

                        if((JavaTemps(), !javaHere(this->rendered)->containsKey(javaRaw(source))))
                        
                                    {
                                    
    JavaFin<Image*> image = (JavaTemps(), javaFresh(source->getSource()));;
    

    int32_t width = (JavaTemps(), image->getWidth());;
    

    int32_t height = (JavaTemps(), image->getHeight());;
    

    JavaArray<int32_t> pixels = (JavaTemps(), JavaArray<int32_t>(width *height));;
    
(JavaTemps(), image->getRGB(pixels, int32_t(0), width, int32_t(0), int32_t(0), width, height));
    
(JavaTemps(), GDRecolorizer::apply(pixels, javaRaw(this->rules)));
    

    JavaFin<GDWorldImage*> mapped = (JavaTemps(), javaFresh(JavaNew<GDWorldImage>(javaRaw(image)).get()));;
    
(JavaTemps(), mapped->setFrame(pixels));
    
(JavaTemps(), javaHere(this->rendered)->put(javaRaw(source), javaRaw(mapped)));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->rendered)->get(javaRaw(source)));;
}


    auto GDRecolorizer::javaFields() -> void{
(JavaTemps(), this->rendered= javaFresh(JavaNew<HashMap<GDWorldImage*, GDWorldImage*>>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDRECOLORIZER_CPP
