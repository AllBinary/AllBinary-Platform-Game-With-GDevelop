
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDWORLDIMAGE_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDWORLDIMAGE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDWorldImage.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <javax/microedition/lcdui/Image.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/layer/Source.h"
// Unscaled single-frame scene images, projected around the sprite center. 

GDWorldImage::GDWorldImage(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        //@Synchronized

    auto GDWorldImage::setFrame(JavaArray<int32_t> pixels) -> void{
java::lang::Object::MonitorGuard methodMonitor(this);

                        if((JavaTemps(), pixels.javaLength() != this->width *this->height))
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException("Incorrect frame dimensions"));

                                    }
                                

                        if((JavaTemps(), this->original.javaLength() != pixels.javaLength()))
                        
                                    {
                                    (JavaTemps(), this->original= javaFresh(JavaArray<int32_t>(JavaTemps().keep(pixels.javaLength()))));
    

                                    }
                                
(JavaTemps(), System.arraycopy(pixels, int32_t(0), javaRaw(this->original), int32_t(0), JavaTemps().keep(pixels.javaLength())));
    
this->suppliedFrame= true;
    
this->lastAngle=  -1;
    
}


GDWorldImage::Source::Source() : Source(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDWorldImage::Source::javaConstruct() -> void {
        }
        
GDWorldImage::Source::Source(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
                //@Throws(Exception.constructor)
            
    auto GDWorldImage::Source::load(std::string resource) -> Image*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Image::createImage(JavaTemps().keep(JavaString::valueOf("/") +JavaString::valueOf(resource))));;
}

auto GDWorldImage::loader_owner() -> JavaVar<Source*>& { static JavaOnce<JavaVar<Source*>> value; return value.get([](JavaVar<Source*>& made) { made = (JavaTemps(), javaFresh(JavaNew<Source>().get())); }); }
decltype(GDWorldImage::loader) GDWorldImage::loader = std::move(GDWorldImage::loader_owner());

    auto GDWorldImage::install(Source* loader) -> void{
GDWorldImage::loader= loader;
    
}


                //@Throws(Exception.constructor)
            
    auto GDWorldImage::load(std::string resource) -> Image*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(GDWorldImage::loader)->load(resource));;
}


GDWorldImage::GDWorldImage(std::string resource) : GDWorldImage(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(resource));
        }
        
auto GDWorldImage::javaConstruct(std::string resource) -> void
            {
        (JavaTemps(), this->javaFields());
(JavaTemps(), this->source= javaFresh(GDWorldImage::load(resource)));
    
(JavaTemps(), this->width= javaFresh(javaHere(this->source)->getWidth()));
    
(JavaTemps(), this->height= javaFresh(javaHere(this->source)->getHeight()));
    
}


    auto GDWorldImage::getSource() -> Image*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->source;
}


GDWorldImage::GDWorldImage(Image* image) : GDWorldImage(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(image));
        }
        
