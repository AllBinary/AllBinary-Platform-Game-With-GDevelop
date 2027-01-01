
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDSWTRICHTEXT_CPP
        #define ORG_ALLBINARY_GAME_INIT_GDSWTRICHTEXT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/init/GDSwtRichText.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Float.h"
        
#include <java/awt/BasicStroke.h>

      
#include <java/awt/AwtColor.h>

      
#include <java/awt/AwtFont.h>

      
#include <java/awt/Graphics2D.h>

      
#include <java/awt/RenderingHints.h>

      
#include <java/awt/AwtShape.h>

      
#include <java/awt/font/FontRenderContext.h>

      
#include <java/awt/font/LineBreakMeasurer.h>

      
#include <java/awt/font/TextAttribute.h>

      
#include <java/awt/font/TextLayout.h>

      
#include <java/awt/geom/AffineTransform.h>

      
#include <java/awt/image/BufferedImage.h>

      
#include <java/awt/image/DataBufferInt.h>

      
#include <java/text/AttributedString.h>

      
#include <java/util/ArrayList.h>

      
#include <java/util/Locale.h>

      
#include <java/util/Objects.h>

      
#include <java/util/WeakHashMap.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layer/GDRichText.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/init/Frame.h"
//#include "org/allbinary/game/init/Span.h"
#if __has_include("org/allbinary/game/init/StringBuilder.h")
#include "org/allbinary/game/init/StringBuilder.h"
#elif __has_include("StringBuilder.h")
#include "StringBuilder.h"
#endif
//#include "org/allbinary/game/init/Line.h"
// Lay out styled labels into transparent pixels for the existing game graphics surface. 

GDSwtRichText::GDSwtRichText() : GDSwtRichText(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDSwtRichText::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<GDRichText::Renderer>{this});
        (JavaTemps(), this->javaFields());
        }
        
GDSwtRichText::GDSwtRichText(JavaBlank javaBlank) : GDRichText::Renderer(javaBlank) {
            (void) javaBlank;
        }

        auto GDSwtRichText::CONTEXT_owner() -> JavaVar<FontRenderContext*>& { static JavaOnce<JavaVar<FontRenderContext*>> value; return value.get([](JavaVar<FontRenderContext*>& made) { made = (JavaTemps(), javaFresh(JavaNew<FontRenderContext>(JavaTemps().keep(JavaNew<AffineTransform>().get()), true, true).get())); }); }
/*final*/JavaFin<FontRenderContext*> GDSwtRichText::CONTEXT = std::move(GDSwtRichText::CONTEXT_owner());

GDSwtRichText::Span::Span(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDSwtRichText::Span::Span(GDRichText* base) : Span(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(base));
        }
        
auto GDSwtRichText::Span::javaConstruct(GDRichText* base) -> void
            {
(JavaTemps(), this->size= javaFresh(javaHere(base)->size));
    
(JavaTemps(), this->color_= javaFresh(javaHere(base)->color));
    
(JavaTemps(), this->outline= javaFresh(javaHere(base)->outlineWidth > 0
                        ?
                                javaRaw(javaHere(base)->outline)
                                :

                             -1));
    
(JavaTemps(), this->shadow= javaFresh(javaHere(base)->shadow
                        ?
                                javaRaw(javaHere(base)->shadowColor)
                                :

                             -1));
    
(JavaTemps(), this->family= javaFresh(javaHere(base)->family));
    
}


GDSwtRichText::Span::Span(Span* source) : Span(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(source));
        }
        
