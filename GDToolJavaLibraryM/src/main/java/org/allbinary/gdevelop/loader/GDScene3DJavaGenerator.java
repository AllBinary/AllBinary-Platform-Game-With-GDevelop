package org.allbinary.gdevelop.loader;

import java.io.DataInputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.HashMap;
import java.math.BigInteger;
import java.security.MessageDigest;
import java.util.Locale;
import java.util.Base64;
import org.json.JSONArray;
import org.json.JSONObject;

/** Compile the same Scene3D data and event blocks for JOGL, Android GLES or PlayN WebGL. */
public final class GDScene3DJavaGenerator {
    private final boolean android=Boolean.getBoolean("gd.scene3d.android");
    private final boolean web = Boolean.getBoolean("gd.scene3d.web");
    private final String labelType=this.web ? "Caption" : this.android ? "GDGlesLabel" : "GDSceneLabel";
    private final String actorType=this.web ? "Actor" : this.android ? "GlesActor" : "Piece";
    private final String buttonType=this.android ? "GlesButton" : "Button";
    private final String sceneType=this.web ? "GDWebScene" : this.android ? "GDGlesScene" : "GDJoglScene";
    private final String projectType=this.web ? "GDWebProject" : this.android ? "GDAndroidProject" : "GDScene3DProject";
    final String lightingType=this.web ? "GDWebScene" : this.android ? "GDGlesScene" : "GDLighting3D";
    private final StringBuilder start = new StringBuilder();
    private final StringBuilder faceTextures=new StringBuilder();

    void faceTexture(final String texture) {
        this.faceTextures.append("        this.faceAssets.add(").append(texture).append(");\n");
    }
    private final StringBuilder placements = new StringBuilder();
    void enablePinch() { this.start.append("        this.pinchEnabled=true;\n"); }
    private final StringBuilder drag = new StringBuilder();
    private final StringBuilder drop = new StringBuilder();
    private final StringBuilder done = new StringBuilder();
    private final StringBuilder frame = new StringBuilder();
    private final StringBuilder click = new StringBuilder();
    private final HashMap<String,String> files = new HashMap<>();
    private final HashMap<String,String> fileSources = new HashMap<>();
    private final HashMap<String,int[]> imageSizes=new HashMap<>();
    private String screenOrientation="";
    private final HashMap<String,HashMap<String,Double>> clipDurations=new HashMap<>();
    private Path sceneAssets=Paths.get(".");
    private String sceneName="";
    private final HashMap<String,Integer> layoutIndices=new HashMap<>();
    private final HashMap<String,Boolean> groupNames=new HashMap<>();
    boolean isTeam(final String name) { return this.groupNames.containsKey(name); }
    int layoutIndex(final String name) {
        if (!this.layoutIndices.containsKey(name)) { throw new IllegalArgumentException("Unknown layout "+name); }
        return this.layoutIndices.get(name);
    }
    String layoutName() { return this.sceneName; }
    boolean isEmitter(final String name) {
        return this.objects.containsKey(name) && "ParticleEmitter3D::ParticleEmitter3D".equals(this.objects.get(name).getString("type"));
    }
    boolean isText(final String name) {
        final String type=this.objects.get(name).getString("type");
        return "BitmapText::BitmapTextObject".equals(type) || "TextObject::Text".equals(type);
    }
    private JSONArray extensions=new JSONArray();
    boolean hockeyControls;

    // Sanitized models sometimes have a different origin and aspect ratio. A
    // hidden static collider can specify the top plane of a decorative model.
    private boolean supportsPlayfield(final JSONObject placed,final JSONObject model,final JSONArray instances) {
        if (System.getProperty("gd.offline.unavailableServices","").isEmpty()
                || !"ModelOrigin".equals(model.optString("originLocation")) || decimal(model,"rotationX",0)!=90
                || decimal(placed,"angle",0)!=0 || !placed.optString("layer").isEmpty()) { return false; }
        final double width=decimal(model,"width",0);
        final double height=decimal(model,"height",0);
        if (width<=0 || height<=0 || Math.min(width,height)<4*decimal(model,"depth",0)) { return false; }
        for (int i=0;i<instances.length();i++) {
            final JSONObject area=instances.getJSONObject(i);
            if (!area.optBoolean("hidden",false) || !area.optBoolean("customSize",false)) { continue; }
            final double across=decimal(area,"width",0);
            final double along=decimal(area,"height",0);
            if (across<0.7*width || across>width || along<0.7*height || along>height
                    || decimal(area,"x",0)+across/2!=decimal(placed,"x",0)
                    || decimal(area,"y",0)+along/2!=decimal(placed,"y",0)) { continue; }
            if (!this.objects.containsKey(area.optString("name"))) { continue; }
            final JSONObject box=this.objects.get(area.getString("name"));
            if (!"Scene3D::Cube3DObject".equals(box.getString("type"))) { continue; }
            final double depth=decimal(area,"depth",decimal(box.getJSONObject("content"),"depth",0));
            if (decimal(area,"z",0)+depth!=decimal(placed,"z",0)) { continue; }
            final JSONArray behaviors=rows(box,"behaviors");
            for (int b=0;b<behaviors.length();b++) {
                final JSONObject behavior=behaviors.getJSONObject(b);
                if ("Physics3D::Physics3DBehavior".equals(behavior.optString("type"))
                        && "Static".equals(behavior.optString("bodyType"))) { return true; }
            }
        }
        return false;
    }

    // Resolve each composed control to its authored child objects. Names stay unique
    // when a scene contains several instances of the same custom object.
    private void controlParts(final JSONArray placed,final JSONObject instance,final String type,final int serial,final StringBuilder code) {
        final String name=instance.getString("name");
        final JSONObject controls=named(this.extensions,"AirHockeyUI");
        final JSONObject definition=named(rows(controls,"eventsBasedObjects"),type.substring(type.indexOf("::")+2));
        String prefix=name+"#";
        if (type.endsWith("::UI_Scoreboard")) {
            code.append("        this.numbers.put(\"$scoreboardY\",").append(instance.getDouble("y")).append(");\n");
        }
        if (type.endsWith("::UI_CountryTile")) {
            prefix+=serial+"#";
            code.append("        this.overlayProxy(").append(literal(name)).append(",").append(instance.getDouble("x"))
                    .append(",").append(instance.getDouble("y")).append(",").append(definition.getDouble("areaMaxX"))
                    .append(",").append(definition.getDouble("areaMaxY")).append(");\n");
            objectFields(code,"",rows(instance,"initialVariables"));
            code.append("        this.last().initialStrings.put(\"$prefix\",").append(literal(prefix)).append(");\n");
        }
        final JSONArray parts=rows(definition,"instances");
        for (int index=0;index<parts.length();index++) {
            final JSONObject part=new JSONObject(parts.getJSONObject(index).toString());
            final String id=part.getString("name");
            final JSONObject child=new JSONObject(named(rows(definition,"objects"),id).toString());
            child.put("name",prefix+id);
            part.put("name",prefix+id);
            part.put("x",instance.getDouble("x")+part.getDouble("x"));
            part.put("y",instance.getDouble("y")+part.getDouble("y"));
            part.put("layer",instance.optString("layer"));
            this.objects.put(prefix+id,child);
            placed.put(part);
        }
    }
    private JSONArray globalVariables=new JSONArray();
    private JSONArray externalLayouts=new JSONArray();
    boolean dynamicLayouts;
    private JSONArray sheets=new JSONArray();

    JSONArray linkedEvents(final String name) {
        return rows(named(this.sheets,name),"events");
    }

    private static boolean hasDynamicPlacement(final JSONArray events) {
        for (int i=0;i<events.length();i++) {
            final JSONObject event=events.getJSONObject(i);
            if (event.optBoolean("disabled",false)) { continue; }
            final JSONArray actions=rows(event,"actions");
            for (int j=0;j<actions.length();j++) {
                final JSONObject op=actions.getJSONObject(j);
                if ("BuiltinExternalLayouts::CreateObjectsFromExternalLayout".equals(type(op))) {
                    final String layout=op.getJSONArray("parameters").getString(1).trim();
                    if (layout.length()<2 || !layout.startsWith("\"") || layout.indexOf('"',1)!=layout.length()-1) { return true; }
                }
            }
            if (hasDynamicPlacement(rows(event,"events"))) { return true; }
        }
        return false;
    }

    private static void reserve(final JSONObject instance,final StringBuilder code) {
        if (instance.has("layoutSource")) {
            code.append("        this.placements.reserve(").append(literal(instance.getString("layoutSource"))).append(");\n");
        }
    }

    private void playerBody(final JSONObject object,final JSONObject instance,final JSONObject sprite,final StringBuilder code) {
        final String name=instance.getString("name");
        final int[] size=this.imageSizes.getOrDefault(sprite.getString("image").replace('\\','/'),new int[]{1,1});
        code.append("        this.bombs.body(").append(literal(name)).append(",")
            .append(instance.getDouble("x")).append(",").append(instance.getDouble("y")).append(",")
            .append(size[0]).append(",").append(size[1]).append(");\n");
        objectFields(code,"",rows(object,"variables"));
        objectFields(code,"",rows(instance,"initialVariables"));
        final JSONArray specs=rows(object,"behaviors");
        for (int i=0;i<specs.length();i++) {
            final JSONObject spec=specs.getJSONObject(i);
            switch (spec.getString("type")) {
                case "Player::PlayerBehavior":
                    code.append("        this.bombs.player(this.last(),").append((int)decimal(spec,"Id",0)).append(");\n");
                    break;
                case "Respawn::Respawn":
                    code.append("        this.last().variables.put(\"InvincibilityTime\",").append(decimal(spec,"InvincibilityTime",0)).append(");\n");
                    break;
                case "TopDownMovementBehavior::TopDownMovementBehavior":
                    code.append("        this.last().variables.put(\"TopDownSpeed\",").append(decimal(spec,"maxSpeed",0)).append(");\n");
                    break;
            }
        }
        reserve(instance,code);
    }

    private final HashMap<JSONObject,Boolean> placedLayouts=new HashMap<>();
    private final HashMap<String,JSONObject> objects = new HashMap<>();

    private static double decimal(final JSONObject value, final String property, final double fallback) {
        return value.has(property) ? value.getDouble(property) : fallback;
    }

    private static String literal(final String value) {
        return JSONObject.quote(value).replace("\\/","/");
    }

    private static String unquote(final String value) {
        return value.length() >= 2 && value.startsWith("\"") && value.endsWith("\"") ? value.substring(1,value.length()-1) : value;
    }

    private static String local(final String name) {
        for (int i=0;i<name.length();i++) {
            if (!Character.isJavaIdentifierPart(name.charAt(i))) { throw new IllegalArgumentException(name); }
        }
        return "local_" + name;
    }

    static String number(final String expression, final String target) {
        final String value = expression.trim();
        if (value.startsWith("RandomWithStep(") && value.endsWith(")")) {
            final int first = value.indexOf(',');
            final int second = value.indexOf(',',first+1);
            return "randomStep(" + number(value.substring(15,first),target) + ","
                    + number(value.substring(first+1,second),target) + "," + number(value.substring(second+1,value.length()-1),target) + ")";
        }
        if (!target.isEmpty() && value.startsWith(target + ".")) {
            final String member = value.substring(target.length()+1);
            if ("X()".equals(member)) { return "picked.x"; }
            if ("Y()".equals(member)) { return "picked.y"; }
            return "picked.variables.getOrDefault(" + literal(member) + ",0.0)";
        }
        try {
            final double parsed = Double.parseDouble(value);
            if (!Double.isFinite(parsed)) { throw new IllegalArgumentException(value); }
            return Double.toString(parsed);
        } catch (final NumberFormatException variable) {
            return local(value);
        }
    }

    private static String type(final JSONObject instruction) {
        return instruction.getJSONObject("type").getString("value");
    }

    // Older GD projects use the French IDs in both startup and per-frame instructions.
    // Decode them once while loading the scene so layout placement and frame emission agree.
    static void readLegacyInstructions(final JSONArray events) {
        for (int i=0;i<events.length();i++) {
            final JSONObject event=events.getJSONObject(i);
            final JSONArray conditions=rows(event,"conditions");
            for (int j=0;j<conditions.length();j++) {
                final JSONObject kind=conditions.getJSONObject(j).getJSONObject("type");
                if ("DepartScene".equals(kind.optString("value"))) { kind.put("value","SceneJustBegins"); }
            }
            final JSONArray actions=rows(event,"actions");
            for (int j=0;j<actions.length();j++) {
                final JSONObject kind=actions.getJSONObject(j).getJSONObject("type");
                switch (kind.optString("value")) {
                    case "Cache": kind.put("value","Hide"); break;
                    case "Montre": kind.put("value","Show"); break;
                    case "CentreCamera": kind.put("value","CenterCameraOnObject"); break;
                    case "ChangePlan": kind.put("value","SetZOrder"); break;
                    case "MettreAutour": kind.put("value","PutAroundObject"); break;
                    case "MettreX": kind.put("value","SetX"); break;
                    case "MettreXY": kind.put("value","SetXY"); break;
                    case "MettreY": kind.put("value","SetY"); break;
                    default: break;
                }
            }
            if (event.has("events")) { GDScene3DJavaGenerator.readLegacyInstructions(event.getJSONArray("events")); }
        }
    }

    private static JSONArray rows(final JSONObject data, final String key) {
        if (data.has(key)) { return data.getJSONArray(key); }
        return new JSONArray();
    }

    private static void assign(final JSONArray params, final int index) {
        if (!"=".equals(params.getString(index))) { throw new IllegalArgumentException("Expected assignment " + params); }
    }

    String asset(final String name) {
        if (name.isEmpty()) { return literal(""); }
        final String key = name.replace('\\','/');
        if (!this.files.containsKey(key)) { throw new IllegalArgumentException("Undeclared resource " + name); }
        return literal(this.files.get(key));
    }

    boolean heightMap(final String name) {
        return this.objects.containsKey(name) && "HeightMap3D::HeightMap3D".equals(this.objects.get(name).optString("type"));
    }

    private boolean rollingTerrain;
    private final HashMap<String,String> overlayTemplates=new HashMap<>();
    private boolean panelLayout;
    private boolean widgetLayout;
    boolean tweenLayout;
    boolean tweenText(final String name) {
        return this.objects.containsKey(name) && "TextObject::Text".equals(this.objects.get(name).optString("type"))
                && ((this.dynamicLayouts && rows(this.objects.get(name),"variables").length()>0) ||
                    this.tweenLayout && rows(this.objects.get(name),"behaviors").toString().contains("Tween::TweenBehavior"));
    }
    boolean widgetLayout() { return this.widgetLayout; }
    boolean bar(final String name) {
        if (!this.objects.containsKey(name)) { return false; }
        final String kind=this.objects.get(name).getString("type");
        return "PanelSpriteContinuousBar::PanelSpriteContinuousBar".equals(kind) || "TiledUnitsBar::TiledUnitsBar".equals(kind);
    }
    private static void objectFields(final StringBuilder code,final String prefix,final JSONArray children) {
        for (int n=0;n<children.length();n++) {
            final JSONObject field=children.getJSONObject(n);
            final String key=prefix+field.getString("name");
            switch (field.getString("type")) {
                case "structure": objectFields(code,key+".",rows(field,"children")); break;
                case "string":
                    code.append("        this.last().initialStrings.put(").append(literal(key)).append(",")
                            .append(literal(field.optString("value"))).append(");\n");
                    break;
                case "array":
                    if (rows(field,"children").length()>0) { throw new IllegalArgumentException("Nonempty nested array "+key); }
                    break;
                default:
                    final double value="boolean".equals(field.optString("type"))?(field.getBoolean("value")?1.0:0.0):decimal(field,"value",0);
                    code.append("        this.last().variables.put(").append(literal(key)).append(",").append(value).append(");\n");
            }
        }
    }
    boolean overlayTemplate(final String name) { return this.overlayTemplates.containsKey(name); }
    boolean panelLayout() { return this.panelLayout; }

    private final HashMap<String,Boolean> cursorAreas=new HashMap<>();
    private final HashMap<String,Boolean> lightSlots=new HashMap<>();
    private final HashMap<String,JSONArray> savedFields=new HashMap<>();

    private void registerFields(final JSONArray variables) {
        for (int i=0;i<variables.length();i++) {
            final JSONObject item=variables.getJSONObject(i);
            if ("structure".equals(item.optString("type"))) {
                this.savedFields.put(item.getString("name"),rows(item,"children"));
            }
        }
    }

    String storageAction(final String operation,final JSONArray parameters) {
        final boolean load="JSONToVariableStructure2".equals(operation);
        final String text=parameters.optString(2).trim();
        if (!load && !("EcrireFichierTxt".equals(operation) && text.startsWith("ToJSON(") && text.endsWith(")"))) {
            return GDScene3DFrameCode.storageAction(operation,parameters);
        }
        final String name=load ? parameters.getString(1) : text.substring(7,text.length()-1).trim();
        if (!this.savedFields.containsKey(name)) { throw new IllegalArgumentException("Undeclared structure "+name); }
        final JSONArray fields=this.savedFields.get(name);
        final StringBuilder result=new StringBuilder("try { final JSONObject savedData=new JSONObject(");
        if (load) { result.append(GDScene3DFrameCode.textExpression(parameters.getString(0))); }
        result.append("); ");
        for (int i=0;i<fields.length();i++) {
            final JSONObject field=fields.getJSONObject(i);
            final String member=field.getString("name");
            final String key=literal(name+"."+member);
            final String target;
            final String current;
            final String read;
            switch (field.getString("type")) {
                case "boolean":
                    target="this.numbers";
                    current="this.variable("+key+")!=0";
                    read="savedData.optBoolean("+literal(member)+","+current+") ? 1.0 : 0.0";
                    break;
                case "number":
                    target="this.numbers";
                    current="this.variable("+key+")";
                    read="savedData.optDouble("+literal(member)+","+current+")";
                    break;
                case "string":
                    target="this.strings";
                    current="this.strings.getOrDefault("+key+",\"\")";
                    read="savedData.optString("+literal(member)+","+current+")";
                    break;
                default: throw new IllegalArgumentException("Unsupported stored field "+name+"."+member);
            }
            if (load) { result.append(target).append(".put(").append(key).append(",").append(read).append("); "); }
            else { result.append("savedData.put(").append(literal(member)).append(",").append(current).append("); "); }
        }
        if (!load) {
            result.append("this.saveText(").append(GDScene3DFrameCode.textExpression(parameters.getString(0))).append(",")
                    .append(GDScene3DFrameCode.textExpression(parameters.getString(1))).append(",savedData.toString()); ");
        }
        return result.append(load ? "} catch (final JSONException malformed) { /* Preserve defaults. */ }"
                : "} catch (final JSONException failure) { throw new IllegalStateException(failure); }").toString();
    }

    boolean lightSlot(final String name) { return this.lightSlots.containsKey(name); }

    private static boolean createsLight(final JSONArray events, final String name) {
        for (int i=0;i<events.length();i++) {
            final JSONObject event=events.getJSONObject(i);
            final JSONArray actions=rows(event,"actions");
            for (int n=0;n<actions.length();n++) {
                final JSONObject action=actions.getJSONObject(n);
                if ("Create".equals(type(action)) && name.equals(action.getJSONArray("parameters").optString(1))) {
                    return true;
                }
            }
            if (GDScene3DJavaGenerator.createsLight(rows(event,"events"),name)) { return true; }
        }
        return false;
    }

    private void overlayDeclarations(final JSONArray events) {
        for (int i=0;i<events.length();i++) {
            final JSONObject event=events.getJSONObject(i);
            final JSONArray conditions=rows(event,"conditions");
            for (int j=0;j<conditions.length();j++) {
                final JSONObject condition=conditions.getJSONObject(j);
                if ("IsCursorOnObject".equals(type(condition))) {
                    this.cursorAreas.put(condition.getJSONArray("parameters").getString(0),true);
                }
            }
            final JSONArray actions=rows(event,"actions");
            for (int j=0;j<actions.length();j++) {
                final JSONObject action=actions.getJSONObject(j);
                if ("AnimatableCapability::AnimatableBehavior::SetName".equals(type(action))) {
                    final String target=action.getJSONArray("parameters").getString(0);
                    if (this.objects.containsKey(target) && "Sprite".equals(this.objects.get(target).getString("type"))) {
                        this.overlayTemplates.put(target,"");
                    }
                }
                if (!"Create".equals(type(action))) { continue; }
                final JSONArray p=action.getJSONArray("parameters");
                final String name=p.optString(1);
                if (this.objects.containsKey(name) && !p.optString(4).isEmpty()) {
                    final String type=this.objects.get(name).getString("type");
                    if ("Sprite".equals(type) || "TextObject::Text".equals(type)) {
                        this.overlayTemplates.put(name,unquote(p.getString(4)));
                    }
                }
            }
            this.overlayDeclarations(rows(event,"events"));
        }
    }
    private void heightMaps(final StringBuilder code,final JSONArray objects) {
        this.rollingTerrain=false;
        for (int i=0;i<objects.length();i++) {
            final JSONObject object=objects.getJSONObject(i);
            final String name=object.getString("name");
            if (!this.heightMap(name)) { continue; }
            final JSONObject settings=object.getJSONObject("content");
            boolean physical=false;
            final JSONArray behaviors=rows(object,"behaviors");
            for (int j=0;j<behaviors.length();j++) {
                if ("HeightMap3D::PhysicsHeightMap3D".equals(behaviors.getJSONObject(j).getString("type"))) { physical=true; }
            }
            code.append("        this.fields.define(").append(literal(name)).append(",")
                    .append(settings.getInt("GridDimensionX")).append(",").append(settings.getInt("GridDimensionY")).append(",")
                    .append(literal(settings.getString("Color"))).append(",").append(physical).append(");\n");
            this.rollingTerrain=true;
        }
        if (!this.rollingTerrain) { return; }
        final JSONObject extension=named(this.extensions,"EndlessTerrain");
        final JSONObject loaded=named(extension.getJSONArray("eventsFunctions"),"onSceneLoaded");
        for (int i=0;i<loaded.getJSONArray("events").length();i++) {
            final JSONArray operations=rows(loaded.getJSONArray("events").getJSONObject(i),"actions");
            for (int j=0;j<operations.length();j++) {
                final JSONObject action=operations.getJSONObject(j);
                final JSONArray p=action.getJSONArray("parameters");
                switch (type(action)) {
                    case "Noise::Create": break;
                    case "Noise::SetFrequency": case "Noise::SetOctaves": case "Noise::SetLacunarity": case "Noise::SetPersistence":
                        code.append("        this.fields.configure(").append(literal(type(action))).append(",").append(p.getDouble(1)).append(");\n");
                        break;
                    default: throw new IllegalArgumentException(type(action));
                }
            }
        }
    }

