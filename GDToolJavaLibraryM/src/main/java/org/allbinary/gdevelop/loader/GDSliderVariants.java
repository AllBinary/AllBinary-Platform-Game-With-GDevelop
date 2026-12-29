package org.allbinary.gdevelop.loader;

import org.json.JSONArray;
import org.json.JSONObject;

/** Resolve a modern slider variant into the legacy child descriptors consumed by the XSLs. */
final class GDSliderVariants {
    private static JSONObject named(final JSONArray values, final String name) throws Exception {
        if (values != null) {
            for (int index = 0; index < values.length(); index++) {
                final JSONObject value = values.getJSONObject(index);
                if (name.equals(value.optString("name"))) { return value; }
            }
        }
        return new JSONObject();
    }

    private void resolve(final JSONObject scope, final JSONObject definition) throws Exception {
        final JSONArray objects = scope.optJSONArray("objects");
        if (objects == null) { return; }
        for (int index = 0; index < objects.length(); index++) {
            final JSONObject slider = objects.getJSONObject(index);
            if (!"PanelSpriteSlider::PanelSpriteSlider".equals(slider.optString("type")) || slider.has("childrenContent")) { continue; }
            final JSONObject variant = GDSliderVariants.named(definition.optJSONArray("variants"),slider.optString("variant"));
            final JSONArray parts = variant.has("objects") ? variant.getJSONArray("objects") : definition.optJSONArray("objects");
            if (parts == null) { continue; }
            final JSONObject content = new JSONObject();
            for (int position = 0; position < parts.length(); position++) {
                final JSONObject part = parts.getJSONObject(position);
                final JSONObject data = new JSONObject((part.has("content") ? part.getJSONObject("content") : part).toString());
                if ("Label".equals(part.optString("name")) && data.opt("color") instanceof String) {
                    final String[] rgb = data.getString("color").split(";");
                    final JSONObject color = new JSONObject();
                    color.put("r",Integer.parseInt(rgb[0]));
                    color.put("g",Integer.parseInt(rgb[1]));
                    color.put("b",Integer.parseInt(rgb[2]));
                    data.put("color",color);
                }
                content.put(part.getString("name"),data);
            }
            slider.put("childrenContent",content);
        }
    }

    private void resolveUnits(final JSONObject scope, final JSONObject definition) throws Exception {
        final JSONArray objects = scope.optJSONArray("objects");
        if (objects == null) { return; }
        for (int index = 0; index < objects.length(); index++) {
            final JSONObject bar = objects.getJSONObject(index);
            if (!"TiledUnitsBar::TiledUnitsBar".equals(bar.optString("type"))) { continue; }
            final JSONObject variant = GDSliderVariants.named(definition.optJSONArray("variants"), bar.optString("variant"));
            final JSONObject fill = GDSliderVariants.named(variant.optJSONArray("objects"), "FillBar");
            final JSONObject placement = GDSliderVariants.named(variant.optJSONArray("instances"), "FillBar");
            if (fill.optString("texture").isEmpty() || !placement.has("width")) { continue; }
            final JSONObject content = bar.optJSONObject("content");
            final int width = content != null && content.has("UnitWidth") ? content.getInt("UnitWidth") : fill.getInt("width");
            if (width <= 0) { continue; }
            bar.put("type","TiledSpriteObject::TiledSprite");
            bar.put("texture",fill.getString("texture"));
            bar.put("width",placement.getInt("width"));
            bar.put("height",placement.getInt("height"));
            bar.put("gdUnitWidth",width);
        }
    }

    /** A continuous bar has no indexed sprite. Use the native read-only meter for unbaked variants. */
    private void resolveBars(final JSONObject scope, final JSONObject definition) throws Exception {
        final JSONArray objects = scope.optJSONArray("objects");
        if (objects == null) { return; }
        for (int i = 0; i < objects.length(); i++) {
            final JSONObject bar = objects.getJSONObject(i);
            if (!"PanelSpriteContinuousBar::PanelSpriteContinuousBar".equals(bar.optString("type"))
                    || bar.has("barMaximum") || bar.has("animations")) { continue; }
            final JSONObject settings = bar.optJSONObject("content");
            if (settings == null || !settings.has("MaxValue")) { continue; }
            final JSONObject variant = GDSliderVariants.named(definition.optJSONArray("variants"), bar.optString("variant"));
            final double maximum = settings.getDouble("MaxValue");
            final double initial = settings.has("InitialValue") ? settings.getDouble("InitialValue") : 0;
            if (!Double.isFinite(maximum) || !Double.isFinite(initial)) { throw new IllegalArgumentException("Invalid continuous bar range"); }
            bar.put("type","PrimitiveDrawing::Drawer");
            bar.put("gdContinuousBar",true);
            // Parsed project numbers can be read with getInt even when optInt returns its fallback.
            final int minX = variant.has("areaMinX") ? variant.getInt("areaMinX") : 0;
            final int minY = variant.has("areaMinY") ? variant.getInt("areaMinY") : 0;
            final int maxX = variant.has("areaMaxX") ? variant.getInt("areaMaxX") : 256;
            final int maxY = variant.has("areaMaxY") ? variant.getInt("areaMaxY") : 24;
            bar.put("gdBarWidth",Math.max(1,maxX - minX));
            bar.put("gdBarHeight",Math.max(1,maxY - minY));
            bar.put("gdBarMaximum",Math.max(0,maximum));
            bar.put("gdBarInitial",initial);
            bar.put("fillColor",new JSONObject().put("r",24).put("g",119).put("b",211));
            bar.put("outlineColor",new JSONObject().put("r",0).put("g",0).put("b",0));
            bar.put("outlineSize",0);
            bar.put("outlineOpacity",0);
            bar.put("fillOpacity",255);
            bar.put("absoluteCoordinates",false);
            bar.put("clearBetweenFrames",true);
            bar.put("antialiasing","none");
        }
    }