auto GDSwtRichText::Span::javaConstruct(Span* source) -> void
            {
(JavaTemps(), this->style= javaFresh(javaHere(source)->style));
    
(JavaTemps(), this->size= javaFresh(javaHere(source)->size));
    
(JavaTemps(), this->family= javaFresh(javaHere(source)->family));
    
(JavaTemps(), this->color_= javaFresh(javaHere(source)->color_));
    
(JavaTemps(), this->spacing= javaFresh(javaHere(source)->spacing));
    
(JavaTemps(), this->outline= javaFresh(javaHere(source)->outline));
    
(JavaTemps(), this->shadow= javaFresh(javaHere(source)->shadow));
    
}


    auto GDSwtRichText::Span::color(std::string value) -> int32_t{



        switch ((JavaTemps(), JavaString::switchIndex(JavaTemps().keep(JavaString::toLowerCase(javaRaw(value), javaRaw(Locale::ROOT))), []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"red", "blue", "green", "yellow", "white", "black"}; return labels; }))) {
            case 0 /* red */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0xff0000;
}
case 1 /* blue */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0x0000ff;
}
case 2 /* green */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0x008000;
}
case 3 /* yellow */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0xffff00;
}
case 4 /* white */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0xffffff;
}
case 5 /* black */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDRichText::rgb(javaRaw(value)));;
}

        }       
        
    
}


    auto GDSwtRichText::Span::apply(std::string tag) -> bool{

    int32_t equal = (JavaTemps(), JavaString::indexOf(tag, '='));;
    

    std::string token = (JavaTemps(), equal < 0
                        ?
                                tag
                                :

                            JavaString::substring(tag, int32_t(0), equal));;
    

    std::string value = (JavaTemps(), JavaString::substring(tag, equal +1));;
    

        try {
            


        switch ((JavaTemps(), JavaString::switchIndex(token, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"b", "i", "color", "outline", "shadow", "font", "size", "spacing"}; return labels; }))) {
            case 0 /* b */: {this->style |= AwtFont::BOLD;
    
break;

                    
}
case 1 /* i */: {this->style |= AwtFont::ITALIC;
    
break;

                    
}
case 2 /* color */: {(JavaTemps(), this->color_= javaFresh(Span::color(javaRaw(value))));
    
break;

                    
}
case 3 /* outline */: {(JavaTemps(), this->outline= javaFresh(Span::color(javaRaw(value))));
    
break;

                    
}
case 4 /* shadow */: {(JavaTemps(), this->shadow= javaFresh(Span::color(javaRaw(value))));
    
break;

                    
}
case 5 /* font */: {(JavaTemps(), this->family= javaFresh(JavaString::equalsIgnoreCase("times", javaRaw(value))
                        ?
                                "Serif"
                                :

                            javaRaw(value)));
    
break;

                    
}
case 6 /* size */: {(JavaTemps(), this->size= javaFresh(Math::min(512, JavaTemps().keep(Math::max(1, JavaTemps().keep(Integer.parseInt(javaRaw(value))))))));
    
break;

                    
}
case 7 /* spacing */: {(JavaTemps(), this->spacing= javaFresh(Float.parseFloat(javaRaw(value)) /javaDivisor(JavaTemps().keep(Math::max(1, javaRaw(this->size))))));
    
break;

                    
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

        }       
        
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                //: 
} catch(IllegalArgumentException& invalid_javaThrown)
            { const auto invalid_javaHeld = javaCaught(invalid_javaThrown); IllegalArgumentException& invalid = *invalid_javaHeld.get(); (void) invalid;



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

}


    auto GDSwtRichText::Span::attribute(AttributedString* text) -> void{

    JavaFin<AwtFont*> font = (JavaTemps(), javaFresh(JavaNew<AwtFont>(javaRaw(this->family), javaRaw(this->style), javaRaw(this->size)).get()));;
    
(JavaTemps(), javaHere(text)->addAttribute(javaRaw(TextAttribute::FAMILY), JavaTemps().keep(font->getFamily()), javaRaw(this->begin), javaRaw(this->end)));
    
(JavaTemps(), javaHere(text)->addAttribute(javaRaw(TextAttribute::SIZE), static_cast<float>(javaRaw(this->size)), javaRaw(this->begin), javaRaw(this->end)));
    
(JavaTemps(), javaHere(text)->addAttribute(javaRaw(TextAttribute::FOREGROUND), JavaTemps().keep(JavaNew<AwtColor>(javaRaw(this->color_)).get()), javaRaw(this->begin), javaRaw(this->end)));
    

                        if((JavaTemps(), font->isBold()))
                        
                                    {
                                    (JavaTemps(), javaHere(text)->addAttribute(javaRaw(TextAttribute::WEIGHT), javaRaw(TextAttribute::WEIGHT_BOLD), javaRaw(this->begin), javaRaw(this->end)));
    

                                    }
                                

                        if((JavaTemps(), font->isItalic()))
                        
                                    {
                                    (JavaTemps(), javaHere(text)->addAttribute(javaRaw(TextAttribute::POSTURE), javaRaw(TextAttribute::POSTURE_OBLIQUE), javaRaw(this->begin), javaRaw(this->end)));
    

                                    }
                                

                        if(this->spacing != 0)
                        
                                    {
                                    (JavaTemps(), javaHere(text)->addAttribute(javaRaw(TextAttribute::TRACKING), javaRaw(this->spacing), javaRaw(this->begin), javaRaw(this->end)));
    

                                    }
                                
}