    private void actions(final StringBuilder code, final JSONObject event, final boolean initial, final boolean pickAll) {
        final JSONArray list = rows(event,"actions");
        for (int i=0;i<list.length();i++) {
            final JSONObject op = list.getJSONObject(i);
            final JSONArray p = op.getJSONArray("parameters");
            final String name = p.optString(0,"");
            if (GDScene3DFrameCode.offlineRequest(type(op))) {
                code.append("        ").append(GDScene3DFrameCode.unavailable(type(op),p)).append(";\n");
                continue;
            }
            switch (type(op)) {
                case "Terrain3D::Terrain3D::PutOnGround":
                    code.append("        this.placeOnGround(").append(literal(name)).append(",").append(literal(p.getString(1))).append(");\n");
                    break;
                case "Terrain3D::Terrain3D::PaintLayer":
                case "Terrain3D::Terrain3D::PaintLayerAlongLine":
                case "Terrain3D::Terrain3D::FlattenGround":
                    final boolean line=type(op).endsWith("AlongLine");
                    final boolean flatten=type(op).endsWith("FlattenGround");
                    code.append("        this.editTerrain(").append(literal(name)).append(",").append(flatten);
                    for (final int index : new int[]{1,2,line?3:1,line?4:2,line?5:3,line?6:4}) {
                        code.append(",").append(GDScene3DFrameCode.expression(p.getString(index)));
                    }
                    code.append(");\n");
                    break;
                case "HideLayer": case "ShowLayer":
                    code.append("        this.openLayer(").append(literal(unquote(p.getString(1)))).append(", ")
                            .append(type(op).equals("ShowLayer")).append(");\n");
                    break;
                case "Delete":
                    code.append("        this.discard(").append(literal(name)).append(");\n");
                    break;
                case "EffectCapability::EffectBehavior::EnableEffect":
                    if (!"Outline".equals(unquote(p.getString(2)))) { throw new IllegalArgumentException(op.toString()); }
                    final boolean enabled="yes".equals(p.optString(3));
                    if (initial || pickAll) {
                        code.append("        this.outline(").append(literal(name)).append(",").append(enabled).append(");\n");
                    } else {
                        code.append("        button.outlined=").append(enabled).append(";\n");
                    }
                    break;
                case "Show": case "Hide":
                    code.append("        this.visible(").append(literal(name)).append(",").append(type(op).equals("Show")).append(");\n");
                    break;
                case "AnimatableCapability::AnimatableBehavior::SetName":
                    if (!p.getString(3).endsWith(".Animation::Name()")) { throw new IllegalArgumentException(op.toString()); }
                    code.append("        this.marker(").append(literal(name)).append(").animation=button.animation;\n");
                    break;
                case "ModVarScene":
                    assign(p,1);
                    code.append("        this.numbers.put(").append(literal(name)).append(",(double)(")
                            .append(GDScene3DFrameCode.expression(p.getString(2))).append("));\n");
                    break;
                case "CenterCameraOnObject":
                    if (p.optString(3).isEmpty()) { throw new IllegalArgumentException("Expected a tiled background layer"); }
                    code.append("        this.backgroundOffset=0; this.backgroundY=0;\n");
                    break;
                case "BuiltinExternalLayouts::CreateObjectsFromExternalLayout":
                    if (this.preplaced(op)) { break; }
                    if (this.dynamicLayouts) {
                        code.append("        this.placements.insert(").append(GDScene3DFrameCode.textExpression(p.getString(1)))
                                .append(",").append(GDScene3DFrameCode.expression(p.getString(2))).append(",")
                                .append(GDScene3DFrameCode.expression(p.getString(3))).append(");\n");
                        break;
                    }
                    throw new IllegalArgumentException("Dynamic external layout");
                case "CreateByName":
                    code.append("        this.create(").append(literal(p.getString(1))).append(",")
                            .append(GDScene3DFrameCode.textExpression(p.getString(2))).append(",")
                            .append(GDScene3DFrameCode.expression(p.getString(3))).append(",")
                            .append(GDScene3DFrameCode.expression(p.getString(4))).append(");\n");
                    if (!p.optString(5).isEmpty()) {
                        code.append("        this.last().layer=").append(GDScene3DFrameCode.textExpression(p.getString(5))).append(";\n");
                    }
                    break;
                case "CameraShake::SetDefaultTranslationAmplitude":
                    code.append("        this.shakeX=").append(GDScene3DFrameCode.expression(p.getString(1))).append(";\n")
                            .append("        this.shakeY=").append(GDScene3DFrameCode.expression(p.getString(2))).append(";\n");
                    break;
                case "ZoomCamera":
                    code.append("        this.backgroundZoom=").append(GDScene3DFrameCode.expression(p.getString(1))).append(";\n");
                    break;
                case "SetGameResolutionResizeMode":
                    code.append("        this.resizeMode=").append(GDScene3DFrameCode.textExpression(p.getString(1))).append(";\n");
                    break;
                case "SetAdaptGameResolutionAtRuntime":
                    code.append("        this.adaptResolution=").append("yes".equals(p.optString(1))).append(";\n");
                    break;
                case "ActivateBehavior":
                    if ("SmoothCamera".equals(p.optString(1))) {
                        code.append("        this.first(").append(literal(name)).append(").smoothEnabled=")
                                .append("yes".equals(p.optString(2))).append(";\n");
                        break;
                    }
                    if (!"MultitouchButton".equals(p.getString(1)) && !"ButtonFSM".equals(p.getString(1))) {
                        throw new IllegalArgumentException(op.toString());
                    }
                    code.append("        this.activateControl(").append(literal(name)).append(",")
                            .append(p.optString(2).equals("yes")).append(");\n");
                    break;
                case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl":
                    code.append("        this.activateControl(").append(literal(name)).append(",")
                            .append(p.getString(1).equals("yes")).append(");\n");
                    break;
                case "ChangeLayer":
                    if (!p.getString(1).isEmpty()) { throw new IllegalArgumentException(op.toString()); }
                    code.append("        this.baseLayer(").append(literal(name)).append(");\n");
                    break;
                case "SceneBackground":
                    code.append("        this.background="+this.lightingType+".color(").append(GDScene3DFrameCode.expression(p.getString(1))).append(");\n");
                    break;
                case "PanelSpriteSlider::PanelSpriteSlider::Activate":
                    code.append("        this.widgets.activateSlider(").append(literal(name)).append(",")
                            .append("yes".equals(p.optString(1))).append(");\n");
                    break;
                case "SwipeGesture::SetLayer":
                case "SwipeGesture::EnableSwipeDetection":
                    code.append("        ").append(GDScene3DFrameCode.swipeAction(type(op),p)).append(";\n");
                    break;
                case "ReadNumberFromStorage": case "ReadStringFromStorage":
                case "EcrireFichierExp": case "EcrireFichierTxt": case "JSONToVariableStructure2":
                    code.append("        ").append(this.storageAction(type(op),p)).append(";\n");
                    break;
                case "SetGlobalVolume": case "PanelSpriteSlider::PanelSpriteSlider::SetValue":
                    code.append("        ").append(GDScene3DFrameCode.valueAction(type(op),p)).append(";\n");
                    break;
                case "PanelSpriteButton::PanelSpriteButton::SetLabelTextOp":
                    code.append("        ").append(GDScene3DFrameCode.setPanelText(p)).append("\n");
                    break;
                case "PanelSpriteButton::PanelSpriteButton::Activate":
                    code.append("        this.activatePanel(").append(literal(name)).append(",")
                            .append("yes".equals(p.optString(1))).append(");\n");
                    break;
                case "EnableLayerEffect":
                    code.append("        this.effect(").append(GDScene3DFrameCode.expression(p.getString(2))).append(",")
                            .append("yes".equals(p.getString(3))).append(");\n");
                    break;
                case "ResetObjectTimer":
                    code.append("        this.restartClock(").append(literal(name)).append(",")
                            .append(GDScene3DFrameCode.expression(p.getString(1))).append(");\n");
                    break;
                case "CameraShake::SetLayerShakable":
                    code.append("        this.layerShake.put(").append(GDScene3DFrameCode.expression(p.getString(2))).append(",").append("yes".equals(p.getString(1))).append(");\n");
                    break;
                case "CameraShake::SetLayerZoomAmplitude":
                    code.append("        this.layerZoom.put(").append(GDScene3DFrameCode.expression(p.getString(2))).append(",").append(number(p.getString(1),"")).append(");\n");
                    break;
                case "ResetTimer":
                    code.append("        this.resetTimer(").append(GDScene3DFrameCode.expression(p.getString(1))).append(");\n");
                    break;
                case "CameraShake3D::SetLayerShakable":
                    if ("yes".equals(p.getString(1))) { throw new IllegalArgumentException("Only the base scene camera can shake"); }
                    break;
                case "CameraShake::SetDefaultShakingFrequency":
                    code.append("        this.shakeFrequency=").append(number(p.getString(1),"")).append(";\n");
                    break;
                case "CameraShake::SetDefaultRotationAmplitude":
                    code.append("        this.shakeAmplitude=").append(number(p.getString(1),"")).append(";\n");
                    break;
                case "ThirdPersonCamera::LookFromDistanceAtPosition":
                case "ThirdPersonCamera::LookFromDistanceAtPosition3D":
                    code.append("        ").append(GDScene3DFrameCode.orbit(p)).append(";\n");
                    break;
                case "FirstPersonCamera::LookFrom3DObjectEyes":
                    code.append("        for (final "+this.actorType+" view : this.pieces) { if (view.matches(").append(literal(p.getString(1)))
                            .append(")) { this.camera(view); break; } }\n");
                    break;
                case "Scene3D::SetCameraZ":
                    code.append("        ").append(GDScene3DFrameCode.numericAssignment("this.cameraZ",p,1)).append(";\n");
                    break;
                case "Scene3D::SetCameraFov":
                    code.append("        ").append(GDScene3DFrameCode.numericAssignment("this.fov",p,1)).append(";\n");
                    break;
                case "SetNumberObjectVariable":
                    assign(p,2);
                    if (initial) {
                        code.append("        for (final "+this.actorType+" picked : this.pieces) { if (picked.matches(").append(literal(name)).append(")) {\n");
                    }
                    code.append("            picked.variables.put(").append(literal(p.getString(1))).append(", ")
                            .append(p.getString(3).startsWith("SceneInstancesCount(") ? "(double)"+GDScene3DFrameCode.expression(p.getString(3))
                                    : number(p.getString(3),name)).append(");\n");
                    if (initial) { code.append("        } }\n"); }
                    break;
                case "SetNumberVariable":
                    assign(p,1);
                    final String value = p.getString(2);
                    code.append("            ").append(local(name)).append(" = ")
                            .append(number(value,value.contains(".") ? value.substring(0,value.indexOf('.')) : "")).append(";\n");
                    break;
                case "SetBooleanVariable":
                    code.append("            ").append(local(name)).append(" = ").append(Boolean.parseBoolean(p.getString(1))).append(";\n");
                    break;
                case "SetXY":
                    assign(p,1);
                    assign(p,3);
                    code.append("            picked.move(").append(number(p.getString(2),name)).append(", ")
                            .append(number(p.getString(4),name)).append(");\n");
                    break;
                case "SnapToGrid::SnapObjectToVirtualGrid":
                    code.append("            picked.snap(").append(number(p.getString(2),name)).append(", ")
                            .append(number(p.getString(3),name)).append(", ").append(number(p.getString(4),name)).append(", ")
                            .append(number(p.getString(5),name)).append(");\n");
                    break;
                case "Tween::RemoveTween":
                    code.append("            picked.removeTween(").append(literal(unquote(p.getString(2)))).append(");\n");
                    break;
                case "Tween::AddObjectPositionZTween2":
                    code.append("            picked.tweenZ(").append(literal(unquote(p.getString(3)))).append(", ")
                            .append(number(p.getString(4),name)).append(", ").append(literal(unquote(p.getString(5))))
                            .append(", ").append(number(p.getString(6),name)).append(");\n");
                    break;
                case "PlaySound":
                    if ("yes".equals(p.optString(2))) { throw new IllegalArgumentException("Looping audio"); }
                    code.append("            this.sound(").append(this.asset(p.getString(1))).append(", ")
                            .append(number(p.getString(3),name)).append(", ").append(number(p.getString(4),name)).append(");\n");
                    break;
                default: throw new IllegalArgumentException("Unsupported native Scene3D action " + type(op));
            }
        }
    }

    private void events(final JSONArray sheet, final StringBuilder parent) {
        for (int i=0;i<sheet.length();i++) {
            final JSONObject event = sheet.getJSONObject(i);
            if (event.optBoolean("disabled",false)) { continue; }
            final String kind = event.getString("type");
            if (kind.endsWith("::Comment")) { continue; }
            if (kind.endsWith("::Group")) {
                final JSONArray members=rows(event,"events");
                boolean alternate=false;
                for (int n=0;n<members.length();n++) {
                    if (members.getJSONObject(n).getString("type").endsWith("::Else")) { alternate=true; break; }
                }
                if (alternate) { GDScene3DFrameCode.emit(parent,event,this); }
                else { this.events(members,parent); }
                continue;
            }
            if (kind.endsWith("::While") || kind.endsWith("::ForEach") || kind.endsWith("::Repeat") || kind.endsWith("::Link")
                    || kind.endsWith("::ForEachChildVariable")) {
                GDScene3DFrameCode.emit(parent,event,this);
                continue;
            }
            if (!kind.endsWith("::Standard")) { throw new IllegalArgumentException("Unsupported native Scene3D event " + kind); }
            final JSONArray conditions = rows(event,"conditions");
            if (conditions.length()>0 && !conditions.getJSONObject(0).getJSONObject("type").optBoolean("inverted",false)) {
                final String firstCondition=type(conditions.getJSONObject(0));
                if ("SpriteMultitouchJoystick::HasTouchStartedOnScreenSide".equals(firstCondition)) {
                    if (this.android) { GDScene3DFrameCode.emit(parent,event,this); }
                    continue;
                }
                if ("SystemInfo::IsMobile".equals(firstCondition) && !this.android) { continue; }
            }
            boolean excludesTouch=false;
            boolean requiresTouch=false;
            for (int conditionIndex=0;conditionIndex<conditions.length();conditionIndex++) {
                final JSONObject criterion=conditions.getJSONObject(conditionIndex);
                if (type(criterion).equals("SystemInfo::HasTouchScreen") || type(criterion).equals("SystemInfo::IsMobile")) {
                    if (criterion.getJSONObject("type").optBoolean("inverted",false)) { excludesTouch=true; }
                    else { requiresTouch=true; }
                }
            }
            if (requiresTouch) {
                if (this.android) { GDScene3DFrameCode.emit(parent,event,this); }
                continue;
            }
            if (this.android && excludesTouch) { continue; }
            boolean setsCamera=false;
            for (int actionIndex=0;actionIndex<rows(event,"actions").length();actionIndex++) {
                final String actionName=type(rows(event,"actions").getJSONObject(actionIndex));
                if ("ThirdPersonCamera::ThirdPersonCamera::SetTargetedRotationAngle".equals(actionName)
                        || "SetCameraAngle".equals(actionName) && rows(event,"actions").toString().contains("Background::CreateObjectOnCylinder")) {
                    setsCamera=true;
                    break;
                }
            }
            if (conditions.length()==1
                    && !conditions.getJSONObject(0).getJSONObject("type").optBoolean("inverted",false)
                    && (("SceneJustBegins".equals(type(conditions.getJSONObject(0))) && (this.tweenLayout || this.layoutIndices.size()>1 && rows(event,"events").length()>0))
                    || (setsCamera && ("DepartScene".equals(type(conditions.getJSONObject(0))) || "SceneJustBegins".equals(type(conditions.getJSONObject(0))))))) {
                // Keep action identity so the frame emitter recognizes preplaced external layouts.
                final JSONObject startup=new JSONObject(event.toString())
                        .put("actions",rows(event,"actions")).put("events",rows(event,"events"));
                startup.put("conditions",new JSONArray());
                GDScene3DFrameCode.emit(this.start,startup,this);
                continue;
            }
            if ((this.rollingTerrain || this.panelLayout) && conditions.length()==1 && "SceneJustBegins".equals(type(conditions.getJSONObject(0)))
                    && !conditions.getJSONObject(0).getJSONObject("type").optBoolean("inverted",false)
                    && rows(event,"actions").length()==0) {
                final JSONArray children=rows(event,"events");
                for (int j=0;j<children.length();j++) { GDScene3DFrameCode.emit(this.start,children.getJSONObject(j),this); }
                continue;
            }
            if (parent==this.frame) {
                final String first=conditions.length()==0 ? "" : type(conditions.getJSONObject(0));
                if (this.panelLayout && "Tween::HasFinished".equals(first)) {
                    GDScene3DFrameCode.emit(this.frame,event,this);
                    continue;
                }
                if (!"SceneJustBegins".equals(first) && !"DepartScene".equals(first)
                        && !"DraggableBehavior::Dragged".equals(first) && !"DraggableBehavior::Dropped".equals(first)
                        && !"Tween::HasFinished".equals(first) && (!"ButtonStates::ButtonFSM::IsClicked".equals(first) || conditions.length()>1 || this.panelLayout)) {
                    GDScene3DFrameCode.emit(this.frame,event,this);
                    continue;
                }
            }
            StringBuilder code = parent;
            int blocks=0;
            boolean initial=false;
            boolean all=false;
            for (int n=0;n<conditions.length();n++) {
                final JSONObject op=conditions.getJSONObject(n);
                final JSONArray p=op.getJSONArray("parameters");
                if ("GroupExists".equals(type(op))) {
                    code.append("        if (").append(op.getJSONObject("type").optBoolean("inverted",false) ? "!" : "")
                            .append("this.groupExists(").append(GDScene3DFrameCode.expression(p.getString(0))).append(",")
                            .append(GDScene3DFrameCode.expression(p.getString(1))).append(")) {\n");
                    blocks++;
                    continue;
                }
                if (("SystemInfo::HasTouchScreen".equals(type(op)) || "SystemInfo::IsMobile".equals(type(op)))
                        && op.getJSONObject("type").optBoolean("inverted",false)) {
                    // The native desktop input backend uses one mouse, without a touch screen.
                    continue;
                }
                if (op.getJSONObject("type").optBoolean("inverted",false) && !type(op).endsWith("::IsEffectEnabled")) { throw new IllegalArgumentException("Inverted " + type(op)); }
                switch (type(op)) {
                    case "ButtonStates::ButtonFSM::IsClicked":
                        code=this.click;
                        code.append("        if (button.name.equals(").append(literal(p.getString(0))).append(")) {\n");
                        blocks++;
                        break;
                    case "EffectCapability::EffectBehavior::IsEffectEnabled":
                        code.append("        if (button.outlined==").append(!op.getJSONObject("type").optBoolean("inverted",false)).append(") {\n");
                        blocks++;
                        break;
                    case "SceneJustBegins": case "DepartScene":
                        code=this.start;
                        initial=true;
                        break;
                    case "DraggableBehavior::Dragged":
                    case "DraggableBehavior::Dropped":
                    case "Tween::HasFinished":
                        code=type(op).endsWith("::Dragged") ? this.drag : type(op).endsWith("::Dropped") ? this.drop : this.done;
                        code.append("        if (picked.matches(").append(literal(p.getString(0))).append(")");
                        if (code==this.done) { code.append(" && key.equals(").append(literal(unquote(p.getString(2)))).append(")"); }
                        code.append(") {\n");
                        blocks++;
                        break;
                    case "BuiltinCommonInstructions::Once":
                        if (code!=this.drag) { throw new IllegalArgumentException("Once outside drag entry"); }
                        break;
                    case "PickAllInstances":
                        all=true;
                        if (code==this.click) { break; }
                        code.append("            for (final "+this.actorType+" candidate : this.pieces) { if (candidate.matches(")
                                .append(literal(p.getString(1))).append(")) {\n");
                        blocks+=2;
                        break;
                    case "NumberObjectVariable":
                        assign(p,2);
                        code.append("            if (").append(all ? "candidate" : "picked")
                                .append(".variables.getOrDefault(").append(literal(p.getString(1))).append(",0.0).doubleValue() == ")
                                .append(number(p.getString(3),p.getString(0))).append(") {\n");
                        blocks++;
                        break;
                    case "BooleanVariable":
                        code.append("            if (").append(local(p.getString(0))).append(" == ")
                                .append(Boolean.parseBoolean(p.getString(1))).append(") {\n");
                        blocks++;
                        break;
                    default: throw new IllegalArgumentException("Unsupported native Scene3D condition " + type(op));
                }
            }
            if (code==parent && parent!=this.click && parent!=this.start && parent!=this.drag && parent!=this.drop && parent!=this.done) {
                throw new IllegalArgumentException("Expected a scene or input callback");
            }
            final JSONArray locals=rows(event,"variables");
            for (int n=0;n<locals.length();n++) {
                final JSONObject variable=locals.getJSONObject(n);
                final boolean flag="boolean".equals(variable.getString("type"));
                code.append(flag ? "            boolean " : "            double ").append(local(variable.getString("name")))
                        .append(" = ").append(flag ? String.valueOf(variable.optBoolean("value",false)) : String.valueOf(decimal(variable,"value",0))).append(";\n");
            }
            this.actions(code,event,initial,all);
            this.events(rows(event,"events"),code);
            for (int n=0;n<blocks;n++) { code.append("        }\n"); }
        }
    }

