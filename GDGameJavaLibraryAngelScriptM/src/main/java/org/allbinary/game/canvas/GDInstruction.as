// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// One generated instruction. Parameter indices follow the original JSON, including code-only slots. 
class GDInstruction : GDInstructionOperands
{
    string type_GDInstruction;
    string[]@ parameters_GDInstruction;
    bool inverted_GDInstruction;
    BasicArrayList@[]@ channels_GDInstruction;
    int seenSubmissions_GDInstruction;
    ArrayList@ creationBindings_GDInstruction;
    GDInstructionState_Orbit@ orbitDefaults_GDInstruction;
    HashMap@ namedObjects_GDInstruction;
    HashMap@ dungeonImages_GDInstruction;
    HashMap@ sliceImages_GDInstruction;
    GDWorldImage@[]@[]@ recolorImages_GDInstruction;
    string[]@[]@ recolorNames_GDInstruction;
    int targetCollision_GDInstruction;
    double maskAnchorX_GDInstruction;
    double maskAnchorY_GDInstruction;
    GDGameLayer@[]@ collisionContext_GDInstruction;
    GDGameLayer@[]@ createSource_GDInstruction;
    int collisionActionOffset_GDInstruction;
    int[]@ choiceBounds_GDInstruction;
    string choiceName_GDInstruction;
    GDExtensionObjectList@[]@ selectionBoxes_GDInstruction;
    int boxColor_GDInstruction;
    bool drawingStyle_GDInstruction;
    bool roomView_GDInstruction;
    double initialMotionSetting_GDInstruction;
    GDExtensionObjectList@[]@ floodTiles_GDInstruction;
    GDChatBubble@ bubble_GDInstruction;
    GDExtensionObjectList@[]@ bubbleText_GDInstruction;
    string[]@ bubbleInitial_GDInstruction;
    int resultNode_GDInstruction;
    GDSceneSave_Definition@ saveBindings_GDInstruction;
    int sceneConditionArguments_GDInstruction;
    double noticeDistance_GDInstruction;
    double noticeSeconds_GDInstruction;
    string directoryResult_GDInstruction;
    string[]@[]@ testerControls_GDInstruction;
    int testerWidth_GDInstruction;
    int testerHeight_GDInstruction;
    int testerSceneWidth_GDInstruction;
    int testerSceneHeight_GDInstruction;
    int absorptionSource_GDInstruction;
    int absorptionTarget_GDInstruction;
    ArrayList@ numberFilters_GDInstruction;
    ArrayList@ stringFilters_GDInstruction;
    ArrayList@ captionFilters_GDInstruction;
    HashMap@ behaviorExpressions_GDInstruction;
    bool behaviorAction_GDInstruction;
    string[]@ behaviorDefaults_GDInstruction;
    bool accumulatedForce_GDInstruction;
    string[]@[]@ healthDefaults_GDInstruction;
    double swipeSeconds_GDInstruction;
    double swipeDistance_GDInstruction;
    bool pointerFilter_GDInstruction;
    string buttonFilter_GDInstruction;
    bool buttonInverted_GDInstruction;
    double originX_GDInstruction;
    double originY_GDInstruction;
    int objectSlot_GDInstruction;
    bool createdOrbitTarget_GDInstruction;
    int fieldCellWidth_GDInstruction;
    int fieldCellHeight_GDInstruction;
    bool newestStackMember_GDInstruction;
    bool platformCollisionSelection_GDInstruction;
    int collisionSlot_GDInstruction;
    bool iteratedCollisionTarget_GDInstruction;
    bool pairSelection_GDInstruction;
    bool movingPair_GDInstruction;
    int64 pairFrame_GDInstruction;
    int previousPairX_GDInstruction;
    int previousPairY_GDInstruction;
    bool unlinkOnDelete_GDInstruction;
    int cameraPointer_GDInstruction;
    int previousPointerX_GDInstruction;
    int previousPointerY_GDInstruction;
    bool distanceTargets_GDInstruction;
    GDExtensionObjectList@[]@ spawnTarget_GDInstruction;
    GDInstruction_RayMask@[]@ rayMasks_GDInstruction;

    // Java field initializers run after the super constructor
    void jfields_GDInstruction()
    {
    
    
    
    
    
    @this.creationBindings_GDInstruction = ArrayList().jinit_ArrayList();
    @this.orbitDefaults_GDInstruction = GDInstruction::NO_ORBIT;
    @this.namedObjects_GDInstruction = HashMap().jinit_HashMap();
    @this.dungeonImages_GDInstruction = HashMap().jinit_HashMap();
    @this.sliceImages_GDInstruction = HashMap().jinit_HashMap();
    @this.recolorImages_GDInstruction = GDInstruction::NO_RECOLOR_IMAGES;
    @this.recolorNames_GDInstruction = GDInstruction::NO_RECOLOR_NAMES;
    this.targetCollision_GDInstruction = -1;
    
    
    @this.collisionContext_GDInstruction = GDInstruction::NO_PICK;
    @this.createSource_GDInstruction = GDInstruction::NO_PICK;
    this.collisionActionOffset_GDInstruction = -1;
    @this.choiceBounds_GDInstruction = array<int>(0);
    this.choiceName_GDInstruction = "";
    @this.selectionBoxes_GDInstruction = array<GDExtensionObjectList@>(0);
    
    
    
    
    @this.floodTiles_GDInstruction = array<GDExtensionObjectList@>(0);
    @this.bubble_GDInstruction = GDChatBubble::NONE;
    @this.bubbleText_GDInstruction = array<GDExtensionObjectList@>(0);
    @this.bubbleInitial_GDInstruction = array<string>(0);
    this.resultNode_GDInstruction = -1;
    @this.saveBindings_GDInstruction = GDInstruction::NO_SAVE_BINDINGS;
    this.sceneConditionArguments_GDInstruction = -1;
    
    
    this.directoryResult_GDInstruction = "";
    @this.testerControls_GDInstruction = GDInstruction::NO_TESTER_CONTROLS;
    
    
    
    
    this.absorptionSource_GDInstruction = -1;
    this.absorptionTarget_GDInstruction = -1;
    @this.numberFilters_GDInstruction = ArrayList().jinit_ArrayList();
    @this.stringFilters_GDInstruction = ArrayList().jinit_ArrayList();
    @this.captionFilters_GDInstruction = ArrayList().jinit_ArrayList();
    @this.behaviorExpressions_GDInstruction = HashMap().jinit_HashMap();
    
    @this.behaviorDefaults_GDInstruction = GDInstruction::NO_DEFAULTS;
    
    @this.healthDefaults_GDInstruction = GDInstruction::NO_HEALTH_DEFAULTS;
    
    
    
    this.buttonFilter_GDInstruction = "";
    
    
    
    this.objectSlot_GDInstruction = -1;
    
    
    
    
    
    this.collisionSlot_GDInstruction = -1;
    
    
    
    this.pairFrame_GDInstruction = int64(-1);
    
    
    
    this.cameraPointer_GDInstruction = -1;
    
    
    
    @this.spawnTarget_GDInstruction = array<GDExtensionObjectList@>(1);
    @this.rayMasks_GDInstruction = GDInstruction::NO_MASKS;
    }
    

    GDInstruction@ jinit_GDInstruction(GDSceneGlobals@ scene, GDGlobals@ game, BasicArrayList@[]@ channels, string type, bool inverted, string[]@ parameters)
    {
        this.jinit_GDInstructionOperands(scene, game);
        this.jfields_GDInstruction();
        this.type_GDInstruction = type;
        if (("DialogueTree::KeyPressed" == type) || ("DialogueTree::KeyReleased" == type) || ("KeyFromTextPressed" == type) || ("KeyFromTextReleased" == type) || ("AnyKeyPressed" == type) || ("AnyKeyReleased" == type)) {
            GDGameInputProcessor::registerLetterInput(scene);
        }
        this.inverted_GDInstruction = inverted;
        @this.channels_GDInstruction = channels;
        @this.parameters_GDInstruction = parameters;
        return this;
    }
    

    bool isSubmitted(GDGameLayer@ layer)
    {
        int submissions = GDTextInputFocus::getInstance().submissions(layer);
        bool submitted = submissions > this.seenSubmissions_GDInstruction;
        this.seenSubmissions_GDInstruction = submissions;
        return submitted;
    }
    

    GDInstruction@ withDungeonObject(string name, string image, GDExtensionObjectList@ binding)
    {
        this.dungeonImages_GDInstruction.put(jbox(name), jbox(image));
        return this.withNamedObject(name, binding);
    }
    

    GDInstruction@ withRecolorFrames(string[]@[]@ names)
    {
        @this.recolorNames_GDInstruction = names;
        return this;
    }
    

    void recolor(GDGameLayer@ layer)
    {
        if (int(this.recolorImages_GDInstruction.length()) == 0) {
            if (int(this.recolorNames_GDInstruction.length()) == 0) {
                jthrow(IllegalStateException().jinit_IllegalStateException("Missing Recolorizer frames " + layer.gdObject.name));
            }
            GDWorldImage@[]@[]@ images = array<GDWorldImage@[]@>(int(this.recolorNames_GDInstruction.length()));
            for (int i = 0; i < int(this.recolorNames_GDInstruction.length()); i++) {
                string[]@ names = this.recolorNames_GDInstruction[i];
                if (int(names.length()) == 0) {
                    jthrow(IllegalStateException().jinit_IllegalStateException("Empty Recolorizer animation " + jstr(i)));
                }
                @images[i] = array<GDWorldImage@>(int(names.length()));
                for (int j = 0; j < int(names.length()); j++) {
                    auto jo1 = images[i]; @jo1[j] = this.state.worldImage(names[j])[0];
                }
            }
            @this.recolorImages_GDInstruction = images;
        }
        int from = GDInstruction::tintColor(this.s(2));
        int to = (String::contains(this.p(3), "RandomColor::") ? this.util.Random(int(0xffffff)) : GDInstruction::tintColor(this.s(3)));
        auto jo2 = layer.recolorizer; auto jo3 = this.recolorImages_GDInstruction; auto jo4 = this.n(4); auto jo5 = this.n(5); @layer.recolorizer = GDRecolorizer().jinit_GDRecolorizer(jo2, jo3, GDRecolorizer_Rule().jinit_GDRecolorizer_Rule(from, to, jo4, jo5, this.n(6)));
    }
    

    GDInstruction@ withSliceSource(string name, string resource)
    {
        this.sliceImages_GDInstruction.put(jbox(name), jbox(resource));
        return this;
    }
    

    bool sliceObjects(GDGameLayer@[]@ picked)
    {
        GDExtensionObjectList@ factory = cast<GDExtensionObjectList>(this.namedObjects_GDInstruction.get(jbox(this.p(2))));
        if (factory is null) {
            return false;
        }
        auto jo6 = this.p(1); this.collect(jo6, this.selection);
        if (this.selection.isEmpty()) {
            return false;
        }
        GDGameLayer@ source = this.sourceLayer(this.selection);
        if (source is null || !source.isVisible()) {
            return false;
        }
        string path = jstringOf(this.sliceImages_GDInstruction.get(jbox(source.gdObject.name)));
        if (path.isEmpty() || path.isEmpty()) {
            return false;
        }
        Image@ image = GDWorldImage::load(path);
        int width = source.gdObject.width;
        int height = source.gdObject.height;
        int columns = Math::max(1, int(jdoubleToInt(this.n(3))));
        int rows = Math::max(1, int(jdoubleToInt(this.n((this.p(6).isEmpty() ? 4 : 6)))));
        int dx = Math::max(1, Math::round((float(columns) == 0 ? jdiv(float(columns), float(width)) : float(width) / float(columns))));
        int dy = Math::max(1, Math::round((float(rows) == 0 ? jdiv(float(rows), float(height)) : float(height) / float(rows))));
        int[]@ pixels = array<int>(image.getWidth() * image.getHeight());
        auto jo7 = image.getWidth(); auto jo8 = image.getWidth(); image.getRGB(pixels, 0, jo7, 0, 0, jo8, image.getHeight());
        GDWorldImage@[]@ surface = array<GDWorldImage@> = {GDWorldImage().jinit_GDWorldImage(Image::createRGBImage(array<int> = {int(0xffffffff)}, 1, 1, true))};
        bool created = false;
        for (int y = 0; y < height; y += dy) {
            int h = Math::min(height - y, dy);
            int scan = (height == -1 ? jdiv(height, (y + h / 2) * image.getHeight()) : (y + h / 2) * image.getHeight() / height) * image.getWidth();
            for (int x = 0; x < width; x += dx) {
                int w = Math::min(width - x, dx);
                int pixel = pixels[scan + (width == -1 ? jdiv(width, (x + w / 2) * image.getWidth()) : (x + w / 2) * image.getWidth() / width)];
                if ((pixel >> 24) == 0) {
                    continue;
                }
                GDGameLayer@ part = factory.create(this.state, source.gdObject.X() + x, source.gdObject.Y() + y, source.gdObject.gdLayerName);
                part.gdObject.updateSize(w, h);
                part.updateSize();
                @part.worldImage = surface;
                @part.gdObject.basicColor = this.util.createTint(pixel);
                part.setBasicColor(part.gdObject.basicColor);
                part.linkedGDGameLayerList.add(source);
                source.linkedGDGameLayerList.add(part);
                this.pick(picked, part);
                created = true;
            }
        }
        return created;
    }
    

    GDInstruction@ withNamedObject(string name, GDExtensionObjectList@ binding)
    {
        this.namedObjects_GDInstruction.put(jbox(name), binding);
        return this;
    }
    

    GDInstruction@ withMaskAnchor(double x, double y)
    {
        this.maskAnchorX_GDInstruction = x;
        this.maskAnchorY_GDInstruction = y;
        return this;
    }
    

    GDInstruction@ withCreateSource(GDGameLayer@[]@ context)
    {
        @this.createSource_GDInstruction = context;
        return this;
    }
    

    GDInstruction@ withCollisionActionContext(GDGameLayer@[]@ context, int secondOffset)
    {
        @this.collisionContext_GDInstruction = context;
        this.collisionActionOffset_GDInstruction = secondOffset;
        return this;
    }
    

    GDInstruction@ withCollisionTargets(int node, GDGameLayer@[]@ context)
    {
        this.targetCollision_GDInstruction = node;
        @this.collisionContext_GDInstruction = context;
        return this;
    }
    

    GDInstruction@ withChoices(string name, int[]@ bounds)
    {
        this.choiceName_GDInstruction = name;
        @this.choiceBounds_GDInstruction = bounds;
        return this;
    }
    

    GDInstruction@ withDrawingStyle()
    {
        this.drawingStyle_GDInstruction = true;
        return this;
    }
    

    GDInstruction@ withSelectionBox(GDExtensionObjectList@ binding, int color)
    {
        @this.selectionBoxes_GDInstruction = array<GDExtensionObjectList@> = {binding};
        this.boxColor_GDInstruction = color;
        return this;
    }
    

    bool gridCell()
    {
        bool snap = (this.type_GDInstruction == "TileMapTools::SnapOnTile");
        bool remove = (this.type_GDInstruction == "TileMapTools::RemoveTileAtObject");
        int cursorIndex = (snap || remove ? 1 : 3);
        auto jo9 = this.p(cursorIndex); this.collect(jo9, this.selection);
        ArrayList@ maps = ArrayList().jinit_ArrayList();
        this.collect(this.p(cursorIndex + 1), maps);
        if (maps.isEmpty() || this.selection.isEmpty()) {
            return false;
        }
        GDGameLayer@ map = cast<GDGameLayer>(maps.get(0));
        GDGameLayer@ cursor = this.sourceLayer(this.selection);
        int cell = map.grid.at(map, cursor);
        if (snap) {
            map.grid.snap(map, cursor, cell);
        } else if (remove) {
            map.grid.set(map, cell, -1);
        } else if ((this.type_GDInstruction == "TileMapTools::TileIdAtObject")) {
            return this.inverted_GDInstruction != (cell >= 0 && this.matches(map.grid.id(cell), 1));
        } else {
            auto jo10 = map.grid; jo10.set(map, cell, int(jdoubleToInt(this.adjusted(map.grid.id(cell), 1))));
        }
        return true;
    }
    

    GDInstruction@ withMotionSetting(double initial)
    {
        this.initialMotionSetting_GDInstruction = initial;
        return this;
    }
    

    GDInstruction@ withRoomView()
    {
        this.roomView_GDInstruction = true;
        return this;
    }
    

    GDInstruction@ withFloodTiles(GDExtensionObjectList@ tiles)
    {
        @this.floodTiles_GDInstruction = array<GDExtensionObjectList@> = {tiles};
        return this;
    }
    

    GDInstruction@ withBubbleText(GDExtensionObjectList@ binding, string initial)
    {
        int count = int(this.bubbleText_GDInstruction.length());
        GDExtensionObjectList@[]@ labels = array<GDExtensionObjectList@>(count + 1);
        string[]@ initialValues = array<string>(count + 1);
        System::arraycopy(@this.bubbleText_GDInstruction, 0, @labels, 0, count);
        System::arraycopy(@this.bubbleInitial_GDInstruction, 0, @initialValues, 0, count);
        @labels[count] = binding;
        initialValues[count] = initial;
        @this.bubbleText_GDInstruction = labels;
        @this.bubbleInitial_GDInstruction = initialValues;
        return this;
    }
    

    GDInstruction@ withBubbleColor(string background, string tag)
    {
        @this.bubble_GDInstruction = GDChatBubble().jinit_GDChatBubble(background, tag);
        return this;
    }
    

    string bubbleString(int index)
    {
        if (index >= int(this.bubbleText_GDInstruction.length())) {
            return "";
        }
        GDExtensionObjectList@ label = this.bubbleText_GDInstruction[index];
        if (label.instances.size() == 0) {
            auto jo11 = this.state; GDGameLayer@ layer = label.create(jo11, 0, 0, this.s(5));
            layer.setText(this.bubbleInitial_GDInstruction[index]);
        }
        GDGameLayer@ layer = cast<GDGameLayer>(label.instances.get(0));
        if (index == 0) {
            @layer.chatBubble = this.bubble_GDInstruction;
        } else {
            this.bubble_GDInstruction.nameLayer(layer);
            layer.gdObject.setX(-layer.gdObject.width - 32);
            layer.updatePosition();
        }
        return layer.Text();
    }
    

    GDInstruction@ withSatellite(GDExtensionObjectList@ binding)
    {
        this.creationBindings_GDInstruction.add(binding);
        return this;
    }
    

    GDInstruction@ withOrbit(double quantity, double speed, double radiusX, double radiusY, double spin, double offset, double depth, bool fillGap)
    {
        GDInstructionState_Orbit@ defaults = GDInstructionState_Orbit().jinit_GDInstructionState_Orbit();
        defaults.quantity = quantity;
        defaults.speed = speed;
        defaults.radiusX = radiusX;
        defaults.radiusY = radiusY;
        defaults.spin = spin;
        defaults.angle = offset;
        defaults.depth = int(jdoubleToInt(depth));
        defaults.fillGap = fillGap;
        @this.orbitDefaults_GDInstruction = defaults;
        return this;
    }
    

    void orbit(GDGameLayer@ layer)
    {
        if (!this.state.orbits.containsKey(layer)) {
            this.state.orbits.put(layer, HashMap().jinit_HashMap());
        }
        HashMap@ behaviors = cast<HashMap>(this.state.orbits.get(layer));
        string name = this.p(1);
        if (!behaviors.containsKey(jbox(name))) {
            GDInstructionState_Orbit@ defaults = this.orbitDefaults_GDInstruction;
            GDInstructionState_Orbit@ initial = GDInstructionState_Orbit().jinit_GDInstructionState_Orbit();
            initial.quantity = defaults.quantity;
            initial.speed = defaults.speed;
            initial.radiusX = defaults.radiusX;
            initial.radiusY = defaults.radiusY;
            initial.spin = defaults.spin;
            initial.angle = defaults.angle;
            initial.depth = defaults.depth;
            initial.fillGap = defaults.fillGap;
            behaviors.put(jbox(name), initial);
        }
        GDInstructionState_Orbit@ orbit = cast<GDInstructionState_Orbit>(behaviors.get(jbox(name)));
        switch (String::substring(this.type_GDInstruction, String::lastIndexOf(this.type_GDInstruction, "::") + 2)) {
        case "SetRadiusX":
                orbit.radiusX = this.adjusted(orbit.radiusX, 2);
                break;
        case "SetRadiusY":
                orbit.radiusY = this.adjusted(orbit.radiusY, 2);
                break;
        case "SetQuantity":
                orbit.quantity = this.adjusted(orbit.quantity, 2);
                break;
        case "SetOrbitAngularSpeed":
                orbit.speed = this.adjusted(orbit.speed, 2);
                break;
        case "SetSpiningSpeed":
                orbit.spin = this.adjusted(orbit.spin, 2);
                break;
        case "AnimateOrbitingObjects":
                if (!this.creationBindings_GDInstruction.isEmpty()) {
                    orbit.animate(this.state, layer, cast<GDExtensionObjectList>(this.creationBindings_GDInstruction.get(0)), this.util.TimeDelta());
                }
                break;
        default:
                jthrow(IllegalArgumentException().jinit_IllegalArgumentException(this.type_GDInstruction));
        }
    }
    

    GDInstruction@ withJoystick(GDExtensionObjectList@ binding)
    {
        this.creationBindings_GDInstruction.add(binding);
        return this;
    }
    

    GDInstruction@ withPoint(int x, int y)
    {
        this.pointOffsetX = x;
        this.pointOffsetY = y;
        return this;
    }
    

    GDInstruction@ withInstanceFilters(int outputNode, int[]@ inputs)
    {
        if (outputNode >= 0) {
            this.resultNode_GDInstruction = outputNode;
        }
        if (int(this.instanceFilters.length()) == 0) {
            @this.instanceFilters = inputs;
        } else if (int(inputs.length()) > 0) {
            int[]@ combined = array<int>(int(this.instanceFilters.length()) + int(inputs.length()));
            System::arraycopy(@this.instanceFilters, 0, @combined, 0, int(this.instanceFilters.length()));
            System::arraycopy(@inputs, 0, @combined, int(this.instanceFilters.length()), int(inputs.length()));
            @this.instanceFilters = combined;
        }
        return this;
    }
    

    GDInstruction@ withPositionFilter(string target, bool horizontal, string op, string threshold, bool inverted)
    {
        this.addPositionFilter(target, horizontal, op, threshold, inverted);
        return this;
    }
    

    int parameterCount()
    {
        return int(this.parameters_GDInstruction.length());
    }
    

    string p(int index)
    {
        string value = (index < int(this.parameters_GDInstruction.length()) ? this.parameters_GDInstruction[index] : "");
        if (value.isEmpty() && index < int(this.behaviorDefaults_GDInstruction.length())) {
            return this.behaviorDefaults_GDInstruction[index];
        }
        return value;
    }
    

    double n(int index)
    {
        return this.number(this.p(index));
    }
    

    string s(int index)
    {
        string expression = this.p(index);
        if ((String::startsWith(expression, "ObjectVarToJSON(") || String::startsWith(expression, "this.gdUtil.ObjectVarToJSON(")) && String::endsWith(expression, ")")) {
            int comma = String::indexOf(expression, uint16(','));
            if (comma > 0) {
                string source = this.structurePath(String::substring(expression, String::indexOf(expression, uint16('(')) + 1, comma));
                string path = this.structurePath(String::substring(expression, comma + 1, int(expression.length()) - 1));
                ArrayList@ layers = ArrayList().jinit_ArrayList();
                this.collect(source, layers);
                if (layers.isEmpty()) {
                    return "";
                }
                GDObject@ anyType = this.sourceLayer(layers).gdObject;
                if (!this.variables.has(anyType, path)) {
                    return "";
                }
                JSONArray@ wrapper = JSONArray().jinit_JSONArray();
                wrapper.put(this.storageJson(this.variables.get(anyType, path)));
                string encoded = wrapper.toString();
                return String::substring(encoded, 1, int(encoded.length()) - 1);
            }
        }
        if ((String::startsWith(expression, "GlobalVarToJSON(") || String::startsWith(expression, "this.gdUtil.GlobalVarToJSON(")) && String::endsWith(expression, ")")) {
            auto jo12 = String::indexOf(expression, uint16('(')) + 1; string path = this.structurePath(String::substring(expression, jo12, int(expression.length()) - 1));
            return (this.variables.has(this.game, path) ? GDInstructionOperands::stringValue(this.storageJson(this.variables.get(this.game, path))) : "");
        }
        return this.text(expression);
    }
    

    bool executeAwaited(GDNode@[]@ continuation)
    {
        auto jo13 = this.state; auto jo14 = this.s(0); auto jo15 = this.s(1); auto jo16 = this.s(2); auto jo17 = this.s(3); auto jo18 = this.p(4); jo13.request(jo14, jo15, jo16, jo17, jo18, this.p(5), continuation);
        return true;
    }
    

    bool execute()
    {
        return this.execute(-1, GDInstruction::NO_PICK);
    }
    

    bool executeIndex(int index)
    {
        return this.execute(index, GDInstruction::NO_PICK);
    }
    

    bool executePicked(GDGameLayer@[]@ picked)
    {
        return this.execute(-1, picked);
    }
    

    bool executeLinkSource(GDGameLayer@[]@ picked, int slot)
    {
        if (slot < 0 || slot >= int(picked.length()) || picked[slot] is null || picked[slot].isDestroyed()) {
            return false;
        }
        return this.execute(-1, array<GDGameLayer@> = {picked[slot]});
    }
    

    bool linkCreated(GDGameLayer@ created, GDGameLayer@ source)
    {
        if (created is null || source is null || created.isDestroyed() || source.isDestroyed()) {
            return false;
        }
        GDInstruction::link(created, source);
        return true;
    }
    

    bool scaleCreatedText(GDGameLayer@[]@ created)
    {
        @this.context = GDInstruction::NO_PICK;
        this.selection.clear();
        { auto@ jeach0 = created; for (uint jindex0 = 0; jindex0 < jeach0.length(); jindex0++) {
            GDGameLayer@ layer = jeach0[jindex0];
            if (layer !is null && !layer.isDestroyed()) {
                this.selection.add(layer);
            }
        } }
        for (this.selected = 0; this.selected < this.selection.size(); this.selected++) {
            this.change(cast<GDGameLayer>(this.selection.get(this.selected)));
        }
        return !this.selection.isEmpty();
    }
    

    bool executeExtension(string[]@ names, JObject@[]@ objects, int[]@ ints, int64[]@ longs, float[]@ floats)
    {
        this.arguments.clear();
        int first = (int(names.length()) > 0 && names[0].isEmpty() ? 1 : 0);
        if ((this.type_GDInstruction == "BuiltinAsync::ResolveAsyncEventsFunction")) {
            if (first == 1 && objects !is null && int(objects.length()) > 0 && (cast<Runnable>(objects[0]) !is null)) {
                (cast<Runnable>(objects[0])).run();
            }
            return true;
        }
        for (int i = first; i < int(names.length()); i++) {
            if (objects !is null && i < int(objects.length()) && objects[i] !is null) {
                JObject@ argument = objects[i];
                if ((this.type_GDInstruction == "CopyArgumentToVariable2") && jclass_isArray(jClassName(argument))) {
                    int length = Array::getLength(argument);
                    JObject@ copy = Array::newInstance(jclass_getComponentType(jClassName(argument)), length);
                    System::arraycopy(@argument, 0, @copy, 0, length);
                    this.arguments.put(jbox(names[i]), copy);
                } else {
                    this.arguments.put(jbox(names[i]), argument);
                }
            } else if (ints !is null && i < int(ints.length())) {
                this.arguments.put(jbox(names[i]), Integer::valueOf(ints[i]));
            } else if (floats !is null && i < int(floats.length())) {
                this.arguments.put(jbox(names[i]), Float::valueOf(floats[i]));
            } else if (longs !is null && i < int(longs.length())) {
                auto jo19 = jbox(names[i]); this.arguments.put(jo19, Long::valueOf(longs[i]));
            }
        }
        return this.execute();
    }
    

    bool storagePicked(JObject@ client, GDGameLayer@[]@ layers)
    {
        @this.context = layers;
        {
            Throwable@ jfinally0; bool jfdone0 = false;
            try {
            { auto jreturn = this.storage(cast<AbeClientInformationInterface>(client)); jfdone0 = true; {
            @this.context = GDInstruction::NO_PICK;
        } return jreturn; }
            } catch {
                @jfinally0 = jcatch();
            } if (!jfdone0) {
            @this.context = GDInstruction::NO_PICK; }
            if (jfinally0 !is null) { jthrow(jfinally0); }
        }
        return false;
    }
    

    bool storageExists(JObject@ client)
    {
        return this.storagePicked(client, GDInstruction::NO_PICK);
    }
    

    GDInstruction@ withSavedVariable(string name, bool global)
    {
        if (this.saveBindings_GDInstruction is GDInstruction::NO_SAVE_BINDINGS) {
            @this.saveBindings_GDInstruction = GDSceneSave_Definition().jinit_GDSceneSave_Definition();
        }
        this.saveBindings_GDInstruction.variable(name, global);
        return this;
    }
    

    GDInstruction@ withSavedSprite(string name, GDExtensionObjectList@ factory, bool standard, string profiles)
    {
        if (this.saveBindings_GDInstruction is GDInstruction::NO_SAVE_BINDINGS) {
            @this.saveBindings_GDInstruction = GDSceneSave_Definition().jinit_GDSceneSave_Definition();
        }
        this.saveBindings_GDInstruction.anyType(name, factory, standard, profiles);
        return this;
    }
    

    bool storage(AbeClientInformationInterface@ client)
    {
        if (("SaveState::CreateGameSaveStateInStorage" == this.type_GDInstruction) || ("SaveState::RestoreGameSaveStateFromStorage" == this.type_GDInstruction)) {
            auto jo20 = this.state.saves; auto jo21 = this.state; auto jo22 = this.scene; auto jo23 = this.s(1); auto jo24 = this.s(2); jo20.run(jo21, jo22, this.game, this.saveBindings_GDInstruction, jo23, jo24, ("SaveState::CreateGameSaveStateInStorage" == this.type_GDInstruction), client);
            return true;
        }
        if (("DeleteFichier" == this.type_GDInstruction)) {
            auto jo25 = this.state; jo25.deleteStorage(this.s(0), client);
            return true;
        }
        bool cache = (this.type_GDInstruction == "LoadFile");
        auto jo26 = this.state; JSONObject@ record = jo26.load(this.s(0), client, cache);
        if (("GroupExists" == this.type_GDInstruction)) {
            JSONObject@ current = record;
            string key = this.s(1);
            while (!current.has(key)) {
                int split = String::indexOf(key, uint16('/'));
                if (split < 0) {
                    return false;
                }
                string group = String::substring(key, 0, split);
                if (!current.has(group) || !((cast<JSONObject>(current.get(group)) !is null))) {
                    return false;
                }
                @current = current.getJSONObject(group);
                key = String::substring(key, split + 1);
            }
            return true;
        }
        if (("EcrireFichierExp" == this.type_GDInstruction)) {
            auto jo27 = this.state; auto jo28 = this.s(0); auto jo29 = this.s(1); jo27.storeValue(jo28, record, jo29, Double::valueOf(this.n(2)), client);
            return true;
        }
        if (("EcrireFichierTxt" == this.type_GDInstruction)) {
            string text = this.p(2);
            string serialized = "";
            if ((String::startsWith(text, "ToJSON(") || String::startsWith(text, "this.gdUtil.ToJSON(")) && String::endsWith(text, ")")) {
                auto jo30 = String::indexOf(text, uint16('(')) + 1; string path = this.structurePath(String::substring(text, jo30, int(text.length()) - 1));
                serialized = this.storageJson(this.variables.get(this.owner(path), path)).toString();
            } else {
                serialized = this.s(2);
            }
            auto jo31 = this.state; auto jo32 = this.s(0); jo31.storeValue(jo32, record, this.s(1), jbox(serialized), client);
            return true;
        }
        return cache || this.readNumber(record, this.s(1));
    }
    

    JObject@ storageJson(JObject@ value)
    {
        if (value is null) {
            return Integer::valueOf(0);
        }
        if ((cast<Map>(value) !is null)) {
            JSONObject@ fields = JSONObject().jinit_JSONObject();
            { Iterator@ jeach1 = (cast<Map>(value)).entrySet().iterator(); while (jeach1.hasNext()) {
                Map_Entry@ entry = cast<Map_Entry>(jeach1.next());
                auto jo33 = entry.getKey().toString(); fields.put(jo33, this.storageJson(entry.getValue()));
            } }
            return fields;
        }
        if (jclass_isArray(jClassName(value))) {
            JSONArray@ items = JSONArray().jinit_JSONArray();
            for (int index = 0; index < Array::getLength(value); index++) {
                items.put(this.storageJson(Array::get(value, index)));
            }
            return items;
        }
        if ((cast<GDStructure>(value) !is null)) {
            JSONObject@ fields = JSONObject().jinit_JSONObject();
            { Iterator@ jeach2 = jclass_getDeclaredFields(jClassName(value)).iterator(); while (jeach2.hasNext()) {
                Field@ field = cast<Field>(jeach2.next());
                string key = field.getName();
                if (!Modifier::isPublic(field.getModifiers()) || Modifier::isStatic(field.getModifiers()) || field.isSynthetic() || (String::endsWith(key, "Index") && this.variables.has(value, String::substring(key, 0, int(key.length()) - 5)))) {
                    continue;
                }
                if (!String::endsWith(key, "JSONObject") && !String::endsWith(key, "JSONArray")) {
                    fields.put(key, this.storageJson(field.get(value)));
                }
            } }
            { auto@ jeach3 = this.variables.structureKeys(value, array<string>(0)); for (uint jindex3 = 0; jindex3 < jeach3.length(); jindex3++) {
                string member = jeach3[jindex3];
                if (!fields.has(member)) {
                    fields.put(member, this.storageJson(this.variables.get(value, member)));
                }
            } }
            return fields;
        }
        return value;
    }
    

    bool readNumber(JSONObject@ record, string path)
    {
        JSONObject@ current = record;
        string key = path;
        while (!current.has(key)) {
            int slash = String::indexOf(key, uint16('/'));
            if (slash < 0) {
                return false;
            }
            string segment = String::substring(key, 0, slash);
            if (!current.has(segment) || !((cast<JSONObject>(current.get(segment)) !is null))) {
                return false;
            }
            @current = current.getJSONObject(segment);
            key = String::substring(key, slash + 1);
        }
        if ((cast<JSONObject>(current.get(key)) !is null)) {
            @current = current.getJSONObject(key);
            key = "value";
            if (!current.has(key)) {
                return false;
            }
        }
        JObject@ value = current.get(key);
        if (("ReadStringFromStorage" == this.type_GDInstruction) || ("LireFichierTxt" == this.type_GDInstruction)) {
            auto jo34 = this.owner(this.p(3)); auto jo35 = this.p(3); this.variables.set(jo34, jo35, jbox(value.toString()));
            return true;
        }
        if (!((cast<Number>(value) !is null)) && !((cast<JString>(value) !is null))) {
            return false;
        }
        double number = 0.0;
        try {
            number = Double::parseDouble(value.toString());
        } catch {
            Throwable@ jex1 = jcatch();
            if (cast<NumberFormatException>(jex1) !is null) {
                NumberFormatException@ invalid = cast<NumberFormatException>(jex1);
            return false;
            }
            else { jthrow(jex1); }
        }
        if (Double::isNaN(number) || Double::isInfinite(number)) {
            return false;
        }
        auto jo36 = this.scene; auto jo37 = this.p(3); this.variables.set(jo36, jo37, Double::valueOf(number));
        return true;
    }
    

    bool copyToArgument(string argument, string source)
    {
        JObject@ target = this.arguments.get(jbox(GDInstructionOperands::unquote(argument)));
        if (target is null) {
            return false;
        }
        JObject@ owner = ((this.type_GDInstruction == "CopyVariableToArgument") ? (this.scene) : this.owner(source));
        if (!this.variables.has(owner, source)) {
            return false;
        }
        JObject@ copy = GDInstruction::copyValue(this.variables.get(owner, source));
        if ((cast<JString>(target) !is null)) {
            string path = jstringOf(target);
            this.variables.set(this.owner(path), path, copy);
            return true;
        }
        if ((cast<Map>(target) !is null) && (cast<Map>(copy) !is null)) {
            Map@ destination = cast<Map>(target);
            destination.clear();
            destination.putAll(cast<Map>(copy));
            return true;
        }
        if ((cast<ArrayList>(target) !is null) && (cast<ArrayList>(copy) !is null)) {
            ArrayList@ destination = cast<ArrayList>(target);
            destination.clear();
            destination.addAll(cast<ArrayList>(copy));
            return true;
        }
        if (jClassName(target) == jClassName(copy) && jclass_isArray(jClassName(target)) && Array::getLength(target) == Array::getLength(copy)) {
            System::arraycopy(@copy, 0, @target, 0, Array::getLength(copy));
            return true;
        }
        return false;
    }
    

    double adjusted(double original)
    {
        return this.adjusted(original, 2);
    }
    

    double adjusted(double original, int operator)
    {
        double delta = this.n(operator + 1);
        switch (this.p(operator)) {
        case "+":
                return original + delta;
        case "-":
                return original - delta;
        case "*":
                return original * delta;
        case "/":
                return (delta == 0.0 ? original : (delta == 0 ? jdiv(delta, original) : original / delta));
        case "=":
                return delta;
        default:
                jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Audio operator " + this.p(operator)));
        }
        return 0.0;
    }
    

    bool adjustAudioChannel()
    {
        int index = int(jdoubleToInt(this.n(1)));
        auto jo39 = ((("ModPlayingOffsetSoundChannel" == this.type_GDInstruction) || ("SetSoundChannelPitch" == this.type_GDInstruction) || ("SetSoundChannelVolume" == this.type_GDInstruction) ? this.game.soundChannels : this.game.musicChannels)); GDGlobals_Channel@ channel = cast<GDGlobals_Channel>(jo39.get(Integer::valueOf(index)));
        if (channel is null) {
            return false;
        }
        if (("ModPitchMusicChannel" == this.type_GDInstruction) || ("SetSoundChannelPitch" == this.type_GDInstruction)) {
            auto jo40 = channel.player; GDGlobals::applyPitch(jo40, this.adjusted(GDGlobals::pitch(channel)));
        } else if (String::startsWith(this.type_GDInstruction, "ModPlayingOffset")) {
            double position = this.adjusted(double(channel.player.getMediaTime()) / 1000000.0);
            channel.player.setMediaTime(jdoubleToLong((Math::max(0, position) * 1000000)));
        } else {
            GDGlobals_Channel@ music = channel;
            double volume = Math::max(0, Math::min(100, this.adjusted(double(music.volume) + music.volumeFraction)));
            int rounded = int(Math::round(volume));
            if (rounded != music.volume) {
                music.setVolume(rounded);
            }
            music.volume = rounded;
            music.volumeFraction = volume - double(rounded);
        }
        return true;
    }
    

    bool flag(bool current)
    {
        return (("Toggle" == this.p(1)) ? !current : Boolean::parseBoolean(this.p(1)));
    }
    

    void toggle(JObject@ owner, string path)
    {
        this.variables.set(owner, path, Boolean::valueOf(!Boolean::TRUE.equals(this.variables.get(owner, path))));
    }
    

    bool matches(double left, int op)
    {
        auto jo41 = this.p(op); return GDInstructionOperands::compare(left, jo41, this.n(op + 1));
    }
    

    void readStructure(JObject@ destination, JSONObject@ source)
    {
        { auto@ jeach6 = source.keysAsArray(); for (uint jindex6 = 0; jindex6 < jeach6.length(); jindex6++) {
            JObject@ key = jeach6[jindex6];
            string child = key.toString();
            JObject@ value = source.get(child);
            if ((cast<JSONObject>(value) !is null) && this.variables.has(destination, child)) {
                JObject@ nested = this.variables.get(destination, child);
                if (!((cast<JString>(nested) !is null)) && !((cast<Number>(nested) !is null)) && !((cast<JBoolean>(nested) !is null))) {
                    this.readStructure(nested, cast<JSONObject>(value));
                    continue;
                }
            }
            this.variables.set(destination, child, this.jsonValue(value));
        } }
    }
    

    JObject@ jsonValue(JObject@ item)
    {
        if (item is JSONObject::NULL) {
            return jbox("");
        }
        if ((cast<JSONObject>(item) !is null)) {
            HashMap@ structure = HashMap().jinit_HashMap();
            this.readStructure(structure, cast<JSONObject>(item));
            return structure;
        }
        if ((cast<JSONArray>(item) !is null)) {
            JSONArray@ array_ = cast<JSONArray>(item);
            JObject@[]@ values = array<JObject@>(array_.length());
            for (int i = 0; i < array_.length(); i++) {
                @values[i] = this.jsonValue(array_.get(i));
            }
            return (jbox(values));
        }
        return item;
    }
    

    bool followGroup()
    {
        auto jo42 = this.p(1); this.collect(jo42, this.selection);
        if (this.selection.isEmpty()) {
            return false;
        }
        string layerName = (cast<GDGameLayer>(this.selection.get(0))).gdObject.gdLayerName;
        double left = Double::POSITIVE_INFINITY;
        double top = Double::POSITIVE_INFINITY;
        double right = Double::NEGATIVE_INFINITY;
        double bottom = Double::NEGATIVE_INFINITY;
        { Iterator@ jeach7 = this.selection.iterator(); while (jeach7.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach7.next());
            if (layer.isDestroyed()) {
                continue;
            }
            GDObject@ anyType = layer.gdObject;
            left = Math::min(left, GDInstructionOperands::property(anyType, "BoundingBoxLeft"));
            top = Math::min(top, GDInstructionOperands::property(anyType, "BoundingBoxTop"));
            right = Math::max(right, GDInstructionOperands::property(anyType, "BoundingBoxRight"));
            bottom = Math::max(bottom, GDInstructionOperands::property(anyType, "BoundingBoxBottom"));
        } }
        if (!Double::isFinite(left)) {
            return false;
        }
        double width = right - left + 2.0 * this.n(2);
        double height = bottom - top + 2.0 * this.n(3);
        bool wrapper = (this.type_GDInstruction == "FollowObjectsWithCamera::FollowObjectsWithCamera");
        double maximum = this.n((wrapper ? 5 : 4));
        double speed = this.n((wrapper ? 8 : 5));
        double ratio = (0.0 < speed ? speed : (7205759403792794.0 / 1125899906842624.0 / 128.0));
        int screenWidth = this.util.SceneWindowWidth();
        int screenHeight = this.util.SceneWindowHeight();
        auto jo43 = screenWidth / Math::max(1, width); double targetZoom = Math::min((maximum == 0.0 ? 1 : maximum), Math::min(jo43, screenHeight / Math::max(1, height)));
        this.variables.set(this.scene, "__FollowObjects.CameraWidth", Double::valueOf(width));
        this.variables.set(this.scene, "__FollowObjects.CameraHeight", Double::valueOf(height));
        this.variables.set(this.scene, "__FollowObjects.CameraZoom", Double::valueOf(targetZoom));
        this.state.easeView(layerName, (left + right - double(screenWidth)) / 2.0, (top + bottom - double(screenHeight)) / 2.0, targetZoom, ratio);
        return true;
    }
    

    bool copyView()
    {
        string source = this.s(1);
        string destination = this.s(3);
        int left = (this.copySetting(5) ? this.state.cameraLeft(source) : this.state.cameraLeft(destination));
        int top = (this.copySetting(6) ? this.state.cameraTop(source) : this.state.cameraTop(destination));
        this.state.centerWorldView(destination, left, top);
        if (this.copySetting(7)) {
            this.state.setCameraZoom(destination, this.state.cameraZoom(source));
        }
        if (this.copySetting(8)) {
            this.state.cameraAngles.put(jbox(destination), cast<JDouble>(this.state.cameraAngles.getOrDefault(jbox(source), Double::valueOf(0.0))));
        }
        return true;
    }
    

    bool copySetting(int index)
    {
        string flag = this.p(index);
        return flag.isEmpty() || String::equalsIgnoreCase("yes", flag) || String::equalsIgnoreCase("true", flag) || String::equalsIgnoreCase("oui", flag);
    }
    

    bool travel(int index, GDGameLayer@[]@ picked)
    {
        auto jo44 = this.p(1); this.collect(jo44, this.selection);
        if (this.selection.isEmpty()) {
            return false;
        }
        for (this.selected = 0; this.selected < this.selection.size(); this.selected++) {
            GDGameLayer@ actor = cast<GDGameLayer>(this.selection.get(this.selected));
            if (index >= 0 && index != this.selected) {
                continue;
            }
            if (int(picked.length()) > 0 && actor !is this.sourceLayerForTravel(picked)) {
                continue;
            }
            if (0.0 < this.state.paths.speed(actor) || this.state.paths.found(actor)) {
                continue;
            }
            int minimum = int(jdoubleToInt(Math::abs(this.n(3))));
            int maximum = int(jdoubleToInt(Math::abs(this.n(4))));
            int distance = this.util.RandomInRange((minimum == 0 ? 100 : minimum), (maximum == 0 ? 200 : maximum));
            int spread = int(jdoubleToInt((180.0 * (1.0 - this.n(6)))));
            double direction = Math::toRadians(this.n(5) + double(this.util.RandomInRange(-spread, spread)));
            auto jo45 = actor.getXP() + int(Math::round(double(distance) * Math::cos(direction))); this.state.paths.destination(actor, jo45, actor.getYP() + int(Math::round(double(distance) * Math::sin(direction))));
        }
        return true;
    }
    

    GDGameLayer@ sourceLayerForTravel(GDGameLayer@[]@ picked)
    {
        { auto@ jeach8 = picked; for (uint jindex8 = 0; jindex8 < jeach8.length(); jindex8++) {
            GDGameLayer@ layer = jeach8[jindex8];
            if (layer !is null && this.selection.contains(layer)) {
                return layer;
            }
        } }
        return (cast<GDGameLayer>(this.selection.get(this.selected)));
    }
    

    GDInstruction@ withSceneCondition(GDNode@ node, int count)
    {
        this.behaviorExpressions_GDInstruction.put(jbox(this.type_GDInstruction), node);
        this.sceneConditionArguments_GDInstruction = count;
        return this;
    }
    

    bool evaluateSceneCondition(int index, GDGameLayer@[]@ picked)
    {
        GDNode@ node = cast<GDNode>(this.behaviorExpressions_GDInstruction.get(jbox(this.type_GDInstruction)));
        if (this.sceneConditionArguments_GDInstruction == 0) {
            node.processExtensionParams(array<JObject@>(1), array<int>(1), array<int64>(1), array<float>(1));
            return this.inverted_GDInstruction != Boolean::TRUE.equals(node.getReturnValue());
        }
        auto jo46 = this.p(1); this.collect(jo46, this.selection);
        for (int i = 0; i < this.selection.size(); i++) {
            GDGameLayer@ layer = cast<GDGameLayer>(this.selection.get(i));
            if (index >= 0 && index != i) {
                continue;
            }
            if (int(picked.length()) > 0 && this.sourceLayer(this.selection) !is layer) {
                continue;
            }
            node.processExtensionParams(array<JObject@> = {jbox(""), layer}, array<int>(2), array<int64>(2), array<float>(2));
            if (Boolean::TRUE.equals(node.getReturnValue())) {
                return !this.inverted_GDInstruction;
            }
        }
        return this.inverted_GDInstruction;
    }
    

    GDInstruction@ withSettingsClient(AbeClientInformationInterface@ client)
    {
        this.state.dialogs.bind(client);
        return this;
    }
    

    GDInstruction@ withFloatingLabel(double distance, double seconds)
    {
        this.noticeDistance_GDInstruction = distance;
        this.noticeSeconds_GDInstruction = seconds;
        return this;
    }
    

    GDInstruction@ afterDirectoryCreation(string result)
    {
        this.directoryResult_GDInstruction = result;
        return this;
    }
    

    bool transition(bool start)
    {
        auto jo47 = this.p(0); this.collect(jo47, this.selection);
        bool matched = false;
        { Iterator@ jeach9 = this.selection.iterator(); while (jeach9.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach9.next());
            if (layer.isDestroyed()) {
                continue;
            }
            if (!start) {
                matched = (int(layer.transition.length()) != 0 && layer.transition[0].ended()) || matched;
            } else if (int(layer.transition.length()) == 0 || layer.transition[0].ended()) {
                string color = this.s(2);
                auto jo48 = this.state; auto jo49 = (color.isEmpty() ? 0 : GDRichText::rgb(color)); auto jo50 = this.n(3); auto jo51 = this.s(4); auto jo52 = this.s(5); @layer.transition = array<GDFlashTransition@> = {GDFlashTransition().jinit_GDFlashTransition(jo48, jo49, jo50, jo51, jo52, (this.p(6).isEmpty() ? 255 : int(jdoubleToInt(this.n(6)))))};
                matched = true;
            }
        } }
        return this.inverted_GDInstruction != matched;
    }
    

    bool dialogueBox()
    {
        auto jo53 = this.p(0); this.collect(jo53, this.selection);
        string operation = String::substring(this.type_GDInstruction, String::lastIndexOf(this.type_GDInstruction, "::") + 2);
        int64 frame = this.state.frameIndex();
        bool matches = false;
        { Iterator@ jeach10 = this.selection.iterator(); while (jeach10.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach10.next());
            GDDialogueBox@ box = layer.dialogueBox;
            if (box is GDDialogueBox::EMPTY) {
                continue;
            }
            box.input(this.state, layer);
            switch (operation) {
            case "IsOpen":
                    matches = (box.isOpen()) || matches;
                    continue;
            case "IsTyping":
                    matches = (box.typing()) || matches;
                    continue;
            case "IsWaitingForChoice":
                    matches = (box.waiting()) || matches;
                    continue;
            case "WasFinished":
                    matches = (box.finished(frame)) || matches;
                    continue;
            case "HasJustAdvanced":
                    matches = (box.advanced(frame)) || matches;
                    continue;
            case "WasTypedCharacter":
                    matches = (box.typed(frame)) || matches;
                    continue;
            case "WasChoicePicked":
                    matches = (box.chose(frame)) || matches;
                    continue;
            case "IsChoicePicked": {
                    string jo54; matches = (box.chose(frame) && (((jo54 = box.picked(frame)) == jo54 || true) && (jo54 == this.s(1)))) || matches;
                    continue;
                }
            case "Open":
                    box.open(this.state);
                    break;
            case "Close":
                    box.close(this.state);
                    break;
            case "Clear":
                    box.clear();
                    break;
            case "SkipTyping":
                    box.skip();
                    break;
            case "Advance":
                    box.advance(this.state);
                    break;
            case "AddLine":
            case "ShowLine": {
                    auto jo55 = this.state; auto jo56 = this.s(1); auto jo57 = this.s(2); auto jo58 = this.s(3); box.addLine(jo55, jo56, jo57, jo58, (operation == "ShowLine"));
                    break;
                }
            case "AddChoice": {
                    auto jo59 = this.s(1); box.addChoice(jo59, this.s(2));
                    break;
                }
            case "SetTypingSpeed":
                    box.setSpeed(this.n(1));
                    break;
            case "SetShouldPauseGame": {
                    auto jo60 = this.state; box.setPause(jo60, String::equalsIgnoreCase("yes", this.p(1)) || Boolean::parseBoolean(this.p(1)));
                    break;
                }
            case "SetShouldShowPortrait":
                    box.setPortrait(String::equalsIgnoreCase("yes", this.p(1)) || Boolean::parseBoolean(this.p(1)));
                    break;
            default:
                    return false;
            }
            matches = true;
        } }
        return this.inverted_GDInstruction != matches;
    }
    

    GDInstruction@ withGamepadTester(string[]@[]@ controls, int width, int height, int sceneWidth, int sceneHeight)
    {
        @this.testerControls_GDInstruction = controls;
        this.testerWidth_GDInstruction = width;
        this.testerHeight_GDInstruction = height;
        this.testerSceneWidth_GDInstruction = sceneWidth;
        this.testerSceneHeight_GDInstruction = sceneHeight;
        return this;
    }
    

    bool weaponHud()
    {
        auto jo61 = this.p(0); this.collect(jo61, this.selection);
        string operation = String::substring(this.type_GDInstruction, String::lastIndexOf(this.type_GDInstruction, "::") + 2);
        bool matched = false;
        { Iterator@ jeach11 = this.selection.iterator(); while (jeach11.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach11.next());
            GDWeaponHud@ hud = layer.weaponHud;
            if (hud is GDWeaponHud::EMPTY) {
                continue;
            }
            switch (operation) {
            case "WasWeaponChanged":
                    matched = (hud.changed(this.state, layer)) || matched;
                    continue;
            case "SetSlot": {
                    auto jo62 = int(jdoubleToInt(this.n(1))); auto jo63 = this.s(3); auto jo64 = int(jdoubleToInt(this.n(5))); auto jo65 = int(jdoubleToInt(this.n(6))); auto jo66 = int(jdoubleToInt(this.n(7))); hud.setSlot(jo62, jo63, jo64, jo65, jo66, ("yes" == this.p(8)) || Boolean::parseBoolean(this.p(8)));
                    break;
                }
            case "SelectSlot": {
                    auto jo67 = int(jdoubleToInt(this.n(1))); hud.select(jo67, this.state.frameIndex());
                    break;
                }
            case "SetAmmo": {
                    auto jo68 = int(jdoubleToInt(this.n(1))); auto jo69 = int(jdoubleToInt(this.n(2))); hud.ammo(jo68, jo69, int(jdoubleToInt(this.n(3))));
                    break;
                }
            case "SetReloadTimeLeft": {
                    auto jo70 = this.n(1); hud.reload(jo70, this.n(2));
                    break;
                }
            case "TriggerFireFlash":
            case "TriggerEmptyFlash": {
                    auto jo71 = System::currentTimeMillis(); hud.flash(jo71, (operation == "TriggerEmptyFlash"));
                    break;
                }
            default:
                    return false;
            }
            matched = true;
        } }
        return this.inverted_GDInstruction != matched;
    }
    

    bool upgradePicker()
    {
        auto jo72 = this.p(0); this.collect(jo72, this.selection);
        string operation = String::substring(this.type_GDInstruction, String::lastIndexOf(this.type_GDInstruction, "::") + 2);
        int64 frame = this.state.frameIndex();
        bool matches = false;
        { Iterator@ jeach12 = this.selection.iterator(); while (jeach12.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach12.next());
            GDUpgradePicker@ picker = layer.upgradePicker;
            if (picker is GDUpgradePicker::EMPTY) {
                continue;
            }
            picker.input(this.state, layer);
            switch (operation) {
            case "IsOpen":
                    matches = (picker.isOpen()) || matches;
                    continue;
            case "WasCardPicked":
                    matches = (picker.wasPicked(frame)) || matches;
                    continue;
            case "IsCardPicked":
                    matches = (picker.picked(frame, this.s(1))) || matches;
                    continue;
            case "WasRerolled":
                    matches = (picker.rerolled(frame)) || matches;
                    continue;
            case "Clear":
                    picker.clear();
                    break;
            case "AddCard": {
                    auto jo73 = this.s(1); auto jo74 = this.s(2); auto jo75 = this.s(3); auto jo76 = this.s(4); auto jo77 = this.s(5); auto jo78 = this.s(6); picker.add(jo73, jo74, jo75, jo76, jo77, jo78, this.s(7));
                    break;
                }
            case "SetTitle":
                    picker.title = this.s(1);
                    break;
            case "SetSubtitle":
                    picker.subtitle = this.s(1);
                    break;
            case "SetRerollText":
                    picker.rerollText = this.s(1);
                    break;
            case "SetRerollCount":
                    picker.rerolls = Math::max(0, int(jdoubleToInt(this.n(1))));
                    break;
            case "Open":
                    picker.open(this.state);
                    break;
            case "Close":
                    picker.close(this.state);
                    break;
            default:
                    return false;
            }
            matches = true;
        } }
        return this.inverted_GDInstruction != matches;
    }
    

    bool inventory()
    {
        auto jo79 = this.p(0); this.collect(jo79, this.selection);
        string op = String::substring(this.type_GDInstruction, String::lastIndexOf(this.type_GDInstruction, "::") + 2);
        bool matched = false;
        { Iterator@ jeach13 = this.selection.iterator(); while (jeach13.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach13.next());
            GDShopDialog@ shop = layer.shop;
            if (shop is GDShopDialog::EMPTY) {
                continue;
            }
            shop.input(this.state, layer);
            switch (op) {
            case "IsOpen":
                    matched = (layer.isVisible()) || matched;
                    continue;
            case "IsItemBought":
                    matched = (!shop.bought().isEmpty()) || matched;
                    continue;
            case "WasItemBought": {
                    auto jo80 = shop.bought(); matched = ((jo80 == this.s(1))) || matched;
                    continue;
                }
            case "IsPurchaseFailed":
                    matched = (!shop.failure().isEmpty()) || matched;
                    continue;
            case "WasClosed":
                    matched = (shop.closed(this.state.frameIndex())) || matched;
                    continue;
            case "IsItemLocked":
                    matched = (shop.known(this.s(1)) && shop.item(this.s(1)).locked) || matched;
                    continue;
            case "Open":
                    shop.open(layer, this.state.frameIndex());
                    break;
            case "Amount":
                    matched = (this.matches(shop.amount(), 1)) || matched;
                    continue;
            case "SetAmount":
                    shop.amount(int(jdoubleToInt(this.adjusted(shop.amount(), 1))));
                    break;
            case "SetAmountInstantly":
                    shop.amount(int(jdoubleToInt(this.n(1))));
                    break;
            case "SetMoney": {
                    auto jo81 = this.s(1); shop.money(jo81, int(jdoubleToInt(this.n(2))));
                    break;
                }
            case "AddItem": {
                    auto jo82 = this.s(1); auto jo83 = this.s(2); auto jo84 = this.s(3); auto jo85 = int(jdoubleToInt(this.n(4))); auto jo86 = this.s(5); shop.add(jo82, jo83, jo84, jo85, jo86, this.s(6));
                    break;
                }
            case "AddItemsFromVariable": {
                    string source = this.p(1);
                    JObject@ values = this.variables.get(this.owner(source), source);
                    for (int i = 0; this.variables.has(values, Integer::toString(i)); i++) {
                        JObject@ row = this.variables.get(values, Integer::toString(i));
                        auto jo87 = this.variables.get(row, "Id").toString(); auto jo88 = this.variables.get(row, "Title").toString(); auto jo89 = this.variables.get(row, "Description").toString(); auto jo90 = int(jdoubleToInt(this.numericVariable(row, "Price"))); auto jo91 = this.variables.get(row, "Icon").toString(); shop.add(jo87, jo88, jo89, jo90, jo91, this.variables.get(row, "Category").toString());
                    }
                    break;
                }
            case "SaveToVariable":
            case "LoadFromVariable": {
                    string path = this.p(1) + ".ShopInventory";
                    if (("SaveToVariable" == op)) {
                        auto jo92 = this.owner(path); this.variables.set(jo92, path, jbox(shop.save()));
                    } else if (this.variables.has(this.owner(path), path)) {
                        shop.load(this.variables.get(this.owner(path), path).toString());
                    }
                    break;
                }
            default: {
                    string id = this.s(1);
                    if (!shop.known(id)) {
                        continue;
                    }
                    GDShopDialog_Item@ item = shop.item(id);
                    switch (op) {
                    case "SetItemMaxLevel":
                            item.max = Math::max(0, int(jdoubleToInt(this.n(2))));
                            break;
                    case "SetItemLevel":
                            item.level = Math::max(0, int(jdoubleToInt(this.n(2))));
                            break;
                    case "SetItemPriceMultiplier":
                            item.multiplier = Math::max(0, this.n(2));
                            break;
                    case "SetItemCurrency":
                            item.currency = this.s(2);
                            break;
                    case "SetItemCanBeEquipped":
                            item.equip = ("yes" == this.p(2)) || Boolean::parseBoolean(this.p(2));
                            break;
                    case "EquipItem":
                            shop.equip(item);
                            break;
                    case "LockItem":
                            item.locked = ("yes" == this.p(2)) || Boolean::parseBoolean(this.p(2));
                            item.lockReason = this.s(3);
                            break;
                    default:
                            return false;
                    }
                    break;
                }
            }
            matched = true;
        } }
        return this.inverted_GDInstruction != matched;
    }
    

    bool dialog()
    {
        if ((this.type_GDInstruction == "SettingsDialog::IsToggleOn")) {
            auto jo93 = this.state.dialogs; return this.inverted_GDInstruction != (0.5 <= jo93.number(this.s(1)));
        }
        if ((this.type_GDInstruction == "SettingsDialog::ChoiceValue")) {
            auto jo94 = this.state.dialogs; auto jo95 = jo94.label(this.s(3)); auto jo96 = String::compareTo(jo95, this.s(2)); return this.inverted_GDInstruction != GDInstructionOperands::compare(jo96, this.p(1), 0);
        }
        auto jo97 = this.p(0); this.collect(jo97, this.selection);
        string operation = String::substring(this.type_GDInstruction, String::lastIndexOf(this.type_GDInstruction, "::") + 2);
        bool matched = false;
        { Iterator@ jeach14 = this.selection.iterator(); while (jeach14.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach14.next());
            GDSettingsDialog@ dialog = layer.dialog;
            if (dialog is GDSettingsDialog::EMPTY) {
                continue;
            }
            dialog.input(this.state, layer);
            switch (operation) {
            case "AddSlider": {
                    auto jo98 = this.state; auto jo99 = this.s(1); auto jo100 = this.s(2); auto jo101 = this.n(3); auto jo102 = this.n(4); auto jo103 = this.n(5); auto jo104 = this.n(6); auto jo105 = this.s(7); dialog.slider(jo98, jo99, jo100, jo101, jo102, jo103, jo104, jo105, this.s(8));
                    break;
                }
            case "AddChoice": {
                    auto jo106 = this.state; auto jo107 = this.s(1); auto jo108 = this.s(2); auto jo109 = this.s(3); auto jo110 = int(jdoubleToInt(this.n(4))); dialog.choice(jo106, jo107, jo108, jo109, jo110, this.s(5));
                    break;
                }
            case "AddToggle": {
                    auto jo111 = this.state; auto jo112 = this.s(1); auto jo113 = this.s(2); auto jo114 = String::equalsIgnoreCase("yes", this.p(3)) || Boolean::parseBoolean(this.p(3)); dialog.toggle(jo111, jo112, jo113, jo114, this.s(4));
                    break;
                }
            case "SetDescription": {
                    auto jo115 = this.s(1); dialog.describe(jo115, this.s(2));
                    break;
                }
            case "Open":
                    dialog.open(this.state, layer);
                    break;
            case "IsOpen":
                    matched = (layer.isVisible()) || matched;
                    continue;
            case "WasClosed":
                    matched = (dialog.wasClosed(this.state.frameIndex())) || matched;
                    continue;
            case "WasAnySettingChanged":
                    matched = (dialog.changed(this.state.frameIndex())) || matched;
                    continue;
            case "IsSelectionMoved":
                    matched = (dialog.moved(this.state.frameIndex())) || matched;
                    continue;
            case "IsButtonClicked":
                    matched = (dialog.clicked(this.s(1))) || matched;
                    continue;
            default:
                    return false;
            }
            matched = true;
        } }
        return this.inverted_GDInstruction != matched;
    }
    

    GDInstruction@ withAbsorptionSlots(int source, int target)
    {
        this.absorptionSource_GDInstruction = source;
        this.absorptionTarget_GDInstruction = target;
        return this;
    }
    

    bool execute(int index, GDGameLayer@[]@ picked)
    {
        @this.context = picked;
        this.selection.clear();
        this.selected = 0;
        if (!this.directoryResult_GDInstruction.isEmpty() && !(GDDirectories::OK == jstr(this.variables.get(this.scene, this.directoryResult_GDInstruction)))) {
            return false;
        }
        if ((this.type_GDInstruction == "Absorbus::PlaceImage") || (this.type_GDInstruction == "Absorbus::RemoveWithImage") || (this.type_GDInstruction == "Absorbus::Absorb") || (this.type_GDInstruction == "Absorbus::AreGoingNearer")) {
            return this.inverted_GDInstruction != GDAbsorbus::execute(this, this.type_GDInstruction, picked, this.absorptionSource_GDInstruction, this.absorptionTarget_GDInstruction);
        }
        if (String::startsWith(this.type_GDInstruction, "JointConnector::")) {
            return GDJointConnector::execute(this, this.type_GDInstruction, picked, index);
        }
        if ((this.type_GDInstruction == "DungeonGenerator::GenerateDungeonRooms") || (this.type_GDInstruction == "DungeonGenerator::GenerateDungeonCave")) {
            return GDDungeonGenerator::generate(this, String::endsWith(this.type_GDInstruction, "Cave"), this.namedObjects_GDInstruction, this.dungeonImages_GDInstruction);
        }
        if ((this.type_GDInstruction == "DungeonGenerator::IsRoomEntrance")) {
            auto jo116 = this.p(1); this.collect(jo116, this.selection);
            return this.inverted_GDInstruction != (!this.selection.isEmpty() && this.numericVariable(this.sourceLayer(this.selection).gdObject, "__DungeonGenerator.IsRoomEntrance") != 0.0);
        }
        if (String::startsWith(this.type_GDInstruction, "DialogueTree::")) {
            return this.inverted_GDInstruction != this.state.dialogue.execute(this, String::substring(this.type_GDInstruction, int("DialogueTree::".length())), this.state.frameIndex());
        }
        if (String::startsWith(this.type_GDInstruction, "BoidsMovement::BoidsMovement::")) {
            string operation = String::substring(this.type_GDInstruction, String::lastIndexOf(this.type_GDInstruction, "::") + 2);
            if (("MoveToObject" == operation)) {
                auto jo117 = this.p(2); this.collect(jo117, this.selection);
                if (this.selection.isEmpty()) {
                    return false;
                }
                GDGameLayer@ target = cast<GDGameLayer>(this.selection.get(0));
                auto jo118 = this.p(0); this.collect(jo118, this.selection);
                double weight = this.n(3);
                { Iterator@ jeach19 = this.selection.iterator(); while (jeach19.hasNext()) {
                    GDGameLayer@ bird = cast<GDGameLayer>(jeach19.next());
                    this.state.flock.seek(bird, target, weight);
                } }
            } else if (("MoveToPosition" == operation)) {
                double x = this.n(2);
                double y = this.n(3);
                double weight = this.n(4);
                auto jo119 = this.p(0); this.collect(jo119, this.selection);
                { Iterator@ jeach18 = this.selection.iterator(); while (jeach18.hasNext()) {
                    GDGameLayer@ bird = cast<GDGameLayer>(jeach18.next());
                    this.state.flock.seek(bird, x, y, weight);
                } }
            } else if (("AvoidObject" == operation)) {
                double radius = this.n(3);
                double weight = this.n(4);
                ArrayList@ obstacles = ArrayList().jinit_ArrayList();
                this.collect(this.p(2), obstacles);
                auto jo120 = this.p(0); this.collect(jo120, this.selection);
                { Iterator@ jeach16 = this.selection.iterator(); while (jeach16.hasNext()) {
                    GDGameLayer@ bird = cast<GDGameLayer>(jeach16.next());
                    { Iterator@ jeach17 = obstacles.iterator(); while (jeach17.hasNext()) {
                        GDGameLayer@ obstacle = cast<GDGameLayer>(jeach17.next());
                        if (bird !is obstacle) {
                            this.state.flock.avoid(bird, obstacle.gdObject.CenterX(), obstacle.gdObject.CenterY(), radius, weight);
                        }
                    } }
                } }
            } else if (String::startsWith(operation, "Set")) {
                auto jo121 = this.p(0); this.collect(jo121, this.selection);
                string key = String::substring(operation, 3);
                double value = this.n(2);
                { Iterator@ jeach15 = this.selection.iterator(); while (jeach15.hasNext()) {
                    GDGameLayer@ bird = cast<GDGameLayer>(jeach15.next());
                    this.state.flock.set(bird, key, value);
                } }
            }
            return true;
        }
        if ((this.type_GDInstruction == "GameOverDialog::GameOverDialog::SetScore") || (this.type_GDInstruction == "GameOverDialog::GameOverDialog::IsRetryClicked")) {
            auto jo122 = this.p(0); this.collect(jo122, this.selection);
            bool accepted = false;
            { Iterator@ jeach20 = this.selection.iterator(); while (jeach20.hasNext()) {
                GDGameLayer@ dialogLayer = cast<GDGameLayer>(jeach20.next());
                GDGameOverDialog@ gameOver = dialogLayer.gameOverDialog;
                if (gameOver is GDGameOverDialog::EMPTY) {
                    continue;
                }
                if (String::endsWith(this.type_GDInstruction, "::SetScore")) {
                    gameOver.setScore(int(jdoubleToInt(this.n(1))));
                    accepted = true;
                } else {
                    accepted = (gameOver.retryClicked(this.state, dialogLayer)) || accepted;
                }
            } }
            return this.inverted_GDInstruction != accepted;
        }
        if (this.state.quests.enabled && (String::startsWith(this.type_GDInstruction, "InventoryUI::") || String::startsWith(this.type_GDInstruction, "Objectives::") || String::startsWith(this.type_GDInstruction, "ObjectiveMarker::") || String::startsWith(this.type_GDInstruction, "PauseMenu::PauseDialog::") || (this.type_GDInstruction == "Inventories::SetItemCount") || (this.type_GDInstruction == "Inventories::SetIsItemEquipped") || (this.type_GDInstruction == "Inventories::RemoveItem"))) {
            return this.inverted_GDInstruction != this.state.quests.process(this, this.type_GDInstruction);
        }
        if (String::startsWith(this.type_GDInstruction, "CharacterSelector::CharacterSelector::")) {
            auto jo123 = this.p(0); this.collect(jo123, this.selection);
            string operation = String::substring(this.type_GDInstruction, String::lastIndexOf(this.type_GDInstruction, "::") + 2);
            bool matched = false;
            { Iterator@ jeach21 = this.selection.iterator(); while (jeach21.hasNext()) {
                GDGameLayer@ layer = cast<GDGameLayer>(jeach21.next());
                if (layer.characterSelector !is GDCharacterSelector::EMPTY) {
                    matched = (layer.characterSelector.process(this, layer, operation)) || matched;
                }
            } }
            return this.inverted_GDInstruction != matched;
        }
        if (String::startsWith(this.type_GDInstruction, "WeaponHUD::WeaponHUD::")) {
            return this.weaponHud();
        }
        if (String::startsWith(this.type_GDInstruction, "UpgradePicker::UpgradePicker::")) {
            return this.upgradePicker();
        }
        if (String::startsWith(this.type_GDInstruction, "DialogueBox::DialogueBox::")) {
            return this.dialogueBox();
        }
        if ((this.type_GDInstruction == "FlashTransitionPainter::FlashTransitionPainter::PaintEffect")) {
            return this.transition(true);
        }
        if ((this.type_GDInstruction == "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")) {
            return this.transition(false);
        }
        if (String::startsWith(this.type_GDInstruction, "Shop::ShopDialog::") || String::startsWith(this.type_GDInstruction, "Shop::CurrencyCounter::")) {
            return this.inventory();
        }
        if ((this.type_GDInstruction == "FloatingText::FloatingText::SetText")) {
            auto jo124 = this.p(0); this.collect(jo124, this.selection);
            if (this.selection.isEmpty()) {
                return false;
            }
            GDGameLayer@ label = cast<GDGameLayer>(this.selection.get(this.selection.size() - 1));
            label.floatingLabel = this.s(2);
            this.state.tweens.start(label, "Notice", false, double(label.getYP()) - this.noticeDistance_GDInstruction, "easeOutQuad", this.state.sceneTime(), jdoubleToLong((1000.0 * this.noticeSeconds_GDInstruction)), true);
            return true;
        }
        if (String::startsWith(this.type_GDInstruction, "SettingsDialog::") || String::startsWith(this.type_GDInstruction, "PauseMenu::PauseDialog::")) {
            return this.dialog();
        }
        if (String::startsWith(this.type_GDInstruction, "TitleMenu::TitleMenu::")) {
            string name = this.p(0);
            this.collect(name, this.selection);
            bool check = String::endsWith(this.type_GDInstruction, "::WasAnyButtonClicked");
            bool clicked = false;
            { Iterator@ jeach22 = this.selection.iterator(); while (jeach22.hasNext()) {
                GDGameLayer@ layer = cast<GDGameLayer>(jeach22.next());
                GDTitleMenu@ menu = layer.titleMenu;
                if (menu is GDTitleMenu::EMPTY) {
                    continue;
                }
                if (check && menu.input(this.state, layer)) {
                    this.state.titleClicks.put(jbox(name), jbox(menu.clicked()));
                    clicked = true;
                } else if (String::endsWith(this.type_GDInstruction, "::SetButtonEnabled")) {
                    auto jo125 = this.s(1); menu.enable(jo125, String::equalsIgnoreCase("yes", this.p(2)) || String::equalsIgnoreCase("true", this.p(2)));
                } else if (String::endsWith(this.type_GDInstruction, "::ShowMenu") || String::endsWith(this.type_GDInstruction, "::HideMenu")) {
                    menu.show(layer, String::endsWith(this.type_GDInstruction, "::ShowMenu"));
                }
            } }
            if (check && !clicked) {
                this.state.titleClicks.remove(jbox(name));
            }
            return !check || this.inverted_GDInstruction != clicked;
        }
        if (int(this.choiceBounds_GDInstruction.length()) > 0) {
            this.collect(this.choiceName_GDInstruction, this.selection);
            { Iterator@ jeach23 = this.selection.iterator(); while (jeach23.hasNext()) {
                GDGameLayer@ choice = cast<GDGameLayer>(jeach23.next());
                if (this.state.choiceClicked(choice, this.choiceBounds_GDInstruction)) {
                    return !this.inverted_GDInstruction;
                }
            } }
            return this.inverted_GDInstruction;
        }
        if (("RTSUnitSelection::IsSelected" == this.type_GDInstruction) || ("RTSUnitSelection::IsPreSelected" == this.type_GDInstruction)) {
            auto jo126 = this.p(1); this.collect(jo126, this.selection);
            bool pending = String::endsWith(this.type_GDInstruction, "::IsPreSelected");
            { auto@ jeach24 = picked; for (uint jindex24 = 0; jindex24 < jeach24.length(); jindex24++) {
                GDGameLayer@ unit = jeach24[jindex24];
                if (unit !is null && this.selection.contains(unit)) {
                    return this.inverted_GDInstruction != this.state.unitSelection.contains(unit, pending);
                }
            } }
            for (int i = 0; i < this.selection.size(); i++) {
                GDGameLayer@ candidate = cast<GDGameLayer>(this.selection.get(i));
                if (index >= 0 && i != index) {
                    continue;
                }
                if (this.inverted_GDInstruction != this.state.unitSelection.contains(candidate, pending)) {
                    return true;
                }
            }
            return false;
        }
        if ((this.type_GDInstruction == "TileMapTools::TileIdAtObject")) {
            return this.gridCell();
        }
        if (this.sceneConditionArguments_GDInstruction >= 0) {
            return this.evaluateSceneCondition(index, picked);
        }
        string name = this.p(0);
        switch (this.type_GDInstruction) {
        case "ObjectSlicer::SliceObjectIntoPieces":
                return this.sliceObjects(picked);
        case "CreateByName": {
                {
                    string requested = this.s(2);
                    if (!this.namedObjects_GDInstruction.containsKey(jbox(requested))) {
                        return false;
                    }
                    auto jo127 = (cast<GDExtensionObjectList>(this.namedObjects_GDInstruction.get(jbox(requested)))); auto jo128 = this.state; auto jo129 = int(jdoubleToInt(this.n(3))); auto jo130 = int(jdoubleToInt(this.n(4))); GDGameLayer@ created = jo127.create(jo128, jo129, jo130, this.s(5));
                    this.pick(picked, created);
                    return true;
                }
            }
        case "TileMapTools::SnapOnTile":
        case "TileMapTools::SetTileIdAtObject":
        case "TileMapTools::RemoveTileAtObject":
                return this.gridCell();
        case "RTSUnitSelection::RTSUnitSelection": {
                {
                    if (int(this.selectionBoxes_GDInstruction.length()) == 0) {
                        return false;
                    }
                    GDExtensionObjectList@ boxes = this.selectionBoxes_GDInstruction[0];
                    if (boxes.instances.size() == 0) {
                        auto jo131 = this.state; boxes.create(jo131, 0, 0, this.s(3));
                    }
                    GDGameLayer@ painter = cast<GDGameLayer>(boxes.instances.get(0));
                    auto jo132 = painter.gdObject; jo132.zOrder = int(jdoubleToInt(this.n(4)));
                    auto jo133 = painter.getXP(); painter.setPosition(jo133, painter.getYP(), painter.gdObject.zOrder);
                    this.state.updateDepth(painter);
                    auto jo134 = this.p(1); this.collect(jo134, this.selection);
                    auto jo135 = this.state.unitSelection; auto jo136 = this.state; auto jo137 = this.selection; auto jo138 = this.util.MouseX(); auto jo139 = this.util.MouseY(); auto jo140 = this.p(7); auto jo141 = this.p(5); jo135.update(jo136, jo137, painter, jo138, jo139, jo140, jo141, this.p(6), this.boxColor_GDInstruction);
                    return true;
                }
            }
        case "RoomBasedCameraMovement::ActiveRoomChanged":
                return this.inverted_GDInstruction != this.state.roomCamera.changed;
        case "RoomBasedCameraMovement::IsCameraMoving":
                return this.inverted_GDInstruction != this.state.roomCamera.moving;
        case "RoomBasedCameraMovement::IsCameraZooming":
                return this.inverted_GDInstruction != this.state.roomCamera.zooming;
        case "RoomBasedCameraMovement::MoveCameraToActiveRoom": {
                {
                    auto jo142 = this.p(1); this.collect(jo142, this.selection);
                    ArrayList@ triggers = ArrayList().jinit_ArrayList();
                    this.collect(this.p(2), triggers);
                    if (triggers.isEmpty()) {
                        return false;
                    }
                    auto jo143 = this.state.roomCamera; auto jo144 = this.state; auto jo145 = this.selection; auto jo146 = (cast<GDGameLayer>(triggers.get(0))).gdObject; auto jo147 = this.s(3); auto jo148 = this.n(4); auto jo149 = this.n(5); auto jo150 = this.n(6); auto jo151 = this.n(7); auto jo152 = this.util.SceneWindowWidth(); jo143.follow(jo144, jo145, jo146, jo147, jo148, jo149, jo150, jo151, jo152, this.util.SceneWindowHeight());
                    return true;
                }
            }
        case "Noise::Create": {
                auto jo153 = this.state.noiseFrequencies; auto jo154 = jbox(this.s(1)); jo153.putIfAbsent(jo154, Double::valueOf(1.0));
                return true;
            }
        case "Noise::SetSeed": {
                auto jo155 = this.state.noise; jo155.setSeed(int(jdoubleToInt(this.n(1))));
                return true;
            }
        case "Noise::SetFrequency": {
                auto jo156 = this.state.noiseFrequencies; auto jo157 = jbox(this.s(2)); jo156.put(jo157, Double::valueOf(this.n(1)));
                return true;
            }
        case "Noise::SetOctaves": {
                auto jo158 = this.state.noiseOctaves; auto jo159 = jbox(this.s(2)); jo158.put(jo159, Integer::valueOf(Math::max(1, int(jdoubleToInt(this.n(1))))));
                return true;
            }
        case "Noise::SetPersistence": {
                auto jo160 = this.state.noisePersistence; auto jo161 = jbox(this.s(2)); jo160.put(jo161, Double::valueOf(this.n(1)));
                return true;
            }
        case "Noise::SetLacunarity": {
                auto jo162 = this.state.noiseLacunarity; auto jo163 = jbox(this.s(2)); jo162.put(jo163, Double::valueOf(this.n(1)));
                return true;
            }
        case "Checkpoints::SaveCheckpoint":
        case "Checkpoints::CheckpointExist":
        case "Checkpoints::LoadCheckpoint": {
                {
                    auto jo164 = this.p(1); this.collect(jo164, this.selection);
                    bool save = String::endsWith(this.type_GDInstruction, "::SaveCheckpoint");
                    bool exists = String::endsWith(this.type_GDInstruction, "::CheckpointExist");
                    if (this.selection.isEmpty()) {
                        return exists && this.inverted_GDInstruction;
                    }
                    string key = this.s((save ? 4 : (exists ? 2 : 3)));
                    string horizontal = "__Checkpoints.Position.X" + key;
                    string vertical = "__Checkpoints.Position.Y" + key;
                    if (save) {
                        double x = this.n(2);
                        double y = this.n(3);
                        bool selectedOwner = false;
                        { auto@ jeach25 = this.context; for (uint jindex25 = 0; jindex25 < jeach25.length(); jindex25++) {
                            GDGameLayer@ candidate = jeach25[jindex25];
                            if (this.selection.contains(candidate)) {
                                selectedOwner = true;
                                break;
                            }
                        } }
                        { Iterator@ jeach26 = this.selection.iterator(); while (jeach26.hasNext()) {
                            GDGameLayer@ owner = cast<GDGameLayer>(jeach26.next());
                            if (selectedOwner && owner !is this.sourceLayer(this.selection)) {
                                continue;
                            }
                            this.variables.set(owner.gdObject, horizontal, Double::valueOf(x));
                            this.variables.set(owner.gdObject, vertical, Double::valueOf(y));
                        } }
                        return true;
                    }
                    GDObject@ owner = this.sourceLayer(this.selection).gdObject;
                    bool present = this.variables.has(owner, horizontal) && this.variables.has(owner, vertical);
                    if (exists) {
                        return this.inverted_GDInstruction != present;
                    }
                    if (!present && (String::equalsIgnoreCase("yes", this.p(4)) || String::equalsIgnoreCase("true", this.p(4)))) {
                        return true;
                    }
                    int x = (present ? int(jdoubleToInt(this.numericVariable(owner, horizontal))) : 0);
                    int y = (present ? int(jdoubleToInt(this.numericVariable(owner, vertical))) : 0);
                    ArrayList@ targets = ArrayList().jinit_ArrayList();
                    this.collect(this.p(2), targets);
                    { Iterator@ jeach27 = targets.iterator(); while (jeach27.hasNext()) {
                        GDGameLayer@ target = cast<GDGameLayer>(jeach27.next());
                        target.setPosition(x, y, target.getZP());
                        target.updateGDObject(0);
                    } }
                    return true;
                }
            }
        case "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject": {
                {
                    GDExtensionObjectList@ copies = cast<GDExtensionObjectList>(this.namedObjects_GDInstruction.get(jbox(this.p(1))));
                    if (copies is null) {
                        return false;
                    }
                    auto jo165 = this.state; auto jo166 = int(jdoubleToInt(this.n(2))); auto jo167 = int(jdoubleToInt(this.n(3))); auto jo168 = this.n(4); auto jo169 = this.n(5); auto jo170 = this.n(6); auto jo171 = this.n(7); auto jo172 = this.s(8); auto jo173 = this.s(9); copies.createGrid(jo165, jo166, jo167, jo168, jo169, jo170, jo171, jo172, jo173, int(jdoubleToInt(this.n(10))));
                    return true;
                }
            }
        case "RectangularFloodFill::RectangularFloodFill": {
                {
                    if (int(this.floodTiles_GDInstruction.length()) == 0) {
                        return false;
                    }
                    auto jo174 = this.p(1); this.collect(jo174, this.selection);
                    { Iterator@ jeach28 = this.selection.iterator(); while (jeach28.hasNext()) {
                        GDGameLayer@ rectangle = cast<GDGameLayer>(jeach28.next());
                        auto jo175 = this.floodTiles_GDInstruction[0]; auto jo176 = this.state; auto jo177 = rectangle.gdObject; auto jo178 = this.n(3); auto jo179 = this.n(4); auto jo180 = this.s(5); jo175.fill(jo176, jo177, jo178, jo179, jo180, int(jdoubleToInt(this.n(6))));
                    } }
                    return true;
                }
            }
        case "ChatBubble::ChatBubble::DrawChatBubble":
        case "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag": {
                this.collect(name, this.selection);
                if (this.selection.isEmpty() || this.bubble_GDInstruction is GDChatBubble::NONE) {
                    return false;
                }
                auto jo181 = int(jdoubleToInt(this.n(2))); auto jo182 = int(jdoubleToInt(this.n(3))); auto jo183 = this.bubbleString(0); this.bubble_GDInstruction.update(jo181, jo182, jo183, this.bubbleString(1));
                return true;
            }
        case "SpriteMasking::Mask": {
                ArrayList@ masks = ArrayList().jinit_ArrayList();
                this.collect(this.p(2), masks);
                if (masks.isEmpty()) {
                    return false;
                }
                auto jo184 = this.p(1); this.collect(jo184, this.selection);
                { Iterator@ jeach29 = this.selection.iterator(); while (jeach29.hasNext()) {
                    GDGameLayer@ masked = cast<GDGameLayer>(jeach29.next());
                    masked.clipToSprite(cast<GDGameLayer>(masks.get(0)), this.maskAnchorX_GDInstruction, this.maskAnchorY_GDInstruction);
                } }
                return !this.selection.isEmpty();
            }
        case "SpriteMasking::MaskWithShapePainter": {
                ArrayList@ painters = ArrayList().jinit_ArrayList();
                this.collect(this.p(2), painters);
                if (painters.isEmpty()) {
                    return false;
                }
                auto jo185 = this.p(1); this.collect(jo185, this.selection);
                { Iterator@ jeach30 = this.selection.iterator(); while (jeach30.hasNext()) {
                    GDGameLayer@ masked = cast<GDGameLayer>(jeach30.next());
                    @masked.fieldMask = (cast<GDGameLayer>(painters.get(0))).field;
                } }
                return !this.selection.isEmpty();
            }
        case "CurvedMovement::CreatePathFromSvg": {
                auto jo186 = this.state.curves; auto jo187 = this.s(1); jo186.create(jo187, this.s(2));
                return true;
            }
        case "CurvedMovement::ScalePath": {
                auto jo188 = this.state.curves; auto jo189 = this.s(1); auto jo190 = this.n(2); jo188.scale(jo189, jo190, this.n(3));
                return true;
            }
        case "SetSceneVariableAsBoolean": {
                JObject@ beforeFlag = (this.variables.has(this.scene, name) ? this.variables.get(this.scene, name) : null);
                bool sceneFlag = this.flag(((cast<Number>(beforeFlag) !is null) ? (cast<Number>(beforeFlag)).doubleValue() != 0.0 : Boolean::TRUE.equals(beforeFlag)));
                if ((cast<Number>(beforeFlag) !is null)) {
                    this.variables.set(this.scene, name, Integer::valueOf((sceneFlag ? 1 : 0)));
                } else {
                    auto jo191 = this.scene; this.variables.set(jo191, name, Boolean::valueOf(sceneFlag));
                }
                return true;
            }
        case "SceneVariableAsBoolean": {
                JObject@ flagValue = this.variables.get(this.scene, name);
                bool actualFlag = ((cast<Number>(flagValue) !is null) ? (cast<Number>(flagValue)).doubleValue() != 0.0 : Boolean::TRUE.equals(flagValue));
                return this.inverted_GDInstruction != (actualFlag == Boolean::parseBoolean(this.p(1)));
            }
        case "ToggleSceneVariableAsBoolean":
                this.toggle(this.scene, name);
                return true;
        case "ToggleGlobalVariableAsBoolean":
                this.toggle(this.game, name);
                return true;
        case "PushNumber":
        case "SceneVariablePushNumber": {
                auto jo192 = ((this.type_GDInstruction == "PushNumber") ? this.owner(name) : (this.scene)); this.variables.resize(jo192, name, 0, this.n(1), true);
                return true;
            }
        case "GlobalVariablePushString":
        case "PushString": {
                auto jo193 = ((this.type_GDInstruction == "GlobalVariablePushString") ? (this.game) : this.owner(name)); this.variables.pushString(jo193, name, this.s(1));
                return true;
            }
        case "ArrayTools::AppendAll": {
                auto jo194 = this.scene; auto jo195 = this.p(1); this.variables.appendAll(jo194, jo195, this.p(2));
                return true;
            }
        case "ArrayTools::ObjectShuffle": {
                auto jo196 = this.p(1); this.collect(jo196, this.selection);
                { Iterator@ jeach31 = this.selection.iterator(); while (jeach31.hasNext()) {
                    GDGameLayer@ targetLayer = cast<GDGameLayer>(jeach31.next());
                    auto jo197 = targetLayer.gdObject; this.variables.reorder(jo197, this.p(2), true);
                } }
                return true;
            }
        case "ArrayTools::Shuffle":
        case "ArrayTools::Sort": {
                auto jo198 = this.scene; auto jo199 = this.p(1); this.variables.reorder(jo198, jo199, (this.type_GDInstruction == "ArrayTools::Shuffle"));
                return true;
            }
        case "VariableClearChildren":
        case "ClearVariableChildren": {
                JObject@ owner = this.owner(name);
                JObject@ children = this.variables.get(owner, name);
                if ((cast<JArrayRef>(children) !is null)) {
                    this.variables.set(owner, name, jboxRef(ref(@jnewArray2_String(0, 0))));
                } else if (children !is null && jclass_isArray(jClassName(children))) {
                    this.variables.set(owner, name, Array::newInstance(jclass_getComponentType(jClassName(children)), 0));
                } else if ((cast<HashMap>(children) !is null)) {
                    (cast<HashMap>(children)).clear();
                }
                return true;
            }
        case "SceneVariableRemoveAt":
        case "GlobalVariableRemoveAt": {
                auto jo200 = ((this.type_GDInstruction == "GlobalVariableRemoveAt") ? (this.game) : (this.scene)); this.variables.removeAt(jo200, name, int(jdoubleToInt(this.n(1))));
                return true;
            }
        case "SceneVariableChildCount":
                return this.inverted_GDInstruction != this.matches(this.variables.count(this.scene, name), 1);
        case "RemoveVariableAt": {
                auto jo201 = this.owner(name); this.variables.resize(jo201, name, int(jdoubleToInt(this.n(1))), 0, false);
                return true;
            }
        case "VariableRemoveChild": {
                auto jo202 = this.owner(name); this.variables.removeChild(jo202, name, this.s(1));
                return true;
            }
        case "VariableChildExists2": {
                auto jo203 = this.owner(name); return this.inverted_GDInstruction != this.variables.has(jo203, name + "." + this.s(1));
            }
        case "VariableChildCount":
                return this.inverted_GDInstruction != this.matches(this.variables.count(this.owner(name), name), 1);
        case "CompareArgumentAsNumber":
                return this.inverted_GDInstruction != this.matches(this.number(GDInstructionOperands::unquote(name)), 1);
        case "CopyVariableToArgument":
        case "CopyVariableToArgument2":
                return this.copyToArgument(name, this.structurePath(this.p(1)));
        case "CopyArgumentToVariable2": {
                string key = GDInstructionOperands::unquote(name);
                if (!this.arguments.containsKey(jbox(key))) {
                    return false;
                }
                string destination = this.structurePath(this.p(1));
                auto jo204 = this.owner(destination); this.variables.set(jo204, destination, GDInstruction::copyValue(this.arguments.get(jbox(key))));
                return true;
            }
        case "SendAsyncRequest": {
                auto jo205 = this.state; auto jo206 = this.s(0); auto jo207 = this.s(1); auto jo208 = this.s(2); auto jo209 = this.s(3); auto jo210 = this.p(4); jo205.request(jo206, jo207, jo208, jo209, jo210, this.p(5), array<GDNode@>(0));
                return true;
            }
        case "UnloadFile": {
                auto jo211 = this.state; jo211.unloadStorage(this.s(0));
                return true;
            }
        case "SpatialSound::SetSoundPosition": {
                auto jo212 = int(jdoubleToInt(this.n(1))); auto jo213 = this.n(2); auto jo214 = this.n(3); this.game.positionSound(jo212, jo213, jo214, this.n(4));
                return true;
            }
        case "SpatialSound::SetListenerPosition": {
                auto jo215 = this.n(0); auto jo216 = this.n(1); this.game.moveListener(jo215, jo216, this.n(2));
                return true;
            }
        case "GlobalVariableAsBoolean": {
                JObject@ globalFlag = this.variables.get(this.game, name);
                bool activeFlag = ((cast<Number>(globalFlag) !is null) ? (cast<Number>(globalFlag)).doubleValue() != 0.0 : Boolean::TRUE.equals(globalFlag));
                return this.inverted_GDInstruction != (activeFlag == Boolean::parseBoolean(this.p(1)));
            }
        case "SetGlobalVariableAsBoolean":
                this.variables.set(this.game, name, Boolean::valueOf(Boolean::parseBoolean(this.p(1))));
                return true;
        case "GlobalVolume":
                return this.inverted_GDInstruction != this.matches(this.game.masterVolume(), 1);
        case "Toolbar::SelectedTool": {
                auto jo217 = this.state.selectedTool; auto jo218 = String::compareTo(jo217, this.s(2)); return this.inverted_GDInstruction != GDInstructionOperands::compare(jo218, this.p(1), 0);
            }
        case "Toolbar::SetTool": {
                auto jo219 = this.state; jo219.selectedTool = this.s(2);
                auto jo220 = this.p(1); this.collect(jo220, this.selection);
                { Iterator@ jeach32 = this.selection.iterator(); while (jeach32.hasNext()) {
                    GDGameLayer@ button = cast<GDGameLayer>(jeach32.next());
                    auto jo221 = this.state; auto jo222 = this.state.selectedTool; jo221.setSwitch(button, (jo222 == jstr(this.variables.get(button.gdObject, "BuildingName"))));
                } }
                return true;
            }
        case "Toolbar::UpdateToolSelection": {
                auto jo223 = this.p(1); this.collect(jo223, this.selection);
                { Iterator@ jeach33 = this.selection.iterator(); while (jeach33.hasNext()) {
                    GDGameLayer@ button = cast<GDGameLayer>(jeach33.next());
                    if (this.state.justSwitched(button, true)) {
                        { Iterator@ jeach34 = this.selection.iterator(); while (jeach34.hasNext()) {
                            GDGameLayer@ otherButton = cast<GDGameLayer>(jeach34.next());
                            if (otherButton !is button) {
                                this.state.setSwitch(otherButton, false);
                            }
                        } }
                        break;
                    }
                } }
                this.state.selectedTool = "None";
                { Iterator@ jeach35 = this.selection.iterator(); while (jeach35.hasNext()) {
                    GDGameLayer@ button = cast<GDGameLayer>(jeach35.next());
                    if (this.state.checked(button)) {
                        auto jo224 = this.state; jo224.selectedTool = jstr(this.variables.get(button.gdObject, "BuildingName"));
                        break;
                    }
                } }
                return true;
            }
        case "SetGlobalVolume":
        case "ModGlobalVolume":
                this.game.setMasterVolume(this.adjusted(this.game.masterVolume(), 1));
                return true;
        case "SetSoundChannelPitch":
        case "SetSoundChannelVolume":
        case "SetMusicChannelVolume":
        case "ModVolumeMusicCanal":
        case "ModPitchMusicChannel":
        case "ModPlayingOffsetMusicChannel":
        case "ModPlayingOffsetSoundChannel":
                return this.adjustAudioChannel();
        case "SoundChannelPlayingOffset":
        case "MusicChannelPlayingOffset": {
                auto jo225 = ((("SoundChannelPlayingOffset" == this.type_GDInstruction) ? this.game.soundChannels : this.game.musicChannels)); GDGlobals_Channel@ playback = cast<GDGlobals_Channel>(jo225.get(Integer::valueOf(int(jdoubleToInt(this.n(1))))));
                return this.inverted_GDInstruction != this.matches((playback is null ? 0 : double(playback.player.getMediaTime()) / 1000000.0), 2);
            }
        case "SoundChannelPitch":
                return this.inverted_GDInstruction != this.matches(GDGlobals::pitch(cast<GDGlobals_Channel>(this.game.soundChannels.get(Integer::valueOf(int(jdoubleToInt(this.n(1))))))), 2);
        case "StopSoundChannel":
                this.game.stopSoundChannel(int(jdoubleToInt(this.n(1))));
                return true;
        case "StopMusicChannel":
                this.game.stopMusicChannel(int(jdoubleToInt(this.n(1))));
                return true;
        case "UnloadAllAudio":
                this.game.unloadAllAudio(this.channels_GDInstruction);
                return true;
        case "MusicPlaying":
                return this.inverted_GDInstruction != this.game.musicPlaying(int(jdoubleToInt(this.n(1))));
        case "MusicPaused":
                return this.inverted_GDInstruction != this.game.musicPaused(int(jdoubleToInt(this.n(1))));
        case "SoundChannelVolume": {
                {
                    GDGlobals_Channel@ channel = cast<GDGlobals_Channel>(this.game.soundChannels.get(Integer::valueOf(int(jdoubleToInt(this.n(1))))));
                    return this.inverted_GDInstruction != this.matches((channel is null ? 0 : double(channel.volume) + channel.volumeFraction), 2);
                }
            }
        case "MusicChannelVolume":
        case "MusicCanalVolume": {
                GDGlobals_Channel@ music = cast<GDGlobals_Channel>(this.game.musicChannels.get(Integer::valueOf(int(jdoubleToInt(this.n(1))))));
                return this.inverted_GDInstruction != this.matches((music is null ? 0 : double(music.volume) + music.volumeFraction), 2);
            }
        case "FileSystem::MakeDirectory":
        case "FileSystem.MakeDirectory": {
                {
                    bool created = GDDirectories::getInstance().makeDirectory(this.s(0));
                    if (!this.p(1).isEmpty()) {
                        auto jo226 = this.scene; this.variables.set(jo226, this.p(1), jbox((created ? GDDirectories::OK : GDDirectories::ERROR)));
                    }
                    return created;
                }
            }
        case "Screenshot::TakeScreenshot":
                GDScreenshot::getInstance().save(this.s(1));
                return true;
        case "ShowLayer":
        case "HideLayer": {
                auto jo227 = this.state; auto jo228 = this.s(1); jo227.setLayerVisible(jo228, (this.type_GDInstruction == "ShowLayer"));
                return true;
            }
        case "LayerVisible": {
                auto jo229 = this.state; return this.inverted_GDInstruction != jo229.layerVisible(this.s(1));
            }
        case "SetWindowTitle": {
                auto jo230 = ABToGBUtil::getInstance().abCanvas; jo230.setTitle(this.s(1));
                return true;
            }
        case "SetAdaptGameResolutionAtRuntime": {
                auto jo231 = ("yes" == this.p(1)) || ("oui" == this.p(1)) || Boolean::parseBoolean(this.p(1)); auto jo232 = (int(this.parameters_GDInstruction.length()) >= 4 ? int(jdoubleToInt(this.n(2))) : 0); this.util.setAdaptResolution(jo231, jo232, (int(this.parameters_GDInstruction.length()) >= 4 ? int(jdoubleToInt(this.n(3))) : 0));
                return true;
            }
        case "SetGameResolutionResizeMode":
                this.util.setResizeMode(this.s(1));
                return true;
        case "HideCursor":
        case "CacheSouris":
                GDPointer::getInstance().setVisible(false);
                return true;
        case "ShowCursor":
        case "MontreSouris":
                GDPointer::getInstance().setVisible(true);
                return true;
        case "IsMouseInsideCanvas":
                return this.inverted_GDInstruction != this.util.mouseInsideCanvas();
        case "CameraBorderLeft": {
                auto jo233 = this.state; return this.inverted_GDInstruction != this.matches(jo233.cameraLeft(this.s(1)), 3);
            }
        case "CameraBorderTop": {
                auto jo234 = this.state; return this.inverted_GDInstruction != this.matches(jo234.cameraTop(this.s(1)), 3);
            }
        case "CameraBorderRight": {
                auto jo235 = this.state; return this.inverted_GDInstruction != this.matches(jo235.cameraLeft(this.s(1)) + this.util.SceneWindowWidth(), 3);
            }
        case "CameraBorderBottom": {
                auto jo236 = this.state; return this.inverted_GDInstruction != this.matches(jo236.cameraTop(this.s(1)) + this.util.SceneWindowHeight(), 3);
            }
        case "CameraAngle": {
                auto jo237 = this.state.cameraAngles; auto jo238 = jbox(this.s(3)); return this.inverted_GDInstruction != this.matches((cast<JDouble>(jo237.getOrDefault(jo238, Double::valueOf(0.0)))).doubleValue(), 1);
            }
        case "SetCameraAngle":
        case "RotateCamera": {
                string angleLayer = this.s(3);
                double previousAngle = (cast<JDouble>(this.state.cameraAngles.getOrDefault(jbox(angleLayer), Double::valueOf(0.0)))).doubleValue();
                double angleValue = this.n(2);
                switch (this.p(1)) {
                case "+":
                        angleValue = previousAngle + angleValue;
                        break;
                case "-":
                        angleValue = previousAngle - angleValue;
                        break;
                case "*":
                        angleValue = previousAngle * angleValue;
                        break;
                case "/":
                        if (angleValue == 0.0) {
                            return false;
                        }
                        angleValue = (angleValue == 0 ? jdiv(angleValue, previousAngle) : previousAngle / angleValue);
                        break;
                case "=":
                case "":
                        break;
                default:
                        jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Camera rotation operator " + this.p(1)));
                }
                this.state.cameraAngles.put(jbox(angleLayer), Double::valueOf(angleValue));
                return true;
            }
        case "SetGameResolutionSize": {
                auto jo239 = int(jdoubleToInt(this.n(1))); this.util.setResolution(jo239, int(jdoubleToInt(this.n(2))));
                return true;
            }
        case "FollowObjectsWithCamera::FollowObjectsWithCamera":
        case "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera":
                return this.followGroup();
        case "CopyCameraSettings::CopyCameraSettings":
                return this.copyView();
        case "TravelToRandomPositions::TravelToRandomPositions":
                return this.travel(index, picked);
        case "Tween::TweenSceneVariableNumber3": {
                auto jo240 = this.state.tweens; auto jo241 = this.scene; auto jo242 = this.s(1); auto jo243 = this.structurePath(this.p(2)); auto jo244 = this.n(3); auto jo245 = this.s(4); auto jo246 = this.state.sceneTime(); jo240.startSceneVariable(jo241, this.variables, jo242, jo243, jo244, jo245, jo246, Math::round(1000.0 * this.n(5)));
                return true;
            }
        case "Tween::TweenCameraPosition": {
                auto jo247 = this.state.tweens; auto jo248 = this.state; auto jo249 = this.s(1); auto jo250 = this.s(4); auto jo251 = this.n(2) - double(this.util.SceneWindowWidth()) / 2.0; auto jo252 = this.n(3) - double(this.util.SceneWindowHeight()) / 2.0; auto jo253 = this.s(6); jo247.startCamera(jo248, jo249, jo250, jo251, jo252, jo253, Math::round(this.n(5)));
                return true;
            }
        case "ZoomCamera": {
                auto jo254 = this.state; auto jo255 = this.s(2); jo254.setCameraZoom(jo255, this.n(1));
                return true;
            }
        case "SetCameraCenterX":
                return this.moveCamera(true);
        case "SetCameraCenterY":
                return this.moveCamera(false);
        case "ClampCamera":
                this.clampCamera();
                return true;
        case "DragCameraWithPointer::DragCameraWithPointer":
                this.dragCamera();
                return true;
        case "PauseMusicChannel":
        case "ResumeMusicChannel":
        case "RePlaySoundCanal":
        case "PauseSoundCanal":
        case "FadeMusicVolume":
        case "FadeSoundVolume": {
                int channel = int(jdoubleToInt(this.n(1)));
                if (channel >= 0) {
                    auto jo256 = this.state; auto jo257 = this.type_GDInstruction; auto jo258 = int(jdoubleToInt(this.n(2))); jo256.channel(this.game, channel, jo257, jo258, this.n(3));
                }
                return true;
            }
        case "MouseX":
        case "CursorX": {
                auto jo259 = this.util.MouseX(); auto jo260 = this.state.cameraX; auto jo261 = jbox(this.s(3)); return this.inverted_GDInstruction != this.matches(jo259 + (cast<JInteger>(jo260.getOrDefault(jo261, Integer::valueOf(0)))).intValue(), 1);
            }
        case "MouseY":
        case "SourisY": {
                auto jo262 = this.util.MouseY(); auto jo263 = this.state.cameraY; auto jo264 = jbox(this.s(3)); return this.inverted_GDInstruction != this.matches(jo262 + (cast<JInteger>(jo263.getOrDefault(jo264, Integer::valueOf(0)))).intValue(), 1);
            }
        case "SoundPaused":
                return this.inverted_GDInstruction != this.game.soundPaused(int(jdoubleToInt(this.n(1))));
        case "SoundStopped":
                return this.inverted_GDInstruction != this.game.soundStopped(int(jdoubleToInt(this.n(1))));
        case "SoundPlaying": {
                int soundIndex = int(jdoubleToInt(this.n(1)));
                return this.inverted_GDInstruction != (!this.game.soundPaused(soundIndex) && !this.game.soundStopped(soundIndex));
            }
        case "VarScene": {
                if (String::contains(name, "[")) {
                    string reference = this.structurePath(name);
                    double left = (this.variables.has(this.scene, reference) ? (cast<Number>(this.variables.get(this.scene, reference))).doubleValue() : 0);
                    return this.inverted_GDInstruction != this.matches(left, 1);
                }
            }
        case "NumberVariable":
                return this.inverted_GDInstruction != this.matches(this.number(name), 1);
        case "StringVariable": {
                string stringField = (String::contains(name, "].") ? this.structurePath(name) : name);
                JObject@ stringOwner = this.owner(stringField);
                string currentText = (this.variables.has(stringOwner, stringField) ? this.variables.get(stringOwner, stringField).toString() : "");
                auto jo265 = String::compareTo(currentText, this.s(2)); return this.inverted_GDInstruction != GDInstructionOperands::compare(jo265, this.p(1), 0);
            }
        case "SetStringVariable": {
                auto jo266 = this.owner(name); auto jo267 = (String::contains(name, "].") ? this.structurePath(name) : name); this.variables.set(jo266, jo267, jbox(this.s(2)));
                return true;
            }
        case "JSONToVariableStructure2":
        case "JSONToGlobalVariableStructure": {
                string serialized = this.s(0);
                if (serialized.isEmpty()) {
                    return false;
                }
                JSONObject@ parsed = JSONObject().jinit_JSONObject(serialized);
                string destinationPath = this.p(1);
                JObject@ destinationOwner = ((this.type_GDInstruction == "JSONToVariableStructure2") ? (this.scene) : (this.game));
                if (this.variables.has(destinationOwner, destinationPath)) {
                    this.readStructure(this.variables.get(destinationOwner, destinationPath), parsed);
                } else {
                    this.variables.set(destinationOwner, destinationPath, this.jsonValue(parsed));
                }
                return true;
            }
        case "ModVarGlobalTxt": {
                string globalTextPath = this.structurePath(name);
                int fieldDot = String::indexOf(globalTextPath, uint16('.'));
                string rootField = (fieldDot > 0 ? String::substring(globalTextPath, 0, fieldDot) : globalTextPath);
                if (this.game.implicitStructureStrings.containsKey(jbox(globalTextPath)) || !this.variables.has(this.game, rootField)) {
                    this.game.implicitStructureStrings.put(jbox(globalTextPath), jbox(this.s(2)));
                    return true;
                }
                this.variables.set(this.game, globalTextPath, jbox(this.s(2)));
                return true;
            }
        case "ModVarGlobal":
                this.variables.set(this.game, name, Double::valueOf(this.adjusted(this.numericVariable(this.game, name), 1)));
                return true;
        case "ModVarSceneTxt": {
                string textPath = this.structurePath(name);
                string textPrefix = (("+" == this.p(1)) && this.variables.has(this.scene, textPath) ? jstr(this.variables.get(this.scene, textPath)) : "");
                auto jo268 = this.scene; this.variables.set(jo268, textPath, jbox(textPrefix + this.s(2)));
                return true;
            }
        case "ModVarScene": {
                string numericPath = this.structurePath(name);
                double next = this.n(2);
                bool accumulate = String::contains(this.p(2), "TimeDelta(") && (("+" == this.p(1)) || ("-" == this.p(1)));
                double stored = (("=" == this.p(1)) || !this.variables.has(this.scene, numericPath) ? 0 : (cast<Number>(this.variables.get(this.scene, numericPath))).doubleValue());
                double prior = (accumulate ? stored + (cast<JDouble>(this.state.sceneFractions.getOrDefault(jbox(numericPath), Double::valueOf(0.0)))).doubleValue() : stored);
                double result = 0.0;
                switch (this.p(1)) {
                case "+":
                        result = prior + next;
                        break;
                case "-":
                        result = prior - next;
                        break;
                case "*":
                        result = prior * next;
                        break;
                case "/":
                        result = (next == 0 ? jdiv(next, prior) : prior / next);
                        break;
                default:
                        result = next;
                }
                this.variables.set(this.scene, numericPath, Double::valueOf(result));
                if (String::contains(this.p(2), ".DraggableSliderControl::") || (("=" == this.p(1)) && (String::contains(this.p(2), "/") || String::contains(this.p(2), "ExtendedMath::")) && result != Math::rint(result))) {
                    this.state.sliderNumbers.put(jbox(numericPath), Double::valueOf(result));
                } else {
                    this.state.sliderNumbers.remove(jbox(numericPath));
                }
                if (accumulate) {
                    double written = (cast<Number>(this.variables.get(this.scene, numericPath))).doubleValue();
                    this.state.sceneFractions.put(jbox(numericPath), Double::valueOf(result - written));
                } else {
                    this.state.sceneFractions.remove(jbox(numericPath));
                }
                return true;
            }
        case "SetNumberVariable": {
                if (String::contains(name, "].") && String::indexOf(name, uint16('[')) > 0) {
                    string field = this.structurePath(name);
                    JObject@ root = this.owner(field);
                    double priorChildValue = (("=" == this.p(1)) ? 0 : this.numericVariable(root, field));
                    this.variables.set(root, field, Double::valueOf(this.adjusted(priorChildValue, 1)));
                    return true;
                }
                JObject@ jo269; JObject@ jo270; if ((String::contains(name, ".") && !String::startsWith(name, "this.") && (((@jo269 = this.owner(name)) is null || true) && this.variables.has(jo269, String::substring(name, 0, String::indexOf(name, uint16('.')))))) || (String::indexOf(name, uint16('[')) > 0 && String::endsWith(name, "]") && (((@jo270 = this.owner(name)) is null || true) && this.variables.has(jo270, String::substring(name, 0, String::indexOf(name, uint16('['))))))) {
                    string path = this.structurePath(name);
                    JObject@ variableOwner = this.owner(path);
                    double oldValue = (("=" == this.p(1)) ? 0 : this.numericVariable(variableOwner, path));
                    this.variables.set(variableOwner, path, Double::valueOf(this.adjusted(oldValue, 1)));
                    return true;
                }
                if (("=" == this.p(1)) && this.variables.has(this.owner(name), name)) {
                    auto jo271 = this.owner(name); this.variables.set(jo271, name, Double::valueOf(this.n(2)));
                    return true;
                }
                double previous = (cast<JDouble>(this.state.eventNumbers.getOrDefault(jbox(name), Double::valueOf(0.0)))).doubleValue();
                double operand = this.n(2);
                switch (this.p(1)) {
                case "+":
                        this.state.eventNumbers.put(jbox(name), Double::valueOf(previous + operand));
                        break;
                case "-":
                        this.state.eventNumbers.put(jbox(name), Double::valueOf(previous - operand));
                        break;
                case "*":
                        this.state.eventNumbers.put(jbox(name), Double::valueOf(previous * operand));
                        break;
                case "/":
                        this.state.eventNumbers.put(jbox(name), Double::valueOf((operand == 0 ? jdiv(operand, previous) : previous / operand)));
                        break;
                default:
                        this.state.eventNumbers.put(jbox(name), Double::valueOf(operand));
                }
                return true;
            }
        case "PinchGesture::IsPinching":
                return this.inverted_GDInstruction != this.state.pinching();
        case "TouchX":
        case "TouchY": {
                bool horizontal = (this.type_GDInstruction == "TouchX");
                GDInstructionState@ jo273; GDInstructionState@ jo274; auto jo272 = this.state; return this.inverted_GDInstruction != this.matches(jo272.touchCoordinate(int(jdoubleToInt(this.n(1))), horizontal) + ((horizontal ? (((@jo273 = this.state) is null || true) ? jo273.cameraLeft(this.s(4)) : jo273.cameraLeft(this.s(4))) : (((@jo274 = this.state) is null || true) ? jo274.cameraTop(this.s(4)) : jo274.cameraTop(this.s(4))))), 2);
            }
        case "HasTouchEnded": {
                auto jo275 = this.state; return this.inverted_GDInstruction != jo275.ended(int(jdoubleToInt(this.n(1))));
            }
        case "SystemInfo::HasTouchScreen": {
                TouchScreenFactory@ touchScreenFactory = TouchScreenFactory::getInstance();
                return this.inverted_GDInstruction != (touchScreenFactory.isTouch() && (!GDConfig::getInstance().isFingerControls() || touchScreenFactory.getTouchScreenType() !is TouchScreenTypesFactory::getInstance().NOTOUCH));
            }
        case "SystemInfo::IsPreview":
                return this.inverted_GDInstruction;
        case "AnyKeyReleased":
                return this.inverted_GDInstruction != this.state.anyKeyReleased();
        case "VoiceRecognition::StartListening": {
                auto jo276 = this.state.voiceRecognition; jo276.listen(this.s(1));
                return true;
            }
        case "VoiceRecognition::OnSuccess":
                return this.inverted_GDInstruction != this.state.voiceRecognition.success();
        case "VoiceRecognition::OnError":
                return this.inverted_GDInstruction != this.state.voiceRecognition.failed();
        case "Gamepads::C_Any_Button_pressed": {
                auto jo277 = this.state; return this.inverted_GDInstruction != jo277.buttonHeld(int(jdoubleToInt(this.n(1))), "");
            }
        case "Gamepads::C_Button_released": {
                auto jo278 = this.state; auto jo279 = int(jdoubleToInt(this.n(1))); return this.inverted_GDInstruction != jo278.buttonReleased(jo279, this.s(2));
            }
        case "SpriteMultitouchJoystick::StickForce":
        case "SpriteMultitouchJoystick::StickAngle": {
                auto jo280 = this.state; auto jo281 = int(jdoubleToInt(this.n(3))); auto jo282 = this.s(4); auto jo283 = jo280.touchStick(jo281, jo282, String::endsWith(this.type_GDInstruction, "StickAngle")); auto jo284 = this.p(1); return this.inverted_GDInstruction != GDInstructionOperands::compare(jo283, jo284, this.n(2));
            }
        case "Gamepads::StickForce": {
                auto jo285 = this.state; auto jo286 = int(jdoubleToInt(this.n(3))); auto jo287 = jo285.stick(jo286, this.s(4), false); auto jo288 = this.p(1); return this.inverted_GDInstruction != GDInstructionOperands::compare(jo287, jo288, this.n(2));
            }
        case "Gamepads::IsButtonJustPressed": {
                auto jo289 = this.state; auto jo290 = int(jdoubleToInt(this.n(1))); return this.inverted_GDInstruction != jo289.gamepadJustPressed(jo290, this.s(2));
            }
        case "Gamepads::C_any_button_released": {
                auto jo291 = this.state; return this.inverted_GDInstruction != jo291.anyGamepadButtonReleased(int(jdoubleToInt(this.n(1))));
            }
        case "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide": {
                auto jo292 = this.state; auto jo293 = String::equalsIgnoreCase("Left", this.s(2)); return this.inverted_GDInstruction != jo292.touchBeganOnSide(jo293, this.util.SceneWindowWidth());
            }
        case "Player::IsSteppingOnFloor": {
                {
                    int end = int(this.parameters_GDInstruction.length()) - 1;
                    int animationIndex = Integer::parseInt(this.p(end));
                    auto jo294 = this.p(1); this.collect(jo294, this.selection);
                    { Iterator@ jeach36 = this.selection.iterator(); while (jeach36.hasNext()) {
                        GDGameLayer@ player = cast<GDGameLayer>(jeach36.next());
                        string jo295; if (!this.state.platforms.grounded(player) || (((jo295 = this.p(animationIndex)) == jo295 || true) && !(jo295 == player.gdObject.getAnimationFromIndex(player.gdObject.animation)))) {
                            continue;
                        }
                        int frame = player.getIndexedAnimationInterface().getFrame();
                        for (int i = animationIndex + 1; i < end; i++) {
                            if (frame == Integer::parseInt(this.p(i))) {
                                return !this.inverted_GDInstruction;
                            }
                        }
                    } }
                    return this.inverted_GDInstruction;
                }
            }
        case "MousePointerLock::RequestPointerLock": {
                auto jo296 = this.util.MouseX(); this.state.relativePointer.request(jo296, this.util.MouseY());
                return true;
            }
        case "MousePointerLock::ExitPointerLock":
                this.state.relativePointer.exit();
                return true;
        case "MousePointerLock::isPointerActuallyLocked":
                return this.inverted_GDInstruction;
        case "MousePointerLock::isPointerLockUnavailable":
                return !this.inverted_GDInstruction;
        case "MousePointerLock::isPointerLocked":
        case "MousePointerLock::isEmulatingPointerLock":
                return this.inverted_GDInstruction != this.state.relativePointer.active();
        case "MousePointerLock::IsMoving": {
                auto jo297 = this.util.MouseX(); this.state.relativePointer.hover(jo297, this.util.MouseY());
                return this.inverted_GDInstruction != (this.state.relativePointer.dx != 0.0 || this.state.relativePointer.dy != 0.0);
            }
        case "MousePointerLock::MovementX":
        case "MousePointerLock::MovementY": {
                auto jo298 = this.util.MouseX(); this.state.relativePointer.hover(jo298, this.util.MouseY());
                return this.inverted_GDInstruction != this.matches((String::endsWith(this.type_GDInstruction, "MovementX") ? this.state.relativePointer.dx : this.state.relativePointer.dy), 1);
            }
        case "MousePointerLock::TouchSpeedFactor":
                return this.inverted_GDInstruction != this.matches(this.state.relativePointer.touchSpeed, 1);
        case "MousePointerLock::SetMovementX": {
                auto jo299 = this.state.relativePointer; jo299.dx = this.adjusted(this.state.relativePointer.dx, 1);
                return true;
            }
        case "MousePointerLock::SetMovementY": {
                auto jo300 = this.state.relativePointer; jo300.dy = this.adjusted(this.state.relativePointer.dy, 1);
                return true;
            }
        case "MousePointerLock::SetTouchSpeedFactor": {
                auto jo301 = this.state.relativePointer; jo301.touchSpeed = this.adjusted(this.state.relativePointer.touchSpeed, 1);
                return true;
            }
        case "CursorMovement::CursorIsMoving": {
                auto jo302 = this.util.MouseX(); return this.inverted_GDInstruction != this.state.cursorMoving(jo302, this.util.MouseY());
            }
        case "CursorMovement::CursorStayStill": {
                auto jo303 = this.state; auto jo304 = this.util.MouseX(); auto jo305 = this.util.MouseY(); return this.inverted_GDInstruction != jo303.cursorStill(jo304, jo305, this.n(1));
            }
        case "Gamepads::C_Controller_X_is_connected": {
                auto jo306 = this.state; return this.inverted_GDInstruction != !jo306.gamepadType(int(jdoubleToInt(this.n(1)))).isEmpty();
            }
        case "Gamepads::C_Controller_type": {
                {
                    double controllerPlayer = this.n(1);
                    string controllerType = this.s(2);
                    if (controllerPlayer < 1.0 || 5.0 < controllerPlayer || controllerPlayer != double(int(jdoubleToInt(controllerPlayer))) || controllerType.isEmpty()) {
                        return this.inverted_GDInstruction;
                    }
                    string controllerName = this.state.gamepadType(int(jdoubleToInt(controllerPlayer)));
                    int length = int(controllerType.length());
                    for (int offset = 0; offset <= int(controllerName.length()) - length; offset++) {
                        if (String::regionMatches(controllerName, true, offset, controllerType, 0, length)) {
                            return !this.inverted_GDInstruction;
                        }
                    }
                    return this.inverted_GDInstruction;
                }
            }
        case "Gamepads::C_Axis_pushed":
        case "SpriteMultitouchJoystick::IsDirectionPushed4Way": {
                auto jo307 = this.state; return this.inverted_GDInstruction != jo307.held(this.s(3));
            }
        case "Gamepads::C_Button_pressed": {
                if (this.state.gamepadCount() > 0) {
                    auto jo308 = this.state; auto jo309 = int(jdoubleToInt(this.n(1))); return this.inverted_GDInstruction != jo308.buttonHeld(jo309, this.s(2));
                }
                auto jo310 = this.state; return this.inverted_GDInstruction != jo310.held(this.s(2));
            }
        case "SpriteMultitouchJoystick::IsButtonPressed": {
                auto jo311 = this.state; return this.inverted_GDInstruction != jo311.held(this.s(2));
            }
        case "BackButton::onBackButtonPressed":
                return this.inverted_GDInstruction != this.state.justPressed("Escape");
        case "KeyFromTextPressed":
        case "KeyPressed": {
                auto jo312 = this.state; return this.inverted_GDInstruction != jo312.held(this.s(1));
            }
        case "DeviceVibration::StartVibration": {
                auto jo313 = this.state.vibration; jo313.start(int(jdoubleToInt(this.n(0))));
                return true;
            }
        case "DeviceVibration::StartVibrationPattern": {
                auto jo314 = this.state.vibration; jo314.startPattern(this.s(0));
                return true;
            }
        case "SaveState::SetVariableSaveConfiguration": {
                auto jo315 = this.state.saves; auto jo316 = this.p(1); auto jo317 = String::equalsIgnoreCase("yes", this.p(2)) || Boolean::parseBoolean(this.p(2)); jo315.configure(jo316, jo317, this.s(3));
                return true;
            }
        case "SaveState::SaveJustSucceeded":
        case "SaveState::SaveJustFailed":
        case "SaveState::LoadJustSucceeded":
        case "SaveState::LoadJustFailed": {
                auto jo318 = String::startsWith(this.type_GDInstruction, "SaveState::Save"); return this.inverted_GDInstruction != this.state.saves.completed(jo318, String::endsWith(this.type_GDInstruction, "Succeeded"), this.state.frameIndex());
            }
        case "SaveState::TimeSinceLastSave":
        case "SaveState::TimeSinceLastLoad":
                return this.inverted_GDInstruction != this.matches(this.state.saves.elapsed(String::endsWith(this.type_GDInstruction, "Save"), this.state.sceneTime()), 1);
        case "DeviceSensors::ActivateOrientationListener":
                this.state.listenForOrientation(true);
                return true;
        case "DeviceSensors::DeactivateOrientationListener":
                this.state.listenForOrientation(false);
                return true;
        case "DeviceSensors::OrientationSensorActive":
                return this.inverted_GDInstruction != this.state.orientationActive();
        case "DeviceVibration::StopVibration":
                this.state.vibration.stop();
                return true;
        case "ResetTimer": {
                auto jo319 = this.state; jo319.resetTimer(this.s(1));
                return true;
            }
        case "NoCollisionPoint":
        case "AnyCollisionPoint": {
                {
                    bool requireHit = (this.type_GDInstruction == "AnyCollisionPoint");
                    double pointX = this.n(1);
                    double pointY = this.n(2);
                    this.collect(name, this.selection);
                    { Iterator@ jeach37 = this.selection.iterator(); while (jeach37.hasNext()) {
                        GDGameLayer@ candidate = cast<GDGameLayer>(jeach37.next());
                        int jo320; if (!candidate.isDestroyed() && (((jo320 = int(Math::round(pointX + this.originX_GDInstruction * Math::abs(candidate.gdObject.scaleX)))) == jo320 || true) && this.state.platforms.contains(candidate, jo320, int(Math::round(pointY + this.originY_GDInstruction * Math::abs(candidate.gdObject.scaleY)))))) {
                            return this.inverted_GDInstruction != requireHit;
                        }
                    } }
                    return this.inverted_GDInstruction == requireHit;
                }
            }
        case "NoCursorOnVisibleObject":
        case "NoCursorOnObject":
        case "CursorOnAny": {
                bool matchRequired = (this.type_GDInstruction == "CursorOnAny");
                bool visibleOnly = (this.type_GDInstruction == "NoCursorOnVisibleObject");
                this.collect(name, this.selection);
                { Iterator@ jeach38 = this.selection.iterator(); while (jeach38.hasNext()) {
                    GDGameLayer@ candidate = cast<GDGameLayer>(jeach38.next());
                    if (visibleOnly && !candidate.isVisible()) {
                        continue;
                    }
                    int jo321; if (!candidate.isDestroyed() && (((jo321 = this.util.MouseX()) == jo321 || true) && this.state.overPointer(candidate, jo321, this.util.MouseY()))) {
                        return this.inverted_GDInstruction != matchRequired;
                    }
                } }
                return this.inverted_GDInstruction == matchRequired;
            }
        case "NoJoystickPressed":
        case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed": {
                this.collect(name, this.selection);
                bool joystickPressed = false;
                { Iterator@ jeach39 = this.selection.iterator(); while (jeach39.hasNext()) {
                    GDGameLayer@ joystick = cast<GDGameLayer>(jeach39.next());
                    if (this.state.pressing(joystick)) {
                        joystickPressed = true;
                        break;
                    }
                } }
                return this.inverted_GDInstruction != ((("NoJoystickPressed" == this.type_GDInstruction) ? !joystickPressed : joystickPressed));
            }
        case "MouseButtonFromTextPressed":
        case "SourisBouton":
        case "MouseButtonPressed": {
                auto jo322 = this.state; return this.inverted_GDInstruction != jo322.pointerDown(this.s(1));
            }
        case "SwipeGesture::EnableSwipeDetection": {
                auto jo323 = this.state.swipe; jo323.enabled = Boolean::parseBoolean(this.p(1));
                if (!this.state.swipe.enabled) {
                    this.state.swipe.active = false;
                }
                return true;
            }
        case "SwipeGesture::SetLayer": {
                auto jo324 = this.state.swipe; jo324.layer = this.s(2);
                return true;
            }
        case "SwipeGesture::DrawSwipe": {
                auto jo325 = this.p(1); this.collect(jo325, this.selection);
                if (this.state.swipe.active) {
                    { Iterator@ jeach40 = this.selection.iterator(); while (jeach40.hasNext()) {
                        GDGameLayer@ painter = cast<GDGameLayer>(jeach40.next());
                        if ((cast<GDPrimitiveDrawing>(painter.primitiveDrawing) !is null)) {
                            GDInstructionState_Swipe@ swipe = this.state.swipe;
                            auto jo326 = swipe.x - painter.getXP(); auto jo327 = swipe.y - painter.getYP(); auto jo328 = swipe.lastX - painter.getXP(); auto jo329 = swipe.lastY - painter.getYP(); (cast<GDPrimitiveDrawing>(painter.primitiveDrawing)).draw(false, jo326, jo327, jo328, jo329, int(jdoubleToInt(this.n(2))));
                        }
                    } }
                }
                return true;
            }
        case "SwipeGesture::IsSwipeInProgress":
                return this.inverted_GDInstruction != this.state.swipe.active;
        case "SwipeGesture::HasSwipeJustEnded":
                return this.inverted_GDInstruction != (this.state.frameIndex() == this.state.swipe.endFrame);
        case "SwipeGesture::SwipeDirection_4way": {
                auto jo330 = this.state.swipe; return this.inverted_GDInstruction != jo330.direction(this.s(1));
            }
        case "SwipeGesture::Distance":
        case "SwipeGesture::Duration":
                return this.inverted_GDInstruction != this.matches(this.state.swipe.value(this.type_GDInstruction, this.state.sceneTime()), 1);
        case "AnyKeyPressed":
                return this.inverted_GDInstruction != this.state.anyKeyPressed();
        case "NbObjet":
                return this.inverted_GDInstruction != this.matches(this.countInstances(name, int(this.instanceFilters.length()) > 0), 1);
        case "KeyReleased": {
                auto jo331 = this.state; return this.inverted_GDInstruction != jo331.justReleased(this.s(1));
            }
        case "MouseButtonReleased": {
                auto jo332 = this.state; return this.inverted_GDInstruction != jo332.pointerReleased(this.s(1));
            }
        case "Physics2::GravityY":
                this.state.physics().changeGravityY(this);
                return true;
        case "Physics2::PrismaticJointLimitsEnabled":
        case "Physics2::PrismaticJointMotorEnabled":
        case "Physics2::RevoluteJointLimitsEnabled":
        case "Physics2::RevoluteJointMotorEnabled":
        case "Physics2::WheelJointMotorEnabled": {
                auto jo333 = this.state.physics(); auto jo334 = String::substring(this.type_GDInstruction, int("Physics2::".length())); return this.inverted_GDInstruction != (jo333.jointValue(jo334, int(jdoubleToInt(this.n(2)))) != 0.0);
            }
        case "Physics2::DistanceJointDampingRatio":
        case "Physics2::DistanceJointFrequency":
        case "Physics2::DistanceJointLength":
        case "Physics2::EnablePrismaticJointLimits":
        case "Physics2::EnablePrismaticJointMotor":
        case "Physics2::EnableRevoluteJointMotor":
        case "Physics2::EnableWheelJointMotor":
        case "Physics2::FrictionJointMaxForce":
        case "Physics2::FrictionJointMaxTorque":
        case "Physics2::GearJointRatio":
        case "Physics2::MotorJointAngularOffset":
        case "Physics2::MotorJointCorrectionFactor":
        case "Physics2::MotorJointMaxForce":
        case "Physics2::MotorJointMaxTorque":
        case "Physics2::MotorJointOffset":
        case "Physics2::MouseJointDampingRatio":
        case "Physics2::MouseJointFrequency":
        case "Physics2::MouseJointMaxForce":
        case "Physics2::PrismaticJointLimits":
        case "Physics2::PrismaticJointMaxMotorForce":
        case "Physics2::PrismaticJointMotorSpeed":
        case "Physics2::RevoluteJointLimits":
        case "Physics2::RevoluteJointMaxMotorTorque":
        case "Physics2::RopeJointMaxLength":
        case "Physics2::WeldJointDampingRatio":
        case "Physics2::WeldJointFrequency":
        case "Physics2::WheelJointDampingRatio":
        case "Physics2::WheelJointFrequency":
        case "Physics2::RevoluteJointMotorSpeed":
        case "Physics2::EnableRevoluteJointLimits":
        case "Physics2::WheelJointMaxMotorTorque":
        case "Physics2::WheelJointMotorSpeed":
                this.state.physics().adjustJoint(this.type_GDInstruction, this);
                return true;
        case "Physics2::Gravity": {
                auto jo335 = this.state.physics(); auto jo336 = this.n(2); jo335.gravity(jo336, this.n(3));
                return true;
            }
        case "Physics2::TimeScale": {
                auto jo337 = this.state.physics(); jo337.timeScale(this.n(2));
                return true;
            }
        case "Physics2::JointReactionForce": {
                auto jo338 = this.state.physics(); return this.inverted_GDInstruction != this.matches(jo338.reactionForce(int(jdoubleToInt(this.n(2)))), 3);
            }
        case "Physics2::MouseJointTarget": {
                auto jo339 = this.state.physics(); auto jo340 = int(jdoubleToInt(this.n(2))); auto jo341 = this.n(3); jo339.target(jo340, jo341, this.n(4));
                return true;
            }
        case "Physics2::Remove joint": {
                auto jo342 = this.state.physics(); jo342.remove(int(jdoubleToInt(this.n(2))));
                return true;
            }
        case "HasAnyTouchOrMouseStarted":
        case "HasAnyTouchStarted":
                return this.inverted_GDInstruction != this.state.touchStarted;
        case "KeyFromTextJustPressed": {
                auto jo343 = this.state; return this.inverted_GDInstruction != jo343.justPressed(this.s(1));
            }
        case "SetBooleanVariable": {
                if (String::contains(name, ".")) {
                    JObject@ booleanOwner = this.owner(name);
                    bool current = this.variables.has(booleanOwner, name) && Boolean::TRUE.equals(this.variables.get(booleanOwner, name));
                    this.variables.set(booleanOwner, name, Boolean::valueOf(this.flag(current)));
                    return true;
                }
                auto jo344 = this.state.eventNumbers; jo344.put(jbox(name), Double::valueOf((this.flag((cast<JDouble>(this.state.eventNumbers.getOrDefault(jbox(name), Double::valueOf(0.0)))).doubleValue() != 0.0) ? 1.0 : 0.0)));
                return true;
            }
        case "BooleanVariable": {
                if (String::contains(name, ".")) {
                    JObject@ booleanOwner = this.owner(name);
                    bool current = this.variables.has(booleanOwner, name) && Boolean::TRUE.equals(this.variables.get(booleanOwner, name));
                    return this.inverted_GDInstruction != (current == Boolean::parseBoolean(this.p(1)));
                }
                return this.inverted_GDInstruction != (((cast<JDouble>(this.state.eventNumbers.getOrDefault(jbox(name), Double::valueOf(0.0)))).doubleValue() != 0.0) == Boolean::parseBoolean(this.p(1)));
            }
        case "VarGlobalTxt": {
                {
                    string variable = this.structurePath(name);
                    string value = (this.variables.has(this.game, variable) ? jstr(this.variables.get(this.game, variable)) : (jstringOf(this.game.implicitStructureStrings.getOrDefault(jbox(variable), jbox("")))));
                    auto jo345 = String::compareTo(value, this.s(2)); return this.inverted_GDInstruction != GDInstructionOperands::compare(jo345, this.p(1), 0);
                }
            }
        case "BuiltinCommonInstructions::CompareStrings": {
                if (String::endsWith(name, ".ObjectName()") && this.state.hasPointerInput()) {
                    this.collect(String::substring(name, 0, int(name.length()) - int(".ObjectName()".length())), this.selection);
                    { Iterator@ jeach41 = this.selection.iterator(); while (jeach41.hasNext()) {
                        GDGameLayer@ candidate = cast<GDGameLayer>(jeach41.next());
                        string jo346; JUnknownTemporaryType jo347; if ((this.state.pressing(candidate) || this.state.clicked(candidate)) && (((jo346 = candidate.gdObject.name) == jo346 || true) && ((jo347 = String::compareTo(jo346, this.s(2))) == jo347 || true) && GDInstructionOperands::compare(jo347, this.p(1), 0))) {
                            return !this.inverted_GDInstruction;
                        }
                    } }
                    return this.inverted_GDInstruction;
                }
                auto jo348 = this.s(0); auto jo349 = String::compareTo(jo348, this.s(2)); return this.inverted_GDInstruction != GDInstructionOperands::compare(jo349, this.p(1), 0);
            }
        case "TimerPaused": {
                auto jo350 = this.state; return this.inverted_GDInstruction != jo350.timerPaused(this.s(1));
            }
        case "PauseTimer": {
                auto jo351 = this.state; jo351.pauseTimer(this.s(1), true);
                return true;
            }
        case "UnPauseTimer": {
                auto jo352 = this.state; jo352.pauseTimer(this.s(1), false);
                return true;
            }
        case "RepeatEveryXSeconds::Repeat": {
                auto jo353 = this.state; auto jo354 = this.s(1); return this.inverted_GDInstruction != jo353.repeatEvery(jo354, this.n(2));
            }
        case "Timer": {
                auto jo355 = this.state; return this.inverted_GDInstruction != (jo355.timerSeconds(this.s(2)) >= this.n(1));
            }
        case "KeyFromTextReleased": {
                auto jo356 = this.state; return this.inverted_GDInstruction != jo356.justReleased(this.s(1));
            }
        case "CompareTimer": {
                auto jo357 = this.state; return this.inverted_GDInstruction != this.matches(jo357.timerSeconds(this.s(1)), 2);
            }
        case "Inventories::HasItem": {
                string item = this.s(2);
                string itemCount = "Inventories." + this.s(1) + "." + item + ".Count";
                return this.inverted_GDInstruction != (!item.isEmpty() && this.variables.has(this.scene, itemCount) && 0.0 < (cast<Number>(this.variables.get(this.scene, itemCount))).doubleValue());
            }
        case "Inventories::AddItem":
        case "Inventories::RemoveItem": {
                auto jo358 = (cast<GDNode>(this.behaviorExpressions_GDInstruction.get(jbox(this.type_GDInstruction)))); return jo358.processExtensionParams(array<JObject@> = {jbox(""), jbox(this.s(1)), jbox(this.s(2))}, array<int>(3), array<int64>(3), array<float>(3));
            }
        case "Sticker::IsStuck":
        case "Sticker::Sticker::IsStuck": {
                {
                    int first = ((this.type_GDInstruction == "Sticker::IsStuck") ? 1 : 0);
                    auto jo359 = this.p(first); this.collect(jo359, this.selection);
                    ArrayList@ parents = ArrayList().jinit_ArrayList();
                    this.collect(this.p(first + 2), parents);
                    if (this.resultNode_GDInstruction >= 0) {
                        GDInstanceSelection@ matches = this.state.picks(this.resultNode_GDInstruction);
                        matches.reset();
                        bool found = false;
                        { Iterator@ jeach42 = this.selection.iterator(); while (jeach42.hasNext()) {
                            GDGameLayer@ child = cast<GDGameLayer>(jeach42.next());
                            matches.consider(child);
                            bool attached = false;
                            { Iterator@ jeach43 = parents.iterator(); while (jeach43.hasNext()) {
                                GDGameLayer@ parent = cast<GDGameLayer>(jeach43.next());
                                if (this.state.attached(child, parent)) {
                                    attached = true;
                                    break;
                                }
                            } }
                            if (attached != this.inverted_GDInstruction) {
                                matches.include(child);
                                found = true;
                            }
                        } }
                        return found;
                    }
                    { Iterator@ jeach44 = this.selection.iterator(); while (jeach44.hasNext()) {
                        GDGameLayer@ child = cast<GDGameLayer>(jeach44.next());
                        { Iterator@ jeach45 = parents.iterator(); while (jeach45.hasNext()) {
                            GDGameLayer@ parent = cast<GDGameLayer>(jeach45.next());
                            if (this.state.attached(child, parent)) {
                                return !this.inverted_GDInstruction;
                            }
                        } }
                    } }
                    return this.inverted_GDInstruction;
                }
            }
        case "Distance": {
                if (this.distanceTargets_GDInstruction) {
                    return this.selectDistanceTargets();
                }
                if (this.resultNode_GDInstruction >= 0) {
                    return this.objects(name, index, picked);
                }
                this.collect(name, this.selection);
                ArrayList@ destinationsForDistance = ArrayList().jinit_ArrayList();
                this.collect(this.p(1), destinationsForDistance);
                double distanceLimit = this.n(2);
                { Iterator@ jeach46 = this.selection.iterator(); while (jeach46.hasNext()) {
                    GDGameLayer@ from = cast<GDGameLayer>(jeach46.next());
                    if (from.isDestroyed()) {
                        continue;
                    }
                    { Iterator@ jeach47 = destinationsForDistance.iterator(); while (jeach47.hasNext()) {
                        GDGameLayer@ to = cast<GDGameLayer>(jeach47.next());
                        if (from is to || to.isDestroyed()) {
                            continue;
                        }
                        double dx = double(to.gdObject.CenterX() - from.gdObject.CenterX());
                        double dy = double(to.gdObject.CenterY() - from.gdObject.CenterY());
                        if (this.inverted_GDInstruction != (Math::sqrt(dx * dx + dy * dy) < distanceLimit)) {
                            this.pick(picked, from);
                            return true;
                        }
                    } }
                } }
                return false;
            }
        case "LinkTools::LinkPathFinding::MoveTo":
        case "LinkTools::LinkPathFinding::ForgetPath":
        case "LinkTools::LinkPathFinding::HasReachedNode":
        case "LinkTools::LinkPathFinding::HasReachedDestination":
        case "LinkTools::LinkPathFinding::IsMoving":
                return this.inverted_GDInstruction != GDLinkedGrid::pathAction(this, String::substring(this.type_GDInstruction, String::lastIndexOf(this.type_GDInstruction, "::") + 2));
        case "LinkTools::CanReach":
                return this.canReach(picked);
        case "LinkTools::CanReachWithMaxWeight":
        case "LinkTools::CanReachWithMaxLength":
                return this.inverted_GDInstruction != GDLinkedGrid::reach(this, this.resultNode_GDInstruction, (this.type_GDInstruction == "LinkTools::CanReachWithMaxWeight"));
        case "Isometry::SnapObjectToIsometricVirtualGrid":
                return GDLinkedGrid::snap(this);
        case "LinkTools::LinkIsometricRectangularNeighbors":
                return GDLinkedGrid::linkIsometric(this);
        case "MinesweeperFunctions::CalculateGridNeighbors":
                return this.calculateGridNeighbors();
        case "LinkTools::LinkHexagonalNeighbors":
                return this.linkHexagonalNeighbors(picked);
        case "LinkedObjects::PickObjectsLinkedTo": {
                auto jo360 = this.p(1); this.collect(jo360, this.selection);
                ArrayList@ sources = ArrayList().jinit_ArrayList();
                this.collect(this.p(2), sources);
                if (!sources.isEmpty() && int(picked.length()) > 0) {
                    GDGameLayer@ source = this.sourceLayer(sources);
                    sources.clear();
                    sources.add(source);
                }
                GDInstanceSelection@ linked = this.state.picks(this.resultNode_GDInstruction);
                linked.reset();
                bool foundLink = false;
                { Iterator@ jeach48 = this.selection.iterator(); while (jeach48.hasNext()) {
                    GDGameLayer@ candidate = cast<GDGameLayer>(jeach48.next());
                    linked.consider(candidate);
                    { Iterator@ jeach49 = sources.iterator(); while (jeach49.hasNext()) {
                        GDGameLayer@ source = cast<GDGameLayer>(jeach49.next());
                        if (candidate.linkedGDGameLayerList.contains(source) || source.linkedGDGameLayerList.contains(candidate)) {
                            linked.include(candidate);
                            if (!foundLink) {
                                this.pick(picked, candidate);
                            }
                            foundLink = true;
                            break;
                        }
                    } }
                } }
                return this.inverted_GDInstruction != foundLink;
            }
        case "LinkedObjects::RemoveLinkBetween": {
                auto jo361 = this.p(1); this.collect(jo361, this.selection);
                ArrayList@ linkedPartners = ArrayList().jinit_ArrayList();
                this.collect(this.p(2), linkedPartners);
                { Iterator@ jeach50 = this.selection.iterator(); while (jeach50.hasNext()) {
                    GDGameLayer@ source = cast<GDGameLayer>(jeach50.next());
                    { Iterator@ jeach51 = linkedPartners.iterator(); while (jeach51.hasNext()) {
                        GDGameLayer@ partner = cast<GDGameLayer>(jeach51.next());
                        source.linkedGDGameLayerList.remove(partner);
                        partner.linkedGDGameLayerList.remove(source);
                    } }
                } }
                return true;
            }
        case "LinkedObjects::RemoveAllLinksOf": {
                auto jo362 = this.p(1); this.collect(jo362, this.selection);
                { auto@ jeach52 = picked; for (uint jindex52 = 0; jindex52 < jeach52.length(); jindex52++) {
                    GDGameLayer@ selectedOwner = jeach52[jindex52];
                    if (selectedOwner !is null && this.selection.contains(selectedOwner)) {
                        this.selection.clear();
                        this.selection.add(selectedOwner);
                        break;
                    }
                } }
                { Iterator@ jeach53 = this.selection.iterator(); while (jeach53.hasNext()) {
                    GDGameLayer@ linkedOwner = cast<GDGameLayer>(jeach53.next());
                    GDInstruction::unlinkAll(linkedOwner);
                } }
                return true;
            }
        case "RectangleMovement::MoveToNearestCorner":
        case "RectangleMovement::MoveAlongBorderOfObject":
                return this.followRectangleBorder(picked);
        case "LinkedObjects::LinkObjects": {
                auto jo363 = this.p(1); this.collect(jo363, this.selection);
                if (this.createdOrbitTarget_GDInstruction && this.selection.size() > 1) {
                    this.selection.subList(0, this.selection.size() - 1).clear();
                }
                ArrayList@ partners = ArrayList().jinit_ArrayList();
                this.collect(this.p(2), partners);
                if (int(this.instanceFilters.length()) > 0 && int(picked.length()) == 1) {
                    GDInstruction::restrictLinkSource(this.selection, picked[0]);
                    GDInstruction::restrictLinkSource(partners, picked[0]);
                }
                if (this.nearestNode >= 0 && this.state.nearestByNode.containsKey(Integer::valueOf(this.nearestNode))) {
                    GDGameLayer@ nearest = cast<GDGameLayer>(this.state.nearestByNode.get(Integer::valueOf(this.nearestNode)));
                    if (this.selection.contains(nearest)) {
                        this.selection.clear();
                        this.selection.add(nearest);
                    }
                    if (partners.contains(nearest)) {
                        partners.clear();
                        partners.add(nearest);
                    }
                }
                { Iterator@ jeach54 = this.selection.iterator(); while (jeach54.hasNext()) {
                    GDGameLayer@ first = cast<GDGameLayer>(jeach54.next());
                    { Iterator@ jeach55 = partners.iterator(); while (jeach55.hasNext()) {
                        GDGameLayer@ second = cast<GDGameLayer>(jeach55.next());
                        GDInstruction::link(first, second);
                    } }
                } }
                return true;
            }
        case "CharacterMovement::ChooseAnimationDirection":
                return this.objects(this.p(1), index, picked);
        case "PickRandomInstance":
        case "AjoutHasard":
                return this.objects((this.p(1).isEmpty() ? name : this.p(1)), index, picked);
        case "ObjectStack::Contains":
        case "ObjectStack::ContainsAt":
        case "ObjectStack::HasOnTop":
        case "ObjectStack::ContainsBetween":
                return this.objects(this.p(3), index, picked);
        case "SnapToGrid::SnapObjectToVirtualGrid":
                return this.objects(this.p(1), index, picked);
        case "AjoutObjConcern":
        case "PickAllInstances": {
                auto jo364 = (this.p(1).isEmpty() ? name : this.p(1)); this.collect(jo364, this.selection);
                return !this.inverted_GDInstruction;
            }
        case "Raycaster3D::RaycastFromCameraCenter":
                return this.inverted_GDInstruction != this.castViewRay(picked);
        case "SceneInstancesCount":
                return this.inverted_GDInstruction != this.matches(this.countInstances(this.p(1), false), 2);
        case "BuiltinCommonInstructions::CompareNumbers":
        case "Egal":
                return this.inverted_GDInstruction != this.matches(this.n(0), 1);
        case "RenderToSprite::RenderObject": {
                {
                    auto jo365 = this.p(1); this.collect(jo365, this.selection);
                    if (this.selection.isEmpty()) {
                        return false;
                    }
                    ArrayList@ sprites = ArrayList().jinit_ArrayList();
                    this.collect(this.p(2), sprites);
                    if (sprites.isEmpty()) {
                        return false;
                    }
                    GDGameLayer@ target = (this.createdOrbitTarget_GDInstruction ? (cast<GDGameLayer>(sprites.get(sprites.size() - 1))) : this.sourceLayer(sprites));
                    auto jo366 = this.state; return jo366.renderStroke(this.sourceLayer(this.selection), target);
                }
            }
        case "AllBinaryProject::Show": {
                {
                    auto jo367 = this.p(1); this.collect(jo367, this.selection);
                    if (this.selection.isEmpty()) {
                        return true;
                    }
                    GDGameLayer@ canvas = this.pickedViewLayer();
                    if (canvas.renderView is GDRenderView::EMPTY) {
                        @canvas.renderView = GDRenderView().jinit_GDRenderView();
                    }
                    auto jo368 = canvas.renderView; auto jo369 = this.s(2); auto jo370 = int(jdoubleToInt(this.n(3))); jo368.showProject(jo369, jo370, int(jdoubleToInt(this.n(4))));
                    return true;
                }
            }
        case "RenderToSprite::RenderScene": {
                {
                    auto jo371 = this.p(1); this.collect(jo371, this.selection);
                    if (this.selection.isEmpty()) {
                        return true;
                    }
                    GDGameLayer@ target = this.pickedViewLayer();
                    if (target.renderView is GDRenderView::EMPTY) {
                        @target.renderView = GDRenderView().jinit_GDRenderView();
                    }
                    auto jo372 = target.renderView; auto jo373 = this.state.layerManager; auto jo374 = this.state.cameraLeft(""); auto jo375 = this.state.cameraTop(""); auto jo376 = this.util.SceneWindowWidth(); auto jo377 = this.util.SceneWindowHeight(); jo372.capture(jo373, jo374, jo375, jo376, jo377, this.p(2));
                    return true;
                }
            }
        case "FixCamera": {
                {
                    auto jo378 = this.p(1); this.collect(jo378, this.selection);
                    if (this.selection.isEmpty()) {
                        return true;
                    }
                    GDObject@ focus = this.pickedViewLayer().gdObject;
                    string camera = this.s(6);
                    int width = this.util.SceneWindowWidth();
                    int height = this.util.SceneWindowHeight();
                    auto jo379 = int(jdoubleToInt(this.n(2))); auto jo380 = int(jdoubleToInt(this.n(4))) - width; int left = Math::max(jo379, Math::min(jo380, focus.X() + (focus.width - width) / 2));
                    auto jo381 = int(jdoubleToInt(this.n(3))); auto jo382 = int(jdoubleToInt(this.n(5))) - height; int top = Math::max(jo381, Math::min(jo382, focus.Y() + (focus.height - height) / 2));
                    this.state.centerWorldView(camera, left, top);
                    return true;
                }
            }
        case "CentreCamera":
        case "CenterCameraOnObject": {
                auto jo383 = this.p(1); this.collect(jo383, this.selection);
                if (!this.selection.isEmpty()) {
                    GDObject@ focus = (cast<GDGameLayer>(this.selection.get(0))).gdObject;
                    string camera = this.s(3);
                    int left = focus.X() + focus.width / 2 - this.util.SceneWindowWidth() / 2;
                    int top = focus.Y() + focus.height / 2 - this.util.SceneWindowHeight() / 2;
                    if (this.roomView_GDInstruction) {
                        this.state.centerWorldView(camera, left, top);
                        return true;
                    }
                    JUnknownTemporaryType jo384; bool physicsTarget = this.state.hasPhysics() && (((jo384 = this.state.physics()) == jo384 || true) && jo384.hasAnchor(cast<GDGameLayer>(this.selection.get(0)), "Center"));
                    if (physicsTarget && (String::equalsIgnoreCase("yes", this.p(2)) || String::equalsIgnoreCase("true", this.p(2)))) {
                        auto jo385 = this.state.physics(); jo385.followCamera(camera, cast<GDGameLayer>(this.selection.get(0)));
                    }
                    if (this.state.usesGroupCamera(camera) || this.state.platforms.hasBodies() || this.state.topDown.usesGrid(cast<GDGameLayer>(this.selection.get(0))) || this.state.hasPhysics()) {
                        this.state.centerWorldView(camera, left, top);
                    } else {
                        this.setCameraOrigin(camera, this.state.cameraLeft(camera) + left, this.state.cameraTop(camera) + top);
                    }
                }
                return true;
            }
        case "SceneJustResumed":
                return this.inverted_GDInstruction != this.state.resumed;
        case "WithThreeJS::Rotate3DCameraLikeHead": {
                int sign = (("-" == this.p(1)) ? -1 : 1);
                if (("=" == this.p(1))) {
                    this.state.cameraPitch = 0.0;
                    this.state.cameraYaw = 0.0;
                }
                if (!this.p(2).isEmpty()) {
                    auto jo386 = this.state; auto jo387 = jo386.cameraPitch; jo386.cameraPitch = jo387 + (double(sign) * this.n(2));
                }
                if (!this.p(3).isEmpty()) {
                    auto jo388 = this.state; auto jo389 = jo388.cameraYaw; jo388.cameraYaw = jo389 + (double(sign) * this.n(3));
                }
                return true;
            }
        case "ChangeTimeScale": {
                double scale = this.n(1);
                if (0.0 <= scale && Double::isFinite(scale)) {
                    this.state.timeScale = scale;
                }
                return true;
            }
        case "ChangeLayerTimeScale": {
                double layerScale = this.n(2);
                if (0.0 <= layerScale && Double::isFinite(layerScale)) {
                    auto jo390 = this.state.layerTimeScale; auto jo391 = jbox(this.s(1)); jo390.put(jo391, Double::valueOf(layerScale));
                }
                return true;
            }
        case "TimeScale":
                return this.inverted_GDInstruction != this.matches(this.state.timeScale, 1);
        case "CameraCenterX": {
                auto jo392 = this.state; return this.inverted_GDInstruction != this.matches(double(jo392.cameraLeft(this.s(3))) + double(this.util.SceneWindowWidth()) / 2.0, 1);
            }
        case "CameraCenterY": {
                auto jo393 = this.state; return this.inverted_GDInstruction != this.matches(double(jo393.cameraTop(this.s(3))) + double(this.util.SceneWindowHeight()) / 2.0, 1);
            }
        case "LayerTimeScale": {
                auto jo394 = this.state.layerTimeScale; auto jo395 = jbox(this.s(1)); return this.inverted_GDInstruction != this.matches((cast<JDouble>(jo394.getOrDefault(jo395, Double::valueOf(1.0)))).doubleValue(), 2);
            }
        default:
                return this.objects(name, index, picked);
        }
        return false;
    }
    

    GDInstruction@ withNumberFilter(string name, string operator, string value, bool inverted)
    {
        this.numberFilters_GDInstruction.add(jbox(array<string> = {name, operator, value, Boolean::toString(inverted)}));
        return this;
    }
    

    bool matchesNumbers(GDObject@ anyType)
    {
        { Iterator@ jeach56 = this.numberFilters_GDInstruction.iterator(); while (jeach56.hasNext()) {
            string[]@ filter = cast<string[]>(jeach56.next());
            double value = this.numericVariable(anyType, filter[0]);
            auto jo396 = Boolean::parseBoolean(filter[3]); auto jo397 = filter[1]; if (jo396 == GDInstructionOperands::compare(value, jo397, this.number(filter[2]))) {
                return false;
            }
        } }
        return true;
    }
    

    GDInstruction@ withStringFilter(string name, string operator, string text, bool inverted)
    {
        this.stringFilters_GDInstruction.add(jbox(array<string> = {name, operator, text, Boolean::toString(inverted)}));
        return this;
    }
    

    GDInstruction@ withCaptionFilter(string operator, string text, bool inverted)
    {
        this.captionFilters_GDInstruction.add(jbox(array<string> = {operator, text, Boolean::toString(inverted)}));
        return this;
    }
    

    bool matchesCaptions(GDGameLayer@ layer)
    {
        { Iterator@ jeach57 = this.captionFilters_GDInstruction.iterator(); while (jeach57.hasNext()) {
            string[]@ filter = cast<string[]>(jeach57.next());
            auto jo398 = layer.Text(); int comparison = String::compareTo(jo398, this.text(filter[1]));
            if (Boolean::parseBoolean(filter[2]) == GDInstructionOperands::compare(comparison, filter[0], 0)) {
                return false;
            }
        } }
        return true;
    }
    

    bool matchesStrings(GDObject@ anyType)
    {
        { Iterator@ jeach58 = this.stringFilters_GDInstruction.iterator(); while (jeach58.hasNext()) {
            string[]@ filter = cast<string[]>(jeach58.next());
            string stored = (this.variables.has(anyType, filter[0]) ? this.variables.get(anyType, filter[0]).toString() : "");
            auto jo399 = Boolean::parseBoolean(filter[3]); auto jo400 = String::compareTo(stored, this.text(filter[2])); if (jo399 == GDInstructionOperands::compare(jo400, filter[1], 0)) {
                return false;
            }
        } }
        return true;
    }
    

    GDInstruction@ withAccumulatedForce()
    {
        this.accumulatedForce_GDInstruction = true;
        return this;
    }
    

    GDInstruction@ withBehaviorAction(GDNode@ node, string[]@ defaults)
    {
        this.behaviorAction_GDInstruction = true;
        this.behaviorExpressions_GDInstruction.put(jbox(this.type_GDInstruction), node);
        @this.behaviorDefaults_GDInstruction = defaults;
        return this;
    }
    

    GDInstruction@ withHealthDefaults(string initial, string maximum)
    {
        @this.healthDefaults_GDInstruction = array<string[]@> = {array<string> = {"Health", "Number", initial}, array<string> = {"CurrentHealth", "Number", initial}, array<string> = {"MaxHealth", "Number", maximum}};
        return this;
    }
    

    GDInstruction@ withSwipe(double seconds, double distance)
    {
        this.swipeSeconds_GDInstruction = seconds;
        this.swipeDistance_GDInstruction = distance;
        return this;
    }
    

    GDInstruction@ withBehaviorExpression(string function, GDNode@ node)
    {
        this.behaviorExpressions_GDInstruction.put(jbox(function), node);
        return this;
    }
    

    double behaviorValue(GDGameLayer@ layer, string function, string argument)
    {
        string name = String::replace(function, "::this.gdUtil.", "::");
        if (String::endsWith(name, "::JoystickAngle")) {
            return this.state.joystick(layer, true);
        }
        if (String::endsWith(name, "::JoystickForce")) {
            return this.state.joystick(layer, false);
        }
        if (String::endsWith(name, ".ObjectStack::Height")) {
            return double(this.state.stack(layer).size());
        }
        if (String::endsWith(name, ".ObjectStack::HeightOf")) {
            ArrayList@ elements = ArrayList().jinit_ArrayList();
            this.collect(String::trim(argument), elements);
            if (elements.isEmpty()) {
                return double(-1);
            }
            ArrayList@ stack = this.state.stack(layer);
            if (this.selected < this.selection.size() && elements.contains(cast<GDGameLayer>(this.selection.get(this.selected)))) {
                return double(stack.indexOf(cast<GDGameLayer>(this.selection.get(this.selected))));
            }
            return double(stack.indexOf(this.sourceLayer(elements)));
        }
        if (String::endsWith(name, ".ObjectSpawner::SpawnerCapacity")) {
            return double(this.state.spawner(layer).capacity);
        }
        if (String::endsWith(name, ".ObjectSpawner::SpawnPeriod")) {
            return this.state.spawner(layer).period;
        }
        if (String::endsWith(name, "::AimingAngle") || String::contains(name, ".PlayingCard::")) {
            return GDInstructionOperands::behaviorValue(layer, function, argument);
        }
        GDNode@ expression = cast<GDNode>(this.behaviorExpressions_GDInstruction.get(jbox(name)));
        if (expression is null) {
            return GDInstructionOperands::behaviorValue(layer, function, argument);
        }
        auto jo401 = String::indexOf(name, uint16('.')) + 1; string behavior = String::substring(name, jo401, String::indexOf(name, "::"));
        JObject@[]@ arguments = (argument.isEmpty() ? array<JObject@> = {jbox(""), layer, jbox(behavior)} : array<JObject@> = {jbox(""), layer, jbox(behavior), Double::valueOf(this.number(argument))});
        expression.processExtensionParams(arguments, array<int>(int(arguments.length())), array<int64>(int(arguments.length())), array<float>(int(arguments.length())));
        return (cast<Number>(expression.getReturnValue())).doubleValue();
    }
    

    GDInstruction@ withButtonFilter(string type, bool inverted)
    {
        this.buttonFilter_GDInstruction = type;
        this.buttonInverted_GDInstruction = inverted;
        return this;
    }
    

    bool buttonMatches(GDGameLayer@ layer, string type)
    {
        if (!this.state.layerVisible(layer.gdObject.gdLayerName)) {
            return false;
        }
        if (String::endsWith(type, "::IsClicked")) {
            return this.state.clicked(layer);
        }
        if (String::endsWith(type, "::IsPressed")) {
            return this.state.pressing(layer);
        }
        if (String::endsWith(type, "::IsPressedOutside")) {
            return this.state.pressedOutside(layer);
        }
        auto jo402 = this.util.MouseX(); bool over = this.state.hovered(layer, jo402, this.util.MouseY());
        if (String::endsWith(type, "::IsHovered")) {
            return over && !this.state.pressing(layer);
        }
        return !over && !this.state.pressing(layer) && !this.state.pressedOutside(layer);
    }
    

    GDInstruction@ withPointerSelection(string name)
    {
        this.pointerSelection = name;
        return this;
    }
    

    GDInstruction@ withCollisionOrigin(double x, double y)
    {
        this.originX_GDInstruction = x;
        this.originY_GDInstruction = y;
        return this;
    }
    

    GDInstruction@ withPointerSource()
    {
        this.pointerSource = true;
        return this;
    }
    

    GDInstruction@ withPointerFilter()
    {
        this.pointerFilter_GDInstruction = true;
        return this;
    }
    

    GDInstruction@ withCreatedMarchingField(int width, int height)
    {
        this.fieldCellWidth_GDInstruction = width;
        this.fieldCellHeight_GDInstruction = height;
        return this.withNewestInstance();
    }
    

    GDInstruction@ withNewestStackMember()
    {
        this.newestStackMember_GDInstruction = true;
        return this;
    }
    

    GDInstruction@ withCreatedOrbitTarget()
    {
        return this.withNewestInstance();
    }
    

    GDInstruction@ withNewestInstance()
    {
        this.createdOrbitTarget_GDInstruction = true;
        return this;
    }
    

    GDInstruction@ withPlatformCollisionSelection()
    {
        this.platformCollisionSelection_GDInstruction = true;
        return this;
    }
    

    GDInstruction@ withIteratedCollisionTarget()
    {
        this.iteratedCollisionTarget_GDInstruction = true;
        return this;
    }
    

    GDInstruction@ withCollisionSlot(int slot)
    {
        this.collisionSlot_GDInstruction = slot;
        return this;
    }
    

    bool followRectangleBorder(GDGameLayer@[]@ picked)
    {
        auto jo409 = this.p(1); this.collect(jo409, this.selection);
        if (int(picked.length()) == 1) {
            GDInstruction::restrictLinkSource(this.selection, picked[0]);
        }
        ArrayList@ centers = ArrayList().jinit_ArrayList();
        this.collect(this.p(3), centers);
        bool chooseCorner = (this.type_GDInstruction == "RectangleMovement::MoveToNearestCorner");
        { Iterator@ jeach59 = this.selection.iterator(); while (jeach59.hasNext()) {
            GDGameLayer@ moving = cast<GDGameLayer>(jeach59.next());
            if (moving.isDestroyed() || moving.rectanglePath is GDRectanglePath::EMPTY) {
                continue;
            }
            int selectedCenter = -1;
            double distance = Double::POSITIVE_INFINITY;
            for (int i = 0; i < centers.size(); i++) {
                GDGameLayer@ center = cast<GDGameLayer>(centers.get(i));
                if (moving is center || center.isDestroyed()) {
                    continue;
                }
                if (moving.linkedGDGameLayerList.contains(center)) {
                    selectedCenter = i;
                    break;
                }
                double nextDistance = GDInstructionOperands::distanceToClosestEdge(center, moving);
                if (nextDistance < distance) {
                    distance = nextDistance;
                    selectedCenter = i;
                }
            }
            if (selectedCenter < 0) {
                continue;
            }
            GDGameLayer@ center = cast<GDGameLayer>(centers.get(selectedCenter));
            if (!moving.linkedGDGameLayerList.contains(center)) {
                GDInstruction::link(moving, center);
                auto jo410 = moving.gdObject; this.variables.set(jo410, "__RectangleMovement.Linked", Boolean::valueOf(true));
                this.variables.set(moving.gdObject, "__RectangleMovement.DistanceToClosestEdge", Double::valueOf(distance));
            }
            GDRectanglePath@ path = moving.rectanglePath;
            path.set("SetLeft", GDInstructionOperands::edgeCoordinate(center, "BoundingBoxLeft"));
            path.set("SetRight", GDInstructionOperands::edgeCoordinate(center, "BoundingBoxRight"));
            path.set("SetTop", GDInstructionOperands::edgeCoordinate(center, "BoundingBoxTop"));
            path.set("SetBottom", GDInstructionOperands::edgeCoordinate(center, "BoundingBoxBottom"));
            if (chooseCorner) {
                auto jo411 = GDInstructionOperands::movingCenter(moving, true); path.nearestCorner(jo411, GDInstructionOperands::movingCenter(moving, false));
            }
        } }
        return true;
    }
    

    GDInstruction@ withUnlinkOnDelete()
    {
        this.unlinkOnDelete_GDInstruction = true;
        return this;
    }
    

    bool canPutBomb(GDGameLayer@ player)
    {
        string settings = "__behavior." + this.p(1) + ".";
        int capacity = int(jdoubleToInt(this.numericVariable(player.gdObject, settings + "BombCapacity")));
        int id = int(jdoubleToInt(this.numericVariable(player.gdObject, settings + "Id")));
        int x = GDInstruction::bombCoordinate(player.gdObject.X());
        int y = GDInstruction::bombCoordinate(player.gdObject.Y());
        auto jo412 = this.p(2); this.collectScene(jo412, this.state.bombCandidates);
        int owned = 0;
        { Iterator@ jeach60 = this.state.bombCandidates.iterator(); while (jeach60.hasNext()) {
            GDGameLayer@ bomb = cast<GDGameLayer>(jeach60.next());
            if (bomb.isDestroyed()) {
                continue;
            }
            if (bomb.gdObject.X() == x && bomb.gdObject.Y() == y) {
                return false;
            }
            auto jo413 = bomb.gdObject; if (this.numericVariable(jo413, "__behavior." + this.p(3) + ".PlayerId") == double(id)) {
                owned++;
            }
        } }
        return owned < capacity;
    }
    

    void putBomb(GDGameLayer@ player)
    {
        GDExtensionObjectList@ factory = cast<GDExtensionObjectList>(this.namedObjects_GDInstruction.get(jbox(this.p(2))));
        if (factory is null || !this.canPutBomb(player)) {
            return;
        }
        string settings = "__behavior." + this.p(1) + ".";
        int id = int(jdoubleToInt(this.numericVariable(player.gdObject, settings + "Id")));
        int range = int(jdoubleToInt(this.numericVariable(player.gdObject, settings + "BombRange")));
        int x = GDInstruction::bombCoordinate(player.gdObject.X());
        int y = GDInstruction::bombCoordinate(player.gdObject.Y());
        GDGameLayer@ bomb = factory.create(this.state, x, y, "");
        string behavior = "__behavior." + this.p(3) + ".";
        this.variables.set(bomb.gdObject, behavior + "PlayerId", Integer::valueOf(id));
        auto jo414 = bomb.gdObject; auto jo415 = this.p(3) + "::PlayerId"; this.variables.set(jo414, jo415, Integer::valueOf(id));
        this.variables.set(bomb.gdObject, behavior + "ExplosionRange", Integer::valueOf(range));
        auto jo416 = bomb.gdObject; this.variables.set(jo416, "IsOverlaping." + jstr(id), Boolean::valueOf(true));
        this.state.resetObjectTimer(bomb, "Detonator");
        bomb.gdObject.zOrder = bomb.gdObject.placementDepthBase + y + GDInstruction::BOMB_DEPTH;
        bomb.moveDXYZ(0, 0, bomb.gdObject.zOrder - bomb.getZP());
        this.state.updateDepth(bomb);
    }
    

    void bombContact(GDGameLayer@ player, bool allow)
    {
        auto jo417 = player.gdObject; string key = "IsOverlaping." + jstr(int(jdoubleToInt(this.numericVariable(jo417, "__behavior." + this.p(1) + ".Id"))));
        auto jo418 = this.p(2); this.collectScene(jo418, this.state.bombCandidates);
        { Iterator@ jeach61 = this.state.bombCandidates.iterator(); while (jeach61.hasNext()) {
            GDGameLayer@ bomb = cast<GDGameLayer>(jeach61.next());
            if (bomb.isDestroyed()) {
                continue;
            }
            bool touching = GDInstruction::intersects(player, bomb);
            if (allow) {
                if (touching) {
                    auto jo419 = bomb.gdObject; this.variables.set(jo419, key, Boolean::valueOf(true));
                }
                continue;
            }
            if (Boolean::TRUE.equals(this.variables.get(bomb.gdObject, key))) {
                double distance = Math::hypot(player.gdObject.CenterX() - bomb.gdObject.CenterX(), player.gdObject.CenterY() - bomb.gdObject.CenterY());
                if (distance <= double(GDInstruction::BOMB_CLEARANCE)) {
                    continue;
                }
                auto jo420 = bomb.gdObject; this.variables.set(jo420, key, Boolean::valueOf(false));
            }
            if (touching) {
                this.state.topDown.separate(player, bomb);
            }
        } }
    }
    

    bool calculateGridNeighbors()
    {
        auto jo421 = this.p(1); this.collect(jo421, this.selection);
        ArrayList@ neighbors = ArrayList().jinit_ArrayList();
        this.collect(this.p(2), neighbors);
        { Iterator@ jeach62 = this.selection.iterator(); while (jeach62.hasNext()) {
            GDGameLayer@ cell = cast<GDGameLayer>(jeach62.next());
            if (cell.isDestroyed()) {
                continue;
            }
            GDObject@ tile = cell.gdObject;
            int centerX = tile.CenterX();
            int centerY = tile.CenterY();
            int count = 0;
            for (int row = -1; row <= 1; row++) {
                for (int column = -1; column <= 1; column++) {
                    int x = centerX + column * tile.width;
                    int y = centerY + row * tile.width;
                    { Iterator@ jeach63 = neighbors.iterator(); while (jeach63.hasNext()) {
                        GDGameLayer@ neighbor = cast<GDGameLayer>(jeach63.next());
                        if (neighbor is cell || neighbor.isDestroyed()) {
                            continue;
                        }
                        auto jo422 = x + this.originX_GDInstruction * Math::abs(neighbor.gdObject.scaleX); if (this.linkPoint(neighbor, jo422, y + this.originY_GDInstruction * Math::abs(neighbor.gdObject.scaleY))) {
                            count++;
                            break;
                        }
                    } }
                }
            }
            this.variables.set(tile, GDInstructionOperands::GRID_NEIGHBORS, Integer::valueOf(count));
        } }
        return true;
    }
    

    bool linkHexagonalNeighbors(GDGameLayer@[]@ picked)
    {
        auto jo423 = this.p(1); this.collect(jo423, this.selection);
        if (int(picked.length()) == 1) {
            GDInstruction::restrictLinkSource(this.selection, picked[0]);
        }
        ArrayList@ neighbors = ArrayList().jinit_ArrayList();
        this.collect(this.p(2), neighbors);
        double width = this.n(3);
        double row = this.n(4) * (6755399441055744.0 / 1125899906842624.0 / 8.0);
        { Iterator@ jeach64 = this.selection.iterator(); while (jeach64.hasNext()) {
            GDGameLayer@ source = cast<GDGameLayer>(jeach64.next());
            if (source.isDestroyed()) {
                continue;
            }
            { Iterator@ jeach65 = neighbors.iterator(); while (jeach65.hasNext()) {
                GDGameLayer@ neighbor = cast<GDGameLayer>(jeach65.next());
                if (neighbor is source || neighbor.isDestroyed()) {
                    continue;
                }
                double x = source.gdObject.X() + this.originX_GDInstruction * Math::abs(neighbor.gdObject.scaleX);
                double y = source.gdObject.Y() + this.originY_GDInstruction * Math::abs(neighbor.gdObject.scaleY);
                if (this.linkPoint(neighbor, x + width, y) || this.linkPoint(neighbor, x - width, y) || this.linkPoint(neighbor, x + width / 2.0, y + row) || this.linkPoint(neighbor, x - width / 2.0, y + row) || this.linkPoint(neighbor, x + width / 2.0, y - row) || this.linkPoint(neighbor, x - width / 2.0, y - row)) {
                    GDInstruction::link(source, neighbor);
                }
            } }
        } }
        return true;
    }
    

    bool linkPoint(GDGameLayer@ neighbor, double x, double y)
    {
        auto jo424 = int(Math::round(x)); return this.state.platforms.contains(neighbor, jo424, int(Math::round(y)));
    }
    

    bool canReach(GDGameLayer@[]@ picked)
    {
        GDInstanceSelection@ result = this.state.picks(this.resultNode_GDInstruction);
        result.reset();
        auto jo425 = this.p(1); this.collectScene(jo425, this.selection);
        { Iterator@ jeach66 = this.selection.iterator(); while (jeach66.hasNext()) {
            GDGameLayer@ candidate = cast<GDGameLayer>(jeach66.next());
            result.consider(candidate);
        } }
        auto jo426 = this.p(1); this.collect(jo426, this.selection);
        IdentityHashMap@ remaining = IdentityHashMap().jinit_IdentityHashMap();
        { Iterator@ jeach67 = this.selection.iterator(); while (jeach67.hasNext()) {
            GDGameLayer@ candidate = cast<GDGameLayer>(jeach67.next());
            if (!candidate.isDestroyed()) {
                remaining.put(candidate, Boolean::TRUE);
            }
        } }
        ArrayList@ queue = ArrayList().jinit_ArrayList();
        this.collect(this.p(2), queue);
        int head = 0;
        int distance = 0;
        bool found = false;
        while (head < queue.size()) {
            int end = queue.size();
            while (head < end) {
                GDGameLayer@ source = cast<GDGameLayer>(queue.get(head++));
                if (source.isDestroyed()) {
                    continue;
                }
                if (distance == 0) {
                    this.variables.set(source.gdObject, "__linkTools.weightSum", Integer::valueOf(0));
                }
                BasicArrayList@ links = source.linkedGDGameLayerList;
                for (int i = 0; i < links.size(); i++) {
                    GDGameLayer@ adjacent = cast<GDGameLayer>(links.get(i));
                    if ((cast<JBoolean>(remaining.remove(adjacent))) is null) {
                        continue;
                    }
                    result.include(adjacent);
                    this.variables.set(adjacent.gdObject, "__linkTools.weightSum", Integer::valueOf(distance + 1));
                    queue.add(adjacent);
                    if (!found) {
                        this.pick(picked, adjacent);
                    }
                    found = true;
                }
            }
            distance++;
        }
        return this.inverted_GDInstruction != found;
    }
    

    GDInstruction@ withCollisionPair(int output, bool moving)
    {
        this.resultNode_GDInstruction = output;
        this.pairSelection_GDInstruction = true;
        this.movingPair_GDInstruction = moving;
        return this;
    }
    

    bool selectPhysicsPairs()
    {
        GDInstanceSelection@ matches = this.state.picks(this.resultNode_GDInstruction);
        matches.reset();
        ArrayList@ targets = ArrayList().jinit_ArrayList();
        this.collect(this.p(2), targets);
        bool started = (this.type_GDInstruction == "Physics2::CollisionStarted");
        { Iterator@ jeach68 = this.selection.iterator(); while (jeach68.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach68.next());
            matches.consider(layer);
        } }
        if (!this.inverted_GDInstruction) {
            { Iterator@ jeach69 = targets.iterator(); while (jeach69.hasNext()) {
                GDGameLayer@ target = cast<GDGameLayer>(jeach69.next());
                matches.consider(target);
            } }
        }
        bool found = false;
        { Iterator@ jeach70 = this.selection.iterator(); while (jeach70.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach70.next());
            if (layer.isDestroyed()) {
                continue;
            }
            bool hit = false;
            { Iterator@ jeach71 = targets.iterator(); while (jeach71.hasNext()) {
                GDGameLayer@ target = cast<GDGameLayer>(jeach71.next());
                if (layer !is target && !target.isDestroyed() && this.state.physics().touching(layer, target, started)) {
                    hit = true;
                    if (!this.inverted_GDInstruction) {
                        matches.include(target);
                    }
                }
            } }
            if (hit != this.inverted_GDInstruction) {
                matches.include(layer);
                found = true;
            }
        } }
        return found;
    }
    

    bool selectPair()
    {
        GDInstanceSelection@ matches = this.state.picks(this.resultNode_GDInstruction);
        matches.reset();
        ArrayList@ targets = ArrayList().jinit_ArrayList();
        this.collect(this.p(1), targets);
        { Iterator@ jeach72 = this.selection.iterator(); while (jeach72.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach72.next());
            matches.consider(layer);
        } }
        { Iterator@ jeach73 = targets.iterator(); while (jeach73.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach73.next());
            matches.consider(layer);
        } }
        bool found = false;
        { Iterator@ jeach74 = this.selection.iterator(); while (jeach74.hasNext()) {
            GDGameLayer@ source = cast<GDGameLayer>(jeach74.next());
            if (source.isDestroyed()) {
                continue;
            }
            bool blocked = false;
            { Iterator@ jeach75 = targets.iterator(); while (jeach75.hasNext()) {
                GDGameLayer@ target = cast<GDGameLayer>(jeach75.next());
                if (source is target || target.isDestroyed()) {
                    continue;
                }
                GDObject@ a = source.gdObject;
                GDObject@ b = target.gdObject;
                double x = a.X() - a.boxOriginX * Math::abs(a.scaleX);
                double y = a.Y() - a.boxOriginY * Math::abs(a.scaleY);
                double u = b.X() - b.boxOriginX * Math::abs(b.scaleX);
                double v = b.Y() - b.boxOriginY * Math::abs(b.scaleY);
                if (x + double(a.width) <= u || u + double(b.width) <= x || y + double(a.height) <= v || v + double(b.height) <= y) {
                    continue;
                }
                if (this.inverted_GDInstruction) {
                    blocked = true;
                    break;
                }
                if (this.movingPair_GDInstruction) {
                    if (this.pairFrame_GDInstruction == this.state.frameIndex() && this.previousPairX_GDInstruction == a.X() && this.previousPairY_GDInstruction == a.Y()) {
                        jthrow(IllegalStateException().jinit_IllegalStateException("Collision loop did not move " + a.name));
                    }
                    this.pairFrame_GDInstruction = this.state.frameIndex();
                    this.previousPairX_GDInstruction = a.X();
                    this.previousPairY_GDInstruction = a.Y();
                }
                matches.include(source);
                matches.include(target);
                return true;
            } }
            if (this.inverted_GDInstruction && !blocked) {
                matches.include(source);
                found = true;
            }
        } }
        return found;
    }
    

    void saveActionPair(GDGameLayer@ source, GDGameLayer@ target)
    {
        @this.collisionContext_GDInstruction[0] = source;
        @this.collisionContext_GDInstruction[1] = target;
        this.pick(this.collisionContext_GDInstruction, source);
        int targetIndex = this.collisionActionOffset_GDInstruction + this.collisionSlot_GDInstruction;
        if (this.collisionSlot_GDInstruction >= 0 && targetIndex < int(this.collisionContext_GDInstruction.length())) {
            @this.collisionContext_GDInstruction[targetIndex] = target;
        }
    }
    

    bool filteredContact(GDGameLayer@ source, GDGameLayer@ target)
    {
        GDObject@ a = source.gdObject;
        GDObject@ b = target.gdObject;
        if (int(this.parameters_GDInstruction.length()) > 4 && int(a.Angle()) == 0 && int(b.Angle()) == 0) {
            int tolerance = (("yes" == this.p(4)) ? 1 : 0);
            return a.X() + a.width >= b.X() + tolerance && b.X() + b.width >= a.X() + tolerance && a.Y() + a.height >= b.Y() + tolerance && b.Y() + b.height >= a.Y() + tolerance;
        }
        return GDInstruction::intersects(source, target);
    }
    

    bool collisionSelection(GDGameLayer@[]@ picked)
    {
        ArrayList@ targets = ArrayList().jinit_ArrayList();
        this.collect(this.p(1), targets);
        bool filter = (this.type_GDInstruction == "CollisionNP");
        GDInstanceSelection@ selection = this.state.picks(this.resultNode_GDInstruction);
        if (filter) {
            selection.reset();
        }
        bool matched = false;
        { Iterator@ jeach76 = this.selection.iterator(); while (jeach76.hasNext()) {
            GDGameLayer@ source = cast<GDGameLayer>(jeach76.next());
            if (source.isDestroyed()) {
                continue;
            }
            bool overlap = false;
            { Iterator@ jeach77 = targets.iterator(); while (jeach77.hasNext()) {
                GDGameLayer@ target = cast<GDGameLayer>(jeach77.next());
                if (source is target || target.isDestroyed()) {
                    continue;
                }
                overlap = (filter ? this.filteredContact(source, target) : GDInstruction::intersects(source, target));
                if (overlap) {
                    if (filter && !matched && !this.inverted_GDInstruction && this.collisionActionOffset_GDInstruction >= 0) {
                        this.saveActionPair(source, target);
                    }
                    break;
                }
            } }
            if (filter) {
                selection.consider(source);
                if (this.inverted_GDInstruction != overlap) {
                    if (!matched) {
                        this.pick(picked, source);
                        this.pick(this.createSource_GDInstruction, source);
                    }
                    selection.include(source);
                    matched = true;
                }
            } else if (overlap != (this.type_GDInstruction == "AllCollide")) {
                return this.inverted_GDInstruction;
            }
        } }
        return (filter ? matched : !this.inverted_GDInstruction);
    }
    

    bool colliding(GDGameLayer@[]@ picked)
    {
        ArrayList@ candidates = ArrayList().jinit_ArrayList();
        this.collect(this.p(1), candidates);
        if (this.iteratedCollisionTarget_GDInstruction && this.collisionSlot_GDInstruction >= 0 && this.collisionSlot_GDInstruction < int(picked.length())) {
            GDGameLayer@ iteration = picked[this.collisionSlot_GDInstruction];
            if (!candidates.contains(iteration)) {
                return this.inverted_GDInstruction;
            }
            candidates.clear();
            candidates.add(iteration);
        }
        if (this.targetCollision_GDInstruction >= 0) {
            GDInstanceSelection@ hits = this.state.picks(this.targetCollision_GDInstruction);
            hits.reset();
            bool found = false;
            { Iterator@ jeach78 = candidates.iterator(); while (jeach78.hasNext()) {
                GDGameLayer@ second = cast<GDGameLayer>(jeach78.next());
                hits.consider(second);
                if (second.isDestroyed()) {
                    continue;
                }
                bool contact = false;
                { Iterator@ jeach79 = this.selection.iterator(); while (jeach79.hasNext()) {
                    GDGameLayer@ first = cast<GDGameLayer>(jeach79.next());
                    if (first !is second && !first.isDestroyed() && this.filteredContact(first, second)) {
                        contact = true;
                        if (this.collisionActionOffset_GDInstruction >= 0) {
                            this.saveActionPair(first, second);
                        } else {
                            this.pick(this.collisionContext_GDInstruction, first);
                        }
                        if (this.collisionSlot_GDInstruction >= 0 && this.collisionSlot_GDInstruction < int(this.collisionContext_GDInstruction.length())) {
                            @this.collisionContext_GDInstruction[this.collisionSlot_GDInstruction] = second;
                        }
                        break;
                    }
                } }
                if (contact != this.inverted_GDInstruction) {
                    hits.include(second);
                    found = true;
                }
            } }
            return found;
        }
        { Iterator@ jeach80 = this.selection.iterator(); while (jeach80.hasNext()) {
            GDGameLayer@ first = cast<GDGameLayer>(jeach80.next());
            if (first.isDestroyed()) {
                continue;
            }
            { Iterator@ jeach81 = candidates.iterator(); while (jeach81.hasNext()) {
                GDGameLayer@ second = cast<GDGameLayer>(jeach81.next());
                if (first is second || second.isDestroyed()) {
                    continue;
                }
                if (GDInstruction::intersects(first, second)) {
                    if (this.inverted_GDInstruction) {
                        return false;
                    }
                    if (this.collisionActionOffset_GDInstruction >= 0) {
                        this.saveActionPair(first, second);
                    }
                    this.pick(picked, first);
                    if (this.collisionSlot_GDInstruction >= 0 && this.collisionSlot_GDInstruction < int(picked.length())) {
                        @picked[this.collisionSlot_GDInstruction] = second;
                    }
                    return true;
                }
            } }
        } }
        return this.inverted_GDInstruction;
    }
    

    void dragCamera()
    {
        if (this.state.startedTouches() > 0 && !this.state.hasPointer(this.cameraPointer_GDInstruction)) {
            this.cameraPointer_GDInstruction = this.state.startedId(0);
            this.previousPointerX_GDInstruction = this.state.touchCoordinate(this.cameraPointer_GDInstruction, true);
            this.previousPointerY_GDInstruction = this.state.touchCoordinate(this.cameraPointer_GDInstruction, false);
        }
        if (!this.state.hasPointer(this.cameraPointer_GDInstruction)) {
            this.cameraPointer_GDInstruction = -1;
            return;
        }
        string name = this.s(2);
        string direction = this.s(3);
        int x = this.state.touchCoordinate(this.cameraPointer_GDInstruction, true);
        int y = this.state.touchCoordinate(this.cameraPointer_GDInstruction, false);
        int dx = ((direction == "vertical") ? 0 : this.previousPointerX_GDInstruction - x);
        int dy = ((direction == "horizontal") ? 0 : this.previousPointerY_GDInstruction - y);
        this.previousPointerX_GDInstruction = x;
        this.previousPointerY_GDInstruction = y;
        if (this.roomView_GDInstruction) {
            double zoom = this.state.cameraZoom(name);
            auto jo427 = this.state.cameraLeft(name) + int(Math::round((zoom == 0 ? jdiv(zoom, double(dx)) : double(dx) / zoom))); this.state.centerWorldView(name, jo427, this.state.cameraTop(name) + int(Math::round((zoom == 0 ? jdiv(zoom, double(dy)) : double(dy) / zoom))));
            return;
        }
        this.setCameraOrigin(name, this.state.cameraLeft(name) + dx, this.state.cameraTop(name) + dy);
    }
    

    GDInstruction@ withDistanceTargets(int output)
    {
        this.distanceTargets_GDInstruction = true;
        this.resultNode_GDInstruction = output;
        return this;
    }
    

    bool selectDistanceTargets()
    {
        GDInstanceSelection@ result = this.state.picks(this.resultNode_GDInstruction);
        result.reset();
        auto jo428 = this.p(1); this.collect(jo428, this.selection);
        GDGameLayer@ nearest = cast<GDGameLayer>(this.state.nearestByNode.get(Integer::valueOf(this.nearestNode)));
        bool matched = false;
        for (this.selected = 0; this.selected < this.selection.size(); this.selected++) {
            GDGameLayer@ target = cast<GDGameLayer>(this.selection.get(this.selected));
            result.consider(target);
            if (nearest is null || nearest is target || nearest.isDestroyed() || target.isDestroyed()) {
                continue;
            }
            double dx = double(target.gdObject.CenterX() - nearest.gdObject.CenterX());
            double dy = double(target.gdObject.CenterY() - nearest.gdObject.CenterY());
            if (this.inverted_GDInstruction != (Math::hypot(dx, dy) < this.n(2))) {
                result.include(target);
                matched = true;
            }
        }
        return matched;
    }
    

    GDInstruction@ withNearestNode(int node)
    {
        this.nearestNode = node;
        return this;
    }
    

    GDInstruction@ withObjectSlot(int slot)
    {
        this.objectSlot_GDInstruction = slot;
        return this;
    }
    

    void pick(GDGameLayer@[]@ picked, GDGameLayer@ layer)
    {
        if (this.objectSlot_GDInstruction >= 0 && this.objectSlot_GDInstruction < int(picked.length())) {
            @picked[this.objectSlot_GDInstruction] = layer;
        }
    }
    

    bool objects(string name, int index, GDGameLayer@[]@ picked)
    {
        bool sceneIndex = index >= 0 && (name == this.pointerSelection) && !name.isEmpty();
        if ((cast<GDGameLayer>(this.arguments.get(jbox(name))) !is null)) {
            this.selection.add(cast<GDGameLayer>(this.arguments.get(jbox(name))));
        } else if (sceneIndex) {
            this.collectScene(name, this.selection);
        } else {
            this.collect(name, this.selection);
        }
        if (((this.type_GDInstruction == "VarObjet") && String::contains(this.p(3), ".Variable(") && !String::startsWith(this.p(3), name + ".")) || this.platformCollisionSelection_GDInstruction || (this.type_GDInstruction == "Raycast") || (this.type_GDInstruction == "RaycastToPosition") || (this.type_GDInstruction == "CollisionPoint") || (this.type_GDInstruction == "PickRandomInstance") || (this.type_GDInstruction == "AjoutHasard") || String::startsWith(this.type_GDInstruction, "ObjectStack::Contains") || (this.type_GDInstruction == "ObjectStack::HasOnTop")) {
        } else if (this.objectSlot_GDInstruction >= 0 && this.objectSlot_GDInstruction < int(picked.length())) {
            GDGameLayer@ layer = picked[this.objectSlot_GDInstruction];
            if (layer !is null && int(this.instanceFilters.length()) > 0 && (name == layer.gdObject.name) && !this.selection.contains(layer)) {
                return false;
            }
            if (layer !is null && ((name == layer.gdObject.name) || this.selection.contains(layer))) {
                this.selection.clear();
                this.selection.add(layer);
            }
        } else {
            { auto@ jeach82 = picked; for (uint jindex82 = 0; jindex82 < jeach82.length(); jindex82++) {
                GDGameLayer@ layer = jeach82[jindex82];
                if (layer !is null && int(this.instanceFilters.length()) > 0 && (name == layer.gdObject.name) && !this.selection.contains(layer)) {
                    return false;
                }
                if (layer !is null && ((name == layer.gdObject.name) || this.selection.contains(layer))) {
                    this.selection.clear();
                    this.selection.add(layer);
                    break;
                }
            } }
        }
        if (this.createdOrbitTarget_GDInstruction && index < 0 && this.selection.size() > 1) {
            this.selection.subList(0, this.selection.size() - 1).clear();
        }
        if (index >= 0) {
            if (index >= this.selection.size()) {
                this.selection.clear();
            } else {
                GDGameLayer@ layer = cast<GDGameLayer>(this.selection.get(index));
                this.selection.clear();
                int jo429; if (!sceneIndex || (((jo429 = this.util.MouseX()) == jo429 || true) && this.state.overPointer(layer, jo429, this.util.MouseY()))) {
                    this.selection.add(layer);
                    if (sceneIndex) {
                        { auto@ jeach83 = this.instanceFilters; for (uint jindex83 = 0; jindex83 < jeach83.length(); jindex83++) {
                            int node = jeach83[jindex83];
                            this.state.picks(node).restrict(this.selection);
                        } }
                    }
                }
            }
        }
        if (this.behaviorAction_GDInstruction) {
            GDExtensionExpression@ action = cast<GDExtensionExpression>(this.behaviorExpressions_GDInstruction.get(jbox(this.type_GDInstruction)));
            for (int i = 0; i < this.selection.size(); i++) {
                this.selected = i;
                action.applyTo(this, cast<GDGameLayer>(this.selection.get(i)), this.healthDefaults_GDInstruction);
            }
            return true;
        }
        if (this.pairSelection_GDInstruction) {
            return this.selectPair();
        }
        if (this.resultNode_GDInstruction >= 0 && ((this.type_GDInstruction == "Physics2::Collision") || (this.type_GDInstruction == "Physics2::CollisionStarted"))) {
            return this.selectPhysicsPairs();
        }
        if ((this.type_GDInstruction == "NoneCollide") || (this.type_GDInstruction == "AllCollide") || ((this.type_GDInstruction == "CollisionNP") && this.resultNode_GDInstruction >= 0)) {
            return this.collisionSelection(picked);
        }
        if ((this.type_GDInstruction == "CollisionNP")) {
            return this.colliding(picked);
        }
        if ((this.type_GDInstruction == "RaycastToPosition") || (this.type_GDInstruction == "Raycast")) {
            if (this.resultNode_GDInstruction >= 0) {
                this.state.picks(this.resultNode_GDInstruction).reset();
            }
            return this.raycast(picked);
        }
        if (this.resultNode_GDInstruction >= 0 || (this.type_GDInstruction == "PickRandomInstance") || (this.type_GDInstruction == "AjoutHasard") || (this.type_GDInstruction == "EstTourne")) {
            GDInstanceSelection@ matches = this.state.picks(this.resultNode_GDInstruction);
            matches.reset();
            if ((this.type_GDInstruction == "PickRandomInstance") || (this.type_GDInstruction == "AjoutHasard")) {
                bool chosen = matches.choose(this.selection, this.state.instanceRandom);
                if (chosen && !this.inverted_GDInstruction) {
                    matches.restrict(this.selection);
                    this.pick(picked, cast<GDGameLayer>(this.selection.get(0)));
                }
                return this.inverted_GDInstruction != chosen;
            }
            if ((this.type_GDInstruction == "EstTourne")) {
                ArrayList@ targets = ArrayList().jinit_ArrayList();
                this.collect(this.p(1), targets);
                auto jo430 = this.selection; return matches.facing(jo430, targets, this.n(2), this.inverted_GDInstruction);
            }
            bool found = false;
            for (this.selected = 0; this.selected < this.selection.size(); this.selected++) {
                GDGameLayer@ layer = cast<GDGameLayer>(this.selection.get(this.selected));
                matches.consider(layer);
                if (!layer.isDestroyed() && this.inverted_GDInstruction != this.test(layer)) {
                    matches.include(layer);
                    if (!found) {
                        if (("CollisionPoint" == this.type_GDInstruction)) {
                            this.pick(picked, layer);
                        }
                        this.pick(this.createSource_GDInstruction, layer);
                    }
                    found = true;
                }
            }
            return found;
        }
        if ((this.type_GDInstruction == "PickNearest")) {
            this.state.nearestByNode.remove(Integer::valueOf(this.nearestNode));
            if (this.selection.isEmpty()) {
                return false;
            }
            double x = this.n(1);
            double y = this.n(2);
            GDGameLayer@ nearest = cast<GDGameLayer>(this.selection.get(0));
            double best = Math::hypot(double(nearest.gdObject.CenterX()) - x, double(nearest.gdObject.CenterY()) - y);
            { Iterator@ jeach84 = this.selection.iterator(); while (jeach84.hasNext()) {
                GDGameLayer@ candidate = cast<GDGameLayer>(jeach84.next());
                double distance = Math::hypot(double(candidate.gdObject.CenterX()) - x, double(candidate.gdObject.CenterY()) - y);
                if ((this.inverted_GDInstruction ? best < distance : distance < best)) {
                    @nearest = candidate;
                    best = distance;
                }
            } }
            this.pick(picked, nearest);
            if (this.nearestNode >= 0) {
                this.state.nearestByNode.put(Integer::valueOf(this.nearestNode), nearest);
            }
            return true;
        }
        if (this.nearestNode >= 0 && this.selection.contains(cast<GDGameLayer>(this.state.nearestByNode.get(Integer::valueOf(this.nearestNode))))) {
            this.selection.clear();
            this.selection.add(cast<GDGameLayer>(this.state.nearestByNode.get(Integer::valueOf(this.nearestNode))));
        }
        if ((this.type_GDInstruction == "PickedInstancesCount")) {
            return this.inverted_GDInstruction != this.matches(this.pickedCount(name, this.selection), 1);
        }
        bool action = (String::startsWith(this.type_GDInstruction, "LevelSelector::LevelSelector::") && !String::endsWith(this.type_GDInstruction, "::IsAnyLevelChosen")) || this.orbitDefaults_GDInstruction !is GDInstruction::NO_ORBIT || (this.type_GDInstruction == "ObjectStack::ObjectStack::AddOnTop") || (this.type_GDInstruction == "ObjectStack::ObjectStack::Remove") || (this.type_GDInstruction == "ObjectStack::ObjectStack::Clear") || String::startsWith(this.type_GDInstruction, "Recolorizer::") || (this.type_GDInstruction == "PlayingCard::PlayingCard::SetCardId") || (this.type_GDInstruction == "GamepadTester::GamepadTester::SetPlayerId") || (this.type_GDInstruction == "CancellableDraggable::CancellableDraggable::CancelLastDragging") || (this.type_GDInstruction == "CancellableDraggable::CancellableDraggable::CancelLastDraggingS") || (this.type_GDInstruction == "Sticker::Sticker::Unstick") || (this.type_GDInstruction == "ObjectStack::ObjectStack::MoveInto") || (this.type_GDInstruction == "ObjectStack::ObjectStack::Shuffle") || (this.type_GDInstruction == "ThreeDFlip::ThreeDFlip::Flip") || (this.type_GDInstruction == "Territory::Territory::Initialize") || (this.type_GDInstruction == "PathPainter::PathPainter::Abort") || (this.type_GDInstruction == "PathPainter::PathPainter::Reset") || (this.type_GDInstruction == "PathPainter::PathPainter::DrawPathOnField") || (this.type_GDInstruction == "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked") || (String::startsWith(this.type_GDInstruction, "Turret::Turret::") && !(this.type_GDInstruction == "Turret::Turret::IsMoving")) || (this.type_GDInstruction == "ThreeDFlip::ThreeDFlip::FlipToSecond") || (String::startsWith(this.type_GDInstruction, "Flash::Flash") && !String::endsWith(this.type_GDInstruction, "::IsFlashing")) || (this.type_GDInstruction == "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity") || String::startsWith(this.type_GDInstruction, "VideoAction::") || (this.type_GDInstruction == "ObjectSpawner::ObjectSpawner::SetSpawnPeriod") || (this.type_GDInstruction == "ObjectSpawner::ObjectSpawner::SpawnObject") || (String::startsWith(this.type_GDInstruction, "MarchingSquares::MarchingSquaresBehavior::") && !String::endsWith(this.type_GDInstruction, "::ContainsPoint") && !String::endsWith(this.type_GDInstruction, "::CheckFieldValue") && !String::endsWith(this.type_GDInstruction, "::CheckFillOutside")) || String::startsWith(this.type_GDInstruction, "PrimitiveDrawing::") || (String::startsWith(this.type_GDInstruction, "Physics2::Add") && String::contains(this.type_GDInstruction, "Joint")) || (this.type_GDInstruction == "Physics2::SetFixedRotation") || (this.type_GDInstruction == "Physics2::SetDynamic") || (this.type_GDInstruction == "Physics2::ApplyImpulse") || (this.type_GDInstruction == "Physics2::ApplyForceTowardPosition") || (this.type_GDInstruction == "Physics2::SetStatic") || (this.type_GDInstruction == "Physics2::LinearVelocityX") || (this.type_GDInstruction == "Physics2::LinearVelocityY") || (this.type_GDInstruction == "Physics2::LinearVelocityAngle") || (this.type_GDInstruction == "Physics2::LinearDamping") || (this.type_GDInstruction == "Physics2::ApplyForce") || (this.type_GDInstruction == "Physics2::ApplyImpulseTowardPosition") || (this.type_GDInstruction == "Physics2::ApplyPolarImpulse") || (this.type_GDInstruction == "Physics2::ApplyPolarForce") || (this.type_GDInstruction == "Physics2::ApplyTorque") || (this.type_GDInstruction == "ModVarObjet") || (this.type_GDInstruction == "OpacityCapability::OpacityBehavior::SetValue") || (this.type_GDInstruction == "Player::PlayerBehavior::PutBomb") || (this.type_GDInstruction == "Player::PlayerBehavior::AllowToWalkOnBomb") || (this.type_GDInstruction == "Player::PlayerBehavior::SeparateFromBomb") || (this.type_GDInstruction == "PauseObjectTimer") || (this.type_GDInstruction == "UnPauseObjectTimer") || (this.type_GDInstruction == "RemoveObjectTimer") || (this.type_GDInstruction == "Delete") || (this.type_GDInstruction == "ResetObjectTimer") || (this.type_GDInstruction == "SetNumberObjectVariable") || (this.type_GDInstruction == "Tween::TweenBehavior::AddObjectPositionTween2") || (this.type_GDInstruction == "Tween::TweenBehavior::AddObjectOpacityTween2") || (this.type_GDInstruction == "Tween::AddObjectOpacityTween") || (this.type_GDInstruction == "Tween::AddObjectScaleTween") || (this.type_GDInstruction == "Tween::AddObjectAngleTween") || (this.type_GDInstruction == "Tween::AddObjectPositionTween") || (this.type_GDInstruction == "Tween::AddObjectPositionXTween") || (this.type_GDInstruction == "Tween::AddObjectPositionYTween") || (this.type_GDInstruction == "Tween::TweenBehavior::AddObjectPositionXTween2") || (this.type_GDInstruction == "Tween::TweenBehavior::AddObjectPositionYTween2") || (this.type_GDInstruction == "Tween::TweenBehavior::AddObjectScaleTween2") || (this.type_GDInstruction == "SetCenter") || (this.type_GDInstruction == "SetCenterX") || (this.type_GDInstruction == "SetCenterY") || (this.type_GDInstruction == "FlippableCapability::FlippableBehavior::FlipY") || (this.type_GDInstruction == "FlippableCapability::FlippableBehavior::FlipX") || (this.type_GDInstruction == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress") || (this.type_GDInstruction == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl") || (this.type_GDInstruction == "ActivateBehavior") || String::startsWith(this.type_GDInstruction, "TopDownMovementBehavior::Simulate") || (this.type_GDInstruction == "AdvancedJump::HorizontalDash::SimulateDashKey") || (this.type_GDInstruction == "AdvancedJump::DiveDash::SimulateDiveKey") || String::startsWith(this.type_GDInstruction, "HedgehogPlatformer::HedgehogCharacter::Simulate") || (this.type_GDInstruction == "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey") || (this.type_GDInstruction == "PlatformBehavior::SimulateLeftKey") || (this.type_GDInstruction == "PlatformBehavior::SimulateRightKey") || (this.type_GDInstruction == "PlatformBehavior::SimulateJumpKey") || (this.type_GDInstruction == "PlatformBehavior::SimulateUpKey") || (this.type_GDInstruction == "PlatformBehavior::SimulateDownKey") || (this.type_GDInstruction == "PlatformBehavior::SimulateLadderKey") || (this.type_GDInstruction == "TextContainerCapability::TextContainerBehavior::SetValue") || (this.type_GDInstruction == "TextInput::TextInputObject::SetText") || (this.type_GDInstruction == "TextInput::TextInputObject::Focus") || (this.type_GDInstruction == "TextObject::String") || (this.type_GDInstruction == "EnableEffect") || (this.type_GDInstruction == "SetEffectStringParameter") || (this.type_GDInstruction == "SetEffectDoubleParameter") || (this.type_GDInstruction == "SnapToGrid::SnapObjectToVirtualGrid") || (this.type_GDInstruction == "SetStringObjectVariable") || (this.type_GDInstruction == "SetBooleanObjectVariable") || (this.type_GDInstruction == "SetObjectVariableAsBoolean") || (this.type_GDInstruction == "Sticker::Sticker::Stick") || (this.type_GDInstruction == "ToggleObjectVariableAsBoolean") || (this.type_GDInstruction == "PushStringToObjectVariable") || (this.type_GDInstruction == "PushNumberToObjectVariable") || (this.type_GDInstruction == "ObjectVariableRemoveAt") || (this.type_GDInstruction == "PlatformBehavior::SetCanJump") || (this.type_GDInstruction == "PlatformBehavior::JumpSpeed") || (this.type_GDInstruction == "PlatformBehavior::SimulateControl") || (this.type_GDInstruction == "PlatformBehavior::JumpSustainTime") || (this.type_GDInstruction == "PlatformBehavior::Gravity") || (this.type_GDInstruction == "PlatformBehavior::MaxFallingSpeed") || (this.type_GDInstruction == "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight") || (this.type_GDInstruction == "PlatformerTrajectory::PlatformerEvaluator::DrawJump") || (this.type_GDInstruction == "SetX") || (this.type_GDInstruction == "SetY") || (this.type_GDInstruction == "Show") || (this.type_GDInstruction == "Hide") || (this.type_GDInstruction == "BehaviorRemapper::RemapForPlatformer::SetCustom") || (this.type_GDInstruction == "PauseAnimation") || (this.type_GDInstruction == "PlayAnimation") || (this.type_GDInstruction == "AnimatableCapability::AnimatableBehavior::PauseAnimation") || (this.type_GDInstruction == "AnimatableCapability::AnimatableBehavior::PlayAnimation") || (this.type_GDInstruction == "BBText::SetWrappingWidth") || (this.type_GDInstruction == "BBText::SetColor") || (this.type_GDInstruction == "TextObject::Text::SetFontSize") || (this.type_GDInstruction == "TextObject::Scale") || (this.type_GDInstruction == "TextObject::WrappingWidth") || (this.type_GDInstruction == "ResourceBar::ResourceBar::SetValue") || (this.type_GDInstruction == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue") || (this.type_GDInstruction == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue") || (this.type_GDInstruction == "Tween::StopTween") || (this.type_GDInstruction == "Tween::TweenBehavior::AddObjectVariableTween3") || (this.type_GDInstruction == "Tween::TweenBehavior::AddObjectOpacityTween3") || (String::startsWith(this.type_GDInstruction, "AbilityBar::AbilityBar::") && !String::endsWith(this.type_GDInstruction, "::WasTriggered")) || (this.type_GDInstruction == "ScoreCounter::ScoreCounter::SetScore") || (this.type_GDInstruction == "PanelSpriteButton::PanelSpriteButton::SetLabelText") || (this.type_GDInstruction == "PanelSpriteButton::PanelSpriteButton::SetOpacity") || (this.type_GDInstruction == "PanelSpriteButton::PanelSpriteButton::Activate") || (this.type_GDInstruction == "TopDownMovementBehavior::MaxSpeed") || (this.type_GDInstruction == "TopDownMovementBehavior::Deceleration") || String::startsWith(this.type_GDInstruction, "TileMap::Set") || (this.type_GDInstruction == "TopDownMovementBehavior::IgnoreDefaultControls") || (this.type_GDInstruction == "ChangeLayer") || (this.type_GDInstruction == "ChangeScaleWidth") || (this.type_GDInstruction == "ChangeScaleHeight") || (this.type_GDInstruction == "SetXY") || (this.type_GDInstruction == "MettreXY") || (this.type_GDInstruction == "MettreX") || (this.type_GDInstruction == "MettreY") || (this.type_GDInstruction == "Health::Health::Hit") || (this.type_GDInstruction == "Health::Health::SetHealth") || (this.type_GDInstruction == "MagneticEffect::MagneticEffect::Attraction") || (this.type_GDInstruction == "MagneticEffect::MagneticEffect::StopAttraction") || (String::startsWith(this.type_GDInstruction, "RectangleMovement::RectangleMovement::") && !String::contains(this.type_GDInstruction, "::Is")) || (this.type_GDInstruction == "CurvedMovement::SpeedPathMovement::SetPath") || (this.type_GDInstruction == "CurvedMovement::SpeedPathMovement::SetPositionOnPath") || (this.type_GDInstruction == "CurvedMovement::SpeedPathMovement::AccelarateAt") || (this.type_GDInstruction == "AddForceVers") || (this.type_GDInstruction == "AddForceTowardObject") || (this.type_GDInstruction == "PutAroundPosition") || (this.type_GDInstruction == "PutAroundObject") || (this.type_GDInstruction == "AddForceAL") || (this.type_GDInstruction == "AddForceXY") || (this.type_GDInstruction == "ChangeScale") || (this.type_GDInstruction == "ChangePlan") || (this.type_GDInstruction == "SetZOrder") || (this.type_GDInstruction == "AnimatableCapability::AnimatableBehavior::SetSpeedScale") || (this.type_GDInstruction == "SpineObject::SpineObject::SetAnimation") || (this.type_GDInstruction == "ChangeAnimationSpeedScale") || (this.type_GDInstruction == "PlatformBehavior::MaxSpeed") || (this.type_GDInstruction == "FlipX") || (this.type_GDInstruction == "AnimatableCapability::AnimatableBehavior::SetName") || String::startsWith(this.type_GDInstruction, "Bounce::Bounce::BounceOff") || (this.type_GDInstruction == "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked") || (this.type_GDInstruction == "DraggablePhysics::DraggablePhysics::SetMaxForce") || (this.type_GDInstruction == "DraggablePhysics::DraggablePhysics::SetMouseButton") || (this.type_GDInstruction == "DraggablePhysics::DraggablePhysics::SetFrequency") || (this.type_GDInstruction == "DraggablePhysics::DraggablePhysics::SetDamping") || (this.type_GDInstruction == "DraggablePhysics::DraggablePhysics::ReleaseDrag") || (this.type_GDInstruction == "PanelSpriteSlider::PanelSpriteSlider::SetValue") || (this.type_GDInstruction == "PanelSpriteSlider::PanelSpriteSlider::Activate") || (this.type_GDInstruction == "ScalableCapability::ScalableBehavior::SetX") || (this.type_GDInstruction == "ScalableCapability::ScalableBehavior::SetY") || (this.type_GDInstruction == "ResizableCapability::ResizableBehavior::SetWidth") || (this.type_GDInstruction == "ResizableCapability::ResizableBehavior::SetHeight") || (this.type_GDInstruction == "FaceForward::FaceForward::SetRotationSpeed") || (this.type_GDInstruction == "Checkbox::Checkbox::SetChecked") || (this.type_GDInstruction == "DraggableSliderControl::DraggableSliderControl::SetValue") || (this.type_GDInstruction == "DraggableSliderControl::DraggableSliderControl::SetValueMax") || (this.type_GDInstruction == "BitmapText::SetTint") || (this.type_GDInstruction == "BitmapText::BitmapTextObject::SetText") || (this.type_GDInstruction == "BitmapText::BitmapTextObject::SetOpacity") || (this.type_GDInstruction == "ScalableCapability::ScalableBehavior::SetValue") || (this.type_GDInstruction == "ChangeColor") || (this.type_GDInstruction == "Opacity") || (this.type_GDInstruction == "Rotate") || (this.type_GDInstruction == "RotateTowardPosition") || (this.type_GDInstruction == "TourneVersPos") || (this.type_GDInstruction == "TourneVers") || (this.type_GDInstruction == "MultitouchJoystick::MultitouchJoystick::ActivateJoystick") || (this.type_GDInstruction == "RotateTowardAngle") || (this.type_GDInstruction == "TiledUnitsBar::TiledUnitsBar::SetValue") || (this.type_GDInstruction == "TiledSpriteObject::Width") || (this.type_GDInstruction == "TiledSpriteObject::SetOpacity") || (this.type_GDInstruction == "TiledSpriteObject::XOffset") || (this.type_GDInstruction == "TiledSpriteObject::YOffset") || (this.type_GDInstruction == "SeparateFromObjects") || (this.type_GDInstruction == "AddForceTowardPosition") || (this.type_GDInstruction == "PathfindingBehavior::MaxSpeed") || (this.type_GDInstruction == "PathfindingBehavior::SetDestination") || (this.type_GDInstruction == "NavMeshPathfinding::MoveTo") || (this.type_GDInstruction == "CharacterMovement::ChooseAnimationDirection") || (this.type_GDInstruction == "DrawPathfinding::DrawPathfinding::DrawPathfinding") || (this.type_GDInstruction == "SetAngle") || (this.type_GDInstruction == "ChangeDirection") || (this.type_GDInstruction == "Arreter") || (this.type_GDInstruction == "ClearForces") || (this.type_GDInstruction == "ChangeSprite") || (this.type_GDInstruction == "ChangeAnimation") || (this.type_GDInstruction == "SetAnimationName") || (this.type_GDInstruction == "AnimatableCapability::AnimatableBehavior::SetIndex");
        int end = this.selection.size();
        for (this.selected = 0; this.selected < end; this.selected++) {
            GDGameLayer@ layer = cast<GDGameLayer>(this.selection.get(this.selected));
            int jo431; if (action) {
                if (!this.buttonFilter_GDInstruction.isEmpty() && this.buttonInverted_GDInstruction == this.buttonMatches(layer, this.buttonFilter_GDInstruction)) {
                    continue;
                }
                if (this.matchesNumbers(layer.gdObject) && this.matchesStrings(layer.gdObject) && this.matchesCaptions(layer)) {
                    this.change(layer);
                }
            } else if (this.pointerFilter_GDInstruction && (((jo431 = this.util.MouseX()) == jo431 || true) && !this.state.overPointer(layer, jo431, this.util.MouseY()))) {
                continue;
            } else if (this.inverted_GDInstruction != this.test(layer)) {
                this.pick(picked, layer);
                return true;
            }
        }
        return action;
    }
    

    bool test(GDGameLayer@ layer)
    {
        if (("GamepadTester::GamepadTester::PlayerId" == this.type_GDInstruction)) {
            return int(layer.gamepadTester.length()) > 0 && this.matches(layer.gamepadTester[0].player, 1);
        }
        if (("ResizableCapability::ResizableBehavior::Width" == this.type_GDInstruction)) {
            return this.matches((layer.strokeSurface is GDStrokeSurface::EMPTY ? layer.gdObject.width : layer.strokeSurface.width()), 2);
        }
        if (("ResizableCapability::ResizableBehavior::Height" == this.type_GDInstruction)) {
            return this.matches((layer.strokeSurface is GDStrokeSurface::EMPTY ? layer.gdObject.height : layer.strokeSurface.height()), 2);
        }
        if (String::startsWith(this.type_GDInstruction, "PathPainter::PathPainter::")) {
            if (!this.state.fieldPaths.containsKey(layer)) {
                return false;
            }
            GDFieldPath@ path = cast<GDFieldPath>(this.state.fieldPaths.get(layer));
            double x = this.number("CursorX()");
            double y = this.number("CursorY()");
            if (path.step(this.state.frameIndex(), this.state.pointerDown("Left"), x, y)) {
                path.display(layer, x, y);
            }
            if (String::endsWith(this.type_GDInstruction, "::HasIntersectionWithBall")) {
                ArrayList@ fields = ArrayList().jinit_ArrayList();
                this.collect(this.p(2), fields);
                { Iterator@ jeach85 = fields.iterator(); while (jeach85.hasNext()) {
                    GDGameLayer@ field = cast<GDGameLayer>(jeach85.next());
                    if (!field.isDestroyed() && path.intersects(field.field, x, y)) {
                        return true;
                    }
                } }
                return false;
            }
            return path.condition(this.type_GDInstruction);
        }
        GDObject@ anyType = layer.gdObject;
        if (String::startsWith(this.type_GDInstruction, "PlayingCard::PlayingCard::Check")) {
            auto jo432 = this.type_GDInstruction; auto jo433 = this.p(1); return this.checkCard(layer, jo432, jo433, this.p(2));
        }
        if (("ObjectStack::ObjectStack::CheckHeight" == this.type_GDInstruction)) {
            return double(this.state.stack(layer).size()) == this.n(2);
        }
        if (("MarchingSquares::MarchingSquaresBehavior::ContainsPoint" == this.type_GDInstruction)) {
            auto jo434 = layer.field; auto jo435 = this.n(2); return jo434.contains(jo435, this.n(3));
        }
        if (("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue" == this.type_GDInstruction)) {
            auto jo436 = layer.field; auto jo437 = this.n(2); return jo436.valueAt(jo437, this.n(3)) > this.n(4);
        }
        if (("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside" == this.type_GDInstruction)) {
            return layer.field.fillOutside() == this.copySetting(2);
        }
        if (("ToggleSwitch::ToggleSwitch::IsChecked" == this.type_GDInstruction)) {
            return layer.control().checked();
        }
        if (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled" == this.type_GDInstruction)) {
            return this.state.justSwitched(layer, this.state.checked(layer));
        }
        if (("PanelSpriteButton::PanelSpriteButton::IsActivated" == this.type_GDInstruction)) {
            return this.state.enabled(layer, "ButtonFSM");
        }
        if ((String::startsWith(this.type_GDInstruction, "ButtonStates::ButtonFSM::") || String::startsWith(this.type_GDInstruction, "PanelSpriteButton::PanelSpriteButton::")) && (String::endsWith(this.type_GDInstruction, "::IsIdle") || String::endsWith(this.type_GDInstruction, "::IsClicked") || String::endsWith(this.type_GDInstruction, "::IsPressed") || String::endsWith(this.type_GDInstruction, "::IsPressedOutside") || String::endsWith(this.type_GDInstruction, "::IsHovered"))) {
            string buttonBehavior = (String::startsWith(this.type_GDInstruction, "PanelSpriteButton::") ? "ButtonFSM" : this.p(1));
            return this.state.enabled(layer, buttonBehavior) && this.buttonMatches(layer, this.type_GDInstruction);
        }
        if ((this.type_GDInstruction == "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned")) {
            return this.state.spawner(layer).spawned;
        }
        if (("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked" == this.type_GDInstruction)) {
            return this.state.checked(layer);
        }
        if (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" == this.type_GDInstruction)) {
            return this.state.justSwitched(layer, true);
        }
        if (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" == this.type_GDInstruction)) {
            return this.state.justSwitched(layer, false);
        }
        if (("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" == this.type_GDInstruction)) {
            int jo438; return layer.isVisible() && (((jo438 = this.util.MouseX()) == jo438 || true) && this.state.hovered(layer, jo438, this.util.MouseY()));
        }
        if (("DraggablePhysics::DraggablePhysics::IsBeingDragged" == this.type_GDInstruction)) {
            return this.state.physics().dragging(layer);
        }
        if (("MultitouchJoystick::MultitouchJoystick::IsPressed" == this.type_GDInstruction) || ("MultitouchJoystick::MultitouchButton::IsPressed" == this.type_GDInstruction)) {
            return this.state.pressing(layer);
        }
        if (("MultitouchJoystick::MultitouchButton::IsReleased" == this.type_GDInstruction)) {
            return this.state.clicked(layer);
        }
        if (("ObjectStack::ObjectStack::Height" == this.type_GDInstruction)) {
            return this.matches(this.state.stack(layer).size(), 2);
        }
        if (("ObjectStack::ObjectStack::IsEmpty" == this.type_GDInstruction)) {
            return this.state.stack(layer).isEmpty();
        }
        if (("ObjectStack::Contains" == this.type_GDInstruction) || ("ObjectStack::ContainsAt" == this.type_GDInstruction) || ("ObjectStack::HasOnTop" == this.type_GDInstruction) || ("ObjectStack::ContainsBetween" == this.type_GDInstruction)) {
            ArrayList@ owners = ArrayList().jinit_ArrayList();
            this.collect(this.p(1), owners);
            { auto@ jeach86 = this.context; for (uint jindex86 = 0; jindex86 < jeach86.length(); jindex86++) {
                GDGameLayer@ candidate = jeach86[jindex86];
                if (candidate !is null && owners.contains(candidate)) {
                    owners.clear();
                    owners.add(candidate);
                    break;
                }
            } }
            bool interval = (this.type_GDInstruction == "ObjectStack::ContainsBetween");
            bool at = (this.type_GDInstruction == "ObjectStack::ContainsAt");
            int low = (interval || at ? int(jdoubleToInt(this.n(4))) : 0);
            int high = (interval ? int(jdoubleToInt(this.n(5))) : (at ? low : Integer::MAX_VALUE));
            { Iterator@ jeach87 = owners.iterator(); while (jeach87.hasNext()) {
                GDGameLayer@ owner = cast<GDGameLayer>(jeach87.next());
                ArrayList@ stack = this.state.stack(owner);
                int position = stack.indexOf(layer);
                if (position < 0) {
                    continue;
                }
                if ((this.type_GDInstruction == "ObjectStack::HasOnTop")) {
                    if (position == stack.size() - 1) {
                        return true;
                    }
                } else if (position >= low && position <= high) {
                    return true;
                }
            } }
            return false;
        }
        if (("ThreeDFlip::ThreeDFlip::IsFlipped" == this.type_GDInstruction)) {
            return this.state.flipped(layer);
        }
        if (("AdvancedJump::AdvancedJump::CanCoyoteJump" == this.type_GDInstruction)) {
            return this.state.platforms.canCoyoteJump(layer);
        }
        if (("AbilityBar::AbilityBar::WasTriggered" == this.type_GDInstruction)) {
            return layer.abilities.triggered(this.s(1));
        }
        if (("ScoreCounter::ScoreCounter::Score" == this.type_GDInstruction)) {
            return this.matches(layer.score(), 1);
        }
        if ((this.type_GDInstruction == "Swipe::Swipe::IsDone")) {
            GDInstructionState_Swipe@ gesture = this.state.objectSwipe;
            gesture.enabled = true;
            return gesture.endFrame == this.state.frameIndex() && double(gesture.end - gesture.start) <= this.swipeSeconds_GDInstruction * 1000.0 && this.swipeDistance_GDInstruction <= gesture.measure("Length");
        }
        if (("DraggableSliderControl::DraggableSliderControl::IsBeingDragged" == this.type_GDInstruction) && this.state.hasViewControl(layer)) {
            return this.state.draggingControl(layer);
        }
        if (String::startsWith(this.type_GDInstruction, "RectangleMovement::RectangleMovement::Is")) {
            return layer.rectanglePath.matches(String::substring(this.type_GDInstruction, String::lastIndexOf(this.type_GDInstruction, uint16(':')) + 1));
        }
        if (String::startsWith(this.type_GDInstruction, "Flash::Flash") && String::endsWith(this.type_GDInstruction, "::IsFlashing")) {
            string kind = String::substring(this.type_GDInstruction, 7, String::lastIndexOf(this.type_GDInstruction, "::"));
            auto jo439 = this.state; return jo439.flash(layer, this.p(1), kind, 0.1).running();
        }
        if ((this.type_GDInstruction == "CurvedMovement::SpeedPathMovement::Speed")) {
            return this.matches(this.state.curves.speed(layer), 2);
        }
        if ((this.type_GDInstruction == "Player::PlayerBehavior::CanPutBomb")) {
            return this.canPutBomb(layer);
        }
        if (this.behaviorExpressions_GDInstruction.containsKey(jbox(this.type_GDInstruction))) {
            GDNode@ node = cast<GDNode>(this.behaviorExpressions_GDInstruction.get(jbox(this.type_GDInstruction)));
            JObject@[]@ args = array<JObject@>(int(this.parameters_GDInstruction.length()) + 1);
            @args[1] = layer;
            @args[2] = jbox(this.p(1));
            ArrayList@ others = ArrayList().jinit_ArrayList();
            for (int p = 2; p < int(this.parameters_GDInstruction.length()); p++) {
                this.collect(this.p(p), others);
                @args[p + 1] = (others.isEmpty() ? (jbox(this.s(p))) : (cast<GDGameLayer>(others.get(0))));
            }
            node.processExtensionParams(args, array<int>(int(args.length())), array<int64>(int(args.length())), array<float>(int(args.length())));
            JObject@ result = node.getReturnValue();
            if ((cast<JString>(result) !is null) && int(this.parameters_GDInstruction.length()) >= 4) {
                auto jo440 = String::compareTo((jstringOf(result)), this.s(3)); return GDInstructionOperands::compare(jo440, this.p(2), 0);
            }
            if ((cast<Number>(result) !is null) && int(this.parameters_GDInstruction.length()) >= 4 && (("=" == this.p(2)) || ("!=" == this.p(2)) || String::startsWith(this.p(2), "<") || String::startsWith(this.p(2), ">"))) {
                return this.matches((cast<Number>(result)).doubleValue(), 2);
            }
            return Boolean::TRUE.equals(result);
        }
        switch (this.type_GDInstruction) {
        case "Tween::Exists":
        case "Tween::HasFinished": {
                auto jo441 = this.state.tweens; return jo441.finished(layer, this.s(2));
            }
        case "Tween::IsPlaying": {
                auto jo442 = this.state.tweens; return jo442.playing(layer, this.s(2));
            }
        case "CompareObjectTimer": {
                auto jo443 = this.state; return this.matches(jo443.objectSeconds(layer, this.s(1)), 2);
            }
        case "AnimatableCapability::AnimatableBehavior::Index":
                return this.matches(anyType.animation, 2);
        case "OpacityCapability::OpacityBehavior::Value":
                return this.matches(anyType.opacity, 2);
        case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way":
        case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way": {
                if (!((cast<SoftJoystickInterface>(anyType) !is null)) || !this.state.pointerDown()) {
                    return false;
                }
                SoftJoystickInterface@ stick = cast<SoftJoystickInterface>(anyType);
                if (!this.state.hasPointer(stick.getId())) {
                    return false;
                }
                double stickX = double(stick.StickForceX());
                double stickY = double(stick.StickForceY());
                auto jo444 = Math::abs(stickX); if (Math::max(jo444, Math::abs(stickY)) < 0.1) {
                    return false;
                }
                if (String::endsWith(this.type_GDInstruction, "8Way")) {
                    string vertical = (Math::abs(stickY) > 0.4142 * Math::abs(stickX) ? ((stickY < 0.0 ? "Down" : "Up")) : "");
                    string horizontal = (Math::abs(stickX) > 0.4142 * Math::abs(stickY) ? ((stickX < 0.0 ? "Left" : "Right")) : "");
                    return String::equalsIgnoreCase((vertical + horizontal), this.s(1));
                }
                string pushed = (Math::abs(stickX) > Math::abs(stickY) ? ((stickX < 0.0 ? "Left" : "Right")) : ((stickY < 0.0 ? "Down" : "Up")));
                return String::equalsIgnoreCase(pushed, this.s(1));
            }
        case "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround": {
                auto jo445 = this.state.topDown; auto jo446 = this.n(2); return jo445.movingAround(layer, jo446, this.n(3));
            }
        case "TopDownMovementBehavior::IsMoving":
                return this.state.topDown.moving(layer) || layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() != 0 || layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() != 0;
        case "Distance": {
                ArrayList@ distanceTargets = ArrayList().jinit_ArrayList();
                this.collect(this.p(1), distanceTargets);
                double limit = this.n(2);
                { Iterator@ jeach88 = distanceTargets.iterator(); while (jeach88.hasNext()) {
                    GDGameLayer@ otherLayer = cast<GDGameLayer>(jeach88.next());
                    if (layer !is otherLayer && !otherLayer.isDestroyed() && Math::hypot(otherLayer.gdObject.CenterX() - anyType.CenterX(), otherLayer.gdObject.CenterY() - anyType.CenterY()) < limit) {
                        return true;
                    }
                } }
                return false;
            }
        case "ZOrder":
        case "Plan":
                return this.matches(anyType.zOrder - anyType.placementDepthBase, 1);
        case "TileMap::TilemapJsonFile": {
                auto jo447 = layer.tiledScene.file; return (jo447 == this.p(1));
            }
        case "TileMap::DisplayMode": {
                auto jo448 = layer.tiledScene.mode; return (jo448 == this.s(1));
            }
        case "TileMap::LayerIndex":
                return this.matches(layer.tiledScene.index, 1);
        case "Sprite":
                return this.matches(layer.getIndexedAnimationInterface().getFrame(), 1);
        case "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround": {
                auto jo449 = this.state.paths; auto jo450 = this.n(2); return jo449.movingAround(layer, jo450, this.n(3));
            }
        case "PathfindingBehavior::Speed":
                return this.matches(this.state.paths.speed(layer), 2);
        case "BehaviorActivated": {
                auto jo451 = this.state; return jo451.enabled(layer, this.p(1));
            }
        case "CharacterMovement::IsMoving": {
                GDInstructionState@ jo452; return this.state.topDown.moving(layer) || (((@jo452 = this.state) is null || true) && jo452.enabled(layer, this.p(2)) && this.state.navigation.distanceSquared(layer) > 9);
            }
        case "NavMeshPathfinding::DestinationReached":
                return this.state.navigation.reached(layer);
        case "NavMeshPathfinding::PathFound":
                return this.state.navigation.found(layer);
        case "Physics2::IsSleeping":
                return this.state.physics().sleeping(layer);
        case "Physics2::JointFirstObject": {
                auto jo453 = this.state.physics(); return jo453.firstJointBody(layer, int(jdoubleToInt(this.n(2))));
            }
        case "PathfindingBehavior::PathFound":
                return this.state.paths.found(layer);
        case "ScalableCapability::ScalableBehavior::X":
                return this.matches(anyType.scaleX, 2);
        case "ScalableCapability::ScalableBehavior::Y":
                return this.matches(anyType.scaleY, 2);
        case "ResizableCapability::ResizableBehavior::Width":
                return this.matches(anyType.width, 2);
        case "ResizableCapability::ResizableBehavior::Height":
                return this.matches(anyType.height, 2);
        case "ScaleWidth":
                return this.matches(anyType.scaleX, 1);
        case "BBText::IsWrappingWidth":
                return this.matches(layer.textStyle().wrap, 1);
        case "Video::ToggleRequested": {
                {
                    auto jo454 = this.util.MouseX(); if (!this.state.overPointer(layer, jo454, this.util.MouseY())) {
                        return anyType.video.toggleRequested(false);
                    }
                    if (this.state.held("Space")) {
                        return anyType.video.toggleRequested(true);
                    }
                    if (!this.state.pointerReleased("Left")) {
                        return anyType.video.toggleRequested(false);
                    }
                    ArrayList@ videoControls = ArrayList().jinit_ArrayList();
                    this.collect(this.p(1), videoControls);
                    { Iterator@ jeach89 = videoControls.iterator(); while (jeach89.hasNext()) {
                        GDGameLayer@ button = cast<GDGameLayer>(jeach89.next());
                        if (this.state.clicked(button)) {
                            return anyType.video.toggleRequested(true);
                        }
                    } }
                    this.collect(this.p(2), videoControls);
                    { Iterator@ jeach90 = videoControls.iterator(); while (jeach90.hasNext()) {
                        GDGameLayer@ control = cast<GDGameLayer>(jeach90.next());
                        if (this.state.clicked(control)) {
                            return anyType.video.toggleRequested(false);
                        }
                    } }
                    return anyType.video.toggleRequested(this.state.clicked(layer));
                }
            }
        case "Video::WasPlaying":
                return anyType.video.wasPlaying();
        case "Video::WasPaused":
                return !anyType.video.wasPlaying();
        case "Video::Play":
                return anyType.video.playing();
        case "Video::Pause":
                return !anyType.video.playing();
        case "Video::Mute":
                return anyType.video.muted();
        case "Video::Loop":
                return anyType.video.looping();
        case "Video::Volume":
                return this.matches(anyType.video.volume(), 1);
        case "Video::CurrentTime":
                return this.matches(anyType.video.time(), 1);
        case "Opacity":
        case "CompareOpacity":
        case "TextObject::Opacity":
                return this.matches(anyType.opacity, 1);
        case "PosX":
                return this.matches(anyType.X(), 1);
        case "PosY":
                return this.matches(anyType.Y(), 1);
        case "ObjectVariableChildCount":
                return this.matches(this.variables.count(anyType, this.structurePath(this.p(1))), 2);
        case "BooleanObjectVariable": {
                string booleanPath = (String::contains(this.p(1), "[") ? this.structurePath(this.p(1)) : this.p(1));
                return (this.variables.has(anyType, booleanPath) && Boolean::TRUE.equals(this.variables.get(anyType, booleanPath))) == Boolean::parseBoolean(this.p(2));
            }
        case "ObjectVariableAsBoolean":
                return Boolean::TRUE.equals(this.variables.get(anyType, this.p(1))) == Boolean::parseBoolean(this.p(2));
        case "TextInput::TextInputObject::IsInputSubmitted":
                return this.isSubmitted(layer);
        case "TextInput::TextInputObject::Focused":
                return layer.getDimensionalBehavior().getAnimationBehavior().hasFocus();
        case "CompareObjectText":
        case "TextInput::TextInputObject::Text": {
                auto jo455 = layer.Text(); auto jo456 = String::compareTo(jo455, this.s(2)); return GDInstructionOperands::compare(jo456, this.p(1), 0);
            }
        case "TextContainerCapability::TextContainerBehavior::Value": {
                auto jo457 = layer.Text(); auto jo458 = String::compareTo(jo457, this.s(3)); return GDInstructionOperands::compare(jo458, this.p(2), 0);
            }
        case "VarObjet":
                if (String::contains(this.p(3), ".Variable(") || (cast<JString>(this.variables.get(anyType, this.p(1))) !is null)) {
                    return this.matches(this.numericVariable(anyType, this.p(1)), 2);
                }
        case "NumberObjectVariable": {
                JObject@ objectNumber = this.variables.get(anyType, this.p(1));
                return this.matches(((cast<Number>(objectNumber) !is null) ? (cast<Number>(objectNumber)).doubleValue() : 0), 2);
            }
        case "StringObjectVariable": {
                string value = (this.variables.has(anyType, this.p(1)) ? this.variables.get(anyType, this.p(1)).toString() : "");
                auto jo459 = String::compareTo(value, this.s(3)); return GDInstructionOperands::compare(jo459, this.p(2), 0);
            }
        case "IsEffectEnabled": {
                string effect = this.s(1);
                return anyType.hasEffect(effect) && !("false" == jstringOf(this.state.effects(layer).get(jbox(effect))));
            }
        case "Checkbox::Checkbox::IsChecked":
                return layer.control().checked();
        case "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged":
                return this.state.enabled(layer, "PanelSpriteSlider") && this.state.pressing(layer);
        case "LevelSelector::LevelSelector::IsAnyLevelChosen":
                return layer.selector.chosen > 0;
        case "TopDownMovementBehavior::XVelocity":
                return this.matches(this.state.topDown.velocity(layer, true), 2);
        case "TopDownMovementBehavior::YVelocity":
                return this.matches(this.state.topDown.velocity(layer, false), 2);
        case "Visible":
                return layer.isVisible();
        case "Invisible":
                return !layer.isVisible();
        case "Arret":
                return layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() == 0 && layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() == 0 && layer.getVelocityProperties().getVelocityZBasicDecimalP().getUnscaled() == 0;
        case "Animation":
                return this.matches(anyType.animation, 1);
        case "PlatformBehavior::CanJump":
                return this.state.platforms.canJump(layer);
        case "PlatformBehavior::IsJumping":
                return this.state.platforms.jumping(layer);
        case "Turret::Turret::IsMoving": {
                auto jo460 = layer.gdObject; return jo460.turret(this.p(1)).moving();
            }
        case "PlatformBehavior::IsMoving":
                return this.state.platforms.moving(layer);
        case "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle":
                return this.state.platforms.movingEvenALittle(layer);
        case "PlatformBehavior::IsFalling":
                return this.state.platforms.falling(layer);
        case "PlatformBehavior::IsOnLadder":
                return this.state.platforms.onLadder(layer);
        case "PlatformBehavior::IsOnFloor":
                return this.state.platforms.grounded(layer);
        case "PanelSpriteButton::PanelSpriteButton::IsClicked":
        case "ButtonStates::ButtonFSM::IsClicked":
                return this.state.clicked(layer);
        case "ObjectTimerPaused": {
                auto jo461 = this.state; return jo461.objectTimerPaused(layer, this.s(1));
            }
        case "ObjectTimer": {
                auto jo462 = this.state; auto jo463 = this.s(1); return jo462.objectTimerReached(layer, jo463, this.n(2));
            }
        case "ButtonStates::ButtonFSM::IsHovered": {
                auto jo464 = this.util.MouseX(); return this.state.hovered(layer, jo464, this.util.MouseY());
            }
        case "PanelSpriteButton::PanelSpriteButton::IsPressed":
        case "ButtonStates::ButtonFSM::IsPressed":
                return this.state.pressing(layer);
        case "FlippableCapability::FlippableBehavior::FlippedX":
                return anyType.scaleX < 0.0f;
        case "FlippableCapability::FlippableBehavior::FlippedY":
                return anyType.scaleY < 0.0f;
        case "HasNoForces":
                return this.state.eventForces.speed(layer) == 0.0 && layer.isMovingX() == 0 && layer.isMovingY() == 0;
        case "DraggableBehavior::Dragged": {
                auto jo465 = this.state; return jo465.dragging(layer, this.p(1));
            }
        case "CancellableDraggable::CancellableDraggable::DraggingIsCancelled":
                return this.state.dragCancelled(layer);
        case "DraggableBehavior::Dropped":
                return this.state.dropped(layer);
        case "Physics2::IsStatic":
                return this.state.physics().stationary(layer);
        case "Physics2::LinearVelocityLength": {
                auto jo466 = this.state.physics().velocity(layer, true); return this.matches(Math::hypot(jo466, this.state.physics().velocity(layer, false)), 2);
            }
        case "Physics2::CollisionStarted":
        case "Physics2::Collision": {
                ArrayList@ colliders = ArrayList().jinit_ArrayList();
                this.collect(this.p(2), colliders);
                auto jo467 = this.state.physics(); return jo467.touching(layer, colliders, ("Physics2::CollisionStarted" == this.type_GDInstruction));
            }
        case "CollisionPoint": {
                auto jo468 = this.state.platforms; auto jo469 = int(Math::round(this.n(1) + this.originX_GDInstruction * Math::abs(anyType.scaleX))); return jo468.contains(layer, jo469, int(Math::round(this.n(2) + this.originY_GDInstruction * Math::abs(anyType.scaleY))));
            }
        case "SpineObject::SpineObject::Animation": {
                auto jo470 = anyType.animationMixingDuration; auto jo471 = this.p(1); return GDInstructionOperands::compare(jo470, jo471, float(this.n(2)));
            }
        case "AnimatableCapability::AnimatableBehavior::Name": {
                auto jo472 = anyType.getAnimationFromIndex(anyType.animation); auto jo473 = String::compareTo(jo472, this.s(3)); return GDInstructionOperands::compare(jo473, this.p(2), 0);
            }
        case "AnimationName": {
                auto jo474 = this.s(1); return (jo474 == anyType.getAnimationFromIndex(anyType.animation));
            }
        case "SourisSurObjet":
        case "IsCursorOnObject": {
                auto jo475 = this.util.MouseX(); return this.state.hovered(layer, jo475, this.util.MouseY());
            }
        case "AnimatableCapability::AnimatableBehavior::HasAnimationEnded":
                return layer.singleFrameEnded() || layer.hasAnimationEnded();
        case "AnimationEnded":
        case "AnimationEnded2":
                return layer.hasAnimationEnded();
        case "AngleOfDisplacement":
        case "IsTotalForceAngleAround": {
                double vx = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
                double vy = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
                double angle = (0.0 < this.state.eventForces.speed(layer) ? this.state.eventForces.angle(layer) : Math::toDegrees(Math::atan2(vy, vx)));
                if (("AngleOfDisplacement" == this.type_GDInstruction)) {
                    return Math::abs(this.n(1) - ((angle < 0.0 ? angle + 360.0 : angle))) < this.n(2) / 2.0;
                }
                auto jo476 = this.n(1); return GDInstruction::around(angle, jo476, this.n(2));
            }
        default:
                return this.matches(GDInstructionOperands::property(anyType, this.type_GDInstruction), 1);
        }
        return false;
    }
    

    int centerPosition(int position, int size, int op)
    {
        double center = double(position) + double(size) * 0.5;
        double value = this.n(op + 1);
        switch (this.p(op)) {
        case "+":
                return position + int(jdoubleToInt(value));
        case "-":
                return position - int(jdoubleToInt(value));
        case "*":
                return int(jdoubleToInt((center * value - double(size) * 0.5)));
        case "/":
                return (value == 0.0 ? position : int(jdoubleToInt(((value == 0 ? jdiv(value, center) : center / value) - double(size) * 0.5))));
        default:
                return int(jdoubleToInt((value - double(size) * 0.5)));
        }
        return 0;
    }
    

    bool reflect(GDExtensionObjectList@ factory)
    {
        auto jo477 = this.p(5); this.collect(jo477, this.selection);
        if (this.selection.isEmpty()) {
            return false;
        }
        int surface = (cast<GDGameLayer>(this.selection.get(0))).getYP();
        auto jo478 = this.p(2); this.collect(jo478, this.selection);
        for (this.selected = 0; this.selected < this.selection.size(); this.selected++) {
            GDGameLayer@ source = cast<GDGameLayer>(this.selection.get(this.selected));
            if (source.isDestroyed()) {
                continue;
            }
            if (!this.state.reflections.containsKey(source)) {
                this.state.reflections.put(source, HashMap().jinit_HashMap());
            }
            HashMap@ copies = cast<HashMap>(this.state.reflections.get(source));
            string target = this.p(1);
            int x = source.getXP();
            int y = 2 * surface - source.getYP() - source.gdObject.height + int(jdoubleToInt(this.n(3)));
            if (!copies.containsKey(jbox(target)) || (cast<GDGameLayer>(copies.get(jbox(target)))).isDestroyed()) {
                auto jo479 = this.state; copies.put(jbox(target), factory.create(jo479, x, y, this.s(7)));
            }
            GDGameLayer@ mirror = cast<GDGameLayer>(copies.get(jbox(target)));
            if (("yes" == this.p(8)) || ("true" == this.p(8))) {
                mirror.setDestroyed(true);
                copies.remove(jbox(target));
                continue;
            }
            mirror.setVisible(source.isVisible() && double(source.getYP()) + this.n(9) <= double(y));
            mirror.reflect(source, x, y, int(jdoubleToInt(this.n(4))));
        }
        return true;
    }
    

    void bounce(GDGameLayer@ layer)
    {
        ArrayList@ obstacles = ArrayList().jinit_ArrayList();
        this.collect(this.p(2), obstacles);
        { Iterator@ jeach91 = obstacles.iterator(); while (jeach91.hasNext()) {
            GDGameLayer@ obstacle = cast<GDGameLayer>(jeach91.next());
            if (obstacle is layer || obstacle.isDestroyed()) {
                continue;
            }
            if (obstacle.field !is GDMarchingField::EMPTY) {
                double[]@ shift = array<double>(2);
                if (!GDInstruction::fieldContact(obstacle.field, layer, shift)) {
                    continue;
                }
                bool horizontal = shift[0] != 0.0;
                int sign = (((horizontal ? shift[0] : shift[1])) < 0.0 ? -1 : 1);
                if (horizontal) {
                    int64 value = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
                    layer.getVelocityProperties().getVelocityXBasicDecimalP().setint(sign * int(Math::abs(value)));
                } else {
                    int64 value = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
                    layer.getVelocityProperties().getVelocityYBasicDecimalP().setint(sign * int(Math::abs(value)));
                }
                this.state.eventForces.reflect(layer, horizontal, sign);
                auto jo480 = layer.getXP() + int(jdoubleToInt(shift[0])); auto jo481 = layer.getYP() + int(jdoubleToInt(shift[1])); layer.setPosition(jo480, jo481, layer.getZP());
                layer.gdObject.forceAngle = layer.linearVelocityAngle();
                layer.updateGDObject(0);
                break;
            }
            if (obstacle.gdObject.orbitSurface && int(layer.gdObject.Angle()) == 0 && 0.0 < this.state.eventForces.speed(layer) && (this.type_GDInstruction == "Bounce::Bounce::BounceOff")) {
                double[]@ contact = array<double>(3);
                if (!GDInstruction::orbitContact(obstacle.gdObject, layer.gdObject, contact)) {
                    continue;
                }
                this.state.eventForces.reflectNormal(layer, contact[0], contact[1]);
                auto jo482 = layer.getXP() + int(Math::round(contact[0] * contact[2])); auto jo483 = layer.getYP() + int(Math::round(contact[1] * contact[2])); layer.setPosition(jo482, jo483, layer.getZP());
                layer.updateGDObject(0);
                break;
            }
            auto jo484 = layer.getX2(); auto jo485 = Math::min(jo484, obstacle.getX2()); auto jo486 = layer.getXP(); int dx = jo485 - Math::max(jo486, obstacle.getXP());
            auto jo487 = layer.getY2(); auto jo488 = Math::min(jo487, obstacle.getY2()); auto jo489 = layer.getYP(); int dy = jo488 - Math::max(jo489, obstacle.getYP());
            if (dx < 0 || dy < 0) {
                continue;
            }
            bool horizontal = String::endsWith(this.type_GDInstruction, "Horizontally") || (!String::endsWith(this.type_GDInstruction, "Vertically") && dx < dy);
            int x = layer.getXP();
            int y = layer.getYP();
            if (horizontal) {
                int sign = (x + layer.getX2() < obstacle.getXP() + obstacle.getX2() ? -1 : 1);
                int64 value = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
                layer.getVelocityProperties().getVelocityXBasicDecimalP().setint(sign * int(Math::abs(value)));
                this.state.eventForces.reflect(layer, true, sign);
                layer.setPosition(x + sign * (dx + 1), y, layer.getZP());
            } else {
                int sign = (y + layer.getY2() < obstacle.getYP() + obstacle.getY2() ? -1 : 1);
                int64 value = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
                layer.getVelocityProperties().getVelocityYBasicDecimalP().setint(sign * int(Math::abs(value)));
                this.state.eventForces.reflect(layer, false, sign);
                layer.setPosition(x, y + sign * (dy + 1), layer.getZP());
            }
            layer.gdObject.forceAngle = layer.linearVelocityAngle();
            layer.updateGDObject(0);
            break;
        } }
    }
    

    double speedValue(double current, int operator)
    {
        double operand = this.n(operator + 1);
        switch (this.p(operator)) {
        case "+":
                return current + operand;
        case "-":
                return current - operand;
        case "*":
                return current * operand;
        case "/":
                return (operand == 0.0 ? current : (operand == 0 ? jdiv(operand, current) : current / operand));
        default:
                return operand;
        }
        return 0.0;
    }
    

    bool spawn(int index, GDGameLayer@[]@ picked, GDExtensionObjectList@ target)
    {
        @this.spawnTarget_GDInstruction[0] = target;
        return this.execute(index, picked);
    }
    

    void change(GDGameLayer@ layer)
    {
        if (layer.strokeSurface !is GDStrokeSurface::EMPTY && String::startsWith(this.type_GDInstruction, "PrimitiveDrawing::")) {
            GDStrokeSurface@ surface = layer.strokeSurface;
            switch (this.type_GDInstruction) {
            case "PrimitiveDrawing::Drawer::ClearShapes":
                    surface.clear();
                    return;
            case "PrimitiveDrawing::OutlineColor":
            case "PrimitiveDrawing::FillColor":
                    surface.setColor(GDRichText::rgb(this.s(1)));
                    return;
            case "PrimitiveDrawing::LineV2": {
                    {
                        double x = this.n(3);
                        double y = this.n(4);
                        bool start = surface.width() == 0 && this.state.pressNumber() > 0;
                        double priorX = (start ? x : this.n(1));
                        double priorY = (start ? y : this.n(2));
                        auto jo490 = priorX - double(layer.getXP()); auto jo491 = priorY - double(layer.getYP()); auto jo492 = x - double(layer.getXP()); auto jo493 = y - double(layer.getYP()); surface.stroke(jo490, jo491, jo492, jo493, this.n(5));
                        return;
                    }
                }
            case "PrimitiveDrawing::Circle": {
                    double centerX = this.n(1) - double(layer.getXP());
                    double centerY = this.n(2) - double(layer.getYP());
                    surface.stroke(centerX, centerY, centerX, centerY, 2.0 * this.n(3));
                    return;
                }
            default:
                    break;
            }
        }
        if (this.fieldCellWidth_GDInstruction > 0 && layer.field is GDMarchingField::EMPTY) {
            auto jo494 = this.util.SceneWindowWidth(); layer.initField(jo494, this.util.SceneWindowHeight(), this.fieldCellWidth_GDInstruction, this.fieldCellHeight_GDInstruction);
            layer.field.setInterpolated(true);
            layer.field.setFill(255, 255, 255, 255);
        }
        if (String::startsWith(this.type_GDInstruction, "Flash::Flash")) {
            string kind = String::substring(this.type_GDInstruction, 7, String::lastIndexOf(this.type_GDInstruction, "::"));
            auto jo495 = this.state; GDFlash@ flash = jo495.flash(layer, this.p(1), kind, 0.1);
            if (String::endsWith(this.type_GDInstruction, "::Stop")) {
                flash.stop(layer, this.state);
            } else if (String::endsWith(this.type_GDInstruction, "::SetHalfPeriodTime")) {
                flash.period(this.adjusted(flash.period(), 2));
            } else if (String::endsWith(this.type_GDInstruction, "::Flash")) {
                bool opacity = (kind == "FlashOpacity");
                auto jo496 = this.state; auto jo497 = this.n((opacity ? 3 : 2)); auto jo498 = ((kind == "FlashColor") ? this.util.createTint(GDInstruction::tintColor(this.s(3))) : layer.gdObject.basicColor); auto jo499 = (opacity ? this.n(4) : 0); flash.start(layer, jo496, jo497, jo498, jo499, ((kind == "FlashEffect") ? this.s(3) : ""));
            }
            return;
        }
        switch (this.type_GDInstruction) {
        case "PlayingCard::PlayingCard::SetCardId": {
                auto jo500 = this.p(1); this.setCardId(layer, jo500, this.n(2));
                break;
            }
        case "GamepadTester::GamepadTester::SetPlayerId": {
                int priorId = (int(layer.gamepadTester.length()) == 0 ? 1 : layer.gamepadTester[0].player);
                int playerId = int(jdoubleToInt(this.adjusted(priorId, 1)));
                @layer.gamepadTester = array<GDGamepadTester@> = {GDGamepadTester().jinit_GDGamepadTester(this.state, playerId, this.testerControls_GDInstruction, this.testerWidth_GDInstruction, this.testerHeight_GDInstruction, this.testerSceneWidth_GDInstruction, this.testerSceneHeight_GDInstruction)};
                layer.setTextGeometry(this.testerWidth_GDInstruction, this.testerHeight_GDInstruction);
                break;
            }
        case "Player::PlayerBehavior::PutBomb":
                this.putBomb(layer);
                break;
        case "Player::PlayerBehavior::AllowToWalkOnBomb":
                this.bombContact(layer, true);
                break;
        case "Player::PlayerBehavior::SeparateFromBomb":
                this.bombContact(layer, false);
                break;
        case "ObjectStack::ObjectStack::MoveInto": {
                {
                    ArrayList@ sources = ArrayList().jinit_ArrayList();
                    this.collect(this.p(3), sources);
                    int height = int(jdoubleToInt(this.n(2)));
                    int lower = int(jdoubleToInt(this.n(5)));
                    int upper = int(jdoubleToInt(this.n(6)));
                    { Iterator@ jeach92 = sources.iterator(); while (jeach92.hasNext()) {
                        GDGameLayer@ source = cast<GDGameLayer>(jeach92.next());
                        auto jo501 = this.state.stack(layer); GDInstruction::moveStackRange(jo501, height, this.state.stack(source), lower, upper);
                    } }
                    break;
                }
            }
        case "ObjectStack::ObjectStack::AddOnTop": {
                ArrayList@ additions = ArrayList().jinit_ArrayList();
                this.collect(this.p(2), additions);
                if (this.newestStackMember_GDInstruction && additions.size() > 1) {
                    additions.subList(0, additions.size() - 1).clear();
                }
                ArrayList@ stack = this.state.stack(layer);
                { Iterator@ jeach93 = additions.iterator(); while (jeach93.hasNext()) {
                    GDGameLayer@ addition = cast<GDGameLayer>(jeach93.next());
                    if (!stack.contains(addition)) {
                        stack.add(addition);
                    }
                } }
                break;
            }
        case "ObjectStack::ObjectStack::Remove": {
                ArrayList@ removals = ArrayList().jinit_ArrayList();
                this.collect(this.p(2), removals);
                this.state.stack(layer).removeAll(removals);
                break;
            }
        case "ObjectStack::ObjectStack::Clear":
                this.state.stack(layer).clear();
                break;
        case "ObjectStack::ObjectStack::Shuffle": {
                {
                    ArrayList@ cards = this.state.stack(layer);
                    for (int i = cards.size() - 1; i > 0; i--) {
                        int otherIndex = int(jdoubleToInt((Math::random() * double((i + 1)))));
                        GDGameLayer@ card = cast<GDGameLayer>(cards.get(i));
                        cards.set(i, cast<GDGameLayer>(cards.get(otherIndex)));
                        cards.set(otherIndex, card);
                    }
                    break;
                }
            }
        case "ThreeDFlip::ThreeDFlip::Flip":
                layer.gdObject.scaleX = -layer.gdObject.scaleX;
                break;
        case "ThreeDFlip::ThreeDFlip::FlipToSecond": {
                auto jo502 = this.state; jo502.flip(layer, ("yes" == this.p(2)) || ("true" == this.p(2)));
                break;
            }
        case "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity": {
                GDObjectSpawner@ owner = this.state.spawner(layer);
                owner.capacity = int(jdoubleToInt(this.adjusted(owner.capacity, 2)));
                break;
            }
        case "ObjectSpawner::ObjectSpawner::SetSpawnPeriod": {
                auto jo503 = this.state.spawner(layer); jo503.period = Math::max(0, this.n(2));
                break;
            }
        case "ObjectSpawner::ObjectSpawner::SpawnObject":
                this.state.spawner(layer).spawn(this.state, layer, this.spawnTarget_GDInstruction[0]);
                break;
        case "FlipX": {
                bool legacyFlip = ("yes" == this.p(1)) || ("oui" == this.p(1)) || Boolean::parseBoolean(this.p(1));
                layer.gdObject.scaleX = Math::abs(layer.gdObject.scaleX) * ((legacyFlip ? -1 : 1));
                break;
            }
        case "FlippableCapability::FlippableBehavior::FlipX":
        case "FlippableCapability::FlippableBehavior::FlipY": {
                bool flip = ("yes" == this.p(2)) || ("oui" == this.p(2)) || Boolean::parseBoolean(this.p(2));
                if (String::endsWith(this.type_GDInstruction, "FlipY")) {
                    layer.gdObject.scaleY = Math::abs(layer.gdObject.scaleY) * ((flip ? -1 : 1));
                } else {
                    layer.gdObject.scaleX = Math::abs(layer.gdObject.scaleX) * ((flip ? -1 : 1));
                }
                break;
            }
        case "MarchingSquares::MarchingSquaresBehavior::ClearField":
                layer.field.clear();
                break;
        case "MarchingSquares::MarchingSquaresBehavior::SetCellWidth": {
                auto jo504 = layer.field; auto jo505 = this.n(2); jo504.setCellSize(jo505, layer.field.cellHeight());
                break;
            }
        case "MarchingSquares::MarchingSquaresBehavior::SetCellHeight": {
                auto jo506 = layer.field; auto jo507 = layer.field.cellWidth(); jo506.setCellSize(jo507, this.n(2));
                break;
            }
        case "MarchingSquares::MarchingSquaresBehavior::SetFillOutside": {
                auto jo508 = layer.field; jo508.setFillOutside(this.copySetting(2));
                break;
            }
        case "MarchingSquares::MarchingSquaresBehavior::SetThreshold": {
                auto jo509 = layer.field; jo509.setThreshold(this.n(2));
                break;
            }
        case "MarchingSquares::MarchingSquaresBehavior::MergeField": {
                {
                    ArrayList@ fields = ArrayList().jinit_ArrayList();
                    this.collect(this.p(2), fields);
                    string operation = this.s(4);
                    { Iterator@ jeach94 = fields.iterator(); while (jeach94.hasNext()) {
                        GDGameLayer@ field = cast<GDGameLayer>(jeach94.next());
                        if (!field.isDestroyed()) {
                            layer.field.merge(field.field, operation);
                        }
                    } }
                    break;
                }
            }
        case "MarchingSquares::MarchingSquaresBehavior::TransformField": {
                auto jo510 = layer.field; auto jo511 = this.n(2); jo510.transform(jo511, this.n(3));
                break;
            }
        case "MarchingSquares::MarchingSquaresBehavior::FloodFrom":
        case "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom": {
                auto jo512 = layer.field; auto jo513 = this.n(2); auto jo514 = this.n(3); auto jo515 = this.n(4); auto jo516 = this.n(5); auto jo517 = (this.p(6).isEmpty() ? 0 : this.n(6)); jo512.flood(jo513, jo514, jo515, jo516, jo517, String::endsWith(this.type_GDInstruction, "::UpsidedownFloodFrom"));
                break;
            }
        case "Territory::Territory::Initialize":
                layer.field.initializeTerritory(19);
                break;
        case "PathPainter::PathPainter::DrawPathOnField": {
                {
                    if (!this.state.fieldPaths.containsKey(layer)) {
                        break;
                    }
                    ArrayList@ fields = ArrayList().jinit_ArrayList();
                    this.collect(this.p(2), fields);
                    { Iterator@ jeach95 = fields.iterator(); while (jeach95.hasNext()) {
                        GDGameLayer@ field = cast<GDGameLayer>(jeach95.next());
                        if (!field.isDestroyed()) {
                            (cast<GDFieldPath>(this.state.fieldPaths.get(layer))).deposit(field.field);
                        }
                    } }
                    break;
                }
            }
        case "PathPainter::PathPainter::Abort":
        case "PathPainter::PathPainter::Reset": {
                {
                    if (!this.state.fieldPaths.containsKey(layer)) {
                        break;
                    }
                    GDFieldPath@ path = cast<GDFieldPath>(this.state.fieldPaths.get(layer));
                    double cursorX = this.number("CursorX()");
                    double cursorY = this.number("CursorY()");
                    path.reset(String::endsWith(this.type_GDInstruction, "::Reset") && this.state.pointerDown("Left"), cursorX, cursorY);
                    path.display(layer, cursorX, cursorY);
                    break;
                }
            }
        case "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked":
                this.state.setSwitch(layer, !this.state.checked(layer));
                break;
        case "MarchingSquares::MarchingSquaresBehavior::ClampField": {
                auto jo518 = layer.field; auto jo519 = this.n(2); jo518.clamp(jo519, this.n(3));
                break;
            }
        case "MarchingSquares::MarchingSquaresBehavior::SetGridValue": {
                auto jo520 = layer.field; auto jo521 = int(jdoubleToInt(this.n(2))); auto jo522 = int(jdoubleToInt(this.n(3))); jo520.setGridValue(jo521, jo522, this.n(4));
                break;
            }
        case "MarchingSquares::MarchingSquaresBehavior::AddHill": {
                auto jo523 = layer.field; auto jo524 = this.n(2); auto jo525 = this.n(3); auto jo526 = this.n(4); auto jo527 = this.n(5); auto jo528 = this.n(6); auto jo529 = this.n(7); jo523.hill(jo524, jo525, jo526, jo527, jo528, jo529, this.s(8));
                break;
            }
        case "MarchingSquares::MarchingSquaresBehavior::AddLine": {
                auto jo530 = layer.field; auto jo531 = this.n(2); auto jo532 = this.n(3); auto jo533 = this.n(4); auto jo534 = this.n(5); auto jo535 = this.n(6); jo530.stroke(jo531, jo532, jo533, jo534, jo535, this.n(7), false);
                break;
            }
        case "MarchingSquares::MarchingSquaresBehavior::AddDisk":
        case "MarchingSquares::MarchingSquaresBehavior::MaskDisk": {
                double diskX = this.n(2);
                double diskY = this.n(3);
                auto jo536 = layer.field; auto jo537 = this.n(4); auto jo538 = this.n(5); auto jo539 = String::endsWith(this.type_GDInstruction, "MaskDisk"); jo536.stroke(diskX, diskY, diskX, diskY, jo537, jo538, jo539, String::endsWith(this.type_GDInstruction, "AddDisk") && ("Addition" == this.s(6)));
                break;
            }
        case "MarchingSquares::MarchingSquaresBehavior::DrawField":
                layer.field.draw();
                break;
        case "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes":
                layer.field.updateHitboxes();
                break;
        case "SnapToGrid::SnapObjectToVirtualGrid": {
                {
                    double cellWidth = this.n(2);
                    double cellHeight = this.n(3);
                    if (cellWidth <= 0.0 || cellHeight <= 0.0) {
                        break;
                    }
                    double offsetX = this.n(4);
                    double offsetY = this.n(5);
                    int x = int(Math::round(cellWidth * Math::floor((cellWidth == 0 ? jdiv(cellWidth, (double(layer.gdObject.X()) - offsetX)) : (double(layer.gdObject.X()) - offsetX) / cellWidth) + 0.5) + offsetX));
                    int y = int(Math::round(cellHeight * Math::floor((cellHeight == 0 ? jdiv(cellHeight, (double(layer.gdObject.Y()) - offsetY)) : (double(layer.gdObject.Y()) - offsetY) / cellHeight) + 0.5) + offsetY));
                    layer.setPosition(x, y, layer.getZP());
                    layer.updateGDObject(0);
                    break;
                }
            }
        case "PrimitiveDrawing::OutlineOpacity": {
                if ((cast<GDPrimitiveDrawing>(layer.primitiveDrawing) !is null)) {
                    GDPrimitiveDrawing@ outline = cast<GDPrimitiveDrawing>(layer.primitiveDrawing);
                    outline.outlineOpacity = Math::max(0, Math::min(255, int(jdoubleToInt(this.adjusted(outline.outlineOpacity, 1)))));
                }
                break;
            }
        case "PrimitiveDrawing::OutlineSize": {
                if (this.drawingStyle_GDInstruction && (cast<GDPrimitiveDrawing>(layer.primitiveDrawing) !is null)) {
                    GDPrimitiveDrawing@ outlines = cast<GDPrimitiveDrawing>(layer.primitiveDrawing);
                    outlines.outlineSize = Math::max(0, int(jdoubleToInt(this.adjusted(outlines.outlineSize, 1))));
                    break;
                }
                auto jo540 = layer.control(); jo540.thickness = Math::max(0, int(Math::round(this.adjusted(layer.control().thickness, 1))));
                break;
            }
        case "PrimitiveDrawing::Rectangle": {
                if (this.drawingStyle_GDInstruction && (cast<GDPrimitiveDrawing>(layer.primitiveDrawing) !is null)) {
                    GDPrimitiveDrawing@ rectangles = cast<GDPrimitiveDrawing>(layer.primitiveDrawing);
                    int ox = (rectangles.absolute ? layer.getXP() : 0);
                    int oy = (rectangles.absolute ? layer.getYP() : 0);
                    auto jo541 = int(jdoubleToInt(this.n(1))) - ox; auto jo542 = int(jdoubleToInt(this.n(2))) - oy; auto jo543 = int(jdoubleToInt(this.n(3))) - ox; rectangles.rectangle(jo541, jo542, jo543, int(jdoubleToInt(this.n(4))) - oy);
                    break;
                }
                this.state.addViewControl(layer);
                bool absolute = (cast<GDPrimitiveDrawing>(layer.primitiveDrawing) !is null) && (cast<GDPrimitiveDrawing>(layer.primitiveDrawing)).absolute;
                int shiftX = (absolute ? layer.getXP() : 0);
                int shiftY = (absolute ? layer.getYP() : 0);
                auto jo544 = layer.control(); auto jo545 = int(jdoubleToInt(this.n(1))) - shiftX; auto jo546 = int(jdoubleToInt(this.n(2))) - shiftY; auto jo547 = int(jdoubleToInt(this.n(3))) - shiftX; auto jo548 = int(jdoubleToInt(this.n(4))) - shiftY; jo544.rectangle(jo545, jo546, jo547, jo548, layer.control().outline);
                break;
            }
        case "PrimitiveDrawing::FillOpacity": {
                if (layer.field !is GDMarchingField::EMPTY) {
                    auto jo549 = layer.field; jo549.setFillOpacity(int(jdoubleToInt(this.adjusted(layer.field.fillOpacity(), 1))));
                }
                if ((cast<GDPrimitiveDrawing>(layer.primitiveDrawing) !is null)) {
                    GDPrimitiveDrawing@ painter = cast<GDPrimitiveDrawing>(layer.primitiveDrawing);
                    painter.fillOpacity = Math::max(0, Math::min(255, int(jdoubleToInt(this.adjusted(painter.fillOpacity, 1)))));
                }
                break;
            }
        case "PrimitiveDrawing::OutlineColor":
        case "PrimitiveDrawing::FillColor":
        case "PrimitiveDrawing::LineV2":
        case "PrimitiveDrawing::Line":
        case "PrimitiveDrawing::Circle": {
                if (layer.field !is GDMarchingField::EMPTY && (this.type_GDInstruction == "PrimitiveDrawing::FillColor")) {
                    auto jo550 = layer.field; jo550.setFillColor(GDRichText::rgb(this.s(1)));
                    break;
                }
                if ((cast<GDPrimitiveDrawing>(layer.primitiveDrawing) !is null)) {
                    GDPrimitiveDrawing@ drawing = cast<GDPrimitiveDrawing>(layer.primitiveDrawing);
                    if (String::endsWith(this.type_GDInstruction, "Color")) {
                        string rgb = this.s(1);
                        auto jo551 = String::endsWith(this.type_GDInstruction, "FillColor"); drawing.color(jo551, ((";;" == rgb) ? 0 : GDRichText::rgb(rgb)));
                    } else {
                        int originX = (drawing.absolute ? layer.getXP() : 0);
                        int originY = (drawing.absolute ? layer.getYP() : 0);
                        bool circle = String::endsWith(this.type_GDInstruction, "Circle");
                        auto jo552 = int(Math::round(this.n(1))) - originX; auto jo553 = int(Math::round(this.n(2))) - originY; auto jo554 = (circle ? 0 : int(Math::round(this.n(3))) - originX); auto jo555 = (circle ? 0 : int(Math::round(this.n(4))) - originY); drawing.draw(circle, jo552, jo553, jo554, jo555, int(Math::round(this.n((circle ? 3 : 5)))));
                    }
                }
                break;
            }
        case "Physics2::AddDistanceJoint":
        case "Physics2::AddRevoluteJointBetweenTwoBodies":
        case "Physics2::AddPrismaticJoint":
        case "Physics2::AddPulleyJoint":
        case "Physics2::AddGearJoint":
        case "Physics2::AddWheelJoint":
        case "Physics2::AddWeldJoint":
        case "Physics2::AddRopeJoint":
        case "Physics2::AddFrictionJoint":
        case "Physics2::AddMotorJoint": {
                int jointId = 0;
                if (("Physics2::AddGearJoint" == this.type_GDInstruction)) {
                    jointId = this.state.physics().gear(this);
                } else {
                    ArrayList@ partners = ArrayList().jinit_ArrayList();
                    this.collect(this.p((("Physics2::AddMotorJoint" == this.type_GDInstruction) ? 2 : 4)), partners);
                    if (partners.isEmpty()) {
                        break;
                    }
                    auto jo556 = this.state.physics(); auto jo557 = this.type_GDInstruction; jointId = jo556.connect(jo557, layer, this.sourceLayer(partners), this);
                }
                string output = this.p(int(this.parameters_GDInstruction.length()) - 1);
                if (jointId > 0 && !output.isEmpty()) {
                    this.variables.set(this.scene, output, Integer::valueOf(jointId));
                }
                break;
            }
        case "Physics2::AddMouseJoint": {
                auto jo558 = this.state.physics(); auto jo559 = this.n(2); auto jo560 = this.n(3); auto jo561 = (this.p(4).isEmpty() ? 500 : this.n(4)); auto jo562 = (this.p(5).isEmpty() ? 10 : this.n(5)); int handle = jo558.mouse(layer, jo559, jo560, jo561, jo562, (this.p(6).isEmpty() ? 1 : this.n(6)));
                if (!this.p(7).isEmpty()) {
                    auto jo563 = this.scene; auto jo564 = this.p(7); this.variables.set(jo563, jo564, Integer::valueOf(handle));
                }
                break;
            }
        case "Physics2::AddRevoluteJoint": {
                if (!this.state.physics().ready()) {
                    auto jo565 = this.state; jo565.afterSeconds(0, GDInstruction_j1().jinit_GDInstruction_j1(this));
                    break;
                }
                auto jo566 = this.state.physics(); auto jo567 = this.n(2); auto jo568 = this.n(3); auto jo569 = ("yes" == this.p(4)); auto jo570 = this.n(5); auto jo571 = this.n(6); auto jo572 = this.n(7); auto jo573 = ("yes" == this.p(8)); auto jo574 = this.n(9); int joint = jo566.pivot(layer, jo567, jo568, jo569, jo570, jo571, jo572, jo573, jo574, this.n(10));
                if (!this.p(11).isEmpty()) {
                    auto jo575 = this.scene; auto jo576 = this.p(11); this.variables.set(jo575, jo576, Integer::valueOf(joint));
                }
                break;
            }
        case "Physics2::SetFixedRotation": {
                auto jo577 = this.state.physics(); jo577.fixedRotation(layer, ("yes" == this.p(2)) || Boolean::parseBoolean(this.p(2)));
                break;
            }
        case "Physics2::SetDynamic":
                this.state.physics().dynamic(layer);
                break;
        case "Physics2::SetStatic":
                this.state.physics().stationaryMode(layer);
                break;
        case "Physics2::LinearVelocityX":
        case "Physics2::LinearVelocityY": {
                GDPhysicsWorld@ physics = this.state.physics();
                bool velocityX = String::endsWith(this.type_GDInstruction, "X");
                double v = this.speedValue(physics.velocity(layer, velocityX), 2);
                auto jo578 = (velocityX ? v : physics.velocity(layer, true)); physics.velocity(layer, jo578, (velocityX ? physics.velocity(layer, false) : v));
                break;
            }
        case "Physics2::LinearVelocityAngle": {
                double radians = Math::toRadians(this.n(2));
                double velocity = this.n(3);
                auto jo579 = this.state.physics(); auto jo580 = velocity * Math::cos(radians); jo579.velocity(layer, jo580, velocity * Math::sin(radians));
                break;
            }
        case "Physics2::LinearDamping": {
                auto jo581 = this.state.physics(); jo581.damping(layer, this.speedValue(this.state.physics().damping(layer), 2));
                break;
            }
        case "Physics2::ApplyForce": {
                auto jo582 = this.state.physics(); auto jo583 = this.n(2); auto jo584 = this.n(3); auto jo585 = this.n(4); jo582.forceAt(layer, jo583, jo584, jo585, this.n(5));
                break;
            }
        case "Physics2::ApplyPolarImpulse":
        case "Physics2::ApplyPolarForce": {
                double forceAngleRadians = Math::toRadians(this.n(2));
                double magnitude = this.n(3);
                if ((this.type_GDInstruction == "Physics2::ApplyPolarImpulse")) {
                    auto jo586 = this.state.physics(); auto jo587 = Math::cos(forceAngleRadians) * magnitude; auto jo588 = Math::sin(forceAngleRadians) * magnitude; auto jo589 = this.n(4); jo586.impulseAt(layer, jo587, jo588, jo589, this.n(5));
                } else {
                    auto jo590 = this.state.physics(); auto jo591 = Math::cos(forceAngleRadians) * magnitude; auto jo592 = Math::sin(forceAngleRadians) * magnitude; auto jo593 = this.n(4); jo590.forceAt(layer, jo591, jo592, jo593, this.n(5));
                }
                break;
            }
        case "Physics2::ApplyTorque": {
                auto jo594 = this.state.physics(); jo594.torque(layer, this.n(2));
                break;
            }
        case "Physics2::ApplyImpulse": {
                auto jo595 = this.state.physics(); auto jo596 = this.n(2); auto jo597 = this.n(3); auto jo598 = this.n(4); jo595.impulseAt(layer, jo596, jo597, jo598, this.n(5));
                break;
            }
        case "Physics2::ApplyImpulseTowardPosition": {
                auto jo599 = this.state.physics(); auto jo600 = this.n(2); auto jo601 = this.n(3); auto jo602 = this.n(4); auto jo603 = this.n(5); jo599.impulseToward(layer, jo600, jo601, jo602, jo603, this.n(6));
                break;
            }
        case "Physics2::ApplyForceTowardPosition": {
                auto jo604 = this.state.physics(); auto jo605 = this.n(2); auto jo606 = this.n(3); auto jo607 = this.n(4); auto jo608 = this.n(5); jo604.force(layer, jo605, jo606, jo607, jo608, this.n(6));
                break;
            }
        case "ActivateBehavior": {
                bool enabled = ("yes" == this.p(2)) || ("oui" == this.p(2)) || Boolean::parseBoolean(this.p(2));
                if (("PlatformerObject" == this.p(1))) {
                    this.state.platforms.active(layer, enabled);
                } else {
                    auto jo609 = this.state; jo609.enableBehavior(layer, this.p(1), enabled);
                }
                break;
            }
        case "PanelSpriteButton::PanelSpriteButton::Activate": {
                auto jo610 = this.state; jo610.enableBehavior(layer, "ButtonFSM", ("yes" == this.p(1)) || ("oui" == this.p(1)) || Boolean::parseBoolean(this.p(1)));
                break;
            }
        case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl": {
                auto jo611 = this.state; jo611.enableBehavior(layer, "Joystick", ("yes" == this.p(1)) || Boolean::parseBoolean(this.p(1)));
                break;
            }
        case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress": {
                if ((cast<SoftJoystickInterface>(layer.gdObject) !is null) && this.state.startedTouches() > 0) {
                    int id = this.state.startedId(0);
                    (cast<SoftJoystickInterface>(layer.gdObject)).setId(id);
                    auto jo612 = this.state.touchCoordinate(id, true) - layer.gdObject.width / 2; auto jo613 = this.state.touchCoordinate(id, false) - layer.gdObject.height / 2; layer.setPosition(jo612, jo613, layer.getZP());
                    layer.updateGDObject(0);
                    this.state.enableBehavior(layer, "Joystick", true);
                }
                break;
            }
        case "TileMap::SetAnimationSpeedScale":
                layer.tiledScene.speed = this.adjusted(layer.tiledScene.speed, 1);
                break;
        case "TileMap::SetDisplayMode":
                layer.tiledScene.mode = this.s(1);
                break;
        case "TileMap::SetLayerIndex":
                layer.tiledScene.index = int(jdoubleToInt(this.adjusted(layer.tiledScene.index, 1)));
                break;
        case "TileMap::SetTilemapJsonFile":
                layer.tiledScene.file = this.p(1);
                break;
        case "TopDownMovementBehavior::IgnoreDefaultControls": {
                auto jo614 = this.state.topDown; jo614.ignoreDefaultControls(layer, ("yes" == this.p(2)) || String::equalsIgnoreCase("true", this.p(2)));
                break;
            }
        case "TopDownMovementBehavior::MaxSpeed":
        case "TopDownMovementBehavior::Deceleration": {
                bool speedSetting = String::endsWith(this.type_GDInstruction, "::MaxSpeed");
                double motionSetting = this.state.topDown.setting(layer, speedSetting, this.initialMotionSetting_GDInstruction);
                auto jo615 = this.state.topDown; jo615.configure(layer, speedSetting, this.adjusted(motionSetting, 2));
                break;
            }
        case "TopDownMovementBehavior::SimulateLeftKey":
                this.state.topDown.control(layer, "Left");
                break;
        case "TopDownMovementBehavior::SimulateRightKey":
                this.state.topDown.control(layer, "Right");
                break;
        case "TopDownMovementBehavior::SimulateUpKey":
                this.state.topDown.control(layer, "Up");
                break;
        case "TopDownMovementBehavior::SimulateDownKey":
                this.state.topDown.control(layer, "Down");
                break;
        case "TopDownMovementBehavior::SimulateControl": {
                auto jo616 = this.state.topDown; jo616.control(layer, this.s(2));
                break;
            }
        case "AdvancedJump::HorizontalDash::SimulateDashKey": {
                auto jo617 = this.state; if (jo617.enabled(layer, this.p(1))) {
                    this.state.platforms.dash(layer);
                }
                break;
            }
        case "AdvancedJump::DiveDash::SimulateDiveKey": {
                auto jo618 = this.state; if (jo618.enabled(layer, this.p(1))) {
                    this.state.platforms.dive(layer);
                }
                break;
            }
        case "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey":
                this.state.hedgehog.control(layer, "Left");
                break;
        case "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey":
                this.state.hedgehog.control(layer, "Right");
                break;
        case "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey":
        case "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey":
                this.state.hedgehog.control(layer, "Jump");
                break;
        case "PlatformBehavior::SimulateLeftKey":
                this.state.platforms.control(layer, "Left");
                break;
        case "PlatformBehavior::SimulateRightKey":
                this.state.platforms.control(layer, "Right");
                break;
        case "PlatformBehavior::SimulateUpKey":
                this.state.platforms.control(layer, "Up");
                break;
        case "PlatformBehavior::SimulateDownKey":
                this.state.platforms.control(layer, "Down");
                break;
        case "PlatformBehavior::SimulateLadderKey":
                this.state.platforms.control(layer, "Ladder");
                break;
        case "PlatformBehavior::SimulateJumpKey":
                this.state.platforms.control(layer, "Jump");
                break;
        case "Tween::StopTween": {
                auto jo619 = this.state.tweens; auto jo620 = this.s(2); jo619.stop(layer, jo620, ("yes" == this.p(3)) || Boolean::parseBoolean(this.p(3)));
                break;
            }
        case "Tween::TweenBehavior::AddObjectVariableTween3": {
                auto jo621 = this.state.tweens; auto jo622 = this.s(2); auto jo623 = this.structurePath(this.p(3)); auto jo624 = this.n(4); auto jo625 = this.s(5); auto jo626 = this.state.sceneTime(); auto jo627 = jdoubleToLong((1000.0 * this.n(6))); jo621.startVariable(layer, jo622, jo623, this.variables, jo624, jo625, jo626, jo627, ("yes" == this.p(7)) || Boolean::parseBoolean(this.p(7)));
                break;
            }
        case "Tween::TweenBehavior::AddObjectOpacityTween3": {
                auto jo628 = this.state.tweens; auto jo629 = this.s(3); auto jo630 = this.n(4); auto jo631 = this.s(5); auto jo632 = this.state.sceneTime(); auto jo633 = jdoubleToLong((1000.0 * this.n(6))); jo628.startOpacity(layer, jo629, jo630, jo631, jo632, jo633, ("yes" == this.p(7)) || Boolean::parseBoolean(this.p(7)));
                break;
            }
        case "Tween::TweenBehavior::AddObjectOpacityTween2":
        case "Tween::AddObjectOpacityTween": {
                auto jo634 = this.state.tweens; auto jo635 = this.s(2); auto jo636 = this.n(3); auto jo637 = this.s(4); auto jo638 = this.state.sceneTime(); auto jo639 = jdoubleToLong((this.n(5) * double(((String::endsWith(this.type_GDInstruction, "Tween2") ? 1000 : 1))))); jo634.startOpacity(layer, jo635, jo636, jo637, jo638, jo639, ("yes" == this.p(6)) || ("oui" == this.p(6)) || Boolean::parseBoolean(this.p(6)));
                break;
            }
        case "Tween::TweenBehavior::AddObjectScaleTween2":
        case "Tween::AddObjectScaleTween": {
                auto jo640 = this.state.tweens; auto jo641 = this.s(2); auto jo642 = this.n(3); auto jo643 = this.n(4); auto jo644 = this.s(5); auto jo645 = this.state.sceneTime(); auto jo646 = Math::round(this.n(6) * double(((String::endsWith(this.type_GDInstruction, "Tween2") ? 1000 : 1)))); jo640.startScale(layer, jo641, jo642, jo643, jo644, jo645, jo646, ("yes" == this.p(7)) || ("oui" == this.p(7)) || Boolean::parseBoolean(this.p(7)));
                break;
            }
        case "Tween::AddObjectAngleTween": {
                auto jo647 = this.state.tweens; auto jo648 = this.s(2); auto jo649 = this.n(3); auto jo650 = this.s(4); auto jo651 = this.state.sceneTime(); auto jo652 = jdoubleToLong(this.n(5)); jo647.startAngle(layer, jo648, jo649, jo650, jo651, jo652, ("yes" == this.p(6)) || ("oui" == this.p(6)));
                break;
            }
        case "Tween::TweenBehavior::AddObjectPositionTween2":
        case "Tween::AddObjectPositionTween": {
                auto jo653 = this.state.tweens; auto jo654 = this.s(2); auto jo655 = this.n(3); auto jo656 = this.n(4); auto jo657 = this.s(5); auto jo658 = this.state.sceneTime(); auto jo659 = jdoubleToLong((this.n(6) * double(((String::endsWith(this.type_GDInstruction, "Tween2") ? 1000 : 1))))); jo653.startPosition(layer, jo654, jo655, jo656, jo657, jo658, jo659, ("yes" == this.p(7)) || ("oui" == this.p(7)));
                break;
            }
        case "Tween::TweenBehavior::AddObjectPositionXTween2":
        case "Tween::TweenBehavior::AddObjectPositionYTween2": {
                auto jo660 = this.state.tweens; auto jo661 = this.s(2); auto jo662 = String::endsWith(this.type_GDInstruction, "XTween2"); auto jo663 = this.n(3); auto jo664 = this.s(4); auto jo665 = this.state.sceneTime(); auto jo666 = jdoubleToLong((this.n(5) * 1000.0)); jo660.start(layer, jo661, jo662, jo663, jo664, jo665, jo666, ("yes" == this.p(6)) || ("oui" == this.p(6)) || Boolean::parseBoolean(this.p(6)));
                break;
            }
        case "Tween::AddObjectPositionXTween":
        case "Tween::AddObjectPositionYTween": {
                auto jo667 = this.state.tweens; auto jo668 = this.s(2); auto jo669 = String::endsWith(this.type_GDInstruction, "XTween"); auto jo670 = this.n(3); auto jo671 = this.s(4); auto jo672 = this.state.sceneTime(); auto jo673 = jdoubleToLong(this.n(5)); jo667.start(layer, jo668, jo669, jo670, jo671, jo672, jo673, ("yes" == this.p(6)) || ("oui" == this.p(6)));
                break;
            }
        case "SetCenter":
        case "SetCenterX":
        case "SetCenterY": {
                int x = ((this.type_GDInstruction == "SetCenterY") ? layer.getXP() : this.centerPosition(layer.getXP(), layer.gdObject.width, 1));
                int jo674; int y = ((this.type_GDInstruction == "SetCenterX") ? layer.getYP() : (((jo674 = layer.getYP()) == jo674 || true) ? this.centerPosition(jo674, layer.gdObject.height, ((this.type_GDInstruction == "SetCenter") ? 3 : 1)) : this.centerPosition(jo674, layer.gdObject.height, ((this.type_GDInstruction == "SetCenter") ? 3 : 1))));
                layer.setPosition(x, y, layer.getZP());
                layer.updateGDObject(0);
                break;
            }
        case "PlatformBehavior::MaxSpeed": {
                auto jo675 = this.state.platforms; jo675.setMaximumSpeed(layer, this.speedValue(this.state.platforms.maximumSpeed(layer), 2));
                break;
            }
        case "SpineObject::SpineObject::SetAnimation": {
                float duration = float(this.adjusted(layer.gdObject.animationMixingDuration, 1));
                if (Float::isFinite(duration)) {
                    layer.gdObject.animationMixingDuration = Math::max(0.0f, duration);
                }
                break;
            }
        case "ChangeAnimationSpeedScale":
        case "AnimatableCapability::AnimatableBehavior::SetSpeedScale": {
                auto jo676 = layer.gdObject; jo676.timeScale = float(this.speedValue(layer.gdObject.timeScale, (("ChangeAnimationSpeedScale" == this.type_GDInstruction) ? 1 : 2)));
                break;
            }
        case "Show":
        case "Hide":
                layer.setVisible((this.type_GDInstruction == "Show"));
                break;
        case "PauseAnimation":
        case "AnimatableCapability::AnimatableBehavior::PauseAnimation":
                layer.pauseAnimation();
                break;
        case "PlayAnimation":
        case "AnimatableCapability::AnimatableBehavior::PlayAnimation":
                layer.animationPaused = false;
                break;
        case "ChangeSprite":
                layer.changeFrame(int(jdoubleToInt(this.n(2))));
                break;
        case "ChangeAnimation":
        case "AnimatableCapability::AnimatableBehavior::SetIndex": {
                int animationOperand = (("ChangeAnimation" == this.type_GDInstruction) ? 2 : 3);
                if (("=" == this.p(animationOperand - 1)) && String::startsWith(this.p(animationOperand), "\"")) {
                    auto jo677 = layer.gdObject; auto jo678 = layer.gdObject; if (jo677.setAnimation(jo678.getAnimation(this.s(animationOperand)))) {
                        layer.resetAnimation();
                    }
                    break;
                }
                int oldAnimation = layer.gdObject.animation;
                int change = int(jdoubleToInt(this.n(animationOperand)));
                int nextAnimation = 0;
                switch (this.p(animationOperand - 1)) {
                case "+":
                        nextAnimation = oldAnimation + change;
                        break;
                case "-":
                        nextAnimation = oldAnimation - change;
                        break;
                case "*":
                        nextAnimation = oldAnimation * change;
                        break;
                case "/":
                        if (change == 0) {
                            return;
                        }
                        nextAnimation = (change == -1 ? jdiv(change, oldAnimation) : oldAnimation / change);
                        break;
                default:
                        nextAnimation = change;
                }
                if (layer.gdObject.setAnimationByIndex(nextAnimation)) {
                    layer.resetAnimation();
                }
                break;
            }
        case "AnimatableCapability::AnimatableBehavior::SetName":
        case "SetAnimationName": {
                int nameIndex = ((this.type_GDInstruction == "SetAnimationName") ? 1 : 3);
                auto jo679 = layer.gdObject; auto jo680 = layer.gdObject; if (jo679.setAnimation(jo680.getAnimation(this.s(nameIndex)))) {
                    layer.resetAnimation();
                }
                break;
            }
        case "TextContainerCapability::TextContainerBehavior::SetValue":
                layer.setText(this.s(3));
                break;
        case "TextInput::TextInputObject::Focus":
                GDTextInputFocus::getInstance().focus(layer);
                break;
        case "TextInput::TextInputObject::SetText":
        case "TextObject::String":
                layer.setText((("+" == this.p(1)) ? layer.Text() + this.s(2) : this.s(2)));
                break;
        case "PlatformBehavior::JumpSpeed": {
                auto jo681 = this.state.platforms; jo681.jumpSpeed(layer, this.adjusted(this.state.platforms.jumpSpeed(layer), 2));
                break;
            }
        case "PlatformBehavior::Gravity": {
                auto jo682 = this.state.platforms; jo682.gravity(layer, this.adjusted(this.state.platforms.gravity(layer), 2));
                break;
            }
        case "PlatformBehavior::MaxFallingSpeed": {
                auto jo683 = this.state.platforms; jo683.maxFall(layer, this.adjusted(this.state.platforms.maxFall(layer), 2));
                break;
            }
        case "PlatformBehavior::JumpSustainTime": {
                auto jo684 = this.state.platforms; jo684.sustain(layer, this.adjusted(this.state.platforms.sustain(layer), 2));
                break;
            }
        case "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight": {
                auto jo685 = this.state.platforms; jo685.jumpHeight(layer, this.n(2));
                break;
            }
        case "PlatformerTrajectory::PlatformerEvaluator::DrawJump": {
                {
                    ArrayList@ jumpPainters = ArrayList().jinit_ArrayList();
                    this.collect(this.p(2), jumpPainters);
                    { Iterator@ jeach96 = jumpPainters.iterator(); while (jeach96.hasNext()) {
                        GDGameLayer@ jumpPainter = cast<GDGameLayer>(jeach96.next());
                        if ((cast<GDPrimitiveDrawing>(jumpPainter.primitiveDrawing) !is null)) {
                            this.state.platforms.drawJump(layer, cast<GDPrimitiveDrawing>(jumpPainter.primitiveDrawing));
                        }
                    } }
                    break;
                }
            }
        case "PrimitiveDrawing::Drawer::ClearShapes":
                if ((cast<GDPrimitiveDrawing>(layer.primitiveDrawing) !is null)) {
                    (cast<GDPrimitiveDrawing>(layer.primitiveDrawing)).clearShapes();
                }
                break;
        case "PlatformBehavior::SetCanJump":
                this.state.platforms.allowJump(layer);
                break;
        case "PlatformBehavior::SimulateControl": {
                auto jo686 = this.state.platforms; jo686.control(layer, this.s(2));
                break;
            }
        case "ChangeLayer": {
                {
                    string destination = this.s(1);
                    GDObject@ anyType = layer.gdObject;
                    if ((destination == anyType.gdLayerName)) {
                        break;
                    }
                    int offset = this.state.layerDepthOffset(destination);
                    anyType.gdLayerName = destination;
                    if (offset > 200 || anyType.placementDepthBase > 200) {
                        int logical = anyType.zOrder - anyType.placementDepthBase;
                        anyType.placementDepthBase = offset;
                        anyType.zOrder = logical + offset;
                        if (layer.getZP() != anyType.zOrder) {
                            auto jo687 = layer.getXP(); layer.setPosition(jo687, layer.getYP(), anyType.zOrder);
                            this.state.updateDepth(layer);
                        }
                    }
                    break;
                }
            }
        case "SetXY":
        case "MettreXY": {
                if (("+" == this.p(1)) && ("+" == this.p(3))) {
                    auto jo688 = this.state.eventForces; auto jo689 = this.n(2); auto jo690 = this.n(4); jo688.moveBy(layer, jo689, jo690, this.util.globalsGameTickTimeDelayHelper.timeDelta);
                    break;
                }
                int nextX = int(jdoubleToInt((this.n(2) * double(((("*" == this.p(1)) ? layer.gdObject.X() : 1))))));
                int nextY = int(jdoubleToInt((this.n(4) * double(((("*" == this.p(3)) ? layer.gdObject.Y() : 1))))));
                layer.gdObject.setX(nextX);
                layer.gdObject.setY(nextY);
                layer.updatePosition();
                break;
            }
        case "SetX":
        case "SetY":
        case "MettreX":
        case "MettreY": {
                bool horizontal = (this.type_GDInstruction == "MettreX") || (this.type_GDInstruction == "SetX");
                int current = (horizontal ? layer.gdObject.X() : layer.gdObject.Y());
                double operand = this.n(2);
                int result = 0;
                switch (this.p(1)) {
                case "=":
                case "":
                        result = int(jdoubleToInt(operand));
                        break;
                case "+":
                        result = int(jdoubleToInt((double(current) + operand)));
                        break;
                case "-":
                        result = int(jdoubleToInt((double(current) - operand)));
                        break;
                case "*":
                        result = int(jdoubleToInt((double(current) * operand)));
                        break;
                case "/":
                        if (operand == 0.0) {
                            return;
                        }
                        result = int(jdoubleToInt(((operand == 0 ? jdiv(operand, double(current)) : double(current) / operand))));
                        break;
                default:
                        jthrow(IllegalArgumentException().jinit_IllegalArgumentException(this.p(1)));
                }
                if (horizontal) {
                    layer.gdObject.setX(result);
                } else {
                    layer.gdObject.setY(result);
                }
                layer.updatePosition();
                break;
            }
        case "VideoAction::Play":
                layer.gdObject.video.play();
                break;
        case "VideoAction::Pause":
                layer.gdObject.video.pause();
                break;
        case "VideoAction::Mute": {
                auto jo691 = layer.gdObject.video; jo691.mute(String::equalsIgnoreCase("yes", this.p(1)) || String::equalsIgnoreCase("true", this.p(1)));
                break;
            }
        case "VideoAction::Loop": {
                auto jo692 = layer.gdObject.video; jo692.loop(String::equalsIgnoreCase("yes", this.p(1)) || String::equalsIgnoreCase("true", this.p(1)));
                break;
            }
        case "VideoAction::SetVolume": {
                auto jo693 = layer.gdObject.video; jo693.volume(this.adjusted(layer.gdObject.video.volume(), 1));
                break;
            }
        case "VideoAction::SetTime": {
                auto jo694 = layer.gdObject.video; jo694.seek(this.adjusted(layer.gdObject.video.time(), 1));
                break;
            }
        case "ModVarObjet":
        case "SetNumberObjectVariable": {
                string field = (String::contains(this.p(1), "[") ? this.structurePath(this.p(1)) : this.p(1));
                double number = this.n(3);
                double priorNumber = (("=" == this.p(2)) || !this.variables.has(layer.gdObject, field) ? 0 : (cast<Number>(this.variables.get(layer.gdObject, field))).doubleValue());
                double updated = 0.0;
                switch (this.p(2)) {
                case "+":
                        updated = priorNumber + number;
                        break;
                case "-":
                        updated = priorNumber - number;
                        break;
                case "*":
                        updated = priorNumber * number;
                        break;
                case "/":
                        if (number == 0.0) {
                            return;
                        }
                        updated = (number == 0 ? jdiv(number, priorNumber) : priorNumber / number);
                        break;
                default:
                        updated = number;
                }
                this.variables.set(layer.gdObject, field, Double::valueOf(updated));
                break;
            }
        case "Bounce::Bounce::BounceOff":
        case "Bounce::Bounce::BounceOffHorizontally":
        case "Bounce::Bounce::BounceOffVertically":
                this.bounce(layer);
                break;
        case "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue": {
                auto jo695 = layer.control(); jo695.setMaximum(this.adjusted(layer.control().maximum(), 1));
                break;
            }
        case "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue":
                if (layer.viewControl.isMeter()) {
                    auto jo696 = layer.control(); jo696.setValue(this.adjusted(layer.control().value(), 1));
                    break;
                }
                layer.setBarValue(this.adjusted(layer.barValue(), 1));
                break;
        case "ResourceBar::ResourceBar::SetValue":
                layer.setBarValue(this.adjusted(layer.barValue(), 1));
                break;
        case "AbilityBar::AbilityBar::AddAbility": {
                auto jo697 = this.s(1); auto jo698 = this.s(2); auto jo699 = this.s(3); auto jo700 = this.s(4); auto jo701 = this.n(5); layer.abilities.add(jo697, jo698, jo699, jo700, jo701, int(jdoubleToInt(this.n(6))));
                break;
            }
        case "AbilityBar::AbilityBar::SetLocked": {
                auto jo702 = this.s(1); layer.abilities.lock(jo702, ("yes" == this.p(2)) || ("oui" == this.p(2)) || Boolean::parseBoolean(this.p(2)));
                break;
            }
        case "AbilityBar::AbilityBar::SetHighlighted": {
                auto jo703 = this.s(1); layer.abilities.highlight(jo703, ("yes" == this.p(2)) || ("oui" == this.p(2)) || Boolean::parseBoolean(this.p(2)));
                break;
            }
        case "AbilityBar::AbilityBar::ResetAllCooldowns":
                layer.abilities.reset();
                break;
        case "ScoreCounter::ScoreCounter::SetScore":
                layer.setScore(this.adjusted(layer.score(), 1));
                break;
        case "PanelSpriteButton::PanelSpriteButton::SetLabelText": {
                auto jo704 = layer.gdObject; auto jo705 = layer.gdObject; if (jo704.setAnimation(jo705.getAnimation(this.s(1)))) {
                    layer.resetAnimation();
                }
                break;
            }
        case "TextObject::Text::SetFontSize": {
                auto jo706 = layer.textStyle(); jo706.fontPixels = this.adjusted(layer.textStyle().fontPixels, 1);
                layer.textStyle().refreshDimensions();
                break;
            }
        case "TextObject::Scale": {
                auto jo707 = layer.textStyle(); jo707.fontScale = Math::abs(this.adjusted(layer.textStyle().fontScale, 1));
                layer.textStyle().refreshDimensions();
                break;
            }
        case "TextObject::WrappingWidth": {
                auto jo708 = layer.textStyle(); jo708.naturalWrap = this.adjusted(layer.textStyle().naturalWrap, 1);
                layer.textStyle().refreshDimensions();
                break;
            }
        case "BBText::SetWrappingWidth": {
                auto jo709 = layer.textStyle(); jo709.wrap = Math::max(0, int(jdoubleToInt(this.adjusted(layer.textStyle().wrap, 1))));
                break;
            }
        case "BBText::SetColor": {
                auto jo710 = layer.textStyle(); jo710.color = GDRichText::rgb(this.s(1));
                break;
            }
        case "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX":
        case "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY":
        case "OrbitingObjects::OrbitingObjectEmitter::SetQuantity":
        case "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed":
        case "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed":
        case "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects":
                this.orbit(layer);
                break;
        case "ScalableCapability::ScalableBehavior::SetY":
        case "ChangeScaleHeight": {
                auto jo711 = layer.gdObject; jo711.scaleY = float(Math::max(0, this.adjusted(layer.gdObject.scaleY, ((this.type_GDInstruction == "ChangeScaleHeight") ? 1 : 2))));
                layer.setScalable();
                layer.updateGDObject(0);
                layer.updateSize();
                break;
            }
        case "ScalableCapability::ScalableBehavior::SetX":
        case "ChangeScaleWidth":
                layer.setScaleWidth(float(Math::max(0, this.adjusted(layer.gdObject.scaleX, ((this.type_GDInstruction == "ChangeScaleWidth") ? 1 : 2)))));
                break;
        case "ChangeScale": {
                float scaleValue = float(this.n(2));
                layer.gdObject.scaleX = scaleValue;
                layer.gdObject.scaleY = scaleValue;
                layer.updateSize();
                break;
            }
        case "LevelSelector::LevelSelector::SetUnlockedLevelCount":
                layer.selector.unlocked = int(jdoubleToInt(this.adjusted(layer.selector.unlocked, 1)));
                break;
        case "LevelSelector::LevelSelector::SetStarsFromArray": {
                string starPath = this.structurePath(this.p(1));
                JObject@ stars = this.variables.get(this.owner(starPath), starPath);
                if ((cast<JArray_JObject>(stars) !is null)) {
                    layer.selector.setStars(jarrayOf_JObject(stars));
                }
                break;
            }
        case "LevelSelector::LevelSelector::GoToPageOfLevel":
                layer.selector.goToLevel(int(jdoubleToInt(this.n(1))));
                break;
        case "SetZOrder":
        case "ChangePlan": {
                double operandZ = this.n(2);
                auto jo712 = layer.gdObject; jo712.zOrder = int(jdoubleToInt(((("+" == this.p(1)) ? double(layer.gdObject.zOrder) + operandZ : (("-" == this.p(1)) ? double(layer.gdObject.zOrder) - operandZ : operandZ)))));
                if (("=" == this.p(1))) {
                    layer.gdObject.zOrder += layer.gdObject.placementDepthBase;
                }
                if (layer.getZP() != layer.gdObject.zOrder) {
                    layer.moveDXYZ(0, 0, layer.gdObject.zOrder - layer.getZP());
                    this.state.updateDepth(layer);
                }
                break;
            }
        case "Health::Health::Hit": {
                JObject@[]@ hitArgs = array<JObject@> = {jboxRef(ref(@this.healthDefaults_GDInstruction)), layer, jbox(this.p(1)), Double::valueOf(this.n(2)), jbox(this.p(3)), jbox(this.p(4))};
                (cast<GDNode>(this.behaviorExpressions_GDInstruction.get(jbox(this.type_GDInstruction)))).processExtensionParams(hitArgs, array<int>(6), array<int64>(6), array<float>(6));
                break;
            }
        case "Health::Health::SetHealth": {
                JObject@[]@ healthArgs = array<JObject@> = {jbox(""), layer, jbox(this.p(1)), Double::valueOf(this.n(2))};
                (cast<GDNode>(this.behaviorExpressions_GDInstruction.get(jbox(this.type_GDInstruction)))).processExtensionParams(healthArgs, array<int>(4), array<int64>(4), array<float>(4));
                break;
            }
        case "Turret::Turret::MoveClockwise": {
                auto jo713 = layer.gdObject; jo713.turret(this.p(1)).moveClockwise();
                break;
            }
        case "Turret::Turret::MoveCounterClockwise": {
                auto jo714 = layer.gdObject; jo714.turret(this.p(1)).moveCounterClockwise();
                break;
            }
        case "Turret::Turret::MoveToward": {
                auto jo715 = layer.gdObject; auto jo716 = jo715.turret(this.p(1)); auto jo717 = layer.gdObject; auto jo718 = this.n(2); auto jo719 = this.n(3); jo716.moveToward(jo717, jo718, jo719, this.n(4));
                break;
            }
        case "Turret::Turret::SetAimingAngleToward": {
                auto jo720 = layer.gdObject; auto jo721 = jo720.turret(this.p(1)); auto jo722 = this.n(2); jo721.aimToward(layer, jo722, this.n(3));
                break;
            }
        case "Turret::Turret::SetAimingAngle": {
                auto jo723 = layer.gdObject; auto jo724 = jo723.turret(this.p(1)); jo724.aim(layer, this.n(2));
                break;
            }
        case "PutAroundObject": {
                {
                    ArrayList@ centers = ArrayList().jinit_ArrayList();
                    this.collect(this.p(1), centers);
                    if (centers.isEmpty()) {
                        break;
                    }
                    GDObject@ pivot = this.sourceLayer(centers).gdObject;
                    double radius = this.n(2);
                    double bearing = Math::toRadians(this.n(3));
                    auto jo725 = int(Math::round(double(pivot.CenterX()) + radius * Math::cos(bearing))) - layer.gdObject.width / 2; auto jo726 = int(Math::round(double(pivot.CenterY()) + radius * Math::sin(bearing))) - layer.gdObject.height / 2; layer.setPosition(jo725, jo726, layer.getZP());
                    layer.updateGDObject(0);
                    break;
                }
            }
        case "PutAroundPosition": {
                {
                    double radius = this.n(3);
                    double bearing = Math::toRadians(this.n(4));
                    auto jo727 = int(Math::round(this.n(1) + radius * Math::cos(bearing))) - layer.gdObject.width / 2; auto jo728 = int(Math::round(this.n(2) + radius * Math::sin(bearing))) - layer.gdObject.height / 2; layer.setPosition(jo727, jo728, layer.getZP());
                    layer.updateGDObject(0);
                    break;
                }
            }
        case "MagneticEffect::MagneticEffect::StopAttraction":
                this.state.attracted.remove(layer);
                break;
        case "MagneticEffect::MagneticEffect::Attraction": {
                ArrayList@ magnets = ArrayList().jinit_ArrayList();
                this.collect(this.p(2), magnets);
                if (magnets.isEmpty()) {
                    break;
                }
                GDGameLayer@ magnet = this.sourceLayer(magnets);
                double magneticX = double(magnet.gdObject.CenterX() - layer.gdObject.CenterX());
                double magneticY = double(magnet.gdObject.CenterY() - layer.gdObject.CenterY());
                double separation = Math::hypot(magneticX, magneticY);
                if (separation < this.n(3)) {
                    this.state.attracted.put(layer, Boolean::TRUE);
                }
                if (this.state.attracted.containsKey(layer)) {
                    if (separation == 0.0 || GDInstruction::intersects(layer, magnet)) {
                        this.state.eventForces.stop(layer);
                    } else {
                        double speed = this.n(4);
                        if (Double::isFinite(speed)) {
                            this.state.eventForces.impulse(layer, Math::toDegrees(Math::atan2(magneticY, magneticX)), speed, this.util.globalsGameTickTimeDelayHelper.timeDelta);
                        }
                    }
                    if (!("yes" == this.p(5)) && !Boolean::parseBoolean(this.p(5)) && this.n(3) <= separation) {
                        this.state.attracted.remove(layer);
                    }
                }
                break;
            }
        case "RectangleMovement::RectangleMovement::ToogleClockwise":
                layer.rectanglePath.toggle();
                break;
        case "RectangleMovement::RectangleMovement::TeleportToCorner":
                layer.rectanglePath.corner(this.s(2));
                break;
        case "RectangleMovement::RectangleMovement::SetLeft":
        case "RectangleMovement::RectangleMovement::SetRight":
        case "RectangleMovement::RectangleMovement::SetTop":
        case "RectangleMovement::RectangleMovement::SetBottom":
        case "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration":
        case "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration": {
                auto jo729 = String::substring(this.type_GDInstruction, String::lastIndexOf(this.type_GDInstruction, uint16(':')) + 1); layer.rectanglePath.set(jo729, this.n(2));
                break;
            }
        case "CurvedMovement::SpeedPathMovement::SetPath": {
                auto jo730 = this.state.curves; auto jo731 = this.s(2); jo730.assign(layer, jo731, ("yes" == this.p(4)) || ("true" == this.p(4)));
                break;
            }
        case "CurvedMovement::SpeedPathMovement::SetPositionOnPath": {
                auto jo732 = this.state.curves; jo732.position(layer, this.n(3));
                break;
            }
        case "CurvedMovement::SpeedPathMovement::AccelarateAt": {
                auto jo733 = this.state.curves; auto jo734 = this.n(2); jo733.accelerate(layer, jo734, this.n(3));
                break;
            }
        case "TourneVers":
        case "AddForceTowardObject":
        case "AddForceVers": {
                ArrayList@ destinations = ArrayList().jinit_ArrayList();
                this.collect(this.p(1), destinations);
                if (destinations.isEmpty()) {
                    break;
                }
                GDObject@ target = (cast<GDGameLayer>(destinations.get(0))).gdObject;
                double heading = Math::toDegrees(Math::atan2(target.CenterY() - layer.gdObject.CenterY(), target.CenterX() - layer.gdObject.CenterX()));
                if (("TourneVers" == this.type_GDInstruction)) {
                    if (target.CenterX() != layer.gdObject.CenterX() || target.CenterY() != layer.gdObject.CenterY()) {
                        layer.gdObject.setAngle(int16(Math::round(heading)), layer);
                    }
                    break;
                }
                if (this.n(3) == 0.0) {
                    auto jo735 = this.state.eventForces; auto jo736 = this.n(2); jo735.impulse(layer, heading, jo736, this.util.globalsGameTickTimeDelayHelper.timeDelta);
                } else if ((this.type_GDInstruction == "AddForceTowardObject") && ("1" == this.p(3))) {
                    auto jo737 = this.state.eventForces; jo737.add(layer, heading, this.n(2));
                } else {
                    auto jo738 = this.n(2); layer.AddForceUsingPolarCoordinates(heading, jo738, this.n(3));
                }
                break;
            }
        case "AddForceAL":
                if ((this.accumulatedForce_GDInstruction || this.createdOrbitTarget_GDInstruction || String::contains(this.p(2), ".Value(")) && this.n(3) != 0.0) {
                    auto jo739 = this.state.eventForces; auto jo740 = this.n(1); jo739.add(layer, jo740, this.n(2));
                } else if (this.n(3) == 0.0 && !String::contains(this.p(1), "LinearVelocityAngle(")) {
                    auto jo741 = this.state.eventForces; auto jo742 = this.n(1); auto jo743 = this.n(2); jo741.impulse(layer, jo742, jo743, this.util.globalsGameTickTimeDelayHelper.timeDelta);
                } else {
                    auto jo744 = (String::contains(this.p(1), "LinearVelocityAngle(") ? layer.linearVelocityAngle() : this.n(1)); auto jo745 = this.n(2); layer.AddForceUsingPolarCoordinates(jo744, jo745, this.n(3));
                }
                break;
        case "AddForceXY": {
                double forceX = this.n(1);
                double forceY = this.n(2);
                if (("1" == this.p(3))) {
                    this.state.eventForces.setVelocity(layer, forceX, forceY);
                } else {
                    this.state.eventForces.impulseXY(layer, forceX, forceY, this.util.globalsGameTickTimeDelayHelper.timeDelta, this.state.frameIndex());
                }
                break;
            }
        case "Delete":
                if (this.unlinkOnDelete_GDInstruction) {
                    GDInstruction::unlinkAll(layer);
                }
                this.state.forgetStroke(layer);
                this.state.flock.remove(layer);
                layer.setDestroyed(true);
                break;
        case "PauseObjectTimer":
        case "UnPauseObjectTimer": {
                auto jo746 = this.state; auto jo747 = this.s(1); jo746.pauseObjectTimer(layer, jo747, ("PauseObjectTimer" == this.type_GDInstruction));
                break;
            }
        case "RemoveObjectTimer": {
                auto jo748 = this.state; jo748.removeObjectTimer(layer, this.s(1));
                break;
            }
        case "ResetObjectTimer": {
                auto jo749 = this.state; jo749.resetObjectTimer(layer, this.s(1));
                break;
            }
        case "DrawPathfinding::DrawPathfinding::DrawPathfinding":
                @layer.pathOverlay = this.state.paths;
                break;
        case "PathfindingBehavior::MaxSpeed": {
                auto jo750 = this.state.paths; jo750.setSpeedLimit(layer, this.adjusted(this.state.paths.limit(layer), 2));
                break;
            }
        case "CharacterMovement::ChooseAnimationDirection": {
                bool walking = this.state.topDown.moving(layer);
                auto jo751 = this.state; bool navigating = jo751.enabled(layer, this.p(2)) && this.state.navigation.distanceSquared(layer) > 9;
                auto jo752 = this.state; jo752.enableBehavior(layer, this.p(4), walking);
                auto jo753 = this.state; jo753.enableBehavior(layer, this.p(5), navigating);
                if (!walking && !navigating && layer.gdObject.setAnimation(layer.gdObject.getAnimation("Idle"))) {
                    layer.resetAnimation();
                }
                break;
            }
        case "NavMeshPathfinding::MoveTo": {
                auto jo754 = this.state; if (jo754.enabled(layer, this.p(1))) {
                    auto jo755 = this.state.navigation; auto jo756 = int(Math::round(this.n(2))); jo755.destination(layer, jo756, int(Math::round(this.n(3))));
                }
                break;
            }
        case "PathfindingBehavior::SetDestination": {
                auto jo757 = this.state.paths; auto jo758 = int(jdoubleToInt(this.n(3))); jo757.destination(layer, jo758, int(jdoubleToInt(this.n(4))));
                break;
            }
        case "MultitouchJoystick::MultitouchJoystick::ActivateJoystick":
                if (!this.creationBindings_GDInstruction.isEmpty()) {
                    this.state.activateJoystick(layer, cast<GDExtensionObjectList>(this.creationBindings_GDInstruction.get(0)));
                }
                break;
        case "RotateTowardAngle": {
                double fromAngle = double(layer.gdObject.Angle());
                double angleDistance = Math::IEEEremainder(this.n(1) - fromAngle, 360);
                double turnLimit = (this.n(2) == 0.0 ? 180 : Math::abs(this.n(2)) * this.util.TimeDelta());
                layer.gdObject.setAngle(int16(Math::round(fromAngle + Math::max(-turnLimit, Math::min(turnLimit, angleDistance)))), layer);
                break;
            }
        case "TiledUnitsBar::TiledUnitsBar::SetValue":
                layer.setUnits(this.n(2));
                break;
        case "TiledSpriteObject::XOffset":
                layer.textureOffsetX = this.adjusted(layer.textureOffsetX, 1);
                break;
        case "TiledSpriteObject::YOffset":
                layer.textureOffsetY = this.adjusted(layer.textureOffsetY, 1);
                break;
        case "SeparateFromObjects": {
                ArrayList@ barriers = ArrayList().jinit_ArrayList();
                this.collect(this.p(1), barriers);
                { Iterator@ jeach97 = barriers.iterator(); while (jeach97.hasNext()) {
                    GDGameLayer@ barrier = cast<GDGameLayer>(jeach97.next());
                    if (barrier !is layer && !barrier.isDestroyed()) {
                        if (this.state.navigation.containsObstacle(barrier)) {
                            this.state.topDown.useNavigationCollision(layer);
                        } else {
                            this.state.topDown.separate(layer, barrier);
                        }
                    }
                } }
                break;
            }
        case "AddForceTowardPosition": {
                double aimX = this.n(1) - double(layer.gdObject.CenterX());
                double aimY = this.n(2) - double(layer.gdObject.CenterY());
                if (aimX != 0.0 || aimY != 0.0) {
                    double targetHeading = Math::toDegrees(Math::atan2(aimY, aimX));
                    if (("1" == this.p(4))) {
                        auto jo759 = this.state.eventForces; jo759.add(layer, targetHeading, this.n(3));
                    } else {
                        auto jo760 = this.state.eventForces; auto jo761 = this.n(3); jo760.impulse(layer, targetHeading, jo761, this.util.globalsGameTickTimeDelayHelper.timeDelta);
                    }
                }
                break;
            }
        case "TourneVersPos":
        case "RotateTowardPosition": {
                double dx = this.n(1) - double(layer.gdObject.X()) - layer.gdObject.width * 0.5;
                double dy = this.n(2) - double(layer.gdObject.Y()) - layer.gdObject.height * 0.5;
                if (dx != 0.0 || dy != 0.0) {
                    double destination = Math::toDegrees(Math::atan2(dy, dx));
                    double speed = Math::abs(this.n(3));
                    double limit = (speed == 0.0 ? 180 : speed * this.util.TimeDelta());
                    double rotation = Math::IEEEremainder(destination - double(layer.gdObject.Angle()), 360);
                    double angle = layer.gdObject.Angle() + Math::max(-limit, Math::min(limit, rotation));
                    layer.gdObject.setAngle(int16(Math::round(angle)), layer);
                }
                break;
            }
        case "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked": {
                string setting = (int(this.parameters_GDInstruction.length()) > 2 && !this.p(2).isEmpty() ? this.p(2) : this.p(1));
                this.state.setSwitch(layer, String::equalsIgnoreCase("yes", setting) || Boolean::parseBoolean(setting));
                break;
            }
        case "DraggablePhysics::DraggablePhysics::SetMouseButton": {
                auto jo762 = this.state.physics(); jo762.dragButton(layer, this.s(3));
                break;
            }
        case "DraggablePhysics::DraggablePhysics::ReleaseDrag":
                this.state.physics().release(layer);
                break;
        case "DraggablePhysics::DraggablePhysics::SetMaxForce":
        case "DraggablePhysics::DraggablePhysics::SetFrequency":
        case "DraggablePhysics::DraggablePhysics::SetDamping": {
                auto jo763 = this.state.physics(); auto jo764 = String::substring(this.type_GDInstruction, String::lastIndexOf(this.type_GDInstruction, "::") + 2); jo763.dragSetting(layer, jo764, this.n(3));
                break;
            }
        case "FaceForward::FaceForward::SetRotationSpeed": {
                auto jo765 = layer.gdObject; auto jo766 = "__behavior." + this.p(1) + ".RotationSpeed"; this.variables.set(jo765, jo766, Double::valueOf(this.n(2)));
                break;
            }
        case "PanelSpriteSlider::PanelSpriteSlider::SetValue": {
                auto jo767 = this.state.panelControls; jo767.set(layer, this.n(2));
                break;
            }
        case "PanelSpriteSlider::PanelSpriteSlider::Activate": {
                auto jo768 = this.state; jo768.enableBehavior(layer, "PanelSpriteSlider", ("yes" == this.p(1)) || ("oui" == this.p(1)) || Boolean::parseBoolean(this.p(1)));
                break;
            }
        case "Checkbox::Checkbox::SetChecked": {
                auto jo769 = layer.control(); jo769.setChecked(this.copySetting(2));
                break;
            }
        case "DraggableSliderControl::DraggableSliderControl::SetValue": {
                auto jo770 = this.n(2); double inputValue = Math::min(jo770, (cast<JDouble>(this.state.sliderMaximum.getOrDefault(layer, Double::valueOf(Double::MAX_VALUE)))).doubleValue());
                this.state.sliderValues.put(layer, Double::valueOf(inputValue));
                if (this.state.hasViewControl(layer)) {
                    layer.control().setValue(inputValue);
                }
                break;
            }
        case "DraggableSliderControl::DraggableSliderControl::SetValueMax": {
                {
                    double maximum = this.n(2);
                    this.state.sliderMaximum.put(layer, Double::valueOf(maximum));
                    this.state.sliderValues.put(layer, Double::valueOf(Math::min(maximum, (cast<JDouble>(this.state.sliderValues.getOrDefault(layer, Double::valueOf(0.0)))).doubleValue())));
                    if (this.state.hasViewControl(layer)) {
                        layer.control().setMaximum(maximum);
                    }
                    break;
                }
            }
        case "BitmapText::SetTint":
                layer.bitmapText.setTint(GDInstruction::tintColor(this.s(1)));
                break;
        case "BitmapText::BitmapTextObject::SetText":
                layer.bitmapText.setText(((("+" == this.p(1)) ? layer.bitmapText.text() : "")) + this.s(2));
                break;
        case "BehaviorRemapper::RemapForPlatformer::SetCustom": {
                auto jo771 = this.state.platforms; auto jo772 = this.p(2); auto jo773 = this.p(3); auto jo774 = this.p(4); auto jo775 = this.p(5); jo771.mapControls(layer, jo772, jo773, jo774, jo775, this.p(6));
                break;
            }
        case "Recolorizer::SpriteRecolorizer::Recolorize":
        case "Recolorizer::PanelSpriteRecolorizer::Recolorize":
        case "Recolorizer::TiledSpriteRecolorizer::Recolorize":
                this.recolor(layer);
                break;
        case "Recolorizer::SpriteRecolorizer::ResetColor":
        case "Recolorizer::PanelSpriteRecolorizer::ResetColor":
        case "Recolorizer::TiledSpriteRecolorizer::ResetColor":
                @layer.recolorizer = GDRecolorizer::EMPTY;
                break;
        case "ChangeColor": {
                int tint = (String::contains(this.p(1), "RandomColor::") ? (int(0xff000000) | this.util.Random(int(0xffffff))) : GDInstruction::tintColor(this.s(1)));
                @layer.gdObject.basicColor = this.util.createTint(tint);
                layer.setBasicColor(layer.gdObject.basicColor);
                break;
            }
        case "ResizableCapability::ResizableBehavior::SetWidth":
        case "ResizableCapability::ResizableBehavior::SetHeight": {
                bool changeWidth = String::endsWith(this.type_GDInstruction, "::SetWidth");
                int dimension = Math::max(0, int(Math::round(this.adjusted((changeWidth ? layer.gdObject.width : layer.gdObject.height), 2))));
                layer.gdObject.updateSize((changeWidth ? dimension : layer.gdObject.width), (changeWidth ? layer.gdObject.height : dimension));
                layer.updateSize();
                break;
            }
        case "TiledSpriteObject::Width": {
                auto jo776 = layer.gdObject; auto jo777 = Math::max(0, int(Math::round(this.adjusted(layer.gdObject.width, 1)))); jo776.updateSize(jo777, layer.gdObject.height);
                layer.updateSize();
                break;
            }
        case "OpacityCapability::OpacityBehavior::SetValue":
        case "TiledSpriteObject::SetOpacity":
        case "PanelSpriteButton::PanelSpriteButton::SetOpacity":
        case "BitmapText::BitmapTextObject::SetOpacity":
        case "Opacity": {
                int operatorIndex = ((this.type_GDInstruction == "OpacityCapability::OpacityBehavior::SetValue") ? 2 : 1);
                double value = this.n(operatorIndex + 1);
                double opacity = 0.0;
                switch (this.p(operatorIndex)) {
                case "+":
                        opacity = layer.gdObject.opacity + value;
                        break;
                case "-":
                        opacity = layer.gdObject.opacity - value;
                        break;
                case "*":
                        opacity = layer.gdObject.opacity * value;
                        break;
                case "/":
                        opacity = (value == 0.0 ? layer.gdObject.opacity : (value == 0 ? jdiv(value, layer.gdObject.opacity) : layer.gdObject.opacity / value));
                        break;
                default:
                        opacity = value;
                }
                layer.gdObject.opacity = float(Math::max(0, Math::min(255, opacity)));
                layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta);
                break;
            }
        case "ScalableCapability::ScalableBehavior::SetValue": {
                float scale = float(this.adjusted(layer.gdObject.scaleX, 2));
                layer.gdObject.scaleX = scale;
                layer.gdObject.scaleY = scale;
                layer.setScalable();
                layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta);
                break;
            }
        case "Rotate": {
                auto jo778 = this.state.eventForces; jo778.rotate(layer, this.n(1) * this.util.TimeDelta());
                break;
            }
        case "ChangeDirection":
        case "SetAngle": {
                double delta = this.n(2);
                int16 previous = layer.gdObject.Angle();
                auto jo779 = layer.gdObject; jo779.setAngle(int16(jdoubleToInt(((("+" == this.p(1)) ? double(previous) + delta : (("-" == this.p(1)) ? double(previous) - delta : delta))))), layer);
                break;
            }
        case "Arreter":
        case "ClearForces":
                this.state.eventForces.stop(layer);
                break;
        case "SetStringObjectVariable": {
                GDObject@ jo780; GDObject@ jo781; string prefix = (("+" == this.p(2)) && (((@jo780 = layer.gdObject) is null || true) && this.variables.has(jo780, this.p(1))) ? (((@jo781 = layer.gdObject) is null || true) ? this.variables.get(jo781, this.p(1)).toString() : this.variables.get(jo781, this.p(1)).toString()) : "");
                auto jo782 = layer.gdObject; auto jo783 = this.p(1); this.variables.set(jo782, jo783, jbox(prefix + this.s(3)));
                break;
            }
        case "CancellableDraggable::CancellableDraggable::CancelLastDragging":
        case "CancellableDraggable::CancellableDraggable::CancelLastDraggingS": {
                if (this.selection.size() == 1 || this.state.dropped(layer)) {
                    double milliseconds = this.n(2) * double(((String::endsWith(this.type_GDInstruction, "DraggingS") ? 1000 : 1)));
                    auto jo784 = this.state; auto jo785 = Math::round(milliseconds); jo784.cancelDrag(layer, jo785, this.s(3));
                }
                break;
            }
        case "Sticker::Sticker::Unstick":
                this.state.unstick(layer);
                break;
        case "Sticker::Sticker::Stick": {
                ArrayList@ bases = ArrayList().jinit_ArrayList();
                this.collect(this.p(2), bases);
                if (!bases.isEmpty()) {
                    GDGameLayer@ base = this.sourceLayer(bases);
                    if (int(this.instanceFilters.length()) > 0 && bases.size() > 1) {
                        { Iterator@ jeach98 = bases.iterator(); while (jeach98.hasNext()) {
                            GDGameLayer@ candidate = cast<GDGameLayer>(jeach98.next());
                            if (GDInstruction::intersects(layer, candidate)) {
                                @base = candidate;
                                break;
                            }
                        } }
                    }
                    this.state.stick(layer, base);
                }
                break;
            }
        case "SetObjectVariableAsBoolean":
        case "SetBooleanObjectVariable":
                if (String::equalsIgnoreCase("Toggle", this.p(2))) {
                    auto jo786 = layer.gdObject; this.toggle(jo786, this.p(1));
                } else {
                    auto jo787 = layer.gdObject; auto jo788 = this.p(1); this.variables.set(jo787, jo788, Boolean::valueOf(Boolean::parseBoolean(this.p(2)) || ("yes" == this.p(2))));
                }
                break;
        case "ToggleObjectVariableAsBoolean": {
                auto jo789 = layer.gdObject; this.toggle(jo789, this.p(1));
                break;
            }
        case "PushStringToObjectVariable": {
                auto jo790 = layer.gdObject; auto jo791 = this.p(1); this.variables.pushString(jo790, jo791, this.s(2));
                break;
            }
        case "ObjectVariableRemoveAt": {
                auto jo792 = layer.gdObject; auto jo793 = this.p(1); this.variables.resize(jo792, jo793, int(jdoubleToInt(this.n(2))), 0, false);
                break;
            }
        case "PushNumberToObjectVariable": {
                auto jo794 = layer.gdObject; auto jo795 = this.p(1); this.variables.resize(jo794, jo795, 0, this.n(2), true);
                break;
            }
        default: {
                string effect = this.s(1);
                if (!layer.gdObject.hasEffect(effect)) {
                    return;
                }
                HashMap@ effects = this.state.effects(layer);
                if ((this.type_GDInstruction == "EnableEffect")) {
                    effects.put(jbox(effect), jbox(Boolean::toString(("yes" == this.p(2)) || ("oui" == this.p(2)))));
                } else {
                    auto jo796 = jbox(effect + "/" + this.s(2)); effects.put(jo796, jbox(((this.type_GDInstruction == "SetEffectDoubleParameter") ? Double::toString(this.n(3)) : this.s(3))));
                }
                this.applyEffectColor(layer, effect, effects);
            }
        }
    }
    

    void applyEffectColor(GDGameLayer@ layer, string jp_effect, HashMap@ effects)
    {
        string effect = jp_effect;
        string color = jstringOf(effects.getOrDefault(jbox(effect + "/color"), jbox("")));
        if (("false" == jstringOf(effects.get(jbox(effect))))) {
            if ((effect == jstringOf(effects.get(jbox("/activeColor")))) && this.state.originalColors.containsKey(layer)) {
                @layer.gdObject.basicColor = cast<BasicColor>(this.state.originalColors.remove(layer));
                layer.setBasicColor(layer.gdObject.basicColor);
                effects.remove(jbox("/activeColor"));
            }
            return;
        }
        if (color.isEmpty()) {
            return;
        }
        int argb = 0;
        try {
            argb = GDInstruction::tintColor(color);
        } catch {
            Throwable@ jex3 = jcatch();
            if (cast<NumberFormatException>(jex3) !is null) {
                NumberFormatException@ invalidColor = cast<NumberFormatException>(jex3);
            return;
            }
            else { jthrow(jex3); }
        }
        if (!this.state.originalColors.containsKey(layer)) {
            this.state.originalColors.put(layer, layer.gdObject.basicColor);
        }
        effects.put(jbox("/activeColor"), jbox(effect));
        @layer.gdObject.basicColor = SmallBasicColorCacheFactory::getInstance().getAndOrCreate(argb);
        layer.setBasicColor(layer.gdObject.basicColor);
    }
    

    double expressionProperty(GDObject@ anyType, string name)
    {
        if (("ClampCamera" == this.type_GDInstruction) || ("SetCameraCenterX" == this.type_GDInstruction) || ("SetCameraCenterY" == this.type_GDInstruction)) {
            if (("X" == name)) {
                return double(anyType.X() + this.state.cameraLeft(anyType.gdLayerName) - this.state.projectedOrigin(anyType.gdLayerName, true));
            }
            if (("Y" == name)) {
                return double(anyType.Y() + this.state.cameraTop(anyType.gdLayerName) - this.state.projectedOrigin(anyType.gdLayerName, false));
            }
        }
        return GDInstructionOperands::expressionProperty(anyType, name);
    }
    

    GDGameLayer@ pickedViewLayer()
    {
        { auto@ jeach99 = this.context; for (uint jindex99 = 0; jindex99 < jeach99.length(); jindex99++) {
            GDGameLayer@ layer = jeach99[jindex99];
            if (layer !is null && this.selection.contains(layer)) {
                return layer;
            }
        } }
        return (cast<GDGameLayer>(this.selection.get(0)));
    }
    

    void clampCamera()
    {
        string name = this.s(5);
        int width = this.util.SceneWindowWidth();
        int height = this.util.SceneWindowHeight();
        double zoom = this.state.cameraZoom(name);
        int visibleWidth = Math::max(1, int(Math::round((zoom == 0 ? jdiv(zoom, double(width)) : double(width) / zoom))));
        int visibleHeight = Math::max(1, int(Math::round((zoom == 0 ? jdiv(zoom, double(height)) : double(height) / zoom))));
        int dx = (width - visibleWidth) / 2;
        int dy = (height - visibleHeight) / 2;
        int left = int(jdoubleToInt(this.n(1))) - dx;
        int top = int(jdoubleToInt(this.n(2))) - dy;
        int right = int(jdoubleToInt(this.n(3))) - dx;
        int bottom = int(jdoubleToInt(this.n(4))) - dy;
        this.state.limitFollow(name, left, top, right, bottom, visibleWidth, visibleHeight);
        auto jo799 = GDInstruction::clamp(this.state.cameraLeft(name), left, right, visibleWidth); this.setCameraOrigin(name, jo799, GDInstruction::clamp(this.state.cameraTop(name), top, bottom, visibleHeight));
    }
    

    bool moveCamera(bool horizontal)
    {
        string name = this.s(3);
        int left = this.state.cameraLeft(name);
        int top = this.state.cameraTop(name);
        int halfSize = ((horizontal ? this.util.SceneWindowWidth() : this.util.SceneWindowHeight())) / 2;
        int center = ((horizontal ? left : top)) + halfSize;
        double operand = this.n(2);
        int next = 0;
        switch (this.p(1)) {
        case "+":
                next = int(jdoubleToInt((double(center) + operand)));
                break;
        case "-":
                next = int(jdoubleToInt((double(center) - operand)));
                break;
        case "*":
                next = int(jdoubleToInt((double(center) * operand)));
                break;
        case "/":
                if (operand == 0.0) {
                    return false;
                }
                next = int(jdoubleToInt(((operand == 0 ? jdiv(operand, double(center)) : double(center) / operand))));
                break;
        case "=":
        case "":
                next = int(jdoubleToInt(operand));
                break;
        default:
                jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Camera operator " + this.p(1)));
        }
        if (this.roomView_GDInstruction) {
            this.state.centerWorldView(name, (horizontal ? next - halfSize : left), (horizontal ? top : next - halfSize));
        } else {
            this.setCameraOrigin(name, (horizontal ? next - halfSize : left), (horizontal ? top : next - halfSize));
        }
        return true;
    }
    

    void setCameraOrigin(string name, int nextX, int nextY)
    {
        if (this.state.hasPhysics() || this.state.platforms.hasBodies()) {
            this.state.centerWorldView(name, nextX, nextY);
            return;
        }
        int deltaX = this.state.cameraLeft(name) - nextX;
        int deltaY = this.state.cameraTop(name) - nextY;
        if (deltaX == 0 && deltaY == 0) {
            return;
        }
        AllBinaryGameLayerManager@ manager = this.state.layerManager;
        if (manager !is null) {
            for (int i = 0; i < manager.getSize(); i++) {
                if ((cast<GDGameLayer>(manager.getLayerAt(i)) !is null)) {
                    GDGameLayer@ layer = cast<GDGameLayer>(manager.getLayerAt(i));
                    if ((name == layer.gdObject.gdLayerName)) {
                        auto jo800 = layer.getXP() + deltaX; auto jo801 = layer.getYP() + deltaY; layer.setPosition(jo800, jo801, layer.getZP());
                        layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta);
                    }
                }
            }
        }
        this.state.cameraX.put(jbox(name), Integer::valueOf(nextX));
        this.state.cameraY.put(jbox(name), Integer::valueOf(nextY));
    }
    

    bool castViewRay(GDGameLayer@[]@ picked)
    {
        if (!this.state.hasViewRay) {
            jthrow(IllegalStateException().jinit_IllegalStateException("Camera view ray unavailable"));
        }
        double range = this.n(2);
        if (!(0.0 < range)) {
            return false;
        }
        auto jo802 = this.p(1); this.collect(jo802, this.selection);
        int best = -1;
        double nearest = Double::POSITIVE_INFINITY;
        for (int index = 0; index < this.selection.size(); index++) {
            GDGameLayer@ layer = cast<GDGameLayer>(this.selection.get(index));
            if (layer.isDestroyed()) {
                continue;
            }
            GDObject@ anyType = layer.gdObject;
            if (!this.variables.has(anyType, "ProjectionDepth")) {
                continue;
            }
            double z = (cast<Number>(this.variables.get(anyType, "ProjectionZ"))).doubleValue();
            double depth = (cast<Number>(this.variables.get(anyType, "ProjectionDepth"))).doubleValue();
            double hit = GDInstruction::boxHit(this.state, range, anyType.X(), anyType.Y(), anyType.X2(), anyType.Y2(), z, depth);
            if (hit < nearest) {
                nearest = hit;
                best = index;
            }
        }
        if (best < 0) {
            return false;
        }
        this.state.intersectionX = this.state.rayX + nearest * this.state.rayDX;
        this.state.intersectionY = this.state.rayY + nearest * this.state.rayDY;
        this.pick(picked, cast<GDGameLayer>(this.selection.get(best)));
        return true;
    }
    

    GDInstruction@ withRayMask(string name, int animation, double[]@[]@ polygons)
    {
        GDInstruction_RayMask@[]@ masks = array<GDInstruction_RayMask@>(int(this.rayMasks_GDInstruction.length()) + 1);
        System::arraycopy(@this.rayMasks_GDInstruction, 0, @masks, 0, int(this.rayMasks_GDInstruction.length()));
        @masks[int(this.rayMasks_GDInstruction.length())] = GDInstruction_RayMask().jinit_GDInstruction_RayMask(name, animation, polygons);
        @this.rayMasks_GDInstruction = masks;
        return this;
    }
    

    double spriteHit(GDObject@ anyType, double x, double y, double dx, double dy, bool far)
    {
        { auto@ jeach100 = this.rayMasks_GDInstruction; for (uint jindex100 = 0; jindex100 < jeach100.length(); jindex100++) {
            GDInstruction_RayMask@ mask = jeach100[jindex100];
            if (!(mask.name == anyType.name) || mask.animation != anyType.animation) {
                continue;
            }
            if (anyType.scaleX == 0.0f || anyType.scaleY == 0.0f) {
                return Double::NaN;
            }
            double originX = double((anyType.scaleX < 0.0f ? anyType.X2() : anyType.X()));
            double originY = double((anyType.scaleY < 0.0f ? anyType.Y2() : anyType.Y()));
            double best = Double::NaN;
            { auto@ jeach101 = mask.polygons; for (uint jindex101 = 0; jindex101 < jeach101.length(); jindex101++) {
                double[]@ polygon = jeach101[jindex101];
                double t = GDInstruction::hitPolygon(polygon, jdiv(double(anyType.scaleX), (x - originX)), jdiv(double(anyType.scaleY), (y - originY)), jdiv(double(anyType.scaleX), dx), jdiv(double(anyType.scaleY), dy), far);
                if (Double::isNaN(best) || ((far ? best < t : t < best))) {
                    best = t;
                }
            } }
            return best;
        } }
        return GDInstruction::hit(x, y, dx, dy, anyType.X(), anyType.Y(), anyType.X2(), anyType.Y2(), far);
    }
    

    bool raycast(GDGameLayer@[]@ picked)
    {
        double x = this.n(1);
        double y = this.n(2);
        bool polar = (this.type_GDInstruction == "Raycast");
        double first = this.n(3);
        double second = this.n(4);
        double dx = (polar ? Math::cos(Math::toRadians(first)) * second : first - x);
        double dy = (polar ? Math::sin(Math::toRadians(first)) * second : second - y);
        bool far = this.inverted_GDInstruction;
        double best = double((far ? -1 : 2));
        int found = -1;
        for (int i = 0; i < this.selection.size(); i++) {
            GDObject@ anyType = (cast<GDGameLayer>(this.selection.get(i))).gdObject;
            double radians = Math::toRadians((polar ? anyType.Angle() : 0));
            double cos = Math::cos(radians);
            double sin = Math::sin(radians);
            double ox = x + this.originX_GDInstruction * Math::abs(anyType.scaleX) - anyType.CenterX();
            double oy = y + this.originY_GDInstruction * Math::abs(anyType.scaleY) - anyType.CenterY();
            double fraction = this.spriteHit(anyType, double(anyType.CenterX()) + ox * cos + oy * sin, double(anyType.CenterY()) + oy * cos - ox * sin, dx * cos + dy * sin, dy * cos - dx * sin, far);
            if ((far ? best <= fraction : fraction <= best)) {
                best = fraction;
                found = i;
            }
        }
        if (found < 0) {
            return false;
        }
        auto jo803 = this.scene; auto jo804 = this.p(5); this.variables.set(jo803, jo804, Double::valueOf(x + best * dx));
        auto jo805 = this.scene; auto jo806 = this.p(6); this.variables.set(jo805, jo806, Double::valueOf(y + best * dy));
        if (this.resultNode_GDInstruction >= 0) {
            GDInstanceSelection@ hits = this.state.picks(this.resultNode_GDInstruction);
            { Iterator@ jeach102 = this.selection.iterator(); while (jeach102.hasNext()) {
                GDGameLayer@ target = cast<GDGameLayer>(jeach102.next());
                hits.consider(target);
            } }
            hits.include(cast<GDGameLayer>(this.selection.get(found)));
        }
        this.pick(picked, cast<GDGameLayer>(this.selection.get(found)));
        return true;
    }
}

namespace GDInstruction
{
    const int BOMB_CELL = 48;
    const int BOMB_CLEARANCE = 59;
    const int BOMB_DEPTH = 10;

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NO_PICK = array<GDGameLayer@>(0);
        @jcell_NO_ORBIT = GDInstructionState_Orbit().jinit_GDInstructionState_Orbit();
        @jcell_NO_RECOLOR_IMAGES = GDInstruction::jnewArray2_GDWorldImage(0, 0);
        @jcell_NO_RECOLOR_NAMES = jnewArray2_String(0, 0);
        @jcell_NO_SAVE_BINDINGS = GDSceneSave_Definition().jinit_GDSceneSave_Definition();
        @jcell_NO_TESTER_CONTROLS = jnewArray2_String(0, 0);
        @jcell_NO_DEFAULTS = array<string>(0);
        @jcell_NO_HEALTH_DEFAULTS = jnewArray2_String(0, 0);
        @jcell_NO_CONTACT = array<double>(0);
        
        
        
        @jcell_NO_MASKS = array<GDInstruction_RayMask@>(0);
    }

    GDGameLayer@[]@ jcell_NO_PICK;
    GDGameLayer@[]@ get_NO_PICK() property { jclinit(); return jcell_NO_PICK; }
    void set_NO_PICK(GDGameLayer@[]@ value) property { jclinit(); @jcell_NO_PICK = value; }

    GDInstructionState_Orbit@ jcell_NO_ORBIT;
    GDInstructionState_Orbit@ get_NO_ORBIT() property { jclinit(); return jcell_NO_ORBIT; }
    void set_NO_ORBIT(GDInstructionState_Orbit@ value) property { jclinit(); @jcell_NO_ORBIT = value; }

    GDWorldImage@[]@[]@ jcell_NO_RECOLOR_IMAGES;
    GDWorldImage@[]@[]@ get_NO_RECOLOR_IMAGES() property { jclinit(); return jcell_NO_RECOLOR_IMAGES; }
    void set_NO_RECOLOR_IMAGES(GDWorldImage@[]@[]@ value) property { jclinit(); @jcell_NO_RECOLOR_IMAGES = value; }

    string[]@[]@ jcell_NO_RECOLOR_NAMES;
    string[]@[]@ get_NO_RECOLOR_NAMES() property { jclinit(); return jcell_NO_RECOLOR_NAMES; }
    void set_NO_RECOLOR_NAMES(string[]@[]@ value) property { jclinit(); @jcell_NO_RECOLOR_NAMES = value; }

    GDSceneSave_Definition@ jcell_NO_SAVE_BINDINGS;
    GDSceneSave_Definition@ get_NO_SAVE_BINDINGS() property { jclinit(); return jcell_NO_SAVE_BINDINGS; }
    void set_NO_SAVE_BINDINGS(GDSceneSave_Definition@ value) property { jclinit(); @jcell_NO_SAVE_BINDINGS = value; }

    string[]@[]@ jcell_NO_TESTER_CONTROLS;
    string[]@[]@ get_NO_TESTER_CONTROLS() property { jclinit(); return jcell_NO_TESTER_CONTROLS; }
    void set_NO_TESTER_CONTROLS(string[]@[]@ value) property { jclinit(); @jcell_NO_TESTER_CONTROLS = value; }

    string[]@ jcell_NO_DEFAULTS;
    string[]@ get_NO_DEFAULTS() property { jclinit(); return jcell_NO_DEFAULTS; }
    void set_NO_DEFAULTS(string[]@ value) property { jclinit(); @jcell_NO_DEFAULTS = value; }

    string[]@[]@ jcell_NO_HEALTH_DEFAULTS;
    string[]@[]@ get_NO_HEALTH_DEFAULTS() property { jclinit(); return jcell_NO_HEALTH_DEFAULTS; }
    void set_NO_HEALTH_DEFAULTS(string[]@[]@ value) property { jclinit(); @jcell_NO_HEALTH_DEFAULTS = value; }

    double[]@ jcell_NO_CONTACT;
    double[]@ get_NO_CONTACT() property { jclinit(); return jcell_NO_CONTACT; }
    void set_NO_CONTACT(double[]@ value) property { jclinit(); @jcell_NO_CONTACT = value; }

    GDInstruction_RayMask@[]@ jcell_NO_MASKS;
    GDInstruction_RayMask@[]@ get_NO_MASKS() property { jclinit(); return jcell_NO_MASKS; }
    void set_NO_MASKS(GDInstruction_RayMask@[]@ value) property { jclinit(); @jcell_NO_MASKS = value; }

    GDWorldImage@[]@[]@ jnewArray2_GDWorldImage(int a, int b)
    {
        GDWorldImage@[]@[]@ result = array<GDWorldImage@[]@>(a);
        for (int i = 0; i < a; i++) { @result[i] = array<GDWorldImage@>(b); }
        return result;
    }
    

    JObject@ copyValue(JObject@ source)
    {
        if ((cast<Map>(source) !is null)) {
            HashMap@ result = HashMap().jinit_HashMap();
            Map@ values = cast<Map>(source);
            { Iterator@ jeach4 = values.keySet().iterator(); while (jeach4.hasNext()) {
                JObject@ key = jeach4.next();
                auto jo38 = jbox(key.toString()); result.put(jo38, GDInstruction::copyValue(values.get(key)));
            } }
            return result;
        }
        if ((cast<ArrayList>(source) !is null)) {
            ArrayList@ copy = ArrayList().jinit_ArrayList();
            { Iterator@ jeach5 = cast<ArrayList>(source).iterator(); while (jeach5.hasNext()) {
                JObject@ child = jeach5.next();
                copy.add(GDInstruction::copyValue(child));
            } }
            return copy;
        }
        if (jclass_isArray(jClassName(source))) {
            int length = Array::getLength(source);
            string component = jclass_getComponentType(jClassName(source));
            JObject@ copy = Array::newInstance(component, length);
            if (jclass_isPrimitive(component)) {
                System::arraycopy(@source, 0, @copy, 0, length);
            } else {
                for (int i = 0; i < length; i++) {
                    JObject@ child = Array::get(source, i);
                    if (child !is null) {
                        Array::set(copy, i, GDInstruction::copyValue(child));
                    }
                }
            }
            return copy;
        }
        return source;
    }
    

    bool tileOverlap(GDGameLayer@ map, double left, double top, double right, double bottom)
    {
        int[]@ surfaces = map.tileSurfaces;
        for (int i = 0; i < int(surfaces.length()); i += 4) {
            if (double(map.getXP() + surfaces[i]) < right && double(map.getYP() + surfaces[i + 1]) < bottom && left < double(map.getXP() + surfaces[i + 2]) && top < double(map.getYP() + surfaces[i + 3])) {
                return true;
            }
        }
        return false;
    }
    

    bool intersectsTiles(GDGameLayer@ map, GDGameLayer@ other)
    {
        int[]@ surfaces = other.tileSurfaces;
        if (surfaces is GDGameLayer::NO_TILE_SURFACES) {
            auto jo403 = GDInstructionOperands::property(other.gdObject, "BoundingBoxLeft"); auto jo404 = GDInstructionOperands::property(other.gdObject, "BoundingBoxTop"); auto jo405 = GDInstructionOperands::property(other.gdObject, "BoundingBoxRight"); return GDInstruction::tileOverlap(map, jo403, jo404, jo405, GDInstructionOperands::property(other.gdObject, "BoundingBoxBottom"));
        }
        for (int i = 0; i < int(surfaces.length()); i += 4) {
            auto jo406 = other.getXP() + surfaces[i]; auto jo407 = other.getYP() + surfaces[i + 1]; auto jo408 = other.getXP() + surfaces[i + 2]; if (GDInstruction::tileOverlap(map, jo406, jo407, jo408, other.getYP() + surfaces[i + 3])) {
                return true;
            }
        }
        return false;
    }
    

    bool orbitContact(GDObject@ surface, GDObject@ moving, double[]@ contact)
    {
        double angle = Math::toRadians(surface.Angle());
        double cos = Math::cos(angle);
        double sin = Math::sin(angle);
        double dx = double(moving.CenterX() - surface.CenterX());
        double dy = double(moving.CenterY() - surface.CenterY());
        double c = Math::abs(cos);
        double s = Math::abs(sin);
        if (double(moving.width) + c * double(surface.width) + s * double(surface.height) < 2 * Math::abs(dx) || double(moving.height) + s * double(surface.width) + c * double(surface.height) < 2 * Math::abs(dy)) {
            return false;
        }
        double u = dx * cos + dy * sin;
        double v = dy * cos - dx * sin;
        double along = (double(surface.width) + c * double(moving.width) + s * double(moving.height)) * 0.5 - Math::abs(u);
        double across = (double(surface.height) + s * double(moving.width) + c * double(moving.height)) * 0.5 - Math::abs(v);
        if (along < 0.0 || across < 0.0) {
            return false;
        }
        if (int(contact.length()) == 3) {
            double sign = Math::copySign(1.0, (along < across ? u : v));
            contact[0] = sign * ((along < across ? cos : -sin));
            contact[1] = sign * ((along < across ? sin : cos));
            contact[2] = Math::min(along, across) + 1;
        }
        return true;
    }
    

    bool fieldContact(GDMarchingField@ field, GDGameLayer@ body, double[]@ displacement)
    {
        double left = GDInstructionOperands::edgeCoordinate(body, "BoundingBoxLeft");
        double right = GDInstructionOperands::edgeCoordinate(body, "BoundingBoxRight");
        double top = GDInstructionOperands::edgeCoordinate(body, "BoundingBoxTop");
        double bottom = GDInstructionOperands::edgeCoordinate(body, "BoundingBoxBottom");
        double west = 0.0;
        double east = 0.0;
        double north = 0.0;
        double south = 0.0;
        int[]@ bounds = field.hitboxes();
        for (int i = 0; i < int(bounds.length()); i += 4) {
            int x = bounds[i];
            int y = bounds[i + 1];
            int endX = x + bounds[i + 2];
            int endY = y + bounds[i + 3];
            if (right <= double(x) || double(endX) <= left || double(endY) <= top || bottom <= double(y)) {
                continue;
            }
            if (int(displacement.length()) == 0) {
                return true;
            }
            west = Math::max(west, right - double(x));
            east = Math::max(east, double(endX) - left);
            north = Math::max(north, bottom - double(y));
            south = Math::max(south, double(endY) - top);
        }
        if (west == 0.0) {
            return false;
        }
        double dx = (west < east ? -Math::ceil(west) : Math::ceil(east));
        double dy = (north < south ? -Math::ceil(north) : Math::ceil(south));
        displacement[0] = (Math::abs(dx) < Math::abs(dy) ? dx : 0);
        displacement[1] = (Math::abs(dx) < Math::abs(dy) ? 0 : dy);
        return true;
    }
    

    bool intersects(GDGameLayer@ first, GDGameLayer@ second)
    {
        if (first is second || first.isDestroyed() || second.isDestroyed()) {
            return false;
        }
        if (first.field !is GDMarchingField::EMPTY) {
            return GDInstruction::fieldContact(first.field, second, GDInstruction::NO_CONTACT);
        }
        if (second.field !is GDMarchingField::EMPTY) {
            return GDInstruction::fieldContact(second.field, first, GDInstruction::NO_CONTACT);
        }
        if (first.hasPathBox() && second.hasPathBox()) {
            return first.pathContact(second);
        }
        GDObject@ a = first.gdObject;
        GDObject@ b = second.gdObject;
        if (b.orbitSurface && int(a.Angle()) == 0) {
            return GDInstruction::orbitContact(b, a, GDInstruction::NO_CONTACT);
        }
        if (a.orbitSurface && int(b.Angle()) == 0) {
            return GDInstruction::orbitContact(a, b, GDInstruction::NO_CONTACT);
        }
        if (int(a.Angle()) == 0 && int(b.Angle()) == 0 && a.width > 0 && a.height > 0 && b.width > 0 && b.height > 0) {
            if (int(a.collisionParts().length()) > 0 && int(b.collisionParts().length()) == 0) {
                return a.intersectsCenteredParts(b);
            }
            if (int(b.collisionParts().length()) > 0 && int(a.collisionParts().length()) == 0) {
                return b.intersectsCenteredParts(a);
            }
        }
        if (a.width > 0 && b.width > 0 && a.height > 0 && b.height > 0 && (GDInstructionOperands::property(a, "BoundingBoxRight") < GDInstructionOperands::property(b, "BoundingBoxLeft") || GDInstructionOperands::property(b, "BoundingBoxRight") < GDInstructionOperands::property(a, "BoundingBoxLeft") || GDInstructionOperands::property(a, "BoundingBoxBottom") < GDInstructionOperands::property(b, "BoundingBoxTop") || GDInstructionOperands::property(b, "BoundingBoxBottom") < GDInstructionOperands::property(a, "BoundingBoxTop"))) {
            return false;
        }
        if (first.tileSurfaces !is GDGameLayer::NO_TILE_SURFACES) {
            return GDInstruction::intersectsTiles(first, second);
        }
        if (second.tileSurfaces !is GDGameLayer::NO_TILE_SURFACES) {
            return GDInstruction::intersectsTiles(second, first);
        }
        if (b.width == 0 && b.height == 0 && a.width > 0 && a.height > 0) {
            return second.getCollidableInferface().isCollision(second, first);
        }
        return first.getCollidableInferface().isCollision(first, second);
    }
    

    void restrictLinkSource(ArrayList@ layers, GDGameLayer@ source)
    {
        if (layers.contains(source)) {
            layers.clear();
            layers.add(source);
        }
    }
    

    void unlinkAll(GDGameLayer@ owner)
    {
        BasicArrayList@ links = owner.linkedGDGameLayerList;
        for (int n = links.size() - 1; n >= 0; n--) {
            GDGameLayer@ partner = cast<GDGameLayer>(links.get(n));
            partner.linkedGDGameLayerList.remove(owner);
        }
        links.clear();
    }
    

    void link(GDGameLayer@ first, GDGameLayer@ second)
    {
        if (first is second || first.isDestroyed() || second.isDestroyed()) {
            return;
        }
        if (!first.linkedGDGameLayerList.contains(second)) {
            first.linkedGDGameLayerList.add(second);
        }
        if (!second.linkedGDGameLayerList.contains(first)) {
            second.linkedGDGameLayerList.add(first);
        }
    }
    

    int bombCoordinate(int position)
    {
        return int(Math::round(double(position) / double(GDInstruction::BOMB_CELL))) * GDInstruction::BOMB_CELL;
    }
    

    bool around(double angle, double target, double tolerance)
    {
        return Math::abs(Math::IEEEremainder(angle - target, 360)) <= tolerance;
    }
    

    void moveStackRange(ArrayList@ destination, int height, ArrayList@ source, int lower, int upper)
    {
        int first = Math::max(0, lower);
        int last = Math::min(upper, source.size() - 1);
        if (first > last) {
            return;
        }
        int position = (height < 0 ? Math::max(0, destination.size() + height) : Math::min(height, destination.size()));
        ArrayList@ moved = ArrayList().jinit_ArrayList(source.subList(first, last + 1));
        source.subList(first, last + 1).clear();
        destination.addAll(Math::min(position, destination.size()), moved);
    }
    

    int tintColor(string color)
    {
        if (int(color.length()) == 7 && String::startsWith(color, "#")) {
            return int(0xff000000) | Integer::parseInt(String::substring(color, 1), 16);
        }
        int first = String::indexOf(color, uint16(';'));
        int last = String::lastIndexOf(color, uint16(';'));
        if (first < 1 || last <= first) {
            jthrow(NumberFormatException().jinit_NumberFormatException(color));
        }
        auto jo797 = Integer::parseInt(String::trim(String::substring(color, 0, first))); auto jo798 = Integer::parseInt(String::trim(String::substring(color, first + 1, last))); return BasicColorUtil::getInstance().getARGB(255, jo797, jo798, Integer::parseInt(String::trim(String::substring(color, last + 1))));
    }
    

    int clamp(int offset, int min, int max, int size)
    {
        if (max - min < size) {
            return min + (max - min - size) / 2;
        }
        return Math::max(min, Math::min(offset, max - size));
    }
    

    double hit(double x, double y, double dx, double dy, double left, double top, double right, double bottom, bool far)
    {
        double enter = 0.0;
        double exit = 1.0;
        if (dx == 0.0) {
            if (x < left || right < x) {
                return Double::NaN;
            }
        } else {
            enter = Math::max(enter, (dx == 0 ? jdiv(dx, (((0.0 < dx ? left : right)) - x)) : (((0.0 < dx ? left : right)) - x) / dx));
            exit = Math::min(exit, (dx == 0 ? jdiv(dx, (((0.0 < dx ? right : left)) - x)) : (((0.0 < dx ? right : left)) - x) / dx));
        }
        if (dy == 0.0) {
            if (y < top || bottom < y) {
                return Double::NaN;
            }
        } else {
            enter = Math::max(enter, (dy == 0 ? jdiv(dy, (((0.0 < dy ? top : bottom)) - y)) : (((0.0 < dy ? top : bottom)) - y) / dy));
            exit = Math::min(exit, (dy == 0 ? jdiv(dy, (((0.0 < dy ? bottom : top)) - y)) : (((0.0 < dy ? bottom : top)) - y) / dy));
        }
        return (exit < enter ? Double::NaN : (far ? exit : enter));
    }
    

    double boxHit(GDInstructionState@ state, double distance, double left, double top, double right, double bottom, double z, double depth)
    {
        double dx = state.rayDX * distance;
        double dy = state.rayDY * distance;
        double entry = GDInstruction::hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, false);
        double exit = GDInstruction::hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, true);
        double dz = state.rayDZ * distance;
        if (dz == 0.0) {
            if (state.rayZ < z || z + depth < state.rayZ) {
                return Double::NaN;
            }
        } else {
            entry = Math::max(entry, (dz == 0 ? jdiv(dz, (((0.0 < dz ? z : z + depth)) - state.rayZ)) : (((0.0 < dz ? z : z + depth)) - state.rayZ) / dz));
            exit = Math::min(exit, (dz == 0 ? jdiv(dz, (((0.0 < dz ? z + depth : z)) - state.rayZ)) : (((0.0 < dz ? z + depth : z)) - state.rayZ) / dz));
        }
        return (entry <= exit ? entry * distance : Double::NaN);
    }
    

    double hitPolygon(double[]@ points, double x, double y, double dx, double dy, bool far)
    {
        double best = Double::NaN;
        for (int i = 0; i < int(points.length()); i += 2) {
            int next = jrem(int(points.length()), (i + 2));
            double edgeX = points[next] - points[i];
            double edgeY = points[next + 1] - points[i + 1];
            double cross = dx * edgeY - dy * edgeX;
            if (Math::abs(cross) < (7737125245533627.0 / 1125899906842624.0 / 68719476736.0)) {
                continue;
            }
            double px = points[i] - x;
            double py = points[i + 1] - y;
            double t = (cross == 0 ? jdiv(cross, (px * edgeY - py * edgeX)) : (px * edgeY - py * edgeX) / cross);
            double u = (cross == 0 ? jdiv(cross, (px * dy - py * dx)) : (px * dy - py * dx) / cross);
            if (u < 0.0 || 1.0 < u || t < 0.0 || 1.0 < t) {
                continue;
            }
            if (Double::isNaN(best) || ((far ? best < t : t < best))) {
                best = t;
            }
        }
        return best;
    }
}

class GDInstruction_j1 : JObjectBase, Runnable
{
    GDInstruction@ jouter;

    GDInstruction_j1@ jinit_GDInstruction_j1(GDInstruction@ jouter)
    {
        @this.jouter = jouter;
        return this;
    }


                        void run()
                        {
                            try {
                                this.jouter.execute();
                            } catch {
                                Throwable@ jex2 = jcatch();
                                if (cast<Exception>(jex2) !is null) {
                                    Exception@ error = cast<Exception>(jex2);
                                jthrow(IllegalStateException().jinit_IllegalStateException(error));
                                }
                                else { jthrow(jex2); }
                            }
                        }
}

class GDInstruction_RayMask : JObjectBase
{
    string name;
    int animation;
    double[]@[]@ polygons;
        

        GDInstruction_RayMask@ jinit_GDInstruction_RayMask(string name, int animation, double[]@[]@ polygons)
        {
            this.name = name;
            this.animation = animation;
            @this.polygons = polygons;
            return this;
        }
}

