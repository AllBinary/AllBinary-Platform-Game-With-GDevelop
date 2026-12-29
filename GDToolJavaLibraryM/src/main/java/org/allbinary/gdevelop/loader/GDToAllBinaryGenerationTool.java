/*
 * GDevelop to AllBinary Core
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights
 * reserved. This project is released under the MIT License.
 */
package org.allbinary.gdevelop.loader;

import org.allbinary.canvas.Processor;
import org.allbinary.data.tree.dom.document.DomDocumentHelper;
import org.allbinary.data.tree.dom.document.XmlDocumentHelper;
import org.allbinary.gdevelop.json.GDLayout;
import org.allbinary.gdevelop.json.GDProject;
import org.allbinary.gdevelop.json.GDProjectStrings;
import org.allbinary.gdevelop.json.GDResourcesManager;
import java.nio.file.Paths;
import org.allbinary.gdevelop.json.event.GDEvent;
import org.allbinary.gdevelop.json.event.GDExpression;
import org.allbinary.gdevelop.json.event.GDInstruction;
import org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory;
import org.allbinary.gdevelop.json.event.builtin.GDGroupEvent;
import org.allbinary.gdevelop.json.event.builtin.GDStandardEvent;
import org.allbinary.gdevelop.json.resource.GDResource;
import org.allbinary.gdevelop.loader.utils.XmlUnicodeReplacer;
import org.allbinary.logic.io.BufferedWriterUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileListFetcher;
import org.allbinary.string.CommonLabels;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;
import org.json.XML;

/**
 *
 * @author User
 */
public class GDToAllBinaryGenerationTool
{
    protected final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();
    private final BufferedWriterUtil bufferedWriterUtil = BufferedWriterUtil.getInstance();
    private final GDPaths gdPaths = GDPaths.getInstance();
    private final GDData gdData = GDData.getInstance();
    private final GDToolStrings gdToolStrings = GDToolStrings.getInstance();
    private final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();

    private final TimeDelayHelper timeDelayHelper = new TimeDelayHelper(Integer.MAX_VALUE);

    private final BasicArrayList duplicateCheckList = new BasicArrayListD();

    // The desktop C# target uses only 2D resources. Android generators resolve
    // their templates during construction, before process() is called.
    private final boolean desktopOnly = this.gdPaths.isDesktopOnly();
    private final GDNameGenerator[] gdNameFileGeneratorArray = this.desktopOnly ? new GDNameGenerator[0] : new GDNameGenerator[] {
        new GDToAndroidManifestGenerator(),
        new GDToAndroidManifestGradleGenerator(),
        new GDToAndroidManifestKtGradleGenerator(),
        new GDToThreedAndroidManifestGenerator(),
        new GDToThreedAndroidManifestGradleGenerator(),
        new GDToAndroidResourcesGenerator(),
        new GDToThreedAndroidResourcesGenerator(),
        new GDToAndroidGameActivityGenerator(),
        new GDToThreedAndroidGameActivityGenerator(),
        new GDToAndroidGameActivityGenerator(),
        new GDToAndroidResourceStringsXmlGenerator(),
        new GDToAndroidResourceStringsXmlGradleGenerator(),
        new GDToAndroidResourceStringsXmlKtGradleGenerator(),
        new GDToThreedAndroidResourceStringsXmlGenerator(),
        new GDToThreedAndroidResourceStringsXmlGradleGenerator(),
        new GDToAndroidBuildGradleGenerator(),
        new GDToAndroidBuildKtGradleGenerator(),
        new GDToThreedAndroidBuildGradleGenerator(),
    };
    
    private final GDToAndroidRClassGenerator androidRClassGenerator = this.desktopOnly ? null : new GDToAndroidRClassGenerator();
    private final GDToThreedAndroidRClassGenerator threedAndroidRClassGenerator = this.desktopOnly ? null : new GDToThreedAndroidRClassGenerator();
    private final GDToAllBinaryResourcesGenerator allBinaryResourcesGenerator = new GDToAllBinaryResourcesGenerator();
    private final GDToAndroidResourcesGradleGenerator allBinaryAndroidResourcesGenerator = this.desktopOnly ? null : new GDToAndroidResourcesGradleGenerator();
    private final GDToThreedAndroidResourcesGradleGenerator allBinaryThreedAndroidResourcesGenerator = this.desktopOnly ? null : new GDToThreedAndroidResourcesGradleGenerator();
    private final GDToAllBinarySoundsGenerator soundsGenerator = new GDToAllBinarySoundsGenerator();
    private final GDToAllBinaryEarlyResourceInitializationGenerator earlyResourceInitializationGenerator = this.desktopOnly ? null : new GDToAllBinaryEarlyResourceInitializationGenerator();
    private final GDToThreedAllBinaryEarlyResourceInitializationGenerator threedEarlyResourceInitializationGenerator = this.desktopOnly ? null : new GDToThreedAllBinaryEarlyResourceInitializationGenerator();
    private final GDToThreedAllBinarySceneAndroidResourcesGradleGenerator threedSceneEarlyResourceInitializationGenerator = this.desktopOnly ? null : new GDToThreedAllBinarySceneAndroidResourcesGradleGenerator();
    private final GDToAllBinaryRotationGenerator allBinaryRotationGenerator = new GDToAllBinaryRotationGenerator();