auto GDWorldImage::javaConstruct(Image* image) -> void
            {
        (JavaTemps(), this->javaFields());
this->source= image;
    
(JavaTemps(), this->width= javaFresh(javaHere(image)->getWidth()));
    
(JavaTemps(), this->height= javaFresh(javaHere(image)->getHeight()));
    
}


    auto GDWorldImage::filter(std::string type, int32_t amount, int32_t color) -> GDWorldImage*{

    JavaArray<int32_t> pixels = (JavaTemps(), JavaArray<int32_t>(this->width *this->height));;
    

    JavaArray<int32_t> result = (JavaTemps(), JavaArray<int32_t>(JavaTemps().keep(pixels.javaLength())));;
    
(JavaTemps(), javaHere(this->source)->getRGB(pixels, int32_t(0), javaRaw(this->width), int32_t(0), int32_t(0), javaRaw(this->width), javaRaw(this->height)));
    

    int32_t size = (JavaTemps(), Math::max(1, JavaTemps().keep(Math::min(amount, JavaTemps().keep(Math::max(javaRaw(this->width), javaRaw(this->height)))))));;
    

    bool pixelate = (JavaTemps(), JavaObjects::equals(type, "Pixelate"));;
    



        
                        for (
    int32_t y = 0;y < this->height; y++)
        {



        
                        for (
    int32_t x = 0;x < this->width; x++)
        {

    int32_t index = y *this->width +x;;
    

                        if(pixelate)
                        
                                    {
                                    
    int32_t sx = (JavaTemps(), Math::min(this->width -1, JavaTemps().keep(x /javaDivisor(size) *size +size /2)));;
    

    int32_t sy = (JavaTemps(), Math::min(this->height -1, JavaTemps().keep(y /javaDivisor(size) *size +size /2)));;
    
(JavaTemps(), result[index]= javaFresh(pixels[sy *this->width +sx]));
    

                                    }
                                
                        else {
                            (JavaTemps(), result[index]= javaFresh(pixels[index]));
    

                        if((JavaTemps(), (pixels[index]>> JavaUnsignedShift() >>24) > 0))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                



        
                        for (
    int32_t row = (JavaTemps(), Math::max(int32_t(0), y -size));(JavaTemps(), row <= Math::min(this->height -1, y +size)); row++)
        {



        
                        for (
    int32_t col = (JavaTemps(), Math::max(int32_t(0), x -size));(JavaTemps(), col <= Math::min(this->width -1, x +size)); col++)
        {

                        if((JavaTemps(), (col -x) *(col -x) +(row -y) *(row -y) <= size *size && (pixels[row *this->width +col]>> JavaUnsignedShift() >>24) > 0))
                        
                                    {
                                    (JavaTemps(), result[index]= color);
    
break;

                    

                                    }
                                
}


                        if((JavaTemps(), result[index] == color))
                        
                                    {
                                    break;

                    

                                    }
                                
}


                        }
                            
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDWorldImage>(JavaTemps().keep(Image::createRGBImage(result, javaRaw(this->width), javaRaw(this->height), true))).get());
}


    auto GDWorldImage::panelCoordinate(int32_t position, int32_t span, int32_t sourceSpan, int32_t start, int32_t end, bool tiled) -> int32_t{

    int32_t first = (JavaTemps(), Math::max(int32_t(0), JavaTemps().keep(Math::min(start, JavaTemps().keep(Math::min(sourceSpan, span))))));;
    

    int32_t last = (JavaTemps(), Math::max(int32_t(0), JavaTemps().keep(Math::min(end, JavaTemps().keep(Math::min(sourceSpan, span) -first)))));;
    

                        if(position < first)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return position;

                                    }
                                

                        if(position >= span -last)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return sourceSpan -(span -position);

                                    }
                                

    int32_t center = sourceSpan -first -last;;
    

                        if(center <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::min(first, sourceSpan -1));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(first +(tiled
                        ?
                                javaRemainder((position -first), center)
                                :

                            (position -first) *center /javaDivisor((span -first -last))));
}


    auto GDWorldImage::panel(Graphics* graphics, int32_t x, int32_t y, int32_t w, int32_t h, JavaArray<int32_t> borders, bool tiled) -> void{

                        if(w <= 0 || h <= 0 || javaNumberCast<int64_t>(w) *h > javaNumberCast<int64_t>(4194304))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->panelWidth != w || this->panelHeight != h || this->panelBorders != borders || this->tiledPanel != tiled)
                        
                                    {
                                    
                        if((JavaTemps(), this->original.javaLength() == 0))
                        
                                    {
                                    (JavaTemps(), this->original= javaFresh(JavaArray<int32_t>(this->width *this->height)));
    
(JavaTemps(), javaHere(this->source)->getRGB(javaRaw(this->original), int32_t(0), javaRaw(this->width), int32_t(0), int32_t(0), javaRaw(this->width), javaRaw(this->height)));
    

                                    }
                                

                        if((JavaTemps(), this->panelPixels.javaLength() != w *h))
                        
                                    {
                                    (JavaTemps(), this->panelPixels= javaFresh(JavaArray<int32_t>(w *h)));
    

                                    }
                                



        
                        for (
    int32_t row = 0;row < h; row++)
        {

    int32_t sy = (JavaTemps(), GDWorldImage::panelCoordinate(row, h, javaRaw(this->height), JavaTemps().keep(borders[1]), JavaTemps().keep(borders[3]), tiled));;
    



        
                        for (
    int32_t col = 0;col < w; col++)
        {

    int32_t sx = (JavaTemps(), GDWorldImage::panelCoordinate(col, w, javaRaw(this->width), JavaTemps().keep(borders[0]), JavaTemps().keep(borders[2]), tiled));;
    
(JavaTemps(), this->panelPixels[row *w +col]= javaFresh(this->original[sy *this->width +sx]));
    
}

}

this->panelWidth= w;
    
this->panelHeight= h;
    
this->panelBorders= borders;
    
this->tiledPanel= tiled;
    

                                    }
                                
