// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDMarchingField.h"
#include "javax/microedition/lcdui/Graphics.h"
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif


GDMarchingField* GDMarchingField_EMPTY;
JAVA_REFS_OF(GDMarchingField, nullptr, JAVA_FIELD_OFFSET(GDMarchingField, cellWidth), JAVA_FIELD_OFFSET(GDMarchingField, cellHeight), JAVA_FIELD_OFFSET(GDMarchingField, threshold), JAVA_FIELD_OFFSET(GDMarchingField, outside), JAVA_FIELD_OFFSET(GDMarchingField, interpolated), JAVA_FIELD_OFFSET(GDMarchingField, territoryBorder), JAVA_FIELD_OFFSET(GDMarchingField, values), JAVA_FIELD_OFFSET(GDMarchingField, width), JAVA_FIELD_OFFSET(GDMarchingField, height), JAVA_FIELD_OFFSET(GDMarchingField, runs), JAVA_FIELD_OFFSET(GDMarchingField, bounds), JAVA_FIELD_OFFSET(GDMarchingField, dirty), JAVA_FIELD_OFFSET(GDMarchingField, hitboxesDirty), JAVA_FIELD_OFFSET(GDMarchingField, pixels), JAVA_FIELD_OFFSET(GDMarchingField, fill), JAVA_FIELD_OFFSET(GDMarchingField, firstRow), JAVA_FIELD_OFFSET(GDMarchingField, lastRow), JAVA_FIELD_OFFSET(GDMarchingField, floodQueue), -1);


















static int32_t GDMarchingField_visit(GDMarchingField* this, int32_t x, int32_t y, double threshold, double fillValue, bool erase, int32_t count);









static double GDMarchingField_combine(double old, double value, const char* operation);








static int32_t* GDMarchingField_spans(GDMarchingField* this, bool vertical);






static void GDMarchingField_staticInitBody(void) {
    J_S(J_SET(GDMarchingField_EMPTY, J_X(GDMarchingField_new(0, 0, 1, 1))));
}

void GDMarchingField_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDMarchingField", GDMarchingField_staticInitBody);
}

