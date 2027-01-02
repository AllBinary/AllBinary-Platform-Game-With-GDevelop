
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDSKELETALSPRITE_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDSKELETALSPRITE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDSkeletalSprite.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalStateException.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/HashMap.h>

      
#include <javax/microedition/lcdui/Image.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/layer/Factory.h"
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
// A single optional animation binding per live layer. 

GDSkeletalSprite::GDSkeletalSprite() : GDSkeletalSprite(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDSkeletalSprite::javaConstruct() -> void {
        }
        
GDSkeletalSprite::GDSkeletalSprite(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDSkeletalSprite::EMPTY_owner() -> JavaVar<GDSkeletalSprite*>& { static JavaOnce<JavaVar<GDSkeletalSprite*>> value; return value.get([](JavaVar<GDSkeletalSprite*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDSkeletalSprite>().get())); }); }
decltype(GDSkeletalSprite::EMPTY) GDSkeletalSprite::EMPTY = std::move(GDSkeletalSprite::EMPTY_owner());
auto GDSkeletalSprite::FACTORIES_owner() -> JavaVar<HashMap<std::string, Factory*>*>& { static JavaOnce<JavaVar<HashMap<std::string, Factory*>*>> value; return value.get([](JavaVar<HashMap<std::string, Factory*>*>& made) { made = (JavaTemps(), javaFresh(JavaNew<HashMap<std::string, Factory*>>().get())); }); }
/*final*/decltype(GDSkeletalSprite::FACTORIES) GDSkeletalSprite::FACTORIES __attribute__((init_priority(1000))) = std::move(GDSkeletalSprite::FACTORIES_owner());

    auto GDSkeletalSprite::offsetX(int32_t width) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::round(width *this->horizontalAnchor));;
}


    auto GDSkeletalSprite::offsetY(int32_t height) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::round(height *this->verticalAnchor));;
}


    auto GDSkeletalSprite::scaledMillis(int64_t elapsed, float speed) -> int64_t{

                        if(elapsed <= 0 || speed == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    double scaled = (JavaTemps(), this->fractionalMillis +elapsed *Math::abs(static_cast<double>(speed)));;
    

    int64_t whole = javaNumberCast<int64_t>(scaled);;
    
this->fractionalMillis= scaled -whole;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return whole;
}


GDSkeletalSprite::Factory::Factory() : Factory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDSkeletalSprite::Factory::javaConstruct() -> void {
        }
        
GDSkeletalSprite::Factory::Factory(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
                //@Throws(Exception.constructor)
            
    auto GDSkeletalSprite::Factory::create(int32_t width, int32_t height) -> GDSkeletalSprite*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDSkeletalSprite::EMPTY;
}


GDSkeletalSprite::Texture::Texture(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDSkeletalSprite::Texture::Texture(std::string asset) : Texture(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(asset));
        }
        
auto GDSkeletalSprite::Texture::javaConstruct(std::string asset) -> void
            {

    JavaFin<Image*> source = (JavaTemps(), javaFresh(GDWorldImage::load(asset)));;
    
(JavaTemps(), this->width= javaFresh(source->getWidth()));
    
(JavaTemps(), this->height= javaFresh(source->getHeight()));
    
(JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(this->width *this->height)));
    
(JavaTemps(), source->getRGB(javaRaw(this->pixels), int32_t(0), javaRaw(this->width), int32_t(0), int32_t(0), javaRaw(this->width), javaRaw(this->height)));
    
}


    auto GDSkeletalSprite::register_(std::string key, Factory* factory) -> void{
(JavaTemps(), javaHere(GDSkeletalSprite::FACTORIES)->put(key, javaRaw(factory)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDSkeletalSprite::update(GDGameLayer* layer, std::string key, int64_t millis) -> void{

                        if((JavaTemps(), javaHere(layer)->skeleton == GDSkeletalSprite::EMPTY))
                        
                                    {
                                    
    JavaFin<Factory*> factory = (JavaTemps(), javaFresh(javaHere(GDSkeletalSprite::FACTORIES)->get(key)));;
    

                        if(factory == 
                                    nullptr
                                )
                        
                                    {
                                    throw (JavaTemps(), IllegalStateException(JavaTemps().keep(JavaString::valueOf("Missing skeletal sprite factory ") +JavaString::valueOf(key))));

                                    }
                                

    int32_t width = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width);;
    

    int32_t height = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height);;
    

                        if(width <= 0 || height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), javaHere(layer)->skeleton= javaFresh(javaHere(factory)->create(width, height)));
    

                                    }
                                

    std::string clip = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->getAnimationFromIndex(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->animation)));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->skeleton))->setMixDuration(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->animationMixingDuration)));
    

    JavaArray<int32_t> pixels = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->skeleton))->advance(clip, JavaTemps().keep(javaHere(layer)->animationPaused
                        ?
                                0
                                :

                            javaHere(JavaTemps().keep(javaHere(layer)->skeleton))->scaledMillis(millis, JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->timeScale)))));;
    

                        if((JavaTemps(), pixels.javaLength() != 0))
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(layer)->worldImage.javaLength() == 0))
                        
                                    {
                                    
    JavaFin<Image*> first = (JavaTemps(), javaFresh(Image::createRGBImage(pixels, JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height), true)));;
    
(JavaTemps(), javaHere(layer)->worldImage= 
                                                {
                                                    JavaTemps().keep(JavaNew<GDWorldImage>(javaRaw(first)).get())
                                                });
    

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->worldImage[0]))->setFrame(pixels));
    

                                    }
                                
}


    auto GDSkeletalSprite::setMixDuration(float seconds) -> void{
}


                //@Throws(Exception.constructor)
            
    auto GDSkeletalSprite::advance(std::string clip, int64_t millis) -> JavaArray<int32_t>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaArray<int32_t>(0));
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDSKELETALSPRITE_CPP
