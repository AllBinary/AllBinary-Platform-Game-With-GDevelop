package org.allbinary.gdevelop.loader;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.HashMap;
import org.json.JSONArray;
import org.json.JSONObject;

/** Compile native Scene3D data and event blocks for the J2SE SWT JOGL application. */
public final class GDScene3DJavaGenerator {
    private final StringBuilder start = new StringBuilder();
    private final StringBuilder drag = new StringBuilder();
    private final StringBuilder drop = new StringBuilder();
    private final StringBuilder done = new StringBuilder();
    private final StringBuilder frame = new StringBuilder();
    private final StringBuilder click = new StringBuilder();
    private final HashMap<String,String> files = new HashMap<>();
    private JSONArray extensions=new JSONArray();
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

    private static JSONArray rows(final JSONObject data, final String key) {
        if (data.has(key)) { return data.getJSONArray(key); }
        return new JSONArray();
    }

    private static void assign(final JSONArray params, final int index) {
        if (!"=".equals(params.getString(index))) { throw new IllegalArgumentException("Expected assignment " + params); }
    }

    String asset(final String name) {
        final String key = name.replace('\\','/');
        if (!this.files.containsKey(key)) { throw new IllegalArgumentException("Undeclared resource " + name); }
        return literal(this.files.get(key));
    }