void GDMarchingField_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDMarchingField", nullptr);
    java_register_class_name("GDMarchingField", "org.allbinary.game.layer.GDMarchingField");
    java_register_method("GDMarchingField", "setFill", (void*) GDMarchingField_setFill);
    java_register_method("GDMarchingField", "setFill(int|int|int|int|)", (void*) GDMarchingField_setFill);
    java_register_method("GDMarchingField", "setFill@5", (void*) GDMarchingField_setFill);
    java_register_method("GDMarchingField", "fillOpacity", (void*) GDMarchingField_fillOpacity);
    java_register_method("GDMarchingField", "fillOpacity()", (void*) GDMarchingField_fillOpacity);
    java_register_method("GDMarchingField", "fillOpacity@1", (void*) GDMarchingField_fillOpacity);
    java_register_method("GDMarchingField", "setFillColor", (void*) GDMarchingField_setFillColor);
    java_register_method("GDMarchingField", "setFillColor(int|)", (void*) GDMarchingField_setFillColor);
    java_register_method("GDMarchingField", "setFillColor@2", (void*) GDMarchingField_setFillColor);
    java_register_method("GDMarchingField", "setFillOpacity", (void*) GDMarchingField_setFillOpacity);
    java_register_method("GDMarchingField", "setFillOpacity(int|)", (void*) GDMarchingField_setFillOpacity);
    java_register_method("GDMarchingField", "setFillOpacity@2", (void*) GDMarchingField_setFillOpacity);
    java_register_method("GDMarchingField", "threshold", (void*) GDMarchingField_threshold);
    java_register_method("GDMarchingField", "threshold()", (void*) GDMarchingField_threshold);
    java_register_method("GDMarchingField", "threshold@1", (void*) GDMarchingField_threshold);
    java_register_method("GDMarchingField", "cellWidth", (void*) GDMarchingField_cellWidth);
    java_register_method("GDMarchingField", "cellWidth()", (void*) GDMarchingField_cellWidth);
    java_register_method("GDMarchingField", "cellWidth@1", (void*) GDMarchingField_cellWidth);
    java_register_method("GDMarchingField", "cellHeight", (void*) GDMarchingField_cellHeight);
    java_register_method("GDMarchingField", "cellHeight()", (void*) GDMarchingField_cellHeight);
    java_register_method("GDMarchingField", "cellHeight@1", (void*) GDMarchingField_cellHeight);
    java_register_method("GDMarchingField", "fillOutside", (void*) GDMarchingField_fillOutside);
    java_register_method("GDMarchingField", "fillOutside()", (void*) GDMarchingField_fillOutside);
    java_register_method("GDMarchingField", "fillOutside@1", (void*) GDMarchingField_fillOutside);
    java_register_method("GDMarchingField", "setInterpolated", (void*) GDMarchingField_setInterpolated);
    java_register_method("GDMarchingField", "setInterpolated(boolean|)", (void*) GDMarchingField_setInterpolated);
    java_register_method("GDMarchingField", "setInterpolated@2", (void*) GDMarchingField_setInterpolated);
    java_register_method("GDMarchingField", "setThreshold", (void*) GDMarchingField_setThreshold);
    java_register_method("GDMarchingField", "setThreshold(double|)", (void*) GDMarchingField_setThreshold);
    java_register_method("GDMarchingField", "setThreshold@2", (void*) GDMarchingField_setThreshold);
    java_register_method("GDMarchingField", "setFillOutside", (void*) GDMarchingField_setFillOutside);
    java_register_method("GDMarchingField", "setFillOutside(boolean|)", (void*) GDMarchingField_setFillOutside);
    java_register_method("GDMarchingField", "setFillOutside@2", (void*) GDMarchingField_setFillOutside);
    java_register_method("GDMarchingField", "setCellSize", (void*) GDMarchingField_setCellSize);
    java_register_method("GDMarchingField", "setCellSize(double|double|)", (void*) GDMarchingField_setCellSize);
    java_register_method("GDMarchingField", "setCellSize@3", (void*) GDMarchingField_setCellSize);
    java_register_method("GDMarchingField", "valueAt", (void*) GDMarchingField_valueAt);
    java_register_method("GDMarchingField", "valueAt(double|double|)", (void*) GDMarchingField_valueAt);
    java_register_method("GDMarchingField", "valueAt@3", (void*) GDMarchingField_valueAt);
    java_register_method("GDMarchingField", "contains", (void*) GDMarchingField_contains);
    java_register_method("GDMarchingField", "contains(double|double|)", (void*) GDMarchingField_contains);
    java_register_method("GDMarchingField", "contains@3", (void*) GDMarchingField_contains);
    java_register_method("GDMarchingField", "initializeTerritory", (void*) GDMarchingField_initializeTerritory);
    java_register_method("GDMarchingField", "initializeTerritory(double|)", (void*) GDMarchingField_initializeTerritory);
    java_register_method("GDMarchingField", "initializeTerritory@2", (void*) GDMarchingField_initializeTerritory);
    java_register_method("GDMarchingField", "completion", (void*) GDMarchingField_completion);
    java_register_method("GDMarchingField", "completion()", (void*) GDMarchingField_completion);
    java_register_method("GDMarchingField", "completion@1", (void*) GDMarchingField_completion);
    java_register_method("GDMarchingField", "visit", (void*) GDMarchingField_visit);
    java_register_method("GDMarchingField", "visit(int|int|double|double|boolean|int|)", (void*) GDMarchingField_visit);
    java_register_method("GDMarchingField", "visit@7", (void*) GDMarchingField_visit);
    java_register_method("GDMarchingField", "flood", (void*) GDMarchingField_flood);
    java_register_method("GDMarchingField", "flood(double|double|double|double|double|boolean|)", (void*) GDMarchingField_flood);
    java_register_method("GDMarchingField", "flood@7", (void*) GDMarchingField_flood);
    java_register_method("GDMarchingField", "width", (void*) GDMarchingField_width);
    java_register_method("GDMarchingField", "width()", (void*) GDMarchingField_width);
    java_register_method("GDMarchingField", "width@1", (void*) GDMarchingField_width);
    java_register_method("GDMarchingField", "height", (void*) GDMarchingField_height);
    java_register_method("GDMarchingField", "height()", (void*) GDMarchingField_height);
    java_register_method("GDMarchingField", "height@1", (void*) GDMarchingField_height);
    java_register_method("GDMarchingField", "columns", (void*) GDMarchingField_columns);
    java_register_method("GDMarchingField", "columns()", (void*) GDMarchingField_columns);
    java_register_method("GDMarchingField", "columns@1", (void*) GDMarchingField_columns);
    java_register_method("GDMarchingField", "rows", (void*) GDMarchingField_rows);
    java_register_method("GDMarchingField", "rows()", (void*) GDMarchingField_rows);
    java_register_method("GDMarchingField", "rows@1", (void*) GDMarchingField_rows);
    java_register_method("GDMarchingField", "setGridValue", (void*) GDMarchingField_setGridValue);
    java_register_method("GDMarchingField", "setGridValue(int|int|double|)", (void*) GDMarchingField_setGridValue);
    java_register_method("GDMarchingField", "setGridValue@4", (void*) GDMarchingField_setGridValue);
    java_register_method("GDMarchingField", "transform", (void*) GDMarchingField_transform);
    java_register_method("GDMarchingField", "transform(double|double|)", (void*) GDMarchingField_transform);
    java_register_method("GDMarchingField", "transform@3", (void*) GDMarchingField_transform);
    java_register_method("GDMarchingField", "clamp", (void*) GDMarchingField_clamp);
    java_register_method("GDMarchingField", "clamp(double|double|)", (void*) GDMarchingField_clamp);
    java_register_method("GDMarchingField", "clamp@3", (void*) GDMarchingField_clamp);
    java_register_method("GDMarchingField", "hill", (void*) GDMarchingField_hill);
    java_register_method("GDMarchingField", "hill(double|double|double|double|double|double|String|)", (void*) GDMarchingField_hill);
    java_register_method("GDMarchingField", "hill@8", (void*) GDMarchingField_hill);
    java_register_method("GDMarchingField", "normal", (void*) GDMarchingField_normal);
    java_register_method("GDMarchingField", "normal(double|double|int|)", (void*) GDMarchingField_normal);
    java_register_method("GDMarchingField", "normal@4", (void*) GDMarchingField_normal);
    java_register_method("GDMarchingField", "merge", (void*) GDMarchingField_merge);
    java_register_method("GDMarchingField", "merge(GDMarchingField|String|)", (void*) GDMarchingField_merge);
    java_register_method("GDMarchingField", "merge@3", (void*) GDMarchingField_merge);
    java_register_method("GDMarchingField", "clear", (void*) GDMarchingField_clear);
    java_register_method("GDMarchingField", "clear()", (void*) GDMarchingField_clear);
    java_register_method("GDMarchingField", "clear@1", (void*) GDMarchingField_clear);
    java_register_method("GDMarchingField", "stroke", (void*) GDMarchingField_stroke8);
    java_register_method("GDMarchingField", "stroke(double|double|double|double|double|double|boolean|)", (void*) GDMarchingField_stroke8);
    java_register_method("GDMarchingField", "stroke@8", (void*) GDMarchingField_stroke8);
    java_register_method("GDMarchingField", "stroke(double|double|double|double|double|double|boolean|boolean|)", (void*) GDMarchingField_stroke9);
    java_register_method("GDMarchingField", "stroke@9", (void*) GDMarchingField_stroke9);
    java_register_method("GDMarchingField", "spans", (void*) GDMarchingField_spans);
    java_register_method("GDMarchingField", "spans(boolean|)", (void*) GDMarchingField_spans);
    java_register_method("GDMarchingField", "spans@2", (void*) GDMarchingField_spans);
    java_register_method("GDMarchingField", "draw", (void*) GDMarchingField_draw);
    java_register_method("GDMarchingField", "draw()", (void*) GDMarchingField_draw);
    java_register_method("GDMarchingField", "draw@1", (void*) GDMarchingField_draw);
    java_register_method("GDMarchingField", "updateHitboxes", (void*) GDMarchingField_updateHitboxes);
    java_register_method("GDMarchingField", "updateHitboxes()", (void*) GDMarchingField_updateHitboxes);
    java_register_method("GDMarchingField", "updateHitboxes@1", (void*) GDMarchingField_updateHitboxes);
    java_register_method("GDMarchingField", "hitboxes", (void*) GDMarchingField_hitboxes);
    java_register_method("GDMarchingField", "hitboxes()", (void*) GDMarchingField_hitboxes);
    java_register_method("GDMarchingField", "hitboxes@1", (void*) GDMarchingField_hitboxes);
    java_register_method("GDMarchingField", "paintFill", (void*) GDMarchingField_paintFill);
    java_register_method("GDMarchingField", "paintFill(Graphics|)", (void*) GDMarchingField_paintFill);
    java_register_method("GDMarchingField", "paintFill@2", (void*) GDMarchingField_paintFill);
    java_register_method("GDMarchingField", "paint", (void*) GDMarchingField_paint);
    java_register_method("GDMarchingField", "paint(Graphics|GDWorldImage|int|int|)", (void*) GDMarchingField_paint);
    java_register_method("GDMarchingField", "paint@5", (void*) GDMarchingField_paint);
    registered = true;
}