    // glTF animation samplers expose their timeline bounds in the input accessor.
    private void clipDurations(final String name, final Path source) throws IOException {
        try (final DataInputStream stream=new DataInputStream(Files.newInputStream(source))) {
            if (stream.readInt()!=0x676c5446 || Integer.reverseBytes(stream.readInt())!=2) { return; }
            final int fileSize=Integer.reverseBytes(stream.readInt());
            final int length=Integer.reverseBytes(stream.readInt());
            if (stream.readInt()!=0x4a534f4e || length<=0 || length>fileSize-20 || fileSize!=Files.size(source)) {
                throw new IOException("Invalid glTF animation header "+name);
            }
            final byte[] bytes=new byte[length];
            stream.readFully(bytes);
            final JSONObject glb=new JSONObject(new String(bytes,StandardCharsets.UTF_8));
            final JSONArray animations=rows(glb,"animations");
            final JSONArray accessors=rows(glb,"accessors");
            final HashMap<String,Double> durations=new HashMap<>();
            for (int i=0;i<animations.length();i++) {
                final JSONObject clip=animations.getJSONObject(i);
                final JSONArray samplers=rows(clip,"samplers");
                double end=0;
                for (int s=0;s<samplers.length();s++) {
                    final JSONObject input=accessors.getJSONObject(samplers.getJSONObject(s).getInt("input"));
                    if (input.has("max")) { end=Math.max(end,input.getJSONArray("max").getDouble(0)); }
                }
                if (end>0 && clip.has("name")) { durations.put(clip.getString("name"),end); }
            }
            this.clipDurations.put(name,durations);
        }
    }

    private void loadAssets(final JSONObject game, final GDPaths paths, final Path out) throws IOException {
        this.sceneAssets=out;
        this.clipDurations.clear();
        final boolean timed=game.getJSONArray("layouts").toString().contains("AnimatableCapability::AnimatableBehavior::HasAnimationEnded");
        Files.createDirectories(out);
        final JSONArray resources=game.getJSONObject("resources").getJSONArray("resources");
        for (int n=0;n<resources.length();n++) {
            final JSONObject entry=resources.getJSONObject(n);
            final String kind=entry.getString("kind");
            final String name=entry.getString("name").replace('\\','/');
            final String file=Paths.get(entry.getString("file")).getFileName().toString();
            final Path directory;
            if ("model3D".equals(kind)) {
                final Path models = Paths.get(paths.THREED_RESOURCES_PATH);
                final Path shared = Paths.get(paths.TWOD_RESOURCES_PATH);
                // Older mixed projects package their declared GLBs with the 2D raw assets.
                directory = !Files.exists(models.resolve(file)) && Files.isRegularFile(shared.resolve(file))
                        && !Files.isSymbolicLink(shared.resolve(file)) ? shared : models;
            }
            else if ("audio".equals(kind)) { directory=Paths.get(paths.SOUND_RESOURCES_ROOT_PATH,"sounds","release","wav"); }
            else if ("image".equals(kind) || "bitmapFont".equals(kind) || "font".equals(kind)) { directory=Paths.get(paths.TWOD_RESOURCES_PATH); }
            else { throw new IOException("Unsupported resource kind " + kind); }
            final String path=entry.getString("file").replace('\\','/');
            if (this.fileSources.containsKey(file) && !this.fileSources.get(file).equals(path)) {
                throw new IOException("Duplicate resource basename " + file);
            }
            this.fileSources.put(file,path);
            if ("image".equals(kind) && file.toLowerCase().endsWith(".png")) {
                try (final DataInputStream input=new DataInputStream(Files.newInputStream(directory.resolve(file)))) {
                    if (input.readLong()==0x89504e470d0a1a0aL) {
                        input.readInt();
                        input.readInt();
                        this.imageSizes.put(name,new int[]{input.readInt(),input.readInt()});
                    }
                }
            }
            if (timed && "model3D".equals(kind)) { this.clipDurations(name,directory.resolve(file)); }
            if (this.web && "model3D".equals(kind)) {
                GDScene3DWebAssets.prepare(directory.resolve(file), out);
            } else {
                Files.copy(directory.resolve(file),out.resolve(file),StandardCopyOption.REPLACE_EXISTING);
            }
            this.files.put(name,file);
            this.files.put(entry.getString("file").replace('\\','/'),file);
        }
    }

    private String spriteAsset(final JSONObject content) {
        return this.asset(content.getJSONArray("animations").getJSONObject(0).getJSONArray("directions")
                .getJSONObject(0).getJSONArray("sprites").getJSONObject(0).getString("image"));
    }

    private static JSONObject named(final JSONArray rows, final String name) {
        for (int i=0;i<rows.length();i++) {
            final JSONObject row=rows.getJSONObject(i);
            if (name.equals(row.getString("name"))) { return row; }
        }
        throw new IllegalArgumentException("Missing definition " + name);
    }

    private JSONObject variant(final JSONObject object) {
        final String type=object.getString("type");
        final JSONObject extension=named(this.extensions,type.substring(0,type.indexOf("::")));
        final JSONObject definition=named(extension.getJSONArray("eventsBasedObjects"),type.substring(type.indexOf("::")+2));
        return named(definition.getJSONArray("variants"),object.getString("variant"));
    }

    private static String anchor(final JSONObject child,final int deltaX,final int deltaY) {
        return "new int[]{"+(child.getInt("x")+deltaX)+","+(child.getInt("y")+deltaY)+","
                +child.getInt("width")+","+child.getInt("height")+"}";
    }

    private void prompt(final JSONObject object, final JSONObject instance, final StringBuilder code) {
        final JSONObject view=this.variant(object);
        final JSONObject options=object.getJSONObject("content");
        final JSONArray parts=view.getJSONArray("objects");
        final JSONArray positions=view.getJSONArray("instances");
        final String name=object.getString("name");
        final String[] images={"Panel","KeyCap","HoldTrack","HoldFill","PointerArrow"};
        code.append("        this.overlayProxy(").append(literal(name)).append(",").append(instance.getDouble("x"))
                .append(",").append(instance.getDouble("y")).append(",").append(view.getDouble("areaMaxX"))
                .append(",").append(view.getDouble("areaMaxY")).append(");\n")
                .append("        this.last().layer=").append(literal(instance.optString("layer"))).append(";\n")
                .append("        this.prompts.put(").append(literal(name))
                .append(",new ").append(this.web ? "WebPrompt" : this.android ? "GDGlesPrompt" : "GDScenePrompt").append("(this,this.last(),new String[]{");
        for (final String image : images) {
            final JSONObject child=named(parts,image);
            final String asset=child.has("texture")?child.getString("texture")
                    :child.getJSONArray("animations").getJSONObject(0).getJSONArray("directions").getJSONObject(0)
                            .getJSONArray("sprites").getJSONObject(0).getString("image");
            code.append(this.asset(asset)).append(",");
        }
        code.append("},new double[][]{");
        for (final String part : new String[]{"Panel","KeyCap","HoldTrack","HoldFill","PointerArrow","PromptLabel"}) {
            final JSONObject bounds=named(positions,part);
            code.append("{").append(bounds.getDouble("x")).append(",").append(bounds.getDouble("y"))
                    .append(",").append(bounds.getDouble("width")).append(",").append(bounds.getDouble("height")).append("},");
        }
        code.append("}");
        for (final String part : new String[]{"KeyText","PromptLabel"}) {
            final JSONObject style=named(parts,part).getJSONObject("content");
            code.append(",new "+this.labelType+"(").append(literal(name+"/"+part)).append(",0,0,")
                .append(this.asset(style.getString("font"))).append(",").append(style.getDouble("characterSize")).append(",")
                .append(literal(style.getString("color"))).append(",\"\",320,").append("KeyText".equals(part)).append(")");
        }
        code.append(",").append(options.optBoolean("TouchClickable",true)).append(",")
            .append(options.optBoolean("ShowPointer",true)).append("));\n");
        final String owner="        this.prompts.get("+literal(name)+")";
        code.append(owner).append(".key=").append(literal(options.optString("KeyName","e"))).append(";\n")
            .append(owner).append(".keyLabel=").append(literal(options.optString("KeyLabel","E"))).append(";\n")
            .append(owner).append(".duration=").append(decimal(options,"HoldDuration",0)).append(";\n");
    }

    private void dialog(final JSONObject object,final JSONObject instance,final StringBuilder code) {
        final JSONObject data=this.variant(object);
        final JSONObject content=object.getJSONObject("content");
        final JSONArray parts=data.getJSONArray("objects");
        final JSONArray boxes=data.getJSONArray("instances");
        final JSONObject text=named(parts,"Dialogue").getJSONObject("content");
        final JSONObject frame=named(parts,"TextBorder");
        final JSONObject button=named(this.variant(named(parts,"YesButton")).getJSONArray("objects"),"Idle");
        final int width=instance.getInt("width");
        final int height=instance.getInt("height");
        final int dx=width-data.getInt("areaMaxX");
        final int dy=height-data.getInt("areaMaxY");
        code.append("        this.dialogs.add(new ").append(this.web ? "WebDialog" : this.android ? "GDGlesChoiceDialog" : "GDChoiceDialog").append("(").append(literal(object.getString("name")))
                .append(", ").append(literal(instance.getString("layer"))).append(", ").append(instance.getInt("x"))
                .append(", ").append(instance.getInt("y")).append(", ").append(width).append(", ").append(height)
                .append(", ").append(this.asset(frame.getString("texture"))).append(", ").append(frame.getInt("leftMargin"))
                .append(", ").append(this.asset(button.getString("texture"))).append(", ")
                .append(this.asset(text.getString("bitmapFontResourceName"))).append(", ")
                .append(this.asset(text.getString("textureAtlasResourceName"))).append(", ")
                .append(literal(content.optString("TextMessage",text.getString("text")))).append(", ").append(text.getInt("scale"))
                .append(", ").append(literal(content.optString("LabelButtonID0","Yes"))).append(", ")
                .append(literal(content.optString("LabelButtonID1","No"))).append(", ")
                .append(anchor(named(boxes,"YesButton"),dx,dy)).append(", ")
                .append(anchor(named(boxes,"NoButton"),dx,dy)).append("));\n");
    }

    private void toolbar(final JSONObject object, final JSONObject instance, final StringBuilder code) {
        final JSONObject extension=named(this.extensions,"Toolbar");
        final JSONObject control=named(extension.getJSONArray("eventsBasedObjects"),"Toolbar");
        final JSONArray parts=control.getJSONArray("objects");
        final JSONArray children=control.getJSONArray("instances");
        for (int index=0;index<children.length();index++) {
            final JSONObject child=children.getJSONObject(index);
            final JSONObject definition=named(parts,child.getString("name"));
            final JSONObject variant=this.variant(definition);
            final JSONArray animations=named(variant.getJSONArray("objects"),"State").getJSONArray("animations");
            final String label=definition.getJSONArray("variables").getJSONObject(0).getString("value");
            final String idle=this.asset(named(animations,"Unchecked").getJSONArray("directions").getJSONObject(0)
                    .getJSONArray("sprites").getJSONObject(0).getString("image"));
            final String selected=this.asset(named(animations,"Checked").getJSONArray("directions").getJSONObject(0)
                    .getJSONArray("sprites").getJSONObject(0).getString("image"));
            code.append("        this.buttons.add(new "+this.buttonType+"(").append(literal(object.getString("name"))).append(", ")
                    .append(literal(label)).append(", ").append(idle).append(", ")
                    .append(instance.getDouble("x")+child.getDouble("x")).append(", ")
                    .append(instance.getDouble("y")+child.getDouble("y")).append(",0,0,0,0));\n")
                    .append("        this.buttons.get(this.buttons.size()-1).checked=").append(selected).append(";\n");
        }
    }

    private void terrain(final JSONObject object,final JSONObject instance,final StringBuilder code) throws IOException {
        final JSONObject settings=object.getJSONObject("content");
        final JSONObject definition=named(named(this.extensions,"Terrain3D").getJSONArray("eventsBasedObjects"),"Terrain3D");
        final JSONArray defaults=definition.getJSONArray("propertyDescriptors");
        final String encoded=settings.optString("SculptData","");
        final String[] fields=encoded.split(";",3);
        final String file;
        final int resolution;
        final String edits=settings.optString("Edits","").trim();
        final String strokes;
        if (edits.isEmpty() || "[]".equals(edits)) { strokes=""; }
        else {
            final JSONArray operations=new JSONArray(edits);
            for (int i=0;i<operations.length();i++) {
                final String tool=operations.getJSONObject(i).getString("tool");
                if (!"raise".equals(tool) && !"flatten".equals(tool) && !"paint".equals(tool)
                        && !"smooth".equals(tool) && !"hole".equals(tool) && !"tint".equals(tool) && !"wetness".equals(tool)) {
                    throw new IOException("Unsupported Terrain3D edit "+tool);
                }
            }
            strokes="terrain-"+Integer.toHexString(edits.hashCode())+(this.web ? "-edits.txt" : "-edits.json");
            Files.write(this.sceneAssets.resolve(strokes),edits.getBytes(StandardCharsets.UTF_8));
        }
        if (!settings.optString("HeightmapImage").isEmpty()) { throw new IOException("Terrain3D heightmap image"); }
        if (encoded.isEmpty()) {
            file="";
            resolution=Integer.parseInt(settings.optString("Resolution",named(defaults,"Resolution").get("value").toString()));
        } else {
            if (fields.length!=3 || !("2".equals(fields[0]) || "1".equals(fields[0]))) { throw new IOException("Invalid Terrain3D sculpt encoding"); }
            file="terrain-"+this.objects.size()+"-"+Integer.toHexString(encoded.hashCode())+(this.web ? "_dat" : ".bin");
            Files.write(this.sceneAssets.resolve(file),Base64.getDecoder().decode(fields[2]));
            resolution=Integer.parseInt(fields[1]);
        }
        final String relief=settings.optString("Relief",named(defaults,"Relief").getString("value"));
        final int seed=settings.optInt("Seed",Integer.parseInt(named(defaults,"Seed").get("value").toString()));
        final double height=decimal(instance,"depth",definition.getDouble("areaMaxZ")-definition.getDouble("areaMinZ"));
        final String primary=settings.optString("Layer1Texture");
        code.append(this.web ? "        this.terrains.add(this.terrain(" : this.android ? "        this.terrains.add(assets -> new GDGlesTerrain(assets," : "        this.terrains.add(new GDSceneTerrain(").append(primary.isEmpty() ? literal("") : this.asset(primary))
                .append(",").append(literal(file)).append(",").append(literal(relief)).append(",").append(seed).append(",")
                .append(resolution).append(",").append(instance.getDouble("x")).append(",")
                .append(instance.getDouble("y")).append(",").append(decimal(instance,"z",0)).append(",")
                .append(instance.getDouble("width")).append(",").append(instance.getDouble("height")).append(",")
                .append(height).append(",").append(decimal(settings,"TextureSize",named(defaults,"TextureSize").getDouble("value")))
                .append(",").append(literal(strokes)).append(",new String[]{");
        for (int layer=2;layer<=4;layer++) {
            final String image=settings.optString("Layer"+layer+"Texture");
            code.append(image.isEmpty() ? literal("") : this.asset(image)).append(",");
        }
        code.append("},new String[]{");
        for (int layer=1;layer<=4;layer++) {
            final String key="Layer"+layer+"Color";
            code.append(literal(settings.optString(key,named(defaults,key).getString("value")))).append(",");
        }
        code.append("},").append(settings.optBoolean("WetShore",false))
                .append(",").append(decimal(settings,"WetShoreZ",0)).append(",").append(decimal(settings,"WetShoreFade",1)).append("));\n");
    }

    private String partAsset(final JSONObject definition,final String name) {
        return named(definition.getJSONArray("objects"),name).getJSONObject("content").getString("modelResourceName");
    }

    // Compile the nested model and its two articulated joints from TankConfiguration.
    private JSONObject turret(final JSONObject object,final StringBuilder setup) {
        final JSONArray definitions=named(this.extensions,"TankConfiguration").getJSONArray("eventsBasedObjects");
        final JSONObject root=named(definitions,"CombinedTank");
        final JSONObject top=named(definitions,"TankTop");
        final JSONObject base=named(root.getJSONArray("instances"),"TankBase");
        final JSONObject joint=named(root.getJSONArray("instances"),"TankTop_Combined");
        final double width=root.getDouble("areaMaxX")-root.getDouble("areaMinX");
        final double height=root.getDouble("areaMaxY")-root.getDouble("areaMinY");
        final double depth=root.getDouble("areaMaxZ")-root.getDouble("areaMinZ");
        final JSONObject settings=object.getJSONObject("content");
        setup.append("        this.last().turrets.add(new GDSceneTurret(this.last(),")
                .append(this.asset(this.partAsset(top,"TankTop"))).append(",").append(this.asset(this.partAsset(top,"TankCanon")))
                .append(",new double[]{").append(base.getDouble("x")-width/2).append(",").append(base.getDouble("y")-height/2)
                .append(",").append(decimal(base,"z",0)).append(",").append(base.getDouble("width")).append(",")
                .append(base.getDouble("height")).append(",").append(base.getDouble("depth")).append(",")
                .append(joint.getDouble("x")+(joint.getDouble("width")-width)/2).append(",")
                .append(joint.getDouble("y")+(joint.getDouble("height")-height)/2).append(",").append(decimal(joint,"z",0)).append(",");
        for (final String dimension : new String[]{"X","Y","Z"}) {
            final String key="X".equals(dimension)?"width":"Y".equals(dimension)?"height":"depth";
            setup.append(joint.getDouble(key)/(top.getDouble("areaMax"+dimension)-top.getDouble("areaMin"+dimension))).append(",");
        }
        for (final String part : new String[]{"TankTop","TankCanon"}) {
            final JSONObject child=named(top.getJSONArray("instances"),part);
            setup.append(child.getDouble("x")-top.getDouble("areaMaxX")/2).append(",").append(child.getDouble("y")-top.getDouble("areaMaxY")/2)
                    .append(",").append(decimal(child,"z",0)).append(",").append(child.getDouble("width")).append(",")
                    .append(child.getDouble("height")).append(",").append(child.getDouble("depth")).append(",");
        }
        setup.append(decimal(settings,"TopRotation",0)).append(",").append(decimal(settings,"CannonAngle",0)).append("}));\n");
        return new JSONObject().put("modelResourceName",this.partAsset(root,"TankBase")).put("width",width).put("height",height).put("depth",depth);
    }

    private JSONObject platformShape(final JSONObject definition) {
        final String type=definition.getString("type");
        if (!type.startsWith("DecoratedPlatform::")) { return definition; }
        final JSONObject extension=named(this.extensions,"DecoratedPlatform");
        final JSONObject body=named(extension.getJSONArray("eventsBasedObjects"),type.substring(type.indexOf("::")+2));
        final JSONObject model=named(body.getJSONArray("objects"),"Platform");
        // Use the extension's solid textured placeholder as one collision and drawing box.
        final JSONObject box=named(this.variant(model).getJSONArray("objects"),"Placeholder");
        if (!"Scene3D::Cube3DObject".equals(box.getString("type"))) { throw new IllegalArgumentException(type); }
        return new JSONObject(definition.toString()).put("type",box.getString("type")).put("content",box.getJSONObject("content"));
    }

    boolean preplaced(final JSONObject action) { return this.placedLayouts.containsKey(action); }

