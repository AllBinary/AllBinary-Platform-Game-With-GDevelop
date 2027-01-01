
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDTILEDSCENE_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDTILEDSCENE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDTiledScene.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/JavaStringRegex.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
#include <java/util/HashMap.h>

      
#include <java/util/Arrays.h>

      
#include <javax/microedition/lcdui/Image.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/layer/MapData.h"
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#elif __has_include("GDWorldImage.h")
#include "GDWorldImage.h"
#endif
// Projects the imported Tiled layers and per-cell animation sequences. 

GDTiledScene::GDTiledScene(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDTiledScene::EMPTY_owner() -> JavaVar<GDTiledScene*>& { static JavaOnce<JavaVar<GDTiledScene*>> value; return value.get([](JavaVar<GDTiledScene*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDTiledScene>().get())); }); }
/*final*/JavaFin<GDTiledScene*> GDTiledScene::EMPTY = std::move(GDTiledScene::EMPTY_owner());

GDTiledScene::MapData::MapData(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDTiledScene::MapData::MapData(int32_t tileSize, bool animated, JavaArray<std::string> layers) : MapData(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(tileSize, animated, layers));
        }
        
auto GDTiledScene::MapData::javaConstruct(int32_t tileSize, bool animated, JavaArray<std::string> layers) -> void
            {
this->tileSize= tileSize;
    
this->animated= animated;
    
(JavaTemps(), this->layers= javaFresh(JavaArray<JavaArray<int32_t>>(JavaTemps().keep(layers.javaLength()))));
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < layers.javaLength()); i++)
        {

    JavaArray<std::string> tokens = (JavaTemps(), JavaString::split(JavaTemps().keep(layers[i]), ","));;
    
(JavaTemps(), this->layers[i]= javaFresh(JavaArray<int32_t>(JavaTemps().keep(tokens.javaLength()))));
    



        
                        for (
    int32_t k = 0;(JavaTemps(), k < tokens.javaLength()); k++)
        {
(JavaTemps(), this->layers[i][k]= javaFresh(Integer.parseInt(JavaTemps().keep(tokens[k]))));
    
}

}

}


GDTiledScene::GDTiledScene() : GDTiledScene(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDTiledScene::javaConstruct() -> void
            {
        (JavaTemps(), this->javaFields());
}


GDTiledScene::GDTiledScene(std::string file, std::string mode, int32_t index, double fps, double speed) : GDTiledScene(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(file, mode, index, fps, speed));
        }
        
auto GDTiledScene::javaConstruct(std::string file, std::string mode, int32_t index, double fps, double speed) -> void
            {
        (JavaTemps(), this->javaFields());
this->file= file;
    
this->mode= mode;
    
this->index= index;
    
this->fps= fps;
    
this->speed= speed;
    
}


                //@Throws(Exception.constructor)
            
    auto GDTiledScene::add(std::string file, std::string texture, int32_t w, int32_t h, int32_t tileSize, bool animated, JavaArray<std::string> layers) -> void{

                        if((JavaTemps(), this->atlas.javaLength() == 0))
                        
                                    {
                                    
    JavaFin<Image*> source = (JavaTemps(), javaFresh(GDWorldImage::load(texture)));;
    
(JavaTemps(), this->stride= javaFresh(source->getWidth()));
    
(JavaTemps(), this->atlas= javaFresh(JavaArray<int32_t>(JavaTemps().keep(this->stride *source->getHeight()))));
    
(JavaTemps(), source->getRGB(javaRaw(this->atlas), int32_t(0), javaRaw(this->stride), int32_t(0), int32_t(0), javaRaw(this->stride), JavaTemps().keep(source->getHeight())));
    
this->width= w;
    
this->height= h;
    
(JavaTemps(), this->frame= javaFresh(JavaArray<int32_t>(w *h)));
    

                                    }
                                

                        if(this->width != w || this->height != h)
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Inconsistent map size ") +JavaString::valueOf(file))));

                                    }
                                