GDSwtRichText::Line::Line(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDSwtRichText::Line::Line(TextLayout* layout, int32_t start, int32_t baseline) : Line(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(javaRaw(layout), start, baseline));
        }
        
auto GDSwtRichText::Line::javaConstruct(TextLayout* layout, int32_t start, int32_t baseline) -> void
            {
this->layout= layout;
    
this->start= start;
    
this->baseline= baseline;
    
}


    auto GDSwtRichText::parse(std::string source, GDRichText* base, ArrayList<Span*>* spans) -> std::string{

    JavaFin<ArrayList<Span*>*> stack = (JavaTemps(), javaFresh(JavaNew<ArrayList<Span*>>().get()));;
    

    JavaFin<StringBuilder*> plain = (JavaTemps(), javaFresh(JavaNew<StringBuilder>().get()));;
    

    JavaVar<Span*> current = (JavaTemps(), javaFresh(JavaNew<Span>(base).get()));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < JavaString::length(source)); i++)
        {

    char ch = (JavaTemps(), JavaString::charAt(source, i));;
    

                        if((JavaTemps(), javaHere(base)->markup && ch == '['))
                        
                                    {
                                    
    int32_t end = (JavaTemps(), JavaString::indexOf(source, ']', i +1));;
    

                        if(end > i)
                        
                                    {
                                    
    std::string tag = (JavaTemps(), JavaString::substring(source, i +1, end));;
    

    bool close = (JavaTemps(), JavaString::startsWith(tag, "/") && !JavaString::isEmpty(javaRaw(stack)));;
    

    JavaFin<Span*> next = (JavaTemps(), javaFresh(close
                        ?
                                JavaNew<Span>(JavaTemps().keep(stack->get(JavaTemps().keep(stack->size() -1)))).get()
                                :

                            JavaNew<Span>(javaRaw(current)).get()));;
    

                        if((JavaTemps(), close || javaHere(next)->apply(tag)))
                        
                                    {
                                    (JavaTemps(), current->end= javaFresh(JavaString::length(javaRaw(plain))));
    

                        if((JavaTemps(), current->end > current->begin))
                        
                                    {
                                    (JavaTemps(), javaHere(spans)->add(javaRaw(current)));
    

                                    }
                                

                        if(close)
                        
                                    {
                                    (JavaTemps(), stack->remove(JavaTemps().keep(stack->size() -1)));
    

                                    }
                                
                        else {
                            (JavaTemps(), stack->add(javaRaw(current)));
    

                        }
                            
current= next;
    
(JavaTemps(), current->begin= javaFresh(JavaString::length(javaRaw(plain))));
    
i= end;
    


                        continue;
                    

                                    }
                                

                                    }
                                

                                    }
                                

                        if(ch != '\r')
                        
                                    {
                                    (JavaTemps(), javaHere(plain)->append(ch));
    

                                    }
                                
}

(JavaTemps(), current->end= javaFresh(JavaString::length(javaRaw(plain))));
    

                        if((JavaTemps(), current->end > current->begin))
                        
                                    {
                                    (JavaTemps(), javaHere(spans)->add(javaRaw(current)));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(javaRaw(plain)));;
}