static void GDMarchingField_initFields(GDMarchingField* this) {
    
    
    J_S(J_SET(this->threshold, 1.0));
    
    
    J_S(J_SET(this->territoryBorder, 19.0));
    
    
    
    J_S(J_SET(this->runs, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    J_S(J_SET(this->bounds, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    
    
    J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    
    
    
    J_S(J_SET(this->floodQueue, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
}


void GDMarchingField_setFill(GDMarchingField* this, int32_t red, int32_t green, int32_t blue, int32_t alpha) {
        J_S(J_SET(this->fill, (alpha << 24) | (red << 16) | (green << 8) | blue));
        J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, J_X(J_F(this->width) * J_F(this->height))))));
        J_S(J_SET(this->dirty, true));
}


int32_t GDMarchingField_fillOpacity(GDMarchingField* this) {
        return J_X(J_X(java_int32_unsigned_shift(J_F(this->fill), (int32_t) (24))));
}


void GDMarchingField_setFillColor(GDMarchingField* this, int32_t color) {
        int32_t next = J_X(J_X((J_X(J_F(this->fill) & ((int32_t) 0xff000000u))) | (color & 0xffffff)));
        if (J_X(J_X(J_F(this->fill) != next) && J_X(this != J_LS(GDMarchingField_staticInit(), GDMarchingField_EMPTY)))) {
            J_S(J_SET(this->fill, next));
            J_S(J_SET(this->dirty, true));
        }
}


void GDMarchingField_setFillOpacity(GDMarchingField* this, int32_t opacity) {
        int32_t next = J_X(J_X((J_X(J_F(this->fill) & 0xffffff)) | (J_X(J_X(JAVA_MAX(0, J_X(JAVA_MIN(255, opacity)))) << 24))));
        if (J_X(J_X(J_F(this->fill) != next) && J_X(this != J_LS(GDMarchingField_staticInit(), GDMarchingField_EMPTY)))) {
            J_S(J_SET(this->fill, next));
            J_S(J_SET(this->dirty, true));
        }
}


double GDMarchingField_threshold(GDMarchingField* this) {
        return J_X(J_F(this->threshold));
}


double GDMarchingField_cellWidth(GDMarchingField* this) {
        return J_X(J_F(this->cellWidth));
}


double GDMarchingField_cellHeight(GDMarchingField* this) {
        return J_X(J_F(this->cellHeight));
}


bool GDMarchingField_fillOutside(GDMarchingField* this) {
        return J_X(J_F(this->outside));
}


void GDMarchingField_setInterpolated(GDMarchingField* this, bool value) {
        J_S(J_SET(this->interpolated, value));
}


void GDMarchingField_setThreshold(GDMarchingField* this, double threshold) {
        if (J_X(J_X(this != J_LS(GDMarchingField_staticInit(), GDMarchingField_EMPTY)) && J_X(J_F(this->threshold) != threshold))) {
            J_S(J_SET(this->threshold, threshold));
            J_S(J_SET(this->dirty, true));
            J_S(J_SET(this->hitboxesDirty, true));
        }
}


void GDMarchingField_setFillOutside(GDMarchingField* this, bool value) {
        if (J_X(J_X(this != J_LS(GDMarchingField_staticInit(), GDMarchingField_EMPTY)) && J_X(J_F(this->outside) != value))) {
            J_S(J_SET(this->outside, value));
            J_S(J_SET(this->dirty, true));
        }
}


void GDMarchingField_setCellSize(GDMarchingField* this, double width, double height) {
        if (J_X(J_X(J_X(J_X(J_X(this == J_LS(GDMarchingField_staticInit(), GDMarchingField_EMPTY)) || width < 1.0) || height < 1.0) || J_X(isnan(width))) || J_X(isnan(height)))) {
            return;
        }
        if (J_X(J_X(width != J_F(this->cellWidth)) || J_X(height != J_F(this->cellHeight)))) {
            J_S(J_SET(this->cellWidth, width));
            J_S(J_SET(this->cellHeight, height));
            if (J_F(this->interpolated)) {
                J_S(((typeof(&GDMarchingField_clear)) java_virtual_method(this, "clear", "clear()", (void*) &GDMarchingField_clear))(this));
            }
            J_S(J_SET(this->dirty, true));
            J_S(J_SET(this->hitboxesDirty, true));
        }
}


double GDMarchingField_valueAt(GDMarchingField* this, double x, double y) {
        int32_t column = J_X(J_X(java_double_to_int32(J_X(floor(J_X(x / J_F(this->cellWidth)))))));
        int32_t row = J_X(J_X(java_double_to_int32(J_X(floor(J_X(y / J_F(this->cellHeight)))))));
        if (J_X(J_X(row < 0 || column < 0 || J_X(row >= J_X(java_array_length(J_F(this->values))))) || J_X(column >= J_X(java_array_length(J_L((*JAVA_AT(J_F(this->values), 0)))))))) {
            return 0.0;
        }
        if (J_X(!J_F(this->interpolated))) {
            return J_X(J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), row))), column))));
        }
        if (J_X(J_X(row + 1 >= J_X(((typeof(&GDMarchingField_rows)) java_virtual_method(this, "rows", "rows()", (void*) &GDMarchingField_rows))(this))) || J_X(column + 1 >= J_X(((typeof(&GDMarchingField_columns)) java_virtual_method(this, "columns", "columns()", (void*) &GDMarchingField_columns))(this))))) {
            return 0.0;
        }
        double gridX = J_X(J_X(x / J_F(this->cellWidth)));
        double gridY = J_X(J_X(y / J_F(this->cellHeight)));
        double weighted = 0.0;
        double total = 0.0;
        for (int32_t v = row; v <= row + 1; v++) {
            for (int32_t u = column; u <= column + 1; u++) {
                double distance = J_X(J_X(hypot(((double) u) - gridX, ((double) v) - gridY)));
                if (distance == 0.0) {
                    return J_X(J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), v))), u))));
                }
                J_S(weighted += J_X(J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), v))), u))) / distance));
                total += 1.0 / distance;
            }
        }
        return weighted / total;
}