(JavaTemps(), javaHere(this->maps)->put(file, JavaTemps().keep(JavaNew<MapData>(tileSize, animated, layers).get())));
    
}


    auto GDTiledScene::update(GDWorldImage* image, int64_t milliseconds) -> void{

    JavaFin<MapData*> map = (JavaTemps(), javaFresh(javaHere(this->maps)->get(javaRaw(this->file))));;
    

                        if(map == 
                                    nullptr
                                )
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Unknown Tiled map ") +JavaString::valueOf(javaRaw(this->file)))));

                                    }
                                

                        if((JavaTemps(), map->animated && this->speed > 0 && this->fps > 0))
                        
                                    {
                                    this->elapsed += milliseconds *0.001 *this->fps *this->speed;
    

    int32_t frames = javaNumberCast<int32_t>(javaRaw(this->elapsed));;
    
this->tick += frames;
    
this->elapsed -= frames;
    

                                    }
                                

                        if((JavaTemps(), this->tick == this->lastFrame && this->index == this->lastIndex && JavaObjects::equals(javaRaw(this->mode), javaRaw(this->lastMode)) && JavaObjects::equals(javaRaw(this->file), javaRaw(this->lastFile))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), Arrays::fill(javaRaw(this->frame), int32_t(0)));
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < map->layers.javaLength()); i++)
        {

    JavaArray<int32_t> layer = (JavaTemps(), map->layers[i]);;
    

                        if((JavaTemps(), JavaObjects::equals("index", javaRaw(this->mode))
                        ?
                                i != this->index
                                :

                            JavaObjects::equals("visible", javaRaw(this->mode)) && layer[0] == 0))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t size = (JavaTemps(), map->tileSize);;
    

    int32_t offset = 1;;
    

        while((JavaTemps(), offset < layer.javaLength()))
        {

    int32_t x = (JavaTemps(), layer[offset++]);;
    

    int32_t y = (JavaTemps(), layer[offset++]);;
    

    int32_t flags = (JavaTemps(), layer[offset++]);;
    

    int32_t count = (JavaTemps(), layer[offset++]);;
    

    int32_t sample = (JavaTemps(), offset +Math::floorMod(javaRaw(this->tick), count) *2);;
    

    int32_t u = (JavaTemps(), layer[sample]);;
    

    int32_t v = (JavaTemps(), layer[sample +1]);;
    
offset += count *2;
    



        
                        for (
    int32_t dy = 0;dy < size; dy++)
        {

                        if(y +dy < 0 || y +dy >= this->height)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t iy = (flags&2) == 0
                        ?
                                dy
                                :

                            size -1 -dy;;
    



        
                        for (
    int32_t dx = 0;dx < size; dx++)
        {

                        if(x +dx < 0 || x +dx >= this->width)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t ix = (flags&4) == 0
                        ?
                                dx
                                :

                            size -1 -dx;;
    

    int32_t pixel = (JavaTemps(), (flags&1) == 0
                        ?
                                javaRaw(this->atlas[(v +iy) *this->stride +u +ix])
                                :

                            javaRaw(this->atlas[(v +ix) *this->stride +u +iy]));;
    

                        if((JavaTemps(), pixel>> JavaUnsignedShift() >>24 != 0))
                        
                                    {
                                    (JavaTemps(), this->frame[(y +dy) *this->width +x +dx]= pixel);
    

                                    }
                                
}

}

}

}

this->lastFrame= this->tick;
    
this->lastIndex= this->index;
    
this->lastMode= this->mode;
    
this->lastFile= this->file;
    
(JavaTemps(), javaHere(image)->setFrame(javaRaw(this->frame)));
    
}


    auto GDTiledScene::javaFields() -> void{
(JavaTemps(), this->maps= javaFresh(JavaNew<HashMap<std::string, MapData*>>().get()));
    
(JavaTemps(), this->atlas= javaFresh(JavaArray<int32_t>(0)));
    
(JavaTemps(), this->frame= javaFresh(JavaArray<int32_t>(0)));
    
this->lastIndex=  -1;
    
this->lastMode= "";
    
this->lastFile= "";
    
this->lastFrame=  -1;
    
this->file= "";
    
this->mode= "";
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDTILEDSCENE_CPP