GDSwtRichText::Frame::Frame(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDSwtRichText::Frame::Frame(GDRichText* style, std::string source, int32_t signature) : Frame(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(style, source, signature));
        }
        
auto GDSwtRichText::Frame::javaConstruct(GDRichText* style, std::string source, int32_t signature) -> void
            {
this->source= source;
    
this->signature= signature;
    

    JavaFin<ArrayList<Span*>*> spans = (JavaTemps(), javaFresh(JavaNew<ArrayList<Span*>>().get()));;
    

    std::string plain = (JavaTemps(), GDSwtRichText::parse(source, style, javaRaw(spans)));;
    
(JavaTemps(), javaHere(style)->drawnStyles= javaFresh(javaHere(spans)->size()));
    

    JavaFin<AttributedString*> text = (JavaTemps(), javaFresh(JavaNew<AttributedString>(JavaTemps().keep(JavaString::isEmpty(javaRaw(plain))
                        ?
                                " "
                                :

                            javaRaw(plain))).get()));;
    

                        for (JavaFin<Span*> span : javaRange([&] { return javaIterable(javaRaw(spans)); }))
                            {
(JavaTemps(), span->attribute(javaRaw(text)));
    
}


                        if((JavaTemps(), JavaString::isEmpty(javaRaw(plain))))
                        
                                    {
                                    (JavaTemps(), javaHere(text)->addAttribute(javaRaw(TextAttribute::FONT), JavaTemps().keep(JavaNew<AwtFont>(JavaTemps().keep(javaHere(style)->family), javaRaw(AwtFont::PLAIN), JavaTemps().keep(javaHere(style)->size)).get())));
    

                                    }
                                

    JavaFin<ArrayList<Line*>*> lines = (JavaTemps(), javaFresh(JavaNew<ArrayList<Line*>>().get()));;
    

    JavaFin<LineBreakMeasurer*> measure = (JavaTemps(), javaFresh(JavaNew<LineBreakMeasurer>(JavaTemps().keep(javaHere(text)->getIterator()), javaRaw(GDSwtRichText::CONTEXT)).get()));;
    

    int32_t top = 2;;
    

    int32_t widest = 1;;
    

    int32_t widthLimit = (JavaTemps(), javaHere(style)->wrap > 0
                        ?
                                Math::min(JavaTemps().keep(javaHere(style)->wrap), 4096)
                                :

                            4096);;
    

        while((JavaTemps(), measure->getPosition() < JavaString::length(javaRaw(plain)) && top < 4096))
        {

    int32_t first = (JavaTemps(), measure->getPosition());;
    

                        if((JavaTemps(), JavaString::charAt(javaRaw(plain), first) == '\n'))
                        
                                    {
                                    (JavaTemps(), measure->setPosition(first +1));
    
(JavaTemps(), top += javaHere(style)->size);
    


                        continue;
                    

                                    }
                                

    int32_t next = (JavaTemps(), JavaString::indexOf(javaRaw(plain), '\n', first));;
    

    JavaFin<TextLayout*> layout = (JavaTemps(), javaFresh(measure->nextLayout(widthLimit, JavaTemps().keep(next < 0
                        ?
                                JavaString::length(javaRaw(plain))
                                :

                            javaRaw(next)), false)));;
    
(JavaTemps(), top += javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(JavaTemps().keep(javaHere(layout)->getAscent())))));
    
(JavaTemps(), lines->add(JavaTemps().keep(JavaNew<Line>(javaRaw(layout), first, top).get())));
    
(JavaTemps(), widest= Math::max(widest, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(JavaTemps().keep(javaHere(layout)->getAdvance())))))));
    
(JavaTemps(), top += javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(JavaTemps().keep(javaHere(layout)->getDescent() +javaHere(layout)->getLeading())))));
    

                        if((JavaTemps(), next == measure->getPosition()))
                        
                                    {
                                    (JavaTemps(), measure->setPosition(next +1));
    

                                    }
                                
}

(JavaTemps(), javaHere(style)->drawnLines= javaFresh(lines->size()));
    
(JavaTemps(), this->width= javaFresh(Math::min(4104, JavaTemps().keep((javaHere(style)->wrap > 0
                        ?
                                widthLimit
                                :

                            widest) +8))));
    