    private final GDToAllBinaryGlobalGenerator midletGenerator = new GDToAllBinaryGlobalGenerator();
    private final GDToOptionalLibrariesPomGenerator optionalLibrariesPomGenerator = new GDToOptionalLibrariesPomGenerator();
    private final GDLayoutsToAllBinaryGenerator levelBuilderGenerator = new GDLayoutsToAllBinaryGenerator(
            this.gdData.GD_BASE_LEVEL_BUILDER,
            "GDGameBaseJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\level\\GDGame", "LevelBuilder.java");
    private final GDLayoutsToAllBinaryGenerator runnableGenerator = new GDLayoutsToAllBinaryGenerator(
            this.gdData.GD_BASE_LAYOUT_RUNNABLE,
            "GDGameBaseJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\midlet\\GDGame", "CanvasRunnable.java");
    private final GDLayoutsToAllBinaryGenerator levelBuilderThreedGenerator = this.desktopOnly ? null : new GDLayoutsToAllBinaryGenerator(
            this.gdData.GD_THREED_LEVEL_BUILDER,
            "GDGameThreedBaseJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\level\\GDGame", "LevelBuilder.java");
    private final GDLayoutsToAllBinaryGenerator runnableThreedGenerator = this.desktopOnly ? null : new GDLayoutsToAllBinaryGenerator(
            this.gdData.GD_THREED_LAYOUT_RUNNABLE,
            "GDGameThreedBaseJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\midlet\\GDGame", "CanvasRunnable.java");
    //private final GDLayoutsToAllBinaryGenerator startRunnableGenerator = new GDLayoutsToAllBinaryGenerator(
            //this.gdXsl.GD_BASE_LAYOUT_START_RUNNABLE,
            //"GDGameBaseJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\GDGameStart", "CanvasRunnable.java");
    //private final GDLayoutsToAllBinaryGenerator startRunnableThreedGenerator = new GDLayoutsToAllBinaryGenerator(
            //this.gdXsl.GD_THREED_LAYOUT_START_RUNNABLE
            //"GDGameThreedBaseJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\GDGameStart", "CanvasRunnable.java");
    private final BasicArrayList layoutList = new BasicArrayListD();

    private final String LOAD_STANDARD_EVENT = "loadStandardEvent";
    
    private final String LOAD_ACTIONS = "loadActions";
    private final String ACTION_LIST_SIZE = "actionList size: ";
    private final String INSTRUCTION_TYPE_VALUE = "instruction.typeValue: ";
    private final String LAYOUT_TOTAL = "Layout Total: ";
    private final String OBJECTS = "Objects: ";
    private final String CONTENT_REMOVE = "Contentx remove: ";
    private final String X = "x";
    private final String PARAMETERS_EXPRESSION_LIST = "parametersExpressionList size: ";
    private final String LOAD_EXPRESSION = "loadExpressions";
    private final String PARAMETERS_EXPRESSION = "loadExpression: ";
    
    private final String PRELOAD_SOUND = "PreloadSound";
    private final String PLAY_SOUND = "PlaySound";
    private final String PLAY_MUSIC = "PlayMusic";

    private final String SCALE = "scale";
    private final String SCALE1 = "scale1";
    private final String SCALE_TOUCH = "scaletouch";
    private final String ANDROID = "android";
    private final String HTML = "html";
    private final String J2SE = "j2se";
    private final String ONEX = "1.0f";
    private final String TWOX = "2.0f";
    private final String HALFX = "0.5f";
    
    public GDToAllBinaryGenerationTool()
    {
    }

    public void process() throws Exception
    {
        this.timeDelayHelper.setStartTimeTNT();

        final GDJSONPersistence gdJSONPersistence = GDJSONPersistence.getInstance();
        final JSONObject gameAsConfigurationJSONObject = gdJSONPersistence.load();
        
        //new UpdateEnemyExclusionRatio().process(gameAsConfigurationJSONObject);
        //new ReduceObjectsForTesting().process(gameAsConfigurationJSONObject);
        //gdJSONPersistence.save(gameAsConfigurationJSONObject);
        
        this.process(gameAsConfigurationJSONObject);
    }

    private void renameEventLinks(final JSONArray events, final HashMap<String, String> symbols) throws Exception {
        if (events == null) { return; }
        for (int index = 0; index < events.length(); index++) {
            if (!(events.get(index) instanceof JSONObject)) { continue; }
            final JSONObject event = events.getJSONObject(index);
            if ("BuiltinCommonInstructions::Link".equals(event.optString("type"))) {
                final String target = event.optString("target");
                if (symbols.containsKey(target)) { event.put("target", symbols.get(target)); }
            }
            this.renameEventLinks(event.optJSONArray("events"), symbols);
        }
    }

    // Link names become identifiers in the generated layout. Rename the in-memory
    // sheet and each link together without changing external layout titles.
    static void filterEventTrees(final JSONArray owners) throws Exception {
        if (owners == null) { return; }
        for (int i = 0; i < owners.length(); i++) {
            final JSONObject owner = owners.getJSONObject(i);
            final JSONArray events = owner.optJSONArray("events");
            if (events == null) { continue; }
            final JSONArray enabled = new JSONArray();
            for (int j = 0; j < events.length(); j++) {
                final JSONObject event = events.getJSONObject(j);
                if (!"true".equalsIgnoreCase(event.optString("disabled"))) { enabled.put(event); }
            }
            if (enabled.length() != events.length()) { owner.put("events",enabled); }
            GDToAllBinaryGenerationTool.filterEventTrees(enabled);
        }
    }

    // The editor association is only the default owner. A full link in another layout
    // needs its own event tree so object references resolve against the caller's lists.
    static void prepareExternalEventUsage(final JSONObject project) {
        final JSONArray external=project.optJSONArray("externalEvents");
        final JSONArray layouts=project.optJSONArray("layouts");
        if (layouts==null) { return; }
        final HashMap<String,JSONObject> sheets=new HashMap<>();
        // LinkEvent resolves an external sheet before a layout with the same name.
        for (int i=0;i<layouts.length();i++) {
            final JSONObject layout=layouts.getJSONObject(i);
            if (layout.has("events")) { sheets.put(layout.getString("name"),layout); }
        }
        final int sheetCount=external==null ? 0 : external.length();
        for (int i=0;i<sheetCount;i++) {
            final JSONObject sheet=external.getJSONObject(i);
            if (sheet.has("events")) { sheets.put(sheet.getString("name"),sheet); }
        }
        for (int i=0;i<layouts.length();i++) {
            final JSONObject layout=layouts.getJSONObject(i);
            GDToAllBinaryGenerationTool.bindEventLinks(layout.optJSONArray("events"),layout.getString("name"),sheets,new HashSet<>());
        }
        for (int i=0;i<sheetCount;i++) {
            final JSONObject sheet=external.getJSONObject(i);
            final HashSet<String> active=new HashSet<>();
            active.add(sheet.getString("name"));
            GDToAllBinaryGenerationTool.bindEventLinks(sheet.optJSONArray("events"),sheet.optString("associatedLayout"),sheets,active);
        }
    }