bool GDMarchingField_contains(GDMarchingField* this, double x, double y) {
        if (J_X(J_F(this->interpolated) && J_F(this->outside))) {
            return J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&GDMarchingField_valueAt)) java_virtual_method(this, "valueAt", "valueAt(double|double|)", (void*) &GDMarchingField_valueAt))(this, x, y))); (bool) (jo1 < J_F(this->threshold)); })));
        }
        return J_X(J_X(({ auto jo2 = J_X(J_X(((typeof(&GDMarchingField_valueAt)) java_virtual_method(this, "valueAt", "valueAt(double|double|)", (void*) &GDMarchingField_valueAt))(this, x, y))); (bool) (jo2 > J_F(this->threshold)); })));
}


void GDMarchingField_initializeTerritory(GDMarchingField* this, double border) {
        if (J_X(this == J_LS(GDMarchingField_staticInit(), GDMarchingField_EMPTY))) {
            return;
        }
        J_S(J_SET(this->territoryBorder, border));
        J_S(((typeof(&GDMarchingField_clear)) java_virtual_method(this, "clear", "clear()", (void*) &GDMarchingField_clear))(this));
        J_S(((typeof(&GDMarchingField_stroke8)) java_virtual_method(this, "stroke@8", "stroke(double|double|double|double|double|double|boolean|)", (void*) &GDMarchingField_stroke8))(this, 0, 0, J_F(this->width), 0, border, 1.5, false));
        J_S(((typeof(&GDMarchingField_stroke8)) java_virtual_method(this, "stroke@8", "stroke(double|double|double|double|double|double|boolean|)", (void*) &GDMarchingField_stroke8))(this, J_F(this->width), 0, J_F(this->width), J_F(this->height), border, 1.5, false));
        J_S(((typeof(&GDMarchingField_stroke8)) java_virtual_method(this, "stroke@8", "stroke(double|double|double|double|double|double|boolean|)", (void*) &GDMarchingField_stroke8))(this, J_F(this->width), J_F(this->height), 0, J_F(this->height), border, 1.5, false));
        J_S(((typeof(&GDMarchingField_stroke8)) java_virtual_method(this, "stroke@8", "stroke(double|double|double|double|double|double|boolean|)", (void*) &GDMarchingField_stroke8))(this, 0, J_F(this->height), 0, 0, border, 1.5, false));
        J_S(((typeof(&GDMarchingField_draw)) java_virtual_method(this, "draw", "draw()", (void*) &GDMarchingField_draw))(this));
        J_S(((typeof(&GDMarchingField_updateHitboxes)) java_virtual_method(this, "updateHitboxes", "updateHitboxes()", (void*) &GDMarchingField_updateHitboxes))(this));
}


int32_t GDMarchingField_completion(GDMarchingField* this) {
        double start = J_X(J_X(J_F(this->territoryBorder) * 1.5));
        double strideX = J_X(J_X((J_X(((double) J_F(this->width)) - 2.0 * start)) / 9.0));
        double strideY = J_X(J_X((J_X(((double) J_F(this->height)) - 2.0 * start)) / 9.0));
        int32_t count = 0;
        for (int32_t y = 0; y < 10; y++) {
            for (int32_t x = 0; x < 10; x++) {
                if (J_X(J_X(((typeof(&GDMarchingField_valueAt)) java_virtual_method(this, "valueAt", "valueAt(double|double|)", (void*) &GDMarchingField_valueAt))(this, start + ((double) x) * strideX, start + ((double) y) * strideY)) > 1.0)) {
                    count++;
                }
            }
        }
        return count;
}


static int32_t GDMarchingField_visit(GDMarchingField* this, int32_t x, int32_t y, double threshold, double fillValue, bool erase, int32_t count) {
        if (J_X(J_X(J_X(x < 0 || J_X(x >= J_X(((typeof(&GDMarchingField_columns)) java_virtual_method(this, "columns", "columns()", (void*) &GDMarchingField_columns))(this)))) || y < 0) || J_X(y >= J_X(((typeof(&GDMarchingField_rows)) java_virtual_method(this, "rows", "rows()", (void*) &GDMarchingField_rows))(this))))) {
            return count;
        }
        double old = J_X(J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), y))), x))));
        if (old == fillValue || (((bool) (erase ? old <= threshold : old >= threshold)))) {
            return count;
        }
        J_S(J_SET((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), y))), x)), fillValue));
        J_S(J_SET((*JAVA_AT(J_F(this->floodQueue), count)), J_X(J_X(y * J_X(((typeof(&GDMarchingField_columns)) java_virtual_method(this, "columns", "columns()", (void*) &GDMarchingField_columns))(this))) + x)));
        return count + 1;
}


void GDMarchingField_flood(GDMarchingField* this, double originX, double originY, double limit, double thickness, double cappingRatio, bool erase) {
        if (J_X(this == J_LS(GDMarchingField_staticInit(), GDMarchingField_EMPTY))) {
            return;
        }
        int32_t columns = J_X(J_X(((typeof(&GDMarchingField_columns)) java_virtual_method(this, "columns", "columns()", (void*) &GDMarchingField_columns))(this)));
        int32_t rows = J_X(J_X(((typeof(&GDMarchingField_rows)) java_virtual_method(this, "rows", "rows()", (void*) &GDMarchingField_rows))(this)));
        if (J_X(J_X(java_array_length(J_F(this->floodQueue))) < rows * columns)) {
            J_S(J_SET(this->floodQueue, J_X(JAVA_ARRAY_NEW(int32_t, rows * columns))));
        }
        double radius = J_X(J_X(thickness / J_F(this->cellWidth)));
        double fillValue = J_X(J_X((erase ? 0 : J_X(JAVA_MAX(limit, radius * radius * 1024.0 * 1024.0)))));
        int32_t count = J_X(J_X(GDMarchingField_visit(this, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(originX / J_F(this->cellWidth)))))), J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(originY / J_F(this->cellHeight)))))), limit, fillValue, erase, 0)));
        if (count == 0) {
            return;
        }
        for (int32_t i = 0; i < count; i++) {
            int32_t x = J_X(J_X(java_int32_remainder(J_L((*JAVA_AT(J_F(this->floodQueue), i))), columns)));
            int32_t y = J_X(J_X(java_int32_divide(J_L((*JAVA_AT(J_F(this->floodQueue), i))), columns)));
            J_S(count = J_X(GDMarchingField_visit(this, x - 1, y, limit, fillValue, erase, count)));
            J_S(count = J_X(GDMarchingField_visit(this, x + 1, y, limit, fillValue, erase, count)));
            J_S(count = J_X(GDMarchingField_visit(this, x, y - 1, limit, fillValue, erase, count)));
            J_S(count = J_X(GDMarchingField_visit(this, x, y + 1, limit, fillValue, erase, count)));
        }
        if (cappingRatio > 0.0 && thickness > 0.0) {
            for (int32_t i = 0; i < count; i++) {
                int32_t x = J_X(J_X(java_int32_remainder(J_L((*JAVA_AT(J_F(this->floodQueue), i))), columns)));
                int32_t y = J_X(J_X(java_int32_divide(J_L((*JAVA_AT(J_F(this->floodQueue), i))), columns)));
                if (J_X(J_X(J_X((J_X(x > 0 && J_X(J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), y))), x - 1))) != fillValue))) || (J_X(x + 1 < columns && J_X(J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), y))), x + 1))) != fillValue)))) || (J_X(y > 0 && J_X(J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), y - 1))), x))) != fillValue)))) || (J_X(y + 1 < rows && J_X(J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), y + 1))), x))) != fillValue))))) {
                    J_S(((typeof(&GDMarchingField_stroke8)) java_virtual_method(this, "stroke@8", "stroke(double|double|double|double|double|double|boolean|)", (void*) &GDMarchingField_stroke8))(this, J_X(((double) x) * J_F(this->cellWidth)), J_X(((double) y) * J_F(this->cellHeight)), J_X(((double) x) * J_F(this->cellWidth)), J_X(((double) y) * J_F(this->cellHeight)), thickness, cappingRatio, erase));
                    J_S(J_SET((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), y))), x)), fillValue));
                }
            }
        }
        J_S(J_SET(this->dirty, true));
        J_S(J_SET(this->hitboxesDirty, true));
}