    private static boolean initialStringCondition(final JSONArray variables,final JSONObject condition) {
        final JSONArray args=condition.getJSONArray("parameters");
        if (!"=".equals(args.optString(1))) { return false; }
        for (int i=0;i<variables.length();i++) {
            final JSONObject variable=variables.getJSONObject(i);
            if ("string".equals(variable.optString("type")) && variable.getString("name").equals(args.optString(0))
                    && literal(variable.optString("value")).equals(args.optString(2))) { return true; }
        }
        return false;
    }

    private void placeInitialLayouts(final JSONArray events,final JSONArray placed,final boolean atStart,final JSONArray variables) {
        for (int n=0;n<events.length();n++) {
            final JSONObject event=events.getJSONObject(n);
            if (event.optBoolean("disabled",false)) { continue; }
            final String kind=event.optString("type");
            if (kind.endsWith("::Group")) {
                this.placeInitialLayouts(rows(event,"events"),placed,atStart,variables);
                continue;
            }
            if (!kind.endsWith("::Standard")) { continue; }
            final JSONArray conditions=rows(event,"conditions");
            boolean begins=atStart;
            boolean active=true;
            for (int i=0;i<conditions.length();i++) {
                final JSONObject condition=conditions.getJSONObject(i);
                final String name=type(condition);
                final boolean inverted=condition.getJSONObject("type").optBoolean("inverted",false);
                if ("SceneJustBegins".equals(name) && !inverted) { begins=true; }
                else if ("StringVariable".equals(name) && !inverted && GDScene3DJavaGenerator.initialStringCondition(variables,condition)) { continue; }
                else if (!inverted && "Multiplayer::MultiplayerObjectBehavior::IsObjectOwnedByCurrentPlayer".equals(name)
                        && GDScene3DFrameCode.offlineRequest(name)) {
                    // The reviewed local Start flow assigns its player before testing touch controls.
                    continue;
                }
                else if (!"SystemInfo::HasTouchScreen".equals(name) || inverted==this.android) { active=false; break; }
            }
            if (!active) { continue; }
            if (begins) {
                final JSONArray actions=rows(event,"actions");
                for (int a=0;a<actions.length();a++) {
                    final JSONObject action=actions.getJSONObject(a);
                    if (!"BuiltinExternalLayouts::CreateObjectsFromExternalLayout".equals(type(action))) { continue; }
                    final JSONArray args=action.getJSONArray("parameters");
                    if (this.dynamicLayouts) {
                        final String value=args.getString(1);
                        if (!value.startsWith("\"") || value.indexOf('"',1)!=value.length()-1) { continue; }
                    }
                    final String layout=unquote(args.getString(1));
                    final JSONArray placements=rows(named(this.externalLayouts,layout),"instances");
                    if (this.dynamicLayouts) {
                        boolean onlyLabels=true;
                        for (int k=0;k<placements.length();k++) {
                            if (!this.isText(placements.getJSONObject(k).getString("name"))) { onlyLabels=false; break; }
                        }
                        if (!onlyLabels) { continue; }
                    }
                    final double x=args.optString(2).isEmpty()?0:args.getDouble(2);
                    final double y=args.optString(3).isEmpty()?0:args.getDouble(3);
                    for (int k=0;k<placements.length();k++) {
                        final JSONObject item=new JSONObject(placements.getJSONObject(k).toString());
                        item.put("x",item.getDouble("x")+x);
                        item.put("y",item.getDouble("y")+y);
                        placed.put(item);
                    }
                    this.placedLayouts.put(action,true);
                }
            }
            this.placeInitialLayouts(rows(event,"events"),placed,begins,variables);
        }
    }

    /** Older TextObject exports keep the label and RGB channels on the object itself. */
    static JSONObject textStyle(final JSONObject object) {
        if (object.has("content")) { return object.getJSONObject("content"); }
        final JSONObject color = object.getJSONObject("color");
        final String rgb = color.getInt("r") + ";" + color.getInt("g") + ";" + color.getInt("b");
        return new JSONObject().put("color",rgb)
                .put("text",object.getString("string"))
                .put("characterSize",object.getDouble("characterSize"))
                .put("font",object.optString("font",""))
                .put("textAlignment",object.optString("textAlignment","left"));
    }

    private static double projectionValue(final JSONArray fields, final String key, final double fallback) {
        for (int i=0;i<fields.length();i++) {
            final JSONObject field=fields.getJSONObject(i);
            if (key.equals(field.optString("name"))) { return decimal(field,"value",fallback); }
        }
        return fallback;
    }

    /** Recover the volume of a projected sprite only when both projection coordinates were exported. */
    static JSONObject projectedBox(final JSONObject object, final JSONObject instance, final HashMap<String,int[]> sizes) {
        if (!"Sprite".equals(object.optString("type"))) { return object; }
        final JSONArray fields=rows(object,"variables");
        final JSONArray overrides=rows(instance,"initialVariables");
        final double declaredDepth=projectionValue(fields,"ProjectionDepth",Double.NaN);
        final double declaredZ=projectionValue(fields,"ProjectionZ",Double.NaN);
        // External layouts can retain the original volume without per-instance
        // projection variables. A shared sprite default must not flatten the ceiling.
        final double depth=projectionValue(overrides,"ProjectionDepth",
                Double.isFinite(declaredDepth) ? decimal(instance,"depth",declaredDepth) : declaredDepth);
        final double z=projectionValue(overrides,"ProjectionZ",
                Double.isFinite(declaredZ) ? decimal(instance,"z",declaredZ) : declaredZ);
        if (!(depth>0) || !Double.isFinite(z)) { return object; }
        final JSONObject sprite=object.getJSONArray("animations").getJSONObject(0).getJSONArray("directions")
                .getJSONObject(0).getJSONArray("sprites").getJSONObject(0);
        final String image=sprite.getString("image").replace('\\','/');
        final int[] size=sizes.getOrDefault(image,new int[]{0,0});
        final double width=size[0]>0 ? size[0] : decimal(instance,"width",0);
        final double height=size[1]>0 ? size[1] : decimal(instance,"height",0);
        if (!(width>0 && height>0)) { return object; }
        final JSONObject box=new JSONObject().put("width",width).put("height",height).put("depth",depth)
                .put("frontFaceResourceName",image).put("topFaceResourceName",image)
                .put("topFaceVisible",true).put("enableTextureTransparency",true);
        instance.put("z",z).put("depth",depth);
        return new JSONObject().put("name",object.getString("name")).put("type","Scene3D::Cube3DObject")
                .put("content",box).put("variables",fields).put("behaviors",rows(object,"behaviors"));
    }