    private static void bindEventLinks(final JSONArray events, final String layout,
            final HashMap<String,JSONObject> sheets, final HashSet<String> active) {
        if (events==null) { return; }
        for (int i=0;i<events.length();i++) {
            final JSONObject event=events.getJSONObject(i);
            final String target=event.optString("target");
            if ("BuiltinCommonInstructions::Link".equals(event.optString("type")) && sheets.containsKey(target)
                    && event.has("include") && "0".equals(event.getJSONObject("include").optString("includeConfig"))
                    && !layout.equals(sheets.get(target).optString("associatedLayout"))) {
                if (!active.add(target)) { throw new IllegalArgumentException("Circular external event link "+target); }
                final JSONArray content=new JSONArray(sheets.get(target).getJSONArray("events").toString());
                GDToAllBinaryGenerationTool.bindEventLinks(content,layout,sheets,active);
                active.remove(target);
                event.put("type","BuiltinCommonInstructions::Group");
                event.put("name",target);
                event.put("source","");
                event.put("creationTime",0);
                event.put("colorR",0);
                event.put("colorG",0);
                event.put("colorB",0);
                event.put("parameters",new JSONArray());
                event.put("events",content);
                event.remove("include");
                event.remove("target");
            } else {
                GDToAllBinaryGenerationTool.bindEventLinks(event.optJSONArray("events"),layout,sheets,active);
            }
        }
    }

    private void prepareExternalEventSymbols(final JSONObject project) throws Exception {
        final JSONArray sheets = project.optJSONArray("externalEvents");
        if (sheets == null || sheets.length() == 0) { return; }
        final HashSet<String> used = new HashSet<>();
        final HashMap<String, String> symbols = new HashMap<>();
        for (int i = 0; i < sheets.length(); i++) { used.add(sheets.getJSONObject(i).optString("name")); }
        for (int i = 0; i < sheets.length(); i++) {
            final JSONObject sheet = sheets.getJSONObject(i);
            final String name = sheet.optString("name");
            final StringBuilder identifier = new StringBuilder();
            if (name.isEmpty() || !Character.isJavaIdentifierStart(name.charAt(0))) { identifier.append('_'); }
            for (int j = 0; j < name.length(); j++) {
                final char ch = name.charAt(j);
                identifier.append(Character.isJavaIdentifierPart(ch) ? ch : '_');
            }
            if (name.contentEquals(identifier)) { continue; }
            if (!symbols.containsKey(name)) {
                while (used.contains(identifier.toString())) { identifier.append('_'); }
                used.add(identifier.toString());
                symbols.put(name, identifier.toString());
            }
            sheet.put("name", symbols.get(name));
        }
        if (!symbols.isEmpty()) {
            this.renameEventLinks(project.optJSONArray("layouts"), symbols);
            this.renameEventLinks(sheets, symbols);
        }
    }

    // Java resource fields are derived from the file basename. Legacy projects can use
    // aliases such as "Push" for the sound in "assets/Push.wav".
    private static void resolveResources(final JSONObject game) throws Exception {
        // The legacy storage identifier has an eight-character limit.
        final JSONObject properties = game.getJSONObject("properties");
        final String packageName = properties.optString("packageName");
        final String shortName = properties.optString("shortName", packageName.substring(packageName.lastIndexOf('.') + 1));
        if (shortName.isEmpty() || shortName.length() > 8) {
            properties.put("shortName", Integer.toHexString(packageName.hashCode()));
        }
        final HashMap<String, String> images = new HashMap<>();
        final HashMap<String, String> sounds = new HashMap<>();
        if (!game.has("resources")) { return; }
        final JSONArray resources = game.getJSONObject("resources").optJSONArray("resources");
        if (resources == null) { return; }
        for (int i = 0; i < resources.length(); i++) {
            final JSONObject resource = resources.getJSONObject(i);
            final String file = resource.optString("file").replace('\\', '/');
            final String base = file.substring(file.lastIndexOf('/') + 1);
            final String name = resource.optString("name");
            if (name.isEmpty() || base.isEmpty()) { continue; }
            if ("image".equals(resource.optString("kind"))) {
                images.put(name, base.replace(' ', '_').replace('-', '_'));
            } else if ("audio".equals(resource.optString("kind"))) {
                sounds.put(name, base);
            }
        }
        GDToAllBinaryGenerationTool.resolveObjects(game, images);
        for (final String section : new String[]{"layouts", "externalEvents"}) {
            final JSONArray owners = game.optJSONArray(section);
            if (owners == null) { continue; }
            for (int i = 0; i < owners.length(); i++) {
                final JSONObject owner = owners.getJSONObject(i);
                GDToAllBinaryGenerationTool.resolveObjects(owner, images);
                GDToAllBinaryGenerationTool.resolveActions(owner.optJSONArray("events"), sounds);
            }
        }
    }

    private static void resolveObjects(final JSONObject owner, final HashMap<String, String> images) throws Exception {
        final JSONArray objects = owner.optJSONArray("objects");
        if (objects == null) { return; }
        for (int i = 0; i < objects.length(); i++) {
            final JSONArray animations = objects.getJSONObject(i).optJSONArray("animations");
            if (animations == null) { continue; }
            for (int j = 0; j < animations.length(); j++) {
                final JSONArray directions = animations.getJSONObject(j).optJSONArray("directions");
                if (directions == null) { continue; }
                for (int k = 0; k < directions.length(); k++) {
                    final JSONArray frames = directions.getJSONObject(k).optJSONArray("sprites");
                    if (frames == null) { continue; }
                    for (int n = 0; n < frames.length(); n++) {
                        final JSONObject sprite = frames.getJSONObject(n);
                        final String image = sprite.optString("image");
                        if (images.containsKey(image)) { sprite.put("image", images.get(image)); }
                    }
                }
            }
        }
    }