int32_t GDMarchingField_width(GDMarchingField* this) {
        return J_X(J_F(this->width));
}


int32_t GDMarchingField_height(GDMarchingField* this) {
        return J_X(J_F(this->height));
}


int32_t GDMarchingField_columns(GDMarchingField* this) {
        return J_X(J_X(java_array_length(J_L((*JAVA_AT(J_F(this->values), 0))))));
}


int32_t GDMarchingField_rows(GDMarchingField* this) {
        return J_X(J_X(java_array_length(J_F(this->values))));
}


void GDMarchingField_setGridValue(GDMarchingField* this, int32_t column, int32_t row, double value) {
        if (J_X(J_X(J_X(J_X(J_X(this == J_LS(GDMarchingField_staticInit(), GDMarchingField_EMPTY)) || column < 0) || row < 0) || J_X(column >= J_X(((typeof(&GDMarchingField_columns)) java_virtual_method(this, "columns", "columns()", (void*) &GDMarchingField_columns))(this)))) || J_X(row >= J_X(((typeof(&GDMarchingField_rows)) java_virtual_method(this, "rows", "rows()", (void*) &GDMarchingField_rows))(this))))) {
            return;
        }
        if (J_X(J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), row))), column))) != value)) {
            J_S(J_SET((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), row))), column)), value));
            J_S(J_SET(this->dirty, true));
            J_S(J_SET(this->hitboxesDirty, true));
        }
}


void GDMarchingField_transform(GDMarchingField* this, double coefficient, double offset) {
        if (J_X(this == J_LS(GDMarchingField_staticInit(), GDMarchingField_EMPTY))) {
            return;
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->values)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(double*, row, java_iterator_7 == nullptr ? J_F(((double**) java_iterable_7)[java_index_7]) : (double*) java_iterator_next(java_iterator_7));
            for (int32_t x = 0; J_X(x < J_X(java_array_length(row))); x++) {
                J_S(J_SET((*JAVA_AT(row, x)), J_X((coefficient == 0.0 ? offset : J_X(J_X(coefficient * J_F((*JAVA_AT(row, x)))) + offset)))));
            }
            }
        }
        J_S(J_SET(this->dirty, true));
        J_S(J_SET(this->hitboxesDirty, true));
}


void GDMarchingField_clamp(GDMarchingField* this, double minimum, double maximum) {
        if (J_X(this == J_LS(GDMarchingField_staticInit(), GDMarchingField_EMPTY))) {
            return;
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->values)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(double*, row, java_iterator_7 == nullptr ? J_F(((double**) java_iterable_7)[java_index_7]) : (double*) java_iterator_next(java_iterator_7));
            for (int32_t x = 0; J_X(x < J_X(java_array_length(row))); x++) {
                J_S(J_SET((*JAVA_AT(row, x)), J_X(JAVA_MAX(minimum, J_X(JAVA_MIN(maximum, J_F((*JAVA_AT(row, x)))))))));
            }
            }
        }
        J_S(J_SET(this->dirty, true));
        J_S(J_SET(this->hitboxesDirty, true));
}


static double GDMarchingField_combine(double old, double value, const char* operation) {
    GDMarchingField_staticInit();
        {
            J_VAR(const char*, c23Text1, operation);
            switch (J_X((J_X(java_string_equals(c23Text1, "Addition")) ? 0 : J_X((J_X(java_string_equals(c23Text1, "Subtraction")) ? 1 : J_X((J_X(java_string_equals(c23Text1, "Multiplication")) ? 2 : J_X((J_X(java_string_equals(c23Text1, "Minimum")) ? 3 : -1))))))))) {
                case 0:
                    return old + value;
                case 1:
                    return old - value;
                case 2:
                    return old * value;
                case 3:
                    return J_X(J_X(JAVA_MIN(old, value)));
                default:
                    return J_X(J_X(JAVA_MAX(old, value)));
            }
        }
}