    private void instances(final JSONObject scene, final StringBuilder constructor) throws IOException {
        StringBuilder code=constructor;
        final JSONArray objects=scene.getJSONArray("objects");
        for (int i=0;i<objects.length();i++) {
            final JSONObject object=objects.getJSONObject(i);
            this.objects.put(object.getString("name"),object);
        }
        final JSONArray groups=rows(scene,"objectsGroups");
        this.groupNames.clear();
        for (int i=0;i<groups.length();i++) {
            final JSONObject group=groups.getJSONObject(i);
            this.groupNames.put(group.getString("name"),true);
            final JSONArray members=rows(group,"objects");
            for (int j=0;j<members.length();j++) {
                code.append("        this.addToGroup(").append(literal(group.getString("name"))).append(",")
                        .append(literal(members.getJSONObject(j).getString("name"))).append(");\n");
            }
        }
        final JSONArray placed=new JSONArray();
        final JSONArray events=rows(scene,"events");
        this.placedLayouts.clear();
        this.placeInitialLayouts(events,placed,false,rows(scene,"variables"));
        if (this.dynamicLayouts && hasDynamicPlacement(events)) {
            for (int i=0;i<this.externalLayouts.length();i++) {
                final JSONObject layout=this.externalLayouts.getJSONObject(i);
                boolean staticLabels=false;
                for (final JSONObject action:this.placedLayouts.keySet()) {
                    if (layout.getString("name").equals(unquote(action.getJSONArray("parameters").getString(1)))) {
                        staticLabels=true;
                        break;
                    }
                }
                if (staticLabels) { continue; }
                final JSONArray entries=rows(layout,"instances");
                for (int j=0;j<entries.length();j++) {
                    placed.put(new JSONObject(entries.getJSONObject(j).toString()).put("layoutSource",layout.getString("name")));
                }
            }
        }
        final JSONArray originals=scene.getJSONArray("instances");
        for (int n=0;n<originals.length();n++) { placed.put(originals.getJSONObject(n)); }
        this.heightMaps(code,objects);
        final String tweenEvents=rows(scene,"events").toString();
        this.tweenLayout=tweenEvents.contains("Tween::IsPlaying") || tweenEvents.contains("Tween::AddObjectDepthTween2")
                || tweenEvents.contains("Tween::TweenBehavior::AddTextObjectCharacterSizeTween2");
        this.hockeyControls=false;
        for (final JSONObject definition : this.objects.values()) {
            if (definition.getString("type").startsWith("AirHockeyUI::")) { this.hockeyControls=true; break; }
        }
        this.panelLayout=this.tweenLayout || this.dynamicLayouts || this.hockeyControls;
        if (this.tweenLayout) { code.append("        this.tweens.enabled=true;\n"); }
        this.widgetLayout=false;
        this.overlayTemplates.clear();
        this.cursorAreas.clear();
        this.lightSlots.clear();
        for (int n=0;n<objects.length();n++) {
            if ("PanelSpriteObject::PanelSprite".equals(objects.getJSONObject(n).getString("type"))) { this.panelLayout=true; }
            final JSONObject object=objects.getJSONObject(n);
            final String name=object.getString("name");
            if (this.bar(name)) {
                this.widgetLayout=true;
                this.panelLayout=true;
                final JSONObject settings=object.getJSONObject("content");
                final JSONObject variant=this.variant(object);
                final JSONArray parts=variant.getJSONArray("objects");
                final boolean units="TiledUnitsBar::TiledUnitsBar".equals(object.getString("type"));
                final boolean backdrop=!units || settings.optBoolean("ShowBackground",!settings.optBoolean("HideBackground",false));
                code.append("        this.widgets.define(").append(literal(name)).append(",")
                        .append(this.asset(backdrop ? named(parts,"Background").optString("texture") : "")).append(",")
                        .append(this.asset(named(parts,"FillBar").getString("texture"))).append(",")
                        .append(variant.getDouble("areaMaxX")).append(",").append(variant.getDouble("areaMaxY")).append(",")
                        .append(decimal(settings,"InitialValue",0)).append(",").append(decimal(settings,"MaxValue",100)).append(",")
                        .append(decimal(settings,"EasingDuration",0)).append(",new double[]{");
                for (final String side : new String[]{"Left","Top","Right","Bottom"}) {
                    code.append(decimal(settings,"Bar"+side+"Padding",0)).append(",");
                }
                code.append("},").append(units ? decimal(settings,"UnitWidth",0) : 0).append(");\n");
            }
        }
        if (this.panelLayout) {
            this.overlayDeclarations(events);
            code.append("        this.overlays.enabled=true;\n");
        }
        for (int i=0;i<objects.length();i++) {
            final JSONObject definition=objects.getJSONObject(i);
            final String declared=definition.getString("type");
            if ("Light3D::PointLight3D".equals(declared) || "Light3D::SpotLight3D".equals(declared)) {
                final String light=definition.getString("name");
                boolean present=false;
                for (int j=0;j<placed.length();j++) {
                    if (light.equals(placed.getJSONObject(j).getString("name"))) { present=true; break; }
                }
                if (!present && GDScene3DJavaGenerator.createsLight(events,light)) {
                    this.lightSlots.put(light,true);
                    placed.put(new JSONObject().put("name",light).put("template",true));
                }
                continue;
            }
            if (!"BitmapText::BitmapTextObject".equals(declared) && !"Sprite3D::Sprite3D".equals(declared) && !"Scene3D::Model3DObject".equals(declared) && !"ParticleEmitter3D::ParticleEmitter3D".equals(declared)
                    && !"TextObject::Text".equals(declared) && !"Sprite".equals(declared)
                    && !((this.dynamicLayouts || this.hockeyControls) && "Scene3D::Cube3DObject".equals(declared))) { continue; }
            final String name=definition.getString("name");
            boolean present=false;
            for (int j=0;j<placed.length();j++) {
                if (name.equals(placed.getJSONObject(j).getString("name"))) { present=true; break; }
            }
            if (!present && (!declared.equals("Sprite") || rows(definition,"behaviors").length()==0)) {
                if (this.rollingTerrain && "Scene3D::Model3DObject".equals(declared)) {
                    final String asset=definition.getJSONObject("content").getString("modelResourceName");
                    if (!this.files.containsKey(asset.replace('\\','/'))) {
                        code.append("        this.unresolved.put(").append(literal(name)).append(",").append(literal(asset)).append(");\n");
                        continue;
                    }
                }
                placed.put(new JSONObject().put("name",name).put("template",true));
            }
        }
        for (int i=0;i<placed.length();i++) {
            // Keep dense layouts below the JVM method limit. Split only between complete placements.
            if (placed.length()>60 && i%60==0) {
                if (code==this.placements) { code.append("    }\n"); }
                final String method="place"+this.placements.length();
                constructor.append("        this.").append(method).append("();\n");
                code=this.placements;
                code.append("    private void ").append(method).append("() throws Exception {\n");
            }
            final JSONObject instance=placed.getJSONObject(i);
            final String name=instance.getString("name");
            if (!this.objects.containsKey(name) && !System.getProperty("gd.offline.unavailableServices","").isEmpty()
                    && "Leaderboard".equals(this.sceneName)) {
                System.out.println("Offline leaderboard omits undeclared placement "+name);
                continue;
            }
            final JSONObject object=GDScene3DJavaGenerator.projectedBox(this.platformShape(this.objects.get(name)),instance,this.imageSizes);
            final String type=object.getString("type");
            if (type.startsWith("AirHockeyUI::")) {
                this.controlParts(placed,instance,type,i,code);
                continue;
            }
            if (this.hockeyControls && "ParticleSystem::ParticleEmitter".equals(type) && "Point".equals(object.optString("rendererType"))
                    && Boolean.getBoolean("allbinary.test.blockExternalLaunch")) {
                System.out.println("Offline test omits decorative 2D points "+name);
                continue;
            }
            if (this.hockeyControls && "Sprite".equals(type) && !instance.optBoolean("template",false)
                    && (name.contains("#") || object.getJSONArray("animations").length()>1)) {
                final JSONArray animations=object.getJSONArray("animations");
                for (int k=0;k<animations.length();k++) {
                    final JSONObject animation=animations.getJSONObject(k);
                    final JSONObject frame=animation.getJSONArray("directions").getJSONObject(0).getJSONArray("sprites").getJSONObject(0);
                    code.append("        this.buttons.add(new ").append(this.buttonType).append("(").append(literal(name)).append(",")
                            .append(literal(animation.optString("name"))).append(",").append(this.asset(frame.getString("image"))).append(",")
                            .append(instance.getDouble("x")).append(",").append(instance.getDouble("y")).append(",")
                            .append(decimal(instance,"width",0)).append(",").append(decimal(instance,"height",0)).append(",0,0));\n")
                            .append("        this.buttons.get(this.buttons.size()-1).layer=").append(literal(instance.optString("layer"))).append(";\n")
                            .append("        this.buttons.get(this.buttons.size()-1).visible=").append(k==0 && !instance.optBoolean("hidden",false)).append(";\n");
                }
                code.append("        this.activatePanel(").append(literal(name)).append(",false);\n");
                if (instance.optBoolean("hidden",false)) {
                    code.append("        this.numbers.put(").append(literal("$hidden."+name)).append(",1.0);\n");
                }
                continue;
            }
            if (this.cursorAreas.containsKey(name) && !instance.optString("layer").isEmpty()
                    && ("TiledSpriteObject::TiledSprite".equals(type) || "Sprite".equals(type) && this.overlayTemplate(name))) {
                final String resource="Sprite".equals(type) ? object.getJSONArray("animations").getJSONObject(0)
                        .getJSONArray("directions").getJSONObject(0).getJSONArray("sprites").getJSONObject(0).getString("image")
                        : object.getString("texture");
                final int[] size=this.imageSizes.getOrDefault(resource.replace('\\','/'),new int[2]);
                final boolean custom=instance.optBoolean("customSize",false);
                code.append("        this.widgets.cursorArea(").append(literal(name)).append(",")
                        .append(instance.getDouble("x")).append(",").append(instance.getDouble("y")).append(",")
                        .append(custom?instance.getDouble("width"):size[0]).append(",")
                        .append(custom?instance.getDouble("height"):size[1]).append(",")
                        .append(literal(instance.optString("layer"))).append(");\n");
                objectFields(code,"",rows(object,"variables"));
                objectFields(code,"",rows(instance,"initialVariables"));
                if ("TiledSpriteObject::TiledSprite".equals(type)) {
                    if (decimal(instance,"opacity",255)==0) { continue; }
                    code.append("        this.buttons.add(new ").append(this.buttonType).append("(")
                            .append(literal(name)).append(",\"\",").append(this.asset(resource))
                            .append(",this.last().x,this.last().y,this.last().width,this.last().height,0,0));\n")
                            .append("        this.buttons.get(this.buttons.size()-1).layer=this.last().layer;\n")
                            .append("        this.buttons.get(this.buttons.size()-1).interactive=false;\n");
                    continue;
                }
            }
            if (this.bar(name)) {
                code.append("        this.widgets.create(").append(literal(name)).append(",")
                        .append(instance.getDouble("x")).append(",").append(instance.getDouble("y")).append(",")
                        .append(literal(instance.optString("layer"))).append(",").append(decimal(instance,"width",0))
                        .append(",").append(decimal(instance,"height",0)).append(");\n");
                continue;
            }
            if ("PanelSpriteObject::PanelSprite".equals(type)) {
                final boolean custom=instance.optBoolean("customSize",false);
                final double width=custom ? instance.getDouble("width") : object.getDouble("width");
                final double height=custom ? instance.getDouble("height") : object.getDouble("height");
                if (this.hockeyControls && !this.web && !this.android && width<=2048 && height<=2048) {
                    code.append("        this.addFrame(").append(literal(name)).append(",").append(this.asset(object.getString("texture")))
                            .append(",").append(instance.getDouble("x")).append(",").append(instance.getDouble("y")).append(",")
                            .append(width).append(",").append(height).append(",").append(literal(instance.optString("layer")))
                            .append(",").append((int)decimal(instance,"zOrder",0)).append(",new int[]{");
                    for (final String side : new String[]{"left","top","right","bottom"}) {
                        code.append((int)decimal(object,side+"Margin",0)).append(",");
                    }
                    code.append("});\n");
                    continue;
                }
                code.append("        this.addSlot(").append(literal(name)).append(",").append(this.asset(object.getString("texture")))
                        .append(",").append(instance.getDouble("x")).append(",").append(instance.getDouble("y")).append(",")
                        .append(width).append(",").append(height).append(",").append(literal(instance.optString("layer"))).append(");\n");
                if (rows(object,"behaviors").length()==0) { code.append("        this.activatePanel(").append(literal(name)).append(",false);\n"); }
                for (final JSONArray variables : new JSONArray[]{rows(object,"variables"),rows(instance,"initialVariables")}) {
                    for (int n=0;n<variables.length();n++) {
                        final JSONObject field=variables.getJSONObject(n);
                        final double value="boolean".equals(field.optString("type"))?(field.getBoolean("value")?1.0:0.0):field.getDouble("value");
                        code.append("        this.last().variables.put(").append(literal(field.getString("name"))).append(",").append(value).append(");\n");
                    }
                }
                continue;
            }
            if (this.overlayTemplate(name) && "Sprite".equals(type)) {
                final JSONArray animations=object.getJSONArray("animations");
                for (int n=0;n<animations.length();n++) {
                    final JSONObject state=animations.getJSONObject(n);
                    final JSONObject sprite=state.getJSONArray("directions").getJSONObject(0).getJSONArray("sprites").getJSONObject(0);
                    final JSONObject origin=sprite.getJSONObject("originPoint");
                    code.append("        this.overlays.sprite(").append(literal(name)).append(",").append(literal(state.optString("name")))
                            .append(",").append(this.asset(sprite.getString("image"))).append(",").append(decimal(origin,"x",0)).append(",")
                            .append(decimal(origin,"y",0)).append(");\n");
                }
                if (!instance.optBoolean("template",false)) {
                    code.append("        this.overlays.create(").append(literal(name)).append(",").append(instance.getDouble("x")).append(",")
                            .append(instance.getDouble("y")).append(",").append(literal(instance.optString("layer"))).append(");\n");
                }
                continue;
            }
            if ("TiledSpriteObject::TiledSprite".equals(type)) {
                final JSONArray mappings=rows(object,"behaviors");
                boolean boundary=false;
                for (int b=0;b<mappings.length();b++) {
                    final JSONObject spec=mappings.getJSONObject(b);
                    if ("PathfindingBehavior::PathfindingObstacleBehavior".equals(spec.getString("type"))
                            && spec.optBoolean("impassable",true)) { boundary=true; }
                }
                if (boundary || (instance.optString("layer").isEmpty() && instance.optBoolean("customSize",false))) {
                    code.append("        this.add(new "+this.actorType+"(").append(literal(name)).append(",").append(this.asset(object.getString("texture")))
                            .append(",new String[0],false,false,true,").append(instance.getDouble("x")).append(",")
                            .append(instance.getDouble("y")).append(",").append(decimal(instance,"z",0)).append(",")
                            .append(instance.getDouble("width")).append(",").append(instance.getDouble("height")).append(",0,")
                            .append(decimal(instance,"angle",0)).append(",0));\n        this.last().barrier=").append(boundary).append(";\n");
                    continue;
                }
                code.append("        this.backdrop=").append(this.asset(object.getString("texture"))).append(";\n");
                continue;
            }
            if ("BitmapText::BitmapTextObject".equals(type)) {
                final JSONObject style=object.getJSONObject("content");
                if (instance.optBoolean("template",false)) {
                    code.append("        this.floatingLabels.add(").append(literal(name)).append(");\n");
                }
                code.append("        this.labels.put(").append(literal(name)).append(",new "+this.labelType+"(").append(literal(name))
                        .append(",").append(decimal(instance,"x",0)).append(",").append(decimal(instance,"y",0)).append(",")
                        .append(this.asset(style.getString("bitmapFontResourceName"))).append(",")
                        .append(this.asset(style.getString("textureAtlasResourceName"))).append(",")
                        .append((int)decimal(style,"scale",1)).append(",").append(literal(style.optString("tint","255;255;255")))
                        .append(",").append(literal(style.optString("text"))).append("));\n")
                        .append("        this.labels.get(").append(literal(name)).append(").layer=").append(literal(instance.optString("layer"))).append(";\n");
                continue;
            }
            if ("TextObject::Text".equals(type)) {
                final JSONObject style=GDScene3DJavaGenerator.textStyle(object);
                if (this.tweenText(name)) {
                    code.append("        this.tweens.label(").append(literal(name)).append(",").append(instance.getDouble("x"))
                        .append(",").append(instance.getDouble("y")).append(",new "+this.labelType+"(")
                        .append(literal(name+"/animated"+i)).append(",0,0,")
                        .append(style.optString("font").isEmpty()?"\"\"":this.asset(style.getString("font"))).append(",")
                        .append(style.getDouble("characterSize")).append(",").append(literal(style.getString("color")))
                        .append(",").append(literal(style.getString("text"))).append("),").append(style.getDouble("characterSize")).append(");\n");
                    code.append("        this.last().layer=").append(literal(instance.optString("layer"))).append(";\n");
                    if (this.dynamicLayouts) {
                        objectFields(code,"",rows(object,"variables"));
                        objectFields(code,"",rows(instance,"initialVariables"));
                    }
                    continue;
                }
                if (this.panelLayout && !this.overlayTemplate(name) && rows(object,"variables").length()>0) {
                    code.append("        this.overlayProxy(").append(literal(name)).append(",").append(decimal(instance,"x",0))
                            .append(",").append(decimal(instance,"y",0)).append(",0,0);\n");
                }
                if (this.overlayTemplate(name)) {
                    code.append(this.widgetLayout ? "        this.widgets.label(" : "        this.overlays.label(").append(literal(name)).append(",")
                            .append(this.asset(style.optString("font"))).append(",").append(style.getDouble("characterSize")).append(",")
                            .append(literal(style.getString("color"))).append(");\n");
                    continue;
                }
                final boolean centered="center".equals(style.optString("textAlignment"));
                final double boxWidth=centered && instance.optBoolean("customSize",false) ? decimal(instance,"width",0) : 0;
                code.append("        this.labels.put(").append(literal(name)).append(", new "+this.labelType+"(").append(literal(name))
                        .append(", ").append(decimal(instance,"x",0)+boxWidth/2).append(", ").append(decimal(instance,"y",0))
                        .append(", ").append(style.optString("font").isEmpty() ? "\"\"" : this.asset(style.getString("font"))).append(", ").append(style.getDouble("characterSize"))
                        .append(", ").append(literal(style.getString("color"))).append(", ").append(literal(style.getString("text")))
                        .append(", ").append(boxWidth).append(", ").append(centered).append("));\n");
                code.append("        this.labels.get(").append(literal(name)).append(").layer=").append(literal(instance.optString("layer"))).append(";\n");
                if (instance.optBoolean("template",false)) {
                    code.append("        this.floatingLabels.add(").append(literal(name)).append(");\n");
                }
                continue;
            }
            if ("Crosshair::Crosshair".equals(type)) {
                final JSONObject style=object.getJSONObject("content");
                code.append("        this.addReticle(").append(instance.getDouble("x")).append(",")
                        .append(instance.getDouble("y")).append(",")
                        .append(literal(style.optString("Color","255;255;255"))).append(",")
                        .append(style.optBoolean("FollowCursor",false)).append(",").append(literal(instance.optString("layer"))).append(");\n");
                continue;
            }
            if ("WaterShader::WaterPlane".equals(type)) {
                final JSONObject plane=named(named(this.extensions,"WaterShader").getJSONArray("eventsBasedObjects"),"WaterPlane");
                final double w=100*instance.getDouble("width")/(plane.getDouble("areaMaxX")-plane.getDouble("areaMinX"));
                final double h=100*instance.getDouble("height")/(plane.getDouble("areaMaxY")-plane.getDouble("areaMinY"));
                code.append(this.web ? "        this.water.add(this.waveSurface(" : this.android ? "        this.water.add(assets -> new GDGlesWater(assets," : "        this.water.add(new GDSceneWater(").append("\"\",\"43;126;228\",\"255;255;255\",new double[]{")
                        .append(instance.getDouble("x")-w/2).append(",").append(instance.getDouble("y")-h/2).append(",")
                        .append(decimal(instance,"z",0)).append(",").append(w).append(",").append(h).append(",")
                        .append(decimal(instance,"angle",0)).append(",255,100,0,20,1,0.25}));\n");
                continue;
            }
            if ("Water3D::Water3D".equals(type)) {
                final JSONObject water=object.getJSONObject("content");
                final JSONObject definition=named(named(this.extensions,"Water3D").getJSONArray("eventsBasedObjects"),"Water3D");
                final JSONArray defaults=definition.getJSONArray("propertyDescriptors");
                for (int property=0;property<defaults.length();property++) {
                    final JSONObject descriptor=defaults.getJSONObject(property);
                    final String key=descriptor.getString("name");
                    if (!water.has(key) && descriptor.has("value")) { water.put(key,descriptor.get("value")); }
                }
                code.append(this.web ? "        this.water.add(this.waveSurface(" : this.android ? "        this.water.add(assets -> new GDGlesWater(assets," : "        this.water.add(new GDSceneWater(").append(this.asset(water.getString("NormalMap")))
                        .append(",").append(literal(water.getString("Color"))).append(",").append(literal(water.getString("CrestColor")))
                        .append(",new double[]{");
                for (final String field : new String[]{"x","y","z","width","height","angle"}) {
                    code.append(decimal(instance,field,0)).append(",");
                }
                for (final String field : new String[]{"Opacity","NormalMapSize","WaveHeight","WaveLength","WaveSpeed","Foam"}) {
                    code.append(water.getDouble(field)).append(",");
                }
                code.append("}));\n");
                continue;
            }
            if ("Terrain3D::ScatteredModels".equals(type) || "Terrain3D::TerrainGrass".equals(type)) {
                final JSONObject settings=object.getJSONObject("content");
                final String file="foliage-"+Integer.toHexString(settings.toString().hashCode())+(this.web ? ".txt" : ".json");
                Files.write(this.sceneAssets.resolve(file),settings.toString().getBytes(StandardCharsets.UTF_8));
                final boolean grass="Terrain3D::TerrainGrass".equals(type);
                code.append(this.web ? "        this.addVegetation(" : "        this.vegetation.add(").append(literal(name)).append(",")
                        .append(grass ? literal("") : this.asset(settings.getString("Model"))).append(",")
                        .append(literal(file)).append(",").append(instance.getDouble("x")).append(",")
                        .append(instance.getDouble("y")).append(",").append(instance.getDouble("width")).append(",")
                        .append(instance.getDouble("height")).append(");\n");
                continue;
            }
            if ("Terrain3D::Terrain3D".equals(type)) {
                this.terrain(object,instance,code);
                code.append("        this.registerBounds(").append(literal(name)).append(",")
                        .append(instance.getDouble("x")).append(",").append(instance.getDouble("y")).append(",")
                        .append(instance.getDouble("width")).append(",").append(instance.getDouble("height")).append(");\n");
                continue;
            }
            if ("PanelSpriteSlider::PanelSpriteSlider".equals(type)) {
                final JSONObject variant=this.variant(object);
                final JSONArray parts=variant.getJSONArray("objects");
                final JSONObject content=object.getJSONObject("content");
                code.append("        this.widgets.slider(").append(literal(name));
                for (final String part : new String[]{"Background","FillBar","Thumb"}) {
                    code.append(",").append(this.asset(named(parts,part).getString("texture")));
                }
                code.append(",").append(instance.getDouble("x")).append(",").append(instance.getDouble("y"))
                    .append(",").append(instance.optBoolean("customSize",false)?instance.getDouble("width"):variant.getDouble("areaMaxX"))
                    .append(",").append(instance.optBoolean("customSize",false)?instance.getDouble("height"):variant.getDouble("areaMaxY"));
                code.append(",").append(decimal(content,"MinValue",0)).append(",").append(decimal(content,"MaxValue",100))
                    .append(",").append(decimal(content,"StepSize",1)).append(",").append(decimal(content,"InitialValue",50));
                code.append(");\n");
                code.append("        this.last().layer=").append(literal(instance.optString("layer"))).append(";\n");
                continue;
            }
            if ("InteractPrompt::InteractPrompt".equals(type)) {
                this.prompt(object,instance,code);
                continue;
            }
            if ("LeaderboardDialog::LeaderboardDialog".equals(type) && GDScene3DFrameCode.offlineRequest(type)) {
                // Retain the local score and restart controls without creating a submission form.
                final JSONObject view=this.variant(object);
                final JSONArray items=view.getJSONArray("objects");
                final JSONObject restart=named(items,"RetryTextButton");
                final JSONObject skin=this.variant(restart);
                final JSONArray sides=skin.getJSONArray("objects");
                final double middle=instance.getDouble("x")+view.getDouble("areaMaxX")/2;
                final double top=instance.getDouble("y");
                final double width=skin.getDouble("areaMaxX");
                final double height=skin.getDouble("areaMaxY");
                code.append("        this.labels.put(").append(literal(name)).append(",new ").append(this.labelType)
                        .append("(").append(literal(name)).append(",").append(middle).append(",").append(top+48)
                        .append(",\"\",50,\"255;255;255\",\"Score: 0\",0,true));\n");
                code.append("        this.labels.put(\"OfflineStatus\",new ").append(this.labelType)
                        .append("(\"OfflineStatus\",").append(middle).append(",").append(top+148)
                        .append(",\"\",26,\"255;255;255\",\"Leaderboard unavailable offline\",0,true));\n");
                code.append("        this.addPanel(").append(literal(name+"#Restart")).append(",").append(middle-width/2)
                        .append(",").append(top+view.getDouble("areaMaxY")-height-36).append(",").append(width).append(",").append(height);
                for (final String state : new String[]{"Idle","Hovered","Pressed"}) {
                    code.append(",").append(this.asset(named(sides,state).getString("texture")));
                }
                code.append(",").append(literal(restart.getJSONObject("content").optString("LabelText","Restart")))
                        .append(",32,\"0;0;0\",0,10,10,10,10);\n");
                continue;
            }
            if ("PanelSpriteButton::PanelSpriteButton".equals(type)) {
                final JSONObject variant=this.variant(object);
                final JSONArray children=variant.getJSONArray("objects");
                final JSONObject idle=named(children,"Idle");
                final JSONObject label=named(children,"Label").getJSONObject("content");
                final JSONObject config=object.getJSONObject("content");
                final double width=instance.optBoolean("customSize",false)?instance.getDouble("width"):variant.getDouble("areaMaxX");
                final double height=instance.optBoolean("customSize",false)?instance.getDouble("height"):variant.getDouble("areaMaxY");
                code.append("        this.addPanel(").append(literal(name)).append(",").append(instance.getDouble("x")).append(",")
                        .append(instance.getDouble("y")).append(",").append(width).append(",").append(height).append(",");
                for (final String state : new String[]{"Idle","Hovered","Pressed"}) {
                    code.append(this.asset(named(children,state).getString("texture"))).append(",");
                }
                final String operations=scene.getJSONArray("events").toString();
                final boolean relabel=operations.contains("PanelSpriteButton::PanelSpriteButton::SetLabelText");
                final boolean perPanel=operations.contains("PanelSpriteButton::PanelSpriteButton::SetLabelTextOp");
                final String labelKey=perPanel ? name+"#"+i : name;
                code.append(literal(relabel?"":config.getString("LabelText"))).append(",").append(label.getDouble("characterSize")).append(",")
                        .append(literal(label.getString("color"))).append(",").append(decimal(config,"PressedLabelOffsetY",0)).append(",")
                        .append(decimal(idle,"leftMargin",0)).append(",").append(decimal(idle,"topMargin",0)).append(",")
                        .append(decimal(idle,"rightMargin",0)).append(",").append(decimal(idle,"bottomMargin",0)).append(");\n")
                        .append("        this.buttons.get(this.buttons.size()-1).order=").append((int)decimal(instance,"zOrder",0)).append(";\n");
                code.append("        this.buttons.get(this.buttons.size()-1).layer=").append(literal(instance.optString("layer"))).append(";\n");
                if (relabel) {
                    final double size=label.getDouble("characterSize");
                    code.append("        this.labels.put(").append(literal(labelKey)).append(",new "+this.labelType+"(")
                        .append(literal(labelKey)).append(",").append(instance.getDouble("x")+width/2).append(",")
                        .append(instance.getDouble("y")+height/2-size*0.64).append(",\"\",").append(size).append(",")
                        .append(literal(label.getString("color"))).append(",").append(literal(config.getString("LabelText")))
                        .append(",").append(width).append(",true));\n");
                    code.append("        this.labels.get(").append(literal(labelKey)).append(").layer=")
                            .append(literal(instance.optString("layer"))).append(";\n");
                    if (perPanel) {
                        code.append("        this.overlayProxy(").append(literal(name)).append(",")
                                .append(instance.getDouble("x")).append(",").append(instance.getDouble("y"))
                                .append(",").append(width).append(",").append(height).append(");\n");
                        objectFields(code,"",rows(object,"variables"));
                        objectFields(code,"",rows(instance,"initialVariables"));
                        code.append("        this.last().layer=").append(literal(instance.optString("layer"))).append(";\n")
                                .append("        this.buttons.get(this.buttons.size()-1).layer=this.last().layer;\n")
                                .append("        this.labels.get(").append(literal(labelKey)).append(").layer=this.last().layer;\n")
                                .append("        this.widgets.bindPanel(this.last(),").append(literal(labelKey)).append(");\n");
                    }
                }
                final JSONArray bindings=rows(object,"behaviors");
                for (int b=0;b<bindings.length();b++) {
                    final JSONObject binding=bindings.getJSONObject(b);
                    if (!"AnchorBehavior::AnchorBehavior".equals(binding.getString("type"))
                            || !binding.optBoolean("relativeToOriginalWindowSize",false)
                            || decimal(binding,"topEdgeAnchor",0)!=0 || decimal(binding,"bottomEdgeAnchor",0)==0) { continue; }
                    code.append("        { final ").append(this.buttonType).append(" control=this.buttons.get(this.buttons.size()-1);\n");
                    if (perPanel) { code.append("        final ").append(this.actorType).append(" handle=this.last();\n"); }
                    code.append("        this.anchors.add(() -> { control.y=this.anchoredY(")
                            .append(instance.getDouble("y")).append(",").append(height).append(",")
                            .append((int)decimal(binding,"bottomEdgeAnchor",0)).append(");\n");
                    if (relabel) {
                        code.append("        this.labels.get(").append(literal(labelKey)).append(").y=control.y+")
                                .append(height/2-label.getDouble("characterSize")*0.64).append(";\n");
                    }
                    if (perPanel) { code.append("        handle.y=control.y;\n"); }
                    code.append("        }); }\n");
                }
                continue;
            }
            if ("BBText::BBText".equals(type)) {
                final JSONObject style=object.getJSONObject("content");
                final boolean center="center".equals(style.optString("align"));
                final double width=decimal(instance,"width",0);
                code.append("        this.labels.put(").append(literal(name)).append(",new "+this.labelType+"(").append(literal(name)).append(",")
                        .append(instance.getDouble("x")+(center?width/2:0)).append(",").append(instance.getDouble("y")).append(",")
                        .append(this.asset(style.getString("fontFamily"))).append(",").append(style.getDouble("fontSize")).append(",")
                        .append(literal(style.getString("color"))).append(",").append(literal(style.getString("text").replace("[b]","").replace("[/b]","")))
                        .append(",").append(width).append(",").append(center && width>0).append("));\n");
                continue;
            }
            if ("SpriteToggleSwitch::SpriteToggleSwitch".equals(type)) {
                final JSONArray states=named(this.variant(object).getJSONArray("objects"),"State").getJSONArray("animations");
                final String idle=this.asset(named(states,"Unchecked").getJSONArray("directions").getJSONObject(0)
                        .getJSONArray("sprites").getJSONObject(0).getString("image"));
                final String checked=this.asset(named(states,"Checked").getJSONArray("directions").getJSONObject(0)
                        .getJSONArray("sprites").getJSONObject(0).getString("image"));
                code.append("        this.buttons.add(new "+this.buttonType+"(").append(literal(name)).append(",\"Checked\",").append(idle)
                        .append(",").append(instance.getDouble("x")).append(",").append(instance.getDouble("y")).append(",0,0,0,0));\n");
                code.append("        this.buttons.get(this.buttons.size()-1).checked=").append(checked).append(";\n");
                if (object.getJSONObject("content").optBoolean("IsChecked",false)) {
                    code.append("        this.tool(").append(literal(name)).append(",\"Checked\");\n");
                }
                continue;
            }
            if ("Toolbar::Toolbar".equals(type)) { this.toolbar(object,instance,code); continue; }
            if ("TwoChoicesDialogBoxes::TwoChoicesDialogBox".equals(type)) {
                this.dialog(object,instance,code);
                continue;
            }
            if ("ParticleEmitter3D::ParticleEmitter3D".equals(type)) {
                final JSONObject emitter=object.getJSONObject("content");
                code.append("        this.emitters.put(").append(literal(name)).append(",new Emitter(")
                        .append(this.spriteAsset(object.getJSONObject("childrenContent").getJSONObject("Particle")));
                for (final String key : new String[]{"LifespanMin","LifespanMax","StartSpeedMin","StartSpeedMax","Gravity","StartSizeMax"}) {
                    code.append(",").append(decimal(emitter,key,0));
                }
                code.append(",").append(Math.round(Math.min(1,decimal(emitter,"Duration",1))*decimal(emitter,"Flow",30))).append("));\n");
                code.append("        this.emitters.get(").append(literal(name)).append(").duration=").append(decimal(emitter,"Duration",1)).append(";\n");
                code.append("        this.emitters.get(").append(literal(name)).append(").startColor="+this.lightingType+".color(")
                        .append(literal(emitter.optString("StartColor","255;255;255"))).append(");\n");
                code.append("        this.emitters.get(").append(literal(name)).append(").endColor="+this.lightingType+".color(")
                        .append(literal(emitter.optString("EndColor","255;255;255"))).append(");\n");
                continue;
            }
            if ("Light3D::PointLight3D".equals(type) || "Light3D::SpotLight3D".equals(type)) {
                final JSONObject lamp=object.getJSONObject("content");
                final boolean spot=type.equals("Light3D::SpotLight3D");
                code.append("        this.lighting.add(").append(decimal(instance,"x",0)).append(", ")
                        .append(decimal(instance,"y",0)).append(", ").append(decimal(instance,"z",0)).append(", ")
                        .append(decimal(lamp,spot?"ConeLength":"Range",0)).append(", ").append(literal(lamp.optString("Color","255;255;255")))
                        .append(", ").append(decimal(lamp,"Intensity",1)).append(", ").append(decimal(lamp,"Decay",1))
                        .append(", ").append(lamp.optBoolean("IsCastingShadow",false)).append(", ")
                        .append(decimal(instance,"angle",0)).append(", ").append(decimal(instance,"rotationY",0))
                        .append(", ").append(decimal(lamp,"ConeAngle",0)).append(", ").append(decimal(lamp,"Smoothing",0)).append(");\n");
                code.append("        this.registerLamp(").append(literal(name)).append(");\n");
                if (this.lightSlot(name)) {
                    code.append("        this.visible(").append(literal(name)).append(",false);\n");
                }
                final JSONArray values=rows(object,"variables");
                for (int n=0;n<values.length();n++) {
                    final JSONObject entry=values.getJSONObject(n);
                    if ("number".equals(entry.optString("type"))) {
                        code.append("        this.first(").append(literal(name)).append(").variables.put(")
                                .append(literal(entry.getString("name"))).append(",").append(entry.getDouble("value")).append(");\n");
                    }
                }
                continue;
            }
            if ("Sprite".equals(type)) {
                int animation=0;
                final JSONArray fields=rows(instance,"numberProperties");
                for (int n=0;n<fields.length();n++) {
                    if ("animation".equals(fields.getJSONObject(n).getString("name"))) { animation=fields.getJSONObject(n).getInt("value"); }
                }
                final JSONObject state=object.getJSONArray("animations").getJSONObject(animation);
                final JSONObject sprite=state.getJSONArray("directions").getJSONObject(0).getJSONArray("sprites").getJSONObject(0);
                if (this.hockeyControls && "Background".equals(instance.optString("layer"))) {
                    code.append("        this.backdrop=").append(this.asset(sprite.getString("image"))).append(";\n");
                    continue;
                }
                if (this.dynamicLayouts && rows(object,"behaviors").toString().contains("Player::PlayerBehavior")) {
                    this.playerBody(object,instance,sprite,code);
                    continue;
                }
                if (instance.optString("layer").isEmpty() && rows(object,"behaviors").length()==0 && !this.dynamicLayouts) {
                    final String resourceName=sprite.getString("image").replace('\\','/');
                    final int[] original=this.imageSizes.getOrDefault(resourceName,new int[]{1,1});
                    final boolean resized=instance.optBoolean("customSize",false);
                    final boolean prototype=instance.optBoolean("template",false);
                    final double w=resized ? instance.getDouble("width") : original[0];
                    final double h=resized ? instance.getDouble("height") : original[1];
                    final String ref=prototype ? "this.templates.get("+literal(name)+")" : "this.last()";
                    if (prototype) { code.append("        this.templates.put(").append(literal(name)).append(","); }
                    else { code.append("        this.add("); }
                    code.append("new "+this.actorType+"(").append(literal(name)).append(", ").append(this.asset(resourceName)).append(", new String[]{");
                    for (int groupIndex=0;groupIndex<groups.length();groupIndex++) {
                        final JSONObject group=groups.getJSONObject(groupIndex);
                        final JSONArray members=group.getJSONArray("objects");
                        for (int n=0;n<members.length();n++) {
                            if (name.equals(members.getJSONObject(n).getString("name"))) { code.append(literal(group.getString("name"))).append(","); }
                        }
                    }
                    code.append("}, false, false, false, ").append(decimal(instance,"x",0)).append(", ")
                            .append(decimal(instance,"y",0)).append(", ").append(decimal(instance,"z",0)).append(", ")
                            .append(w).append(", ").append(h).append(", 0,").append(decimal(instance,"angle",0)).append(",0));\n");
                    final JSONObject pivot=sprite.getJSONObject("originPoint");
                    code.append("        ").append(ref).append(".originX=").append(decimal(pivot,"x",0)*w/original[0]).append(";\n");
                    code.append("        ").append(ref).append(".originY=").append(decimal(pivot,"y",0)*h/original[1]).append(";\n");
                    final JSONArray points=rows(sprite,"points");
                    for (int n=0;n<points.length();n++) {
                        final JSONObject point=points.getJSONObject(n);
                        code.append("        ").append(ref).append(".points.put(").append(literal(point.getString("name")))
                                .append(", new double[]{").append(point.getDouble("x")*w/original[0]).append(",")
                                .append(point.getDouble("y")*h/original[1]).append("});\n");
                    }
                    if (prototype) { continue; }
                    for (final JSONArray fields3d : new JSONArray[]{rows(object,"variables"),rows(instance,"initialVariables")}) {
                        for (int n=0;n<fields3d.length();n++) {
                            final JSONObject field=fields3d.getJSONObject(n);
                            final String kind=field.getString("type");
                            if ("number".equals(kind) || "boolean".equals(kind)) {
                                final double value="boolean".equals(kind) ? (field.getBoolean("value") ? 1.0 : 0.0) : field.getDouble("value");
                                code.append("        this.last().variables.put(").append(literal(field.getString("name"))).append(",")
                                        .append(value).append(");\n");
                            }
                        }
                    }
                    continue;
                }
                final JSONObject origin=sprite.getJSONObject("originPoint");
                final boolean custom=instance.optBoolean("customSize",false);
                code.append("        this.buttons.add(new "+this.buttonType+"(").append(literal(name)).append(", ")
                        .append(literal(state.getString("name"))).append(", ")
                        .append(this.asset(sprite.getString("image")))
                        .append(", ").append(instance.getDouble("x")).append(", ").append(instance.getDouble("y"))
                        .append(", ").append(custom?decimal(instance,"width",0):0).append(", ").append(custom?decimal(instance,"height",0):0)
                        .append(", ").append(decimal(origin,"x",0)).append(", ").append(decimal(origin,"y",0)).append("));\n");
                final JSONArray mappings=rows(object,"behaviors");
                boolean interactive=false;
                for (int b=0;b<mappings.length();b++) {
                    if ("ButtonStates::ButtonFSM".equals(mappings.getJSONObject(b).getString("type"))) { interactive=true; }
                    if ("SpriteMultitouchJoystick::MultitouchButton".equals(mappings.getJSONObject(b).getString("type"))) {
                        interactive=true;
                        code.append("        this.buttons.get(this.buttons.size()-1).jumpControl=true;\n");
                    }
                }
                if (instance.optBoolean("flippedX",false)) {
                    code.append("        this.buttons.get(this.buttons.size()-1).flippedX=true;\n");
                }
                code.append("        this.buttons.get(this.buttons.size()-1).order=").append((int)decimal(instance,"zOrder",0)).append(";\n");
                code.append("        this.buttons.get(this.buttons.size()-1).layer=").append(literal(instance.optString("layer"))).append(";\n");
                if (this.hockeyControls && "Background".equals(instance.optString("layer"))) {
                    code.append("        this.buttons.get(this.buttons.size()-1).order=-100000;\n");
                }
                if (interactive && object.getJSONArray("animations").length()>1 && ("Hovered".equalsIgnoreCase(object.getJSONArray("animations").getJSONObject(1).getString("name"))
                        || "Focused".equalsIgnoreCase(object.getJSONArray("animations").getJSONObject(1).getString("name")))) {
                    final JSONObject hover=object.getJSONArray("animations").getJSONObject(1).getJSONArray("directions").getJSONObject(0)
                            .getJSONArray("sprites").getJSONObject(0);
                    code.append("        this.buttons.get(this.buttons.size()-1).hover=").append(this.asset(hover.getString("image"))).append(";\n");
                }
                if (this.tweenLayout && mappings.toString().contains("Tween::TweenBehavior")) {
                    final int[] original=this.imageSizes.getOrDefault(sprite.getString("image").replace('\\','/'),new int[]{1,1});
                    code.append("        this.tweens.sprite(this.buttons.get(this.buttons.size()-1),")
                        .append(custom?decimal(instance,"width",0):original[0]).append(",")
                        .append(custom?decimal(instance,"height",0):original[1]).append(");\n");
                }
                if (this.dynamicLayouts && (interactive || rows(object,"variables").length()>0)) {
                    code.append("        this.placements.bind(this.buttons.get(this.buttons.size()-1));\n");
                    objectFields(code,"",rows(object,"variables"));
                    objectFields(code,"",rows(instance,"initialVariables"));
                }
                if (!interactive) { code.append("        this.buttons.get(this.buttons.size()-1).interactive=false;\n"); }
                continue;
            }
            if ("Sprite3D::Sprite3D".equals(type) && instance.optBoolean("template",false)) {
                final JSONObject state=object.getJSONObject("animatable").getJSONArray("animations").getJSONObject(0);
                final JSONObject sprite=state.getJSONArray("directions").getJSONObject(0).getJSONArray("sprites").getJSONObject(0);
                final String image=sprite.getString("image").replace('\\','/');
                final int[] size=this.imageSizes.getOrDefault(image,new int[]{1,1});
                code.append("        this.templates.put(").append(literal(name)).append(",new "+this.actorType+"(").append(literal(name))
                        .append(",").append(this.asset(image)).append(",new String[0],false,false,false,0,0,0,")
                        .append(size[0]).append(",").append(size[1]).append(",0,0,0));\n");
                code.append("        this.templates.get(").append(literal(name)).append(").transparent=true;\n");
                continue;
            }
            if ("Sprite3D::Sprite3D".equals(type)) {
                code.append("        this.markers.put(").append(literal(name)).append(",new "+(this.android ? "GlesMarker" : "Marker")+"(")
                        .append(instance.getDouble("x")).append(",").append(instance.getDouble("y")).append(",")
                        .append(decimal(instance,"z",0)).append("));\n");
                final JSONArray states=object.getJSONObject("animatable").getJSONArray("animations");
                for (int n=0;n<states.length();n++) {
                    final JSONObject state=states.getJSONObject(n);
                    code.append("        this.marker(").append(literal(name)).append(").pose(").append(literal(state.getString("name")))
                            .append(",").append(this.asset(state.getJSONArray("directions").getJSONObject(0).getJSONArray("sprites")
                            .getJSONObject(0).getString("image"))).append(");\n");
                }
                continue;
            }
            if ("SpriteMultitouchJoystick::SpriteMultitouchJoystick".equals(type)) {
                final JSONObject parts=object.getJSONObject("childrenContent");
                final JSONObject config=object.getJSONObject("content");
                code.append("        this.addStick(").append(literal(name)).append(", ")
                        .append(literal(config.optString("JoystickIdentifier","Primary"))).append(", ")
                        .append(instance.getDouble("x")).append(", ").append(instance.getDouble("y")).append(", ")
                        .append(decimal(config,"DeadZoneRadius",0.1)).append(", ")
                        .append(this.spriteAsset(parts.getJSONObject("Border"))).append(", ")
                        .append(this.spriteAsset(parts.getJSONObject("Thumb"))).append(");\n");
                code.append("        this.stick(").append(literal(name)).append(").layer=").append(literal(instance.optString("layer"))).append(";\n");
                code.append("        this.stick(").append(literal(name)).append(").controller=")
                        .append((int)decimal(config,"ControllerIdentifier",1)).append(";\n");
                for (int iGroup=0;iGroup<groups.length();iGroup++) {
                    final JSONObject group=groups.getJSONObject(iGroup);
                    final JSONArray members=rows(group,"objects");
                    for (int k=0;k<members.length();k++) {
                        if (name.equals(members.getJSONObject(k).getString("name"))) {
                            code.append("        this.stick(").append(literal(name)).append(").groups.add(")
                                    .append(literal(group.getString("name"))).append(");\n");
                            break;
                        }
                    }
                }
                continue;
            }
            // Native surfaces already enforce the authored orientation. SWT uses a fixed-layout window.
            if ("ScreenOrientationChecker::ScreenOrientationChecker".equals(type)
                    && !object.getJSONObject("content").optBoolean("IsForceShown",false)) {
                if (this.web) {
                    final JSONObject message=named(this.variant(object).getJSONArray("objects"),"Text");
                    code.append("        this.screenOrientation=").append(literal(this.screenOrientation)).append(";\n")
                        .append("        this.rotationMessage=").append(literal(textStyle(message).optString("text","Rotate screen to play"))).append(";\n");
                }
                continue;
            }
            final boolean articulated="TankConfiguration::CombinedTank".equals(type);
            final boolean model="Scene3D::Model3DObject".equals(type) || articulated;
            if (!model && !"Scene3D::Cube3DObject".equals(type)) { throw new IllegalArgumentException("Unsupported object " + type); }
            boolean draggable=false;
            final JSONArray behaviors=rows(object,"behaviors");
            for (int b=0;b<behaviors.length();b++) {
                if ("DraggableBehavior::Draggable".equals(behaviors.getJSONObject(b).getString("type"))) { draggable=true; }
            }
            final StringBuilder setup=new StringBuilder();
            final JSONObject content=articulated ? this.turret(object,setup) : object.getJSONObject("content");
            final String resource=content.getString(model ? "modelResourceName" : "frontFaceResourceName");
            if (instance.has("layoutSource")) {
                code.append("        this.placements.define(").append(literal(instance.getString("layoutSource"))).append(", () -> {\n");
            }
            code.append("        this.add(");
            code.append("new "+this.actorType+"(").append(literal(name)).append(", ").append(this.asset(resource)).append(", new String[]{");
            for (int g=0;g<groups.length();g++) {
                final JSONObject group=groups.getJSONObject(g);
                final JSONArray members=group.getJSONArray("objects");
                for (int m=0;m<members.length();m++) {
                    if (name.equals(members.getJSONObject(m).getString("name"))) {
                        code.append(literal(group.getString("name"))).append(",");
                    }
                }
            }
            code.append("}, ").append(model).append(", ").append(draggable).append(", ").append(content.optBoolean("frontFaceResourceRepeat",false));
            for (final String axis : new String[]{"x","y","z"}) { code.append(", ").append(decimal(instance,axis,0)); }
            for (final String dimension : new String[]{"width","height","depth"}) {
                final double custom=instance.optBoolean("customSize",false) ? decimal(instance,dimension,0) : 0;
                code.append(", ").append(custom>0 ? custom : content.getDouble(dimension));
            }
            code.append(", ").append(decimal(instance,"angle",0)).append(", ").append(decimal(instance,"rotationY",0)).append("));\n");
            code.append(setup);
            if (model && this.clipDurations.containsKey(resource.replace('\\','/'))) {
                final HashMap<String,Double> durations=this.clipDurations.get(resource.replace('\\','/'));
                final JSONArray clips=rows(content,"animations");
                for (int c=0;c<clips.length();c++) {
                    final JSONObject clip=clips.getJSONObject(c);
                    final String clipName=clip.optString("name");
                    final String source=clip.optString("source",clipName);
                    if (!durations.containsKey(source)) { continue; }
                    code.append("        this.last().clip(").append(literal(clipName)).append(",")
                            .append(durations.get(source)).append(",").append(clip.optBoolean("loop",false)).append(");\n");
                }
            }
            if (!model && !instance.optBoolean("customSize",false)) {
                code.append("        this.templates.put(").append(literal(name)).append(",this.last());\n");
            }
            if (!model && instance.optBoolean("customSize",false)) {
                code.append("        this.templates.putIfAbsent(").append(literal(name)).append(",new "+this.actorType+"(")
                        .append(literal(name)).append(",").append(this.asset(resource)).append(",this.last().groups,false,false,this.last().repeat,0,0,0,")
                        .append(content.getDouble("width")).append(",").append(content.getDouble("height")).append(",")
                        .append(content.getDouble("depth")).append(",0,0));\n");
                code.append("        this.templates.get(").append(literal(name)).append(").solid=")
                        .append(content.optBoolean("leftFaceVisible",false)).append(";\n");
            }
            if (!model) {
                for (final String side : new String[]{"left","right"}) {
                    final String image=content.optString(side+"FaceResourceName");
                    if (content.optBoolean(side+"FaceVisible",false) && !image.isEmpty()) {
                        code.append("        this.last().").append(side).append("Texture=").append(this.asset(image)).append(";\n");
                    }
                }
            }
            if (!model) {
                boolean hasFace=false;
                for (final String face : new String[]{"front","back","top","bottom","left","right"}) {
                    if (content.optBoolean(face+"FaceVisible",true)) { hasFace=true; break; }
                }
                if (!hasFace) { code.append("        this.last().hasFace=false;\n"); }
            }
            if (model) { code.append("        this.last().modelRotationZ=").append(decimal(content,"rotationZ",0)).append(";\n"); }
            if (!model && (content.optBoolean("topFaceVisible",false)
                    || (content.optBoolean("leftFaceVisible",false) && content.optBoolean("rightFaceVisible",false)))) {
                code.append("        this.last().solid=true;\n");
                code.append("        this.last().front=").append(content.optBoolean("frontFaceVisible",true)).append(";\n");
                code.append("        this.last().transparent=").append(content.optBoolean("enableTextureTransparency",false)).append(";\n");
                    if (!content.optString("topFaceResourceName").isEmpty()) {
                        code.append("        this.last().topTexture=").append(this.asset(content.getString("topFaceResourceName"))).append(";\n");
                        code.append("        this.last().topRepeat=").append(content.optBoolean("topFaceResourceRepeat",false)).append(";\n");
                    }
            }
            if (content.has("tint")) {
                code.append("        this.last().tint="+this.lightingType+".color(").append(literal(content.getString("tint"))).append(");\n");
            }
            if (content.optBoolean("isCastingShadow",false)) { code.append("        this.last().casts=true;\n"); }
            if (!model && !instance.optString("layer").isEmpty()) {
                code.append("        this.last().layer=").append(literal(instance.getString("layer"))).append(";\n");
            }
            if (instance.has("rotationX")) {
                code.append("        this.last().rotationX=").append(decimal(instance,"rotationX",0)).append(";\n");
            }
            if (model && !instance.optString("layer").isEmpty()) {
                final JSONObject layer=named(rows(scene,"layers"),instance.getString("layer"));
                final JSONArray settings=rows(layer,"effects");
                for (int e=0;e<settings.length();e++) {
                    final JSONObject light=settings.getJSONObject(e);
                    if ("Scene3D::HemisphereLight".equals(light.getString("effectType")) && !light.optBoolean("disabled",false)) {
                        code.append("        this.last().overlayAmbient=").append(light.getJSONObject("doubleParameters").getDouble("intensity")).append(";\n");
                    }
                }
                code.append("        this.last().layer=").append(literal(instance.getString("layer"))).append(";\n")
                        .append("        this.last().overlayFov=").append(decimal(layer,"camera3DFieldOfView",45)).append(";\n");
            }
            if (model && "ModelOrigin".equals(content.optString("originLocation"))
                    && "ModelOrigin".equals(content.optString("centerLocation"))) {
                code.append("        this.last().centerAtOrigin=true;\n");
            }
            if (model && "ObjectCenter".equals(content.optString("originLocation"))) {
                code.append("        this.last().centeredZ=true;\n");
            }
            if (model && content.has("rotationX")) {
                code.append("        this.last().modelRotationX=").append(content.getDouble("rotationX")).append(";\n");
            }
            if (model && !instance.optBoolean("customSize",false) && content.optBoolean("keepAspectRatio",false)) {
                if (behaviors.length()==0 && this.supportsPlayfield(instance,content,originals)) {
                    code.append("        this.last().alignTop=true;\n");
                    System.out.println("Aligned replacement model "+name+" to its static playfield");
                }
                code.append("        this.fitModel(this.last());\n");
            }
            for (final JSONArray variables : new JSONArray[]{rows(object,"variables"),rows(instance,"initialVariables")}) {
              for (int n=0;n<variables.length();n++) {
                final JSONObject variable=variables.getJSONObject(n);
                if ("structure".equals(variable.getString("type"))) {
                    objectFields(code,variable.getString("name")+".",rows(variable,"children"));
                }
                if ("string".equals(variable.getString("type"))) {
                    code.append("        this.last().initialStrings.put(").append(literal(variable.getString("name"))).append(",")
                            .append(literal(variable.optString("value"))).append(");\n");
                }
                if ("boolean".equals(variable.getString("type"))) {
                    code.append("        this.last().variables.put(").append(literal(variable.getString("name"))).append(",")
                            .append(variable.optBoolean("value",false) ? "1.0" : "0.0").append(");\n");
                }
                if ("number".equals(variable.getString("type"))) {
                    code.append("        this.last().variables.put(").append(literal(variable.getString("name"))).append(", ")
                            .append(decimal(variable,"value",0)).append(");\n");
                }
              }
            }
            for (int b=0;b<behaviors.length();b++) {
                final JSONObject spec=behaviors.getJSONObject(b);
                if ("TopDownCornerSliding::TopDownCornerSliderObstacle".equals(spec.getString("type"))) {
                    code.append("        this.bombs.obstacle(this.last());\n");
                }
                if ("PhysicsEllipseMovement3D::PhysicsEllipseMovement3D".equals(spec.getString("type"))) {
                    code.append("        this.platformMotion.ellipse(this.last(),").append(literal(spec.getString("Plane")))
                        .append(",").append(decimal(spec,"Width",0)).append(",").append(decimal(spec,"Height",0))
                        .append(",").append(decimal(spec,"LoopDuration",1)).append(",").append(decimal(spec,"InitialDirectionAngle",0))
                        .append(",").append(spec.optBoolean("InitialTurningLeft",false)).append(",")
                        .append(spec.optBoolean("ShouldRotate",false)).append(",").append(decimal(spec,"RotationOffset",0)).append(");\n");
                }
                if ("Collectible::Collectible".equals(spec.getString("type"))) {
                    code.append("        this.platformMotion.spin(this.last());\n");
                }
                if ("NavMeshPathfinding::NavMeshObstacleBehavior".equals(spec.getString("type"))) {
                    code.append("        this.last().navSurface=true;\n");
                    if (spec.optBoolean("obstacleOnly",false)) {
                        code.append("        this.last().navObstacleOnly=true;\n");
                    }
                }
                if ("NavMeshPathfinding::NavMeshCharacterBehavior".equals(spec.getString("type"))) {
                    final JSONObject mesh=named(rows(scene,"behaviorsSharedData"),spec.getString("name"));
                    final double step=decimal(mesh,"cellSize",20);
                    code.append("        this.navigator(this.last()).configure(").append(step).append(",").append(step).append(",")
                            .append(decimal(spec,"acceleration",1000)).append(",").append(decimal(spec,"maxSpeed",120)).append(",")
                            .append(decimal(spec,"angularMaxSpeed",180)).append(",true,").append(spec.optBoolean("rotateObject",true)).append(");\n")
                            .append("        this.navigator(this.last()).surface(").append(decimal(mesh,"slopeMaxAngle",40)).append(",")
                            .append(decimal(mesh,"stairHeightMax",20)).append(",").append(decimal(mesh,"walkableDepth",150)).append(");\n")
                            .append("        this.last().collider=true;\n");
                    final double radius = decimal(mesh, "walkableRadius", -1);
                    code.append("        this.navigator(this.last()).meshSettings(")
                            .append(decimal(mesh,"cellDepth",step / 2)).append(",")
                            .append(radius < 0 ? decimal(spec,"radius",0) : radius).append(");\n");
                }
                if ("PathfindingBehavior::PathfindingObstacleBehavior".equals(spec.getString("type"))) {
                    code.append("        this.last().barrier=").append(spec.optBoolean("impassable",true)).append(";\n")
                            .append("        this.last().traversalCost=").append(decimal(spec,"cost",1)).append(";\n");
                }
                if ("PathfindingBehavior::PathfindingBehavior".equals(spec.getString("type"))) {
                    code.append("        this.navigator(this.last()).configure(")
                            .append(decimal(spec,"cellWidth",16)).append(",").append(decimal(spec,"cellHeight",16)).append(",")
                            .append(decimal(spec,"acceleration",400)).append(",").append(decimal(spec,"maxSpeed",100)).append(",")
                            .append(decimal(spec,"angularMaxSpeed",180)).append(",").append(spec.optBoolean("allowDiagonals",true))
                            .append(",").append(spec.optBoolean("rotateObject",true)).append(");\n");
                }
                if ("Physics3D::Physics3DBehavior".equals(spec.getString("type"))) {
                    double scale=100;
                    double gravity=9.8;
                    final JSONArray worlds=rows(scene,"behaviorsSharedData");
                    for (int w=0;w<worlds.length();w++) {
                        final JSONObject world=worlds.getJSONObject(w);
                        if (spec.getString("name").equals(world.optString("name"))) {
                            scale=decimal(world,"worldScale",100);
                            gravity=-decimal(world,"gravityZ",-9.8);
                        }
                    }
                    code.append("        this.last().worldScale=").append(scale).append(";\n")
                            .append("        this.last().bullet=").append(spec.optBoolean("bullet",false)).append(";\n")
                            .append("        this.last().bodyGravity=").append(gravity*scale*decimal(spec,"gravityScale",1)).append(";\n")
                            .append("        this.last().capsule=").append("Capsule".equals(spec.optString("shape"))).append(";\n")
                            .append("        this.last().cylinder=").append("Cylinder".equals(spec.optString("shape"))).append(";\n")
                            .append("        this.last().shapeOrientation=").append(literal(spec.optString("shapeOrientation","Z"))).append(";\n")
                            .append("        this.last().shapeDimensionA=").append(decimal(spec,"shapeDimensionA",0)).append(";\n")
                            .append("        this.last().shapeDimensionB=").append(decimal(spec,"shapeDimensionB",0)).append(";\n")
                            .append("        this.last().shapeDimensionC=").append(decimal(spec,"shapeDimensionC",0)).append(";\n")
                            .append("        this.last().shapeOffsetX=").append(decimal(spec,"shapeOffsetX",0)).append(";\n")
                            .append("        this.last().shapeOffsetY=").append(decimal(spec,"shapeOffsetY",0)).append(";\n")
                            .append("        this.last().shapeOffsetZ=").append(decimal(spec,"shapeOffsetZ",0)).append(";\n")
                            .append("        this.last().bodyFriction=").append(decimal(spec,"friction",0.2)).append(";\n")
                            .append("        this.last().sphere=").append("Sphere".equals(spec.optString("shape"))).append(";\n")
                            .append("        this.last().meshCollider=").append("Mesh".equals(spec.optString("shape"))).append(";\n")
                            .append("        this.last().kinematic=").append("Kinematic".equals(spec.optString("bodyType"))).append(";\n")
                            .append("        this.last().restitution=").append(decimal(spec,"restitution",0)).append(";\n")
                            .append("        this.last().density=").append(decimal(spec,"density",1)).append(";\n")
                            .append("        this.last().massOverride=").append(decimal(spec,"massOverride",0)).append(";\n")
                            .append("        this.last().drag=").append(decimal(spec,"linearDamping",0.1)).append(";\n");
                    code.append("        this.last().fixedRotation=").append(spec.optBoolean("fixedRotation",false)).append(";\n");
                    code.append("        this.last().pushable=").append("Dynamic".equals(spec.optString("bodyType"))).append(";\n")
                            .append("        this.last().collider=").append(!"Kinematic".equals(spec.optString("bodyType"))).append(";\n")
                            .append("        this.last().layers=").append(spec.optInt("layers",1)).append(";\n")
                            .append("        this.last().masks=").append(spec.optInt("masks",1)).append(";\n");
                }
                if ("FireBullet::FireBullet".equals(spec.getString("type"))) {
                    if (spec.optInt("BulletQuantity",1)!=1 || !spec.optBoolean("UnlimitedAmmo",true)
                            || decimal(spec,"AngleVariance",0)!=0 || decimal(spec,"BulletSpeedVariance",0)!=0
                            || decimal(spec,"HeatIncreasePerShot",0)!=0) {
                        throw new IOException("Unsupported firing settings for "+name);
                    }
                    code.append("        this.last().shotCooldown=").append(decimal(spec,"FireCooldown",0)).append(";\n")
                            .append("        this.last().rotateShot=").append(spec.optBoolean("RotateBullet",true)).append(";\n")
                            .append("        this.last().shotLayer=").append(literal(spec.optString("BulletLayer",""))).append(";\n");
                }
                if ("DestroyOutsideBehavior::DestroyOutside".equals(spec.getString("type"))) {
                    code.append("        this.last().outsideBorder=").append(decimal(spec,"extraBorder",0)).append(";\n");
                }
                if ("Physics3D::PhysicsCar3D".equals(spec.getString("type"))) {
                    final JSONObject keyboard=named(behaviors,"PhysicsCar3DKeyboardMapper");
                    final JSONObject physics=named(behaviors,spec.getString("physics3D"));
                    final JSONObject world=named(rows(scene,"behaviorsSharedData"),physics.getString("name"));
                    code.append("        this.last().carControllers.add(new GDSceneCar3D(this,this.last(),new String[]{");
                    for (final String field : new String[]{"Up","Down","Left","Right","HandBrake"}) {
                        code.append(literal(keyboard.getString(field))).append(",");
                    }
                    code.append("},new double[]{");
                    for (final String field : new String[]{"steerAngleMax","beginningSteerSpeed","endSteerSpeed","steerReturnSpeed",
                            "mass","engineTorqueMax","engineSpeedMax","brakeTorqueMax","handBrakeTorqueMax","wheelRadius",
                            "frontWheelOffsetX","backWheelOffsetX","wheelOffsetZ","gearShiftUpEngineSpeed","gearShiftDownEngineSpeed",
                            "gearSwitchDuration","corneringForceMax"}) {
                        code.append(spec.getDouble(field)).append(",");
                    }
                    code.append(-decimal(world,"gravityZ",-9.8)*decimal(physics,"gravityScale",1)).append("},new double[]{")
                            .append(spec.getDouble("reverseGearRatio1"));
                    for (int n=1;n<=6;n++) { code.append(",").append(decimal(spec,"gearRatio"+n,0)); }
                    code.append("}));\n");
                    for (int m=0;m<behaviors.length();m++) {
                        final JSONObject mapper=behaviors.getJSONObject(m);
                        if (!"SpriteMultitouchJoystick::PhysicsCar3DMultitouchMapper".equals(mapper.getString("type"))
                                || !spec.getString("name").equals(mapper.optString("PhysicsCar3D",""))) { continue; }
                        final int controller=(int)decimal(mapper,"ControllerIdentifier",1);
                        final String steer=mapper.optString("SteerJoystickIdentifier","Primary");
                        final String speed=mapper.optString("SpeedJoystickIdentifier","Secondary");
                        if (controller!=1 || !"Primary".equals(steer) || !"Secondary".equals(speed)) {
                            code.append("        this.last().carControllers.get(this.last().carControllers.size()-1).mapAxes(")
                                    .append(controller).append(",").append(literal(steer)).append(",").append(literal(speed)).append(");\n");
                        }
                    }
                }
                if ("Physics3D::PhysicsCharacter3D".equals(spec.getString("type"))) {
                    boolean platformer=false;
                    for (int k=0;k<behaviors.length();k++) {
                        if ("PhysicsCharacter3DKeyMapper::Platformer3DKeyboardMapper".equals(behaviors.getJSONObject(k).getString("type"))) {
                            platformer=true;
                        }
                    }
                    boolean mapped=platformer;
                    for (int k=0;k<behaviors.length();k++) {
                        if ("Shooter3DKeyboardMapper".equals(behaviors.getJSONObject(k).getString("name"))) { mapped=true; }
                    }
                    final JSONObject pointer=platformer || !mapped ? new JSONObject() : named(behaviors,"FirstPersonPointerMapper");
                    final JSONObject keyboard=mapped ? named(behaviors,platformer ? "Platformer3DKeyboardMapper" : "Shooter3DKeyboardMapper") : new JSONObject();
                    code.append("        this.controllers.add(new ").append(this.android ? "GDSceneCharacterMotion<>" : "GDSceneCharacter3D<>")
                            .append("(this,this.last(),new double[]{");
                    for (final String field : new String[]{"gravity","jumpHeight","jumpSustainTime","fallingSpeedMax","stairHeightMax",
                            "sidewaysSpeedMax","sidewaysAcceleration","sidewaysDeceleration","forwardSpeedMax","forwardAcceleration","forwardDeceleration"}) {
                        code.append(spec.getDouble(field)).append(",");
                    }
                    code.append("},new double[]{");
                    final String[] inputNames=pointer.has("SpeedX") ? new String[]{"SpeedX","SpeedY","ElevationAngleMin","ElevationAngleMax","OffsetZ"}
                            : new String[]{"HorizontalSpeed","VerticalSpeed","VerticalAngleMin","VerticalAngleMax","OffsetZ"};
                    if (!platformer && mapped) {
                        for (final String field : inputNames) { code.append(pointer.getDouble(field)).append(","); }
                    }
                    code.append("},new String[]{");
                    if (mapped) {
                        for (final String field : new String[]{"Up","Down","Left","Right","Jump"}) {
                            code.append(literal(keyboard.getString(field))).append(",");
                        }
                    }
                    code.append("}));\n");
                    for (int lane=0;lane<behaviors.length();lane++) {
                        final JSONObject lanes=behaviors.getJSONObject(lane);
                        if ("LanePlatformer::LaneCharacter".equals(lanes.optString("type"))) {
                            code.append("        this.controllers.get(this.controllers.size()-1).configureLanes(")
                                    .append(decimal(lanes,"LaneDepth",160)).append(",").append(lanes.optInt("LaneMin",0))
                                    .append(",").append(lanes.optInt("LaneMax",2)).append(",")
                                    .append(decimal(lanes,"LaneChangeDuration",0.3)).append(");\n");
                        }
                    }
                }
                if ("PlatformBehavior::PlatformBehavior".equals(spec.getString("type"))) {
                    code.append("        this.last().platform=true;\n")
                            .append("        this.last().jumpThrough=").append("Jumpthru".equals(spec.optString("platformType"))).append(";\n");
                }
                if ("PlatformBehavior::PlatformerObjectBehavior".equals(spec.getString("type"))) {
                    code.append("        this.last().gravity=").append(spec.getDouble("gravity")).append(";\n")
                            .append("        this.last().jumpSpeed=").append(spec.getDouble("jumpSpeed")).append(";\n")
                            .append("        this.last().sustain=").append(decimal(spec,"jumpSustainTime",0)).append(";\n")
                            .append("        this.last().fallLimit=").append(spec.getDouble("maxFallingSpeed")).append(";\n")
                            .append("        this.last().maximum=").append(spec.getDouble("maxSpeed")).append(";\n")
                            .append("        this.last().acceleration=").append(spec.getDouble("acceleration")).append(";\n")
                            .append("        this.last().deceleration=").append(spec.getDouble("deceleration")).append(";\n");
                }
                if ("Health::Health".equals(spec.getString("type"))) {
                    code.append("        this.last().health=").append(decimal(spec,"Health",100)).append(";\n")
                        .append("        this.last().maxHealth=").append(decimal(spec,"MaxHealth",100)).append(";\n")
                        .append("        this.last().damageCooldown=").append(decimal(spec,"DamageCooldown",0)).append(";\n")
                        .append("        this.last().overheal=").append(spec.optBoolean("AllowOverHealing",false)).append(";\n");
                }
                if ("TopDownMovementBehavior::TopDownMovementBehavior".equals(spec.getString("type"))) {
                    code.append("        this.last().ignoreControls=").append(spec.optBoolean("ignoreDefaultControls",false)).append(";\n")
                        .append("        this.last().angularMaximum=").append(decimal(spec,"angularMaxSpeed",180)).append(";\n")
                        .append("        this.last().rotateMovement=").append(spec.optBoolean("rotateObject",false)).append(";\n")
                        .append("        this.last().movementOffset=").append(decimal(spec,"angleOffset",0)).append(";\n");
                    code.append("        this.last().maximum=").append(spec.getDouble("maxSpeed")).append(";\n")
                            .append("        this.last().acceleration=").append(spec.getDouble("acceleration")).append(";\n")
                            .append("        this.last().deceleration=").append(spec.getDouble("deceleration")).append(";\n")
                            .append("        this.last().diagonals=").append(spec.getBoolean("allowDiagonals")).append(";\n");
                }
                if ("SmoothCamera::SmoothCamera".equals(spec.getString("type"))) {
                    code.append("        this.last().followX=").append(spec.optBoolean("FollowOnX",true)).append(";\n")
                            .append("        this.last().followY=").append(spec.optBoolean("FollowOnY",true)).append(";\n");
                    code.append("        this.last().smooth=").append(spec.getDouble("LeftwardSpeed")).append(";\n")
                            .append("        this.last().offsetX=").append(decimal(spec,"CameraOffsetX",0)).append(";\n")
                            .append("        this.last().offsetY=").append(decimal(spec,"CameraOffsetY",0)).append(";\n");
                }
                if ("LinearMovement::LinearMovementByAngle".equals(spec.getString("type"))) {
                    code.append("        this.last().linearSpeed=").append(decimal(spec,"Speed",0)).append(";\n");
                }
                if ("BoidsMovement::BoidsMovement".equals(spec.getString("type"))) {
                    code.append("        this.last().boidEnabled=true;\n")
                        .append("        this.last().boidRotates=").append(spec.optBoolean("ShouldRotate",true)).append(";\n")
                        .append("        this.last().flockSpeed=").append(decimal(spec,"MaxSpeed",450)).append(";\n")
                        .append("        this.last().flockAcceleration=").append(decimal(spec,"MaxAcceleration",640)).append(";\n")
                        .append("        this.last().alignment=").append(decimal(spec,"AlignmentRadius",48)).append(";\n")
                        .append("        this.last().alignmentWeight=").append(decimal(spec,"AlignmentWeight",1)).append(";\n")
                        .append("        this.last().cohesion=").append(decimal(spec,"CohesionRadius",64)).append(";\n")
                        .append("        this.last().cohesionWeight=").append(decimal(spec,"CohesionWeight",1)).append(";\n")
                        .append("        this.last().separation=").append(decimal(spec,"SeparationRadius",32)).append(";\n")
                        .append("        this.last().separationWeight=").append(decimal(spec,"SeparationWeight",2)).append(";\n");
                }
                if ("GridJump3D::GridJump3D".equals(spec.getString("type"))) {
                    // Early extension versions use Cyrillic capital Es for the first letter of Cell.
                    code.append("        this.last().gridSize=").append(decimal(spec,"GridCellSize",decimal(spec,"Grid\u0421ellSize",100))).append(";\n")
                        .append("        this.last().gridHeight=").append(decimal(spec,"JumpHeight",70)).append(";\n")
                        .append("        this.last().gridUp=").append(decimal(spec,"JumpUpDuration",0.12)).append(";\n")
                        .append("        this.last().gridDown=").append(decimal(spec,"JumpDownDuration",0.08)).append(";\n")
                        .append("        this.last().gridRotation=").append(decimal(spec,"RotateDuration",0.1)).append(";\n");
                }
                if ("SpriteMultitouchJoystick::TopDownMultitouchMapper".equals(spec.getString("type"))) {
                    code.append("        this.last().mapper=").append(literal(spec.optString("JoystickIdentifier","Primary"))).append(";\n");
                }
                if ("Physics3D::PhysicsCharacter3D".equals(spec.getString("type"))) {
                    for (int other=0;other<behaviors.length();other++) {
                        final JSONObject modifier=behaviors.getJSONObject(other);
                        if ("AdvancedJump3D::AdvancedJump3D".equals(modifier.getString("type"))) {
                            code.append("        this.controller(this.last()).advanced(")
                                .append((int)decimal(modifier,"AirJumpCountMaximum",0)).append(",")
                                .append(decimal(modifier,"CoyoteTimeFrameDuration",0)).append(");\n");
                        }
                        if ("PlatformerCamera3D::PlatformerCamera3D".equals(modifier.getString("type"))) {
                            code.append("        this.controller(this.last()).platformCamera=true;\n");
                        }
                        if ("Respawn3D::Respawn3D".equals(modifier.getString("type"))) {
                            code.append("        this.controller(this.last()).rememberFloor();\n");
                        }
                    }
                }
                if ("ThirdPersonCamera::ThirdPersonCamera".equals(spec.getString("type"))) {
                    code.append("        this.last().cameraConfig=new double[]{").append(decimal(spec,"OffsetY",0)).append(", ")
                            .append(spec.optBoolean("IsElevatingWithObject",true) ? 1 : 0).append(", ")
                            .append(decimal(spec,"Distance",300)).append(", ")
                            .append(decimal(spec,"ElevationAngleOffset",0)).append(", ")
                            .append(decimal(spec,"RotationAngleOffset",0)).append(", ")
                            .append(decimal(spec,"RotationHalfwayDuration",0)).append(", ")
                            .append(decimal(spec,"ElevationHalfwayDuration",0)).append(", ")
                            .append(decimal(spec,"TranslationZHalfwayDuration",0)).append(", ")
                            .append(decimal(spec,"OffsetZ",0)).append("};\n");
                    if (!instance.optBoolean("template",false)) { code.append("        this.activateCamera(this.last(),true);\n"); }
                }
            }
            if (content.has("tileScale")) {
                code.append("        this.last().tileScale=").append(content.getDouble("tileScale")).append(";\n");
            }
            if (instance.optBoolean("template",false)) {
                code.append("        this.templates.put(").append(literal(name)).append(",this.pieces.remove(this.pieces.size()-1));\n");
            } else if (model && groups.length()>0) {
                code.append("        this.templates.putIfAbsent(").append(literal(name)).append(",this.last());\n");
            }
            if (instance.has("layoutSource")) { code.append("        });\n"); }
        }
        if (code==this.placements) { code.append("    }\n"); }
    }