    private static void resolveActions(final JSONArray events, final HashMap<String, String> sounds) throws Exception {
        if (events == null) { return; }
        for (int i = 0; i < events.length(); i++) {
            final JSONObject event = events.getJSONObject(i);
            GDToAllBinaryGenerationTool.resolveActions(event.optJSONArray("events"), sounds);
            final JSONArray actions = event.optJSONArray("actions");
            if (actions == null) { continue; }
            for (int j = 0; j < actions.length(); j++) {
                final JSONObject action = actions.getJSONObject(j);
                final JSONArray parameters = action.optJSONArray("parameters");
                if (parameters == null || parameters.length() < 2) { continue; }
                final String type = action.getJSONObject("type").optString("value");
                final String sound = parameters.optString(1);
                if (sounds.containsKey(sound) && ("PlaySound".equals(type) || "PlaySoundOnChannel".equals(type)
                        || "PlayMusic".equals(type) || "PlayMusicOnChannel".equals(type))) {
                    parameters.put(1, sounds.get(sound));
                }
                if ("ModVarScene".equals(type) && parameters.length() >= 3) {
                    final String expression = parameters.optString(2).trim();
                    if ("CameraCenterX(\"\", )".equals(expression) || "CameraCenterY(\"\", )".equals(expression)) {
                        parameters.put(2, expression.substring(0, expression.indexOf('(')) + "()");
                    }
                }
            }
        }
    }

    // Legacy layer lists, factories and image arrays all index concrete objects in the same order.
    private static void expandGroup(final JSONArray members, final HashMap<String, JSONArray> groups,
            final HashSet<String> visited, final HashSet<String> added, final JSONArray result) throws Exception {
        for (int index = 0; index < members.length(); index++) {
            final JSONObject member = members.getJSONObject(index);
            final String name = member.getString("name");
            if (groups.containsKey(name)) {
                if (visited.add(name)) {
                    GDToAllBinaryGenerationTool.expandGroup(groups.get(name), groups, visited, added, result);
                }
            } else if (added.add(name)) {
                result.put(member);
            }
        }
    }

    private static HashSet<String> collectObjectNames(final JSONArray objects) {
        final HashSet<String> names = new HashSet<>();
        if (objects != null) {
            for (int index = 0; index < objects.length(); index++) {
                names.add(objects.getJSONObject(index).getString("name"));
            }
        }
        return names;
    }

    // A global group containing only objects from one layout must use that layout's layer lists.
    static void placeSceneGroups(final JSONObject project) {
        final JSONArray layouts = project.optJSONArray("layouts");
        final JSONArray groups = project.optJSONArray("objectsGroups");
        if (layouts == null || groups == null || groups.length() == 0) { return; }
        final HashSet<String> globals = GDToAllBinaryGenerationTool.collectObjectNames(project.optJSONArray("objects"));
        final JSONArray retained = new JSONArray();
        for (int index = 0; index < groups.length(); index++) {
            final JSONObject group = groups.getJSONObject(index);
            final HashSet<String> members = GDToAllBinaryGenerationTool.collectObjectNames(group.optJSONArray("objects"));
            int match = -1;
            if (!members.isEmpty() && Collections.disjoint(globals, members)) {
                for (int scene = 0; scene < layouts.length(); scene++) {
                    final JSONObject layout = layouts.getJSONObject(scene);
                    if (GDToAllBinaryGenerationTool.collectObjectNames(layout.optJSONArray("objects")).containsAll(members)) {
                        if (match >= 0) { match = -1; break; }
                        match = scene;
                    }
                }
            }
            if (match >= 0) {
                final JSONObject owner = layouts.getJSONObject(match);
                if (!owner.has("objectsGroups")) { owner.put("objectsGroups", new JSONArray()); }
                final JSONArray local = owner.getJSONArray("objectsGroups");
                if (!GDToAllBinaryGenerationTool.collectObjectNames(local).contains(group.getString("name"))) {
                    local.put(group);
                    continue;
                }
            }
            retained.put(group);
        }
        project.put("objectsGroups", retained);
    }

    private static void expandLayoutGroups(final JSONObject project) throws Exception {
        final JSONArray layouts = project.optJSONArray("layouts");
        if (layouts == null) { return; }
        for (int index = 0; index < layouts.length(); index++) {
            final JSONObject layout = layouts.getJSONObject(index);
            final JSONArray definitions = layout.optJSONArray("objectsGroups");
            if (definitions == null) { continue; }
            final HashMap<String, JSONArray> groups = new HashMap<>();
            for (int group = 0; group < definitions.length(); group++) {
                final JSONObject definition = definitions.getJSONObject(group);
                if (definition.has("objects")) {
                    groups.put(definition.getString("name"), definition.getJSONArray("objects"));
                }
            }
            // A concrete object with the same name takes precedence over a group.
            final JSONArray objects = layout.optJSONArray("objects");
            if (objects != null) {
                for (int object = 0; object < objects.length(); object++) {
                    groups.remove(objects.getJSONObject(object).getString("name"));
                }
            }
            for (int group = 0; group < definitions.length(); group++) {
                final JSONObject definition = definitions.getJSONObject(group);
                final JSONArray members = definition.optJSONArray("objects");
                if (members == null) { continue; }
                for (int member = 0; member < members.length(); member++) {
                    if (groups.containsKey(members.getJSONObject(member).getString("name"))) {
                        final JSONArray result = new JSONArray();
                        GDToAllBinaryGenerationTool.expandGroup(members, groups, new HashSet<>(), new HashSet<>(), result);
                        definition.put("objects", result);
                        break;
                    }
                }
            }
        }
    }

    // The same extension can be bundled twice by separate imported components.
    // Keep source order and leave conflicting definitions visible to the compiler.
    private static void coalesceIdenticalExtensions(final JSONObject project) throws Exception {
        final String key = "eventsFunctionsExtensions";
        final JSONArray definitions = project.optJSONArray(key);
        if (definitions == null || definitions.length() < 2) { return; }
        final HashMap<String, JSONObject> first = new HashMap<>();
        final JSONArray unique = new JSONArray();
        for (int index = 0; index < definitions.length(); index++) {
            final JSONObject definition = definitions.getJSONObject(index);
            final String name = definition.optString("name");
            if (!name.isEmpty() && first.containsKey(name)) {
                if (first.get(name).toString().equals(definition.toString())) { continue; }
            } else {
                first.put(name, definition);
            }
            unique.put(definition);
        }
        if (unique.length() != definitions.length()) { project.put(key, unique); }
    }