(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->panelPixels), int32_t(0), w, x, y, w, h, true));
    
}


    auto GDWorldImage::tileImage(int32_t opacity) -> Image*{

                        if(opacity >= 255)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->source;

                                    }
                                

                        if(this->lastAlpha != opacity)
                        
                                    {
                                    
    JavaArray<int32_t> tinted = (JavaTemps(), JavaArray<int32_t>(this->width *this->height));;
    
(JavaTemps(), javaHere(this->source)->getRGB(tinted, int32_t(0), javaRaw(this->width), int32_t(0), int32_t(0), javaRaw(this->width), javaRaw(this->height)));
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < tinted.javaLength()); i++)
        {

    int32_t alpha = (JavaTemps(), (tinted[i]>> JavaUnsignedShift() >>24) *opacity /255);;
    
(JavaTemps(), tinted[i]= javaFresh((tinted[i]&0xffffff) | (alpha<<24)));
    
}

(JavaTemps(), this->translucent= 
                                                {
                                                    JavaTemps().keep(Image::createRGBImage(tinted, javaRaw(this->width), javaRaw(this->height), true))
                                                });
    
this->lastAlpha= opacity;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->translucent[0]);
}


    auto GDWorldImage::repeatedTile() -> Image*{

                        if((JavaTemps(), this->repeated.javaLength() == 0))
                        
                                    {
                                    
    int32_t width = (JavaTemps(), 256 /javaDivisor(javaRaw(this->width)) *this->width);;
    

    int32_t height = (JavaTemps(), 256 /javaDivisor(javaRaw(this->height)) *this->height);;
    

    JavaArray<int32_t> sourcePixels = (JavaTemps(), JavaArray<int32_t>(this->width *this->height));;
    
(JavaTemps(), javaHere(this->source)->getRGB(sourcePixels, int32_t(0), javaRaw(this->width), int32_t(0), int32_t(0), javaRaw(this->width), javaRaw(this->height)));
    

    JavaArray<int32_t> pixels = (JavaTemps(), JavaArray<int32_t>(width *height));;
    



        
                        for (
    int32_t y = 0;y < height; y++)
        {



        
                        for (
    int32_t x = 0;x < width; x += this->width)
        {
(JavaTemps(), System.arraycopy(sourcePixels, JavaTemps().keep((y % javaDivisor(javaRaw(this->height))) *this->width), pixels, y *width +x, javaRaw(this->width)));
    
}

}

(JavaTemps(), this->repeated= 
                                                {
                                                    JavaTemps().keep(Image::createRGBImage(pixels, width, height, true))
                                                });
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->repeated[0]);
}


    auto GDWorldImage::tile(Graphics* graphics, int32_t x, int32_t y, int32_t w, int32_t h, int32_t offsetX, int32_t offsetY, int32_t opacity) -> void{

                        if(opacity <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    bool repeat = !this->suppliedFrame && opacity >= 255 && this->width > 0 && this->height > 0 && this->width <= 128 && this->height <= 128 && javaNumberCast<int64_t>(w) *h > javaNumberCast<int64_t>(256) *256;;
    

    JavaFin<Image*> tile = (JavaTemps(), javaFresh(this->suppliedFrame
                        ?
                                javaRaw(this->source)
                                :

                            (repeat
                        ?
                                this->repeatedTile()
                                :

                            this->tileImage(opacity))));;
    

    int32_t tileWidth = (JavaTemps(), tile->getWidth());;
    

    int32_t tileHeight = (JavaTemps(), tile->getHeight());;
    

    int32_t left = (JavaTemps(), Math::max(x, JavaTemps().keep(javaHere(graphics)->getClipX())));;
    

    int32_t top = (JavaTemps(), Math::max(y, JavaTemps().keep(javaHere(graphics)->getClipY())));;
    

    int32_t right = (JavaTemps(), Math::min(x +w, JavaTemps().keep(javaHere(graphics)->getClipX() +javaHere(graphics)->getClipWidth())));;
    

    int32_t bottom = (JavaTemps(), Math::min(y +h, JavaTemps().keep(javaHere(graphics)->getClipY() +javaHere(graphics)->getClipHeight())));;
    



        
                        for (
    int32_t row = top;row < bottom; )
        {

    int32_t sy = (JavaTemps(), Math::floorMod(row -y +offsetY, tileHeight));;
    

    int32_t rows = (JavaTemps(), Math::min(tileHeight -sy, bottom -row));;
    



        
                        for (
    int32_t col = left;col < right; )
        {

    int32_t sx = (JavaTemps(), Math::floorMod(col -x +offsetX, tileWidth));;
    

    int32_t columns = (JavaTemps(), Math::min(tileWidth -sx, right -col));;
    

                        if(this->suppliedFrame)
                        
                                    {
                                    (JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->original), sy *tileWidth +sx, tileWidth, col, row, columns, rows, true));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(graphics)->drawRegion(javaRaw(tile), sx, sy, columns, rows, int32_t(0), col, row, Graphics::LEFT | Graphics::TOP));
    

                        }
                            
col += columns;
    
}

