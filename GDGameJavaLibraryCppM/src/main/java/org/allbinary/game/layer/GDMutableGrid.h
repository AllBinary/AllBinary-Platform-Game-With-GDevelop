
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDMUTABLEGRID_H
        #define ORG_ALLBINARY_GAME_LAYER_GDMUTABLEGRID_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Integer.h"
        
#include <java/util/Arrays.h>
class Image;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/GDWorldImage.h") && __has_include("GDWorldImage.h")
#include "GDWorldImage.h"
#else
class GDWorldImage;
#endif
#if !__has_include("org/allbinary/game/layer/GDGameLayer.h") && __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#else
class GDGameLayer;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // One editable square-tile layer, with shared visual and platform state. 
class GDMutableGrid
            : public virtual Object
             {

    private: static JavaVar<GDMutableGrid*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDMutableGrid*>, &EMPTY_owner> EMPTY;

    public: using JavaTwoStep = void;
    public: explicit GDMutableGrid(JavaBlank javaBlank);
        
    private: int32_t columns = {};

    private: int32_t rows = {};

    private: int32_t size = {};

    private: int32_t stride = {};

    private: JavaArray<int32_t> ids = {};

    private: JavaArray<int32_t> source = {};

    private: JavaArray<int32_t> picture = {};

    private: JavaArray<bool> solid = {};

    public: JavaArray<int32_t> bounds = {};

private: GDMutableGrid();
public: void javaConstruct();

public: GDMutableGrid(GDGameLayer* map, std::string resource, int32_t columns, int32_t rows, int32_t size, std::string cells, std::string collision);
public: void javaConstruct(GDGameLayer* map, std::string resource, int32_t columns, int32_t rows, int32_t size, std::string cells, std::string collision);

    private: void copyCell(int32_t at);

    private: void rebuild(GDGameLayer* map);

    public: int32_t at(GDGameLayer* map, GDGameLayer* cursor);

    public: int32_t id(int32_t cell);

    public: void set(GDGameLayer* map, int32_t cell, int32_t value);

                //@Throws(Exception.constructor)
            
    public: void snap(GDGameLayer* map, GDGameLayer* cursor, int32_t cell);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDMUTABLEGRID_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDMUTABLEGRID_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDMUTABLEGRID_H_COMPLETE
        #if __has_include(<java/util/Arrays.h>)
#include <java/util/Arrays.h>
#endif
#if __has_include(<javax/microedition/lcdui/Image.h>)
#include <javax/microedition/lcdui/Image.h>
#endif
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif

        #endif
    