    // Native-only exports can omit an optional extension if nothing outside the
    // definition references it. Keep the input JSON and normal exports intact.
    private static void omitUnreferencedDialog(final JSONObject project) throws Exception {
        final String key = "eventsFunctionsExtensions";
        final JSONArray definitions = project.getJSONArray(key);
        final JSONArray retained = new JSONArray();
        for (int index = 0; index < definitions.length(); index++) {
            final JSONObject definition = definitions.getJSONObject(index);
            if (!"LeaderboardDialog".equals(definition.optString("name"))) {
                retained.put(definition);
            }
        }
        if (retained.length() + 1 != definitions.length()) {
            throw new IllegalArgumentException("Expected one optional leaderboard dialog");
        }
        final JSONObject nativeProject = new JSONObject(project.toString());
        nativeProject.put(key, retained);
        final String content = nativeProject.toString();
        if (content.contains("LeaderboardDialog") || content.contains("PlayerAuthentication::")
                || content.contains("Leaderboards::")) {
            throw new IllegalArgumentException("Online feature still referenced in offline export");
        }
        project.put(key, retained);
    }

    // Case-sensitive names stay intact. Only colliding generated Java constants need a suffix.
    private static void markCaseCollisions(final JSONObject project) throws Exception {
        final JSONArray layouts = project.getJSONArray("layouts");
        for (int i = 0; i < layouts.length(); i++) {
            final JSONObject layout = layouts.getJSONObject(i);
            final JSONArray objects = layout.optJSONArray("objects");
            if (objects == null) { continue; }
            final HashSet<String> symbols = new HashSet<>();
            final JSONArray collisions = new JSONArray();
            for (int j = 0; j < objects.length(); j++) {
                final String name = objects.getJSONObject(j).getString("name");
                if (!symbols.add(name.toUpperCase(Locale.ROOT))) {
                    collisions.put(name);
                }
            }
            if (collisions.length() > 0) { layout.put("gdCaseObject",collisions); }
        }
    }

    public void process(final JSONObject gameAsConfigurationJSONObject) throws Exception
    {
    
        final StringMaker stringMaker = new StringMaker();
        final GDProject gdProject = new GDProject();
        GDOptionalLibrarySelection.getInstance().selectForBuild(gameAsConfigurationJSONObject,System.getProperty("gd.libraries",""));
        if (Boolean.getBoolean("gd.offline.omitUnreferencedDialog")) {
            GDToAllBinaryGenerationTool.omitUnreferencedDialog(gameAsConfigurationJSONObject);
        }
        GDToAllBinaryGenerationTool.coalesceIdenticalExtensions(gameAsConfigurationJSONObject);
        // Disabled branches may contain unfinished expressions. Exclude them before assigning node IDs.
        GDToAllBinaryGenerationTool.filterEventTrees(gameAsConfigurationJSONObject.optJSONArray("layouts"));
        GDToAllBinaryGenerationTool.filterEventTrees(gameAsConfigurationJSONObject.optJSONArray("externalEvents"));
        if (this.gdPaths.language.isJava()) { GDToAllBinaryGenerationTool.prepareExternalEventUsage(gameAsConfigurationJSONObject); }
        this.prepareExternalEventSymbols(gameAsConfigurationJSONObject);
        if (Boolean.getBoolean("gd.web.sceneResources")) {
            GDToAllBinaryGenerationTool.resolveResources(gameAsConfigurationJSONObject);
        }
        if (this.gdPaths.language.isJava()) {
            new GDBitmapTextImporter().prepare(gameAsConfigurationJSONObject, this.gdPaths.TWOD_RESOURCES_PATH);
        }
        new GDSliderVariants().prepare(gameAsConfigurationJSONObject);
        if (this.gdPaths.language.isJava()) { GDToAllBinaryGenerationTool.placeSceneGroups(gameAsConfigurationJSONObject); }
        GDToAllBinaryGenerationTool.expandLayoutGroups(gameAsConfigurationJSONObject);
        gdProject.load(gameAsConfigurationJSONObject);
        GDResourceSelection.getInstance().indexFirstFrames(gameAsConfigurationJSONObject);
        this.xmlConversionHack(gameAsConfigurationJSONObject);
        if (this.gdPaths.language.isJava()) {
            GDExternalLayoutUsage.prepare(gameAsConfigurationJSONObject);
            GDToAllBinaryGenerationTool.markCaseCollisions(gameAsConfigurationJSONObject);
            GDDialogueAssets.prepare(gameAsConfigurationJSONObject,Paths.get(this.gdPaths.ROOT_PATH,"Resources","2d","res","raw"));
            GDSpineProject.prepare(gameAsConfigurationJSONObject,Paths.get(this.gdPaths.ROOT_PATH,"Resources","2d","res","raw"));
        }

        stringMaker.delete(0, stringMaker.length());
        final String xml = stringMaker.append("<game>").append(XML.toString(gameAsConfigurationJSONObject)).append("<variables><value>movement_angle</value><value>angle</value></variables></game>\n").toString();
        final String formattedXml = XmlUnicodeReplacer.sanitize(XmlUnicodeReplacer.preserveTextLiterals(XmlDocumentHelper.getInstance().format(xml)));
        final String fixQuotes = formattedXml.replace("\"", "&quot;").replace("'", "&apos;")
                .replace("contentx>", "content>").replace(">assets\\", ">").replace(">assets/", ">")
                .replace("\u00b0", "deg");

        final String fileName = this.gdPaths.GAME_XML_PATH;
        this.logUtil.putF(this.gdToolStrings.FILENAME + fileName, this, this.commonStrings.PROCESS);

        this.bufferedWriterUtil.overwrite(fileName, fixQuotes);
        //this.bufferedWriterUtil.overwrite(fileName, xml);
        
        this.allBinaryRotationGenerator.process();

        this.load(gdProject,gameAsConfigurationJSONObject);

        final int size2 = this.gdNameFileGeneratorArray.length;
        for(int index = 0; index < size2; index++) {
            this.gdNameFileGeneratorArray[index].process();
        }

        final FileListFetcher fileListFetcher = FileListFetcher.getInstance();
        final BasicArrayList twoDFileList = fileListFetcher.getFiles(this.gdPaths.TWOD_RESOURCES_PATH);
        stringMaker.delete(0, stringMaker.length());
        this.logUtil.putF(stringMaker.append(this.gdPaths.TWOD_RESOURCES_PATH).append(" Total 2d Resource Files: ").appendint(twoDFileList.size()).toString(), this, this.commonStrings.PROCESS);

        if (this.desktopOnly) {
            this.soundsGenerator.process();
        } else {
            final BasicArrayList threedDFileList = fileListFetcher.getFiles(this.gdPaths.THREED_RESOURCES_PATH);
            stringMaker.delete(0, stringMaker.length());
            this.logUtil.putF(stringMaker.append(this.gdPaths.THREED_RESOURCES_PATH).append("Total 3d Resource Files: ").appendint(threedDFileList.size()).toString(), this, this.commonStrings.PROCESS);

            this.androidRClassGenerator.process();
            this.threedAndroidRClassGenerator.process(threedDFileList);
            this.allBinaryAndroidResourcesGenerator.process();
            this.allBinaryThreedAndroidResourcesGenerator.process(threedDFileList);
            this.soundsGenerator.process();
            this.earlyResourceInitializationGenerator.process(this.soundsGenerator);
            this.threedEarlyResourceInitializationGenerator.process(this.soundsGenerator);
            this.threedSceneEarlyResourceInitializationGenerator.process(threedDFileList);
        }
        this.optionalLibrariesPomGenerator.process(gameAsConfigurationJSONObject);
        this.midletGenerator.process();
        this.allBinaryResourcesGenerator.process(twoDFileList);
        this.levelBuilderGenerator.process();
        this.runnableGenerator.process();
        if (!this.desktopOnly) {
            this.levelBuilderThreedGenerator.process();
            this.runnableThreedGenerator.process();
        }

        final int size = this.layoutList.size();
        for (int index = 0; index < size; index++)
        {
            ((Processor) this.layoutList.get(index)).process();
        }

        //"GDGameAndroidEarlyResourceInitialization"
        
        stringMaker.delete(0, stringMaker.length());
        this.logUtil.putF(stringMaker.append(CommonLabels.getInstance().ELAPSED).appendlong(this.timeDelayHelper.getElapsedTNT()).toString(), this, this.commonStrings.PROCESS);
    }