(JavaTemps(), this->height= javaFresh(Math::min(4104, top +6)));
    

    JavaFin<BufferedImage*> image = (JavaTemps(), javaFresh(JavaNew<BufferedImage>(javaRaw(this->width), javaRaw(this->height), javaRaw(BufferedImage::TYPE_INT_ARGB)).get()));;
    

    JavaFin<Graphics2D*> g = (JavaTemps(), javaFresh(image->createGraphics()));;
    

        {
        
        auto finallyFunction_N72791 = [&]() {
            (JavaTemps(), g->dispose());
    

        };
        
        struct FinallyGuard_N72791 { decltype(finallyFunction_N72791)& function; bool active; ~FinallyGuard_N72791() noexcept(false) { if (active) function(); } } finallyGuard_N72791{finallyFunction_N72791, true};
        try {
        
        {
            (JavaTemps(), g->setRenderingHint(javaRaw(RenderingHints::KEY_ANTIALIASING), javaRaw(RenderingHints::VALUE_ANTIALIAS_ON)));
    
(JavaTemps(), g->setRenderingHint(javaRaw(RenderingHints::KEY_TEXT_ANTIALIASING), javaRaw(RenderingHints::VALUE_TEXT_ANTIALIAS_ON)));
    

                        for (JavaFin<Line*> line : javaRange([&] { return javaIterable(javaRaw(lines)); }))
                            {

    JavaFin<TextLayout*> layout = (JavaTemps(), javaFresh(line->layout));;
    

    float spare = (JavaTemps(), this->width -8 -javaHere(layout)->getAdvance());;
    

    float x = (JavaTemps(), 2 +(JavaObjects::equals("center", JavaTemps().keep(javaHere(style)->align))
                        ?
                                spare /2
                                :

                            (JavaObjects::equals("right", JavaTemps().keep(javaHere(style)->align))
                        ?
                                spare
                                :

                            0)));;
    

    JavaFin<AffineTransform*> position = (JavaTemps(), javaFresh(AffineTransform::getTranslateInstance(x, JavaTemps().keep(line->baseline))));;
    

                        for (JavaFin<Span*> span : javaRange([&] { return javaIterable(javaRaw(spans)); }))
                            {

                        if((JavaTemps(), span->shadow < 0 && span->outline < 0))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t start = (JavaTemps(), Math::max(int32_t(0), JavaTemps().keep(span->begin -line->start)));;
    

    int32_t end = (JavaTemps(), Math::min(JavaTemps().keep(javaHere(layout)->getCharacterCount()), JavaTemps().keep(span->end -line->start)));;
    

                        if(start >= end)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<AwtShape*> glyphs = (JavaTemps(), javaFresh(javaHere(layout)->getOutline(javaRaw(position))));;
    

    JavaFin<AwtShape*> selection = (JavaTemps(), javaFresh(position->createTransformedShape(JavaTemps().keep(javaHere(layout)->getLogicalHighlightShape(start, end)))));;
    
(JavaTemps(), g->setClip(javaRaw(selection)));
    

                        if((JavaTemps(), span->shadow >= 0))
                        
                                    {
                                    
    int32_t distance = (JavaTemps(), javaHere(style)->markup
                        ?
                                2
                                :

                            javaRaw(javaHere(style)->distance));;
    

    double angle = (JavaTemps(), javaHere(style)->markup
                        ?
                                Math::PI /4
                                :

                            Math::toRadians(JavaTemps().keep(javaHere(style)->direction)));;
    

    JavaFin<AffineTransform*> shadow = (JavaTemps(), javaFresh(AffineTransform::getTranslateInstance(JavaTemps().keep(distance *Math::cos(angle)), JavaTemps().keep(distance *Math::sin(angle)))));;
    
(JavaTemps(), g->setColor(JavaTemps().keep(JavaNew<AwtColor>(JavaTemps().keep(span->shadow)).get())));
    
(JavaTemps(), g->fill(JavaTemps().keep(shadow->createTransformedShape(javaRaw(glyphs)))));
    

                                    }
                                

                        if((JavaTemps(), span->outline >= 0))
                        
                                    {
                                    (JavaTemps(), g->setColor(JavaTemps().keep(JavaNew<AwtColor>(JavaTemps().keep(span->outline)).get())));
    
(JavaTemps(), g->setStroke(JavaTemps().keep(JavaNew<BasicStroke>(JavaTemps().keep(Math::max(1, JavaTemps().keep(javaHere(style)->outlineWidth)) *2.0f)).get())));
    
(JavaTemps(), g->draw(javaRaw(glyphs)));
    

                                    }
                                
(JavaTemps(), g->setClip(
                            nullptr));
    
}

(JavaTemps(), javaHere(layout)->draw(javaRaw(g), x, JavaTemps().keep(line->baseline)));
    
}


        }

        } catch (...) {
            finallyGuard_N72791.active = false;
            (JavaTemps(), finallyFunction_N72791());
            throw;
        }
        }