void GDMarchingField_hill(GDMarchingField* this, double centerX, double centerY, double height, double radius, double opacity, double cappingRatio, const char* operation) {
        if (J_X(J_X(this == J_LS(GDMarchingField_staticInit(), GDMarchingField_EMPTY)) || radius <= 0.0)) {
            return;
        }
        double peak = J_X(J_X(JAVA_MAX(1, height)));
        double scale = J_X(J_X(J_X(J_X(J_X(log(peak)) * J_F(this->cellWidth)) * J_F(this->cellWidth)) / (radius * radius)));
        double reach = radius * cappingRatio;
        int32_t firstX = J_X(J_X(JAVA_MAX(0, J_X(java_double_to_int32(J_X(floor(J_X((centerX - reach) / J_F(this->cellWidth)))))))));
        int32_t lastX = J_X(J_X(JAVA_MIN(J_X(J_X(((typeof(&GDMarchingField_columns)) java_virtual_method(this, "columns", "columns()", (void*) &GDMarchingField_columns))(this)) - 1), J_X(java_double_to_int32(J_X(ceil(J_X((centerX + reach) / J_F(this->cellWidth)))))))));
        int32_t firstY = J_X(J_X(JAVA_MAX(0, J_X(java_double_to_int32(J_X(floor(J_X((centerY - reach) / J_F(this->cellHeight)))))))));
        int32_t lastY = J_X(J_X(JAVA_MIN(J_X(J_X(((typeof(&GDMarchingField_rows)) java_virtual_method(this, "rows", "rows()", (void*) &GDMarchingField_rows))(this)) - 1), J_X(java_double_to_int32(J_X(ceil(J_X((centerY + reach) / J_F(this->cellHeight)))))))));
        for (int32_t y = firstY; y <= lastY; y++) {
            double dy = J_X(J_X(((double) y) - J_X(centerY / J_F(this->cellHeight))));
            for (int32_t x = firstX; x <= lastX; x++) {
                double dx = J_X(J_X(((double) x) - J_X(centerX / J_F(this->cellWidth))));
                double distanceSquared = J_X(J_X(JAVA_MAX(1.0 / ((double) (1024 * 1024)), dx * dx + dy * dy)));
                double strength = J_X(J_X(opacity * peak * J_X(exp(-distanceSquared * scale))));
                J_S(((typeof(&GDMarchingField_setGridValue)) java_virtual_method(this, "setGridValue", "setGridValue(int|int|double|)", (void*) &GDMarchingField_setGridValue))(this, x, y, J_X(GDMarchingField_combine(J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), y))), x))), strength, operation))));
            }
        }
}


double GDMarchingField_normal(GDMarchingField* this, double pointX, double pointY, int32_t component) {
        if (J_X(J_X(pointX < 0.0 || pointY < 0.0 || J_X(pointX > ((double) J_F(this->width)))) || J_X(pointY > ((double) J_F(this->height))))) {
            return 0.0;
        }
        if (J_X(J_X(J_X(((typeof(&GDMarchingField_rows)) java_virtual_method(this, "rows", "rows()", (void*) &GDMarchingField_rows))(this)) < 3) || J_X(J_X(((typeof(&GDMarchingField_columns)) java_virtual_method(this, "columns", "columns()", (void*) &GDMarchingField_columns))(this)) < 3))) {
            return ((double) ((component == 2 ? 1 : 0)));
        }
        double gridX = J_X(J_X(JAVA_MAX(1, J_X(JAVA_MIN(J_X(J_X(((typeof(&GDMarchingField_columns)) java_virtual_method(this, "columns", "columns()", (void*) &GDMarchingField_columns))(this)) - 2), J_X(pointX / J_F(this->cellWidth)))))));
        double gridY = J_X(J_X(JAVA_MAX(1, J_X(JAVA_MIN(J_X(J_X(((typeof(&GDMarchingField_rows)) java_virtual_method(this, "rows", "rows()", (void*) &GDMarchingField_rows))(this)) - 2), J_X(pointY / J_F(this->cellHeight)))))));
        int32_t column = J_X(J_X(java_double_to_int32(gridX)));
        int32_t row = J_X(J_X(java_double_to_int32(gridY)));
        double nx = 0.0;
        double ny = 0.0;
        double nz = 0.0;
        for (int32_t y = row; J_X(((double) y) <= J_X(ceil(gridY))); y++) {
            for (int32_t x = column; J_X(((double) x) <= J_X(ceil(gridX))); x++) {
                double z = J_X(J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), y))), x))));
                double left = J_X(J_X(J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), y))), x - 1))) - z));
                double right = J_X(J_X(J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), y))), x + 1))) - z));
                double top = J_X(J_X(J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), y - 1))), x))) - z));
                double bottom = J_X(J_X(J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), y + 1))), x))) - z));
                double l = J_X(J_X(1.0 / J_X(hypot(1, left))));
                double r = J_X(J_X(1.0 / J_X(hypot(1, right))));
                double t = J_X(J_X(1.0 / J_X(hypot(1, top))));
                double b = J_X(J_X(1.0 / J_X(hypot(1, bottom))));
                double distance = J_X(J_X(hypot(gridX - ((double) x), gridY - ((double) y))));
                double weight = (distance == 0.0 ? 1 : 1.0 / distance);
                nx += (left * l - right * r) * (t + b) * weight;
                ny += (top * t - bottom * b) * (l + r) * weight;
                nz += (l + r) * (t + b) * weight;
            }
        }
        double length = J_X(J_X(sqrt(nx * nx + ny * ny + nz * nz)));
        if (length == 0.0) {
            return ((double) ((component == 2 ? 1 : 0)));
        }
        return ((component == 0 ? nx : (component == 1 ? ny : nz))) / length;
}


void GDMarchingField_merge(GDMarchingField* this, GDMarchingField* source, const char* operation) {
        if (J_X(J_X(this == J_LS(GDMarchingField_staticInit(), GDMarchingField_EMPTY)) || J_X(source == J_LS(GDMarchingField_staticInit(), GDMarchingField_EMPTY)))) {
            return;
        }
        int32_t rows = J_X(J_X(JAVA_MIN(J_X(java_array_length(J_F(this->values))), J_X(java_array_length(J_F(source->values))))));
        int32_t columns = J_X(J_X(JAVA_MIN(J_X(java_array_length(J_L((*JAVA_AT(J_F(this->values), 0))))), J_X(java_array_length(J_L((*JAVA_AT(J_F(source->values), 0))))))));
        for (int32_t row = 0; row < rows; row++) {
            J_VAR(double*, output, J_L((*JAVA_AT(J_F(this->values), row))));
            J_VAR(double*, input, J_L((*JAVA_AT(J_F(source->values), row))));
            for (int32_t column = 0; column < columns; column++) {
                double old = J_X(J_F((*JAVA_AT(output, column))));
                double value = J_X(J_F((*JAVA_AT(input, column))));
                J_S(J_SET((*JAVA_AT(output, column)), J_X(GDMarchingField_combine(old, value, operation))));
                if (J_X(J_F((*JAVA_AT(output, column))) != old)) {
                    J_S(J_SET(this->dirty, true));
                    J_S(J_SET(this->hitboxesDirty, true));
                }
            }
        }
}