    public void xmlConversionHack(JSONObject gameAsConfigurationJSONObject) {
        
        final JSONObject properties = gameAsConfigurationJSONObject.getJSONObject(this.gdProjectStrings.PROPERTIES);
        // GWT cannot look up generated fields through Class.getFields().
        if (Boolean.getBoolean("gd.variablesByName")) {
            properties.put("variablesByName", true);
        }
        if(!properties.has(this.SCALE)) {
            final JSONObject scaleJSONObject = new JSONObject();
            scaleJSONObject.put(this.ANDROID, this.ONEX);
            scaleJSONObject.put(this.HTML, this.ONEX);
            scaleJSONObject.put(this.J2SE, this.ONEX);
            properties.put(this.SCALE, scaleJSONObject);
        }
        if(!properties.has(this.SCALE1)) {
            final JSONObject scaleJSONObject = new JSONObject();
            scaleJSONObject.put(this.ANDROID, this.ONEX);
            scaleJSONObject.put(this.HTML, this.ONEX);
            scaleJSONObject.put(this.J2SE, this.ONEX);
            properties.put(this.SCALE1, scaleJSONObject);
        }
        if(!properties.has(this.SCALE_TOUCH)) {
            final JSONObject scaleJSONObject = new JSONObject();
            scaleJSONObject.put(this.ANDROID, this.HALFX);
            scaleJSONObject.put(this.HTML, this.HALFX);
            scaleJSONObject.put(this.J2SE, this.HALFX);
            properties.put(this.SCALE_TOUCH, scaleJSONObject);
        }
        
        

        final JSONArray layoutJSONArray = gameAsConfigurationJSONObject.getJSONArray(this.gdProjectStrings.LAYOUTS);
        final int size4 = layoutJSONArray.length();
        this.logUtil.putF(this.LAYOUT_TOTAL + size4, this, this.commonStrings.PROCESS);
        for(int index2 = 0; index2 < size4; index2++) {

            final JSONObject layoutJSONObject = layoutJSONArray.getJSONObject(index2);
            this.preserveObjectContent(layoutJSONObject);
        }
        this.preserveObjectContent(gameAsConfigurationJSONObject);
    }

    // XML.toString treats "content" as inline text. Protect object properties
    // in both scopes until the XML element name is restored after conversion.
    private void preserveObjectContent(final JSONObject scope) {
        if (!scope.has(this.gdProjectStrings.OBJECTS)) { return; }
        final JSONArray objects = scope.getJSONArray(this.gdProjectStrings.OBJECTS);
        final int size = objects.length();
        this.logUtil.putF(this.OBJECTS + size, this, this.commonStrings.PROCESS);
        for (int index = 0; index < size; index++) {
            final JSONObject object = objects.getJSONObject(index);
            if ("BBText::BBText".equals(object.optString("type")) && object.has(this.gdProjectStrings.CONTENT)) {
                final JSONObject style = object.getJSONObject(this.gdProjectStrings.CONTENT);
                final String value = style.optString("color","#000000").trim();
                final int first = value.indexOf(';');
                final int second = value.indexOf(';', first + 1);
                final int color;
                if (first > 0 && second > first) {
                    final int red = Integer.parseInt(value.substring(0,first).trim());
                    final int green = Integer.parseInt(value.substring(first + 1,second).trim());
                    final int blue = Integer.parseInt(value.substring(second + 1).trim());
                    color = ((red & 255) << 16) | ((green & 255) << 8) | (blue & 255);
                } else {
                    color = Integer.parseInt(value.startsWith("#") ? value.substring(1) : value,16);
                }
                final JSONObject rgb = new JSONObject();
                rgb.put("r",(color >> 16) & 255);
                rgb.put("g",(color >> 8) & 255);
                rgb.put("b",color & 255);
                object.put("type","TextObject::Text");
                object.put("bbText",true);
                object.put("bbColor",color);
                object.put("bbOpacity",style.optInt("opacity",255));
                object.put("characterSize",style.optInt("fontSize",24));
                object.put("color",rgb);
                object.put("font","");
                object.put("bold",false);
                object.put("italic",false);
                object.put("underlined",false);
                object.put("smoothed",true);
                object.put("string",style.optString("text",""));
            }
            if (object.has(this.gdProjectStrings.CONTENT)) {
                this.logUtil.putF(this.CONTENT_REMOVE + index, this, this.commonStrings.PROCESS);
                final Object content = object.remove(this.gdProjectStrings.CONTENT);
                object.put(this.gdProjectStrings.CONTENT + this.X, content);
            }
        }
    }
    