    /** Recognize literal camera initialization only. Do not execute embedded scripts. */
    private static void cameraSetup(final JSONObject event,final StringBuilder code) throws IOException {
        if (!event.getString("type").endsWith("::JsCode")) { throw new IOException("Expected static camera setup"); }
        final JSONArray body=event.getJSONArray("inlineCode");
        final HashMap<String,Double> camera=new HashMap<>();
        for (int i=0;i<body.length();i++) {
            final String line=body.getString(i).trim();
            if (line.isEmpty() || line.startsWith("//") || line.equals("if (!runtimeScene.__cameraPlaced) {")
                    || line.equals("runtimeScene.__cameraPlaced = true;") || line.equals("}")) { continue; }
            if (!(line.startsWith("gdjs.evtTools.camera.setCamera") || line.startsWith("gdjs.scene3d.camera.setCamera"))
                    || !line.endsWith(", '', 0);")) { throw new IOException("Unsupported inline camera statement"); }
            final int open=line.indexOf('(');
            final String key=line.substring(line.lastIndexOf(".setCamera")+10,open);
            if (!line.substring(open).startsWith("(runtimeScene, ")) { throw new IOException("Expected runtime scene camera"); }
            final int first=line.indexOf(',',open);
            final double number=Double.parseDouble(line.substring(first+1,line.indexOf(',',first+1)).trim());
            if (!Double.isFinite(number)) { throw new IOException("Invalid camera value"); }
            camera.put(key,number);
        }
        if (camera.size()!=5 || !camera.containsKey("X") || !camera.containsKey("Y") || !camera.containsKey("Z")
                || !camera.containsKey("RotationX") || camera.getOrDefault("RotationY",1.0)!=0.0) {
            throw new IOException("Unsupported camera transform "+camera);
        }
        code.append("        this.cameraPose(").append(camera.get("X")).append(", ").append(camera.get("Y")).append(", ")
                .append(camera.get("Z")).append(", ").append(camera.get("RotationX")).append(", 0);\n");
    }