row += rows;
    
}

}


    auto GDWorldImage::region(Graphics* graphics, int32_t x, int32_t y, int32_t maskX, int32_t maskY, int32_t maskWidth, int32_t maskHeight) -> void{

    int32_t left = (JavaTemps(), Math::max(x, maskX));;
    

    int32_t top = (JavaTemps(), Math::max(y, maskY));;
    

    int32_t right = (JavaTemps(), Math::min(x +this->width, maskX +maskWidth));;
    

    int32_t bottom = (JavaTemps(), Math::min(y +this->height, maskY +maskHeight));;
    

                        if(left < right && top < bottom)
                        
                                    {
                                    (JavaTemps(), javaHere(graphics)->drawRegion(javaRaw(this->source), left -x, top -y, right -left, bottom -top, int32_t(0), left, top, Graphics::LEFT | Graphics::TOP));
    

                                    }
                                
}


    auto GDWorldImage::tint(int32_t pixel, int32_t tint) -> int32_t{

                        if(tint == (-1 /*0xffffffff*/))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return pixel;

                                    }
                                

    int32_t alpha = (JavaTemps(), (pixel>> JavaUnsignedShift() >>24) *(tint>> JavaUnsignedShift() >>24) /255);;
    

    int32_t red = (pixel>>16&255) *(tint>>16&255) /255;;
    

    int32_t green = (pixel>>8&255) *(tint>>8&255) /255;;
    

    int32_t blue = (pixel&255) *(tint&255) /255;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return alpha<<24 | red<<16 | green<<8 | blue;
}


    auto GDWorldImage::draw(Graphics* graphics, int32_t x, int32_t y, int32_t angle, int32_t w, int32_t h) -> void{
(JavaTemps(), this->draw(graphics, x, y, angle, w, h, (-1 /*0xffffffff*/)));
    
}