    private void loadExtensionSounds(final JSONArray events, final HashSet<String> resources) throws Exception {
        if (events == null) { return; }
        for (int i = 0; i < events.length(); i++) {
            final JSONObject event = events.getJSONObject(i);
            this.loadExtensionSounds(event.optJSONArray("events"), resources);
            final JSONArray actions = event.optJSONArray("actions");
            if (actions == null) { continue; }
            for (int j = 0; j < actions.length(); j++) {
                final JSONObject action = actions.getJSONObject(j);
                final JSONArray parameters = action.optJSONArray("parameters");
                if (parameters != null && parameters.length() > 1 && resources.contains(parameters.optString(1))
                        && "PlaySound".equals(action.getJSONObject("type").optString("value"))) {
                    this.loadExpressions(new GDInstruction(action).parametersExpressionList);
                }
            }
        }
    }

    private void loadExternalActions(final JSONArray events) throws Exception {
        if (events == null) { return; }
        for (int i = 0; i < events.length(); i++) {
            final JSONObject event = events.getJSONObject(i);
            this.loadExternalActions(event.optJSONArray("events"));
            final JSONArray actions = event.optJSONArray("actions");
            if (actions == null) { continue; }
            final BasicArrayList instructions = new BasicArrayListD();
            for (int j = 0; j < actions.length(); j++) {
                final JSONObject action = actions.getJSONObject(j);
                if (action.has("type") && action.has("parameters")) {
                    instructions.add(new GDInstruction(action));
                }
            }
            this.loadActions(instructions);
        }
    }

    private void load(final GDProject gdProject, final JSONObject project) throws Exception
    {
        final int size2 = this.gdNameFileGeneratorArray.length;
        for(int index = 0; index < size2; index++) {
            this.gdNameFileGeneratorArray[index].process(gdProject);
        }
        
        if (!this.desktopOnly) {
            this.allBinaryAndroidResourcesGenerator.process(gdProject);
            this.allBinaryThreedAndroidResourcesGenerator.process(gdProject);
        }
        
        //final BasicArrayList objectList = gdProject.objectList;
        //int size = objectList.size();
        //GDObject object;
        //for(int index = 0; index < size; index++) {
        //object = (GDObject) objectList.get(index);
        //object.
        //}
        final BasicArrayList layoutList = gdProject.layoutList;
        int size = layoutList.size();
        GDLayout layout;
        for (int index = 0; index < size; index++)
        {
            layout = (GDLayout) layoutList.get(index);
            this.loadLayout(layout, index, size);
        }

        //final GDResourceFactory resourceFactory = GDResourceFactory.getInstance();
        final JSONArray externalEvents = project.optJSONArray("externalEvents");
        if (externalEvents != null) {
            for (int sheet = 0; sheet < externalEvents.length(); sheet++) {
                this.loadExternalActions(externalEvents.getJSONObject(sheet).optJSONArray("events"));
            }
        }
        final GDResourcesManager resourcesManager = gdProject.resourcesManager;
        // Register audio referenced only by event functions in the Android resource table.
        final JSONArray extensions = project.optJSONArray("eventsFunctionsExtensions");
        if (extensions != null && project.has("resources")) {
            final HashSet<String> sounds = new HashSet<>();
            final JSONArray entries = project.getJSONObject("resources").optJSONArray("resources");
            if (entries != null) {
                for (int i = 0; i < entries.length(); i++) {
                    final JSONObject entry = entries.getJSONObject(i);
                    if ("audio".equals(entry.optString("kind"))) { sounds.add(entry.optString("name")); }
                }
            }
            for (int i = 0; i < extensions.length(); i++) {
                final JSONArray functions = extensions.getJSONObject(i).optJSONArray("eventsFunctions");
                if (functions == null) { continue; }
                for (int j = 0; j < functions.length(); j++) {
                    this.loadExtensionSounds(functions.getJSONObject(j).optJSONArray("events"), sounds);
                }
            }
        }
        final BasicArrayList resourceList = resourcesManager.resourceList;
        size = resourceList.size();
        GDResource resource;
        String fileAsString;
        String resourceString;
        int startIndex;
        int endIndex;
        for (int index = 0; index < size; index++)
        {
            resource = (GDResource) resourceList.get(index);
            // Only bitmap assets and tile data participate in the image-size table.
            if ("font".equals(resource.kind) || "audio".equals(resource.kind) || "video".equals(resource.kind)
                    || "atlas".equals(resource.kind) || "spine".equals(resource.kind) || "model3D".equals(resource.kind)) {
                continue;
            }
            fileAsString = resource.fileAsString;

            startIndex = fileAsString.lastIndexOf('/');
            if(startIndex < 0) {
                startIndex = 0;
            } else {
                startIndex++;
            }
            endIndex = fileAsString.lastIndexOf('.');
            resourceString = fileAsString.substring(startIndex);
            fileAsString = fileAsString.substring(startIndex, endIndex);
            fileAsString = fileAsString.toLowerCase();

            if (!this.duplicateCheckList.contains(fileAsString))
            {
                this.duplicateCheckList.add(fileAsString);

                if (!this.desktopOnly) {
                    this.androidRClassGenerator.processResource(fileAsString);
                    this.threedAndroidRClassGenerator.processResource(fileAsString);
                }
                this.allBinaryResourcesGenerator.processResource(fileAsString, resourceString);
                if (!this.desktopOnly) {
                    this.allBinaryAndroidResourcesGenerator.processResource(fileAsString, resourceString);
                    this.allBinaryThreedAndroidResourcesGenerator.processResource(fileAsString, resourceString);
                }
            }

            //if(resource.kind == resourceFactory.AUDIO) {
            //}                
        }

    }