    private void actions(final StringBuilder code, final JSONObject event, final boolean initial, final boolean pickAll) {
        final JSONArray list = rows(event,"actions");
        for (int i=0;i<list.length();i++) {
            final JSONObject op = list.getJSONObject(i);
            final JSONArray p = op.getJSONArray("parameters");
            final String name = p.optString(0,"");
            switch (type(op)) {
                case "HideLayer": case "ShowLayer":
                    code.append("        this.openLayer(").append(literal(unquote(p.getString(1)))).append(", ")
                            .append(type(op).equals("ShowLayer")).append(");\n");
                    break;
                case "Delete":
                    code.append("        this.pieces.removeIf(view -> view.matches(").append(literal(name)).append("));\n");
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
                case "CameraShake::SetDefaultShakingFrequency":
                    code.append("        this.shakeFrequency=").append(number(p.getString(1),"")).append(";\n");
                    break;
                case "CameraShake::SetDefaultRotationAmplitude":
                    code.append("        this.shakeAmplitude=").append(number(p.getString(1),"")).append(";\n");
                    break;
                case "ThirdPersonCamera::LookFromDistanceAtPosition":
                    code.append("        ").append(GDScene3DFrameCode.orbit(p)).append(";\n");
                    break;
                case "FirstPersonCamera::LookFrom3DObjectEyes":
                    code.append("        for (final Piece view : this.pieces) { if (view.matches(").append(literal(p.getString(1)))
                            .append(")) { this.camera(view); break; } }\n");
                    break;
                case "SetNumberObjectVariable":
                    assign(p,2);
                    if (initial) {
                        code.append("        for (final Piece picked : this.pieces) { if (picked.matches(").append(literal(name)).append(")) {\n");
                    }
                    code.append("            picked.variables.put(").append(literal(p.getString(1))).append(", ")
                            .append(number(p.getString(3),name)).append(");\n");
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
            if (kind.endsWith("::Group")) { this.events(rows(event,"events"),parent); continue; }
            if (!kind.endsWith("::Standard")) { throw new IllegalArgumentException("Unsupported native Scene3D event " + kind); }
            final JSONArray conditions = rows(event,"conditions");
            if (parent==this.frame) {
                final String first=conditions.length()==0 ? "" : type(conditions.getJSONObject(0));
                if (!"SceneJustBegins".equals(first) && !"DepartScene".equals(first)
                        && !"DraggableBehavior::Dragged".equals(first) && !"DraggableBehavior::Dropped".equals(first)
                        && !"Tween::HasFinished".equals(first) && !"ButtonStates::ButtonFSM::IsClicked".equals(first)) {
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
                        code.append("            for (final Piece candidate : this.pieces) { if (candidate.matches(")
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

    private void loadAssets(final JSONObject game, final GDPaths paths, final Path out) throws IOException {
        Files.createDirectories(out);
        final JSONArray resources=game.getJSONObject("resources").getJSONArray("resources");
        for (int n=0;n<resources.length();n++) {
            final JSONObject entry=resources.getJSONObject(n);
            final String kind=entry.getString("kind");
            final String name=entry.getString("name").replace('\\','/');
            final String file=Paths.get(entry.getString("file")).getFileName().toString();
            final Path directory;
            if ("model3D".equals(kind)) { directory=Paths.get(paths.THREED_RESOURCES_PATH); }
            else if ("audio".equals(kind)) { directory=Paths.get(paths.SOUND_RESOURCES_ROOT_PATH,"sounds","release","wav"); }
            else if ("image".equals(kind) || "bitmapFont".equals(kind) || "font".equals(kind)) { directory=Paths.get(paths.TWOD_RESOURCES_PATH); }
            else { throw new IOException("Unsupported resource kind " + kind); }
            if (this.files.containsValue(file)) { throw new IOException("Duplicate resource basename " + file); }
            Files.copy(directory.resolve(file),out.resolve(file),StandardCopyOption.REPLACE_EXISTING);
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
        code.append("        this.dialogs.add(new GDChoiceDialog(").append(literal(object.getString("name")))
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
            code.append("        this.buttons.add(new Button(").append(literal(object.getString("name"))).append(", ")
                    .append(literal(label)).append(", ").append(idle).append(", ")
                    .append(instance.getDouble("x")+child.getDouble("x")).append(", ")
                    .append(instance.getDouble("y")+child.getDouble("y")).append(",0,0,0,0));\n")
                    .append("        this.buttons.get(this.buttons.size()-1).checked=").append(selected).append(";\n");
        }
    }

    private void instances(final JSONObject scene, final StringBuilder code) {
        final JSONArray objects=scene.getJSONArray("objects");
        for (int i=0;i<objects.length();i++) {
            final JSONObject object=objects.getJSONObject(i);
            this.objects.put(object.getString("name"),object);
        }
        final JSONArray groups=rows(scene,"objectsGroups");
        final JSONArray placed=new JSONArray();
        final JSONArray originals=scene.getJSONArray("instances");
        for (int n=0;n<originals.length();n++) { placed.put(originals.getJSONObject(n)); }
        for (int i=0;i<objects.length();i++) {
            final JSONObject definition=objects.getJSONObject(i);
            final String declared=definition.getString("type");
            if (!"Scene3D::Model3DObject".equals(declared) && !"ParticleEmitter3D::ParticleEmitter3D".equals(declared)
                    && !"TextObject::Text".equals(declared)) { continue; }
            final String name=definition.getString("name");
            boolean present=false;
            for (int j=0;j<placed.length();j++) {
                if (name.equals(placed.getJSONObject(j).getString("name"))) { present=true; break; }
            }
            if (!present) { placed.put(new JSONObject().put("name",name).put("template",true)); }
        }
        for (int i=0;i<placed.length();i++) {
            final JSONObject instance=placed.getJSONObject(i);
            final String name=instance.getString("name");
            final JSONObject object=this.objects.get(name);
            final String type=object.getString("type");
            if ("TiledSpriteObject::TiledSprite".equals(type)) {
                code.append("        this.backdrop=").append(this.asset(object.getString("texture"))).append(";\n");
                continue;
            }
            if ("TextObject::Text".equals(type)) {
                final JSONObject style=object.getJSONObject("content");
                code.append("        this.labels.put(").append(literal(name)).append(", new GDSceneLabel(").append(literal(name))
                        .append(", ").append(decimal(instance,"x",0)).append(", ").append(decimal(instance,"y",0))
                        .append(", ").append(this.asset(style.getString("font"))).append(", ").append(style.getDouble("characterSize"))
                        .append(", ").append(literal(style.getString("color"))).append(", ").append(literal(style.getString("text"))).append("));\n");
                if ("center".equals(style.optString("textAlignment"))) {
                    code.append("        this.labels.get(").append(literal(name)).append(").centered=true;\n");
                }
                if (instance.optBoolean("template",false)) {
                    code.append("        this.floatingLabels.add(").append(literal(name)).append(");\n");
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
                    code.append(",").append(emitter.getDouble(key));
                }
                code.append(",").append(Math.round(emitter.getDouble("Duration")*emitter.getDouble("Flow"))).append("));\n");
                continue;
            }
            if ("Light3D::PointLight3D".equals(type) || "Light3D::SpotLight3D".equals(type)) {
                final JSONObject lamp=object.getJSONObject("content");
                final boolean spot=type.equals("Light3D::SpotLight3D");
                code.append("        this.lighting.add(").append(decimal(instance,"x",0)).append(", ")
                        .append(decimal(instance,"y",0)).append(", ").append(decimal(instance,"z",0)).append(", ")
                        .append(decimal(lamp,spot?"ConeLength":"Range",0)).append(", ").append(literal(lamp.getString("Color")))
                        .append(", ").append(decimal(lamp,"Intensity",1)).append(", ").append(decimal(lamp,"Decay",1))
                        .append(", ").append(lamp.optBoolean("IsCastingShadow",false)).append(", ")
                        .append(decimal(instance,"angle",0)).append(", ").append(decimal(instance,"rotationY",0))
                        .append(", ").append(decimal(lamp,"ConeAngle",0)).append(", ").append(decimal(lamp,"Smoothing",0)).append(");\n");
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
                if (instance.optString("layer").isEmpty() && rows(object,"behaviors").length()==0) {
                    code.append("        this.add(new Piece(").append(literal(name)).append(", ").append(this.asset(sprite.getString("image")))
                            .append(", new String[]{}, false, false, false, ").append(decimal(instance,"x",0)).append(", ")
                            .append(decimal(instance,"y",0)).append(", ").append(decimal(instance,"z",0)).append(", ")
                            .append(Math.max(1,decimal(instance,"width",1))).append(", ").append(Math.max(1,decimal(instance,"height",1)))
                            .append(", 0,0,0));\n");
                    final JSONArray fields3d=rows(object,"variables");
                    for (int n=0;n<fields3d.length();n++) {
                        final JSONObject field=fields3d.getJSONObject(n);
                        if ("number".equals(field.getString("type"))) {
                            code.append("        this.last().variables.put(").append(literal(field.getString("name"))).append(",")
                                    .append(field.getDouble("value")).append(");\n");
                        }
                    }
                    continue;
                }
                final JSONObject origin=sprite.getJSONObject("originPoint");
                final boolean custom=instance.optBoolean("customSize",false);
                code.append("        this.buttons.add(new Button(").append(literal(name)).append(", ")
                        .append(literal(state.getString("name"))).append(", ")
                        .append(this.asset(sprite.getString("image")))
                        .append(", ").append(instance.getDouble("x")).append(", ").append(instance.getDouble("y"))
                        .append(", ").append(custom?decimal(instance,"width",0):0).append(", ").append(custom?decimal(instance,"height",0):0)
                        .append(", ").append(decimal(origin,"x",0)).append(", ").append(decimal(origin,"y",0)).append("));\n");
                final JSONArray mappings=rows(object,"behaviors");
                boolean interactive=false;
                for (int b=0;b<mappings.length();b++) {
                    if ("ButtonStates::ButtonFSM".equals(mappings.getJSONObject(b).getString("type"))) { interactive=true; }
                }
                if (!interactive) { code.append("        this.buttons.get(this.buttons.size()-1).interactive=false;\n"); }
                continue;
            }
            if ("Sprite3D::Sprite3D".equals(type)) {
                code.append("        this.markers.put(").append(literal(name)).append(",new Marker(")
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
                continue;
            }
            final boolean model="Scene3D::Model3DObject".equals(type);
            if (!model && !"Scene3D::Cube3DObject".equals(type)) { throw new IllegalArgumentException("Unsupported object " + type); }
            boolean draggable=false;
            final JSONArray behaviors=rows(object,"behaviors");
            for (int b=0;b<behaviors.length();b++) {
                if ("DraggableBehavior::Draggable".equals(behaviors.getJSONObject(b).getString("type"))) { draggable=true; }
            }
            final JSONObject content=object.getJSONObject("content");
            final String resource=content.getString(model ? "modelResourceName" : "frontFaceResourceName");
            if (instance.optBoolean("template",false)) { code.append("        this.templates.put(").append(literal(name)).append(","); }
            else { code.append("        this.add("); }
            code.append("new Piece(").append(literal(name)).append(", ").append(this.asset(resource)).append(", new String[]{");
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
            if (instance.optBoolean("template",false)) {
                code.append("        this.templates.get(").append(literal(name)).append(").modelRotationX=").append(decimal(content,"rotationX",0)).append(";\n");
                code.append("        this.templates.get(").append(literal(name)).append(").modelRotationZ=").append(decimal(content,"rotationZ",0)).append(";\n");
                continue;
            }
            if (model) { code.append("        this.last().modelRotationZ=").append(decimal(content,"rotationZ",0)).append(";\n"); }
            if (!model && content.optBoolean("leftFaceVisible",false) && content.optBoolean("rightFaceVisible",false)) {
                code.append("        this.last().solid=true;\n");
                    if (!content.optString("topFaceResourceName").isEmpty()) {
                        code.append("        this.last().topTexture=").append(this.asset(content.getString("topFaceResourceName"))).append(";\n");
                    }
            }
            if (content.has("tint")) {
                code.append("        this.last().tint=GDLighting3D.color(").append(literal(content.getString("tint"))).append(");\n");
            }
            if (content.optBoolean("isCastingShadow",false)) { code.append("        this.last().casts=true;\n"); }
            if (model && content.has("rotationX")) {
                code.append("        this.last().modelRotationX=").append(content.getDouble("rotationX")).append(";\n");
            }
            final JSONArray variables=rows(object,"variables");
            for (int n=0;n<variables.length();n++) {
                final JSONObject variable=variables.getJSONObject(n);
                if ("number".equals(variable.getString("type"))) {
                    code.append("        this.last().variables.put(").append(literal(variable.getString("name"))).append(", ")
                            .append(decimal(variable,"value",0)).append(");\n");
                }
            }
            for (int b=0;b<behaviors.length();b++) {
                final JSONObject spec=behaviors.getJSONObject(b);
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
                if ("TopDownMovementBehavior::TopDownMovementBehavior".equals(spec.getString("type"))) {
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
                if ("SpriteMultitouchJoystick::TopDownMultitouchMapper".equals(spec.getString("type"))) {
                    code.append("        this.last().mapper=").append(literal(spec.optString("JoystickIdentifier","Primary"))).append(";\n");
                }
                if ("ThirdPersonCamera::ThirdPersonCamera".equals(spec.getString("type"))) {
                    code.append("        this.track(this.last(), ").append(decimal(spec,"Distance",300)).append(", ")
                            .append(decimal(spec,"ElevationAngleOffset",0)).append(", ")
                            .append(decimal(spec,"RotationAngleOffset",0)).append(", ")
                            .append(decimal(spec,"RotationHalfwayDuration",0)).append(", ")
                            .append(decimal(spec,"ElevationHalfwayDuration",0)).append(", ")
                            .append(decimal(spec,"TranslationZHalfwayDuration",0)).append(");\n");
                }
            }
            if (content.has("tileScale")) {
                code.append("        this.last().tileScale=").append(content.getDouble("tileScale")).append(";\n");
            }
        }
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

    private void staticLayout(final JSONObject scene,final StringBuilder code) throws IOException {
        code.append("        this.background=new float[]{").append(scene.optInt("r",0)).append("/255f,")
                .append(scene.optInt("v",0)).append("/255f,").append(scene.optInt("b",0)).append("/255f};\n");
        final JSONArray events=scene.getJSONArray("events");
        if (events.length()!=1) { throw new IOException("Expected one camera configuration per static layout"); }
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
        this.objects.clear();
        this.instances(scene,code);
    }

    public void generate() throws IOException {
        final GDPaths paths=GDPaths.getInstance();
        final Path source=Paths.get(paths.GAME_JSON_PATH).toAbsolutePath().normalize();
        final Path application=source.getParent().resolve("platformx/j2se/GDGameThreedJ2SEWithSWTJOGLFastBuildApplicationM/src/main");
        final JSONObject game=new JSONObject(new String(Files.readAllBytes(source),StandardCharsets.UTF_8));
        this.extensions=rows(game,"eventsFunctionsExtensions");
        final JSONArray scenes=game.getJSONArray("layouts");
        final JSONObject scene=game.getJSONArray("layouts").getJSONObject(0);
        final JSONObject properties=game.getJSONObject("properties");
        final JSONObject layer=named(scene.getJSONArray("layers"),"");
        this.loadAssets(game,paths,application.resolve("resources/gdscene3d"));
        final StringBuilder code=new StringBuilder("package org.allbinary.game.scene3d;\n\npublic final class GDScene3DProject extends GDJoglScene {\n    public GDScene3DProject() throws Exception {\n");
        code.append("        this.title=").append(literal(properties.getString("name"))).append(";\n");
        code.append("        this.width=").append(properties.getInt("windowWidth")).append(";\n");
        code.append("        this.height=").append(properties.getInt("windowHeight")).append(";\n");
        if (scenes.length()>1) {
            code.append("        switch (Integer.getInteger(\"gd.scene3d.layout\",0)) {\n");
            for (int i=0;i<scenes.length();i++) {
                code.append("        case ").append(i).append(":\n");
                this.staticLayout(scenes.getJSONObject(i),code);
                code.append("        break;\n");
            }
            code.append("        default: throw new IllegalArgumentException(\"Unknown Scene3D layout\");\n        }\n");
        } else {
        code.append("        this.fov=").append(decimal(layer,"camera3DFieldOfView",45)).append(";\n");
        code.append("        this.near=").append(decimal(layer,"camera3DNearPlaneDistance",1)).append(";\n");
        code.append("        this.far=").append(decimal(layer,"camera3DFarPlaneDistance",10000)).append(";\n");
        final JSONArray lights=rows(layer,"effects");
        for (int i=0;i<lights.length();i++) {
            final JSONObject light=lights.getJSONObject(i);
            final String kind=light.getString("effectType");
            if ("Scene3D::LinearFog".equals(kind)) {
                final JSONObject fog=light.getJSONObject("doubleParameters");
                code.append("        this.fogNear=").append(fog.getDouble("near")).append("f;\n")
                        .append("        this.fogFar=").append(fog.getDouble("far")).append("f;\n")
                        .append("        this.fogColor=GDLighting3D.color(").append(literal(light.getJSONObject("stringParameters").getString("color"))).append(");\n");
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
                code.append(direct ? "        this.direct=" : "        this.ambient=")
                        .append(light.getJSONObject("doubleParameters").getDouble("intensity")).append(";\n");
            }
        }
        final JSONArray variables=rows(scene,"variables");
        for (int i=0;i<variables.length();i++) {
            final JSONObject variable=variables.getJSONObject(i);
            if ("number".equals(variable.getString("type"))) {
                code.append("        this.numbers.put(").append(literal(variable.getString("name"))).append(",")
                        .append(decimal(variable,"value",0)).append(");\n");
            }
        }
        this.instances(scene,code);
        this.events(scene.getJSONArray("events"),this.frame);
        }
        code.append("    }\n    @Override protected void start() {\n").append(this.start);
        code.append("    }\n    @Override protected void clicked(final Button button) {\n").append(this.click);
        code.append("    }\n    @Override protected void frame(final double seconds) {\n").append(this.frame);
        code.append("    }\n    @Override protected void dragged(final Piece picked) {\n").append(this.drag);
        code.append("    }\n    @Override protected void dropped(final Piece picked) {\n").append(this.drop);
        code.append("    }\n    @Override protected void completed(final Piece picked, final String key) {\n").append(this.done);
        code.append("    }\n}\n");
        final Path target=application.resolve("java/org/allbinary/game/scene3d/GDScene3DProject.java");
        Files.createDirectories(target.getParent());
        Files.write(target,code.toString().getBytes(StandardCharsets.UTF_8));
        System.out.println("Generated JOGL project " + target + " instances=" + scene.getJSONArray("instances").length());
    }
}