void GDMarchingField_clear(GDMarchingField* this) {
        int32_t columns = J_X(J_X(1 + J_X(java_double_to_int32(J_X(ceil(J_X(((double) J_F(this->width)) / J_F(this->cellWidth))))))));
        int32_t rows = J_X(J_X(1 + J_X(java_double_to_int32(J_X(ceil(J_X(((double) J_F(this->height)) / J_F(this->cellHeight))))))));
        if (J_X(J_X(J_X(java_array_length(J_F(this->values))) != rows) || J_X(J_X(java_array_length(J_L((*JAVA_AT(J_F(this->values), 0))))) != columns))) {
            J_S(J_SET(this->values, J_X(JAVA_ARRAY_NEW2(double, rows, columns))));
        } else {
            {
                J_VAR(void*, java_iterable_10, (void*) (J_F(this->values)));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(double*, row, java_iterator_10 == nullptr ? J_F(((double**) java_iterable_10)[java_index_10]) : (double*) java_iterator_next(java_iterator_10));
                J_S(Arrays_fill(row, 0.0));
                }
            }
        }
        J_S(J_SET(this->dirty, true));
        J_S(J_SET(this->hitboxesDirty, true));
}


void GDMarchingField_init(GDMarchingField* this, int32_t width, int32_t height, int32_t cellWidth, int32_t cellHeight) {
    GDMarchingField_register();
    GDMarchingField_staticInit();
    GDMarchingField_initFields(this);
        J_S(J_SET(this->width, width));
        J_S(J_SET(this->height, height));
        J_S(J_SET(this->cellWidth, J_X(JAVA_MAX(1, cellWidth))));
        J_S(J_SET(this->cellHeight, J_X(JAVA_MAX(1, cellHeight))));
        J_S(J_SET(this->values, J_X(JAVA_ARRAY_NEW2(double, J_X(1 + J_X(java_double_to_int32(J_X(ceil(J_X(((double) height) / J_F(this->cellHeight))))))), J_X(1 + J_X(java_double_to_int32(J_X(ceil(J_X(((double) width) / J_F(this->cellWidth)))))))))));
}

GDMarchingField* GDMarchingField_new(int32_t width, int32_t height, int32_t cellWidth, int32_t cellHeight) {
    GDMarchingField* this = JAVA_NEW(GDMarchingField);
    GDMarchingField_init(this, width, height, cellWidth, cellHeight);
    return this;
}


void GDMarchingField_stroke8(GDMarchingField* this, double startX, double startY, double endX, double endY, double radius, double cap, bool erase) {
        J_S(((typeof(&GDMarchingField_stroke9)) java_virtual_method(this, "stroke@9", "stroke(double|double|double|double|double|double|boolean|boolean|)", (void*) &GDMarchingField_stroke9))(this, startX, startY, endX, endY, radius, cap, erase, false));
}


// Java overloaded method: C needs a different name
void GDMarchingField_stroke9(GDMarchingField* this, double startX, double startY, double endX, double endY, double radius, double cap, bool erase, bool additive) {
        if (J_X(radius <= 0.0 || J_X(this == J_LS(GDMarchingField_staticInit(), GDMarchingField_EMPTY)))) {
            return;
        }
        double dx = endX - startX;
        double dy = endY - startY;
        double length2 = dx * dx + dy * dy;
        double r2 = radius * radius;
        double reach = J_X(J_X((cap <= 0.0 ? J_X((Double_staticInit(), Double_POSITIVE_INFINITY)) : cap * radius)));
        int32_t firstX = J_X(J_X(JAVA_MAX(0, J_X(java_double_to_int32(J_X(ceil(J_X((J_X(J_X(JAVA_MIN(startX, endX)) - reach)) / J_F(this->cellWidth)))))))));
        int32_t lastX = J_X(J_X(JAVA_MIN(J_X(J_X(java_array_length(J_L((*JAVA_AT(J_F(this->values), 0))))) - 1), J_X(java_double_to_int32(J_X(floor(J_X((J_X(J_X(JAVA_MAX(startX, endX)) + reach)) / J_F(this->cellWidth)))))))));
        int32_t firstY = J_X(J_X(JAVA_MAX(0, J_X(java_double_to_int32(J_X(ceil(J_X((J_X(J_X(JAVA_MIN(startY, endY)) - reach)) / J_F(this->cellHeight)))))))));
        int32_t lastY = J_X(J_X(JAVA_MIN(J_X(J_X(java_array_length(J_F(this->values))) - 1), J_X(java_double_to_int32(J_X(floor(J_X((J_X(J_X(JAVA_MAX(startY, endY)) + reach)) / J_F(this->cellHeight)))))))));
        for (int32_t row = firstY; row <= lastY; row++) {
            double y = J_X(J_X(J_X(((double) row) * J_F(this->cellHeight)) - startY));
            for (int32_t col = firstX; col <= lastX; col++) {
                double x = J_X(J_X(J_X(((double) col) * J_F(this->cellWidth)) - startX));
                double t = J_X(J_X((length2 == 0.0 ? 0 : J_X(JAVA_MAX(0, J_X(JAVA_MIN(1, (x * dx + y * dy) / length2)))))));
                double a = x - t * dx;
                double b = y - t * dy;
                double d2 = a * a + b * b;
                if (cap > 0.0 && d2 > cap * cap * r2) {
                    continue;
                }
                double old = J_X(J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), row))), col))));
                double strength = J_X(J_X(r2 / J_X(JAVA_MAX(d2, 0.000001))));
                double value = J_X(J_X((erase ? J_X(JAVA_MIN(old, d2 / r2)) : J_X((additive ? old + strength : J_X(JAVA_MAX(old, strength)))))));
                if (old != value) {
                    J_S(J_SET((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), row))), col)), value));
                    J_S(J_SET(this->dirty, true));
                    J_S(J_SET(this->hitboxesDirty, true));
                }
            }
        }
}