    private static void background(final JSONObject scene,final StringBuilder code) {
        code.append("        this.background=new float[]{").append((int)decimal(scene,"r",0)).append("/255f,")
                .append((int)decimal(scene,"v",0)).append("/255f,").append((int)decimal(scene,"b",0)).append("/255f};\n");
    }

    private void staticLayout(final JSONObject scene,final StringBuilder code) throws IOException {
        background(scene,code);
        final JSONArray events=scene.getJSONArray("events");
        cameraSetup(events.getJSONObject(0),code);
        code.append("        this.title+=").append(literal(" - "+scene.getString("name"))).append(";\n");
        code.append("        this.litBoxes=true;\n        this.ambient=0;\n");
        final JSONObject base=scene.getJSONArray("layers").getJSONObject(0);
        code.append("        this.fov=").append(decimal(base,"camera3DFieldOfView",45)).append(";\n");
        code.append("        this.near=").append(decimal(base,"camera3DNearPlaneDistance",1)).append(";\n");
        code.append("        this.far=").append(decimal(base,"camera3DFarPlaneDistance",10000)).append(";\n");
        final JSONArray effects=rows(base,"effects");
        for (int i=0;i<effects.length();i++) {
            final JSONObject effect=effects.getJSONObject(i);
            final String kind=effect.getString("effectType");
            final JSONObject settings=effect.getJSONObject("doubleParameters");
            final double intensity=settings.getDouble("intensity");
            if ("Scene3D::AmbientLight".equals(kind)) {
                code.append("        this.ambient+=").append(intensity).append(";\n");
            } else if ("Scene3D::DirectionalLight".equals(kind)) {
                final double elevation=Math.toRadians(settings.getDouble("elevation"));
                final double rotation=Math.toRadians(settings.getDouble("rotation"));
                code.append("        this.lighting.add(").append(Math.cos(rotation)*Math.cos(elevation)).append(", ")
                        .append(Math.sin(rotation)*Math.cos(elevation)).append(", ").append(Math.sin(elevation)).append(", -1, ")
                        .append(literal(effect.getJSONObject("stringParameters").getString("color"))).append(", ")
                        .append(intensity).append(", 0, ").append(effect.getJSONObject("booleanParameters").getBoolean("isCastingShadow"))
                        .append(", 0, 0, 0, 0);\n");
            } else { throw new IOException("Unsupported static light "+kind); }
        }
        this.instances(scene,code);
    }