    public void loadLayout(final GDLayout layout, final int index, final int size) throws Exception
    {
        this.midletGenerator.loadLayout(layout, index, size);
        this.levelBuilderGenerator.loadLayout(layout, index, size);
        this.runnableGenerator.loadLayout(layout, index, size);

        final GDToAllBinaryCanvasGenerator canvasGenerator = new GDToAllBinaryCanvasGenerator(
                this.gdData.GD_BASE_CANVAS,
                "GDGameBaseJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\canvas\\");
        canvasGenerator.loadLayout(layout, index, size);
        this.layoutList.add(canvasGenerator);
        if (!this.desktopOnly) {
            this.levelBuilderThreedGenerator.loadLayout(layout, index, size);
            this.runnableThreedGenerator.loadLayout(layout, index, size);
            final GDToAllBinaryCanvasGenerator threedCanvasGenerator = new GDToAllBinaryCanvasGenerator(
                    this.gdData.GD_THREED_CANVAS,
                    "GDGameThreedBaseJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\canvas\\");
            threedCanvasGenerator.loadLayout(layout, index, size);
            this.layoutList.add(threedCanvasGenerator);
        }

        this.loadEvents(layout.eventList);
    }

    private void loadEvents(final BasicArrayList eventList)
    {

        this.logUtil.putF(StringUtil.getInstance().EMPTY_STRING, this, "loadEvents");

        final GDEventTypeFactory eventTypeFactory = GDEventTypeFactory.getInstance();
        final int size = eventList.size();
        GDEvent event;
        GDGroupEvent groupEvent;
        GDStandardEvent standardEvent;
        for (int index = 0; index < size; index++)
        {
            event = (GDEvent) eventList.get(index);
            if (event.type == eventTypeFactory.GROUP)
            {
                groupEvent = (GDGroupEvent) event;
                this.loadEvents(groupEvent.eventList);
            } else if (event instanceof GDStandardEvent)
            {
                standardEvent = (GDStandardEvent) event;
                this.loadStandardEvent(standardEvent);
            }
        }
    }

    private void loadStandardEvent(final GDStandardEvent standardEvent)
    {
        this.logUtil.putF(StringUtil.getInstance().EMPTY_STRING, this, this.LOAD_STANDARD_EVENT);
        this.loadEvents(standardEvent.eventList);
        this.loadActions(standardEvent.actionList);
    }
    
    private void loadActions(final BasicArrayList actionList)
    {
        final int size = actionList.size();
        
        this.logUtil.putF(this.ACTION_LIST_SIZE + size, this, this.LOAD_ACTIONS);
        
        GDInstruction instruction;
        for (int index = 0; index < size; index++)
        {
            instruction = (GDInstruction) actionList.get(index);

            this.logUtil.putF(this.INSTRUCTION_TYPE_VALUE + instruction.typeValue, this, this.LOAD_ACTIONS);

            if (instruction.typeValue.indexOf(this.PRELOAD_SOUND) >= 0
                    || "PreloadMusic".equals(instruction.typeValue) || "UnloadSound".equals(instruction.typeValue))
            {
                this.loadExpressions(instruction.parametersExpressionList);
                
            } else if (instruction.typeValue.indexOf(this.PLAY_SOUND) >= 0)
            {
                this.loadExpressions(instruction.parametersExpressionList);
            } else if (instruction.typeValue.indexOf(this.PLAY_MUSIC) >= 0)
            {
                this.loadExpressions(instruction.parametersExpressionList);
            }
        }
    }

    private void loadExpressions(final BasicArrayList parametersExpressionList)
    {
        final int size = parametersExpressionList.size();
        
        this.logUtil.putF(this.PARAMETERS_EXPRESSION_LIST + size, this, this.LOAD_EXPRESSION);
        
        GDExpression expression;
        String param;
        String resourceString;
        //for(int index = 0; index < size; index++) {
        if (size >= 2)
        {
            expression = (GDExpression) parametersExpressionList.get(1);

            this.logUtil.putF(this.PARAMETERS_EXPRESSION + expression, this, this.LOAD_EXPRESSION);
            
            param = expression.plainString;
            
            final int startIndex = Math.max(param.lastIndexOf('/'), param.lastIndexOf('\\')) + 1;
            final int endIndex = param.lastIndexOf('.');
            if (endIndex <= startIndex) {
                return;
            }
            resourceString = param.substring(startIndex);
            param = param.substring(startIndex, endIndex);
            param = param.toLowerCase();

            if (!this.duplicateCheckList.contains(param))
            {
                this.duplicateCheckList.add(param);

                if (!this.desktopOnly) {
                    this.androidRClassGenerator.processExpressionParam(param);
                    this.threedAndroidRClassGenerator.processExpressionParam(param);
                }
                this.soundsGenerator.processExpressionParam(param, resourceString);
            }

        }
    }

    private void load(final BasicArrayList layerList)
    {

        //final ResourceUtil resourceUtil = ResourceUtil.getInstance();
        //final AndroidResources androidResources = AndroidResources.getInstance();
        /*
        GDLayer layer;
        final int size = layerList.size();
        for(int index = 0; index < size; index++) {
            layer = (GDLayer) layerList.get(index);
            layer.
        }
         */
    }

    //resourceUtil.addResource(TestSound.getInstance().getResource(), Integer
    //.valueOf(androidResources.raw.test));
    //public static final int game = 0x7f040017;
    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) throws Exception
    {
        DomDocumentHelper.init();
        GDPaths.init(args);
        new GDToAllBinaryGenerationTool().process();
    }

}