static int32_t* GDMarchingField_spans(GDMarchingField* this, bool vertical) {
        int32_t across = J_X(J_X((vertical ? J_F(this->height) : J_F(this->width))));
        int32_t along = J_X(J_X((vertical ? J_F(this->width) : J_F(this->height))));
        double step = J_X(J_X((vertical ? J_F(this->cellHeight) : J_F(this->cellWidth))));
        double stride = J_X(J_X((vertical ? J_F(this->cellWidth) : J_F(this->cellHeight))));
        int32_t axis = (vertical ? 1 : 0);
        int32_t cells = J_X(J_X((J_X((vertical ? J_X(java_array_length(J_F(this->values))) : J_X(java_array_length(J_L((*JAVA_AT(J_F(this->values), 0)))))))) - 1));
        int32_t strips = J_X(J_X((J_X((vertical ? J_X(java_array_length(J_L((*JAVA_AT(J_F(this->values), 0))))) : J_X(java_array_length(J_F(this->values)))))) - 1));
        bool inverse = J_X(J_X(!vertical && J_F(this->outside)));
        J_VAR(int32_t*, result, J_X(JAVA_ARRAY_NEW(int32_t, 128)));
        int32_t size = 0;
        for (int32_t offset = 0; offset < along; offset += 2) {
            int32_t index = J_X(J_X(java_double_to_int32((((double) offset) / stride))));
            if (index >= strips) {
                break;
            }
            double fraction = J_X(J_X(JAVA_MIN(1, (__builtin_fmod(((double) offset), stride) + 0.5) / stride)));
            int32_t start = -1;
            double previous = 0.0;
            bool wasInside = false;
            for (int32_t i = 0; i <= cells; i++) {
                double lo = J_X(J_X((vertical ? J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), i))), index))) : J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), index))), i))))));
                double hi = J_X(J_X((vertical ? J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), i))), index + 1))) : J_L((*JAVA_AT(J_L((*JAVA_AT(J_F(this->values), index + 1))), i))))));
                double value = lo + (hi - lo) * fraction;
                bool inside = J_X(J_X(inverse != (J_X(value >= J_F(this->threshold)))));
                if (inside != wasInside || (inside && i == cells)) {
                    int32_t edge = 0;
                    if (inside && wasInside) {
                        edge = across;
                    } else if (i == 0) {
                        edge = 0;
                    } else {
                        J_S(edge = J_X(JAVA_MIN(across, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X((J_X(((double) (i - 1)) + J_X((J_X(J_F(this->threshold) - previous)) / (value - previous)))) * step))))))));
                    }
                    if (inside && !wasInside) {
                        start = edge;
                    }
                    wasInside = inside;
                    if (!inside || i == cells) {
                        if (J_X(size + 4 > J_X(java_array_length(result)))) {
                            J_S(J_SETV(result, J_X(Arrays_copyOf(result, J_X(J_X(java_array_length(result)) * 2)))));
                        }
                        int32_t end = (inside ? across : edge);
                        int32_t thickness = J_X(J_X(JAVA_MIN(2, along - offset)));
                        if (end == start) {
                            previous = value;
                            continue;
                        }
                        if (J_X(J_X(J_X(size >= 4 && J_X(J_F((*JAVA_AT(result, size - 4 + axis))) == start)) && J_X(J_F((*JAVA_AT(result, size - 2 + axis))) == end - start)) && J_X(J_X(J_F((*JAVA_AT(result, size - 3 - axis))) + J_F((*JAVA_AT(result, size - 1 - axis)))) == offset))) {
                            J_S((*JAVA_AT(result, size - 1 - axis)) += thickness);
                            previous = value;
                            continue;
                        }
                        J_S(J_SET((*JAVA_AT(result, size++)), (vertical ? offset : start)));
                        J_S(J_SET((*JAVA_AT(result, size++)), (vertical ? start : offset)));
                        J_S(J_SET((*JAVA_AT(result, size++)), (vertical ? thickness : end - start)));
                        J_S(J_SET((*JAVA_AT(result, size++)), (vertical ? end - start : thickness)));
                    }
                }
                previous = value;
            }
        }
        return J_X(J_X(Arrays_copyOf(result, size)));
}


void GDMarchingField_draw(GDMarchingField* this) {
        if (J_F(this->dirty)) {
            J_S(J_SET(this->runs, J_X(GDMarchingField_spans(this, false))));
            if (J_X(J_X(java_array_length(J_F(this->pixels))) > 0)) {
                J_S(Arrays_fill(J_F(this->pixels), 0));
                J_S(J_SET(this->firstRow, J_F(this->height)));
                J_S(J_SET(this->lastRow, 0));
                for (int32_t i = 0; J_X(i < J_X(java_array_length(J_F(this->runs)))); i += 4) {
                    int32_t top = J_X(J_L((*JAVA_AT(J_F(this->runs), i + 1))));
                    int32_t bottom = J_X(J_X(top + J_L((*JAVA_AT(J_F(this->runs), i + 3)))));
                    J_S(J_SET(this->firstRow, J_X(JAVA_MIN(J_F(this->firstRow), top))));
                    J_S(J_SET(this->lastRow, J_X(JAVA_MAX(J_F(this->lastRow), bottom))));
                    for (int32_t y = top; y < bottom; y++) {
                        int32_t start = J_X(J_X(J_X(J_F(this->width) * y) + J_L((*JAVA_AT(J_F(this->runs), i)))));
                        J_S(Arrays_fill(J_F(this->pixels), start, J_X(start + J_L((*JAVA_AT(J_F(this->runs), i + 2)))), J_F(this->fill)));
                    }
                }
            }
            J_S(J_SET(this->dirty, false));
        }
}


void GDMarchingField_updateHitboxes(GDMarchingField* this) {
        if (J_F(this->hitboxesDirty)) {
            J_S(J_SET(this->bounds, J_X(GDMarchingField_spans(this, true))));
            J_S(J_SET(this->hitboxesDirty, false));
        }
}


int32_t* GDMarchingField_hitboxes(GDMarchingField* this) {
        return J_X(J_F(this->bounds));
}


void GDMarchingField_paintFill(GDMarchingField* this, Graphics* graphics) {
        if (J_X(J_F(this->lastRow) > J_F(this->firstRow))) {
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->pixels), J_X(J_F(this->firstRow) * J_F(this->width)), J_F(this->width), 0, J_F(this->firstRow), J_F(this->width), J_X(J_F(this->lastRow) - J_F(this->firstRow)), true); }));
        }
}


void GDMarchingField_paint(GDMarchingField* this, Graphics* graphics, GDWorldImage* image, int32_t x, int32_t y) {
        J_VAR(int32_t*, spans, J_F(this->runs));
        for (int32_t i = 0; J_X(i < J_X(java_array_length(spans))); i += 4) {
            J_S(({ void* c23_receiver = (void*) (image); ((typeof(&GDWorldImage_region)) java_virtual_method(c23_receiver, "region", "region(Graphics|int|int|int|int|int|int|)", (void*) &GDWorldImage_region))(c23_receiver, graphics, x, y, J_F((*JAVA_AT(spans, i))), J_F((*JAVA_AT(spans, i + 1))), J_F((*JAVA_AT(spans, i + 2))), J_F((*JAVA_AT(spans, i + 3)))); }));
        }
}