    public void generate() throws IOException {
        final GDPaths paths=GDPaths.getInstance();
        final Path source=Paths.get(paths.GAME_JSON_PATH).toAbsolutePath().normalize();
        final String review=System.getProperty("gd.offline.unavailableServices","");
        if (!review.isEmpty()) {
            try {
                final byte[] digest=MessageDigest.getInstance("SHA-256").digest(Files.readAllBytes(source));
                final String actual=String.format(Locale.ROOT,"%064x",new BigInteger(1,digest));
                if (!Boolean.getBoolean("allbinary.test.blockExternalLaunch") || !review.equals(actual)
                        || !("f3d65b6ec259b2369390939256b44d9050a59a555ffb47aac677e512a777a493".equals(review)
                        || "37a1b07d57d1749aa7ef1aea627536a92c54af4fc005bccb44c2f6bb9bb2ee03".equals(review)
                        || "350fb665e8ab5e7cd768c897718143dda3987ea233b58566a05aefcdbcb2bfa6".equals(review)
                        || "13847194133ec7077ca2119aa9ec299685dfe6fdaaffcf8ee9e70b5ea2420f52".equals(review)
                        || "587e458a03f2bf7c251c2c3581baa392e0b60d33de07d2d4205571257017803f".equals(review))) {
                    throw new IllegalArgumentException("Unreviewed offline service test");
                }
                System.out.println("Offline verification "+actual+" authentication unavailable and leaderboard requests fail locally");
            } catch (final Exception error) {
                throw new IOException("Offline verification requires reviewed input and blocked external launches",error);
            }
        }
        if (this.web && this.android) { throw new IllegalArgumentException("Choose one Scene3D backend"); }
        final Path sceneLibrary=source.getParent().resolve(this.web
                ? "platform/html/GDGameThreedPlayN2M/scene3d" : this.android
                ? "platformx/android/GDGameThreedAndroidApplicationNoLicensingGradle/app/src/scene3d"
                : "platform/j2se/GDGameScene3DJOGLJavaLibraryM/src/main");
        final JSONObject game;
        if (System.getProperty("gd.offline.omitLaunchFile","").isEmpty()) {
            game=new JSONObject(new String(Files.readAllBytes(source),StandardCharsets.UTF_8));
        } else {
            try {
                game=GDJSONPersistence.getInstance().load();
            } catch (final Exception error) {
                throw new IOException("Could not load reviewed offline 3D scene",error);
            }
        }
        GDOptionalLibrarySelection.getInstance().selectForBuild(game,System.getProperty("gd.libraries",""));
        // Standalone scene generation can run without the ordinary GDGenerator pass.
        if (Files.isRegularFile(Paths.get(paths.ROOT_PATH,"GDGameOptionalLibrariesP","pom.xsl"))
                || game.getJSONObject("properties").has("gdGameLibraries")) {
            try {
                new GDToOptionalLibrariesPomGenerator().process(game);
            } catch (final Exception error) {
                throw new IOException("Could not write the selected GDGames libraries",error);
            }
        }
        this.extensions=rows(game,"eventsFunctionsExtensions");
        this.globalVariables=rows(game,"variables");
        this.externalLayouts=rows(game,"externalLayouts");
        this.sheets=rows(game,"externalEvents");
        this.dynamicLayouts=false;
        for (int n=0;n<game.getJSONArray("layouts").length();n++) {
            if (hasDynamicPlacement(rows(game.getJSONArray("layouts").getJSONObject(n),"events"))) { this.dynamicLayouts=true; }
        }
        final JSONArray scenes=game.getJSONArray("layouts");
        if (scenes.length()==0) { throw new IOException("No layouts"); }
        final JSONObject properties=game.getJSONObject("properties");
        this.screenOrientation=properties.optString("orientation");
        final String initialName=game.optString("firstLayout","");
        int initial=0;
        for (int index=0;index<scenes.length();index++) {
            if (initialName.equals(scenes.getJSONObject(index).getString("name"))) { initial=index; break; }
        }
        // Native activities and browser clients resolve the optional start layout while packaging.
        if (this.android || this.web) {
            initial=Integer.getInteger("gd.scene3d.layout",initial);
            if (initial<0 || initial>=scenes.length()) { throw new IOException("Invalid Scene3D start layout "+initial); }
        }
        this.loadAssets(game,paths,sceneLibrary.resolve(this.android ? "assets/gdscene3d" : "resources/gdscene3d"));
        this.layoutIndices.clear();
        for (int index=0;index<scenes.length();index++) { this.layoutIndices.put(scenes.getJSONObject(index).getString("name"),index); }
        final StringBuilder code=new StringBuilder("package org.allbinary.game.scene3d;\n\n");
        if (!review.isEmpty()) { code.append("import java.util.HashSet;\n\n"); }
        if (scenes.toString().contains("JSONToVariableStructure2") || scenes.toString().contains("ToJSON(")) {
            final String namespace=this.android ? "org.json." : "org.json.me.";
            code.append("import ").append(namespace).append("JSONObject;\nimport ").append(namespace).append("JSONException;\n");
        }
        code.append("public final class ").append(this.projectType).append(" extends ").append(this.sceneType).append(" {\n");
        if (this.android) {
            code.append("    public static final class Launcher extends GDGlesActivity {\n")
                    .append("        @Override protected GDGlesScene scene() throws Exception { return new GDAndroidProject(); }\n")
                    .append("    }\n");
        }
        code.append("    private final int layout;\n");
        if (!review.isEmpty()) {
            code.append("    private boolean leaderboardUnavailable;\n")
                .append("    private boolean lobbyUnavailable;\n")
                .append("    private final HashSet<").append(this.actorType).append("> localPlayers=new HashSet<>();\n")
                .append("    private boolean authenticationRequested;\n")
                .append("    private final HashSet<String> failedScores=new HashSet<>();\n");
        }
        code.append("    public "+this.projectType+"() throws Exception { this(")
                .append(this.web ? Integer.toString(initial) : "Integer.getInteger(\"gd.scene3d.layout\"," + initial + ")").append("); }\n")
                .append("    @Override protected "+this.sceneType+" nextScene(final int index) throws Exception { return new "+this.projectType+"(index); }\n")
                .append("    private "+this.projectType+"(final int index) throws Exception {\n");
        code.append("        this.title=").append(literal(properties.getString("name"))).append(";\n");
        code.append("        this.width=").append(properties.getInt("windowWidth")).append(";\n");
        code.append("        this.height=").append(properties.getInt("windowHeight")).append(";\n");
        code.append("        this.layout=index;\n");
        if (this.web) {
            // Restart must reopen the initial game layout even when the menu is layout zero.
            code.append("        this.sceneIndex=index;\n");
        }
        final JSONArray adapters=rows(properties,"gdGameLibraries");
        for (int i=0;i<adapters.length();i++) {
            if ("Recast4j".equals(adapters.getString(i))) {
                code.append(this.web || this.android ? "        this.useNavigation(new GDRecast4jSceneNavigation());\n"
                        : "        this.useRecast4j();\n");
                break;
            }
        }
        for (int i=0;i<adapters.length();i++) {
            if ("Jolt".equals(adapters.getString(i))) {
                code.append(this.android || this.web ? "        this.spheres.useSolver(new GDJoltBodies<"+this.actorType+">());\n"
                        : "        this.useJolt();\n");
                break;
            }
        }
        final StringBuilder[] blocks={code,this.start,this.click,this.frame,this.drag,this.drop,this.done};
        for (final StringBuilder block : blocks) { block.append("        switch (this.layout) {\n"); }
        for (int ordinal=0;ordinal<scenes.length();ordinal++) {
            final int index=(ordinal+initial)%scenes.length();
            final JSONObject scene=scenes.getJSONObject(index);
            this.sceneName=scene.getString("name");
            this.objects.clear();
            final JSONArray global=rows(game,"objects");
            for (int n=0;n<global.length();n++) {
                final JSONObject definition=global.getJSONObject(n);
                this.objects.put(definition.getString("name"),definition);
            }
            for (final StringBuilder block : blocks) { block.append("        case ").append(index).append(": {\n"); }
            final JSONArray events=rows(scene,"events");
            GDScene3DJavaGenerator.readLegacyInstructions(events);
            final int frameStart = this.frame.length();
            try {
                if (events.length()==1 && events.getJSONObject(0).getString("type").endsWith("::JsCode")
                        && !events.getJSONObject(0).optBoolean("disabled",false)) {
                    this.staticLayout(scene,code);
                } else {
                    this.eventLayout(scene,code);
                }
            } catch (final IOException | RuntimeException error) {
                throw new IOException("Layout "+this.sceneName+" - "+error.getMessage(),error);
            }
            if (this.android && this.frame.indexOf("this.releasedRight", frameStart) >= 0) {
                code.append("        this.secondaryTouch = true;\n");
            }
            for (final StringBuilder block : blocks) { block.append("            break;\n        }\n"); }
        }
        for (final StringBuilder block : blocks) {
            block.append("        default: throw new IllegalArgumentException(\"Unknown Scene3D layout\");\n        }\n");
        }
        if (this.android) {
            final GDToThreedAndroidBuildGradleGenerator gradle=new GDToThreedAndroidBuildGradleGenerator();
            final String packageName=properties.optString("packageName","");
            if (!packageName.matches("[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z][A-Za-z0-9_]*)*")) {
                throw new IOException("Android Scene3D needs a valid project package name");
            }
            gradle.packageName=packageName;
            try {
                gradle.process();
            } catch (final Exception failure) {
                throw new IOException("Unable to generate the Android Scene3D Gradle project",failure);
            }
        }
        this.writeProject(sceneLibrary,code);
    }

    private static void fields(final StringBuilder code,final String prefix,final JSONArray variables) {
        GDScene3DJavaGenerator.fields(code,prefix,variables,false);
    }

    private static void fields(final StringBuilder code,final String prefix,final JSONArray variables,final boolean indexed) {
        for (int i=0;i<variables.length();i++) {
            final JSONObject field=variables.getJSONObject(i);
            final String key=indexed ? prefix+"["+i+"]" : prefix+field.getString("name");
            final String type=field.getString("type");
            if ("structure".equals(type)) {
                fields(code,key+".",rows(field,"children"));
            } else if ("array".equals(type)) {
                fields(code,key,rows(field,"children"),true);
            } else if ("string".equals(type)) {
                code.append("        this.strings.put(").append(literal(key)).append(",").append(literal(field.optString("value",""))).append(");\n");
            } else if ("boolean".equals(type) || "number".equals(type)) {
                final double value="boolean".equals(type) ? (field.optBoolean("value",false)?1.0:0.0) : decimal(field,"value",0);
                code.append("        this.numbers.put(").append(literal(key)).append(",").append(value).append(");\n");
            }
        }
    }

    private void eventLayout(final JSONObject scene,final StringBuilder code) throws IOException {
        this.savedFields.clear();
        this.registerFields(this.globalVariables);
        this.registerFields(rows(scene,"variables"));
        fields(code,"",this.globalVariables);
        if (this.dynamicLayouts || this.layoutIndices.size()>1 && this.globalVariables.length()>0) {
            code.append("        for (final String field : this.strings.keySet()) { this.placements.declare(field); }\n")
                    .append("        for (final String field : this.numbers.keySet()) { this.placements.declare(field); }\n");
        }
        // GDJoglScene.open establishes the centered camera from the layer FOV before the startup callbacks.
        final JSONObject layer=named(scene.getJSONArray("layers"),"");
        background(scene,code);
        code.append("        this.fov=").append(decimal(layer,"camera3DFieldOfView",45)).append(";\n");
        code.append("        this.near=").append(decimal(layer,"camera3DNearPlaneDistance",1)).append(";\n");
        code.append("        this.far=").append(decimal(layer,"camera3DFarPlaneDistance",10000)).append(";\n");
        final JSONArray lights=rows(layer,"effects");
        for (int i=0;i<lights.length();i++) {
            final JSONObject light=lights.getJSONObject(i);
            final String kind=light.getString("effectType");
            if (kind.equals("Scene3D::LinearFog") || kind.equals("Scene3D::ExponentialFog") || kind.equals("Scene3D::HemisphereLight")) {
                code.append("        this.effects.put(").append(literal(light.optString("name"))).append(",").append(literal(kind)).append(");\n");
                if (light.optBoolean("disabled",false) && kind.endsWith("Fog")) {
                    code.append("        this.effect(").append(literal(light.optString("name"))).append(",false);\n");
                }
            }
            if ("Scene3D::ExponentialFog".equals(kind)) {
                code.append("        this.fogDensity=").append(decimal(light.getJSONObject("doubleParameters"),"density",0)).append(";\n")
                        .append("        this.fogColor="+this.lightingType+".color(").append(literal(light.getJSONObject("stringParameters").getString("color"))).append(");\n");
            }
            if ("Scene3D::LinearFog".equals(kind)) {
                final JSONObject fog=light.getJSONObject("doubleParameters");
                code.append("        this.fogNear=").append(fog.getDouble("near")).append("f;\n")
                        .append("        this.fogFar=").append(fog.getDouble("far")).append("f;\n")
                        .append("        this.fogColor="+this.lightingType+".color(").append(literal(light.getJSONObject("stringParameters").getString("color"))).append(");\n");
            }
            if ("Scene3D::Skybox".equals(kind)) {
                final JSONObject settings=light.getJSONObject("stringParameters");
                for (final String face : new String[]{"front","right","back","left","top","bottom"}) {
                    code.append("        this.sky.add(").append(this.asset(settings.getString(face+"FaceResourceName"))).append(");\n");
                }
            }
            final boolean direct=kind.equals("Scene3D::DirectionalLight");
            if (direct) {
                final JSONObject settings=light.getJSONObject("doubleParameters");
                code.append("        this.light(").append(decimal(settings,"elevation",90)).append(",")
                        .append(decimal(settings,"rotation",0)).append(");\n");
            }
            if (direct || kind.equals("Scene3D::HemisphereLight")) {
                code.append("        this.registerIllumination(").append(literal(light.optString("name"))).append(",").append(literal(kind))
                        .append(",").append(light.getJSONObject("doubleParameters").getDouble("intensity")).append(");\n");
                code.append(direct ? "        this.direct=" : "        this.ambient=")
                        .append(light.getJSONObject("doubleParameters").getDouble("intensity")).append(";\n");
            }
        }
        final JSONArray layers=scene.getJSONArray("layers");
        for (int n=0;n<layers.length();n++) {
            final JSONObject data=layers.getJSONObject(n);
            final JSONArray filters=rows(data,"effects");
            for (int i=0;i<filters.length();i++) {
                final JSONObject filter=filters.getJSONObject(i);
                final String type=filter.optString("effectType");
                if ("CRT".equals(type) || "Glow".equals(type)) {
                    final JSONObject values=filter.getJSONObject("doubleParameters");
                    code.append("        this.registerFilter(").append(literal(filter.getString("name"))).append(",").append(literal(type)).append(",")
                            .append(decimal(values,"noise",0)).append(",").append(decimal(values,"noiseSize",1)).append(",")
                            .append(decimal(values,"innerStrength",0)).append(",").append(!filter.optBoolean("disabled",false)).append(");\n");
                }
            }
            if (!data.optBoolean("visibility",true)) {
                code.append("        this.openLayer(").append(literal(data.getString("name"))).append(",false);\n");
            }
        }
        final JSONArray variables=rows(scene,"variables");
        for (int i=0;i<variables.length();i++) {
            final JSONObject variable=variables.getJSONObject(i);
            if ("structure".equals(variable.getString("type"))) { fields(code,variable.getString("name")+".",rows(variable,"children")); }
            if ("array".equals(variable.getString("type"))) { fields(code,variable.getString("name"),rows(variable,"children"),true); }
            if ("string".equals(variable.getString("type"))) { code.append("        this.strings.put(").append(literal(variable.getString("name"))).append(",").append(literal(variable.optString("value"))).append(");\n"); }
            if ("boolean".equals(variable.getString("type"))) {
                code.append("        this.numbers.put(").append(literal(variable.getString("name"))).append(",")
                        .append(variable.optBoolean("value",false)?1.0:0.0).append(");\n");
            }
            if ("number".equals(variable.getString("type"))) {
                code.append("        this.numbers.put(").append(literal(variable.getString("name"))).append(",")
                        .append(decimal(variable,"value",0)).append(");\n");
            }
        }
        this.instances(scene,code);
        if (this.hockeyControls) {
            this.frame.append(GDScene3DHockey.options());
            final JSONArray initial=rows(scene,"instances");
            for (int i=0;i<initial.length();i++) {
                final JSONObject instance=initial.getJSONObject(i);
                final String name=instance.getString("name");
                if (instance.optBoolean("hidden",false)) {
                    code.append("        this.visible(").append(literal(name)).append(",false);\n");
                }
                if ("UI_ResultMenu".equals(name)) {
                    for (final String part : new String[]{"Panel","Title","FinalScore","ReplayButton"}) {
                        code.append("        this.visible(").append(literal(name+"#"+part)).append(",false);\n");
                    }
                }
                if ("UI_Announcement".equals(name)) { code.append("        this.visible(\"UI_Announcement#Label\",false);\n"); }
                if ("UI_OptionsModal".equals(name)) { code.append("        this.visible(\"UI_OptionsModal#BackButton\",false);\n"); }
            }
        }
        if (rows(scene,"events").toString().contains("SwipeGesture::")) {
            this.frame.append("        this.swipe.update(this.justPressed,this.pressed,this.releasedLeft,this.cursorX,this.cursorY,this.pointerOnLayerX(),this.pointerOnLayerY());\n");
        }
        this.faceTextures.setLength(0);
        if (this.hockeyControls) {
            GDScene3DFrameCode.emit(this.frame,new JSONObject().put("type","BuiltinCommonInstructions::Group")
                    .put("events",rows(scene,"events")),this);
        } else {
            this.events(rows(scene,"events"),this.frame);
        }
        code.append(this.faceTextures);
        if (rows(scene,"objects").toString().contains("BoidsMovement::BoidsMovement")) {
            this.frame.append("        this.advanceFlock(seconds);\n");
        }
    }

    private void writeProject(final Path sceneLibrary,final StringBuilder code) throws IOException {
        code.append("    }\n").append(this.placements).append("    @Override protected void start() {\n").append(this.start);
        code.append("    }\n    @Override protected void clicked(final "+this.buttonType+" button) {\n").append(this.click);
        code.append("    }\n    @Override protected void frame(final double seconds) {\n").append(this.frame);
        code.append("    }\n    @Override protected void dragged(final "+this.actorType+" picked) {\n").append(this.drag);
        code.append("    }\n    @Override protected void dropped(final "+this.actorType+" picked) {\n").append(this.drop);
        code.append("    }\n    @Override protected void completed(final "+this.actorType+" picked, final String key) {\n").append(this.done);
        code.append("    }\n}\n");
        final Path target=sceneLibrary.resolve("java/org/allbinary/game/scene3d/"+this.projectType+".java");
        Files.createDirectories(target.getParent());
        Files.write(target,code.toString().getBytes(StandardCharsets.UTF_8));
        System.out.println("Generated "+(this.web ? "WebGL" : this.android ? "GLES" : "JOGL")+" project "+target);
    }
}