    private void resolveSwitches(final JSONObject scope, final JSONObject definition) throws Exception {
        final JSONArray objects = scope.optJSONArray("objects");
        if (objects == null) { return; }
        for (int i = 0; i < objects.length(); i++) {
            final JSONObject button = objects.getJSONObject(i);
            if (!"SpriteToggleSwitch::SpriteToggleSwitch".equals(button.optString("type"))) { continue; }
            final JSONObject variant = GDSliderVariants.named(definition.optJSONArray("variants"),button.optString("variant"));
            final JSONObject state = GDSliderVariants.named(variant.has("objects") ?
                    variant.getJSONArray("objects") : definition.optJSONArray("objects"),"State");
            final JSONArray images = state.optJSONArray("animations");
            final JSONObject off = GDSliderVariants.named(images,"Unchecked");
            final JSONObject on = GDSliderVariants.named(images,"Checked");
            if (!off.has("directions") || !on.has("directions")) { continue; }
            final JSONObject content = button.optJSONObject("content");
            button.put("type","Sprite");
            button.put("gdToggle",content != null && content.optBoolean("IsChecked",false));
            // Sprite resource loaders must use the animation list, not the old one-image content path.
            button.remove("content");
            button.put("animations",new JSONArray().put(off).put(on));
        }
    }

    void prepare(final JSONObject game) throws Exception {
        final JSONObject switches = GDSliderVariants.named(game.optJSONArray("eventsFunctionsExtensions"),"SpriteToggleSwitch");
        if (switches.has("eventsBasedObjects")) {
            final JSONObject definition = GDSliderVariants.named(switches.getJSONArray("eventsBasedObjects"),"SpriteToggleSwitch");
            this.resolveSwitches(game,definition);
            final JSONArray scenes = game.getJSONArray("layouts");
            for (int i = 0; i < scenes.length(); i++) { this.resolveSwitches(scenes.getJSONObject(i),definition); }
        }
        final JSONObject bars = GDSliderVariants.named(game.optJSONArray("eventsFunctionsExtensions"), "PanelSpriteContinuousBar");
        if (bars.has("eventsBasedObjects")) {
            final JSONObject definition = GDSliderVariants.named(bars.getJSONArray("eventsBasedObjects"),"PanelSpriteContinuousBar");
            this.resolveBars(game,definition);
            final JSONArray scenes = game.getJSONArray("layouts");
            for (int i = 0; i < scenes.length(); i++) { this.resolveBars(scenes.getJSONObject(i),definition); }
        }
        final JSONObject units = GDSliderVariants.named(game.optJSONArray("eventsFunctionsExtensions"),"TiledUnitsBar");
        if (units.has("eventsBasedObjects")) {
            final JSONObject definition = GDSliderVariants.named(units.getJSONArray("eventsBasedObjects"),"TiledUnitsBar");
            this.resolveUnits(game,definition);
            final JSONArray scenes = game.getJSONArray("layouts");
            for (int index = 0; index < scenes.length(); index++) {
                this.resolveUnits(scenes.getJSONObject(index),definition);
            }
        }
        final JSONObject extension = GDSliderVariants.named(game.optJSONArray("eventsFunctionsExtensions"),"PanelSpriteSlider");
        final JSONObject object = GDSliderVariants.named(extension.optJSONArray("eventsBasedObjects"),"PanelSpriteSlider");
        if (!object.has("objects")) { return; }
        this.resolve(game,object);
        final JSONArray layouts = game.getJSONArray("layouts");
        for (int i = 0; i < layouts.length(); i++) { this.resolve(layouts.getJSONObject(i),object); }
    }
}
