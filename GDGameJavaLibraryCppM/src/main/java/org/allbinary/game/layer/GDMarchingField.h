
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDMARCHINGFIELD_H
        #define ORG_ALLBINARY_GAME_LAYER_GDMARCHINGFIELD_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Double.h"
        
#include <java/util/Arrays.h>
class Graphics;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/GDWorldImage.h") && __has_include("GDWorldImage.h")
#include "GDWorldImage.h"
#else
class GDWorldImage;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Inverse-square samples in scene space. Render and collision share the same threshold contour. 
class GDMarchingField
            : public virtual Object
             {

    private: static JavaVar<GDMarchingField*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDMarchingField*>, &EMPTY_owner> EMPTY;

    private: static double combine(double old, double value, std::string operation);

    public: using JavaTwoStep = void;
    public: explicit GDMarchingField(JavaBlank javaBlank);
        
    private: double cellWidth_ = {};

    private: double cellHeight_ = {};

    private: double threshold_ = {};

    private: bool outside = {};

    private: bool interpolated = {};

    private: double territoryBorder = {};

    private: JavaArray<JavaArray<double>> values = {};

    private: /*final*/int32_t width_ = {};

    private: /*final*/int32_t height_ = {};

    private: JavaArray<int32_t> runs = {};

    private: JavaArray<int32_t> bounds = {};

    private: bool dirty = {};

    private: bool hitboxesDirty = {};

    private: JavaArray<int32_t> pixels = {};

    private: int32_t fill = {};

    private: int32_t firstRow = {};

    private: int32_t lastRow = {};

    public: void setFill(int32_t red, int32_t green, int32_t blue, int32_t alpha);

    public: int32_t fillOpacity();

    public: void setFillColor(int32_t color);

    public: void setFillOpacity(int32_t opacity);

    public: double threshold();

    public: double cellWidth();

    public: double cellHeight();

    public: bool fillOutside();

    public: void setInterpolated(bool value);

    public: void setThreshold(double threshold_);

    public: void setFillOutside(bool value);

    public: void setCellSize(double width_, double height_);

    public: double valueAt(double x, double y);

    public: bool contains(double x, double y);

    public: void initializeTerritory(double border);

    public: int32_t completion();

    private: JavaArray<int32_t> floodQueue = {};

    private: int32_t visit(int32_t x, int32_t y, double threshold_, double fillValue, bool erase, int32_t count);

    public: void flood(double originX, double originY, double limit, double thickness, double cappingRatio, bool erase);

    public: int32_t width();

    public: int32_t height();

    public: int32_t columns();

    public: int32_t rows();

    public: void setGridValue(int32_t column, int32_t row, double value);

    public: void transform(double coefficient, double offset);

    public: void clamp(double minimum, double maximum);

    public: void hill(double centerX, double centerY, double height_, double radius, double opacity, double cappingRatio, std::string operation);

    public: double normal(double pointX, double pointY, int32_t component);

    public: void merge(GDMarchingField* source, std::string operation);

    public: void clear();

public: GDMarchingField(int32_t width_, int32_t height_, int32_t cellWidth_, int32_t cellHeight_);
public: void javaConstruct(int32_t width_, int32_t height_, int32_t cellWidth_, int32_t cellHeight_);

    public: void stroke(double startX, double startY, double endX, double endY, double radius, double cap, bool erase);

    public: void stroke(double startX, double startY, double endX, double endY, double radius, double cap, bool erase, bool additive);

    private: JavaArray<int32_t> spans(bool vertical);

    public: void draw();

    public: void updateHitboxes();

    public: JavaArray<int32_t> hitboxes();

    public: void paintFill(Graphics* graphics);

    public: void paint(Graphics* graphics, GDWorldImage* image, int32_t x, int32_t y);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDMARCHINGFIELD_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDMARCHINGFIELD_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDMARCHINGFIELD_H_COMPLETE
        #if __has_include(<java/util/Arrays.h>)
#include <java/util/Arrays.h>
#endif
#if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif

        #endif
    