(JavaTemps(), this->pixels= javaFresh(javaHere(JavaTemps().keep((javaCast<DataBufferInt*>(JavaTemps().keep(javaHere(JavaTemps().keep(image->getRaster()))->getDataBuffer())))))->getData()));
    
}


    auto GDSwtRichText::paint(GDRichText* style, Graphics* graphics, GDGameLayer* layer, int32_t x, int32_t y) -> bool{

    std::string content = (JavaTemps(), javaHere(layer)->Text());;
    

    int32_t signature = (JavaTemps(), Objects::hash(JavaTemps().keep(javaHere(style)->family), JavaTemps().keep(javaHere(style)->align), JavaTemps().keep(javaHere(style)->size), JavaTemps().keep(javaHere(style)->color), JavaTemps().keep(javaHere(style)->wrap), JavaTemps().keep(javaHere(style)->shadow), JavaTemps().keep(javaHere(style)->shadowColor), JavaTemps().keep(javaHere(style)->outline), JavaTemps().keep(javaHere(style)->outlineWidth), JavaTemps().keep(javaHere(style)->distance), JavaTemps().keep(javaHere(style)->direction)));;
    

    JavaVar<Frame*> frame = (JavaTemps(), javaFresh(javaHere(this->cache)->get(style)));;
    

                        if((JavaTemps(), frame == 
                                    nullptr
                                 || frame->signature != signature || !JavaObjects::equals(JavaTemps().keep(frame->source), content)))
                        
                                    {
                                    (JavaTemps(), frame= javaFresh(JavaNew<Frame>(style, content, signature).get()));
    
(JavaTemps(), javaHere(this->cache)->put(style, javaRaw(frame)));
    
(JavaTemps(), javaHere(layer)->setTextGeometry(JavaTemps().keep(frame->width), JavaTemps().keep(frame->height)));
    

                                    }
                                

    int32_t alpha = (JavaTemps(), Math::min(255, JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->opacity)))))));;
    

                        if(alpha > 0)
                        
                                    {
                                    
    JavaArray<int32_t> pixels;;
    

                        if(alpha == 255)
                        
                                    {
                                    (JavaTemps(), pixels= frame->pixels);
    

                                    }
                                
                        else {
                            (JavaTemps(), pixels= JavaArray<int32_t>(JavaTemps().keep(frame->pixels.javaLength())));
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < pixels.javaLength()); i++)
        {

    int32_t rgba = (JavaTemps(), frame->pixels[i]);;
    
(JavaTemps(), pixels[i]= javaFresh(((((rgba>> JavaUnsignedShift() >>24) *alpha) /255)<<24) | (rgba&0xffffff)));
    
}


                        }
                            
(JavaTemps(), javaHere(graphics)->drawRGB(pixels, int32_t(0), JavaTemps().keep(frame->width), x, y, JavaTemps().keep(frame->width), JavaTemps().keep(frame->height), true));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDSwtRichText::javaFields() -> void{
(JavaTemps(), this->cache= javaFresh(JavaNew<WeakHashMap<GDRichText*, Frame*>>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_INIT_GDSWTRICHTEXT_CPP
