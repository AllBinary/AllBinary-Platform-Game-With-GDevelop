#ifndef ORG_ALLBINARY_GAME_INIT_GDSWTRICHTEXT_H
#define ORG_ALLBINARY_GAME_INIT_GDSWTRICHTEXT_H
// Generated Code Do Not Modify
// package org.allbinary.game.init

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct Graphics Graphics;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDRichText GDRichText;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/awt/BasicStroke.h"
#include "java/awt/Color.h"
#include "java/awt/Font.h"
#include "java/awt/Graphics2D.h"
#include "java/awt/RenderingHints.h"
#include "java/awt/Shape.h"
#include "java/awt/font/FontRenderContext.h"
#include "java/awt/font/LineBreakMeasurer.h"
#include "java/awt/font/TextAttribute.h"
#include "java/awt/font/TextLayout.h"
#include "java/awt/geom/AffineTransform.h"
#include "java/awt/image/BufferedImage.h"
#include "java/awt/image/DataBufferInt.h"
#include "java/text/AttributedString.h"
#include "java/util/ArrayList.h"
#include "java/util/Locale.h"
#include "java/util/Objects.h"
#include "java/util/WeakHashMap.h"
#include "java/lang/Integer.h"
#include "java/lang/Float.h"
#include "java/lang/StringBuilder.h"
#include "org/allbinary/game/layer/GDRichText.h"
#pragma pop_macro("C23_STRUCT_ONLY")
typedef struct GDRichText_Renderer GDRichText_Renderer;

// Lay out styled labels into transparent pixels for the existing game graphics surface. 
typedef struct GDSwtRichText_Span GDSwtRichText_Span;
typedef struct GDSwtRichText_Line GDSwtRichText_Line;
typedef struct GDSwtRichText_Frame GDSwtRichText_Frame;
typedef struct GDSwtRichText GDSwtRichText;
struct GDSwtRichText {
    GDRichText_Renderer base;
    WeakHashMap* cache;
};
extern const JavaRefs GDSwtRichText_refs;


GDSwtRichText* GDSwtRichText_new(void);
void GDSwtRichText_init(GDSwtRichText* this);
#define GDSwtRichText_new0 GDSwtRichText_new
#define GDSwtRichText_init0 GDSwtRichText_init


bool GDSwtRichText_paint(GDSwtRichText* this, GDRichText* style, Graphics* graphics, GDGameLayer* layer, int32_t x, int32_t y);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSwtRichText_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSwtRichText_register(void);


#endif // ORG_ALLBINARY_GAME_INIT_GDSWTRICHTEXT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_INIT_GDSWTRICHTEXT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_INIT_GDSWTRICHTEXT_H_AFTER_STRUCT

#include "java/awt/BasicStroke.h"
#include "java/awt/Color.h"
#include "java/awt/Font.h"
#include "java/awt/Graphics2D.h"
#include "java/awt/RenderingHints.h"
#include "java/awt/Shape.h"
#include "java/awt/font/FontRenderContext.h"
#include "java/awt/font/LineBreakMeasurer.h"
#include "java/awt/font/TextAttribute.h"
#include "java/awt/font/TextLayout.h"
#include "java/awt/geom/AffineTransform.h"
#include "java/awt/image/BufferedImage.h"
#include "java/awt/image/DataBufferInt.h"
#include "java/text/AttributedString.h"
#include "java/util/ArrayList.h"
#include "java/util/Locale.h"
#include "java/util/Objects.h"
#include "java/util/WeakHashMap.h"
#include "java/lang/Integer.h"
#include "java/lang/Float.h"
#include "java/lang/StringBuilder.h"
#include "org/allbinary/game/layer/GDRichText.h"

#if __has_include("org/allbinary/game/layer/GDRichText.h")
#include "org/allbinary/game/layer/GDRichText.h"
#endif


#endif // ORG_ALLBINARY_GAME_INIT_GDSWTRICHTEXT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