//@Synchronized

    auto GDWorldImage::draw(Graphics* graphics, int32_t x, int32_t y, int32_t angle, int32_t w, int32_t h, int32_t tint) -> void{
java::lang::Object::MonitorGuard methodMonitor(this);

                        if(w <= 0 || h <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t heading = (JavaTemps(), Math::floorMod(angle, 360));;
    

                        if(this->suppliedFrame && heading == 0 && w == this->width && h == this->height && tint == (-1 /*0xffffffff*/))
                        
                                    {
                                    (JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->original), int32_t(0), w, x, y, w, h, true));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(!this->suppliedFrame && ((tint == (-1 /*0xffffffff*/) && heading == 0 && w == this->width && h == this->height) || javaNumberCast<int64_t>(w) *h > 1048576))
                        
                                    {
                                    
    int32_t left = (JavaTemps(), Math::max(x, JavaTemps().keep(javaHere(graphics)->getClipX())));;
    

    int32_t top = (JavaTemps(), Math::max(y, JavaTemps().keep(javaHere(graphics)->getClipY())));;
    

    int32_t right = (JavaTemps(), Math::min(x +this->width, JavaTemps().keep(javaHere(graphics)->getClipX() +javaHere(graphics)->getClipWidth())));;
    

    int32_t bottom = (JavaTemps(), Math::min(y +this->height, JavaTemps().keep(javaHere(graphics)->getClipY() +javaHere(graphics)->getClipHeight())));;
    

                        if(left < right && top < bottom)
                        
                                    {
                                    (JavaTemps(), javaHere(graphics)->drawRegion(javaRaw(this->source), left -x, top -y, right -left, bottom -top, int32_t(0), left, top, Graphics::LEFT | Graphics::TOP));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t columns = (JavaTemps(), heading == 0
                        ?
                                w
                                :

                            javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(JavaTemps().keep(Math::hypot(w, h))))));;
    

    int32_t rows = heading == 0
                        ?
                                h
                                :

                            columns;;
    

    int32_t drawX = x +(w -columns) /2;;
    

    int32_t drawY = y +(h -rows) /2;;
    

                        if((JavaTemps(), drawX +columns <= javaHere(graphics)->getClipX() || drawY +rows <= javaHere(graphics)->getClipY() || drawX >= javaHere(graphics)->getClipX() +javaHere(graphics)->getClipWidth() || drawY >= javaHere(graphics)->getClipY() +javaHere(graphics)->getClipHeight()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), this->original.javaLength() == 0))
                        
                                    {
                                    (JavaTemps(), this->original= javaFresh(JavaArray<int32_t>(this->width *this->height)));
    
(JavaTemps(), javaHere(this->source)->getRGB(javaRaw(this->original), int32_t(0), javaRaw(this->width), int32_t(0), int32_t(0), javaRaw(this->width), javaRaw(this->height)));
    

                                    }
                                

                        if((JavaTemps(), this->rotated.javaLength() != columns *rows))
                        
                                    {
                                    (JavaTemps(), this->rotated= javaFresh(JavaArray<int32_t>(columns *rows)));
    

                                    }
                                

                        if(this->lastAngle != heading || this->lastWidth != w || this->lastHeight != h || this->lastTint != tint)
                        
                                    {
                                    
    double cos = (JavaTemps(), Math::cos(JavaTemps().keep(Math::toRadians(heading))));;
    

    double sin = (JavaTemps(), Math::sin(JavaTemps().keep(Math::toRadians(heading))));;
    



        
                        for (
    int32_t row = 0;row < rows; row++)
        {

    double dy = row +0.5 -rows *0.5;;
    



        
                        for (
    int32_t col = 0;col < columns; col++)
        {

    double dx = col +0.5 -columns *0.5;;
    

    int32_t sx = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(JavaTemps().keep(this->width *0.5 +(cos *dx +sin *dy) *this->width /javaDivisor(w))))));;
    

    int32_t sy = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(JavaTemps().keep(this->height *0.5 +( -sin *dx +cos *dy) *this->height /javaDivisor(h))))));;
    
(JavaTemps(), this->rotated[row *columns +col]= javaFresh(sx < 0 || sy < 0 || sx >= this->width || sy >= this->height
                        ?
                                0
                                :

                            GDWorldImage::tint(JavaTemps().keep(this->original[sy *this->width +sx]), tint)));
    
}

}

this->lastWidth= w;
    
this->lastHeight= h;
    
this->lastAngle= heading;
    
this->lastTint= tint;
    

                                    }
                                
(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->rotated), int32_t(0), columns, drawX, drawY, columns, rows, true));
    
}


    auto GDWorldImage::javaFields() -> void{
(JavaTemps(), this->original= javaFresh(JavaArray<int32_t>(0)));
    
(JavaTemps(), this->rotated= javaFresh(JavaArray<int32_t>(0)));
    
this->lastAngle=  -1;
    
(JavaTemps(), this->panelPixels= javaFresh(JavaArray<int32_t>(0)));
    
(JavaTemps(), this->panelBorders= javaFresh(JavaArray<int32_t>(0)));
    
this->lastAlpha= 255;
    
(JavaTemps(), this->translucent= javaFresh(JavaArray<Image*>(0)));
    
(JavaTemps(), this->repeated= javaFresh(JavaArray<Image*>(0)));
    
this->lastTint= (-1 /*0xffffffff*/);
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDWORLDIMAGE_CPP
