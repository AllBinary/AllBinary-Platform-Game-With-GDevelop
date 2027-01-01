// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#allow-switch-statement

// One generated instruction. Parameter indices follow the original JSON, including code-only slots. 
::GDInstruction <- class(::GDInstructionOperands) {
    static jclassname = "GDInstruction";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDInstruction"];
    type_ = null;
    parameters = null;
    inverted = false;
    channels = null;
    seenSubmissions = 0;
    creationBindings = null;
    orbitDefaults = null;
    namedObjects = null;
    dungeonImages = null;
    sliceImages = null;
    recolorImages = null;
    recolorNames = null;
    targetCollision = 0;
    maskAnchorX = 0.0;
    maskAnchorY = 0.0;
    collisionContext = null;
    createSource = null;
    collisionActionOffset = 0;
    choiceBounds = null;
    choiceName = null;
    selectionBoxes = null;
    boxColor = 0;
    drawingStyle = false;
    roomView = false;
    initialMotionSetting = 0.0;
    floodTiles = null;
    bubble = null;
    bubbleText = null;
    bubbleInitial = null;
    resultNode = 0;
    saveBindings = null;
    sceneConditionArguments = 0;
    noticeDistance = 0.0;
    noticeSeconds = 0.0;
    directoryResult = null;
    testerControls = null;
    testerWidth = 0;
    testerHeight = 0;
    testerSceneWidth = 0;
    testerSceneHeight = 0;
    absorptionSource = 0;
    absorptionTarget = 0;
    numberFilters = null;
    stringFilters = null;
    captionFilters = null;
    behaviorExpressions = null;
    behaviorAction = false;
    behaviorDefaults = null;
    accumulatedForce = false;
    healthDefaults = null;
    swipeSeconds = 0.0;
    swipeDistance = 0.0;
    pointerFilter = false;
    buttonFilter = null;
    buttonInverted = false;
    originX = 0.0;
    originY = 0.0;
    objectSlot = 0;
    createdOrbitTarget = false;
    fieldCellWidth = 0;
    fieldCellHeight = 0;
    newestStackMember = false;
    platformCollisionSelection = false;
    collisionSlot = 0;
    iteratedCollisionTarget = false;
    pairSelection = false;
    movingPair = false;
    pairFrame = 0;
    previousPairX = 0;
    previousPairY = 0;
    unlinkOnDelete = false;
    cameraPointer = 0;
    previousPointerX = 0;
    previousPointerY = 0;
    distanceTargets = false;
    spawnTarget = null;
    rayMasks = null;

    function initFields_GDInstruction() {
        ;
        ;
        ;
        ;
        ;
        this.creationBindings = ::ArrayList().jinit_ArrayList_0();
        this.orbitDefaults = ::GDInstruction.staticGet_NO_ORBIT();
        this.namedObjects = ::HashMap().jinit_HashMap_0();
        this.dungeonImages = ::HashMap().jinit_HashMap_0();
        this.sliceImages = ::HashMap().jinit_HashMap_0();
        this.recolorImages = ::GDInstruction.staticGet_NO_RECOLOR_IMAGES();
        this.recolorNames = ::GDInstruction.staticGet_NO_RECOLOR_NAMES();
        this.targetCollision = ::jint(-1);
        ;
        ;
        this.collisionContext = ::GDInstruction.staticGet_NO_PICK();
        this.createSource = ::GDInstruction.staticGet_NO_PICK();
        this.collisionActionOffset = ::jint(-1);
        this.choiceBounds = ::jnewarray(0, 0);
        this.choiceName = "";
        this.selectionBoxes = ::jnewarray(0, null);
        ;
        ;
        ;
        ;
        this.floodTiles = ::jnewarray(0, null);
        this.bubble = ::GDChatBubble.staticGet_NONE();
        this.bubbleText = ::jnewarray(0, null);
        this.bubbleInitial = ::jnewarray(0, null);
        this.resultNode = ::jint(-1);
        this.saveBindings = ::GDInstruction.staticGet_NO_SAVE_BINDINGS();
        this.sceneConditionArguments = ::jint(-1);
        ;
        ;
        this.directoryResult = "";
        this.testerControls = ::GDInstruction.staticGet_NO_TESTER_CONTROLS();
        ;
        ;
        ;
        ;
        this.absorptionSource = ::jint(-1);
        this.absorptionTarget = ::jint(-1);
        this.numberFilters = ::ArrayList().jinit_ArrayList_0();
        this.stringFilters = ::ArrayList().jinit_ArrayList_0();
        this.captionFilters = ::ArrayList().jinit_ArrayList_0();
        this.behaviorExpressions = ::HashMap().jinit_HashMap_0();
        ;
        this.behaviorDefaults = ::GDInstruction.staticGet_NO_DEFAULTS();
        ;
        this.healthDefaults = ::GDInstruction.staticGet_NO_HEALTH_DEFAULTS();
        ;
        ;
        ;
        this.buttonFilter = "";
        ;
        ;
        ;
        this.objectSlot = ::jint(-1);
        ;
        ;
        ;
        ;
        ;
        this.collisionSlot = ::jint(-1);
        ;
        ;
        ;
        this.pairFrame = ::jint(-1);
        ;
        ;
        ;
        this.cameraPointer = ::jint(-1);
        ;
        ;
        ;
        this.spawnTarget = ::jnewarray(1, null);
        this.rayMasks = ::GDInstruction.staticGet_NO_MASKS();
    }
    function staticGet_NO_PICK() {
        if (::GDInstruction.jclinitstate[0] != 3) {
            ::jclinit(::GDInstruction);
            if (!("GDInstruction.NO_PICK" in ::jstatic)) {
                ::jstatic["GDInstruction.NO_PICK"] <- null;
                ::jstatic["GDInstruction.NO_PICK"] <- ::jnewarray(0, null);
            }
        }
        return ::jstatic["GDInstruction.NO_PICK"];
    }
    function staticSet_NO_PICK(value) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        ::jstatic["GDInstruction.NO_PICK"] <- value;
        return value;
    };
    function staticGet_NO_ORBIT() {
        if (::GDInstruction.jclinitstate[0] != 3) {
            ::jclinit(::GDInstruction);
            if (!("GDInstruction.NO_ORBIT" in ::jstatic)) {
                ::jstatic["GDInstruction.NO_ORBIT"] <- null;
                ::jstatic["GDInstruction.NO_ORBIT"] <- ::GDInstructionState_Orbit().jinit_GDInstructionState_Orbit_0();
            }
        }
        return ::jstatic["GDInstruction.NO_ORBIT"];
    }
    function staticSet_NO_ORBIT(value) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        ::jstatic["GDInstruction.NO_ORBIT"] <- value;
        return value;
    };
    function staticGet_NO_RECOLOR_IMAGES() {
        if (::GDInstruction.jclinitstate[0] != 3) {
            ::jclinit(::GDInstruction);
            if (!("GDInstruction.NO_RECOLOR_IMAGES" in ::jstatic)) {
                ::jstatic["GDInstruction.NO_RECOLOR_IMAGES"] <- null;
                ::jstatic["GDInstruction.NO_RECOLOR_IMAGES"] <- ::jnewarray2(0, 0, null);
            }
        }
        return ::jstatic["GDInstruction.NO_RECOLOR_IMAGES"];
    }
    function staticSet_NO_RECOLOR_IMAGES(value) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        ::jstatic["GDInstruction.NO_RECOLOR_IMAGES"] <- value;
        return value;
    };
    function staticGet_NO_RECOLOR_NAMES() {
        if (::GDInstruction.jclinitstate[0] != 3) {
            ::jclinit(::GDInstruction);
            if (!("GDInstruction.NO_RECOLOR_NAMES" in ::jstatic)) {
                ::jstatic["GDInstruction.NO_RECOLOR_NAMES"] <- null;
                ::jstatic["GDInstruction.NO_RECOLOR_NAMES"] <- ::jnewarray2(0, 0, null);
            }
        }
        return ::jstatic["GDInstruction.NO_RECOLOR_NAMES"];
    }
    function staticSet_NO_RECOLOR_NAMES(value) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        ::jstatic["GDInstruction.NO_RECOLOR_NAMES"] <- value;
        return value;
    };
    function staticGet_NO_SAVE_BINDINGS() {
        if (::GDInstruction.jclinitstate[0] != 3) {
            ::jclinit(::GDInstruction);
            if (!("GDInstruction.NO_SAVE_BINDINGS" in ::jstatic)) {
                ::jstatic["GDInstruction.NO_SAVE_BINDINGS"] <- null;
                ::jstatic["GDInstruction.NO_SAVE_BINDINGS"] <- ::GDSceneSave_Definition().jinit_GDSceneSave_Definition_0();
            }
        }
        return ::jstatic["GDInstruction.NO_SAVE_BINDINGS"];
    }
    function staticSet_NO_SAVE_BINDINGS(value) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        ::jstatic["GDInstruction.NO_SAVE_BINDINGS"] <- value;
        return value;
    };
    function staticGet_NO_TESTER_CONTROLS() {
        if (::GDInstruction.jclinitstate[0] != 3) {
            ::jclinit(::GDInstruction);
            if (!("GDInstruction.NO_TESTER_CONTROLS" in ::jstatic)) {
                ::jstatic["GDInstruction.NO_TESTER_CONTROLS"] <- null;
                ::jstatic["GDInstruction.NO_TESTER_CONTROLS"] <- ::jnewarray2(0, 0, null);
            }
        }
        return ::jstatic["GDInstruction.NO_TESTER_CONTROLS"];
    }
    function staticSet_NO_TESTER_CONTROLS(value) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        ::jstatic["GDInstruction.NO_TESTER_CONTROLS"] <- value;
        return value;
    };
    function staticGet_NO_DEFAULTS() {
        if (::GDInstruction.jclinitstate[0] != 3) {
            ::jclinit(::GDInstruction);
            if (!("GDInstruction.NO_DEFAULTS" in ::jstatic)) {
                ::jstatic["GDInstruction.NO_DEFAULTS"] <- null;
                ::jstatic["GDInstruction.NO_DEFAULTS"] <- ::jnewarray(0, null);
            }
        }
        return ::jstatic["GDInstruction.NO_DEFAULTS"];
    }
    function staticSet_NO_DEFAULTS(value) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        ::jstatic["GDInstruction.NO_DEFAULTS"] <- value;
        return value;
    };
    function staticGet_NO_HEALTH_DEFAULTS() {
        if (::GDInstruction.jclinitstate[0] != 3) {
            ::jclinit(::GDInstruction);
            if (!("GDInstruction.NO_HEALTH_DEFAULTS" in ::jstatic)) {
                ::jstatic["GDInstruction.NO_HEALTH_DEFAULTS"] <- null;
                ::jstatic["GDInstruction.NO_HEALTH_DEFAULTS"] <- ::jnewarray2(0, 0, null);
            }
        }
        return ::jstatic["GDInstruction.NO_HEALTH_DEFAULTS"];
    }
    function staticSet_NO_HEALTH_DEFAULTS(value) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        ::jstatic["GDInstruction.NO_HEALTH_DEFAULTS"] <- value;
        return value;
    };
    function staticGet_NO_CONTACT() {
        if (::GDInstruction.jclinitstate[0] != 3) {
            ::jclinit(::GDInstruction);
            if (!("GDInstruction.NO_CONTACT" in ::jstatic)) {
                ::jstatic["GDInstruction.NO_CONTACT"] <- null;
                ::jstatic["GDInstruction.NO_CONTACT"] <- ::jnewarray(0, 0.0);
            }
        }
        return ::jstatic["GDInstruction.NO_CONTACT"];
    }
    function staticSet_NO_CONTACT(value) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        ::jstatic["GDInstruction.NO_CONTACT"] <- value;
        return value;
    };
    function staticGet_BOMB_CELL() {
        if (!("GDInstruction.BOMB_CELL" in ::jstatic)) ::jstatic["GDInstruction.BOMB_CELL"] <- 48;
        return ::jstatic["GDInstruction.BOMB_CELL"];
    }
    function staticSet_BOMB_CELL(value) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        ::jstatic["GDInstruction.BOMB_CELL"] <- value;
        return value;
    };
    function staticGet_BOMB_CLEARANCE() {
        if (!("GDInstruction.BOMB_CLEARANCE" in ::jstatic)) ::jstatic["GDInstruction.BOMB_CLEARANCE"] <- 59;
        return ::jstatic["GDInstruction.BOMB_CLEARANCE"];
    }
    function staticSet_BOMB_CLEARANCE(value) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        ::jstatic["GDInstruction.BOMB_CLEARANCE"] <- value;
        return value;
    };
    function staticGet_BOMB_DEPTH() {
        if (!("GDInstruction.BOMB_DEPTH" in ::jstatic)) ::jstatic["GDInstruction.BOMB_DEPTH"] <- 10;
        return ::jstatic["GDInstruction.BOMB_DEPTH"];
    }
    function staticSet_BOMB_DEPTH(value) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        ::jstatic["GDInstruction.BOMB_DEPTH"] <- value;
        return value;
    };
    function staticGet_NO_MASKS() {
        if (::GDInstruction.jclinitstate[0] != 3) {
            ::jclinit(::GDInstruction);
            if (!("GDInstruction.NO_MASKS" in ::jstatic)) {
                ::jstatic["GDInstruction.NO_MASKS"] <- null;
                ::jstatic["GDInstruction.NO_MASKS"] <- ::jnewarray(0, null);
            }
        }
        return ::jstatic["GDInstruction.NO_MASKS"];
    }
    function staticSet_NO_MASKS(value) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        ::jstatic["GDInstruction.NO_MASKS"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDInstruction, ["NO_PICK", "NO_ORBIT", "NO_RECOLOR_IMAGES", "NO_RECOLOR_NAMES", "NO_SAVE_BINDINGS", "NO_TESTER_CONTROLS", "NO_DEFAULTS", "NO_HEALTH_DEFAULTS", "NO_CONTACT", "BOMB_CELL", "BOMB_CLEARANCE", "BOMB_DEPTH", "NO_MASKS"]);
    }
    

    function jinit_GDInstruction_6(scene, game, channels, type_, inverted, parameters) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        ::GDInstructionOperands.jinit_GDInstructionOperands_2.call(this, scene, game);
        this.initFields_GDInstruction();
        this.type_ = type_;
        if ((((((::jcall("DialogueTree::KeyPressed", "equals_1", type_) || ::jcall("DialogueTree::KeyReleased", "equals_1", type_)) || ::jcall("KeyFromTextPressed", "equals_1", type_)) || ::jcall("KeyFromTextReleased", "equals_1", type_)) || ::jcall("AnyKeyPressed", "equals_1", type_)) || ::jcall("AnyKeyReleased", "equals_1", type_))) {
            ::GDGameInputProcessor.registerLetterInput_1(scene);
        }
        this.inverted = inverted;
        this.channels = channels;
        this.parameters = parameters;
        return this;
    }
    

    function isSubmitted_1(layer) {
        local submissions = ::GDTextInputFocus.getInstance_0().submissions_1(layer);
        local submitted = (submissions > this.seenSubmissions);
        this.seenSubmissions = submissions;
        return submitted;
    }
    

    function withDungeonObject_3(name, image, binding) {
        this.dungeonImages.put_2(name, image);
        return this.withNamedObject_2(name, binding);
    }
    

    function withRecolorFrames_1(names) {
        this.recolorNames = names;
        return this;
    }
    

    function recolor_1(layer) {
        if ((this.recolorImages.len() == 0)) {
            if ((this.recolorNames.len() == 0)) {
                throw ::IllegalStateException().jinit_IllegalStateException_1(("Missing Recolorizer frames " + ::jstr(layer.gdObject.name)));
            }
            local images = ::jnewarray(this.recolorNames.len(), null);
            for (local i = 0; (i < this.recolorNames.len()); i++) {
                local names = this.recolorNames[i];
                if ((names.len() == 0)) {
                    throw ::IllegalStateException().jinit_IllegalStateException_1(("Empty Recolorizer animation " + ::jstr(i)));
                }
                images[i] = ::jnewarray(names.len(), null);
                for (local j = 0; (j < names.len()); j++) {
                    images[i][j] = this.state.worldImage_1(names[j])[0];
                }
            }
            this.recolorImages = images;
        }
        local from = ::GDInstruction.tintColor_1(this.s_1(2));
        local to = (::jcall(this.p_1(3), "contains_1", "RandomColor::") ? this.util.Random_1(0xffffff) : ::GDInstruction.tintColor_1(this.s_1(3)));
        layer.recolorizer = ::GDRecolorizer().jinit_GDRecolorizer_3(layer.recolorizer, this.recolorImages, ::GDRecolorizer_Rule().jinit_GDRecolorizer_Rule_5(from, to, this.n_1(4), this.n_1(5), this.n_1(6)));
    }
    

    function withSliceSource_2(name, resource) {
        this.sliceImages.put_2(name, resource);
        return this;
    }
    

    function sliceObjects_1(picked) {
        local factory = this.namedObjects.get_1(this.p_1(2));
        if ((factory == null)) {
            return false;
        }
        this.collect_2(this.p_1(1), this.selection);
        if (::jcall(this.selection, "isEmpty_0")) {
            return false;
        }
        local source = this.sourceLayer_1(this.selection);
        if (((source == null) || !source.isVisible_0())) {
            return false;
        }
        local path = this.sliceImages.get_1(source.gdObject.name);
        if (((path == null) || ::jcall(path, "isEmpty_0"))) {
            return false;
        }
        local image = ::GDWorldImage.load_1(path);
        local width = source.gdObject.width;
        local height = source.gdObject.height;
        local columns = ::Math.max_2(1, ::jd2i(this.n_1(3)));
        local rows = ::Math.max_2(1, ::jd2i(this.n_1((::jcall(this.p_1(6), "isEmpty_0") ? 4 : 6))));
        local dx = ::Math.max_2(1, ::Math.round_1(::jtofloat(::jfdiv(::jtofloat(width), (::jtofloat(columns)).tofloat()))));
        local dy = ::Math.max_2(1, ::Math.round_1(::jtofloat(::jfdiv(::jtofloat(height), (::jtofloat(rows)).tofloat()))));
        local pixels = ::jnewarray(::jint(image.getWidth_0() * image.getHeight_0()), 0);
        image.getRGB_7(pixels, 0, image.getWidth_0(), 0, 0, image.getWidth_0(), image.getHeight_0());
        local surface = [::GDWorldImage().jinit_GDWorldImage_1(::Image.createRGBImage_4([::jint(0xffffffff)], 1, 1, true))];
        local created = false;
        for (local y = 0; (y < height); y = ::jint(y + dy)) {
            local h = ::Math.min_2(::jint(height - y), dy);
            local scan = ::jint(::jint(::jint((::jint(y + (h / 2))) * image.getHeight_0()) / height) * image.getWidth_0());
            for (local x = 0; (x < width); x = ::jint(x + dx)) {
                local w = ::Math.min_2(::jint(width - x), dx);
                local pixel = pixels[::jint(scan + ::jint(::jint((::jint(x + (w / 2))) * image.getWidth_0()) / width))];
                if (((::jint((pixel & 0xFFFFFFFF) >>> (24 & 31))) == 0)) {
                    continue;
                }
                local part = factory.create_4(this.state, ::jint(source.gdObject.X_0() + x), ::jint(source.gdObject.Y_0() + y), source.gdObject.gdLayerName);
                part.gdObject.updateSize_2(w, h);
                part.updateSize_0();
                part.worldImage = surface;
                { let jso1 = part.gdObject; jso1.basicColor = this.util.createTint_1(pixel) };
                part.setBasicColor_1(part.gdObject.basicColor);
                part.linkedGDGameLayerList.add_1(source);
                source.linkedGDGameLayerList.add_1(part);
                this.pick_2(picked, part);
                created = true;
            }
        }
        return created;
    }
    

    function withNamedObject_2(name, binding) {
        this.namedObjects.put_2(name, binding);
        return this;
    }
    

    function withMaskAnchor_2(x, y) {
        this.maskAnchorX = x;
        this.maskAnchorY = y;
        return this;
    }
    

    function withCreateSource_1(context) {
        this.createSource = context;
        return this;
    }
    

    function withCollisionActionContext_2(context, secondOffset) {
        this.collisionContext = context;
        this.collisionActionOffset = secondOffset;
        return this;
    }
    

    function withCollisionTargets_2(node, context) {
        this.targetCollision = node;
        this.collisionContext = context;
        return this;
    }
    

    function withChoices_2(name, bounds) {
        this.choiceName = name;
        this.choiceBounds = bounds;
        return this;
    }
    

    function withDrawingStyle_0() {
        this.drawingStyle = true;
        return this;
    }
    

    function withSelectionBox_2(binding, color) {
        this.selectionBoxes = [binding];
        this.boxColor = color;
        return this;
    }
    

    function gridCell_0() {
        local snap = ::jcall(this.type_, "equals_1", "TileMapTools::SnapOnTile");
        local remove = ::jcall(this.type_, "equals_1", "TileMapTools::RemoveTileAtObject");
        local cursorIndex = ((snap || remove) ? 1 : 3);
        this.collect_2(this.p_1(cursorIndex), this.selection);
        local maps = ::ArrayList().jinit_ArrayList_0();
        this.collect_2(this.p_1(::jint(cursorIndex + 1)), maps);
        if ((::jcall(maps, "isEmpty_0") || ::jcall(this.selection, "isEmpty_0"))) {
            return false;
        }
        local map = maps.get_1(0);
        local cursor = this.sourceLayer_1(this.selection);
        local cell = map.grid.at_2(map, cursor);
        if (snap) {
            map.grid.snap_3(map, cursor, cell);
        } else if (remove) {
            map.grid.set_3(map, cell, ::jint(-1));
        } else if (::jcall(this.type_, "equals_1", "TileMapTools::TileIdAtObject")) {
            return (this.inverted != (((cell >= 0) && this.matches_2(map.grid.id_1(cell), 1))));
        } else {
            map.grid.set_3(map, cell, ::jd2i(this.adjusted_2(map.grid.id_1(cell), 1)));
        }
        return true;
    }
    

    function withMotionSetting_1(initial) {
        this.initialMotionSetting = initial;
        return this;
    }
    

    function withRoomView_0() {
        this.roomView = true;
        return this;
    }
    

    function withFloodTiles_1(tiles) {
        this.floodTiles = [tiles];
        return this;
    }
    

    function withBubbleText_2(binding, initial) {
        local count = this.bubbleText.len();
        local labels = ::jnewarray(::jint(count + 1), null);
        local initialValues = ::jnewarray(::jint(count + 1), null);
        ::System.arraycopy_5(this.bubbleText, 0, labels, 0, count);
        ::System.arraycopy_5(this.bubbleInitial, 0, initialValues, 0, count);
        labels[count] = binding;
        initialValues[count] = initial;
        this.bubbleText = labels;
        this.bubbleInitial = initialValues;
        return this;
    }
    

    function withBubbleColor_2(background, tag) {
        this.bubble = ::GDChatBubble().jinit_GDChatBubble_2(background, tag);
        return this;
    }
    

    function bubbleString_1(index) {
        if ((index >= this.bubbleText.len())) {
            return "";
        }
        local label = this.bubbleText[index];
        if ((label.instances.size_0() == 0)) {
            local layer = label.create_4(this.state, 0, 0, this.s_1(5));
            layer.setText_1(this.bubbleInitial[index]);
        }
        local layer = label.instances.get_1(0);
        if ((index == 0)) {
            layer.chatBubble = this.bubble;
        } else {
            this.bubble.nameLayer_1(layer);
            layer.gdObject.setX_1(::jint(::jint(-layer.gdObject.width) - 32));
            layer.updatePosition_0();
        }
        return layer.Text_0();
    }
    

    function withSatellite_1(binding) {
        this.creationBindings.add_1(binding);
        return this;
    }
    

    function withOrbit_8(quantity, speed, radiusX, radiusY, spin, offset, depth, fillGap) {
        local defaults = ::GDInstructionState_Orbit().jinit_GDInstructionState_Orbit_0();
        defaults.quantity = quantity;
        defaults.speed = speed;
        defaults.radiusX = radiusX;
        defaults.radiusY = radiusY;
        defaults.spin = spin;
        defaults.angle = offset;
        defaults.depth = ::jd2i(depth);
        defaults.fillGap = fillGap;
        this.orbitDefaults = defaults;
        return this;
    }
    

    function orbit_1(layer) {
        if (!this.state.orbits.containsKey_1(layer)) {
            this.state.orbits.put_2(layer, ::HashMap().jinit_HashMap_0());
        }
        local behaviors = this.state.orbits.get_1(layer);
        local name = this.p_1(1);
        if (!behaviors.containsKey_1(name)) {
            local defaults = this.orbitDefaults;
            local initial = ::GDInstructionState_Orbit().jinit_GDInstructionState_Orbit_0();
            initial.quantity = defaults.quantity;
            initial.speed = defaults.speed;
            initial.radiusX = defaults.radiusX;
            initial.radiusY = defaults.radiusY;
            initial.spin = defaults.spin;
            initial.angle = defaults.angle;
            initial.depth = defaults.depth;
            initial.fillGap = defaults.fillGap;
            behaviors.put_2(name, initial);
        }
        local orbit = behaviors.get_1(name);
        switch (::jcall(this.type_, "substring_1", ::jint(::jcall(this.type_, "lastIndexOf_1", "::") + 2))) {
        case "SetRadiusX":
                orbit.radiusX = this.adjusted_2(orbit.radiusX, 2);
                break;
        case "SetRadiusY":
                orbit.radiusY = this.adjusted_2(orbit.radiusY, 2);
                break;
        case "SetQuantity":
                orbit.quantity = this.adjusted_2(orbit.quantity, 2);
                break;
        case "SetOrbitAngularSpeed":
                orbit.speed = this.adjusted_2(orbit.speed, 2);
                break;
        case "SetSpiningSpeed":
                orbit.spin = this.adjusted_2(orbit.spin, 2);
                break;
        case "AnimateOrbitingObjects":
                if (!::jcall(this.creationBindings, "isEmpty_0")) {
                    orbit.animate_4(this.state, layer, this.creationBindings.get_1(0), this.util.TimeDelta_0());
                }
                break;
        default:
                throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(this.type_);
        }
    }
    

    function withJoystick_1(binding) {
        this.creationBindings.add_1(binding);
        return this;
    }
    

    function withPoint_2(x, y) {
        this.pointOffsetX = x;
        this.pointOffsetY = y;
        return this;
    }
    

    function withInstanceFilters_2(outputNode, inputs) {
        if ((outputNode >= 0)) {
            this.resultNode = outputNode;
        }
        if ((this.instanceFilters.len() == 0)) {
            this.instanceFilters = inputs;
        } else if ((inputs.len() > 0)) {
            local combined = ::jnewarray(::jint(this.instanceFilters.len() + inputs.len()), 0);
            ::System.arraycopy_5(this.instanceFilters, 0, combined, 0, this.instanceFilters.len());
            ::System.arraycopy_5(inputs, 0, combined, this.instanceFilters.len(), inputs.len());
            this.instanceFilters = combined;
        }
        return this;
    }
    

    function withPositionFilter_5(target, horizontal, op, threshold, inverted) {
        this.addPositionFilter_5(target, horizontal, op, threshold, inverted);
        return this;
    }
    

    function parameterCount_0() {
        return this.parameters.len();
    }
    

    function p_1(index) {
        local value = ((index < this.parameters.len()) ? this.parameters[index] : "");
        if ((::jcall(value, "isEmpty_0") && (index < this.behaviorDefaults.len()))) {
            return this.behaviorDefaults[index];
        }
        return value;
    }
    

    function n_1(index) {
        return this.number_1(this.p_1(index));
    }
    

    function s_1(index) {
        local expression = this.p_1(index);
        if ((((::jcall(expression, "startsWith_1", "ObjectVarToJSON(") || ::jcall(expression, "startsWith_1", "this.gdUtil.ObjectVarToJSON("))) && ::jcall(expression, "endsWith_1", ")"))) {
            local comma = ::jcall(expression, "indexOf_1", ',');
            if ((comma > 0)) {
                local source = this.structurePath_1(::jcall(expression, "substring_2", ::jint(::jcall(expression, "indexOf_1", '(') + 1), comma));
                local path = this.structurePath_1(::jcall(expression, "substring_2", ::jint(comma + 1), ::jint(::jcall(expression, "length_0") - 1)));
                local layers = ::ArrayList().jinit_ArrayList_0();
                this.collect_2(source, layers);
                if (::jcall(layers, "isEmpty_0")) {
                    return "";
                }
                local anyType = this.sourceLayer_1(layers).gdObject;
                if (!this.variables.has_2(anyType, path)) {
                    return "";
                }
                local wrapper = ::JSONArray().jinit_JSONArray_0();
                wrapper.put_1(this.storageJson_1(this.variables.get_2(anyType, path)));
                local encoded = ::jcall(wrapper, "toString_0");
                return ::jcall(encoded, "substring_2", 1, ::jint(::jcall(encoded, "length_0") - 1));
            }
        }
        if ((((::jcall(expression, "startsWith_1", "GlobalVarToJSON(") || ::jcall(expression, "startsWith_1", "this.gdUtil.GlobalVarToJSON("))) && ::jcall(expression, "endsWith_1", ")"))) {
            local path = this.structurePath_1(::jcall(expression, "substring_2", ::jint(::jcall(expression, "indexOf_1", '(') + 1), ::jint(::jcall(expression, "length_0") - 1)));
            return (this.variables.has_2(this.game, path) ? ::GDInstructionOperands.stringValue_1(this.storageJson_1(this.variables.get_2(this.game, path))) : "");
        }
        return this.text_1(expression);
    }
    

    function executeAwaited_1(continuation) {
        this.state.request_7(this.s_1(0), this.s_1(1), this.s_1(2), this.s_1(3), this.p_1(4), this.p_1(5), continuation);
        return true;
    }
    

    function execute_0() {
        return this.execute_2(::jint(-1), ::GDInstruction.staticGet_NO_PICK());
    }
    

    function executeIndex_1(index) {
        return this.execute_2(index, ::GDInstruction.staticGet_NO_PICK());
    }
    

    function executePicked_1(picked) {
        return this.execute_2(::jint(-1), picked);
    }
    

    function executeLinkSource_2(picked, slot) {
        if (((((slot < 0) || (slot >= picked.len())) || (picked[slot] == null)) || picked[slot].isDestroyed_0())) {
            return false;
        }
        return this.execute_2(::jint(-1), [picked[slot]]);
    }
    

    function linkCreated_2(created, source) {
        if (((((created == null) || (source == null)) || created.isDestroyed_0()) || source.isDestroyed_0())) {
            return false;
        }
        ::GDInstruction.link_2(created, source);
        return true;
    }
    

    function scaleCreatedText_1(created) {
        this.context = ::GDInstruction.staticGet_NO_PICK();
        this.selection.clear_0();
        foreach (layer in ::jforeach(created)) {
            if (((layer != null) && !layer.isDestroyed_0())) {
                this.selection.add_1(layer);
            }
        }
        for (this.selected = 0; (this.selected < this.selection.size_0()); this.selected++) {
            this.change_1(this.selection.get_1(this.selected));
        }
        return !::jcall(this.selection, "isEmpty_0");
    }
    

    function executeExtension_5(names, objects, ints, longs, floats) {
        this.arguments.clear_0();
        local first = (((names.len() > 0) && ::jcall(names[0], "isEmpty_0")) ? 1 : 0);
        if (::jcall(this.type_, "equals_1", "BuiltinAsync::ResolveAsyncEventsFunction")) {
            if (((((first == 1) && (objects != null)) && (objects.len() > 0)) && ::jinstanceof(objects[0], "Runnable"))) {
                (objects[0]).run_0();
            }
            return true;
        }
        for (local i = first; (i < names.len()); i++) {
            if ((((objects != null) && (i < objects.len())) && (objects[i] != null))) {
                local argument = objects[i];
                if ((::jcall(this.type_, "equals_1", "CopyArgumentToVariable2") && ::jgetclass(argument).isArray_0())) {
                    local length = ::Array.getLength_1(argument);
                    local copy = ::Array.newInstance_2(::jgetclass(argument).getComponentType_0(), length);
                    ::System.arraycopy_5(argument, 0, copy, 0, length);
                    this.arguments.put_2(names[i], copy);
                } else {
                    this.arguments.put_2(names[i], argument);
                }
            } else if (((ints != null) && (i < ints.len()))) {
                this.arguments.put_2(names[i], ints[i]);
            } else if (((floats != null) && (i < floats.len()))) {
                this.arguments.put_2(names[i], floats[i]);
            } else if (((longs != null) && (i < longs.len()))) {
                this.arguments.put_2(names[i], longs[i]);
            }
        }
        return this.execute_0();
    }
    

    function storagePicked_2(client, layers) {
        this.context = layers;
        local jthrown0 = null; local jfin0 = null; local jret0 = null;
        try {
            try {
            { jret0 = this.storage_1(client); jfin0 = "r:"; throw ::jfinallyjump; }
        } catch (jcaught0) {
            throw jcaught0;
        }
        } catch (jfinally0) {
            if (jfinally0 != ::jfinallyjump) jthrown0 = jfinally0;
        }
            this.context = ::GDInstruction.staticGet_NO_PICK();
        if (jthrown0 != null) throw jthrown0;
        if (jfin0 != null) {
            if (jfin0 == "r:") return jret0;
        }
    }
    

    function storageExists_1(client) {
        return this.storagePicked_2(client, ::GDInstruction.staticGet_NO_PICK());
    }
    

    function withSavedVariable_2(name, global_) {
        if ((this.saveBindings == ::GDInstruction.staticGet_NO_SAVE_BINDINGS())) {
            this.saveBindings = ::GDSceneSave_Definition().jinit_GDSceneSave_Definition_0();
        }
        this.saveBindings.variable_2(name, global_);
        return this;
    }
    

    function withSavedSprite_4(name, factory, standard, profiles) {
        if ((this.saveBindings == ::GDInstruction.staticGet_NO_SAVE_BINDINGS())) {
            this.saveBindings = ::GDSceneSave_Definition().jinit_GDSceneSave_Definition_0();
        }
        this.saveBindings.anyType_4(name, factory, standard, profiles);
        return this;
    }
    

    function storage_1(client) {
        if ((::jcall("SaveState::CreateGameSaveStateInStorage", "equals_1", this.type_) || ::jcall("SaveState::RestoreGameSaveStateFromStorage", "equals_1", this.type_))) {
            this.state.saves.run_8(this.state, this.scene, this.game, this.saveBindings, this.s_1(1), this.s_1(2), ::jcall("SaveState::CreateGameSaveStateInStorage", "equals_1", this.type_), client);
            return true;
        }
        if (::jcall("DeleteFichier", "equals_1", this.type_)) {
            this.state.deleteStorage_2(this.s_1(0), client);
            return true;
        }
        local cache = ::jcall(this.type_, "equals_1", "LoadFile");
        local record = this.state.load_3(this.s_1(0), client, cache);
        if (::jcall("GroupExists", "equals_1", this.type_)) {
            local current = record;
            local key = this.s_1(1);
            while (!current.has_1(key)) {
                local split = ::jcall(key, "indexOf_1", '/');
                if ((split < 0)) {
                    return false;
                }
                local group = ::jcall(key, "substring_2", 0, split);
                if ((!current.has_1(group) || !(::jinstanceof(current.get_1(group), "JSONObject")))) {
                    return false;
                }
                current = current.getJSONObject_1(group);
                key = ::jcall(key, "substring_1", ::jint(split + 1));
            }
            return true;
        }
        if (::jcall("EcrireFichierExp", "equals_1", this.type_)) {
            this.state.storeValue_5(this.s_1(0), record, this.s_1(1), this.n_1(2), client);
            return true;
        }
        if (::jcall("EcrireFichierTxt", "equals_1", this.type_)) {
            local text = this.p_1(2);
            local serialized = null;
            if ((((::jcall(text, "startsWith_1", "ToJSON(") || ::jcall(text, "startsWith_1", "this.gdUtil.ToJSON("))) && ::jcall(text, "endsWith_1", ")"))) {
                local path = this.structurePath_1(::jcall(text, "substring_2", ::jint(::jcall(text, "indexOf_1", '(') + 1), ::jint(::jcall(text, "length_0") - 1)));
                serialized = ::jcall(this.storageJson_1(this.variables.get_2(this.owner_1(path), path)), "toString_0");
            } else {
                serialized = this.s_1(2);
            }
            this.state.storeValue_5(this.s_1(0), record, this.s_1(1), serialized, client);
            return true;
        }
        return (cache || this.readNumber_2(record, this.s_1(1)));
    }
    

    function storageJson_1(value) {
        if ((value == null)) {
            return 0;
        }
        if (::jinstanceof(value, "Map")) {
            local fields = ::JSONObject().jinit_JSONObject_0();
            foreach (entry in ::jforeach((value).entrySet_0())) {
                fields.put_2(::jcall(entry.getKey_0(), "toString_0"), this.storageJson_1(entry.getValue_0()));
            }
            return fields;
        }
        if (::jgetclass(value).isArray_0()) {
            local items = ::JSONArray().jinit_JSONArray_0();
            for (local index = 0; (index < ::Array.getLength_1(value)); index++) {
                items.put_1(this.storageJson_1(::Array.get_2(value, index)));
            }
            return items;
        }
        if (::jinstanceof(value, "GDStructure")) {
            local fields = ::JSONObject().jinit_JSONObject_0();
            foreach (field in ::jforeach(::jgetclass(value).getDeclaredFields_0())) {
                local key = ::jcall(field, "getName_0");
                if ((((!::Modifier.isPublic_1(field.getModifiers_0()) || ::Modifier.isStatic_1(field.getModifiers_0())) || field.isSynthetic_0()) || ((::jcall(key, "endsWith_1", "Index") && this.variables.has_2(value, ::jcall(key, "substring_2", 0, ::jint(::jcall(key, "length_0") - 5))))))) {
                    continue;
                }
                if ((!::jcall(key, "endsWith_1", "JSONObject") && !::jcall(key, "endsWith_1", "JSONArray"))) {
                    fields.put_2(key, this.storageJson_1(field.get_1(value)));
                }
            }
            foreach (member in ::jforeach(this.variables.structureKeys_2(value, ::jnewarray(0, null)))) {
                if (!fields.has_1(member)) {
                    fields.put_2(member, this.storageJson_1(this.variables.get_2(value, member)));
                }
            }
            return fields;
        }
        return value;
    }
    

    function readNumber_2(record, path) {
        local current = record;
        local key = path;
        while (!current.has_1(key)) {
            local slash = ::jcall(key, "indexOf_1", '/');
            if ((slash < 0)) {
                return false;
            }
            local segment = ::jcall(key, "substring_2", 0, slash);
            if ((!current.has_1(segment) || !(::jinstanceof(current.get_1(segment), "JSONObject")))) {
                return false;
            }
            current = current.getJSONObject_1(segment);
            key = ::jcall(key, "substring_1", ::jint(slash + 1));
        }
        if (::jinstanceof(current.get_1(key), "JSONObject")) {
            current = current.getJSONObject_1(key);
            key = "value";
            if (!current.has_1(key)) {
                return false;
            }
        }
        local value = current.get_1(key);
        if ((::jcall("ReadStringFromStorage", "equals_1", this.type_) || ::jcall("LireFichierTxt", "equals_1", this.type_))) {
            this.variables.set_3(this.owner_1(this.p_1(3)), this.p_1(3), ::jcall(value, "toString_0"));
            return true;
        }
        if ((!(::jinstanceof(value, "Number")) && !(::jinstanceof(value, "String")))) {
            return false;
        }
        local number = 0.0;
        try {
            number = ::Double.parseDouble_1(::jcall(value, "toString_0"));
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "NumberFormatException")) {
                local invalid = jcaught1;
            return false;
            } else {
                throw jcaught1;
            }
        }
        if ((::Double.isNaN_1(number) || ::Double.isInfinite_1(number))) {
            return false;
        }
        this.variables.set_3(this.scene, this.p_1(3), number);
        return true;
    }
    

    function copyValue_1(source) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        if (::jinstanceof(source, "Map")) {
            local result = ::HashMap().jinit_HashMap_0();
            local values = source;
            foreach (key in ::jforeach(values.keySet_0())) {
                result.put_2(::jcall(key, "toString_0"), ::GDInstruction.copyValue_1(values.get_1(key)));
            }
            return result;
        }
        if (::jinstanceof(source, "ArrayList")) {
            local copy = ::ArrayList().jinit_ArrayList_0();
            foreach (child in ::jforeach(source)) {
                copy.add_1(::GDInstruction.copyValue_1(child));
            }
            return copy;
        }
        if (::jgetclass(source).isArray_0()) {
            local length = ::Array.getLength_1(source);
            local component = ::jgetclass(source).getComponentType_0();
            local copy = ::Array.newInstance_2(component, length);
            if (component.isPrimitive_0()) {
                ::System.arraycopy_5(source, 0, copy, 0, length);
            } else {
                for (local i = 0; (i < length); i++) {
                    local child = ::Array.get_2(source, i);
                    if ((child != null)) {
                        ::Array.set_3(copy, i, ::GDInstruction.copyValue_1(child));
                    }
                }
            }
            return copy;
        }
        return source;
    }
    

    function copyToArgument_2(argument, source) {
        local target = this.arguments.get_1(::GDInstructionOperands.unquote_1(argument));
        if ((target == null)) {
            return false;
        }
        local owner = (::jcall(this.type_, "equals_1", "CopyVariableToArgument") ? this.scene : this.owner_1(source));
        if (!this.variables.has_2(owner, source)) {
            return false;
        }
        local copy = ::GDInstruction.copyValue_1(this.variables.get_2(owner, source));
        if (::jinstanceof(target, "String")) {
            local path = target;
            this.variables.set_3(this.owner_1(path), path, copy);
            return true;
        }
        if ((::jinstanceof(target, "Map") && ::jinstanceof(copy, "Map"))) {
            local destination = target;
            destination.clear_0();
            destination.putAll_1(copy);
            return true;
        }
        if ((::jinstanceof(target, "ArrayList") && ::jinstanceof(copy, "ArrayList"))) {
            local destination = target;
            destination.clear_0();
            destination.addAll_1(copy);
            return true;
        }
        if ((((::jgetclass(target) == ::jgetclass(copy)) && ::jgetclass(target).isArray_0()) && (::Array.getLength_1(target) == ::Array.getLength_1(copy)))) {
            ::System.arraycopy_5(copy, 0, target, 0, ::Array.getLength_1(copy));
            return true;
        }
        return false;
    }
    

    function adjusted_1(original) {
        return this.adjusted_2(original, 2);
    }
    

    function adjusted_2(original, operator) {
        local delta = this.n_1(::jint(operator + 1));
        switch (this.p_1(operator)) {
        case "+":
                return (original + delta);
        case "-":
                return (original - delta);
        case "*":
                return (original * delta);
        case "/":
                return ((delta == 0.0) ? original : (delta != 0 ? original / delta : ::jfdiv(original, delta)));
        case "=":
                return delta;
        default:
                throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Audio operator " + ::jstr(this.p_1(operator))));
        }
    }
    

    function adjustAudioChannel_0() {
        local index = ::jd2i(this.n_1(1));
        local channel = ((((::jcall("ModPlayingOffsetSoundChannel", "equals_1", this.type_) || ::jcall("SetSoundChannelPitch", "equals_1", this.type_)) || ::jcall("SetSoundChannelVolume", "equals_1", this.type_)) ? this.game.soundChannels : this.game.musicChannels)).get_1(index);
        if ((channel == null)) {
            return false;
        }
        if ((::jcall("ModPitchMusicChannel", "equals_1", this.type_) || ::jcall("SetSoundChannelPitch", "equals_1", this.type_))) {
            ::GDGlobals.applyPitch_2(channel.player, this.adjusted_1(::GDGlobals.pitch_1(channel)));
        } else if (::jcall(this.type_, "startsWith_1", "ModPlayingOffset")) {
            local position = this.adjusted_1((((channel.player.getMediaTime_0()).tofloat()).tofloat() / 1000000.0));
            channel.player.setMediaTime_1(((::Math.max_2(0, position) * 1000000)));
        } else {
            local music = channel;
            local volume = ::Math.max_2(0, ::Math.min_2(100, this.adjusted_1((music.volume + music.volumeFraction))));
            local rounded = ::jint(::Math.round_1(volume));
            if (((rounded).tofloat() != music.volume)) {
                music.setVolume_1(rounded);
            }
            music.volume = (rounded).tofloat();
            music.volumeFraction = (volume - (rounded).tofloat());
        }
        return true;
    }
    

    function flag_1(current) {
        return (::jcall("Toggle", "equals_1", this.p_1(1)) ? !current : ::Boolean.parseBoolean_1(this.p_1(1)));
    }
    

    function toggle_2(owner, path) {
        this.variables.set_3(owner, path, !::jcall(true, "equals_1", this.variables.get_2(owner, path)));
    }
    

    function matches_2(left, op) {
        return ::GDInstructionOperands.compare_3(left, this.p_1(op), this.n_1(::jint(op + 1)));
    }
    

    function readStructure_2(destination, source) {
        foreach (key in ::jforeach(source.keysAsArray_0())) {
            local child = ::jcall(key, "toString_0");
            local value = source.get_1(child);
            if ((::jinstanceof(value, "JSONObject") && this.variables.has_2(destination, child))) {
                local nested = this.variables.get_2(destination, child);
                if (((!(::jinstanceof(nested, "String")) && !(::jinstanceof(nested, "Number"))) && !(::jinstanceof(nested, "Boolean")))) {
                    this.readStructure_2(nested, value);
                    continue;
                }
            }
            this.variables.set_3(destination, child, this.jsonValue_1(value));
        }
    }
    

    function jsonValue_1(item) {
        if ((item == ::JSONObject.staticGet_NULL())) {
            return "";
        }
        if (::jinstanceof(item, "JSONObject")) {
            local structure = ::HashMap().jinit_HashMap_0();
            this.readStructure_2(structure, item);
            return structure;
        }
        if (::jinstanceof(item, "JSONArray")) {
            local array_ = item;
            local values = ::jnewarray(::jcall(array_, "length_0"), null);
            for (local i = 0; (i < ::jcall(array_, "length_0")); i++) {
                values[i] = this.jsonValue_1(array_.get_1(i));
            }
            return values;
        }
        return item;
    }
    

    function followGroup_0() {
        this.collect_2(this.p_1(1), this.selection);
        if (::jcall(this.selection, "isEmpty_0")) {
            return false;
        }
        local layerName = this.selection.get_1(0).gdObject.gdLayerName;
        local left = ::Double.staticGet_POSITIVE_INFINITY();
        local top = ::Double.staticGet_POSITIVE_INFINITY();
        local right = ::Double.staticGet_NEGATIVE_INFINITY();
        local bottom = ::Double.staticGet_NEGATIVE_INFINITY();
        foreach (layer in ::jforeach(this.selection)) {
            if (layer.isDestroyed_0()) {
                continue;
            }
            local anyType = layer.gdObject;
            left = ::Math.min_2(left, ::GDInstructionOperands.property_2(anyType, "BoundingBoxLeft"));
            top = ::Math.min_2(top, ::GDInstructionOperands.property_2(anyType, "BoundingBoxTop"));
            right = ::Math.max_2(right, ::GDInstructionOperands.property_2(anyType, "BoundingBoxRight"));
            bottom = ::Math.max_2(bottom, ::GDInstructionOperands.property_2(anyType, "BoundingBoxBottom"));
        }
        if (!::Double.isFinite_1(left)) {
            return false;
        }
        local width = ((right - left) + (2.0 * this.n_1(2)));
        local height = ((bottom - top) + (2.0 * this.n_1(3)));
        local wrapper = ::jcall(this.type_, "equals_1", "FollowObjectsWithCamera::FollowObjectsWithCamera");
        local maximum = this.n_1((wrapper ? 5 : 4));
        local speed = this.n_1((wrapper ? 8 : 5));
        local ratio = ((speed > 0.0) ? speed : 0.05);
        local screenWidth = this.util.SceneWindowWidth_0();
        local screenHeight = this.util.SceneWindowHeight_0();
        local targetZoom = ::Math.min_2(((maximum == 0.0) ? 1 : maximum), ::Math.min_2((screenWidth / ::Math.max_2(1, width)), (screenHeight / ::Math.max_2(1, height))));
        this.variables.set_3(this.scene, "__FollowObjects.CameraWidth", width);
        this.variables.set_3(this.scene, "__FollowObjects.CameraHeight", height);
        this.variables.set_3(this.scene, "__FollowObjects.CameraZoom", targetZoom);
        this.state.easeView_5(layerName, ((((left + right) - (screenWidth).tofloat())) / (2.0).tofloat()), ((((top + bottom) - (screenHeight).tofloat())) / (2.0).tofloat()), targetZoom, ratio);
        return true;
    }
    

    function copyView_0() {
        local source = this.s_1(1);
        local destination = this.s_1(3);
        local left = (this.copySetting_1(5) ? this.state.cameraLeft_1(source) : this.state.cameraLeft_1(destination));
        local top = (this.copySetting_1(6) ? this.state.cameraTop_1(source) : this.state.cameraTop_1(destination));
        this.state.centerWorldView_3(destination, left, top);
        if (this.copySetting_1(7)) {
            this.state.setCameraZoom_2(destination, this.state.cameraZoom_1(source));
        }
        if (this.copySetting_1(8)) {
            this.state.cameraAngles.put_2(destination, this.state.cameraAngles.getOrDefault_2(source, 0.0));
        }
        return true;
    }
    

    function copySetting_1(index) {
        local flag = this.p_1(index);
        return (((::jcall(flag, "isEmpty_0") || ::jcall("yes", "equalsIgnoreCase_1", flag)) || ::jcall("true", "equalsIgnoreCase_1", flag)) || ::jcall("oui", "equalsIgnoreCase_1", flag));
    }
    

    function travel_2(index, picked) {
        this.collect_2(this.p_1(1), this.selection);
        if (::jcall(this.selection, "isEmpty_0")) {
            return false;
        }
        for (this.selected = 0; (this.selected < this.selection.size_0()); this.selected++) {
            local actor = this.selection.get_1(this.selected);
            if (((index >= 0) && (index != this.selected))) {
                continue;
            }
            if (((picked.len() > 0) && (actor != this.sourceLayerForTravel_1(picked)))) {
                continue;
            }
            if (((this.state.paths.speed_1(actor) > 0.0) || this.state.paths.found_1(actor))) {
                continue;
            }
            local minimum = ::jint(::Math.abs_1(this.n_1(3)));
            local maximum = ::jint(::Math.abs_1(this.n_1(4)));
            local distance = this.util.RandomInRange_2(((minimum == 0) ? 100 : minimum), ((maximum == 0) ? 200 : maximum));
            local spread = ::jd2i(((180.0 * ((1.0 - this.n_1(6))))));
            local direction = ::Math.toRadians_1((this.n_1(5) + (this.util.RandomInRange_2(::jint(-spread), spread)).tofloat()));
            this.state.paths.destination_3(actor, ::jint(actor.getXP_0() + ::jint(::Math.round_1(((distance).tofloat() * ::Math.cos_1(direction))))), ::jint(actor.getYP_0() + ::jint(::Math.round_1(((distance).tofloat() * ::Math.sin_1(direction))))));
        }
        return true;
    }
    

    function sourceLayerForTravel_1(picked) {
        foreach (layer in ::jforeach(picked)) {
            if (((layer != null) && ::jcall(this.selection, "contains_1", layer))) {
                return layer;
            }
        }
        return this.selection.get_1(this.selected);
    }
    

    function withSceneCondition_2(node, count) {
        this.behaviorExpressions.put_2(this.type_, node);
        this.sceneConditionArguments = count;
        return this;
    }
    

    function evaluateSceneCondition_2(index, picked) {
        local node = this.behaviorExpressions.get_1(this.type_);
        if ((this.sceneConditionArguments == 0)) {
            node.processExtensionParams_4(::jnewarray(1, null), ::jnewarray(1, 0), ::jnewarray(1, 0), ::jnewarray(1, 0.0));
            return (this.inverted != ::jcall(true, "equals_1", node.getReturnValue_0()));
        }
        this.collect_2(this.p_1(1), this.selection);
        for (local i = 0; (i < this.selection.size_0()); i++) {
            local layer = this.selection.get_1(i);
            if (((index >= 0) && (index != i))) {
                continue;
            }
            if (((picked.len() > 0) && (this.sourceLayer_1(this.selection) != layer))) {
                continue;
            }
            node.processExtensionParams_4(["", layer], ::jnewarray(2, 0), ::jnewarray(2, 0), ::jnewarray(2, 0.0));
            if (::jcall(true, "equals_1", node.getReturnValue_0())) {
                return !this.inverted;
            }
        }
        return this.inverted;
    }
    

    function withSettingsClient_1(client) {
        this.state.dialogs.bind_1(client);
        return this;
    }
    

    function withFloatingLabel_2(distance, seconds) {
        this.noticeDistance = distance;
        this.noticeSeconds = seconds;
        return this;
    }
    

    function afterDirectoryCreation_1(result) {
        this.directoryResult = result;
        return this;
    }
    

    function transition_1(start) {
        this.collect_2(this.p_1(0), this.selection);
        local matched = false;
        foreach (layer in ::jforeach(this.selection)) {
            if (layer.isDestroyed_0()) {
                continue;
            }
            if (!start) {
                matched = (((matched ? 1 : 0) | (((layer.transition.len() != 0) && layer.transition[0].ended_0()) ? 1 : 0)) != 0);
            } else if (((layer.transition.len() == 0) || layer.transition[0].ended_0())) {
                local color = this.s_1(2);
                layer.transition = [::GDFlashTransition().jinit_GDFlashTransition_6(this.state, (::jcall(color, "isEmpty_0") ? 0 : ::GDRichText.rgb_1(color)), this.n_1(3), this.s_1(4), this.s_1(5), (::jcall(this.p_1(6), "isEmpty_0") ? 255 : ::jd2i(this.n_1(6))))];
                matched = true;
            }
        }
        return (this.inverted != matched);
    }
    

    function dialogueBox_0() {
        this.collect_2(this.p_1(0), this.selection);
        local operation = ::jcall(this.type_, "substring_1", ::jint(::jcall(this.type_, "lastIndexOf_1", "::") + 2));
        local frame = this.state.frameIndex_0();
        local matches = false;
        foreach (layer in ::jforeach(this.selection)) {
            local box = layer.dialogueBox;
            if ((box == ::GDDialogueBox.staticGet_EMPTY())) {
                continue;
            }
            box.input_2(this.state, layer);
            switch (operation) {
            case "IsOpen":
                    matches = (((matches ? 1 : 0) | (box.isOpen_0() ? 1 : 0)) != 0);
                    continue;
            case "IsTyping":
                    matches = (((matches ? 1 : 0) | (box.typing_0() ? 1 : 0)) != 0);
                    continue;
            case "IsWaitingForChoice":
                    matches = (((matches ? 1 : 0) | (box.waiting_0() ? 1 : 0)) != 0);
                    continue;
            case "WasFinished":
                    matches = (((matches ? 1 : 0) | (box.finished_1(frame) ? 1 : 0)) != 0);
                    continue;
            case "HasJustAdvanced":
                    matches = (((matches ? 1 : 0) | (box.advanced_1(frame) ? 1 : 0)) != 0);
                    continue;
            case "WasTypedCharacter":
                    matches = (((matches ? 1 : 0) | (box.typed_1(frame) ? 1 : 0)) != 0);
                    continue;
            case "WasChoicePicked":
                    matches = (((matches ? 1 : 0) | (box.chose_1(frame) ? 1 : 0)) != 0);
                    continue;
            case "IsChoicePicked":
                    matches = (((matches ? 1 : 0) | ((box.chose_1(frame) && ::jcall(box.picked_1(frame), "equals_1", this.s_1(1))) ? 1 : 0)) != 0);
                    continue;
            case "Open":
                    box.open_1(this.state);
                    break;
            case "Close":
                    box.close_1(this.state);
                    break;
            case "Clear":
                    box.clear_0();
                    break;
            case "SkipTyping":
                    box.skip_0();
                    break;
            case "Advance":
                    box.advance_1(this.state);
                    break;
            case "AddLine":
            case "ShowLine":
                    box.addLine_5(this.state, this.s_1(1), this.s_1(2), this.s_1(3), ::jcall(operation, "equals_1", "ShowLine"));
                    break;
            case "AddChoice":
                    box.addChoice_2(this.s_1(1), this.s_1(2));
                    break;
            case "SetTypingSpeed":
                    box.setSpeed_1(this.n_1(1));
                    break;
            case "SetShouldPauseGame":
                    box.setPause_2(this.state, (::jcall("yes", "equalsIgnoreCase_1", this.p_1(1)) || ::Boolean.parseBoolean_1(this.p_1(1))));
                    break;
            case "SetShouldShowPortrait":
                    box.setPortrait_1((::jcall("yes", "equalsIgnoreCase_1", this.p_1(1)) || ::Boolean.parseBoolean_1(this.p_1(1))));
                    break;
            default:
                    return false;
            }
            matches = true;
        }
        return (this.inverted != matches);
    }
    

    function withGamepadTester_5(controls, width, height, sceneWidth, sceneHeight) {
        this.testerControls = controls;
        this.testerWidth = width;
        this.testerHeight = height;
        this.testerSceneWidth = sceneWidth;
        this.testerSceneHeight = sceneHeight;
        return this;
    }
    

    function weaponHud_0() {
        this.collect_2(this.p_1(0), this.selection);
        local operation = ::jcall(this.type_, "substring_1", ::jint(::jcall(this.type_, "lastIndexOf_1", "::") + 2));
        local matched = false;
        foreach (layer in ::jforeach(this.selection)) {
            local hud = layer.weaponHud;
            if ((hud == ::GDWeaponHud.staticGet_EMPTY())) {
                continue;
            }
            switch (operation) {
            case "WasWeaponChanged":
                    matched = (((matched ? 1 : 0) | (hud.changed_2(this.state, layer) ? 1 : 0)) != 0);
                    continue;
            case "SetSlot":
                    hud.setSlot_6(::jd2i(this.n_1(1)), this.s_1(3), ::jd2i(this.n_1(5)), ::jd2i(this.n_1(6)), ::jd2i(this.n_1(7)), (::jcall("yes", "equals_1", this.p_1(8)) || ::Boolean.parseBoolean_1(this.p_1(8))));
                    break;
            case "SelectSlot":
                    hud.select_2(::jd2i(this.n_1(1)), this.state.frameIndex_0());
                    break;
            case "SetAmmo":
                    hud.ammo_3(::jd2i(this.n_1(1)), ::jd2i(this.n_1(2)), ::jd2i(this.n_1(3)));
                    break;
            case "SetReloadTimeLeft":
                    hud.reload_2(this.n_1(1), this.n_1(2));
                    break;
            case "TriggerFireFlash":
            case "TriggerEmptyFlash":
                    hud.flash_2(::System.currentTimeMillis_0(), ::jcall(operation, "equals_1", "TriggerEmptyFlash"));
                    break;
            default:
                    return false;
            }
            matched = true;
        }
        return (this.inverted != matched);
    }
    

    function upgradePicker_0() {
        this.collect_2(this.p_1(0), this.selection);
        local operation = ::jcall(this.type_, "substring_1", ::jint(::jcall(this.type_, "lastIndexOf_1", "::") + 2));
        local frame = this.state.frameIndex_0();
        local matches = false;
        foreach (layer in ::jforeach(this.selection)) {
            local picker = layer.upgradePicker;
            if ((picker == ::GDUpgradePicker.staticGet_EMPTY())) {
                continue;
            }
            picker.input_2(this.state, layer);
            switch (operation) {
            case "IsOpen":
                    matches = (((matches ? 1 : 0) | (picker.isOpen_0() ? 1 : 0)) != 0);
                    continue;
            case "WasCardPicked":
                    matches = (((matches ? 1 : 0) | (picker.wasPicked_1(frame) ? 1 : 0)) != 0);
                    continue;
            case "IsCardPicked":
                    matches = (((matches ? 1 : 0) | (picker.picked_2(frame, this.s_1(1)) ? 1 : 0)) != 0);
                    continue;
            case "WasRerolled":
                    matches = (((matches ? 1 : 0) | (picker.rerolled_1(frame) ? 1 : 0)) != 0);
                    continue;
            case "Clear":
                    picker.clear_0();
                    break;
            case "AddCard":
                    picker.add_7(this.s_1(1), this.s_1(2), this.s_1(3), this.s_1(4), this.s_1(5), this.s_1(6), this.s_1(7));
                    break;
            case "SetTitle":
                    picker.title = this.s_1(1);
                    break;
            case "SetSubtitle":
                    picker.subtitle = this.s_1(1);
                    break;
            case "SetRerollText":
                    picker.rerollText = this.s_1(1);
                    break;
            case "SetRerollCount":
                    picker.rerolls = ::Math.max_2(0, ::jd2i(this.n_1(1)));
                    break;
            case "Open":
                    picker.open_1(this.state);
                    break;
            case "Close":
                    picker.close_1(this.state);
                    break;
            default:
                    return false;
            }
            matches = true;
        }
        return (this.inverted != matches);
    }
    

    function inventory_0() {
        this.collect_2(this.p_1(0), this.selection);
        local op = ::jcall(this.type_, "substring_1", ::jint(::jcall(this.type_, "lastIndexOf_1", "::") + 2));
        local matched = false;
        foreach (layer in ::jforeach(this.selection)) {
            local shop = layer.shop;
            if ((shop == ::GDShopDialog.staticGet_EMPTY())) {
                continue;
            }
            shop.input_2(this.state, layer);
            switch (op) {
            case "IsOpen":
                    matched = (((matched ? 1 : 0) | (layer.isVisible_0() ? 1 : 0)) != 0);
                    continue;
            case "IsItemBought":
                    matched = (((matched ? 1 : 0) | (!::jcall(shop.bought_0(), "isEmpty_0") ? 1 : 0)) != 0);
                    continue;
            case "WasItemBought":
                    matched = (((matched ? 1 : 0) | (::jcall(shop.bought_0(), "equals_1", this.s_1(1)) ? 1 : 0)) != 0);
                    continue;
            case "IsPurchaseFailed":
                    matched = (((matched ? 1 : 0) | (!::jcall(shop.failure_0(), "isEmpty_0") ? 1 : 0)) != 0);
                    continue;
            case "WasClosed":
                    matched = (((matched ? 1 : 0) | (shop.closed_1(this.state.frameIndex_0()) ? 1 : 0)) != 0);
                    continue;
            case "IsItemLocked":
                    matched = (((matched ? 1 : 0) | ((shop.known_1(this.s_1(1)) && shop.item_1(this.s_1(1)).locked) ? 1 : 0)) != 0);
                    continue;
            case "Open":
                    shop.open_2(layer, this.state.frameIndex_0());
                    break;
            case "Amount":
                    matched = (((matched ? 1 : 0) | (this.matches_2(shop.amount_0(), 1) ? 1 : 0)) != 0);
                    continue;
            case "SetAmount":
                    shop.amount_1(::jd2i(this.adjusted_2(shop.amount_0(), 1)));
                    break;
            case "SetAmountInstantly":
                    shop.amount_1(::jd2i(this.n_1(1)));
                    break;
            case "SetMoney":
                    shop.money_2(this.s_1(1), ::jd2i(this.n_1(2)));
                    break;
            case "AddItem":
                    shop.add_6(this.s_1(1), this.s_1(2), this.s_1(3), ::jd2i(this.n_1(4)), this.s_1(5), this.s_1(6));
                    break;
            case "AddItemsFromVariable":
                    local source = this.p_1(1);
                    local values = this.variables.get_2(this.owner_1(source), source);
                    for (local i = 0; this.variables.has_2(values, ::Integer.toString_1(i)); i += (i != 2147483647 ? 1 : -4294967295)) {
                        local row = this.variables.get_2(values, ::Integer.toString_1(i));
                        shop.add_6(::jcall(this.variables.get_2(row, "Id"), "toString_0"), ::jcall(this.variables.get_2(row, "Title"), "toString_0"), ::jcall(this.variables.get_2(row, "Description"), "toString_0"), ::jd2i(this.numericVariable_2(row, "Price")), ::jcall(this.variables.get_2(row, "Icon"), "toString_0"), ::jcall(this.variables.get_2(row, "Category"), "toString_0"));
                    }
                    break;
            case "SaveToVariable":
            case "LoadFromVariable":
                    local path = (::jstr(this.p_1(1)) + ".ShopInventory");
                    if (::jcall("SaveToVariable", "equals_1", op)) {
                        this.variables.set_3(this.owner_1(path), path, shop.save_0());
                    } else if (this.variables.has_2(this.owner_1(path), path)) {
                        shop.load_1(::jcall(this.variables.get_2(this.owner_1(path), path), "toString_0"));
                    }
                    break;
            default:
                    local id = this.s_1(1);
                    if (!shop.known_1(id)) {
                        continue;
                    }
                    local item = shop.item_1(id);
                    switch (op) {
                    case "SetItemMaxLevel":
                            item.max = ::Math.max_2(0, ::jd2i(this.n_1(2)));
                            break;
                    case "SetItemLevel":
                            item.level = ::Math.max_2(0, ::jd2i(this.n_1(2)));
                            break;
                    case "SetItemPriceMultiplier":
                            item.multiplier = ::Math.max_2(0, this.n_1(2));
                            break;
                    case "SetItemCurrency":
                            item.currency = this.s_1(2);
                            break;
                    case "SetItemCanBeEquipped":
                            item.equip = (::jcall("yes", "equals_1", this.p_1(2)) || ::Boolean.parseBoolean_1(this.p_1(2)));
                            break;
                    case "EquipItem":
                            shop.equip_1(item);
                            break;
                    case "LockItem":
                            item.locked = (::jcall("yes", "equals_1", this.p_1(2)) || ::Boolean.parseBoolean_1(this.p_1(2)));
                            item.lockReason = this.s_1(3);
                            break;
                    default:
                            return false;
                    }
                    break;
            }
            matched = true;
        }
        return (this.inverted != matched);
    }
    

    function dialog_0() {
        if (::jcall(this.type_, "equals_1", "SettingsDialog::IsToggleOn")) {
            return (this.inverted != ((this.state.dialogs.number_1(this.s_1(1)) >= 0.5)));
        }
        if (::jcall(this.type_, "equals_1", "SettingsDialog::ChoiceValue")) {
            return (this.inverted != ::GDInstructionOperands.compare_3(::jcall(this.state.dialogs.label_1(this.s_1(3)), "compareTo_1", this.s_1(2)), this.p_1(1), 0));
        }
        this.collect_2(this.p_1(0), this.selection);
        local operation = ::jcall(this.type_, "substring_1", ::jint(::jcall(this.type_, "lastIndexOf_1", "::") + 2));
        local matched = false;
        foreach (layer in ::jforeach(this.selection)) {
            local dialog = layer.dialog;
            if ((dialog == ::GDSettingsDialog.staticGet_EMPTY())) {
                continue;
            }
            dialog.input_2(this.state, layer);
            switch (operation) {
            case "AddSlider":
                    dialog.slider_9(this.state, this.s_1(1), this.s_1(2), this.n_1(3), this.n_1(4), this.n_1(5), this.n_1(6), this.s_1(7), this.s_1(8));
                    break;
            case "AddChoice":
                    dialog.choice_6(this.state, this.s_1(1), this.s_1(2), this.s_1(3), ::jd2i(this.n_1(4)), this.s_1(5));
                    break;
            case "AddToggle":
                    dialog.toggle_5(this.state, this.s_1(1), this.s_1(2), (::jcall("yes", "equalsIgnoreCase_1", this.p_1(3)) || ::Boolean.parseBoolean_1(this.p_1(3))), this.s_1(4));
                    break;
            case "SetDescription":
                    dialog.describe_2(this.s_1(1), this.s_1(2));
                    break;
            case "Open":
                    dialog.open_2(this.state, layer);
                    break;
            case "IsOpen":
                    matched = (((matched ? 1 : 0) | (layer.isVisible_0() ? 1 : 0)) != 0);
                    continue;
            case "WasClosed":
                    matched = (((matched ? 1 : 0) | (dialog.wasClosed_1(this.state.frameIndex_0()) ? 1 : 0)) != 0);
                    continue;
            case "WasAnySettingChanged":
                    matched = (((matched ? 1 : 0) | (dialog.changed_1(this.state.frameIndex_0()) ? 1 : 0)) != 0);
                    continue;
            case "IsSelectionMoved":
                    matched = (((matched ? 1 : 0) | (dialog.moved_1(this.state.frameIndex_0()) ? 1 : 0)) != 0);
                    continue;
            case "IsButtonClicked":
                    matched = (((matched ? 1 : 0) | (dialog.clicked_1(this.s_1(1)) ? 1 : 0)) != 0);
                    continue;
            default:
                    return false;
            }
            matched = true;
        }
        return (this.inverted != matched);
    }
    

    function withAbsorptionSlots_2(source, target) {
        this.absorptionSource = source;
        this.absorptionTarget = target;
        return this;
    }
    

    function execute_2(index, picked) {
        this.context = picked;
        this.selection.clear_0();
        this.selected = 0;
        if ((!::jcall(this.directoryResult, "isEmpty_0") && !::jcall(::GDDirectories.staticGet_OK(), "equals_1", this.variables.get_2(this.scene, this.directoryResult)))) {
            return false;
        }
        if ((((::jcall(this.type_, "equals_1", "Absorbus::PlaceImage") || ::jcall(this.type_, "equals_1", "Absorbus::RemoveWithImage")) || ::jcall(this.type_, "equals_1", "Absorbus::Absorb")) || ::jcall(this.type_, "equals_1", "Absorbus::AreGoingNearer"))) {
            return (this.inverted != ::GDAbsorbus.execute_5(this, this.type_, picked, this.absorptionSource, this.absorptionTarget));
        }
        if (::jcall(this.type_, "startsWith_1", "JointConnector::")) {
            return ::GDJointConnector.execute_4(this, this.type_, picked, index);
        }
        if ((::jcall(this.type_, "equals_1", "DungeonGenerator::GenerateDungeonRooms") || ::jcall(this.type_, "equals_1", "DungeonGenerator::GenerateDungeonCave"))) {
            return ::GDDungeonGenerator.generate_4(this, ::jcall(this.type_, "endsWith_1", "Cave"), this.namedObjects, this.dungeonImages);
        }
        if (::jcall(this.type_, "equals_1", "DungeonGenerator::IsRoomEntrance")) {
            this.collect_2(this.p_1(1), this.selection);
            return (this.inverted != ((!::jcall(this.selection, "isEmpty_0") && (this.numericVariable_2(this.sourceLayer_1(this.selection).gdObject, "__DungeonGenerator.IsRoomEntrance") != 0.0))));
        }
        if (::jcall(this.type_, "startsWith_1", "DialogueTree::")) {
            return (this.inverted != this.state.dialogue.execute_3(this, ::jcall(this.type_, "substring_1", ::jcall("DialogueTree::", "length_0")), this.state.frameIndex_0()));
        }
        if (::jcall(this.type_, "startsWith_1", "BoidsMovement::BoidsMovement::")) {
            local operation = ::jcall(this.type_, "substring_1", ::jint(::jcall(this.type_, "lastIndexOf_1", "::") + 2));
            if (::jcall("MoveToObject", "equals_1", operation)) {
                this.collect_2(this.p_1(2), this.selection);
                if (::jcall(this.selection, "isEmpty_0")) {
                    return false;
                }
                local target = this.selection.get_1(0);
                this.collect_2(this.p_1(0), this.selection);
                local weight = this.n_1(3);
                foreach (bird in ::jforeach(this.selection)) {
                    this.state.flock.seek_3(bird, target, weight);
                }
            } else if (::jcall("MoveToPosition", "equals_1", operation)) {
                local x = this.n_1(2);
                local y = this.n_1(3);
                local weight = this.n_1(4);
                this.collect_2(this.p_1(0), this.selection);
                foreach (bird in ::jforeach(this.selection)) {
                    this.state.flock.seek_4(bird, x, y, weight);
                }
            } else if (::jcall("AvoidObject", "equals_1", operation)) {
                local radius = this.n_1(3);
                local weight = this.n_1(4);
                local obstacles = ::ArrayList().jinit_ArrayList_0();
                this.collect_2(this.p_1(2), obstacles);
                this.collect_2(this.p_1(0), this.selection);
                foreach (bird in ::jforeach(this.selection)) {
                    foreach (obstacle in ::jforeach(obstacles)) {
                        if ((bird != obstacle)) {
                            this.state.flock.avoid_5(bird, obstacle.gdObject.CenterX_0(), obstacle.gdObject.CenterY_0(), radius, weight);
                        }
                    }
                }
            } else if (::jcall(operation, "startsWith_1", "Set")) {
                this.collect_2(this.p_1(0), this.selection);
                local key = ::jcall(operation, "substring_1", 3);
                local value = this.n_1(2);
                foreach (bird in ::jforeach(this.selection)) {
                    this.state.flock.set_3(bird, key, value);
                }
            }
            return true;
        }
        if ((::jcall(this.type_, "equals_1", "GameOverDialog::GameOverDialog::SetScore") || ::jcall(this.type_, "equals_1", "GameOverDialog::GameOverDialog::IsRetryClicked"))) {
            this.collect_2(this.p_1(0), this.selection);
            local accepted = false;
            foreach (dialogLayer in ::jforeach(this.selection)) {
                local gameOver = dialogLayer.gameOverDialog;
                if ((gameOver == ::GDGameOverDialog.staticGet_EMPTY())) {
                    continue;
                }
                if (::jcall(this.type_, "endsWith_1", "::SetScore")) {
                    gameOver.setScore_1(::jd2i(this.n_1(1)));
                    accepted = true;
                } else {
                    accepted = (((accepted ? 1 : 0) | (gameOver.retryClicked_2(this.state, dialogLayer) ? 1 : 0)) != 0);
                }
            }
            return (this.inverted != accepted);
        }
        if ((this.state.quests.enabled && (((((((::jcall(this.type_, "startsWith_1", "InventoryUI::") || ::jcall(this.type_, "startsWith_1", "Objectives::")) || ::jcall(this.type_, "startsWith_1", "ObjectiveMarker::")) || ::jcall(this.type_, "startsWith_1", "PauseMenu::PauseDialog::")) || ::jcall(this.type_, "equals_1", "Inventories::SetItemCount")) || ::jcall(this.type_, "equals_1", "Inventories::SetIsItemEquipped")) || ::jcall(this.type_, "equals_1", "Inventories::RemoveItem"))))) {
            return (this.inverted != this.state.quests.process_2(this, this.type_));
        }
        if (::jcall(this.type_, "startsWith_1", "CharacterSelector::CharacterSelector::")) {
            this.collect_2(this.p_1(0), this.selection);
            local operation = ::jcall(this.type_, "substring_1", ::jint(::jcall(this.type_, "lastIndexOf_1", "::") + 2));
            local matched = false;
            foreach (layer in ::jforeach(this.selection)) {
                if ((layer.characterSelector != ::GDCharacterSelector.staticGet_EMPTY())) {
                    matched = (((matched ? 1 : 0) | (layer.characterSelector.process_3(this, layer, operation) ? 1 : 0)) != 0);
                }
            }
            return (this.inverted != matched);
        }
        if (::jcall(this.type_, "startsWith_1", "WeaponHUD::WeaponHUD::")) {
            return this.weaponHud_0();
        }
        if (::jcall(this.type_, "startsWith_1", "UpgradePicker::UpgradePicker::")) {
            return this.upgradePicker_0();
        }
        if (::jcall(this.type_, "startsWith_1", "DialogueBox::DialogueBox::")) {
            return this.dialogueBox_0();
        }
        if (::jcall(this.type_, "equals_1", "FlashTransitionPainter::FlashTransitionPainter::PaintEffect")) {
            return this.transition_1(true);
        }
        if (::jcall(this.type_, "equals_1", "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")) {
            return this.transition_1(false);
        }
        if ((::jcall(this.type_, "startsWith_1", "Shop::ShopDialog::") || ::jcall(this.type_, "startsWith_1", "Shop::CurrencyCounter::"))) {
            return this.inventory_0();
        }
        if (::jcall(this.type_, "equals_1", "FloatingText::FloatingText::SetText")) {
            this.collect_2(this.p_1(0), this.selection);
            if (::jcall(this.selection, "isEmpty_0")) {
                return false;
            }
            local label = this.selection.get_1(::jint(this.selection.size_0() - 1));
            label.floatingLabel = this.s_1(2);
            this.state.tweens.start_8(label, "Notice", false, ((label.getYP_0()).tofloat() - this.noticeDistance), "easeOutQuad", this.state.sceneTime_0(), ::jd2l(((1000.0 * this.noticeSeconds))), true);
            return true;
        }
        if ((::jcall(this.type_, "startsWith_1", "SettingsDialog::") || ::jcall(this.type_, "startsWith_1", "PauseMenu::PauseDialog::"))) {
            return this.dialog_0();
        }
        if (::jcall(this.type_, "startsWith_1", "TitleMenu::TitleMenu::")) {
            local name = this.p_1(0);
            this.collect_2(name, this.selection);
            local check = ::jcall(this.type_, "endsWith_1", "::WasAnyButtonClicked");
            local clicked = false;
            foreach (layer in ::jforeach(this.selection)) {
                local menu = layer.titleMenu;
                if ((menu == ::GDTitleMenu.staticGet_EMPTY())) {
                    continue;
                }
                if ((check && menu.input_2(this.state, layer))) {
                    this.state.titleClicks.put_2(name, menu.clicked_0());
                    clicked = true;
                } else if (::jcall(this.type_, "endsWith_1", "::SetButtonEnabled")) {
                    menu.enable_2(this.s_1(1), (::jcall("yes", "equalsIgnoreCase_1", this.p_1(2)) || ::jcall("true", "equalsIgnoreCase_1", this.p_1(2))));
                } else if ((::jcall(this.type_, "endsWith_1", "::ShowMenu") || ::jcall(this.type_, "endsWith_1", "::HideMenu"))) {
                    menu.show_2(layer, ::jcall(this.type_, "endsWith_1", "::ShowMenu"));
                }
            }
            if ((check && !clicked)) {
                this.state.titleClicks.remove_1(name);
            }
            return (!check || (this.inverted != clicked));
        }
        if ((this.choiceBounds.len() > 0)) {
            this.collect_2(this.choiceName, this.selection);
            foreach (choice in ::jforeach(this.selection)) {
                if (this.state.choiceClicked_2(choice, this.choiceBounds)) {
                    return !this.inverted;
                }
            }
            return this.inverted;
        }
        if ((::jcall("RTSUnitSelection::IsSelected", "equals_1", this.type_) || ::jcall("RTSUnitSelection::IsPreSelected", "equals_1", this.type_))) {
            this.collect_2(this.p_1(1), this.selection);
            local pending = ::jcall(this.type_, "endsWith_1", "::IsPreSelected");
            foreach (unit in ::jforeach(picked)) {
                if (((unit != null) && ::jcall(this.selection, "contains_1", unit))) {
                    return (this.inverted != ::jcall(this.state.unitSelection, "contains_2", unit, pending));
                }
            }
            for (local i = 0; (i < this.selection.size_0()); i++) {
                local candidate = this.selection.get_1(i);
                if (((index >= 0) && (i != index))) {
                    continue;
                }
                if ((this.inverted != ::jcall(this.state.unitSelection, "contains_2", candidate, pending))) {
                    return true;
                }
            }
            return false;
        }
        if (::jcall(this.type_, "equals_1", "TileMapTools::TileIdAtObject")) {
            return this.gridCell_0();
        }
        if ((this.sceneConditionArguments >= 0)) {
            return this.evaluateSceneCondition_2(index, picked);
        }
        local name = this.p_1(0);
        switch (this.type_) {
        case "ObjectSlicer::SliceObjectIntoPieces":
                return this.sliceObjects_1(picked);
        case "CreateByName":
                {
                    local requested = this.s_1(2);
                    if (!this.namedObjects.containsKey_1(requested)) {
                        return false;
                    }
                    local created = this.namedObjects.get_1(requested).create_4(this.state, ::jd2i(this.n_1(3)), ::jd2i(this.n_1(4)), this.s_1(5));
                    this.pick_2(picked, created);
                    return true;
                }
        case "TileMapTools::SnapOnTile":
        case "TileMapTools::SetTileIdAtObject":
        case "TileMapTools::RemoveTileAtObject":
                return this.gridCell_0();
        case "RTSUnitSelection::RTSUnitSelection":
                {
                    if ((this.selectionBoxes.len() == 0)) {
                        return false;
                    }
                    local boxes = this.selectionBoxes[0];
                    if ((boxes.instances.size_0() == 0)) {
                        boxes.create_4(this.state, 0, 0, this.s_1(3));
                    }
                    local painter = boxes.instances.get_1(0);
                    { let jso1 = painter.gdObject; jso1.zOrder = ::jd2i(this.n_1(4)) };
                    painter.setPosition_3(painter.getXP_0(), painter.getYP_0(), painter.gdObject.zOrder);
                    this.state.updateDepth_1(painter);
                    this.collect_2(this.p_1(1), this.selection);
                    this.state.unitSelection.update_9(this.state, this.selection, painter, this.util.MouseX_0(), this.util.MouseY_0(), this.p_1(7), this.p_1(5), this.p_1(6), this.boxColor);
                    return true;
                }
        case "RoomBasedCameraMovement::ActiveRoomChanged":
                return (this.inverted != this.state.roomCamera.changed);
        case "RoomBasedCameraMovement::IsCameraMoving":
                return (this.inverted != this.state.roomCamera.moving);
        case "RoomBasedCameraMovement::IsCameraZooming":
                return (this.inverted != this.state.roomCamera.zooming);
        case "RoomBasedCameraMovement::MoveCameraToActiveRoom":
                {
                    this.collect_2(this.p_1(1), this.selection);
                    local triggers = ::ArrayList().jinit_ArrayList_0();
                    this.collect_2(this.p_1(2), triggers);
                    if (::jcall(triggers, "isEmpty_0")) {
                        return false;
                    }
                    this.state.roomCamera.follow_10(this.state, this.selection, triggers.get_1(0).gdObject, this.s_1(3), this.n_1(4), this.n_1(5), this.n_1(6), this.n_1(7), this.util.SceneWindowWidth_0(), this.util.SceneWindowHeight_0());
                    return true;
                }
        case "Noise::Create":
                this.state.noiseFrequencies.putIfAbsent_2(this.s_1(1), 1.0);
                return true;
        case "Noise::SetSeed":
                this.state.noise.setSeed_1(::jd2i(this.n_1(1)));
                return true;
        case "Noise::SetFrequency":
                this.state.noiseFrequencies.put_2(this.s_1(2), this.n_1(1));
                return true;
        case "Noise::SetOctaves":
                this.state.noiseOctaves.put_2(this.s_1(2), ::Math.max_2(1, ::jd2i(this.n_1(1))));
                return true;
        case "Noise::SetPersistence":
                this.state.noisePersistence.put_2(this.s_1(2), this.n_1(1));
                return true;
        case "Noise::SetLacunarity":
                this.state.noiseLacunarity.put_2(this.s_1(2), this.n_1(1));
                return true;
        case "Checkpoints::SaveCheckpoint":
        case "Checkpoints::CheckpointExist":
        case "Checkpoints::LoadCheckpoint":
                {
                    this.collect_2(this.p_1(1), this.selection);
                    local save = ::jcall(this.type_, "endsWith_1", "::SaveCheckpoint");
                    local exists = ::jcall(this.type_, "endsWith_1", "::CheckpointExist");
                    if (::jcall(this.selection, "isEmpty_0")) {
                        return (exists && this.inverted);
                    }
                    local key = this.s_1((save ? 4 : (exists ? 2 : 3)));
                    local horizontal = ("__Checkpoints.Position.X" + key);
                    local vertical = ("__Checkpoints.Position.Y" + key);
                    if (save) {
                        local x = this.n_1(2);
                        local y = this.n_1(3);
                        local selectedOwner = false;
                        foreach (candidate in ::jforeach(this.context)) {
                            if (::jcall(this.selection, "contains_1", candidate)) {
                                selectedOwner = true;
                                break;
                            }
                        }
                        foreach (owner in ::jforeach(this.selection)) {
                            if ((selectedOwner && (owner != this.sourceLayer_1(this.selection)))) {
                                continue;
                            }
                            this.variables.set_3(owner.gdObject, horizontal, x);
                            this.variables.set_3(owner.gdObject, vertical, y);
                        }
                        return true;
                    }
                    local owner = this.sourceLayer_1(this.selection).gdObject;
                    local present = (this.variables.has_2(owner, horizontal) && this.variables.has_2(owner, vertical));
                    if (exists) {
                        return (this.inverted != present);
                    }
                    if ((!present && ((::jcall("yes", "equalsIgnoreCase_1", this.p_1(4)) || ::jcall("true", "equalsIgnoreCase_1", this.p_1(4)))))) {
                        return true;
                    }
                    local x = (present ? ::jd2i(this.numericVariable_2(owner, horizontal)) : 0);
                    local y = (present ? ::jd2i(this.numericVariable_2(owner, vertical)) : 0);
                    local targets = ::ArrayList().jinit_ArrayList_0();
                    this.collect_2(this.p_1(2), targets);
                    foreach (target in ::jforeach(targets)) {
                        target.setPosition_3(x, y, target.getZP_0());
                        target.updateGDObject_1(0);
                    }
                    return true;
                }
        case "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject":
                {
                    local copies = this.namedObjects.get_1(this.p_1(1));
                    if ((copies == null)) {
                        return false;
                    }
                    copies.createGrid_10(this.state, ::jd2i(this.n_1(2)), ::jd2i(this.n_1(3)), this.n_1(4), this.n_1(5), this.n_1(6), this.n_1(7), this.s_1(8), this.s_1(9), ::jd2i(this.n_1(10)));
                    return true;
                }
        case "RectangularFloodFill::RectangularFloodFill":
                {
                    if ((this.floodTiles.len() == 0)) {
                        return false;
                    }
                    this.collect_2(this.p_1(1), this.selection);
                    foreach (rectangle in ::jforeach(this.selection)) {
                        this.floodTiles[0].fill_6(this.state, rectangle.gdObject, this.n_1(3), this.n_1(4), this.s_1(5), ::jd2i(this.n_1(6)));
                    }
                    return true;
                }
        case "ChatBubble::ChatBubble::DrawChatBubble":
        case "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag":
                this.collect_2(name, this.selection);
                if ((::jcall(this.selection, "isEmpty_0") || (this.bubble == ::GDChatBubble.staticGet_NONE()))) {
                    return false;
                }
                this.bubble.update_4(::jd2i(this.n_1(2)), ::jd2i(this.n_1(3)), this.bubbleString_1(0), this.bubbleString_1(1));
                return true;
        case "SpriteMasking::Mask":
                local masks = ::ArrayList().jinit_ArrayList_0();
                this.collect_2(this.p_1(2), masks);
                if (::jcall(masks, "isEmpty_0")) {
                    return false;
                }
                this.collect_2(this.p_1(1), this.selection);
                foreach (masked in ::jforeach(this.selection)) {
                    masked.clipToSprite_3(masks.get_1(0), this.maskAnchorX, this.maskAnchorY);
                }
                return !::jcall(this.selection, "isEmpty_0");
        case "SpriteMasking::MaskWithShapePainter":
                local painters = ::ArrayList().jinit_ArrayList_0();
                this.collect_2(this.p_1(2), painters);
                if (::jcall(painters, "isEmpty_0")) {
                    return false;
                }
                this.collect_2(this.p_1(1), this.selection);
                foreach (masked in ::jforeach(this.selection)) {
                    masked.fieldMask = painters.get_1(0).field;
                }
                return !::jcall(this.selection, "isEmpty_0");
        case "CurvedMovement::CreatePathFromSvg":
                this.state.curves.create_2(this.s_1(1), this.s_1(2));
                return true;
        case "CurvedMovement::ScalePath":
                this.state.curves.scale_3(this.s_1(1), this.n_1(2), this.n_1(3));
                return true;
        case "SetSceneVariableAsBoolean":
                local beforeFlag = (this.variables.has_2(this.scene, name) ? this.variables.get_2(this.scene, name) : null);
                local sceneFlag = this.flag_1((::jinstanceof(beforeFlag, "Number") ? (::jcall((beforeFlag), "doubleValue_0") != 0.0) : ::jcall(true, "equals_1", beforeFlag)));
                if (::jinstanceof(beforeFlag, "Number")) {
                    this.variables.set_3(this.scene, name, (sceneFlag ? 1 : 0));
                } else {
                    this.variables.set_3(this.scene, name, sceneFlag);
                }
                return true;
        case "SceneVariableAsBoolean":
                local flagValue = this.variables.get_2(this.scene, name);
                local actualFlag = (::jinstanceof(flagValue, "Number") ? (::jcall((flagValue), "doubleValue_0") != 0.0) : ::jcall(true, "equals_1", flagValue));
                return (this.inverted != ((actualFlag == ::Boolean.parseBoolean_1(this.p_1(1)))));
        case "ToggleSceneVariableAsBoolean":
                this.toggle_2(this.scene, name);
                return true;
        case "ToggleGlobalVariableAsBoolean":
                this.toggle_2(this.game, name);
                return true;
        case "PushNumber":
        case "SceneVariablePushNumber":
                this.variables.resize_5((::jcall(this.type_, "equals_1", "PushNumber") ? this.owner_1(name) : this.scene), name, 0, this.n_1(1), true);
                return true;
        case "GlobalVariablePushString":
        case "PushString":
                this.variables.pushString_3((::jcall(this.type_, "equals_1", "GlobalVariablePushString") ? this.game : this.owner_1(name)), name, this.s_1(1));
                return true;
        case "ArrayTools::AppendAll":
                this.variables.appendAll_3(this.scene, this.p_1(1), this.p_1(2));
                return true;
        case "ArrayTools::ObjectShuffle":
                this.collect_2(this.p_1(1), this.selection);
                foreach (targetLayer in ::jforeach(this.selection)) {
                    this.variables.reorder_3(targetLayer.gdObject, this.p_1(2), true);
                }
                return true;
        case "ArrayTools::Shuffle":
        case "ArrayTools::Sort":
                this.variables.reorder_3(this.scene, this.p_1(1), ::jcall(this.type_, "equals_1", "ArrayTools::Shuffle"));
                return true;
        case "VariableClearChildren":
        case "ClearVariableChildren":
                local owner = this.owner_1(name);
                local children = this.variables.get_2(owner, name);
                if (::jinstanceof(children, "")) {
                    this.variables.set_3(owner, name, ::jnewarray2(0, 0, null));
                } else if (((children != null) && ::jgetclass(children).isArray_0())) {
                    this.variables.set_3(owner, name, ::Array.newInstance_2(::jgetclass(children).getComponentType_0(), 0));
                } else if (::jinstanceof(children, "HashMap")) {
                    (children).clear_0();
                }
                return true;
        case "SceneVariableRemoveAt":
        case "GlobalVariableRemoveAt":
                this.variables.removeAt_3((::jcall(this.type_, "equals_1", "GlobalVariableRemoveAt") ? this.game : this.scene), name, ::jd2i(this.n_1(1)));
                return true;
        case "SceneVariableChildCount":
                return (this.inverted != this.matches_2(this.variables.count_2(this.scene, name), 1));
        case "RemoveVariableAt":
                this.variables.resize_5(this.owner_1(name), name, ::jd2i(this.n_1(1)), 0, false);
                return true;
        case "VariableRemoveChild":
                this.variables.removeChild_3(this.owner_1(name), name, this.s_1(1));
                return true;
        case "VariableChildExists2":
                return (this.inverted != this.variables.has_2(this.owner_1(name), ((name + ".") + ::jstr(this.s_1(1)))));
        case "VariableChildCount":
                return (this.inverted != this.matches_2(this.variables.count_2(this.owner_1(name), name), 1));
        case "CompareArgumentAsNumber":
                return (this.inverted != this.matches_2(this.number_1(::GDInstructionOperands.unquote_1(name)), 1));
        case "CopyVariableToArgument":
        case "CopyVariableToArgument2":
                return this.copyToArgument_2(name, this.structurePath_1(this.p_1(1)));
        case "CopyArgumentToVariable2":
                local key = ::GDInstructionOperands.unquote_1(name);
                if (!this.arguments.containsKey_1(key)) {
                    return false;
                }
                local destination = this.structurePath_1(this.p_1(1));
                this.variables.set_3(this.owner_1(destination), destination, ::GDInstruction.copyValue_1(this.arguments.get_1(key)));
                return true;
        case "SendAsyncRequest":
                this.state.request_7(this.s_1(0), this.s_1(1), this.s_1(2), this.s_1(3), this.p_1(4), this.p_1(5), ::jnewarray(0, null));
                return true;
        case "UnloadFile":
                this.state.unloadStorage_1(this.s_1(0));
                return true;
        case "SpatialSound::SetSoundPosition":
                this.game.positionSound_4(::jd2i(this.n_1(1)), this.n_1(2), this.n_1(3), this.n_1(4));
                return true;
        case "SpatialSound::SetListenerPosition":
                this.game.moveListener_3(this.n_1(0), this.n_1(1), this.n_1(2));
                return true;
        case "GlobalVariableAsBoolean":
                local globalFlag = this.variables.get_2(this.game, name);
                local activeFlag = (::jinstanceof(globalFlag, "Number") ? (::jcall((globalFlag), "doubleValue_0") != 0.0) : ::jcall(true, "equals_1", globalFlag));
                return (this.inverted != ((activeFlag == ::Boolean.parseBoolean_1(this.p_1(1)))));
        case "SetGlobalVariableAsBoolean":
                this.variables.set_3(this.game, name, ::Boolean.parseBoolean_1(this.p_1(1)));
                return true;
        case "GlobalVolume":
                return (this.inverted != this.matches_2(this.game.masterVolume_0(), 1));
        case "Toolbar::SelectedTool":
                return (this.inverted != ::GDInstructionOperands.compare_3(::jcall(this.state.selectedTool, "compareTo_1", this.s_1(2)), this.p_1(1), 0));
        case "Toolbar::SetTool":
                { let jso1 = this.state; jso1.selectedTool = this.s_1(2) };
                this.collect_2(this.p_1(1), this.selection);
                foreach (button in ::jforeach(this.selection)) {
                    this.state.setSwitch_2(button, ::jcall(this.state.selectedTool, "equals_1", this.variables.get_2(button.gdObject, "BuildingName")));
                }
                return true;
        case "Toolbar::UpdateToolSelection":
                this.collect_2(this.p_1(1), this.selection);
                foreach (button in ::jforeach(this.selection)) {
                    if (this.state.justSwitched_2(button, true)) {
                        foreach (otherButton in ::jforeach(this.selection)) {
                            if ((otherButton != button)) {
                                this.state.setSwitch_2(otherButton, false);
                            }
                        }
                        break;
                    }
                }
                this.state.selectedTool = "None";
                foreach (button in ::jforeach(this.selection)) {
                    if (this.state.checked_1(button)) {
                        { let jso1 = this.state; jso1.selectedTool = ::String.valueOf_1(this.variables.get_2(button.gdObject, "BuildingName")) };
                        break;
                    }
                }
                return true;
        case "SetGlobalVolume":
        case "ModGlobalVolume":
                this.game.setMasterVolume_1(this.adjusted_2(this.game.masterVolume_0(), 1));
                return true;
        case "SetSoundChannelPitch":
        case "SetSoundChannelVolume":
        case "SetMusicChannelVolume":
        case "ModVolumeMusicCanal":
        case "ModPitchMusicChannel":
        case "ModPlayingOffsetMusicChannel":
        case "ModPlayingOffsetSoundChannel":
                return this.adjustAudioChannel_0();
        case "SoundChannelPlayingOffset":
        case "MusicChannelPlayingOffset":
                local playback = ((::jcall("SoundChannelPlayingOffset", "equals_1", this.type_) ? this.game.soundChannels : this.game.musicChannels)).get_1(::jd2i(this.n_1(1)));
                return (this.inverted != this.matches_2(((playback == null) ? 0 : (((playback.player.getMediaTime_0()).tofloat()).tofloat() / 1000000.0)), 2));
        case "SoundChannelPitch":
                return (this.inverted != this.matches_2(::GDGlobals.pitch_1(this.game.soundChannels.get_1(::jd2i(this.n_1(1)))), 2));
        case "StopSoundChannel":
                this.game.stopSoundChannel_1(::jd2i(this.n_1(1)));
                return true;
        case "StopMusicChannel":
                this.game.stopMusicChannel_1(::jd2i(this.n_1(1)));
                return true;
        case "UnloadAllAudio":
                this.game.unloadAllAudio_1(this.channels);
                return true;
        case "MusicPlaying":
                return (this.inverted != this.game.musicPlaying_1(::jd2i(this.n_1(1))));
        case "MusicPaused":
                return (this.inverted != this.game.musicPaused_1(::jd2i(this.n_1(1))));
        case "SoundChannelVolume":
                {
                    local channel = this.game.soundChannels.get_1(::jd2i(this.n_1(1)));
                    return (this.inverted != this.matches_2(((channel == null) ? 0 : (channel.volume + channel.volumeFraction)), 2));
                }
        case "MusicChannelVolume":
        case "MusicCanalVolume":
                local music = this.game.musicChannels.get_1(::jd2i(this.n_1(1)));
                return (this.inverted != this.matches_2(((music == null) ? 0 : (music.volume + music.volumeFraction)), 2));
        case "FileSystem::MakeDirectory":
        case "FileSystem.MakeDirectory":
                {
                    local created = ::GDDirectories.getInstance_0().makeDirectory_1(this.s_1(0));
                    if (!::jcall(this.p_1(1), "isEmpty_0")) {
                        this.variables.set_3(this.scene, this.p_1(1), (created ? ::GDDirectories.staticGet_OK() : ::GDDirectories.staticGet_ERROR()));
                    }
                    return created;
                }
        case "Screenshot::TakeScreenshot":
                ::GDScreenshot.getInstance_0().save_1(this.s_1(1));
                return true;
        case "ShowLayer":
        case "HideLayer":
                this.state.setLayerVisible_2(this.s_1(1), ::jcall(this.type_, "equals_1", "ShowLayer"));
                return true;
        case "LayerVisible":
                return (this.inverted != this.state.layerVisible_1(this.s_1(1)));
        case "SetWindowTitle":
                ::ABToGBUtil.getInstance_0().abCanvas.setTitle_1(this.s_1(1));
                return true;
        case "SetAdaptGameResolutionAtRuntime":
                this.util.setAdaptResolution_3(((::jcall("yes", "equals_1", this.p_1(1)) || ::jcall("oui", "equals_1", this.p_1(1))) || ::Boolean.parseBoolean_1(this.p_1(1))), ((this.parameters.len() >= 4) ? ::jd2i(this.n_1(2)) : 0), ((this.parameters.len() >= 4) ? ::jd2i(this.n_1(3)) : 0));
                return true;
        case "SetGameResolutionResizeMode":
                this.util.setResizeMode_1(this.s_1(1));
                return true;
        case "HideCursor":
        case "CacheSouris":
                ::GDPointer.getInstance_0().setVisible_1(false);
                return true;
        case "ShowCursor":
        case "MontreSouris":
                ::GDPointer.getInstance_0().setVisible_1(true);
                return true;
        case "IsMouseInsideCanvas":
                return (this.inverted != this.util.mouseInsideCanvas_0());
        case "CameraBorderLeft":
                return (this.inverted != this.matches_2(this.state.cameraLeft_1(this.s_1(1)), 3));
        case "CameraBorderTop":
                return (this.inverted != this.matches_2(this.state.cameraTop_1(this.s_1(1)), 3));
        case "CameraBorderRight":
                return (this.inverted != this.matches_2(::jint(this.state.cameraLeft_1(this.s_1(1)) + this.util.SceneWindowWidth_0()), 3));
        case "CameraBorderBottom":
                return (this.inverted != this.matches_2(::jint(this.state.cameraTop_1(this.s_1(1)) + this.util.SceneWindowHeight_0()), 3));
        case "CameraAngle":
                return (this.inverted != this.matches_2(this.state.cameraAngles.getOrDefault_2(this.s_1(3), 0.0), 1));
        case "SetCameraAngle":
        case "RotateCamera":
                local angleLayer = this.s_1(3);
                local previousAngle = this.state.cameraAngles.getOrDefault_2(angleLayer, 0.0);
                local angleValue = this.n_1(2);
                switch (this.p_1(1)) {
                case "+":
                        angleValue = (previousAngle + angleValue);
                        break;
                case "-":
                        angleValue = (previousAngle - angleValue);
                        break;
                case "*":
                        angleValue = (previousAngle * angleValue);
                        break;
                case "/":
                        if ((angleValue == 0.0)) {
                            return false;
                        }
                        angleValue = (angleValue != 0 ? previousAngle / angleValue : ::jfdiv(previousAngle, angleValue));
                        break;
                case "=":
                case "":
                        break;
                default:
                        throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Camera rotation operator " + ::jstr(this.p_1(1))));
                }
                this.state.cameraAngles.put_2(angleLayer, angleValue);
                return true;
        case "SetGameResolutionSize":
                this.util.setResolution_2(::jd2i(this.n_1(1)), ::jd2i(this.n_1(2)));
                return true;
        case "FollowObjectsWithCamera::FollowObjectsWithCamera":
        case "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera":
                return this.followGroup_0();
        case "CopyCameraSettings::CopyCameraSettings":
                return this.copyView_0();
        case "TravelToRandomPositions::TravelToRandomPositions":
                return this.travel_2(index, picked);
        case "Tween::TweenSceneVariableNumber3":
                this.state.tweens.startSceneVariable_8(this.scene, this.variables, this.s_1(1), this.structurePath_1(this.p_1(2)), this.n_1(3), this.s_1(4), this.state.sceneTime_0(), ::Math.round_1((1000.0 * this.n_1(5))));
                return true;
        case "Tween::TweenCameraPosition":
                this.state.tweens.startCamera_7(this.state, this.s_1(1), this.s_1(4), (this.n_1(2) - (((this.util.SceneWindowWidth_0()).tofloat()).tofloat() / 2.0)), (this.n_1(3) - (((this.util.SceneWindowHeight_0()).tofloat()).tofloat() / 2.0)), this.s_1(6), ::Math.round_1(this.n_1(5)));
                return true;
        case "ZoomCamera":
                this.state.setCameraZoom_2(this.s_1(2), this.n_1(1));
                return true;
        case "SetCameraCenterX":
                return this.moveCamera_1(true);
        case "SetCameraCenterY":
                return this.moveCamera_1(false);
        case "ClampCamera":
                this.clampCamera_0();
                return true;
        case "DragCameraWithPointer::DragCameraWithPointer":
                this.dragCamera_0();
                return true;
        case "PauseMusicChannel":
        case "ResumeMusicChannel":
        case "RePlaySoundCanal":
        case "PauseSoundCanal":
        case "FadeMusicVolume":
        case "FadeSoundVolume":
                local channel = ::jd2i(this.n_1(1));
                if ((channel >= 0)) {
                    this.state.channel_5(this.game, channel, this.type_, ::jd2i(this.n_1(2)), this.n_1(3));
                }
                return true;
        case "MouseX":
        case "CursorX":
                return (this.inverted != this.matches_2((this.util.MouseX_0() + this.state.cameraX.getOrDefault_2(this.s_1(3), 0)), 1));
        case "MouseY":
        case "SourisY":
                return (this.inverted != this.matches_2((this.util.MouseY_0() + this.state.cameraY.getOrDefault_2(this.s_1(3), 0)), 1));
        case "SoundPaused":
                return (this.inverted != this.game.soundPaused_1(::jd2i(this.n_1(1))));
        case "SoundStopped":
                return (this.inverted != this.game.soundStopped_1(::jd2i(this.n_1(1))));
        case "SoundPlaying":
                local soundIndex = ::jd2i(this.n_1(1));
                return (this.inverted != ((!this.game.soundPaused_1(soundIndex) && !this.game.soundStopped_1(soundIndex))));
        case "VarScene":
                if (::jcall(name, "contains_1", "[")) {
                    local reference = this.structurePath_1(name);
                    local left = (this.variables.has_2(this.scene, reference) ? ::jcall((this.variables.get_2(this.scene, reference)), "doubleValue_0") : 0);
                    return (this.inverted != this.matches_2(left, 1));
                }
        case "NumberVariable":
                return (this.inverted != this.matches_2(this.number_1(name), 1));
        case "StringVariable":
                local stringField = (::jcall(name, "contains_1", "].") ? this.structurePath_1(name) : name);
                local stringOwner = this.owner_1(stringField);
                local currentText = (this.variables.has_2(stringOwner, stringField) ? ::jcall(this.variables.get_2(stringOwner, stringField), "toString_0") : "");
                return (this.inverted != ::GDInstructionOperands.compare_3(::jcall(currentText, "compareTo_1", this.s_1(2)), this.p_1(1), 0));
        case "SetStringVariable":
                this.variables.set_3(this.owner_1(name), (::jcall(name, "contains_1", "].") ? this.structurePath_1(name) : name), this.s_1(2));
                return true;
        case "JSONToVariableStructure2":
        case "JSONToGlobalVariableStructure":
                local serialized = this.s_1(0);
                if (::jcall(serialized, "isEmpty_0")) {
                    return false;
                }
                local parsed = ::JSONObject().jinit_JSONObject_1(serialized);
                local destinationPath = this.p_1(1);
                local destinationOwner = (::jcall(this.type_, "equals_1", "JSONToVariableStructure2") ? this.scene : this.game);
                if (this.variables.has_2(destinationOwner, destinationPath)) {
                    this.readStructure_2(this.variables.get_2(destinationOwner, destinationPath), parsed);
                } else {
                    this.variables.set_3(destinationOwner, destinationPath, this.jsonValue_1(parsed));
                }
                return true;
        case "ModVarGlobalTxt":
                local globalTextPath = this.structurePath_1(name);
                local fieldDot = ::jcall(globalTextPath, "indexOf_1", '.');
                local rootField = ((fieldDot > 0) ? ::jcall(globalTextPath, "substring_2", 0, fieldDot) : globalTextPath);
                if ((this.game.implicitStructureStrings.containsKey_1(globalTextPath) || !this.variables.has_2(this.game, rootField))) {
                    this.game.implicitStructureStrings.put_2(globalTextPath, this.s_1(2));
                    return true;
                }
                this.variables.set_3(this.game, globalTextPath, this.s_1(2));
                return true;
        case "ModVarGlobal":
                this.variables.set_3(this.game, name, this.adjusted_2(this.numericVariable_2(this.game, name), 1));
                return true;
        case "ModVarSceneTxt":
                local textPath = this.structurePath_1(name);
                local textPrefix = ((::jcall("+", "equals_1", this.p_1(1)) && this.variables.has_2(this.scene, textPath)) ? ::String.valueOf_1(this.variables.get_2(this.scene, textPath)) : "");
                this.variables.set_3(this.scene, textPath, (textPrefix + ::jstr(this.s_1(2))));
                return true;
        case "ModVarScene":
                local numericPath = this.structurePath_1(name);
                local next = this.n_1(2);
                local accumulate = (::jcall(this.p_1(2), "contains_1", "TimeDelta(") && ((::jcall("+", "equals_1", this.p_1(1)) || ::jcall("-", "equals_1", this.p_1(1)))));
                local stored = ((::jcall("=", "equals_1", this.p_1(1)) || !this.variables.has_2(this.scene, numericPath)) ? 0 : ::jcall((this.variables.get_2(this.scene, numericPath)), "doubleValue_0"));
                local prior = (accumulate ? (stored + this.state.sceneFractions.getOrDefault_2(numericPath, 0.0)) : stored);
                local result = 0.0;
                switch (this.p_1(1)) {
                case "+":
                        result = (prior + next);
                        break;
                case "-":
                        result = (prior - next);
                        break;
                case "*":
                        result = (prior * next);
                        break;
                case "/":
                        result = (next != 0 ? prior / next : ::jfdiv(prior, next));
                        break;
                default:
                        result = next;
                }
                this.variables.set_3(this.scene, numericPath, result);
                if ((::jcall(this.p_1(2), "contains_1", ".DraggableSliderControl::") || (((::jcall("=", "equals_1", this.p_1(1)) && ((::jcall(this.p_1(2), "contains_1", "/") || ::jcall(this.p_1(2), "contains_1", "ExtendedMath::")))) && (result != ::Math.rint_1(result)))))) {
                    this.state.sliderNumbers.put_2(numericPath, result);
                } else {
                    this.state.sliderNumbers.remove_1(numericPath);
                }
                if (accumulate) {
                    local written = ::jcall((this.variables.get_2(this.scene, numericPath)), "doubleValue_0");
                    this.state.sceneFractions.put_2(numericPath, (result - written));
                } else {
                    this.state.sceneFractions.remove_1(numericPath);
                }
                return true;
        case "SetNumberVariable":
                if ((::jcall(name, "contains_1", "].") && (::jcall(name, "indexOf_1", '[') > 0))) {
                    local field = this.structurePath_1(name);
                    local root = this.owner_1(field);
                    local priorChildValue = (::jcall("=", "equals_1", this.p_1(1)) ? 0 : this.numericVariable_2(root, field));
                    this.variables.set_3(root, field, this.adjusted_2(priorChildValue, 1));
                    return true;
                }
                if (((((::jcall(name, "contains_1", ".") && !::jcall(name, "startsWith_1", "this.")) && this.variables.has_2(this.owner_1(name), ::jcall(name, "substring_2", 0, ::jcall(name, "indexOf_1", '.'))))) || ((((::jcall(name, "indexOf_1", '[') > 0) && ::jcall(name, "endsWith_1", "]")) && this.variables.has_2(this.owner_1(name), ::jcall(name, "substring_2", 0, ::jcall(name, "indexOf_1", '['))))))) {
                    local path = this.structurePath_1(name);
                    local variableOwner = this.owner_1(path);
                    local oldValue = (::jcall("=", "equals_1", this.p_1(1)) ? 0 : this.numericVariable_2(variableOwner, path));
                    this.variables.set_3(variableOwner, path, this.adjusted_2(oldValue, 1));
                    return true;
                }
                if ((::jcall("=", "equals_1", this.p_1(1)) && this.variables.has_2(this.owner_1(name), name))) {
                    this.variables.set_3(this.owner_1(name), name, this.n_1(2));
                    return true;
                }
                local previous = this.state.eventNumbers.getOrDefault_2(name, 0.0);
                local operand = this.n_1(2);
                switch (this.p_1(1)) {
                case "+":
                        this.state.eventNumbers.put_2(name, (previous + operand));
                        break;
                case "-":
                        this.state.eventNumbers.put_2(name, (previous - operand));
                        break;
                case "*":
                        this.state.eventNumbers.put_2(name, (previous * operand));
                        break;
                case "/":
                        this.state.eventNumbers.put_2(name, (operand != 0 ? previous / operand : ::jfdiv(previous, operand)));
                        break;
                default:
                        this.state.eventNumbers.put_2(name, operand);
                }
                return true;
        case "PinchGesture::IsPinching":
                return (this.inverted != this.state.pinching_0());
        case "TouchX":
        case "TouchY":
                local horizontal = ::jcall(this.type_, "equals_1", "TouchX");
                return (this.inverted != this.matches_2(::jint(this.state.touchCoordinate_2(::jd2i(this.n_1(1)), horizontal) + ((horizontal ? this.state.cameraLeft_1(this.s_1(4)) : this.state.cameraTop_1(this.s_1(4))))), 2));
        case "HasTouchEnded":
                return (this.inverted != this.state.ended_1(::jd2i(this.n_1(1))));
        case "SystemInfo::HasTouchScreen":
                local touchScreenFactory = ::TouchScreenFactory.getInstance_0();
                return (this.inverted != ((touchScreenFactory.isTouch_0() && ((!::GDConfig.getInstance_0().isFingerControls_0() || (touchScreenFactory.getTouchScreenType_0() != ::TouchScreenTypesFactory.getInstance_0().NOTOUCH))))));
        case "SystemInfo::IsPreview":
                return this.inverted;
        case "AnyKeyReleased":
                return (this.inverted != this.state.anyKeyReleased_0());
        case "VoiceRecognition::StartListening":
                this.state.voiceRecognition.listen_1(this.s_1(1));
                return true;
        case "VoiceRecognition::OnSuccess":
                return (this.inverted != this.state.voiceRecognition.success_0());
        case "VoiceRecognition::OnError":
                return (this.inverted != this.state.voiceRecognition.failed_0());
        case "Gamepads::C_Any_Button_pressed":
                return (this.inverted != this.state.buttonHeld_2(::jd2i(this.n_1(1)), ""));
        case "Gamepads::C_Button_released":
                return (this.inverted != this.state.buttonReleased_2(::jd2i(this.n_1(1)), this.s_1(2)));
        case "SpriteMultitouchJoystick::StickForce":
        case "SpriteMultitouchJoystick::StickAngle":
                return (this.inverted != ::GDInstructionOperands.compare_3(this.state.touchStick_3(::jd2i(this.n_1(3)), this.s_1(4), ::jcall(this.type_, "endsWith_1", "StickAngle")), this.p_1(1), this.n_1(2)));
        case "Gamepads::StickForce":
                return (this.inverted != ::GDInstructionOperands.compare_3(this.state.stick_3(::jd2i(this.n_1(3)), this.s_1(4), false), this.p_1(1), this.n_1(2)));
        case "Gamepads::IsButtonJustPressed":
                return (this.inverted != this.state.gamepadJustPressed_2(::jd2i(this.n_1(1)), this.s_1(2)));
        case "Gamepads::C_any_button_released":
                return (this.inverted != this.state.anyGamepadButtonReleased_1(::jd2i(this.n_1(1))));
        case "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide":
                return (this.inverted != this.state.touchBeganOnSide_2(::jcall("Left", "equalsIgnoreCase_1", this.s_1(2)), this.util.SceneWindowWidth_0()));
        case "Player::IsSteppingOnFloor":
                {
                    local end = ::jint(this.parameters.len() - 1);
                    local animationIndex = ::Integer.parseInt_1(this.p_1(end));
                    this.collect_2(this.p_1(1), this.selection);
                    foreach (player in ::jforeach(this.selection)) {
                        if ((!this.state.platforms.grounded_1(player) || !::jcall(this.p_1(animationIndex), "equals_1", player.gdObject.getAnimationFromIndex_1(player.gdObject.animation)))) {
                            continue;
                        }
                        local frame = player.getIndexedAnimationInterface_0().getFrame_0();
                        for (local i = ::jint(animationIndex + 1); (i < end); i++) {
                            if ((frame == ::Integer.parseInt_1(this.p_1(i)))) {
                                return !this.inverted;
                            }
                        }
                    }
                    return this.inverted;
                }
        case "MousePointerLock::RequestPointerLock":
                this.state.relativePointer.request_2(this.util.MouseX_0(), this.util.MouseY_0());
                return true;
        case "MousePointerLock::ExitPointerLock":
                this.state.relativePointer.exit_0();
                return true;
        case "MousePointerLock::isPointerActuallyLocked":
                return this.inverted;
        case "MousePointerLock::isPointerLockUnavailable":
                return !this.inverted;
        case "MousePointerLock::isPointerLocked":
        case "MousePointerLock::isEmulatingPointerLock":
                return (this.inverted != this.state.relativePointer.active_0());
        case "MousePointerLock::IsMoving":
                this.state.relativePointer.hover_2(this.util.MouseX_0(), this.util.MouseY_0());
                return (this.inverted != (((this.state.relativePointer.dx != 0.0) || (this.state.relativePointer.dy != 0.0))));
        case "MousePointerLock::MovementX":
        case "MousePointerLock::MovementY":
                this.state.relativePointer.hover_2(this.util.MouseX_0(), this.util.MouseY_0());
                return (this.inverted != this.matches_2((::jcall(this.type_, "endsWith_1", "MovementX") ? this.state.relativePointer.dx : this.state.relativePointer.dy), 1));
        case "MousePointerLock::TouchSpeedFactor":
                return (this.inverted != this.matches_2(this.state.relativePointer.touchSpeed, 1));
        case "MousePointerLock::SetMovementX":
                { let jso1 = this.state.relativePointer; jso1.dx = this.adjusted_2(this.state.relativePointer.dx, 1) };
                return true;
        case "MousePointerLock::SetMovementY":
                { let jso1 = this.state.relativePointer; jso1.dy = this.adjusted_2(this.state.relativePointer.dy, 1) };
                return true;
        case "MousePointerLock::SetTouchSpeedFactor":
                { let jso1 = this.state.relativePointer; jso1.touchSpeed = this.adjusted_2(this.state.relativePointer.touchSpeed, 1) };
                return true;
        case "CursorMovement::CursorIsMoving":
                return (this.inverted != this.state.cursorMoving_2(this.util.MouseX_0(), this.util.MouseY_0()));
        case "CursorMovement::CursorStayStill":
                return (this.inverted != this.state.cursorStill_3(this.util.MouseX_0(), this.util.MouseY_0(), this.n_1(1)));
        case "Gamepads::C_Controller_X_is_connected":
                return (this.inverted != !::jcall(this.state.gamepadType_1(::jd2i(this.n_1(1))), "isEmpty_0"));
        case "Gamepads::C_Controller_type":
                {
                    local controllerPlayer = this.n_1(1);
                    local controllerType = this.s_1(2);
                    if (((((controllerPlayer < 1.0) || (controllerPlayer > 5.0)) || (controllerPlayer != (::jd2i(controllerPlayer)).tofloat())) || ::jcall(controllerType, "isEmpty_0"))) {
                        return this.inverted;
                    }
                    local controllerName = this.state.gamepadType_1(::jd2i(controllerPlayer));
                    local length = ::jcall(controllerType, "length_0");
                    for (local offset = 0; (offset <= ::jint(::jcall(controllerName, "length_0") - length)); offset += (offset != 2147483647 ? 1 : -4294967295)) {
                        if (controllerName.regionMatches_5(true, offset, controllerType, 0, length)) {
                            return !this.inverted;
                        }
                    }
                    return this.inverted;
                }
        case "Gamepads::C_Axis_pushed":
        case "SpriteMultitouchJoystick::IsDirectionPushed4Way":
                return (this.inverted != this.state.held_1(this.s_1(3)));
        case "Gamepads::C_Button_pressed":
                if ((this.state.gamepadCount_0() > 0)) {
                    return (this.inverted != this.state.buttonHeld_2(::jd2i(this.n_1(1)), this.s_1(2)));
                }
                return (this.inverted != this.state.held_1(this.s_1(2)));
        case "SpriteMultitouchJoystick::IsButtonPressed":
                return (this.inverted != this.state.held_1(this.s_1(2)));
        case "BackButton::onBackButtonPressed":
                return (this.inverted != this.state.justPressed_1("Escape"));
        case "KeyFromTextPressed":
        case "KeyPressed":
                return (this.inverted != this.state.held_1(this.s_1(1)));
        case "DeviceVibration::StartVibration":
                this.state.vibration.start_1(::jd2i(this.n_1(0)));
                return true;
        case "DeviceVibration::StartVibrationPattern":
                this.state.vibration.startPattern_1(this.s_1(0));
                return true;
        case "SaveState::SetVariableSaveConfiguration":
                this.state.saves.configure_3(this.p_1(1), (::jcall("yes", "equalsIgnoreCase_1", this.p_1(2)) || ::Boolean.parseBoolean_1(this.p_1(2))), this.s_1(3));
                return true;
        case "SaveState::SaveJustSucceeded":
        case "SaveState::SaveJustFailed":
        case "SaveState::LoadJustSucceeded":
        case "SaveState::LoadJustFailed":
                return (this.inverted != this.state.saves.completed_3(::jcall(this.type_, "startsWith_1", "SaveState::Save"), ::jcall(this.type_, "endsWith_1", "Succeeded"), this.state.frameIndex_0()));
        case "SaveState::TimeSinceLastSave":
        case "SaveState::TimeSinceLastLoad":
                return (this.inverted != this.matches_2(this.state.saves.elapsed_2(::jcall(this.type_, "endsWith_1", "Save"), this.state.sceneTime_0()), 1));
        case "DeviceSensors::ActivateOrientationListener":
                this.state.listenForOrientation_1(true);
                return true;
        case "DeviceSensors::DeactivateOrientationListener":
                this.state.listenForOrientation_1(false);
                return true;
        case "DeviceSensors::OrientationSensorActive":
                return (this.inverted != this.state.orientationActive_0());
        case "DeviceVibration::StopVibration":
                this.state.vibration.stop_0();
                return true;
        case "ResetTimer":
                this.state.resetTimer_1(this.s_1(1));
                return true;
        case "NoCollisionPoint":
        case "AnyCollisionPoint":
                {
                    local requireHit = ::jcall(this.type_, "equals_1", "AnyCollisionPoint");
                    local pointX = this.n_1(1);
                    local pointY = this.n_1(2);
                    this.collect_2(name, this.selection);
                    foreach (candidate in ::jforeach(this.selection)) {
                        if ((!candidate.isDestroyed_0() && ::jcall(this.state.platforms, "contains_3", candidate, ::jint(::Math.round_1((pointX + (this.originX * ::Math.abs_1(candidate.gdObject.scaleX))))), ::jint(::Math.round_1((pointY + (this.originY * ::Math.abs_1(candidate.gdObject.scaleY)))))))) {
                            return (this.inverted != requireHit);
                        }
                    }
                    return (this.inverted == requireHit);
                }
        case "NoCursorOnVisibleObject":
        case "NoCursorOnObject":
        case "CursorOnAny":
                local matchRequired = ::jcall(this.type_, "equals_1", "CursorOnAny");
                local visibleOnly = ::jcall(this.type_, "equals_1", "NoCursorOnVisibleObject");
                this.collect_2(name, this.selection);
                foreach (candidate in ::jforeach(this.selection)) {
                    if ((visibleOnly && !candidate.isVisible_0())) {
                        continue;
                    }
                    if ((!candidate.isDestroyed_0() && this.state.overPointer_3(candidate, this.util.MouseX_0(), this.util.MouseY_0()))) {
                        return (this.inverted != matchRequired);
                    }
                }
                return (this.inverted == matchRequired);
        case "NoJoystickPressed":
        case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed":
                this.collect_2(name, this.selection);
                local joystickPressed = false;
                foreach (joystick in ::jforeach(this.selection)) {
                    if (this.state.pressing_1(joystick)) {
                        joystickPressed = true;
                        break;
                    }
                }
                return (this.inverted != ((::jcall("NoJoystickPressed", "equals_1", this.type_) ? !joystickPressed : joystickPressed)));
        case "MouseButtonFromTextPressed":
        case "SourisBouton":
        case "MouseButtonPressed":
                return (this.inverted != this.state.pointerDown_1(this.s_1(1)));
        case "SwipeGesture::EnableSwipeDetection":
                { let jso1 = this.state.swipe; jso1.enabled = ::Boolean.parseBoolean_1(this.p_1(1)) };
                if (!this.state.swipe.enabled) {
                    this.state.swipe.active = false;
                }
                return true;
        case "SwipeGesture::SetLayer":
                { let jso1 = this.state.swipe; jso1.layer = this.s_1(2) };
                return true;
        case "SwipeGesture::DrawSwipe":
                this.collect_2(this.p_1(1), this.selection);
                if (this.state.swipe.active) {
                    foreach (painter in ::jforeach(this.selection)) {
                        if (::jinstanceof(painter.primitiveDrawing, "GDPrimitiveDrawing")) {
                            local swipe = this.state.swipe;
                            (painter.primitiveDrawing).draw_6(false, (swipe.x - painter.getXP_0()), (swipe.y - painter.getYP_0()), ::jint(swipe.lastX - painter.getXP_0()), ::jint(swipe.lastY - painter.getYP_0()), ::jd2i(this.n_1(2)));
                        }
                    }
                }
                return true;
        case "SwipeGesture::IsSwipeInProgress":
                return (this.inverted != this.state.swipe.active);
        case "SwipeGesture::HasSwipeJustEnded":
                return (this.inverted != ((this.state.frameIndex_0() == this.state.swipe.endFrame)));
        case "SwipeGesture::SwipeDirection_4way":
                return (this.inverted != this.state.swipe.direction_1(this.s_1(1)));
        case "SwipeGesture::Distance":
        case "SwipeGesture::Duration":
                return (this.inverted != this.matches_2(this.state.swipe.value_2(this.type_, this.state.sceneTime_0()), 1));
        case "AnyKeyPressed":
                return (this.inverted != this.state.anyKeyPressed_0());
        case "NbObjet":
                return (this.inverted != this.matches_2(this.countInstances_2(name, (this.instanceFilters.len() > 0)), 1));
        case "KeyReleased":
                return (this.inverted != this.state.justReleased_1(this.s_1(1)));
        case "MouseButtonReleased":
                return (this.inverted != this.state.pointerReleased_1(this.s_1(1)));
        case "Physics2::GravityY":
                this.state.physics_0().changeGravityY_1(this);
                return true;
        case "Physics2::PrismaticJointLimitsEnabled":
        case "Physics2::PrismaticJointMotorEnabled":
        case "Physics2::RevoluteJointLimitsEnabled":
        case "Physics2::RevoluteJointMotorEnabled":
        case "Physics2::WheelJointMotorEnabled":
                return (this.inverted != ((this.state.physics_0().jointValue_2(::jcall(this.type_, "substring_1", ::jcall("Physics2::", "length_0")), ::jd2i(this.n_1(2))) != 0.0)));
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
                this.state.physics_0().adjustJoint_2(this.type_, this);
                return true;
        case "Physics2::Gravity":
                this.state.physics_0().gravity_2(this.n_1(2), this.n_1(3));
                return true;
        case "Physics2::TimeScale":
                this.state.physics_0().timeScale_1(this.n_1(2));
                return true;
        case "Physics2::JointReactionForce":
                return (this.inverted != this.matches_2(this.state.physics_0().reactionForce_1(::jd2i(this.n_1(2))), 3));
        case "Physics2::MouseJointTarget":
                this.state.physics_0().target_3(::jd2i(this.n_1(2)), this.n_1(3), this.n_1(4));
                return true;
        case "Physics2::Remove joint":
                this.state.physics_0().remove_1(::jd2i(this.n_1(2)));
                return true;
        case "HasAnyTouchOrMouseStarted":
        case "HasAnyTouchStarted":
                return (this.inverted != this.state.touchStarted);
        case "KeyFromTextJustPressed":
                return (this.inverted != this.state.justPressed_1(this.s_1(1)));
        case "SetBooleanVariable":
                if (::jcall(name, "contains_1", ".")) {
                    local booleanOwner = this.owner_1(name);
                    local current = (this.variables.has_2(booleanOwner, name) && ::jcall(true, "equals_1", this.variables.get_2(booleanOwner, name)));
                    this.variables.set_3(booleanOwner, name, this.flag_1(current));
                    return true;
                }
                this.state.eventNumbers.put_2(name, (this.flag_1((this.state.eventNumbers.getOrDefault_2(name, 0.0) != 0)) ? 1.0 : 0.0));
                return true;
        case "BooleanVariable":
                if (::jcall(name, "contains_1", ".")) {
                    local booleanOwner = this.owner_1(name);
                    local current = (this.variables.has_2(booleanOwner, name) && ::jcall(true, "equals_1", this.variables.get_2(booleanOwner, name)));
                    return (this.inverted != ((current == ::Boolean.parseBoolean_1(this.p_1(1)))));
                }
                return (this.inverted != ((((this.state.eventNumbers.getOrDefault_2(name, 0.0) != 0)) == ::Boolean.parseBoolean_1(this.p_1(1)))));
        case "VarGlobalTxt":
                {
                    local variable = this.structurePath_1(name);
                    local value = (this.variables.has_2(this.game, variable) ? ::String.valueOf_1(this.variables.get_2(this.game, variable)) : this.game.implicitStructureStrings.getOrDefault_2(variable, ""));
                    return (this.inverted != ::GDInstructionOperands.compare_3(::jcall(value, "compareTo_1", this.s_1(2)), this.p_1(1), 0));
                }
        case "BuiltinCommonInstructions::CompareStrings":
                if ((::jcall(name, "endsWith_1", ".ObjectName()") && this.state.hasPointerInput_0())) {
                    this.collect_2(::jcall(name, "substring_2", 0, ::jint(::jcall(name, "length_0") - ::jcall(".ObjectName()", "length_0"))), this.selection);
                    foreach (candidate in ::jforeach(this.selection)) {
                        if ((((this.state.pressing_1(candidate) || this.state.clicked_1(candidate))) && ::GDInstructionOperands.compare_3(::jcall(candidate.gdObject.name, "compareTo_1", this.s_1(2)), this.p_1(1), 0))) {
                            return !this.inverted;
                        }
                    }
                    return this.inverted;
                }
                return (this.inverted != ::GDInstructionOperands.compare_3(::jcall(this.s_1(0), "compareTo_1", this.s_1(2)), this.p_1(1), 0));
        case "TimerPaused":
                return (this.inverted != this.state.timerPaused_1(this.s_1(1)));
        case "PauseTimer":
                this.state.pauseTimer_2(this.s_1(1), true);
                return true;
        case "UnPauseTimer":
                this.state.pauseTimer_2(this.s_1(1), false);
                return true;
        case "RepeatEveryXSeconds::Repeat":
                return (this.inverted != this.state.repeatEvery_2(this.s_1(1), this.n_1(2)));
        case "Timer":
                return (this.inverted != ((this.state.timerSeconds_1(this.s_1(2)) >= this.n_1(1))));
        case "KeyFromTextReleased":
                return (this.inverted != this.state.justReleased_1(this.s_1(1)));
        case "CompareTimer":
                return (this.inverted != this.matches_2(this.state.timerSeconds_1(this.s_1(1)), 2));
        case "Inventories::HasItem":
                local item = this.s_1(2);
                local itemCount = (((("Inventories." + ::jstr(this.s_1(1))) + ".") + item) + ".Count");
                return (this.inverted != (((!::jcall(item, "isEmpty_0") && this.variables.has_2(this.scene, itemCount)) && (::jcall((this.variables.get_2(this.scene, itemCount)), "doubleValue_0") > 0.0))));
        case "Inventories::AddItem":
        case "Inventories::RemoveItem":
                return this.behaviorExpressions.get_1(this.type_).processExtensionParams_4(["", this.s_1(1), this.s_1(2)], ::jnewarray(3, 0), ::jnewarray(3, 0), ::jnewarray(3, 0.0));
        case "Sticker::IsStuck":
        case "Sticker::Sticker::IsStuck":
                {
                    local first = (::jcall(this.type_, "equals_1", "Sticker::IsStuck") ? 1 : 0);
                    this.collect_2(this.p_1(first), this.selection);
                    local parents = ::ArrayList().jinit_ArrayList_0();
                    this.collect_2(this.p_1(::jint(first + 2)), parents);
                    if ((this.resultNode >= 0)) {
                        local matches = this.state.picks_1(this.resultNode);
                        matches.reset_0();
                        local found = false;
                        foreach (child in ::jforeach(this.selection)) {
                            matches.consider_1(child);
                            local attached = false;
                            foreach (parent in ::jforeach(parents)) {
                                if (this.state.attached_2(child, parent)) {
                                    attached = true;
                                    break;
                                }
                            }
                            if ((attached != this.inverted)) {
                                matches.include_1(child);
                                found = true;
                            }
                        }
                        return found;
                    }
                    foreach (child in ::jforeach(this.selection)) {
                        foreach (parent in ::jforeach(parents)) {
                            if (this.state.attached_2(child, parent)) {
                                return !this.inverted;
                            }
                        }
                    }
                    return this.inverted;
                }
        case "Distance":
                if (this.distanceTargets) {
                    return this.selectDistanceTargets_0();
                }
                if ((this.resultNode >= 0)) {
                    return this.objects_3(name, index, picked);
                }
                this.collect_2(name, this.selection);
                local destinationsForDistance = ::ArrayList().jinit_ArrayList_0();
                this.collect_2(this.p_1(1), destinationsForDistance);
                local distanceLimit = this.n_1(2);
                foreach (from in ::jforeach(this.selection)) {
                    if (from.isDestroyed_0()) {
                        continue;
                    }
                    foreach (to in ::jforeach(destinationsForDistance)) {
                        if (((from == to) || to.isDestroyed_0())) {
                            continue;
                        }
                        local dx = (::jint(to.gdObject.CenterX_0() - from.gdObject.CenterX_0())).tofloat();
                        local dy = (::jint(to.gdObject.CenterY_0() - from.gdObject.CenterY_0())).tofloat();
                        if ((this.inverted != ((::Math.sqrt_1(((dx * dx) + (dy * dy))) < distanceLimit)))) {
                            this.pick_2(picked, from);
                            return true;
                        }
                    }
                }
                return false;
        case "LinkTools::LinkPathFinding::MoveTo":
        case "LinkTools::LinkPathFinding::ForgetPath":
        case "LinkTools::LinkPathFinding::HasReachedNode":
        case "LinkTools::LinkPathFinding::HasReachedDestination":
        case "LinkTools::LinkPathFinding::IsMoving":
                return (this.inverted != ::GDLinkedGrid.pathAction_2(this, ::jcall(this.type_, "substring_1", ::jint(::jcall(this.type_, "lastIndexOf_1", "::") + 2))));
        case "LinkTools::CanReach":
                return this.canReach_1(picked);
        case "LinkTools::CanReachWithMaxWeight":
        case "LinkTools::CanReachWithMaxLength":
                return (this.inverted != ::GDLinkedGrid.reach_3(this, this.resultNode, ::jcall(this.type_, "equals_1", "LinkTools::CanReachWithMaxWeight")));
        case "Isometry::SnapObjectToIsometricVirtualGrid":
                return ::GDLinkedGrid.snap_1(this);
        case "LinkTools::LinkIsometricRectangularNeighbors":
                return ::GDLinkedGrid.linkIsometric_1(this);
        case "MinesweeperFunctions::CalculateGridNeighbors":
                return this.calculateGridNeighbors_0();
        case "LinkTools::LinkHexagonalNeighbors":
                return this.linkHexagonalNeighbors_1(picked);
        case "LinkedObjects::PickObjectsLinkedTo":
                this.collect_2(this.p_1(1), this.selection);
                local sources = ::ArrayList().jinit_ArrayList_0();
                this.collect_2(this.p_1(2), sources);
                if ((!::jcall(sources, "isEmpty_0") && (picked.len() > 0))) {
                    local source = this.sourceLayer_1(sources);
                    sources.clear_0();
                    sources.add_1(source);
                }
                local linked = this.state.picks_1(this.resultNode);
                linked.reset_0();
                local foundLink = false;
                foreach (candidate in ::jforeach(this.selection)) {
                    linked.consider_1(candidate);
                    foreach (source in ::jforeach(sources)) {
                        if ((::jcall(candidate.linkedGDGameLayerList, "contains_1", source) || ::jcall(source.linkedGDGameLayerList, "contains_1", candidate))) {
                            linked.include_1(candidate);
                            if (!foundLink) {
                                this.pick_2(picked, candidate);
                            }
                            foundLink = true;
                            break;
                        }
                    }
                }
                return (this.inverted != foundLink);
        case "LinkedObjects::RemoveLinkBetween":
                this.collect_2(this.p_1(1), this.selection);
                local linkedPartners = ::ArrayList().jinit_ArrayList_0();
                this.collect_2(this.p_1(2), linkedPartners);
                foreach (source in ::jforeach(this.selection)) {
                    foreach (partner in ::jforeach(linkedPartners)) {
                        source.linkedGDGameLayerList.remove_1(partner);
                        partner.linkedGDGameLayerList.remove_1(source);
                    }
                }
                return true;
        case "LinkedObjects::RemoveAllLinksOf":
                this.collect_2(this.p_1(1), this.selection);
                foreach (selectedOwner in ::jforeach(picked)) {
                    if (((selectedOwner != null) && ::jcall(this.selection, "contains_1", selectedOwner))) {
                        this.selection.clear_0();
                        this.selection.add_1(selectedOwner);
                        break;
                    }
                }
                foreach (linkedOwner in ::jforeach(this.selection)) {
                    ::GDInstruction.unlinkAll_1(linkedOwner);
                }
                return true;
        case "RectangleMovement::MoveToNearestCorner":
        case "RectangleMovement::MoveAlongBorderOfObject":
                return this.followRectangleBorder_1(picked);
        case "LinkedObjects::LinkObjects":
                this.collect_2(this.p_1(1), this.selection);
                if ((this.createdOrbitTarget && (this.selection.size_0() > 1))) {
                    this.selection.subList_2(0, ::jint(this.selection.size_0() - 1)).clear_0();
                }
                local partners = ::ArrayList().jinit_ArrayList_0();
                this.collect_2(this.p_1(2), partners);
                if (((this.instanceFilters.len() > 0) && (picked.len() == 1))) {
                    ::GDInstruction.restrictLinkSource_2(this.selection, picked[0]);
                    ::GDInstruction.restrictLinkSource_2(partners, picked[0]);
                }
                if (((this.nearestNode >= 0) && this.state.nearestByNode.containsKey_1(this.nearestNode))) {
                    local nearest = this.state.nearestByNode.get_1(this.nearestNode);
                    if (::jcall(this.selection, "contains_1", nearest)) {
                        this.selection.clear_0();
                        this.selection.add_1(nearest);
                    }
                    if (::jcall(partners, "contains_1", nearest)) {
                        partners.clear_0();
                        partners.add_1(nearest);
                    }
                }
                foreach (first in ::jforeach(this.selection)) {
                    foreach (second in ::jforeach(partners)) {
                        ::GDInstruction.link_2(first, second);
                    }
                }
                return true;
        case "CharacterMovement::ChooseAnimationDirection":
                return this.objects_3(this.p_1(1), index, picked);
        case "PickRandomInstance":
        case "AjoutHasard":
                return this.objects_3((::jcall(this.p_1(1), "isEmpty_0") ? name : this.p_1(1)), index, picked);
        case "ObjectStack::Contains":
        case "ObjectStack::ContainsAt":
        case "ObjectStack::HasOnTop":
        case "ObjectStack::ContainsBetween":
                return this.objects_3(this.p_1(3), index, picked);
        case "SnapToGrid::SnapObjectToVirtualGrid":
                return this.objects_3(this.p_1(1), index, picked);
        case "AjoutObjConcern":
        case "PickAllInstances":
                this.collect_2((::jcall(this.p_1(1), "isEmpty_0") ? name : this.p_1(1)), this.selection);
                return !this.inverted;
        case "Raycaster3D::RaycastFromCameraCenter":
                return (this.inverted != this.castViewRay_1(picked));
        case "SceneInstancesCount":
                return (this.inverted != this.matches_2(this.countInstances_2(this.p_1(1), false), 2));
        case "BuiltinCommonInstructions::CompareNumbers":
        case "Egal":
                return (this.inverted != this.matches_2(this.n_1(0), 1));
        case "RenderToSprite::RenderObject":
                {
                    this.collect_2(this.p_1(1), this.selection);
                    if (::jcall(this.selection, "isEmpty_0")) {
                        return false;
                    }
                    local sprites = ::ArrayList().jinit_ArrayList_0();
                    this.collect_2(this.p_1(2), sprites);
                    if (::jcall(sprites, "isEmpty_0")) {
                        return false;
                    }
                    local target = (this.createdOrbitTarget ? sprites.get_1(::jint(sprites.size_0() - 1)) : this.sourceLayer_1(sprites));
                    return this.state.renderStroke_2(this.sourceLayer_1(this.selection), target);
                }
        case "AllBinaryProject::Show":
                {
                    this.collect_2(this.p_1(1), this.selection);
                    if (::jcall(this.selection, "isEmpty_0")) {
                        return true;
                    }
                    local canvas = this.pickedViewLayer_0();
                    if ((canvas.renderView == ::GDRenderView.staticGet_EMPTY())) {
                        canvas.renderView = ::GDRenderView().jinit_GDRenderView_0();
                    }
                    canvas.renderView.showProject_3(this.s_1(2), ::jd2i(this.n_1(3)), ::jd2i(this.n_1(4)));
                    return true;
                }
        case "RenderToSprite::RenderScene":
                {
                    this.collect_2(this.p_1(1), this.selection);
                    if (::jcall(this.selection, "isEmpty_0")) {
                        return true;
                    }
                    local target = this.pickedViewLayer_0();
                    if ((target.renderView == ::GDRenderView.staticGet_EMPTY())) {
                        target.renderView = ::GDRenderView().jinit_GDRenderView_0();
                    }
                    target.renderView.capture_6(this.state.layerManager, this.state.cameraLeft_1(""), this.state.cameraTop_1(""), this.util.SceneWindowWidth_0(), this.util.SceneWindowHeight_0(), this.p_1(2));
                    return true;
                }
        case "FixCamera":
                {
                    this.collect_2(this.p_1(1), this.selection);
                    if (::jcall(this.selection, "isEmpty_0")) {
                        return true;
                    }
                    local focus = this.pickedViewLayer_0().gdObject;
                    local camera = this.s_1(6);
                    local width = this.util.SceneWindowWidth_0();
                    local height = this.util.SceneWindowHeight_0();
                    local left = ::Math.max_2(::jd2i(this.n_1(2)), ::Math.min_2(::jint(::jd2i(this.n_1(4)) - width), ::jint(focus.X_0() + ((::jint(focus.width - width)) / 2))));
                    local top = ::Math.max_2(::jd2i(this.n_1(3)), ::Math.min_2(::jint(::jd2i(this.n_1(5)) - height), ::jint(focus.Y_0() + ((::jint(focus.height - height)) / 2))));
                    this.state.centerWorldView_3(camera, left, top);
                    return true;
                }
        case "CentreCamera":
        case "CenterCameraOnObject":
                this.collect_2(this.p_1(1), this.selection);
                if (!::jcall(this.selection, "isEmpty_0")) {
                    local focus = this.selection.get_1(0).gdObject;
                    local camera = this.s_1(3);
                    local left = ::jint(::jint(focus.X_0() + (focus.width / 2)) - (this.util.SceneWindowWidth_0() / 2));
                    local top = ::jint(::jint(focus.Y_0() + (focus.height / 2)) - (this.util.SceneWindowHeight_0() / 2));
                    if (this.roomView) {
                        this.state.centerWorldView_3(camera, left, top);
                        return true;
                    }
                    local physicsTarget = (this.state.hasPhysics_0() && this.state.physics_0().hasAnchor_2(this.selection.get_1(0), "Center"));
                    if ((physicsTarget && ((::jcall("yes", "equalsIgnoreCase_1", this.p_1(2)) || ::jcall("true", "equalsIgnoreCase_1", this.p_1(2)))))) {
                        this.state.physics_0().followCamera_2(camera, this.selection.get_1(0));
                    }
                    if ((((this.state.usesGroupCamera_1(camera) || this.state.platforms.hasBodies_0()) || this.state.topDown.usesGrid_1(this.selection.get_1(0))) || this.state.hasPhysics_0())) {
                        this.state.centerWorldView_3(camera, left, top);
                    } else {
                        this.setCameraOrigin_3(camera, ((this.state.cameraLeft_1(camera)).tofloat() + left), ::jint(this.state.cameraTop_1(camera) + top));
                    }
                }
                return true;
        case "SceneJustResumed":
                return (this.inverted != this.state.resumed);
        case "WithThreeJS::Rotate3DCameraLikeHead":
                local sign = (::jcall("-", "equals_1", this.p_1(1)) ? ::jint(-1) : 1);
                if (::jcall("=", "equals_1", this.p_1(1))) {
                    this.state.cameraPitch = 0.0;
                    this.state.cameraYaw = 0.0;
                }
                if (!::jcall(this.p_1(2), "isEmpty_0")) {
                    { let jso1 = this.state; jso1.cameraPitch = (jso1.cameraPitch + ((sign).tofloat() * this.n_1(2))) };
                }
                if (!::jcall(this.p_1(3), "isEmpty_0")) {
                    { let jso1 = this.state; jso1.cameraYaw = (jso1.cameraYaw + ((sign).tofloat() * this.n_1(3))) };
                }
                return true;
        case "ChangeTimeScale":
                local scale = this.n_1(1);
                if (((scale >= 0.0) && ::Double.isFinite_1(scale))) {
                    this.state.timeScale = scale;
                }
                return true;
        case "ChangeLayerTimeScale":
                local layerScale = this.n_1(2);
                if (((layerScale >= 0.0) && ::Double.isFinite_1(layerScale))) {
                    this.state.layerTimeScale.put_2(this.s_1(1), layerScale);
                }
                return true;
        case "TimeScale":
                return (this.inverted != this.matches_2(this.state.timeScale, 1));
        case "CameraCenterX":
                return (this.inverted != this.matches_2(((this.state.cameraLeft_1(this.s_1(3))).tofloat() + (((this.util.SceneWindowWidth_0()).tofloat()).tofloat() / 2.0)), 1));
        case "CameraCenterY":
                return (this.inverted != this.matches_2(((this.state.cameraTop_1(this.s_1(3))).tofloat() + (((this.util.SceneWindowHeight_0()).tofloat()).tofloat() / 2.0)), 1));
        case "LayerTimeScale":
                return (this.inverted != this.matches_2(this.state.layerTimeScale.getOrDefault_2(this.s_1(1), 1.0), 2));
        default:
                return this.objects_3(name, index, picked);
        }
    }
    

    function withNumberFilter_4(name, operator, value, inverted) {
        this.numberFilters.add_1([name, operator, value, ::Boolean.toString_1(inverted)]);
        return this;
    }
    

    function matchesNumbers_1(anyType) {
        foreach (filter in ::jforeach(this.numberFilters)) {
            local value = this.numericVariable_2(anyType, filter[0]);
            if ((::Boolean.parseBoolean_1(filter[3]) == ::GDInstructionOperands.compare_3(value, filter[1], this.number_1(filter[2])))) {
                return false;
            }
        }
        return true;
    }
    

    function withStringFilter_4(name, operator, text, inverted) {
        this.stringFilters.add_1([name, operator, text, ::Boolean.toString_1(inverted)]);
        return this;
    }
    

    function withCaptionFilter_3(operator, text, inverted) {
        this.captionFilters.add_1([operator, text, ::Boolean.toString_1(inverted)]);
        return this;
    }
    

    function matchesCaptions_1(layer) {
        foreach (filter in ::jforeach(this.captionFilters)) {
            local comparison = ::jcall(layer.Text_0(), "compareTo_1", this.text_1(filter[1]));
            if ((::Boolean.parseBoolean_1(filter[2]) == ::GDInstructionOperands.compare_3(comparison, filter[0], 0))) {
                return false;
            }
        }
        return true;
    }
    

    function matchesStrings_1(anyType) {
        foreach (filter in ::jforeach(this.stringFilters)) {
            local stored = (this.variables.has_2(anyType, filter[0]) ? ::jcall(this.variables.get_2(anyType, filter[0]), "toString_0") : "");
            if ((::Boolean.parseBoolean_1(filter[3]) == ::GDInstructionOperands.compare_3(::jcall(stored, "compareTo_1", this.text_1(filter[2])), filter[1], 0))) {
                return false;
            }
        }
        return true;
    }
    

    function withAccumulatedForce_0() {
        this.accumulatedForce = true;
        return this;
    }
    

    function withBehaviorAction_2(node, defaults) {
        this.behaviorAction = true;
        this.behaviorExpressions.put_2(this.type_, node);
        this.behaviorDefaults = defaults;
        return this;
    }
    

    function withHealthDefaults_2(initial, maximum) {
        this.healthDefaults = [["Health", "Number", initial], ["CurrentHealth", "Number", initial], ["MaxHealth", "Number", maximum]];
        return this;
    }
    

    function withSwipe_2(seconds, distance) {
        this.swipeSeconds = seconds;
        this.swipeDistance = distance;
        return this;
    }
    

    function withBehaviorExpression_2(function_, node) {
        this.behaviorExpressions.put_2(function_, node);
        return this;
    }
    

    function behaviorValue_3(layer, function_, argument) {
        local name = ::jcall(function_, "replace_2", "::this.gdUtil.", "::");
        if (::jcall(name, "endsWith_1", "::JoystickAngle")) {
            return this.state.joystick_2(layer, true);
        }
        if (::jcall(name, "endsWith_1", "::JoystickForce")) {
            return this.state.joystick_2(layer, false);
        }
        if (::jcall(name, "endsWith_1", ".ObjectStack::Height")) {
            return (this.state.stack_1(layer).size_0()).tofloat();
        }
        if (::jcall(name, "endsWith_1", ".ObjectStack::HeightOf")) {
            local elements = ::ArrayList().jinit_ArrayList_0();
            this.collect_2(::jcall(argument, "trim_0"), elements);
            if (::jcall(elements, "isEmpty_0")) {
                return (::jint(-1)).tofloat();
            }
            local stack = this.state.stack_1(layer);
            if (((this.selected < this.selection.size_0()) && ::jcall(elements, "contains_1", this.selection.get_1(this.selected)))) {
                return (::jcall(stack, "indexOf_1", this.selection.get_1(this.selected))).tofloat();
            }
            return (::jcall(stack, "indexOf_1", this.sourceLayer_1(elements))).tofloat();
        }
        if (::jcall(name, "endsWith_1", ".ObjectSpawner::SpawnerCapacity")) {
            return (this.state.spawner_1(layer).capacity).tofloat();
        }
        if (::jcall(name, "endsWith_1", ".ObjectSpawner::SpawnPeriod")) {
            return this.state.spawner_1(layer).period;
        }
        if ((::jcall(name, "endsWith_1", "::AimingAngle") || ::jcall(name, "contains_1", ".PlayingCard::"))) {
            return ::GDInstructionOperands.behaviorValue_3.call(this, layer, function_, argument);
        }
        local expression = this.behaviorExpressions.get_1(name);
        if ((expression == null)) {
            return ::GDInstructionOperands.behaviorValue_3.call(this, layer, function_, argument);
        }
        local behavior = ::jcall(name, "substring_2", ::jint(::jcall(name, "indexOf_1", '.') + 1), ::jcall(name, "indexOf_1", "::"));
        local arguments = (::jcall(argument, "isEmpty_0") ? ["", layer, behavior] : ["", layer, behavior, this.number_1(argument)]);
        expression.processExtensionParams_4(arguments, ::jnewarray(arguments.len(), 0), ::jnewarray(arguments.len(), 0), ::jnewarray(arguments.len(), 0.0));
        return ::jcall((expression.getReturnValue_0()), "doubleValue_0");
    }
    

    function withButtonFilter_2(type_, inverted) {
        this.buttonFilter = type_;
        this.buttonInverted = inverted;
        return this;
    }
    

    function buttonMatches_2(layer, type_) {
        if (!this.state.layerVisible_1(layer.gdObject.gdLayerName)) {
            return false;
        }
        if (::jcall(type_, "endsWith_1", "::IsClicked")) {
            return this.state.clicked_1(layer);
        }
        if (::jcall(type_, "endsWith_1", "::IsPressed")) {
            return this.state.pressing_1(layer);
        }
        if (::jcall(type_, "endsWith_1", "::IsPressedOutside")) {
            return this.state.pressedOutside_1(layer);
        }
        local over = this.state.hovered_3(layer, this.util.MouseX_0(), this.util.MouseY_0());
        if (::jcall(type_, "endsWith_1", "::IsHovered")) {
            return (over && !this.state.pressing_1(layer));
        }
        return ((!over && !this.state.pressing_1(layer)) && !this.state.pressedOutside_1(layer));
    }
    

    function withPointerSelection_1(name) {
        this.pointerSelection = name;
        return this;
    }
    

    function withCollisionOrigin_2(x, y) {
        this.originX = x;
        this.originY = y;
        return this;
    }
    

    function withPointerSource_0() {
        this.pointerSource = true;
        return this;
    }
    

    function withPointerFilter_0() {
        this.pointerFilter = true;
        return this;
    }
    

    function withCreatedMarchingField_2(width, height) {
        this.fieldCellWidth = width;
        this.fieldCellHeight = height;
        return this.withNewestInstance_0();
    }
    

    function withNewestStackMember_0() {
        this.newestStackMember = true;
        return this;
    }
    

    function withCreatedOrbitTarget_0() {
        return this.withNewestInstance_0();
    }
    

    function withNewestInstance_0() {
        this.createdOrbitTarget = true;
        return this;
    }
    

    function withPlatformCollisionSelection_0() {
        this.platformCollisionSelection = true;
        return this;
    }
    

    function withIteratedCollisionTarget_0() {
        this.iteratedCollisionTarget = true;
        return this;
    }
    

    function withCollisionSlot_1(slot) {
        this.collisionSlot = slot;
        return this;
    }
    

    function tileOverlap_5(map, left, top, right, bottom) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        local surfaces = map.tileSurfaces;
        for (local i = 0; (i < surfaces.len()); i += (i <= 2147483643 ? 4 : 4 - 4294967296)) {
            if (((((right > (::jint(map.getXP_0() + surfaces[i])).tofloat()) && (bottom > (::jint(map.getYP_0() + surfaces[::jint(i + 1)])).tofloat())) && (left < (::jint(map.getXP_0() + surfaces[::jint(i + 2)])).tofloat())) && (top < (::jint(map.getYP_0() + surfaces[::jint(i + 3)])).tofloat()))) {
                return true;
            }
        }
        return false;
    }
    

    function intersectsTiles_2(map, other) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        local surfaces = other.tileSurfaces;
        if ((surfaces == ::GDGameLayer.staticGet_NO_TILE_SURFACES())) {
            return ::GDInstruction.tileOverlap_5(map, ::GDInstructionOperands.property_2(other.gdObject, "BoundingBoxLeft"), ::GDInstructionOperands.property_2(other.gdObject, "BoundingBoxTop"), ::GDInstructionOperands.property_2(other.gdObject, "BoundingBoxRight"), ::GDInstructionOperands.property_2(other.gdObject, "BoundingBoxBottom"));
        }
        for (local i = 0; (i < surfaces.len()); i += (i <= 2147483643 ? 4 : 4 - 4294967296)) {
            if (::GDInstruction.tileOverlap_5(map, ::jint(other.getXP_0() + surfaces[i]), ::jint(other.getYP_0() + surfaces[::jint(i + 1)]), ::jint(other.getXP_0() + surfaces[::jint(i + 2)]), ::jint(other.getYP_0() + surfaces[::jint(i + 3)]))) {
                return true;
            }
        }
        return false;
    }
    

    function orbitContact_3(surface, moving, contact) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        local angle = ::Math.toRadians_1(surface.Angle_0());
        local cos = ::Math.cos_1(angle);
        local sin = ::Math.sin_1(angle);
        local dx = (::jint(moving.CenterX_0() - surface.CenterX_0())).tofloat();
        local dy = (::jint(moving.CenterY_0() - surface.CenterY_0())).tofloat();
        local c = ::Math.abs_1(cos);
        local s = ::Math.abs_1(sin);
        if ((((2 * ::Math.abs_1(dx)) > (((moving.width).tofloat() + (c * (surface.width).tofloat())) + (s * (surface.height).tofloat()))) || ((2 * ::Math.abs_1(dy)) > (((moving.height).tofloat() + (s * (surface.width).tofloat())) + (c * (surface.height).tofloat()))))) {
            return false;
        }
        local u = ((dx * cos) + (dy * sin));
        local v = ((dy * cos) - (dx * sin));
        local along = ((((((surface.width).tofloat() + (c * (moving.width).tofloat())) + (s * (moving.height).tofloat()))) * 0.5) - ::Math.abs_1(u));
        local across = ((((((surface.height).tofloat() + (s * (moving.width).tofloat())) + (c * (moving.height).tofloat()))) * 0.5) - ::Math.abs_1(v));
        if (((along < 0.0) || (across < 0.0))) {
            return false;
        }
        if ((contact.len() == 3)) {
            local sign = ::Math.copySign_2(1.0, ((along < across) ? u : v));
            contact[0] = (sign * (((along < across) ? cos : -sin)));
            contact[1] = (sign * (((along < across) ? sin : cos)));
            contact[2] = (::Math.min_2(along, across) + 1);
        }
        return true;
    }
    

    function fieldContact_3(field, body, displacement) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        local left = ::GDInstructionOperands.edgeCoordinate_2(body, "BoundingBoxLeft");
        local right = ::GDInstructionOperands.edgeCoordinate_2(body, "BoundingBoxRight");
        local top = ::GDInstructionOperands.edgeCoordinate_2(body, "BoundingBoxTop");
        local bottom = ::GDInstructionOperands.edgeCoordinate_2(body, "BoundingBoxBottom");
        local west = 0.0;
        local east = 0.0;
        local north = 0.0;
        local south = 0.0;
        local bounds = field.hitboxes_0();
        for (local i = 0; (i < bounds.len()); i += (i <= 2147483643 ? 4 : 4 - 4294967296)) {
            local x = bounds[i];
            local y = bounds[::jint(i + 1)];
            local endX = ::jint(x + bounds[::jint(i + 2)]);
            local endY = ::jint(y + bounds[::jint(i + 3)]);
            if (((((right <= (x).tofloat()) || (left >= (endX).tofloat())) || (top >= (endY).tofloat())) || (bottom <= (y).tofloat()))) {
                continue;
            }
            if ((displacement.len() == 0)) {
                return true;
            }
            west = ::Math.max_2(west, (right - (x).tofloat()));
            east = ::Math.max_2(east, ((endX).tofloat() - left));
            north = ::Math.max_2(north, (bottom - (y).tofloat()));
            south = ::Math.max_2(south, ((endY).tofloat() - top));
        }
        if ((west == 0.0)) {
            return false;
        }
        local dx = ((west < east) ? -::Math.ceil_1(west) : ::Math.ceil_1(east));
        local dy = ((north < south) ? -::Math.ceil_1(north) : ::Math.ceil_1(south));
        displacement[0] = ((::Math.abs_1(dx) < ::Math.abs_1(dy)) ? dx : 0);
        displacement[1] = ((::Math.abs_1(dx) < ::Math.abs_1(dy)) ? 0 : dy);
        return true;
    }
    

    function intersects_2(first, second) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        if ((((first == second) || first.isDestroyed_0()) || second.isDestroyed_0())) {
            return false;
        }
        if ((first.field != ::GDMarchingField.staticGet_EMPTY())) {
            return ::GDInstruction.fieldContact_3(first.field, second, ::GDInstruction.staticGet_NO_CONTACT());
        }
        if ((second.field != ::GDMarchingField.staticGet_EMPTY())) {
            return ::GDInstruction.fieldContact_3(second.field, first, ::GDInstruction.staticGet_NO_CONTACT());
        }
        if ((first.hasPathBox_0() && second.hasPathBox_0())) {
            return first.pathContact_1(second);
        }
        local a = first.gdObject;
        local b = second.gdObject;
        if ((b.orbitSurface && (::jint(a.Angle_0()) == 0))) {
            return ::GDInstruction.orbitContact_3(b, a, ::GDInstruction.staticGet_NO_CONTACT());
        }
        if ((a.orbitSurface && (::jint(b.Angle_0()) == 0))) {
            return ::GDInstruction.orbitContact_3(a, b, ::GDInstruction.staticGet_NO_CONTACT());
        }
        if (((((((::jint(a.Angle_0()) == 0) && (::jint(b.Angle_0()) == 0)) && (a.width > 0)) && (a.height > 0)) && (b.width > 0)) && (b.height > 0))) {
            if (((a.collisionParts_0().len() > 0) && (b.collisionParts_0().len() == 0))) {
                return a.intersectsCenteredParts_1(b);
            }
            if (((b.collisionParts_0().len() > 0) && (a.collisionParts_0().len() == 0))) {
                return b.intersectsCenteredParts_1(a);
            }
        }
        if ((((((a.width > 0) && (b.width > 0)) && (a.height > 0)) && (b.height > 0)) && (((((::GDInstructionOperands.property_2(a, "BoundingBoxRight") < ::GDInstructionOperands.property_2(b, "BoundingBoxLeft")) || (::GDInstructionOperands.property_2(b, "BoundingBoxRight") < ::GDInstructionOperands.property_2(a, "BoundingBoxLeft"))) || (::GDInstructionOperands.property_2(a, "BoundingBoxBottom") < ::GDInstructionOperands.property_2(b, "BoundingBoxTop"))) || (::GDInstructionOperands.property_2(b, "BoundingBoxBottom") < ::GDInstructionOperands.property_2(a, "BoundingBoxTop")))))) {
            return false;
        }
        if ((first.tileSurfaces != ::GDGameLayer.staticGet_NO_TILE_SURFACES())) {
            return ::GDInstruction.intersectsTiles_2(first, second);
        }
        if ((second.tileSurfaces != ::GDGameLayer.staticGet_NO_TILE_SURFACES())) {
            return ::GDInstruction.intersectsTiles_2(second, first);
        }
        if (((((b.width == 0) && (b.height == 0)) && (a.width > 0)) && (a.height > 0))) {
            return second.getCollidableInferface_0().isCollision_2(second, first);
        }
        return first.getCollidableInferface_0().isCollision_2(first, second);
    }
    

    function restrictLinkSource_2(layers, source) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        if (::jcall(layers, "contains_1", source)) {
            layers.clear_0();
            layers.add_1(source);
        }
    }
    

    function followRectangleBorder_1(picked) {
        this.collect_2(this.p_1(1), this.selection);
        if ((picked.len() == 1)) {
            ::GDInstruction.restrictLinkSource_2(this.selection, picked[0]);
        }
        local centers = ::ArrayList().jinit_ArrayList_0();
        this.collect_2(this.p_1(3), centers);
        local chooseCorner = ::jcall(this.type_, "equals_1", "RectangleMovement::MoveToNearestCorner");
        foreach (moving in ::jforeach(this.selection)) {
            if ((moving.isDestroyed_0() || (moving.rectanglePath == ::GDRectanglePath.staticGet_EMPTY()))) {
                continue;
            }
            local selectedCenter = ::jint(-1);
            local distance = ::Double.staticGet_POSITIVE_INFINITY();
            for (local i = 0; (i < centers.size_0()); i++) {
                local center = centers.get_1(i);
                if (((moving == center) || center.isDestroyed_0())) {
                    continue;
                }
                if (::jcall(moving.linkedGDGameLayerList, "contains_1", center)) {
                    selectedCenter = i;
                    break;
                }
                local nextDistance = ::GDInstructionOperands.distanceToClosestEdge_2(center, moving);
                if ((nextDistance < distance)) {
                    distance = nextDistance;
                    selectedCenter = i;
                }
            }
            if ((selectedCenter < 0)) {
                continue;
            }
            local center = centers.get_1(selectedCenter);
            if (!::jcall(moving.linkedGDGameLayerList, "contains_1", center)) {
                ::GDInstruction.link_2(moving, center);
                this.variables.set_3(moving.gdObject, "__RectangleMovement.Linked", true);
                this.variables.set_3(moving.gdObject, "__RectangleMovement.DistanceToClosestEdge", distance);
            }
            local path = moving.rectanglePath;
            path.set_2("SetLeft", ::GDInstructionOperands.edgeCoordinate_2(center, "BoundingBoxLeft"));
            path.set_2("SetRight", ::GDInstructionOperands.edgeCoordinate_2(center, "BoundingBoxRight"));
            path.set_2("SetTop", ::GDInstructionOperands.edgeCoordinate_2(center, "BoundingBoxTop"));
            path.set_2("SetBottom", ::GDInstructionOperands.edgeCoordinate_2(center, "BoundingBoxBottom"));
            if (chooseCorner) {
                path.nearestCorner_2(::GDInstructionOperands.movingCenter_2(moving, true), ::GDInstructionOperands.movingCenter_2(moving, false));
            }
        }
        return true;
    }
    

    function withUnlinkOnDelete_0() {
        this.unlinkOnDelete = true;
        return this;
    }
    

    function unlinkAll_1(owner) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        local links = owner.linkedGDGameLayerList;
        for (local n = ::jint(links.size_0() - 1); (n >= 0); n--) {
            local partner = links.get_1(n);
            partner.linkedGDGameLayerList.remove_1(owner);
        }
        links.clear_0();
    }
    

    function link_2(first, second) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        if ((((first == second) || first.isDestroyed_0()) || second.isDestroyed_0())) {
            return;
        }
        if (!::jcall(first.linkedGDGameLayerList, "contains_1", second)) {
            first.linkedGDGameLayerList.add_1(second);
        }
        if (!::jcall(second.linkedGDGameLayerList, "contains_1", first)) {
            second.linkedGDGameLayerList.add_1(first);
        }
    }
    

    function bombCoordinate_1(position) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        return ::jint(::jint(::Math.round_1(::jfdiv(((position).tofloat()).tofloat(), (::GDInstruction.staticGet_BOMB_CELL()).tofloat()))) * ::GDInstruction.staticGet_BOMB_CELL());
    }
    

    function canPutBomb_1(player) {
        local settings = (("__behavior." + ::jstr(this.p_1(1))) + ".");
        local capacity = ::jd2i(this.numericVariable_2(player.gdObject, (settings + "BombCapacity")));
        local id = ::jd2i(this.numericVariable_2(player.gdObject, (settings + "Id")));
        local x = ::GDInstruction.bombCoordinate_1(player.gdObject.X_0());
        local y = ::GDInstruction.bombCoordinate_1(player.gdObject.Y_0());
        this.collectScene_2(this.p_1(2), this.state.bombCandidates);
        local owned = 0;
        foreach (bomb in ::jforeach(this.state.bombCandidates)) {
            if (bomb.isDestroyed_0()) {
                continue;
            }
            if (((bomb.gdObject.X_0() == x) && (bomb.gdObject.Y_0() == y))) {
                return false;
            }
            if ((this.numericVariable_2(bomb.gdObject, (("__behavior." + ::jstr(this.p_1(3))) + ".PlayerId")) == (id).tofloat())) {
                owned += (owned != 2147483647 ? 1 : -4294967295);
            }
        }
        return (owned < capacity);
    }
    

    function putBomb_1(player) {
        local factory = this.namedObjects.get_1(this.p_1(2));
        if (((factory == null) || !this.canPutBomb_1(player))) {
            return;
        }
        local settings = (("__behavior." + ::jstr(this.p_1(1))) + ".");
        local id = ::jd2i(this.numericVariable_2(player.gdObject, (settings + "Id")));
        local range = ::jd2i(this.numericVariable_2(player.gdObject, (settings + "BombRange")));
        local x = ::GDInstruction.bombCoordinate_1(player.gdObject.X_0());
        local y = ::GDInstruction.bombCoordinate_1(player.gdObject.Y_0());
        local bomb = factory.create_4(this.state, x, y, "");
        local behavior = (("__behavior." + ::jstr(this.p_1(3))) + ".");
        this.variables.set_3(bomb.gdObject, (behavior + "PlayerId"), id);
        this.variables.set_3(bomb.gdObject, (::jstr(this.p_1(3)) + "::PlayerId"), id);
        this.variables.set_3(bomb.gdObject, (behavior + "ExplosionRange"), range);
        this.variables.set_3(bomb.gdObject, ("IsOverlaping." + ::jstr(id)), true);
        this.state.resetObjectTimer_2(bomb, "Detonator");
        bomb.gdObject.zOrder = ::jint(::jint(bomb.gdObject.placementDepthBase + y) + ::GDInstruction.staticGet_BOMB_DEPTH());
        bomb.moveDXYZ_3(0, 0, ::jint(bomb.gdObject.zOrder - bomb.getZP_0()));
        this.state.updateDepth_1(bomb);
    }
    

    function bombContact_2(player, allow) {
        local key = ("IsOverlaping." + ::jstr(::jd2i(this.numericVariable_2(player.gdObject, (("__behavior." + ::jstr(this.p_1(1))) + ".Id")))));
        this.collectScene_2(this.p_1(2), this.state.bombCandidates);
        foreach (bomb in ::jforeach(this.state.bombCandidates)) {
            if (bomb.isDestroyed_0()) {
                continue;
            }
            local touching = ::GDInstruction.intersects_2(player, bomb);
            if (allow) {
                if (touching) {
                    this.variables.set_3(bomb.gdObject, key, true);
                }
                continue;
            }
            if (::jcall(true, "equals_1", this.variables.get_2(bomb.gdObject, key))) {
                local distance = ::Math.hypot_2(::jint(player.gdObject.CenterX_0() - bomb.gdObject.CenterX_0()), ::jint(player.gdObject.CenterY_0() - bomb.gdObject.CenterY_0()));
                if ((distance <= (::GDInstruction.staticGet_BOMB_CLEARANCE()).tofloat())) {
                    continue;
                }
                this.variables.set_3(bomb.gdObject, key, false);
            }
            if (touching) {
                this.state.topDown.separate_2(player, bomb);
            }
        }
    }
    

    function calculateGridNeighbors_0() {
        this.collect_2(this.p_1(1), this.selection);
        local neighbors = ::ArrayList().jinit_ArrayList_0();
        this.collect_2(this.p_1(2), neighbors);
        foreach (cell in ::jforeach(this.selection)) {
            if (cell.isDestroyed_0()) {
                continue;
            }
            local tile = cell.gdObject;
            local centerX = tile.CenterX_0();
            local centerY = tile.CenterY_0();
            local count = 0;
            for (local row = ::jint(-1); (row <= 1); row += (row != 2147483647 ? 1 : -4294967295)) {
                for (local column = ::jint(-1); (column <= 1); column += (column != 2147483647 ? 1 : -4294967295)) {
                    local x = ::jint(centerX + ::jint(column * tile.width));
                    local y = ::jint(centerY + ::jint(row * tile.width));
                    foreach (neighbor in ::jforeach(neighbors)) {
                        if (((neighbor == cell) || neighbor.isDestroyed_0())) {
                            continue;
                        }
                        if (this.linkPoint_3(neighbor, (x + (this.originX * ::Math.abs_1(neighbor.gdObject.scaleX))), (y + (this.originY * ::Math.abs_1(neighbor.gdObject.scaleY))))) {
                            count += (count != 2147483647 ? 1 : -4294967295);
                            break;
                        }
                    }
                }
            }
            this.variables.set_3(tile, ::GDInstructionOperands.staticGet_GRID_NEIGHBORS(), count);
        }
        return true;
    }
    

    function linkHexagonalNeighbors_1(picked) {
        this.collect_2(this.p_1(1), this.selection);
        if ((picked.len() == 1)) {
            ::GDInstruction.restrictLinkSource_2(this.selection, picked[0]);
        }
        local neighbors = ::ArrayList().jinit_ArrayList_0();
        this.collect_2(this.p_1(2), neighbors);
        local width = this.n_1(3);
        local row = (this.n_1(4) * 0.75);
        foreach (source in ::jforeach(this.selection)) {
            if (source.isDestroyed_0()) {
                continue;
            }
            foreach (neighbor in ::jforeach(neighbors)) {
                if (((neighbor == source) || neighbor.isDestroyed_0())) {
                    continue;
                }
                local x = (source.gdObject.X_0() + (this.originX * ::Math.abs_1(neighbor.gdObject.scaleX)));
                local y = (source.gdObject.Y_0() + (this.originY * ::Math.abs_1(neighbor.gdObject.scaleY)));
                if ((((((this.linkPoint_3(neighbor, (x + width), y) || this.linkPoint_3(neighbor, (x - width), y)) || this.linkPoint_3(neighbor, (x + (width / (2.0).tofloat())), (y + row))) || this.linkPoint_3(neighbor, (x - (width / (2.0).tofloat())), (y + row))) || this.linkPoint_3(neighbor, (x + (width / (2.0).tofloat())), (y - row))) || this.linkPoint_3(neighbor, (x - (width / (2.0).tofloat())), (y - row)))) {
                    ::GDInstruction.link_2(source, neighbor);
                }
            }
        }
        return true;
    }
    

    function linkPoint_3(neighbor, x, y) {
        return ::jcall(this.state.platforms, "contains_3", neighbor, ::jint(::Math.round_1(x)), ::jint(::Math.round_1(y)));
    }
    

    function canReach_1(picked) {
        local result = this.state.picks_1(this.resultNode);
        result.reset_0();
        this.collectScene_2(this.p_1(1), this.selection);
        foreach (candidate in ::jforeach(this.selection)) {
            result.consider_1(candidate);
        }
        this.collect_2(this.p_1(1), this.selection);
        local remaining = ::IdentityHashMap().jinit_IdentityHashMap_0();
        foreach (candidate in ::jforeach(this.selection)) {
            if (!candidate.isDestroyed_0()) {
                remaining.put_2(candidate, true);
            }
        }
        local queue = ::ArrayList().jinit_ArrayList_0();
        this.collect_2(this.p_1(2), queue);
        local head = 0;
        local distance = 0;
        local found = false;
        while ((head < queue.size_0())) {
            local end = queue.size_0();
            while ((head < end)) {
                local source = queue.get_1((head++ == 2147483647 ? (head -= 4294967296) + 4294967295 : head - 1));
                if (source.isDestroyed_0()) {
                    continue;
                }
                if ((distance == 0)) {
                    this.variables.set_3(source.gdObject, "__linkTools.weightSum", 0);
                }
                local links = source.linkedGDGameLayerList;
                for (local i = 0; (i < links.size_0()); i++) {
                    local adjacent = links.get_1(i);
                    if ((remaining.remove_1(adjacent) == null)) {
                        continue;
                    }
                    result.include_1(adjacent);
                    this.variables.set_3(adjacent.gdObject, "__linkTools.weightSum", ::jint(distance + 1));
                    queue.add_1(adjacent);
                    if (!found) {
                        this.pick_2(picked, adjacent);
                    }
                    found = true;
                }
            }
            distance += (distance != 2147483647 ? 1 : -4294967295);
        }
        return (this.inverted != found);
    }
    

    function withCollisionPair_2(output, moving) {
        this.resultNode = output;
        this.pairSelection = true;
        this.movingPair = moving;
        return this;
    }
    

    function selectPhysicsPairs_0() {
        local matches = this.state.picks_1(this.resultNode);
        matches.reset_0();
        local targets = ::ArrayList().jinit_ArrayList_0();
        this.collect_2(this.p_1(2), targets);
        local started = ::jcall(this.type_, "equals_1", "Physics2::CollisionStarted");
        foreach (layer in ::jforeach(this.selection)) {
            matches.consider_1(layer);
        }
        if (!this.inverted) {
            foreach (target in ::jforeach(targets)) {
                matches.consider_1(target);
            }
        }
        local found = false;
        foreach (layer in ::jforeach(this.selection)) {
            if (layer.isDestroyed_0()) {
                continue;
            }
            local hit = false;
            foreach (target in ::jforeach(targets)) {
                if ((((layer != target) && !target.isDestroyed_0()) && this.state.physics_0().touching_3(layer, target, started))) {
                    hit = true;
                    if (!this.inverted) {
                        matches.include_1(target);
                    }
                }
            }
            if ((hit != this.inverted)) {
                matches.include_1(layer);
                found = true;
            }
        }
        return found;
    }
    

    function selectPair_0() {
        local matches = this.state.picks_1(this.resultNode);
        matches.reset_0();
        local targets = ::ArrayList().jinit_ArrayList_0();
        this.collect_2(this.p_1(1), targets);
        foreach (layer in ::jforeach(this.selection)) {
            matches.consider_1(layer);
        }
        foreach (layer in ::jforeach(targets)) {
            matches.consider_1(layer);
        }
        local found = false;
        foreach (source in ::jforeach(this.selection)) {
            if (source.isDestroyed_0()) {
                continue;
            }
            local blocked = false;
            foreach (target in ::jforeach(targets)) {
                if (((source == target) || target.isDestroyed_0())) {
                    continue;
                }
                local a = source.gdObject;
                local b = target.gdObject;
                local x = (a.X_0() - (a.boxOriginX * ::Math.abs_1(a.scaleX)));
                local y = (a.Y_0() - (a.boxOriginY * ::Math.abs_1(a.scaleY)));
                local u = (b.X_0() - (b.boxOriginX * ::Math.abs_1(b.scaleX)));
                local v = (b.Y_0() - (b.boxOriginY * ::Math.abs_1(b.scaleY)));
                if ((((((x + (a.width).tofloat()) <= u) || (x >= (u + (b.width).tofloat()))) || ((y + (a.height).tofloat()) <= v)) || (y >= (v + (b.height).tofloat())))) {
                    continue;
                }
                if (this.inverted) {
                    blocked = true;
                    break;
                }
                if (this.movingPair) {
                    if ((((this.pairFrame == this.state.frameIndex_0()) && (this.previousPairX == a.X_0())) && (this.previousPairY == a.Y_0()))) {
                        throw ::IllegalStateException().jinit_IllegalStateException_1(("Collision loop did not move " + ::jstr(a.name)));
                    }
                    this.pairFrame = this.state.frameIndex_0();
                    this.previousPairX = a.X_0();
                    this.previousPairY = a.Y_0();
                }
                matches.include_1(source);
                matches.include_1(target);
                return true;
            }
            if ((this.inverted && !blocked)) {
                matches.include_1(source);
                found = true;
            }
        }
        return found;
    }
    

    function saveActionPair_2(source, target) {
        this.collisionContext[0] = source;
        this.collisionContext[1] = target;
        this.pick_2(this.collisionContext, source);
        local targetIndex = ::jint(this.collisionActionOffset + this.collisionSlot);
        if (((this.collisionSlot >= 0) && (targetIndex < this.collisionContext.len()))) {
            this.collisionContext[targetIndex] = target;
        }
    }
    

    function filteredContact_2(source, target) {
        local a = source.gdObject;
        local b = target.gdObject;
        if ((((this.parameters.len() > 4) && (::jint(a.Angle_0()) == 0)) && (::jint(b.Angle_0()) == 0))) {
            local tolerance = (::jcall("yes", "equals_1", this.p_1(4)) ? 1 : 0);
            return ((((::jint(a.X_0() + a.width) >= ::jint(b.X_0() + tolerance)) && (::jint(b.X_0() + b.width) >= ::jint(a.X_0() + tolerance))) && (::jint(a.Y_0() + a.height) >= ::jint(b.Y_0() + tolerance))) && (::jint(b.Y_0() + b.height) >= ::jint(a.Y_0() + tolerance)));
        }
        return ::GDInstruction.intersects_2(source, target);
    }
    

    function collisionSelection_1(picked) {
        local targets = ::ArrayList().jinit_ArrayList_0();
        this.collect_2(this.p_1(1), targets);
        local filter = ::jcall(this.type_, "equals_1", "CollisionNP");
        local selection = this.state.picks_1(this.resultNode);
        if (filter) {
            selection.reset_0();
        }
        local matched = false;
        foreach (source in ::jforeach(this.selection)) {
            if (source.isDestroyed_0()) {
                continue;
            }
            local overlap = false;
            foreach (target in ::jforeach(targets)) {
                if (((source == target) || target.isDestroyed_0())) {
                    continue;
                }
                overlap = (filter ? this.filteredContact_2(source, target) : ::GDInstruction.intersects_2(source, target));
                if (overlap) {
                    if ((((filter && !matched) && !this.inverted) && (this.collisionActionOffset >= 0))) {
                        this.saveActionPair_2(source, target);
                    }
                    break;
                }
            }
            if (filter) {
                selection.consider_1(source);
                if ((this.inverted != overlap)) {
                    if (!matched) {
                        this.pick_2(picked, source);
                        this.pick_2(this.createSource, source);
                    }
                    selection.include_1(source);
                    matched = true;
                }
            } else if ((overlap != ::jcall(this.type_, "equals_1", "AllCollide"))) {
                return this.inverted;
            }
        }
        return (filter ? matched : !this.inverted);
    }
    

    function colliding_1(picked) {
        local candidates = ::ArrayList().jinit_ArrayList_0();
        this.collect_2(this.p_1(1), candidates);
        if (((this.iteratedCollisionTarget && (this.collisionSlot >= 0)) && (this.collisionSlot < picked.len()))) {
            local iteration = picked[this.collisionSlot];
            if (!::jcall(candidates, "contains_1", iteration)) {
                return this.inverted;
            }
            candidates.clear_0();
            candidates.add_1(iteration);
        }
        if ((this.targetCollision >= 0)) {
            local hits = this.state.picks_1(this.targetCollision);
            hits.reset_0();
            local found = false;
            foreach (second in ::jforeach(candidates)) {
                hits.consider_1(second);
                if (second.isDestroyed_0()) {
                    continue;
                }
                local contact = false;
                foreach (first in ::jforeach(this.selection)) {
                    if ((((first != second) && !first.isDestroyed_0()) && this.filteredContact_2(first, second))) {
                        contact = true;
                        if ((this.collisionActionOffset >= 0)) {
                            this.saveActionPair_2(first, second);
                        } else {
                            this.pick_2(this.collisionContext, first);
                        }
                        if (((this.collisionSlot >= 0) && (this.collisionSlot < this.collisionContext.len()))) {
                            this.collisionContext[this.collisionSlot] = second;
                        }
                        break;
                    }
                }
                if ((contact != this.inverted)) {
                    hits.include_1(second);
                    found = true;
                }
            }
            return found;
        }
        foreach (first in ::jforeach(this.selection)) {
            if (first.isDestroyed_0()) {
                continue;
            }
            foreach (second in ::jforeach(candidates)) {
                if (((first == second) || second.isDestroyed_0())) {
                    continue;
                }
                if (::GDInstruction.intersects_2(first, second)) {
                    if (this.inverted) {
                        return false;
                    }
                    if ((this.collisionActionOffset >= 0)) {
                        this.saveActionPair_2(first, second);
                    }
                    this.pick_2(picked, first);
                    if (((this.collisionSlot >= 0) && (this.collisionSlot < picked.len()))) {
                        picked[this.collisionSlot] = second;
                    }
                    return true;
                }
            }
        }
        return this.inverted;
    }
    

    function dragCamera_0() {
        if (((this.state.startedTouches_0() > 0) && !this.state.hasPointer_1(this.cameraPointer))) {
            this.cameraPointer = this.state.startedId_1(0);
            this.previousPointerX = this.state.touchCoordinate_2(this.cameraPointer, true);
            this.previousPointerY = this.state.touchCoordinate_2(this.cameraPointer, false);
        }
        if (!this.state.hasPointer_1(this.cameraPointer)) {
            this.cameraPointer = ::jint(-1);
            return;
        }
        local name = this.s_1(2);
        local direction = this.s_1(3);
        local x = this.state.touchCoordinate_2(this.cameraPointer, true);
        local y = this.state.touchCoordinate_2(this.cameraPointer, false);
        local dx = (::jcall(direction, "equals_1", "vertical") ? 0 : ::jint(this.previousPointerX - x));
        local dy = (::jcall(direction, "equals_1", "horizontal") ? 0 : ::jint(this.previousPointerY - y));
        this.previousPointerX = x;
        this.previousPointerY = y;
        if (this.roomView) {
            local zoom = this.state.cameraZoom_1(name);
            this.state.centerWorldView_3(name, ::jint(this.state.cameraLeft_1(name) + ::jint(::Math.round_1((zoom != 0 ? ((dx).tofloat()).tofloat() / zoom : ::jfdiv(((dx).tofloat()).tofloat(), zoom))))), ::jint(this.state.cameraTop_1(name) + ::jint(::Math.round_1((zoom != 0 ? ((dy).tofloat()).tofloat() / zoom : ::jfdiv(((dy).tofloat()).tofloat(), zoom))))));
            return;
        }
        this.setCameraOrigin_3(name, ::jint(this.state.cameraLeft_1(name) + dx), ::jint(this.state.cameraTop_1(name) + dy));
    }
    

    function withDistanceTargets_1(output) {
        this.distanceTargets = true;
        this.resultNode = output;
        return this;
    }
    

    function selectDistanceTargets_0() {
        local result = this.state.picks_1(this.resultNode);
        result.reset_0();
        this.collect_2(this.p_1(1), this.selection);
        local nearest = this.state.nearestByNode.get_1(this.nearestNode);
        local matched = false;
        for (this.selected = 0; (this.selected < this.selection.size_0()); this.selected++) {
            local target = this.selection.get_1(this.selected);
            result.consider_1(target);
            if (((((nearest == null) || (nearest == target)) || nearest.isDestroyed_0()) || target.isDestroyed_0())) {
                continue;
            }
            local dx = (::jint(target.gdObject.CenterX_0() - nearest.gdObject.CenterX_0())).tofloat();
            local dy = (::jint(target.gdObject.CenterY_0() - nearest.gdObject.CenterY_0())).tofloat();
            if ((this.inverted != ((::Math.hypot_2(dx, dy) < this.n_1(2))))) {
                result.include_1(target);
                matched = true;
            }
        }
        return matched;
    }
    

    function withNearestNode_1(node) {
        this.nearestNode = node;
        return this;
    }
    

    function withObjectSlot_1(slot) {
        this.objectSlot = slot;
        return this;
    }
    

    function pick_2(picked, layer) {
        if (((this.objectSlot >= 0) && (this.objectSlot < picked.len()))) {
            picked[this.objectSlot] = layer;
        }
    }
    

    function objects_3(name, index, picked) {
        local sceneIndex = (((index >= 0) && ::jcall(name, "equals_1", this.pointerSelection)) && !::jcall(name, "isEmpty_0"));
        if (::jinstanceof(this.arguments.get_1(name), "GDGameLayer")) {
            this.selection.add_1(this.arguments.get_1(name));
        } else if (sceneIndex) {
            this.collectScene_2(name, this.selection);
        } else {
            this.collect_2(name, this.selection);
        }
        if ((((((((((((::jcall(this.type_, "equals_1", "VarObjet") && ::jcall(this.p_1(3), "contains_1", ".Variable(")) && !::jcall(this.p_1(3), "startsWith_1", (name + ".")))) || this.platformCollisionSelection) || ::jcall(this.type_, "equals_1", "Raycast")) || ::jcall(this.type_, "equals_1", "RaycastToPosition")) || ::jcall(this.type_, "equals_1", "CollisionPoint")) || ::jcall(this.type_, "equals_1", "PickRandomInstance")) || ::jcall(this.type_, "equals_1", "AjoutHasard")) || ::jcall(this.type_, "startsWith_1", "ObjectStack::Contains")) || ::jcall(this.type_, "equals_1", "ObjectStack::HasOnTop"))) {
        } else if (((this.objectSlot >= 0) && (this.objectSlot < picked.len()))) {
            local layer = picked[this.objectSlot];
            if (((((layer != null) && (this.instanceFilters.len() > 0)) && ::jcall(name, "equals_1", layer.gdObject.name)) && !::jcall(this.selection, "contains_1", layer))) {
                return false;
            }
            if (((layer != null) && ((::jcall(name, "equals_1", layer.gdObject.name) || ::jcall(this.selection, "contains_1", layer))))) {
                this.selection.clear_0();
                this.selection.add_1(layer);
            }
        } else {
            foreach (layer in ::jforeach(picked)) {
                if (((((layer != null) && (this.instanceFilters.len() > 0)) && ::jcall(name, "equals_1", layer.gdObject.name)) && !::jcall(this.selection, "contains_1", layer))) {
                    return false;
                }
                if (((layer != null) && ((::jcall(name, "equals_1", layer.gdObject.name) || ::jcall(this.selection, "contains_1", layer))))) {
                    this.selection.clear_0();
                    this.selection.add_1(layer);
                    break;
                }
            }
        }
        if (((this.createdOrbitTarget && (index < 0)) && (this.selection.size_0() > 1))) {
            this.selection.subList_2(0, ::jint(this.selection.size_0() - 1)).clear_0();
        }
        if ((index >= 0)) {
            if ((index >= this.selection.size_0())) {
                this.selection.clear_0();
            } else {
                local layer = this.selection.get_1(index);
                this.selection.clear_0();
                if ((!sceneIndex || this.state.overPointer_3(layer, this.util.MouseX_0(), this.util.MouseY_0()))) {
                    this.selection.add_1(layer);
                    if (sceneIndex) {
                        foreach (node in ::jforeach(this.instanceFilters)) {
                            this.state.picks_1(node).restrict_1(this.selection);
                        }
                    }
                }
            }
        }
        if (this.behaviorAction) {
            local action = this.behaviorExpressions.get_1(this.type_);
            for (local i = 0; (i < this.selection.size_0()); i++) {
                this.selected = i;
                action.applyTo_3(this, this.selection.get_1(i), this.healthDefaults);
            }
            return true;
        }
        if (this.pairSelection) {
            return this.selectPair_0();
        }
        if (((this.resultNode >= 0) && ((::jcall(this.type_, "equals_1", "Physics2::Collision") || ::jcall(this.type_, "equals_1", "Physics2::CollisionStarted"))))) {
            return this.selectPhysicsPairs_0();
        }
        if (((::jcall(this.type_, "equals_1", "NoneCollide") || ::jcall(this.type_, "equals_1", "AllCollide")) || ((::jcall(this.type_, "equals_1", "CollisionNP") && (this.resultNode >= 0))))) {
            return this.collisionSelection_1(picked);
        }
        if (::jcall(this.type_, "equals_1", "CollisionNP")) {
            return this.colliding_1(picked);
        }
        if ((::jcall(this.type_, "equals_1", "RaycastToPosition") || ::jcall(this.type_, "equals_1", "Raycast"))) {
            if ((this.resultNode >= 0)) {
                this.state.picks_1(this.resultNode).reset_0();
            }
            return this.raycast_1(picked);
        }
        if (((((this.resultNode >= 0) || ::jcall(this.type_, "equals_1", "PickRandomInstance")) || ::jcall(this.type_, "equals_1", "AjoutHasard")) || ::jcall(this.type_, "equals_1", "EstTourne"))) {
            local matches = this.state.picks_1(this.resultNode);
            matches.reset_0();
            if ((::jcall(this.type_, "equals_1", "PickRandomInstance") || ::jcall(this.type_, "equals_1", "AjoutHasard"))) {
                local chosen = matches.choose_2(this.selection, this.state.instanceRandom);
                if ((chosen && !this.inverted)) {
                    matches.restrict_1(this.selection);
                    this.pick_2(picked, this.selection.get_1(0));
                }
                return (this.inverted != chosen);
            }
            if (::jcall(this.type_, "equals_1", "EstTourne")) {
                local targets = ::ArrayList().jinit_ArrayList_0();
                this.collect_2(this.p_1(1), targets);
                return matches.facing_4(this.selection, targets, this.n_1(2), this.inverted);
            }
            local found = false;
            for (this.selected = 0; (this.selected < this.selection.size_0()); this.selected++) {
                local layer = this.selection.get_1(this.selected);
                matches.consider_1(layer);
                if ((!layer.isDestroyed_0() && (this.inverted != this.test_1(layer)))) {
                    matches.include_1(layer);
                    if (!found) {
                        if (::jcall("CollisionPoint", "equals_1", this.type_)) {
                            this.pick_2(picked, layer);
                        }
                        this.pick_2(this.createSource, layer);
                    }
                    found = true;
                }
            }
            return found;
        }
        if (::jcall(this.type_, "equals_1", "PickNearest")) {
            this.state.nearestByNode.remove_1(this.nearestNode);
            if (::jcall(this.selection, "isEmpty_0")) {
                return false;
            }
            local x = this.n_1(1);
            local y = this.n_1(2);
            local nearest = this.selection.get_1(0);
            local best = ::Math.hypot_2(((nearest.gdObject.CenterX_0()).tofloat() - x), ((nearest.gdObject.CenterY_0()).tofloat() - y));
            foreach (candidate in ::jforeach(this.selection)) {
                local distance = ::Math.hypot_2(((candidate.gdObject.CenterX_0()).tofloat() - x), ((candidate.gdObject.CenterY_0()).tofloat() - y));
                if ((this.inverted ? (distance > best) : (distance < best))) {
                    nearest = candidate;
                    best = distance;
                }
            }
            this.pick_2(picked, nearest);
            if ((this.nearestNode >= 0)) {
                this.state.nearestByNode.put_2(this.nearestNode, nearest);
            }
            return true;
        }
        if (((this.nearestNode >= 0) && ::jcall(this.selection, "contains_1", this.state.nearestByNode.get_1(this.nearestNode)))) {
            this.selection.clear_0();
            this.selection.add_1(this.state.nearestByNode.get_1(this.nearestNode));
        }
        if (::jcall(this.type_, "equals_1", "PickedInstancesCount")) {
            return (this.inverted != this.matches_2(this.pickedCount_2(name, this.selection), 1));
        }
        local action = (((((((((::jcall(this.type_, "startsWith_1", "LevelSelector::LevelSelector::") && !::jcall(this.type_, "endsWith_1", "::IsAnyLevelChosen"))) || ((this.orbitDefaults != ::GDInstruction.staticGet_NO_ORBIT()) || ::jcall(this.type_, "equals_1", "ObjectStack::ObjectStack::AddOnTop"))) || (::jcall(this.type_, "equals_1", "ObjectStack::ObjectStack::Remove") || (::jcall(this.type_, "equals_1", "ObjectStack::ObjectStack::Clear") || ::jcall(this.type_, "startsWith_1", "Recolorizer::")))) || ((::jcall(this.type_, "equals_1", "PlayingCard::PlayingCard::SetCardId") || (::jcall(this.type_, "equals_1", "GamepadTester::GamepadTester::SetPlayerId") || ::jcall(this.type_, "equals_1", "CancellableDraggable::CancellableDraggable::CancelLastDragging"))) || ((::jcall(this.type_, "equals_1", "CancellableDraggable::CancellableDraggable::CancelLastDraggingS") || ::jcall(this.type_, "equals_1", "Sticker::Sticker::Unstick")) || (::jcall(this.type_, "equals_1", "ObjectStack::ObjectStack::MoveInto") || ::jcall(this.type_, "equals_1", "ObjectStack::ObjectStack::Shuffle"))))) || (((::jcall(this.type_, "equals_1", "ThreeDFlip::ThreeDFlip::Flip") || (::jcall(this.type_, "equals_1", "Territory::Territory::Initialize") || ::jcall(this.type_, "equals_1", "PathPainter::PathPainter::Abort"))) || ((::jcall(this.type_, "equals_1", "PathPainter::PathPainter::Reset") || ::jcall(this.type_, "equals_1", "PathPainter::PathPainter::DrawPathOnField")) || (::jcall(this.type_, "equals_1", "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked") || ((::jcall(this.type_, "startsWith_1", "Turret::Turret::") && !::jcall(this.type_, "equals_1", "Turret::Turret::IsMoving")))))) || ((::jcall(this.type_, "equals_1", "ThreeDFlip::ThreeDFlip::FlipToSecond") || (((::jcall(this.type_, "startsWith_1", "Flash::Flash") && !::jcall(this.type_, "endsWith_1", "::IsFlashing"))) || ::jcall(this.type_, "equals_1", "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity"))) || ((::jcall(this.type_, "startsWith_1", "VideoAction::") || ::jcall(this.type_, "equals_1", "ObjectSpawner::ObjectSpawner::SetSpawnPeriod")) || (::jcall(this.type_, "equals_1", "ObjectSpawner::ObjectSpawner::SpawnObject") || ((((::jcall(this.type_, "startsWith_1", "MarchingSquares::MarchingSquaresBehavior::") && !::jcall(this.type_, "endsWith_1", "::ContainsPoint")) && !::jcall(this.type_, "endsWith_1", "::CheckFieldValue")) && !::jcall(this.type_, "endsWith_1", "::CheckFillOutside")))))))) || ((((::jcall(this.type_, "startsWith_1", "PrimitiveDrawing::") || (((::jcall(this.type_, "startsWith_1", "Physics2::Add") && ::jcall(this.type_, "contains_1", "Joint"))) || ::jcall(this.type_, "equals_1", "Physics2::SetFixedRotation"))) || (::jcall(this.type_, "equals_1", "Physics2::SetDynamic") || (::jcall(this.type_, "equals_1", "Physics2::ApplyImpulse") || ::jcall(this.type_, "equals_1", "Physics2::ApplyForceTowardPosition")))) || ((::jcall(this.type_, "equals_1", "Physics2::SetStatic") || (::jcall(this.type_, "equals_1", "Physics2::LinearVelocityX") || ::jcall(this.type_, "equals_1", "Physics2::LinearVelocityY"))) || ((::jcall(this.type_, "equals_1", "Physics2::LinearVelocityAngle") || ::jcall(this.type_, "equals_1", "Physics2::LinearDamping")) || (::jcall(this.type_, "equals_1", "Physics2::ApplyForce") || ::jcall(this.type_, "equals_1", "Physics2::ApplyImpulseTowardPosition"))))) || (((::jcall(this.type_, "equals_1", "Physics2::ApplyPolarImpulse") || (::jcall(this.type_, "equals_1", "Physics2::ApplyPolarForce") || ::jcall(this.type_, "equals_1", "Physics2::ApplyTorque"))) || ((::jcall(this.type_, "equals_1", "ModVarObjet") || ::jcall(this.type_, "equals_1", "OpacityCapability::OpacityBehavior::SetValue")) || (::jcall(this.type_, "equals_1", "Player::PlayerBehavior::PutBomb") || ::jcall(this.type_, "equals_1", "Player::PlayerBehavior::AllowToWalkOnBomb")))) || ((::jcall(this.type_, "equals_1", "Player::PlayerBehavior::SeparateFromBomb") || (::jcall(this.type_, "equals_1", "PauseObjectTimer") || ::jcall(this.type_, "equals_1", "UnPauseObjectTimer"))) || ((::jcall(this.type_, "equals_1", "RemoveObjectTimer") || ::jcall(this.type_, "equals_1", "Delete")) || (::jcall(this.type_, "equals_1", "ResetObjectTimer") || ::jcall(this.type_, "equals_1", "SetNumberObjectVariable"))))))) || (((((::jcall(this.type_, "equals_1", "Tween::TweenBehavior::AddObjectPositionTween2") || (::jcall(this.type_, "equals_1", "Tween::TweenBehavior::AddObjectOpacityTween2") || ::jcall(this.type_, "equals_1", "Tween::AddObjectOpacityTween"))) || (::jcall(this.type_, "equals_1", "Tween::AddObjectScaleTween") || (::jcall(this.type_, "equals_1", "Tween::AddObjectAngleTween") || ::jcall(this.type_, "equals_1", "Tween::AddObjectPositionTween")))) || ((::jcall(this.type_, "equals_1", "Tween::AddObjectPositionXTween") || (::jcall(this.type_, "equals_1", "Tween::AddObjectPositionYTween") || ::jcall(this.type_, "equals_1", "Tween::TweenBehavior::AddObjectPositionXTween2"))) || ((::jcall(this.type_, "equals_1", "Tween::TweenBehavior::AddObjectPositionYTween2") || ::jcall(this.type_, "equals_1", "Tween::TweenBehavior::AddObjectScaleTween2")) || (::jcall(this.type_, "equals_1", "SetCenter") || ::jcall(this.type_, "equals_1", "SetCenterX"))))) || (((::jcall(this.type_, "equals_1", "SetCenterY") || (::jcall(this.type_, "equals_1", "FlippableCapability::FlippableBehavior::FlipY") || ::jcall(this.type_, "equals_1", "FlippableCapability::FlippableBehavior::FlipX"))) || ((::jcall(this.type_, "equals_1", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress") || ::jcall(this.type_, "equals_1", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl")) || (::jcall(this.type_, "equals_1", "ActivateBehavior") || ::jcall(this.type_, "startsWith_1", "TopDownMovementBehavior::Simulate")))) || ((::jcall(this.type_, "equals_1", "AdvancedJump::HorizontalDash::SimulateDashKey") || (::jcall(this.type_, "equals_1", "AdvancedJump::DiveDash::SimulateDiveKey") || ::jcall(this.type_, "startsWith_1", "HedgehogPlatformer::HedgehogCharacter::Simulate"))) || ((::jcall(this.type_, "equals_1", "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey") || ::jcall(this.type_, "equals_1", "PlatformBehavior::SimulateLeftKey")) || (::jcall(this.type_, "equals_1", "PlatformBehavior::SimulateRightKey") || ::jcall(this.type_, "equals_1", "PlatformBehavior::SimulateJumpKey")))))) || ((((::jcall(this.type_, "equals_1", "PlatformBehavior::SimulateUpKey") || (::jcall(this.type_, "equals_1", "PlatformBehavior::SimulateDownKey") || ::jcall(this.type_, "equals_1", "PlatformBehavior::SimulateLadderKey"))) || (::jcall(this.type_, "equals_1", "TextContainerCapability::TextContainerBehavior::SetValue") || (::jcall(this.type_, "equals_1", "TextInput::TextInputObject::SetText") || ::jcall(this.type_, "equals_1", "TextInput::TextInputObject::Focus")))) || ((::jcall(this.type_, "equals_1", "TextObject::String") || (::jcall(this.type_, "equals_1", "EnableEffect") || ::jcall(this.type_, "equals_1", "SetEffectStringParameter"))) || ((::jcall(this.type_, "equals_1", "SetEffectDoubleParameter") || ::jcall(this.type_, "equals_1", "SnapToGrid::SnapObjectToVirtualGrid")) || (::jcall(this.type_, "equals_1", "SetStringObjectVariable") || ::jcall(this.type_, "equals_1", "SetBooleanObjectVariable"))))) || (((::jcall(this.type_, "equals_1", "SetObjectVariableAsBoolean") || (::jcall(this.type_, "equals_1", "Sticker::Sticker::Stick") || ::jcall(this.type_, "equals_1", "ToggleObjectVariableAsBoolean"))) || ((::jcall(this.type_, "equals_1", "PushStringToObjectVariable") || ::jcall(this.type_, "equals_1", "PushNumberToObjectVariable")) || (::jcall(this.type_, "equals_1", "ObjectVariableRemoveAt") || ::jcall(this.type_, "equals_1", "PlatformBehavior::SetCanJump")))) || ((::jcall(this.type_, "equals_1", "PlatformBehavior::JumpSpeed") || (::jcall(this.type_, "equals_1", "PlatformBehavior::SimulateControl") || ::jcall(this.type_, "equals_1", "PlatformBehavior::JumpSustainTime"))) || ((::jcall(this.type_, "equals_1", "PlatformBehavior::Gravity") || ::jcall(this.type_, "equals_1", "PlatformBehavior::MaxFallingSpeed")) || (::jcall(this.type_, "equals_1", "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight") || ::jcall(this.type_, "equals_1", "PlatformerTrajectory::PlatformerEvaluator::DrawJump")))))))) || ((((((::jcall(this.type_, "equals_1", "SetX") || (::jcall(this.type_, "equals_1", "SetY") || ::jcall(this.type_, "equals_1", "Show"))) || (::jcall(this.type_, "equals_1", "Hide") || (::jcall(this.type_, "equals_1", "BehaviorRemapper::RemapForPlatformer::SetCustom") || ::jcall(this.type_, "equals_1", "PauseAnimation")))) || ((::jcall(this.type_, "equals_1", "PlayAnimation") || (::jcall(this.type_, "equals_1", "AnimatableCapability::AnimatableBehavior::PauseAnimation") || ::jcall(this.type_, "equals_1", "AnimatableCapability::AnimatableBehavior::PlayAnimation"))) || ((::jcall(this.type_, "equals_1", "BBText::SetWrappingWidth") || ::jcall(this.type_, "equals_1", "BBText::SetColor")) || (::jcall(this.type_, "equals_1", "TextObject::Text::SetFontSize") || ::jcall(this.type_, "equals_1", "TextObject::Scale"))))) || (((::jcall(this.type_, "equals_1", "TextObject::WrappingWidth") || (::jcall(this.type_, "equals_1", "ResourceBar::ResourceBar::SetValue") || ::jcall(this.type_, "equals_1", "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue"))) || ((::jcall(this.type_, "equals_1", "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue") || ::jcall(this.type_, "equals_1", "Tween::StopTween")) || (::jcall(this.type_, "equals_1", "Tween::TweenBehavior::AddObjectVariableTween3") || ::jcall(this.type_, "equals_1", "Tween::TweenBehavior::AddObjectOpacityTween3")))) || ((((::jcall(this.type_, "startsWith_1", "AbilityBar::AbilityBar::") && !::jcall(this.type_, "endsWith_1", "::WasTriggered"))) || (::jcall(this.type_, "equals_1", "ScoreCounter::ScoreCounter::SetScore") || ::jcall(this.type_, "equals_1", "PanelSpriteButton::PanelSpriteButton::SetLabelText"))) || ((::jcall(this.type_, "equals_1", "PanelSpriteButton::PanelSpriteButton::SetOpacity") || ::jcall(this.type_, "equals_1", "PanelSpriteButton::PanelSpriteButton::Activate")) || (::jcall(this.type_, "equals_1", "TopDownMovementBehavior::MaxSpeed") || ::jcall(this.type_, "equals_1", "TopDownMovementBehavior::Deceleration")))))) || ((((::jcall(this.type_, "startsWith_1", "TileMap::Set") || (::jcall(this.type_, "equals_1", "TopDownMovementBehavior::IgnoreDefaultControls") || ::jcall(this.type_, "equals_1", "ChangeLayer"))) || (::jcall(this.type_, "equals_1", "ChangeScaleWidth") || (::jcall(this.type_, "equals_1", "ChangeScaleHeight") || ::jcall(this.type_, "equals_1", "SetXY")))) || ((::jcall(this.type_, "equals_1", "MettreXY") || (::jcall(this.type_, "equals_1", "MettreX") || ::jcall(this.type_, "equals_1", "MettreY"))) || ((::jcall(this.type_, "equals_1", "Health::Health::Hit") || ::jcall(this.type_, "equals_1", "Health::Health::SetHealth")) || (::jcall(this.type_, "equals_1", "MagneticEffect::MagneticEffect::Attraction") || ::jcall(this.type_, "equals_1", "MagneticEffect::MagneticEffect::StopAttraction"))))) || (((((::jcall(this.type_, "startsWith_1", "RectangleMovement::RectangleMovement::") && !::jcall(this.type_, "contains_1", "::Is"))) || (::jcall(this.type_, "equals_1", "CurvedMovement::SpeedPathMovement::SetPath") || ::jcall(this.type_, "equals_1", "CurvedMovement::SpeedPathMovement::SetPositionOnPath"))) || ((::jcall(this.type_, "equals_1", "CurvedMovement::SpeedPathMovement::AccelarateAt") || ::jcall(this.type_, "equals_1", "AddForceVers")) || (::jcall(this.type_, "equals_1", "AddForceTowardObject") || ::jcall(this.type_, "equals_1", "PutAroundPosition")))) || ((::jcall(this.type_, "equals_1", "PutAroundObject") || (::jcall(this.type_, "equals_1", "AddForceAL") || ::jcall(this.type_, "equals_1", "AddForceXY"))) || ((::jcall(this.type_, "equals_1", "ChangeScale") || ::jcall(this.type_, "equals_1", "ChangePlan")) || (::jcall(this.type_, "equals_1", "SetZOrder") || ::jcall(this.type_, "equals_1", "AnimatableCapability::AnimatableBehavior::SetSpeedScale"))))))) || (((((::jcall(this.type_, "equals_1", "SpineObject::SpineObject::SetAnimation") || (::jcall(this.type_, "equals_1", "ChangeAnimationSpeedScale") || ::jcall(this.type_, "equals_1", "PlatformBehavior::MaxSpeed"))) || (::jcall(this.type_, "equals_1", "FlipX") || (::jcall(this.type_, "equals_1", "AnimatableCapability::AnimatableBehavior::SetName") || ::jcall(this.type_, "startsWith_1", "Bounce::Bounce::BounceOff")))) || ((::jcall(this.type_, "equals_1", "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked") || (::jcall(this.type_, "equals_1", "DraggablePhysics::DraggablePhysics::SetMaxForce") || ::jcall(this.type_, "equals_1", "DraggablePhysics::DraggablePhysics::SetMouseButton"))) || ((::jcall(this.type_, "equals_1", "DraggablePhysics::DraggablePhysics::SetFrequency") || ::jcall(this.type_, "equals_1", "DraggablePhysics::DraggablePhysics::SetDamping")) || (::jcall(this.type_, "equals_1", "DraggablePhysics::DraggablePhysics::ReleaseDrag") || ::jcall(this.type_, "equals_1", "PanelSpriteSlider::PanelSpriteSlider::SetValue"))))) || (((::jcall(this.type_, "equals_1", "PanelSpriteSlider::PanelSpriteSlider::Activate") || (::jcall(this.type_, "equals_1", "ScalableCapability::ScalableBehavior::SetX") || ::jcall(this.type_, "equals_1", "ScalableCapability::ScalableBehavior::SetY"))) || ((::jcall(this.type_, "equals_1", "ResizableCapability::ResizableBehavior::SetWidth") || ::jcall(this.type_, "equals_1", "ResizableCapability::ResizableBehavior::SetHeight")) || (::jcall(this.type_, "equals_1", "FaceForward::FaceForward::SetRotationSpeed") || ::jcall(this.type_, "equals_1", "Checkbox::Checkbox::SetChecked")))) || ((::jcall(this.type_, "equals_1", "DraggableSliderControl::DraggableSliderControl::SetValue") || (::jcall(this.type_, "equals_1", "DraggableSliderControl::DraggableSliderControl::SetValueMax") || ::jcall(this.type_, "equals_1", "BitmapText::SetTint"))) || ((::jcall(this.type_, "equals_1", "BitmapText::BitmapTextObject::SetText") || ::jcall(this.type_, "equals_1", "BitmapText::BitmapTextObject::SetOpacity")) || (::jcall(this.type_, "equals_1", "ScalableCapability::ScalableBehavior::SetValue") || ::jcall(this.type_, "equals_1", "ChangeColor")))))) || ((((::jcall(this.type_, "equals_1", "Opacity") || (::jcall(this.type_, "equals_1", "Rotate") || ::jcall(this.type_, "equals_1", "RotateTowardPosition"))) || (::jcall(this.type_, "equals_1", "TourneVersPos") || (::jcall(this.type_, "equals_1", "TourneVers") || ::jcall(this.type_, "equals_1", "MultitouchJoystick::MultitouchJoystick::ActivateJoystick")))) || ((::jcall(this.type_, "equals_1", "RotateTowardAngle") || (::jcall(this.type_, "equals_1", "TiledUnitsBar::TiledUnitsBar::SetValue") || ::jcall(this.type_, "equals_1", "TiledSpriteObject::Width"))) || ((::jcall(this.type_, "equals_1", "TiledSpriteObject::SetOpacity") || ::jcall(this.type_, "equals_1", "TiledSpriteObject::XOffset")) || (::jcall(this.type_, "equals_1", "TiledSpriteObject::YOffset") || ::jcall(this.type_, "equals_1", "SeparateFromObjects"))))) || (((::jcall(this.type_, "equals_1", "AddForceTowardPosition") || (::jcall(this.type_, "equals_1", "PathfindingBehavior::MaxSpeed") || ::jcall(this.type_, "equals_1", "PathfindingBehavior::SetDestination"))) || ((::jcall(this.type_, "equals_1", "NavMeshPathfinding::MoveTo") || ::jcall(this.type_, "equals_1", "CharacterMovement::ChooseAnimationDirection")) || (::jcall(this.type_, "equals_1", "DrawPathfinding::DrawPathfinding::DrawPathfinding") || ::jcall(this.type_, "equals_1", "SetAngle")))) || ((::jcall(this.type_, "equals_1", "ChangeDirection") || (::jcall(this.type_, "equals_1", "Arreter") || ::jcall(this.type_, "equals_1", "ClearForces"))) || ((::jcall(this.type_, "equals_1", "ChangeSprite") || ::jcall(this.type_, "equals_1", "ChangeAnimation")) || (::jcall(this.type_, "equals_1", "SetAnimationName") || ::jcall(this.type_, "equals_1", "AnimatableCapability::AnimatableBehavior::SetIndex")))))))));
        local end = this.selection.size_0();
        for (this.selected = 0; (this.selected < end); this.selected++) {
            local layer = this.selection.get_1(this.selected);
            if (action) {
                if ((!::jcall(this.buttonFilter, "isEmpty_0") && (this.buttonInverted == this.buttonMatches_2(layer, this.buttonFilter)))) {
                    continue;
                }
                if (((this.matchesNumbers_1(layer.gdObject) && this.matchesStrings_1(layer.gdObject)) && this.matchesCaptions_1(layer))) {
                    this.change_1(layer);
                }
            } else if ((this.pointerFilter && !this.state.overPointer_3(layer, this.util.MouseX_0(), this.util.MouseY_0()))) {
                continue;
            } else if ((this.inverted != this.test_1(layer))) {
                this.pick_2(picked, layer);
                return true;
            }
        }
        return action;
    }
    

    function test_1(layer) {
        if (::jcall("GamepadTester::GamepadTester::PlayerId", "equals_1", this.type_)) {
            return ((layer.gamepadTester.len() > 0) && this.matches_2(layer.gamepadTester[0].player, 1));
        }
        if (::jcall("ResizableCapability::ResizableBehavior::Width", "equals_1", this.type_)) {
            return this.matches_2(((layer.strokeSurface == ::GDStrokeSurface.staticGet_EMPTY()) ? layer.gdObject.width : layer.strokeSurface.width_0()), 2);
        }
        if (::jcall("ResizableCapability::ResizableBehavior::Height", "equals_1", this.type_)) {
            return this.matches_2(((layer.strokeSurface == ::GDStrokeSurface.staticGet_EMPTY()) ? layer.gdObject.height : layer.strokeSurface.height_0()), 2);
        }
        if (::jcall(this.type_, "startsWith_1", "PathPainter::PathPainter::")) {
            if (!this.state.fieldPaths.containsKey_1(layer)) {
                return false;
            }
            local path = this.state.fieldPaths.get_1(layer);
            local x = this.number_1("CursorX()");
            local y = this.number_1("CursorY()");
            if (path.step_4(this.state.frameIndex_0(), this.state.pointerDown_1("Left"), x, y)) {
                path.display_3(layer, x, y);
            }
            if (::jcall(this.type_, "endsWith_1", "::HasIntersectionWithBall")) {
                local fields = ::ArrayList().jinit_ArrayList_0();
                this.collect_2(this.p_1(2), fields);
                foreach (field in ::jforeach(fields)) {
                    if ((!field.isDestroyed_0() && path.intersects_3(field.field, x, y))) {
                        return true;
                    }
                }
                return false;
            }
            return path.condition_1(this.type_);
        }
        local anyType = layer.gdObject;
        if (::jcall(this.type_, "startsWith_1", "PlayingCard::PlayingCard::Check")) {
            return this.checkCard_4(layer, this.type_, this.p_1(1), this.p_1(2));
        }
        if (::jcall("ObjectStack::ObjectStack::CheckHeight", "equals_1", this.type_)) {
            return ((this.state.stack_1(layer).size_0()).tofloat() == this.n_1(2));
        }
        if (::jcall("MarchingSquares::MarchingSquaresBehavior::ContainsPoint", "equals_1", this.type_)) {
            return ::jcall(layer.field, "contains_2", this.n_1(2), this.n_1(3));
        }
        if (::jcall("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue", "equals_1", this.type_)) {
            return (layer.field.valueAt_2(this.n_1(2), this.n_1(3)) > this.n_1(4));
        }
        if (::jcall("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside", "equals_1", this.type_)) {
            return (layer.field.fillOutside_0() == this.copySetting_1(2));
        }
        if (::jcall("ToggleSwitch::ToggleSwitch::IsChecked", "equals_1", this.type_)) {
            return layer.control_0().checked_0();
        }
        if (::jcall("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled", "equals_1", this.type_)) {
            return this.state.justSwitched_2(layer, this.state.checked_1(layer));
        }
        if (::jcall("PanelSpriteButton::PanelSpriteButton::IsActivated", "equals_1", this.type_)) {
            return this.state.enabled_2(layer, "ButtonFSM");
        }
        if ((((::jcall(this.type_, "startsWith_1", "ButtonStates::ButtonFSM::") || ::jcall(this.type_, "startsWith_1", "PanelSpriteButton::PanelSpriteButton::"))) && (((((::jcall(this.type_, "endsWith_1", "::IsIdle") || ::jcall(this.type_, "endsWith_1", "::IsClicked")) || ::jcall(this.type_, "endsWith_1", "::IsPressed")) || ::jcall(this.type_, "endsWith_1", "::IsPressedOutside")) || ::jcall(this.type_, "endsWith_1", "::IsHovered"))))) {
            local buttonBehavior = (::jcall(this.type_, "startsWith_1", "PanelSpriteButton::") ? "ButtonFSM" : this.p_1(1));
            return (this.state.enabled_2(layer, buttonBehavior) && this.buttonMatches_2(layer, this.type_));
        }
        if (::jcall(this.type_, "equals_1", "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned")) {
            return this.state.spawner_1(layer).spawned;
        }
        if (::jcall("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked", "equals_1", this.type_)) {
            return this.state.checked_1(layer);
        }
        if (::jcall("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked", "equals_1", this.type_)) {
            return this.state.justSwitched_2(layer, true);
        }
        if (::jcall("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked", "equals_1", this.type_)) {
            return this.state.justSwitched_2(layer, false);
        }
        if (::jcall("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered", "equals_1", this.type_)) {
            return (layer.isVisible_0() && this.state.hovered_3(layer, this.util.MouseX_0(), this.util.MouseY_0()));
        }
        if (::jcall("DraggablePhysics::DraggablePhysics::IsBeingDragged", "equals_1", this.type_)) {
            return this.state.physics_0().dragging_1(layer);
        }
        if ((::jcall("MultitouchJoystick::MultitouchJoystick::IsPressed", "equals_1", this.type_) || ::jcall("MultitouchJoystick::MultitouchButton::IsPressed", "equals_1", this.type_))) {
            return this.state.pressing_1(layer);
        }
        if (::jcall("MultitouchJoystick::MultitouchButton::IsReleased", "equals_1", this.type_)) {
            return this.state.clicked_1(layer);
        }
        if (::jcall("ObjectStack::ObjectStack::Height", "equals_1", this.type_)) {
            return this.matches_2(this.state.stack_1(layer).size_0(), 2);
        }
        if (::jcall("ObjectStack::ObjectStack::IsEmpty", "equals_1", this.type_)) {
            return ::jcall(this.state.stack_1(layer), "isEmpty_0");
        }
        if ((((::jcall("ObjectStack::Contains", "equals_1", this.type_) || ::jcall("ObjectStack::ContainsAt", "equals_1", this.type_)) || ::jcall("ObjectStack::HasOnTop", "equals_1", this.type_)) || ::jcall("ObjectStack::ContainsBetween", "equals_1", this.type_))) {
            local owners = ::ArrayList().jinit_ArrayList_0();
            this.collect_2(this.p_1(1), owners);
            foreach (candidate in ::jforeach(this.context)) {
                if (((candidate != null) && ::jcall(owners, "contains_1", candidate))) {
                    owners.clear_0();
                    owners.add_1(candidate);
                    break;
                }
            }
            local interval = ::jcall(this.type_, "equals_1", "ObjectStack::ContainsBetween");
            local at = ::jcall(this.type_, "equals_1", "ObjectStack::ContainsAt");
            local low = ((interval || at) ? ::jd2i(this.n_1(4)) : 0);
            local high = (interval ? ::jd2i(this.n_1(5)) : (at ? low : ::Integer.staticGet_MAX_VALUE()));
            foreach (owner in ::jforeach(owners)) {
                local stack = this.state.stack_1(owner);
                local position = ::jcall(stack, "indexOf_1", layer);
                if ((position < 0)) {
                    continue;
                }
                if (::jcall(this.type_, "equals_1", "ObjectStack::HasOnTop")) {
                    if ((position == ::jint(stack.size_0() - 1))) {
                        return true;
                    }
                } else if (((position >= low) && (position <= high))) {
                    return true;
                }
            }
            return false;
        }
        if (::jcall("ThreeDFlip::ThreeDFlip::IsFlipped", "equals_1", this.type_)) {
            return this.state.flipped_1(layer);
        }
        if (::jcall("AdvancedJump::AdvancedJump::CanCoyoteJump", "equals_1", this.type_)) {
            return this.state.platforms.canCoyoteJump_1(layer);
        }
        if (::jcall("AbilityBar::AbilityBar::WasTriggered", "equals_1", this.type_)) {
            return layer.abilities.triggered_1(this.s_1(1));
        }
        if (::jcall("ScoreCounter::ScoreCounter::Score", "equals_1", this.type_)) {
            return this.matches_2(layer.score_0(), 1);
        }
        if (::jcall(this.type_, "equals_1", "Swipe::Swipe::IsDone")) {
            local gesture = this.state.objectSwipe;
            gesture.enabled = true;
            return (((gesture.endFrame == this.state.frameIndex_0()) && ((gesture.end - gesture.start) <= (this.swipeSeconds * 1000.0))) && (gesture.measure_1("Length") >= this.swipeDistance));
        }
        if ((::jcall("DraggableSliderControl::DraggableSliderControl::IsBeingDragged", "equals_1", this.type_) && this.state.hasViewControl_1(layer))) {
            return this.state.draggingControl_1(layer);
        }
        if (::jcall(this.type_, "startsWith_1", "RectangleMovement::RectangleMovement::Is")) {
            return layer.rectanglePath.matches_1(::jcall(this.type_, "substring_1", ::jint(::jcall(this.type_, "lastIndexOf_1", ':') + 1)));
        }
        if ((::jcall(this.type_, "startsWith_1", "Flash::Flash") && ::jcall(this.type_, "endsWith_1", "::IsFlashing"))) {
            local kind = ::jcall(this.type_, "substring_2", 7, ::jcall(this.type_, "lastIndexOf_1", "::"));
            return this.state.flash_4(layer, this.p_1(1), kind, 0.1).running_0();
        }
        if (::jcall(this.type_, "equals_1", "CurvedMovement::SpeedPathMovement::Speed")) {
            return this.matches_2(this.state.curves.speed_1(layer), 2);
        }
        if (::jcall(this.type_, "equals_1", "Player::PlayerBehavior::CanPutBomb")) {
            return this.canPutBomb_1(layer);
        }
        if (this.behaviorExpressions.containsKey_1(this.type_)) {
            local node = this.behaviorExpressions.get_1(this.type_);
            local args = ::jnewarray(::jint(this.parameters.len() + 1), null);
            args[1] = layer;
            args[2] = this.p_1(1);
            local others = ::ArrayList().jinit_ArrayList_0();
            for (local p = 2; (p < this.parameters.len()); p++) {
                this.collect_2(this.p_1(p), others);
                args[::jint(p + 1)] = (::jcall(others, "isEmpty_0") ? this.s_1(p) : others.get_1(0));
            }
            node.processExtensionParams_4(args, ::jnewarray(args.len(), 0), ::jnewarray(args.len(), 0), ::jnewarray(args.len(), 0.0));
            local result = node.getReturnValue_0();
            if ((::jinstanceof(result, "String") && (this.parameters.len() >= 4))) {
                return ::GDInstructionOperands.compare_3(::jcall((result), "compareTo_1", this.s_1(3)), this.p_1(2), 0);
            }
            if (((::jinstanceof(result, "Number") && (this.parameters.len() >= 4)) && ((((::jcall("=", "equals_1", this.p_1(2)) || ::jcall("!=", "equals_1", this.p_1(2))) || ::jcall(this.p_1(2), "startsWith_1", "<")) || ::jcall(this.p_1(2), "startsWith_1", ">"))))) {
                return this.matches_2(::jcall((result), "doubleValue_0"), 2);
            }
            return ::jcall(true, "equals_1", result);
        }
        switch (this.type_) {
        case "Tween::Exists":
        case "Tween::HasFinished":
                return this.state.tweens.finished_2(layer, this.s_1(2));
        case "Tween::IsPlaying":
                return this.state.tweens.playing_2(layer, this.s_1(2));
        case "CompareObjectTimer":
                return this.matches_2(this.state.objectSeconds_2(layer, this.s_1(1)), 2);
        case "AnimatableCapability::AnimatableBehavior::Index":
                return this.matches_2(anyType.animation, 2);
        case "OpacityCapability::OpacityBehavior::Value":
                return this.matches_2(anyType.opacity, 2);
        case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way":
        case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way":
                if ((!(::jinstanceof(anyType, "SoftJoystickInterface")) || !this.state.pointerDown_0())) {
                    return false;
                }
                local stick = anyType;
                if (!this.state.hasPointer_1(stick.getId_0())) {
                    return false;
                }
                local stickX = stick.StickForceX_0();
                local stickY = stick.StickForceY_0();
                if ((::Math.max_2(::Math.abs_1(stickX), ::Math.abs_1(stickY)) < 0.1)) {
                    return false;
                }
                if (::jcall(this.type_, "endsWith_1", "8Way")) {
                    local vertical = ((::Math.abs_1(stickY) > (0.4142 * ::Math.abs_1(stickX))) ? (((stickY < 0.0) ? "Down" : "Up")) : "");
                    local horizontal = ((::Math.abs_1(stickX) > (0.4142 * ::Math.abs_1(stickY))) ? (((stickX < 0.0) ? "Left" : "Right")) : "");
                    return ::jcall(((vertical + horizontal)), "equalsIgnoreCase_1", this.s_1(1));
                }
                local pushed = ((::Math.abs_1(stickX) > ::Math.abs_1(stickY)) ? (((stickX < 0.0) ? "Left" : "Right")) : (((stickY < 0.0) ? "Down" : "Up")));
                return ::jcall(pushed, "equalsIgnoreCase_1", this.s_1(1));
        case "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround":
                return this.state.topDown.movingAround_3(layer, this.n_1(2), this.n_1(3));
        case "TopDownMovementBehavior::IsMoving":
                return ((this.state.topDown.moving_1(layer) || (layer.getVelocityProperties_0().getVelocityXBasicDecimalP_0().getUnscaled_0() != 0)) || (layer.getVelocityProperties_0().getVelocityYBasicDecimalP_0().getUnscaled_0() != 0));
        case "Distance":
                local distanceTargets = ::ArrayList().jinit_ArrayList_0();
                this.collect_2(this.p_1(1), distanceTargets);
                local limit = this.n_1(2);
                foreach (otherLayer in ::jforeach(distanceTargets)) {
                    if ((((layer != otherLayer) && !otherLayer.isDestroyed_0()) && (::Math.hypot_2(::jint(otherLayer.gdObject.CenterX_0() - anyType.CenterX_0()), ::jint(otherLayer.gdObject.CenterY_0() - anyType.CenterY_0())) < limit))) {
                        return true;
                    }
                }
                return false;
        case "ZOrder":
        case "Plan":
                return this.matches_2(::jint(anyType.zOrder - anyType.placementDepthBase), 1);
        case "TileMap::TilemapJsonFile":
                return ::jcall(layer.tiledScene.file, "equals_1", this.p_1(1));
        case "TileMap::DisplayMode":
                return ::jcall(layer.tiledScene.mode, "equals_1", this.s_1(1));
        case "TileMap::LayerIndex":
                return this.matches_2(layer.tiledScene.index, 1);
        case "Sprite":
                return this.matches_2(layer.getIndexedAnimationInterface_0().getFrame_0(), 1);
        case "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround":
                return this.state.paths.movingAround_3(layer, this.n_1(2), this.n_1(3));
        case "PathfindingBehavior::Speed":
                return this.matches_2(this.state.paths.speed_1(layer), 2);
        case "BehaviorActivated":
                return this.state.enabled_2(layer, this.p_1(1));
        case "CharacterMovement::IsMoving":
                return (this.state.topDown.moving_1(layer) || (this.state.enabled_2(layer, this.p_1(2)) && (this.state.navigation.distanceSquared_1(layer) > 9)));
        case "NavMeshPathfinding::DestinationReached":
                return this.state.navigation.reached_1(layer);
        case "NavMeshPathfinding::PathFound":
                return this.state.navigation.found_1(layer);
        case "Physics2::IsSleeping":
                return this.state.physics_0().sleeping_1(layer);
        case "Physics2::JointFirstObject":
                return this.state.physics_0().firstJointBody_2(layer, ::jd2i(this.n_1(2)));
        case "PathfindingBehavior::PathFound":
                return this.state.paths.found_1(layer);
        case "ScalableCapability::ScalableBehavior::X":
                return this.matches_2(anyType.scaleX, 2);
        case "ScalableCapability::ScalableBehavior::Y":
                return this.matches_2(anyType.scaleY, 2);
        case "ResizableCapability::ResizableBehavior::Width":
                return this.matches_2(anyType.width, 2);
        case "ResizableCapability::ResizableBehavior::Height":
                return this.matches_2(anyType.height, 2);
        case "ScaleWidth":
                return this.matches_2(anyType.scaleX, 1);
        case "BBText::IsWrappingWidth":
                return this.matches_2(layer.textStyle_0().wrap, 1);
        case "Video::ToggleRequested":
                {
                    if (!this.state.overPointer_3(layer, this.util.MouseX_0(), this.util.MouseY_0())) {
                        return anyType.video.toggleRequested_1(false);
                    }
                    if (this.state.held_1("Space")) {
                        return anyType.video.toggleRequested_1(true);
                    }
                    if (!this.state.pointerReleased_1("Left")) {
                        return anyType.video.toggleRequested_1(false);
                    }
                    local videoControls = ::ArrayList().jinit_ArrayList_0();
                    this.collect_2(this.p_1(1), videoControls);
                    foreach (button in ::jforeach(videoControls)) {
                        if (this.state.clicked_1(button)) {
                            return anyType.video.toggleRequested_1(true);
                        }
                    }
                    this.collect_2(this.p_1(2), videoControls);
                    foreach (control in ::jforeach(videoControls)) {
                        if (this.state.clicked_1(control)) {
                            return anyType.video.toggleRequested_1(false);
                        }
                    }
                    return anyType.video.toggleRequested_1(this.state.clicked_1(layer));
                }
        case "Video::WasPlaying":
                return anyType.video.wasPlaying_0();
        case "Video::WasPaused":
                return !anyType.video.wasPlaying_0();
        case "Video::Play":
                return anyType.video.playing_0();
        case "Video::Pause":
                return !anyType.video.playing_0();
        case "Video::Mute":
                return anyType.video.muted_0();
        case "Video::Loop":
                return anyType.video.looping_0();
        case "Video::Volume":
                return this.matches_2(anyType.video.volume_0(), 1);
        case "Video::CurrentTime":
                return this.matches_2(anyType.video.time_0(), 1);
        case "Opacity":
        case "CompareOpacity":
        case "TextObject::Opacity":
                return this.matches_2(anyType.opacity, 1);
        case "PosX":
                return this.matches_2(anyType.X_0(), 1);
        case "PosY":
                return this.matches_2(anyType.Y_0(), 1);
        case "ObjectVariableChildCount":
                return this.matches_2(this.variables.count_2(anyType, this.structurePath_1(this.p_1(1))), 2);
        case "BooleanObjectVariable":
                local booleanPath = (::jcall(this.p_1(1), "contains_1", "[") ? this.structurePath_1(this.p_1(1)) : this.p_1(1));
                return (((this.variables.has_2(anyType, booleanPath) && ::jcall(true, "equals_1", this.variables.get_2(anyType, booleanPath)))) == ::Boolean.parseBoolean_1(this.p_1(2)));
        case "ObjectVariableAsBoolean":
                return (::jcall(true, "equals_1", this.variables.get_2(anyType, this.p_1(1))) == ::Boolean.parseBoolean_1(this.p_1(2)));
        case "TextInput::TextInputObject::IsInputSubmitted":
                return this.isSubmitted_1(layer);
        case "TextInput::TextInputObject::Focused":
                return layer.getDimensionalBehavior_0().getAnimationBehavior_0().hasFocus_0();
        case "CompareObjectText":
        case "TextInput::TextInputObject::Text":
                return ::GDInstructionOperands.compare_3(::jcall(layer.Text_0(), "compareTo_1", this.s_1(2)), this.p_1(1), 0);
        case "TextContainerCapability::TextContainerBehavior::Value":
                return ::GDInstructionOperands.compare_3(::jcall(layer.Text_0(), "compareTo_1", this.s_1(3)), this.p_1(2), 0);
        case "VarObjet":
                if ((::jcall(this.p_1(3), "contains_1", ".Variable(") || ::jinstanceof(this.variables.get_2(anyType, this.p_1(1)), "String"))) {
                    return this.matches_2(this.numericVariable_2(anyType, this.p_1(1)), 2);
                }
        case "NumberObjectVariable":
                local objectNumber = this.variables.get_2(anyType, this.p_1(1));
                return this.matches_2((::jinstanceof(objectNumber, "Number") ? ::jcall((objectNumber), "doubleValue_0") : 0), 2);
        case "StringObjectVariable":
                local value = (this.variables.has_2(anyType, this.p_1(1)) ? ::jcall(this.variables.get_2(anyType, this.p_1(1)), "toString_0") : "");
                return ::GDInstructionOperands.compare_3(::jcall(value, "compareTo_1", this.s_1(3)), this.p_1(2), 0);
        case "IsEffectEnabled":
                local effect = this.s_1(1);
                return (anyType.hasEffect_1(effect) && !::jcall("false", "equals_1", this.state.effects_1(layer).get_1(effect)));
        case "Checkbox::Checkbox::IsChecked":
                return layer.control_0().checked_0();
        case "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged":
                return (this.state.enabled_2(layer, "PanelSpriteSlider") && this.state.pressing_1(layer));
        case "LevelSelector::LevelSelector::IsAnyLevelChosen":
                return (layer.selector.chosen > 0);
        case "TopDownMovementBehavior::XVelocity":
                return this.matches_2(this.state.topDown.velocity_2(layer, true), 2);
        case "TopDownMovementBehavior::YVelocity":
                return this.matches_2(this.state.topDown.velocity_2(layer, false), 2);
        case "Visible":
                return layer.isVisible_0();
        case "Invisible":
                return !layer.isVisible_0();
        case "Arret":
                return (((layer.getVelocityProperties_0().getVelocityXBasicDecimalP_0().getUnscaled_0() == 0) && (layer.getVelocityProperties_0().getVelocityYBasicDecimalP_0().getUnscaled_0() == 0)) && (layer.getVelocityProperties_0().getVelocityZBasicDecimalP_0().getUnscaled_0() == 0));
        case "Animation":
                return this.matches_2(anyType.animation, 1);
        case "PlatformBehavior::CanJump":
                return this.state.platforms.canJump_1(layer);
        case "PlatformBehavior::IsJumping":
                return this.state.platforms.jumping_1(layer);
        case "Turret::Turret::IsMoving":
                return layer.gdObject.turret_1(this.p_1(1)).moving_0();
        case "PlatformBehavior::IsMoving":
                return this.state.platforms.moving_1(layer);
        case "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle":
                return this.state.platforms.movingEvenALittle_1(layer);
        case "PlatformBehavior::IsFalling":
                return this.state.platforms.falling_1(layer);
        case "PlatformBehavior::IsOnLadder":
                return this.state.platforms.onLadder_1(layer);
        case "PlatformBehavior::IsOnFloor":
                return this.state.platforms.grounded_1(layer);
        case "PanelSpriteButton::PanelSpriteButton::IsClicked":
        case "ButtonStates::ButtonFSM::IsClicked":
                return this.state.clicked_1(layer);
        case "ObjectTimerPaused":
                return this.state.objectTimerPaused_2(layer, this.s_1(1));
        case "ObjectTimer":
                return this.state.objectTimerReached_3(layer, this.s_1(1), this.n_1(2));
        case "ButtonStates::ButtonFSM::IsHovered":
                return this.state.hovered_3(layer, this.util.MouseX_0(), this.util.MouseY_0());
        case "PanelSpriteButton::PanelSpriteButton::IsPressed":
        case "ButtonStates::ButtonFSM::IsPressed":
                return this.state.pressing_1(layer);
        case "FlippableCapability::FlippableBehavior::FlippedX":
                return (anyType.scaleX < 0.0);
        case "FlippableCapability::FlippableBehavior::FlippedY":
                return (anyType.scaleY < 0.0);
        case "HasNoForces":
                return (((this.state.eventForces.speed_1(layer) == 0.0) && (layer.isMovingX_0() == 0)) && (layer.isMovingY_0() == 0));
        case "DraggableBehavior::Dragged":
                return this.state.dragging_2(layer, this.p_1(1));
        case "CancellableDraggable::CancellableDraggable::DraggingIsCancelled":
                return this.state.dragCancelled_1(layer);
        case "DraggableBehavior::Dropped":
                return this.state.dropped_1(layer);
        case "Physics2::IsStatic":
                return this.state.physics_0().stationary_1(layer);
        case "Physics2::LinearVelocityLength":
                return this.matches_2(::Math.hypot_2(this.state.physics_0().velocity_2(layer, true), this.state.physics_0().velocity_2(layer, false)), 2);
        case "Physics2::CollisionStarted":
        case "Physics2::Collision":
                local colliders = ::ArrayList().jinit_ArrayList_0();
                this.collect_2(this.p_1(2), colliders);
                return this.state.physics_0().touching_3(layer, colliders, ::jcall("Physics2::CollisionStarted", "equals_1", this.type_));
        case "CollisionPoint":
                return ::jcall(this.state.platforms, "contains_3", layer, ::jint(::Math.round_1((this.n_1(1) + (this.originX * ::Math.abs_1(anyType.scaleX))))), ::jint(::Math.round_1((this.n_1(2) + (this.originY * ::Math.abs_1(anyType.scaleY))))));
        case "SpineObject::SpineObject::Animation":
                return ::GDInstructionOperands.compare_3(anyType.animationMixingDuration, this.p_1(1), ::jtofloat(this.n_1(2)));
        case "AnimatableCapability::AnimatableBehavior::Name":
                return ::GDInstructionOperands.compare_3(::jcall(anyType.getAnimationFromIndex_1(anyType.animation), "compareTo_1", this.s_1(3)), this.p_1(2), 0);
        case "AnimationName":
                return ::jcall(this.s_1(1), "equals_1", anyType.getAnimationFromIndex_1(anyType.animation));
        case "SourisSurObjet":
        case "IsCursorOnObject":
                return this.state.hovered_3(layer, this.util.MouseX_0(), this.util.MouseY_0());
        case "AnimatableCapability::AnimatableBehavior::HasAnimationEnded":
                return (layer.singleFrameEnded_0() || layer.hasAnimationEnded_0());
        case "AnimationEnded":
        case "AnimationEnded2":
                return layer.hasAnimationEnded_0();
        case "AngleOfDisplacement":
        case "IsTotalForceAngleAround":
                local vx = layer.getVelocityProperties_0().getVelocityXBasicDecimalP_0().getUnscaled_0();
                local vy = layer.getVelocityProperties_0().getVelocityYBasicDecimalP_0().getUnscaled_0();
                local angle = ((this.state.eventForces.speed_1(layer) > 0.0) ? this.state.eventForces.angle_1(layer) : ::Math.toDegrees_1(::Math.atan2_2(vy, vx)));
                if (::jcall("AngleOfDisplacement", "equals_1", this.type_)) {
                    return (::Math.abs_1((this.n_1(1) - (((angle < 0.0) ? (angle + 360.0) : angle)))) < (this.n_1(2) / (2.0).tofloat()));
                }
                return ::GDInstruction.around_3(angle, this.n_1(1), this.n_1(2));
        default:
                return this.matches_2(::GDInstructionOperands.property_2(anyType, this.type_), 1);
        }
    }
    

    function around_3(angle, target, tolerance) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        return (::Math.abs_1(::Math.IEEEremainder_2((angle - target), 360)) <= tolerance);
    }
    

    function centerPosition_3(position, size, op) {
        local center = ((position).tofloat() + ((size).tofloat() * 0.5));
        local value = this.n_1(::jint(op + 1));
        switch (this.p_1(op)) {
        case "+":
                return ::jint(position + ::jd2i(value));
        case "-":
                return ::jint(position - ::jd2i(value));
        case "*":
                return ::jd2i((((center * value) - ((size).tofloat() * 0.5))));
        case "/":
                return ((value == 0.0) ? position : ::jd2i((((value != 0 ? center / value : ::jfdiv(center, value)) - ((size).tofloat() * 0.5)))));
        default:
                return ::jd2i(((value - ((size).tofloat() * 0.5))));
        }
    }
    

    function reflect_1(factory) {
        this.collect_2(this.p_1(5), this.selection);
        if (::jcall(this.selection, "isEmpty_0")) {
            return false;
        }
        local surface = this.selection.get_1(0).getYP_0();
        this.collect_2(this.p_1(2), this.selection);
        for (this.selected = 0; (this.selected < this.selection.size_0()); this.selected++) {
            local source = this.selection.get_1(this.selected);
            if (source.isDestroyed_0()) {
                continue;
            }
            if (!this.state.reflections.containsKey_1(source)) {
                this.state.reflections.put_2(source, ::HashMap().jinit_HashMap_0());
            }
            local copies = this.state.reflections.get_1(source);
            local target = this.p_1(1);
            local x = source.getXP_0();
            local y = ::jint(::jint(::jint(::jint(2 * surface) - source.getYP_0()) - source.gdObject.height) + ::jd2i(this.n_1(3)));
            if ((!copies.containsKey_1(target) || copies.get_1(target).isDestroyed_0())) {
                copies.put_2(target, factory.create_4(this.state, x, y, this.s_1(7)));
            }
            local mirror = copies.get_1(target);
            if ((::jcall("yes", "equals_1", this.p_1(8)) || ::jcall("true", "equals_1", this.p_1(8)))) {
                mirror.setDestroyed_1(true);
                copies.remove_1(target);
                continue;
            }
            mirror.setVisible_1((source.isVisible_0() && ((y).tofloat() >= ((source.getYP_0()).tofloat() + this.n_1(9)))));
            mirror.reflect_4(source, x, y, ::jd2i(this.n_1(4)));
        }
        return true;
    }
    

    function bounce_1(layer) {
        local obstacles = ::ArrayList().jinit_ArrayList_0();
        this.collect_2(this.p_1(2), obstacles);
        foreach (obstacle in ::jforeach(obstacles)) {
            if (((obstacle == layer) || obstacle.isDestroyed_0())) {
                continue;
            }
            if ((obstacle.field != ::GDMarchingField.staticGet_EMPTY())) {
                local shift = ::jnewarray(2, 0.0);
                if (!::GDInstruction.fieldContact_3(obstacle.field, layer, shift)) {
                    continue;
                }
                local horizontal = (shift[0] != 0.0);
                local sign = ((((horizontal ? shift[0] : shift[1])) < 0.0) ? ::jint(-1) : 1);
                if (horizontal) {
                    local value = layer.getVelocityProperties_0().getVelocityXBasicDecimalP_0().getUnscaled_0();
                    layer.getVelocityProperties_0().getVelocityXBasicDecimalP_0().setint_1(::jint(sign * ::jint(::Math.abs_1(value))));
                } else {
                    local value = layer.getVelocityProperties_0().getVelocityYBasicDecimalP_0().getUnscaled_0();
                    layer.getVelocityProperties_0().getVelocityYBasicDecimalP_0().setint_1(::jint(sign * ::jint(::Math.abs_1(value))));
                }
                this.state.eventForces.reflect_3(layer, horizontal, sign);
                layer.setPosition_3(::jint(layer.getXP_0() + ::jd2i(shift[0])), ::jint(layer.getYP_0() + ::jd2i(shift[1])), layer.getZP_0());
                { let jso1 = layer.gdObject; jso1.forceAngle = layer.linearVelocityAngle_0() };
                layer.updateGDObject_1(0);
                break;
            }
            if ((((obstacle.gdObject.orbitSurface && (::jint(layer.gdObject.Angle_0()) == 0)) && (this.state.eventForces.speed_1(layer) > 0.0)) && ::jcall(this.type_, "equals_1", "Bounce::Bounce::BounceOff"))) {
                local contact = ::jnewarray(3, 0.0);
                if (!::GDInstruction.orbitContact_3(obstacle.gdObject, layer.gdObject, contact)) {
                    continue;
                }
                this.state.eventForces.reflectNormal_3(layer, contact[0], contact[1]);
                layer.setPosition_3(::jint(layer.getXP_0() + ::jint(::Math.round_1((contact[0] * contact[2])))), ::jint(layer.getYP_0() + ::jint(::Math.round_1((contact[1] * contact[2])))), layer.getZP_0());
                layer.updateGDObject_1(0);
                break;
            }
            local dx = (::Math.min_2(layer.getX2_0(), obstacle.getX2_0()) - ::Math.max_2(layer.getXP_0(), obstacle.getXP_0()));
            local dy = (::Math.min_2(layer.getY2_0(), obstacle.getY2_0()) - ::Math.max_2(layer.getYP_0(), obstacle.getYP_0()));
            if (((dx < 0) || (dy < 0))) {
                continue;
            }
            local horizontal = (::jcall(this.type_, "endsWith_1", "Horizontally") || ((!::jcall(this.type_, "endsWith_1", "Vertically") && (dx < dy))));
            local x = layer.getXP_0();
            local y = layer.getYP_0();
            if (horizontal) {
                local sign = ((::jint(x + layer.getX2_0()) < ::jint(obstacle.getXP_0() + obstacle.getX2_0())) ? ::jint(-1) : 1);
                local value = layer.getVelocityProperties_0().getVelocityXBasicDecimalP_0().getUnscaled_0();
                layer.getVelocityProperties_0().getVelocityXBasicDecimalP_0().setint_1(::jint(sign * ::jint(::Math.abs_1(value))));
                this.state.eventForces.reflect_3(layer, true, sign);
                layer.setPosition_3(::jint(x + ::jint(sign * (::jint(dx + 1)))), y, layer.getZP_0());
            } else {
                local sign = ((::jint(y + layer.getY2_0()) < ::jint(obstacle.getYP_0() + obstacle.getY2_0())) ? ::jint(-1) : 1);
                local value = layer.getVelocityProperties_0().getVelocityYBasicDecimalP_0().getUnscaled_0();
                layer.getVelocityProperties_0().getVelocityYBasicDecimalP_0().setint_1(::jint(sign * ::jint(::Math.abs_1(value))));
                this.state.eventForces.reflect_3(layer, false, sign);
                layer.setPosition_3(x, ::jint(y + ::jint(sign * (::jint(dy + 1)))), layer.getZP_0());
            }
            { let jso1 = layer.gdObject; jso1.forceAngle = layer.linearVelocityAngle_0() };
            layer.updateGDObject_1(0);
            break;
        }
    }
    

    function speedValue_2(current, operator) {
        local operand = this.n_1(::jint(operator + 1));
        switch (this.p_1(operator)) {
        case "+":
                return (current + operand);
        case "-":
                return (current - operand);
        case "*":
                return (current * operand);
        case "/":
                return ((operand == 0.0) ? current : (operand != 0 ? current / operand : ::jfdiv(current, operand)));
        default:
                return operand;
        }
    }
    

    function spawn_3(index, picked, target) {
        this.spawnTarget[0] = target;
        return this.execute_2(index, picked);
    }
    

    function moveStackRange_5(destination, height, source, lower, upper) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        local first = ::Math.max_2(0, lower);
        local last = ::Math.min_2(upper, ::jint(source.size_0() - 1));
        if ((first > last)) {
            return;
        }
        local position = ((height < 0) ? ::Math.max_2(0, ::jint(destination.size_0() + height)) : ::Math.min_2(height, destination.size_0()));
        local moved = ::ArrayList().jinit_ArrayList_1(source.subList_2(first, ::jint(last + 1)));
        source.subList_2(first, ::jint(last + 1)).clear_0();
        destination.addAll_2(::Math.min_2(position, destination.size_0()), moved);
    }
    

    function change_1(layer) {
        if (((layer.strokeSurface != ::GDStrokeSurface.staticGet_EMPTY()) && ::jcall(this.type_, "startsWith_1", "PrimitiveDrawing::"))) {
            local surface = layer.strokeSurface;
            switch (this.type_) {
            case "PrimitiveDrawing::Drawer::ClearShapes":
                    surface.clear_0();
                    return;
            case "PrimitiveDrawing::OutlineColor":
            case "PrimitiveDrawing::FillColor":
                    surface.setColor_1(::GDRichText.rgb_1(this.s_1(1)));
                    return;
            case "PrimitiveDrawing::LineV2":
                    {
                        local x = this.n_1(3);
                        local y = this.n_1(4);
                        local start = ((surface.width_0() == 0) && (this.state.pressNumber_0() > 0));
                        local priorX = (start ? x : this.n_1(1));
                        local priorY = (start ? y : this.n_1(2));
                        surface.stroke_5((priorX - (layer.getXP_0()).tofloat()), (priorY - (layer.getYP_0()).tofloat()), (x - (layer.getXP_0()).tofloat()), (y - (layer.getYP_0()).tofloat()), this.n_1(5));
                        return;
                    }
            case "PrimitiveDrawing::Circle":
                    local centerX = (this.n_1(1) - (layer.getXP_0()).tofloat());
                    local centerY = (this.n_1(2) - (layer.getYP_0()).tofloat());
                    surface.stroke_5(centerX, centerY, centerX, centerY, (2.0 * this.n_1(3)));
                    return;
            default:
                    break;
            }
        }
        if (((this.fieldCellWidth > 0) && (layer.field == ::GDMarchingField.staticGet_EMPTY()))) {
            layer.initField_4(this.util.SceneWindowWidth_0(), this.util.SceneWindowHeight_0(), this.fieldCellWidth, this.fieldCellHeight);
            layer.field.setInterpolated_1(true);
            layer.field.setFill_4(255, 255, 255, 255);
        }
        if (::jcall(this.type_, "startsWith_1", "Flash::Flash")) {
            local kind = ::jcall(this.type_, "substring_2", 7, ::jcall(this.type_, "lastIndexOf_1", "::"));
            local flash = this.state.flash_4(layer, this.p_1(1), kind, 0.1);
            if (::jcall(this.type_, "endsWith_1", "::Stop")) {
                flash.stop_2(layer, this.state);
            } else if (::jcall(this.type_, "endsWith_1", "::SetHalfPeriodTime")) {
                flash.period_1(this.adjusted_2(flash.period_0(), 2));
            } else if (::jcall(this.type_, "endsWith_1", "::Flash")) {
                local opacity = ::jcall(kind, "equals_1", "FlashOpacity");
                flash.start_6(layer, this.state, this.n_1((opacity ? 3 : 2)), (::jcall(kind, "equals_1", "FlashColor") ? this.util.createTint_1(::GDInstruction.tintColor_1(this.s_1(3))) : layer.gdObject.basicColor), (opacity ? this.n_1(4) : 0), (::jcall(kind, "equals_1", "FlashEffect") ? this.s_1(3) : ""));
            }
            return;
        }
        switch (this.type_) {
        case "PlayingCard::PlayingCard::SetCardId":
                this.setCardId_3(layer, this.p_1(1), this.n_1(2));
                break;
        case "GamepadTester::GamepadTester::SetPlayerId":
                local priorId = ((layer.gamepadTester.len() == 0) ? 1 : layer.gamepadTester[0].player);
                local playerId = ::jd2i(this.adjusted_2(priorId, 1));
                layer.gamepadTester = [::GDGamepadTester().jinit_GDGamepadTester_7(this.state, playerId, this.testerControls, this.testerWidth, this.testerHeight, this.testerSceneWidth, this.testerSceneHeight)];
                layer.setTextGeometry_2(this.testerWidth, this.testerHeight);
                break;
        case "Player::PlayerBehavior::PutBomb":
                this.putBomb_1(layer);
                break;
        case "Player::PlayerBehavior::AllowToWalkOnBomb":
                this.bombContact_2(layer, true);
                break;
        case "Player::PlayerBehavior::SeparateFromBomb":
                this.bombContact_2(layer, false);
                break;
        case "ObjectStack::ObjectStack::MoveInto":
                {
                    local sources = ::ArrayList().jinit_ArrayList_0();
                    this.collect_2(this.p_1(3), sources);
                    local height = ::jd2i(this.n_1(2));
                    local lower = ::jd2i(this.n_1(5));
                    local upper = ::jd2i(this.n_1(6));
                    foreach (source in ::jforeach(sources)) {
                        ::GDInstruction.moveStackRange_5(this.state.stack_1(layer), height, this.state.stack_1(source), lower, upper);
                    }
                    break;
                }
        case "ObjectStack::ObjectStack::AddOnTop":
                local additions = ::ArrayList().jinit_ArrayList_0();
                this.collect_2(this.p_1(2), additions);
                if ((this.newestStackMember && (additions.size_0() > 1))) {
                    additions.subList_2(0, ::jint(additions.size_0() - 1)).clear_0();
                }
                local stack = this.state.stack_1(layer);
                foreach (addition in ::jforeach(additions)) {
                    if (!::jcall(stack, "contains_1", addition)) {
                        stack.add_1(addition);
                    }
                }
                break;
        case "ObjectStack::ObjectStack::Remove":
                local removals = ::ArrayList().jinit_ArrayList_0();
                this.collect_2(this.p_1(2), removals);
                this.state.stack_1(layer).removeAll_1(removals);
                break;
        case "ObjectStack::ObjectStack::Clear":
                this.state.stack_1(layer).clear_0();
                break;
        case "ObjectStack::ObjectStack::Shuffle":
                {
                    local cards = this.state.stack_1(layer);
                    for (local i = ::jint(cards.size_0() - 1); (i > 0); i--) {
                        local otherIndex = ::jd2i(((::Math.random_0() * ((::jint(i + 1))).tofloat())));
                        local card = cards.get_1(i);
                        cards.set_2(i, cards.get_1(otherIndex));
                        cards.set_2(otherIndex, card);
                    }
                    break;
                }
        case "ThreeDFlip::ThreeDFlip::Flip":
                layer.gdObject.scaleX = -layer.gdObject.scaleX;
                break;
        case "ThreeDFlip::ThreeDFlip::FlipToSecond":
                this.state.flip_2(layer, (::jcall("yes", "equals_1", this.p_1(2)) || ::jcall("true", "equals_1", this.p_1(2))));
                break;
        case "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity":
                local owner = this.state.spawner_1(layer);
                owner.capacity = ::jd2i(this.adjusted_2(owner.capacity, 2));
                break;
        case "ObjectSpawner::ObjectSpawner::SetSpawnPeriod":
                { let jso1 = this.state.spawner_1(layer); jso1.period = ::Math.max_2(0, this.n_1(2)) };
                break;
        case "ObjectSpawner::ObjectSpawner::SpawnObject":
                this.state.spawner_1(layer).spawn_3(this.state, layer, this.spawnTarget[0]);
                break;
        case "FlipX":
                local legacyFlip = ((::jcall("yes", "equals_1", this.p_1(1)) || ::jcall("oui", "equals_1", this.p_1(1))) || ::Boolean.parseBoolean_1(this.p_1(1)));
                { let jso1 = layer.gdObject; jso1.scaleX = (::Math.abs_1(layer.gdObject.scaleX) * ((legacyFlip ? ::jint(-1) : 1))) };
                break;
        case "FlippableCapability::FlippableBehavior::FlipX":
        case "FlippableCapability::FlippableBehavior::FlipY":
                local flip = ((::jcall("yes", "equals_1", this.p_1(2)) || ::jcall("oui", "equals_1", this.p_1(2))) || ::Boolean.parseBoolean_1(this.p_1(2)));
                if (::jcall(this.type_, "endsWith_1", "FlipY")) {
                    { let jso1 = layer.gdObject; jso1.scaleY = (::Math.abs_1(layer.gdObject.scaleY) * ((flip ? ::jint(-1) : 1))) };
                } else {
                    { let jso1 = layer.gdObject; jso1.scaleX = (::Math.abs_1(layer.gdObject.scaleX) * ((flip ? ::jint(-1) : 1))) };
                }
                break;
        case "MarchingSquares::MarchingSquaresBehavior::ClearField":
                layer.field.clear_0();
                break;
        case "MarchingSquares::MarchingSquaresBehavior::SetCellWidth":
                layer.field.setCellSize_2(this.n_1(2), layer.field.cellHeight_0());
                break;
        case "MarchingSquares::MarchingSquaresBehavior::SetCellHeight":
                layer.field.setCellSize_2(layer.field.cellWidth_0(), this.n_1(2));
                break;
        case "MarchingSquares::MarchingSquaresBehavior::SetFillOutside":
                layer.field.setFillOutside_1(this.copySetting_1(2));
                break;
        case "MarchingSquares::MarchingSquaresBehavior::SetThreshold":
                layer.field.setThreshold_1(this.n_1(2));
                break;
        case "MarchingSquares::MarchingSquaresBehavior::MergeField":
                {
                    local fields = ::ArrayList().jinit_ArrayList_0();
                    this.collect_2(this.p_1(2), fields);
                    local operation = this.s_1(4);
                    foreach (field in ::jforeach(fields)) {
                        if (!field.isDestroyed_0()) {
                            layer.field.merge_2(field.field, operation);
                        }
                    }
                    break;
                }
        case "MarchingSquares::MarchingSquaresBehavior::TransformField":
                layer.field.transform_2(this.n_1(2), this.n_1(3));
                break;
        case "MarchingSquares::MarchingSquaresBehavior::FloodFrom":
        case "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom":
                layer.field.flood_6(this.n_1(2), this.n_1(3), this.n_1(4), this.n_1(5), (::jcall(this.p_1(6), "isEmpty_0") ? 0 : this.n_1(6)), ::jcall(this.type_, "endsWith_1", "::UpsidedownFloodFrom"));
                break;
        case "Territory::Territory::Initialize":
                layer.field.initializeTerritory_1(19);
                break;
        case "PathPainter::PathPainter::DrawPathOnField":
                {
                    if (!this.state.fieldPaths.containsKey_1(layer)) {
                        break;
                    }
                    local fields = ::ArrayList().jinit_ArrayList_0();
                    this.collect_2(this.p_1(2), fields);
                    foreach (field in ::jforeach(fields)) {
                        if (!field.isDestroyed_0()) {
                            this.state.fieldPaths.get_1(layer).deposit_1(field.field);
                        }
                    }
                    break;
                }
        case "PathPainter::PathPainter::Abort":
        case "PathPainter::PathPainter::Reset":
                {
                    if (!this.state.fieldPaths.containsKey_1(layer)) {
                        break;
                    }
                    local path = this.state.fieldPaths.get_1(layer);
                    local cursorX = this.number_1("CursorX()");
                    local cursorY = this.number_1("CursorY()");
                    path.reset_3((::jcall(this.type_, "endsWith_1", "::Reset") && this.state.pointerDown_1("Left")), cursorX, cursorY);
                    path.display_3(layer, cursorX, cursorY);
                    break;
                }
        case "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked":
                this.state.setSwitch_2(layer, !this.state.checked_1(layer));
                break;
        case "MarchingSquares::MarchingSquaresBehavior::ClampField":
                layer.field.clamp_2(this.n_1(2), this.n_1(3));
                break;
        case "MarchingSquares::MarchingSquaresBehavior::SetGridValue":
                layer.field.setGridValue_3(::jd2i(this.n_1(2)), ::jd2i(this.n_1(3)), this.n_1(4));
                break;
        case "MarchingSquares::MarchingSquaresBehavior::AddHill":
                layer.field.hill_7(this.n_1(2), this.n_1(3), this.n_1(4), this.n_1(5), this.n_1(6), this.n_1(7), this.s_1(8));
                break;
        case "MarchingSquares::MarchingSquaresBehavior::AddLine":
                layer.field.stroke_7(this.n_1(2), this.n_1(3), this.n_1(4), this.n_1(5), this.n_1(6), this.n_1(7), false);
                break;
        case "MarchingSquares::MarchingSquaresBehavior::AddDisk":
        case "MarchingSquares::MarchingSquaresBehavior::MaskDisk":
                local diskX = this.n_1(2);
                local diskY = this.n_1(3);
                layer.field.stroke_8(diskX, diskY, diskX, diskY, this.n_1(4), this.n_1(5), ::jcall(this.type_, "endsWith_1", "MaskDisk"), (::jcall(this.type_, "endsWith_1", "AddDisk") && ::jcall("Addition", "equals_1", this.s_1(6))));
                break;
        case "MarchingSquares::MarchingSquaresBehavior::DrawField":
                layer.field.draw_0();
                break;
        case "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes":
                layer.field.updateHitboxes_0();
                break;
        case "SnapToGrid::SnapObjectToVirtualGrid":
                {
                    local cellWidth = this.n_1(2);
                    local cellHeight = this.n_1(3);
                    if (((cellWidth <= 0.0) || (cellHeight <= 0.0))) {
                        break;
                    }
                    local offsetX = this.n_1(4);
                    local offsetY = this.n_1(5);
                    local x = ::jint(::Math.round_1(((cellWidth * ::Math.floor_1(((cellWidth != 0 ? (((layer.gdObject.X_0()).tofloat() - offsetX)) / cellWidth : ::jfdiv((((layer.gdObject.X_0()).tofloat() - offsetX)), cellWidth)) + 0.5))) + offsetX)));
                    local y = ::jint(::Math.round_1(((cellHeight * ::Math.floor_1(((cellHeight != 0 ? (((layer.gdObject.Y_0()).tofloat() - offsetY)) / cellHeight : ::jfdiv((((layer.gdObject.Y_0()).tofloat() - offsetY)), cellHeight)) + 0.5))) + offsetY)));
                    layer.setPosition_3(x, y, layer.getZP_0());
                    layer.updateGDObject_1(0);
                    break;
                }
        case "PrimitiveDrawing::OutlineOpacity":
                if (::jinstanceof(layer.primitiveDrawing, "GDPrimitiveDrawing")) {
                    local outline = layer.primitiveDrawing;
                    outline.outlineOpacity = ::Math.max_2(0, ::Math.min_2(255, ::jd2i(this.adjusted_2(outline.outlineOpacity, 1))));
                }
                break;
        case "PrimitiveDrawing::OutlineSize":
                if ((this.drawingStyle && ::jinstanceof(layer.primitiveDrawing, "GDPrimitiveDrawing"))) {
                    local outlines = layer.primitiveDrawing;
                    outlines.outlineSize = ::Math.max_2(0, ::jd2i(this.adjusted_2(outlines.outlineSize, 1)));
                    break;
                }
                { let jso1 = layer.control_0(); jso1.thickness = ::Math.max_2(0, ::jint(::Math.round_1(this.adjusted_2(layer.control_0().thickness, 1)))) };
                break;
        case "PrimitiveDrawing::Rectangle":
                if ((this.drawingStyle && ::jinstanceof(layer.primitiveDrawing, "GDPrimitiveDrawing"))) {
                    local rectangles = layer.primitiveDrawing;
                    local ox = (rectangles.absolute ? layer.getXP_0() : 0);
                    local oy = (rectangles.absolute ? layer.getYP_0() : 0);
                    rectangles.rectangle_4(::jint(::jd2i(this.n_1(1)) - ox), ::jint(::jd2i(this.n_1(2)) - oy), ::jint(::jd2i(this.n_1(3)) - ox), ::jint(::jd2i(this.n_1(4)) - oy));
                    break;
                }
                this.state.addViewControl_1(layer);
                local absolute = (::jinstanceof(layer.primitiveDrawing, "GDPrimitiveDrawing") && (layer.primitiveDrawing).absolute);
                local shiftX = (absolute ? layer.getXP_0() : 0);
                local shiftY = (absolute ? layer.getYP_0() : 0);
                layer.control_0().rectangle_5(::jint(::jd2i(this.n_1(1)) - shiftX), ::jint(::jd2i(this.n_1(2)) - shiftY), ::jint(::jd2i(this.n_1(3)) - shiftX), ::jint(::jd2i(this.n_1(4)) - shiftY), layer.control_0().outline);
                break;
        case "PrimitiveDrawing::FillOpacity":
                if ((layer.field != ::GDMarchingField.staticGet_EMPTY())) {
                    layer.field.setFillOpacity_1(::jd2i(this.adjusted_2(layer.field.fillOpacity_0(), 1)));
                }
                if (::jinstanceof(layer.primitiveDrawing, "GDPrimitiveDrawing")) {
                    local painter = layer.primitiveDrawing;
                    painter.fillOpacity = ::Math.max_2(0, ::Math.min_2(255, ::jd2i(this.adjusted_2(painter.fillOpacity, 1))));
                }
                break;
        case "PrimitiveDrawing::OutlineColor":
        case "PrimitiveDrawing::FillColor":
        case "PrimitiveDrawing::LineV2":
        case "PrimitiveDrawing::Line":
        case "PrimitiveDrawing::Circle":
                if (((layer.field != ::GDMarchingField.staticGet_EMPTY()) && ::jcall(this.type_, "equals_1", "PrimitiveDrawing::FillColor"))) {
                    layer.field.setFillColor_1(::GDRichText.rgb_1(this.s_1(1)));
                    break;
                }
                if (::jinstanceof(layer.primitiveDrawing, "GDPrimitiveDrawing")) {
                    local drawing = layer.primitiveDrawing;
                    if (::jcall(this.type_, "endsWith_1", "Color")) {
                        local rgb = this.s_1(1);
                        drawing.color_2(::jcall(this.type_, "endsWith_1", "FillColor"), (::jcall(";;", "equals_1", rgb) ? 0 : ::GDRichText.rgb_1(rgb)));
                    } else {
                        local originX = (drawing.absolute ? layer.getXP_0() : 0);
                        local originY = (drawing.absolute ? layer.getYP_0() : 0);
                        local circle = ::jcall(this.type_, "endsWith_1", "Circle");
                        drawing.draw_6(circle, ::jint(::jint(::Math.round_1(this.n_1(1))) - originX), ::jint(::jint(::Math.round_1(this.n_1(2))) - originY), (circle ? 0 : ::jint(::jint(::Math.round_1(this.n_1(3))) - originX)), (circle ? 0 : ::jint(::jint(::Math.round_1(this.n_1(4))) - originY)), ::jint(::Math.round_1(this.n_1((circle ? 3 : 5)))));
                    }
                }
                break;
        case "Physics2::AddDistanceJoint":
        case "Physics2::AddRevoluteJointBetweenTwoBodies":
        case "Physics2::AddPrismaticJoint":
        case "Physics2::AddPulleyJoint":
        case "Physics2::AddGearJoint":
        case "Physics2::AddWheelJoint":
        case "Physics2::AddWeldJoint":
        case "Physics2::AddRopeJoint":
        case "Physics2::AddFrictionJoint":
        case "Physics2::AddMotorJoint":
                local jointId = 0;
                if (::jcall("Physics2::AddGearJoint", "equals_1", this.type_)) {
                    jointId = this.state.physics_0().gear_1(this);
                } else {
                    local partners = ::ArrayList().jinit_ArrayList_0();
                    this.collect_2(this.p_1((::jcall("Physics2::AddMotorJoint", "equals_1", this.type_) ? 2 : 4)), partners);
                    if (::jcall(partners, "isEmpty_0")) {
                        break;
                    }
                    jointId = this.state.physics_0().connect_4(this.type_, layer, this.sourceLayer_1(partners), this);
                }
                local output = this.p_1(::jint(this.parameters.len() - 1));
                if (((jointId > 0) && !::jcall(output, "isEmpty_0"))) {
                    this.variables.set_3(this.scene, output, jointId);
                }
                break;
        case "Physics2::AddMouseJoint":
                local handle = this.state.physics_0().mouse_6(layer, this.n_1(2), this.n_1(3), (::jcall(this.p_1(4), "isEmpty_0") ? 500 : this.n_1(4)), (::jcall(this.p_1(5), "isEmpty_0") ? 10 : this.n_1(5)), (::jcall(this.p_1(6), "isEmpty_0") ? 1 : this.n_1(6)));
                if (!::jcall(this.p_1(7), "isEmpty_0")) {
                    this.variables.set_3(this.scene, this.p_1(7), handle);
                }
                break;
        case "Physics2::AddRevoluteJoint":
                if (!this.state.physics_0().ready_0()) {
                    this.state.afterSeconds_2(0, ::GDInstruction_GDInstruction_Anon_change_1().jinit_GDInstruction_GDInstruction_Anon_change_1_1(this));
                    break;
                }
                local joint = this.state.physics_0().pivot_10(layer, this.n_1(2), this.n_1(3), ::jcall("yes", "equals_1", this.p_1(4)), this.n_1(5), this.n_1(6), this.n_1(7), ::jcall("yes", "equals_1", this.p_1(8)), this.n_1(9), this.n_1(10));
                if (!::jcall(this.p_1(11), "isEmpty_0")) {
                    this.variables.set_3(this.scene, this.p_1(11), joint);
                }
                break;
        case "Physics2::SetFixedRotation":
                this.state.physics_0().fixedRotation_2(layer, (::jcall("yes", "equals_1", this.p_1(2)) || ::Boolean.parseBoolean_1(this.p_1(2))));
                break;
        case "Physics2::SetDynamic":
                this.state.physics_0().dynamic_1(layer);
                break;
        case "Physics2::SetStatic":
                this.state.physics_0().stationaryMode_1(layer);
                break;
        case "Physics2::LinearVelocityX":
        case "Physics2::LinearVelocityY":
                local physics = this.state.physics_0();
                local velocityX = ::jcall(this.type_, "endsWith_1", "X");
                local v = this.speedValue_2(physics.velocity_2(layer, velocityX), 2);
                physics.velocity_3(layer, (velocityX ? v : physics.velocity_2(layer, true)), (velocityX ? physics.velocity_2(layer, false) : v));
                break;
        case "Physics2::LinearVelocityAngle":
                local radians = ::Math.toRadians_1(this.n_1(2));
                local velocity = this.n_1(3);
                this.state.physics_0().velocity_3(layer, (velocity * ::Math.cos_1(radians)), (velocity * ::Math.sin_1(radians)));
                break;
        case "Physics2::LinearDamping":
                this.state.physics_0().damping_2(layer, this.speedValue_2(this.state.physics_0().damping_1(layer), 2));
                break;
        case "Physics2::ApplyForce":
                this.state.physics_0().forceAt_5(layer, this.n_1(2), this.n_1(3), this.n_1(4), this.n_1(5));
                break;
        case "Physics2::ApplyPolarImpulse":
        case "Physics2::ApplyPolarForce":
                local forceAngleRadians = ::Math.toRadians_1(this.n_1(2));
                local magnitude = this.n_1(3);
                if (::jcall(this.type_, "equals_1", "Physics2::ApplyPolarImpulse")) {
                    this.state.physics_0().impulseAt_5(layer, (::Math.cos_1(forceAngleRadians) * magnitude), (::Math.sin_1(forceAngleRadians) * magnitude), this.n_1(4), this.n_1(5));
                } else {
                    this.state.physics_0().forceAt_5(layer, (::Math.cos_1(forceAngleRadians) * magnitude), (::Math.sin_1(forceAngleRadians) * magnitude), this.n_1(4), this.n_1(5));
                }
                break;
        case "Physics2::ApplyTorque":
                this.state.physics_0().torque_2(layer, this.n_1(2));
                break;
        case "Physics2::ApplyImpulse":
                this.state.physics_0().impulseAt_5(layer, this.n_1(2), this.n_1(3), this.n_1(4), this.n_1(5));
                break;
        case "Physics2::ApplyImpulseTowardPosition":
                this.state.physics_0().impulseToward_6(layer, this.n_1(2), this.n_1(3), this.n_1(4), this.n_1(5), this.n_1(6));
                break;
        case "Physics2::ApplyForceTowardPosition":
                this.state.physics_0().force_6(layer, this.n_1(2), this.n_1(3), this.n_1(4), this.n_1(5), this.n_1(6));
                break;
        case "ActivateBehavior":
                local enabled = ((::jcall("yes", "equals_1", this.p_1(2)) || ::jcall("oui", "equals_1", this.p_1(2))) || ::Boolean.parseBoolean_1(this.p_1(2)));
                if (::jcall("PlatformerObject", "equals_1", this.p_1(1))) {
                    this.state.platforms.active_2(layer, enabled);
                } else {
                    this.state.enableBehavior_3(layer, this.p_1(1), enabled);
                }
                break;
        case "PanelSpriteButton::PanelSpriteButton::Activate":
                this.state.enableBehavior_3(layer, "ButtonFSM", ((::jcall("yes", "equals_1", this.p_1(1)) || ::jcall("oui", "equals_1", this.p_1(1))) || ::Boolean.parseBoolean_1(this.p_1(1))));
                break;
        case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl":
                this.state.enableBehavior_3(layer, "Joystick", (::jcall("yes", "equals_1", this.p_1(1)) || ::Boolean.parseBoolean_1(this.p_1(1))));
                break;
        case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress":
                if ((::jinstanceof(layer.gdObject, "SoftJoystickInterface") && (this.state.startedTouches_0() > 0))) {
                    local id = this.state.startedId_1(0);
                    (layer.gdObject).setId_1(id);
                    layer.setPosition_3(::jint(this.state.touchCoordinate_2(id, true) - (layer.gdObject.width / 2)), ::jint(this.state.touchCoordinate_2(id, false) - (layer.gdObject.height / 2)), layer.getZP_0());
                    layer.updateGDObject_1(0);
                    this.state.enableBehavior_3(layer, "Joystick", true);
                }
                break;
        case "TileMap::SetAnimationSpeedScale":
                { let jso1 = layer.tiledScene; jso1.speed = this.adjusted_2(layer.tiledScene.speed, 1) };
                break;
        case "TileMap::SetDisplayMode":
                { let jso1 = layer.tiledScene; jso1.mode = this.s_1(1) };
                break;
        case "TileMap::SetLayerIndex":
                { let jso1 = layer.tiledScene; jso1.index = ::jd2i(this.adjusted_2(layer.tiledScene.index, 1)) };
                break;
        case "TileMap::SetTilemapJsonFile":
                { let jso1 = layer.tiledScene; jso1.file = this.p_1(1) };
                break;
        case "TopDownMovementBehavior::IgnoreDefaultControls":
                this.state.topDown.ignoreDefaultControls_2(layer, (::jcall("yes", "equals_1", this.p_1(2)) || ::jcall("true", "equalsIgnoreCase_1", this.p_1(2))));
                break;
        case "TopDownMovementBehavior::MaxSpeed":
        case "TopDownMovementBehavior::Deceleration":
                local speedSetting = ::jcall(this.type_, "endsWith_1", "::MaxSpeed");
                local motionSetting = this.state.topDown.setting_3(layer, speedSetting, this.initialMotionSetting);
                this.state.topDown.configure_3(layer, speedSetting, this.adjusted_2(motionSetting, 2));
                break;
        case "TopDownMovementBehavior::SimulateLeftKey":
                this.state.topDown.control_2(layer, "Left");
                break;
        case "TopDownMovementBehavior::SimulateRightKey":
                this.state.topDown.control_2(layer, "Right");
                break;
        case "TopDownMovementBehavior::SimulateUpKey":
                this.state.topDown.control_2(layer, "Up");
                break;
        case "TopDownMovementBehavior::SimulateDownKey":
                this.state.topDown.control_2(layer, "Down");
                break;
        case "TopDownMovementBehavior::SimulateControl":
                this.state.topDown.control_2(layer, this.s_1(2));
                break;
        case "AdvancedJump::HorizontalDash::SimulateDashKey":
                if (this.state.enabled_2(layer, this.p_1(1))) {
                    this.state.platforms.dash_1(layer);
                }
                break;
        case "AdvancedJump::DiveDash::SimulateDiveKey":
                if (this.state.enabled_2(layer, this.p_1(1))) {
                    this.state.platforms.dive_1(layer);
                }
                break;
        case "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey":
                this.state.hedgehog.control_2(layer, "Left");
                break;
        case "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey":
                this.state.hedgehog.control_2(layer, "Right");
                break;
        case "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey":
        case "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey":
                this.state.hedgehog.control_2(layer, "Jump");
                break;
        case "PlatformBehavior::SimulateLeftKey":
                this.state.platforms.control_2(layer, "Left");
                break;
        case "PlatformBehavior::SimulateRightKey":
                this.state.platforms.control_2(layer, "Right");
                break;
        case "PlatformBehavior::SimulateUpKey":
                this.state.platforms.control_2(layer, "Up");
                break;
        case "PlatformBehavior::SimulateDownKey":
                this.state.platforms.control_2(layer, "Down");
                break;
        case "PlatformBehavior::SimulateLadderKey":
                this.state.platforms.control_2(layer, "Ladder");
                break;
        case "PlatformBehavior::SimulateJumpKey":
                this.state.platforms.control_2(layer, "Jump");
                break;
        case "Tween::StopTween":
                this.state.tweens.stop_3(layer, this.s_1(2), (::jcall("yes", "equals_1", this.p_1(3)) || ::Boolean.parseBoolean_1(this.p_1(3))));
                break;
        case "Tween::TweenBehavior::AddObjectVariableTween3":
                this.state.tweens.startVariable_9(layer, this.s_1(2), this.structurePath_1(this.p_1(3)), this.variables, this.n_1(4), this.s_1(5), this.state.sceneTime_0(), ::jd2l(((1000.0 * this.n_1(6)))), (::jcall("yes", "equals_1", this.p_1(7)) || ::Boolean.parseBoolean_1(this.p_1(7))));
                break;
        case "Tween::TweenBehavior::AddObjectOpacityTween3":
                this.state.tweens.startOpacity_7(layer, this.s_1(3), this.n_1(4), this.s_1(5), this.state.sceneTime_0(), ::jd2l(((1000.0 * this.n_1(6)))), (::jcall("yes", "equals_1", this.p_1(7)) || ::Boolean.parseBoolean_1(this.p_1(7))));
                break;
        case "Tween::TweenBehavior::AddObjectOpacityTween2":
        case "Tween::AddObjectOpacityTween":
                this.state.tweens.startOpacity_7(layer, this.s_1(2), this.n_1(3), this.s_1(4), this.state.sceneTime_0(), ::jd2l(((this.n_1(5) * (((::jcall(this.type_, "endsWith_1", "Tween2") ? 1000 : 1))).tofloat()))), ((::jcall("yes", "equals_1", this.p_1(6)) || ::jcall("oui", "equals_1", this.p_1(6))) || ::Boolean.parseBoolean_1(this.p_1(6))));
                break;
        case "Tween::TweenBehavior::AddObjectScaleTween2":
        case "Tween::AddObjectScaleTween":
                this.state.tweens.startScale_8(layer, this.s_1(2), this.n_1(3), this.n_1(4), this.s_1(5), this.state.sceneTime_0(), ::Math.round_1((this.n_1(6) * (((::jcall(this.type_, "endsWith_1", "Tween2") ? 1000 : 1))).tofloat())), ((::jcall("yes", "equals_1", this.p_1(7)) || ::jcall("oui", "equals_1", this.p_1(7))) || ::Boolean.parseBoolean_1(this.p_1(7))));
                break;
        case "Tween::AddObjectAngleTween":
                this.state.tweens.startAngle_7(layer, this.s_1(2), this.n_1(3), this.s_1(4), this.state.sceneTime_0(), ::jd2l(this.n_1(5)), (::jcall("yes", "equals_1", this.p_1(6)) || ::jcall("oui", "equals_1", this.p_1(6))));
                break;
        case "Tween::TweenBehavior::AddObjectPositionTween2":
        case "Tween::AddObjectPositionTween":
                this.state.tweens.startPosition_8(layer, this.s_1(2), this.n_1(3), this.n_1(4), this.s_1(5), this.state.sceneTime_0(), ::jd2l(((this.n_1(6) * (((::jcall(this.type_, "endsWith_1", "Tween2") ? 1000 : 1))).tofloat()))), (::jcall("yes", "equals_1", this.p_1(7)) || ::jcall("oui", "equals_1", this.p_1(7))));
                break;
        case "Tween::TweenBehavior::AddObjectPositionXTween2":
        case "Tween::TweenBehavior::AddObjectPositionYTween2":
                this.state.tweens.start_8(layer, this.s_1(2), ::jcall(this.type_, "endsWith_1", "XTween2"), this.n_1(3), this.s_1(4), this.state.sceneTime_0(), ::jd2l(((this.n_1(5) * 1000.0))), ((::jcall("yes", "equals_1", this.p_1(6)) || ::jcall("oui", "equals_1", this.p_1(6))) || ::Boolean.parseBoolean_1(this.p_1(6))));
                break;
        case "Tween::AddObjectPositionXTween":
        case "Tween::AddObjectPositionYTween":
                this.state.tweens.start_8(layer, this.s_1(2), ::jcall(this.type_, "endsWith_1", "XTween"), this.n_1(3), this.s_1(4), this.state.sceneTime_0(), ::jd2l(this.n_1(5)), (::jcall("yes", "equals_1", this.p_1(6)) || ::jcall("oui", "equals_1", this.p_1(6))));
                break;
        case "SetCenter":
        case "SetCenterX":
        case "SetCenterY":
                local x = (::jcall(this.type_, "equals_1", "SetCenterY") ? layer.getXP_0() : this.centerPosition_3(layer.getXP_0(), layer.gdObject.width, 1));
                local y = (::jcall(this.type_, "equals_1", "SetCenterX") ? layer.getYP_0() : this.centerPosition_3(layer.getYP_0(), layer.gdObject.height, (::jcall(this.type_, "equals_1", "SetCenter") ? 3 : 1)));
                layer.setPosition_3(x, y, layer.getZP_0());
                layer.updateGDObject_1(0);
                break;
        case "PlatformBehavior::MaxSpeed":
                this.state.platforms.setMaximumSpeed_2(layer, this.speedValue_2(this.state.platforms.maximumSpeed_1(layer), 2));
                break;
        case "SpineObject::SpineObject::SetAnimation":
                local duration = ::jtofloat(this.adjusted_2(layer.gdObject.animationMixingDuration, 1));
                if (::Float.isFinite_1(duration)) {
                    { let jso1 = layer.gdObject; jso1.animationMixingDuration = ::Math.max_2(::jtofloat(0.0), duration) };
                }
                break;
        case "ChangeAnimationSpeedScale":
        case "AnimatableCapability::AnimatableBehavior::SetSpeedScale":
                { let jso1 = layer.gdObject; jso1.timeScale = ::jtofloat(this.speedValue_2(layer.gdObject.timeScale, (::jcall("ChangeAnimationSpeedScale", "equals_1", this.type_) ? 1 : 2))) };
                break;
        case "Show":
        case "Hide":
                layer.setVisible_1(::jcall(this.type_, "equals_1", "Show"));
                break;
        case "PauseAnimation":
        case "AnimatableCapability::AnimatableBehavior::PauseAnimation":
                layer.pauseAnimation_0();
                break;
        case "PlayAnimation":
        case "AnimatableCapability::AnimatableBehavior::PlayAnimation":
                layer.animationPaused = false;
                break;
        case "ChangeSprite":
                layer.changeFrame_1(::jd2i(this.n_1(2)));
                break;
        case "ChangeAnimation":
        case "AnimatableCapability::AnimatableBehavior::SetIndex":
                local animationOperand = (::jcall("ChangeAnimation", "equals_1", this.type_) ? 2 : 3);
                if ((::jcall("=", "equals_1", this.p_1(::jint(animationOperand - 1))) && ::jcall(this.p_1(animationOperand), "startsWith_1", "\""))) {
                    if (layer.gdObject.setAnimation_1(layer.gdObject.getAnimation_1(this.s_1(animationOperand)))) {
                        layer.resetAnimation_0();
                    }
                    break;
                }
                local oldAnimation = layer.gdObject.animation;
                local change = ::jd2i(this.n_1(animationOperand));
                local nextAnimation = 0;
                switch (this.p_1(::jint(animationOperand - 1))) {
                case "+":
                        nextAnimation = ::jint(oldAnimation + change);
                        break;
                case "-":
                        nextAnimation = ::jint(oldAnimation - change);
                        break;
                case "*":
                        nextAnimation = ::jint(oldAnimation * change);
                        break;
                case "/":
                        if ((change == 0)) {
                            return;
                        }
                        nextAnimation = ::jint(oldAnimation / change);
                        break;
                default:
                        nextAnimation = change;
                }
                if (layer.gdObject.setAnimationByIndex_1(nextAnimation)) {
                    layer.resetAnimation_0();
                }
                break;
        case "AnimatableCapability::AnimatableBehavior::SetName":
        case "SetAnimationName":
                local nameIndex = (::jcall(this.type_, "equals_1", "SetAnimationName") ? 1 : 3);
                if (layer.gdObject.setAnimation_1(layer.gdObject.getAnimation_1(this.s_1(nameIndex)))) {
                    layer.resetAnimation_0();
                }
                break;
        case "TextContainerCapability::TextContainerBehavior::SetValue":
                layer.setText_1(this.s_1(3));
                break;
        case "TextInput::TextInputObject::Focus":
                ::GDTextInputFocus.getInstance_0().focus_1(layer);
                break;
        case "TextInput::TextInputObject::SetText":
        case "TextObject::String":
                layer.setText_1((::jcall("+", "equals_1", this.p_1(1)) ? (layer.Text_0() + ::jstr(this.s_1(2))) : this.s_1(2)));
                break;
        case "PlatformBehavior::JumpSpeed":
                this.state.platforms.jumpSpeed_2(layer, this.adjusted_2(this.state.platforms.jumpSpeed_1(layer), 2));
                break;
        case "PlatformBehavior::Gravity":
                this.state.platforms.gravity_2(layer, this.adjusted_2(this.state.platforms.gravity_1(layer), 2));
                break;
        case "PlatformBehavior::MaxFallingSpeed":
                this.state.platforms.maxFall_2(layer, this.adjusted_2(this.state.platforms.maxFall_1(layer), 2));
                break;
        case "PlatformBehavior::JumpSustainTime":
                this.state.platforms.sustain_2(layer, this.adjusted_2(this.state.platforms.sustain_1(layer), 2));
                break;
        case "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight":
                this.state.platforms.jumpHeight_2(layer, this.n_1(2));
                break;
        case "PlatformerTrajectory::PlatformerEvaluator::DrawJump":
                {
                    local jumpPainters = ::ArrayList().jinit_ArrayList_0();
                    this.collect_2(this.p_1(2), jumpPainters);
                    foreach (jumpPainter in ::jforeach(jumpPainters)) {
                        if (::jinstanceof(jumpPainter.primitiveDrawing, "GDPrimitiveDrawing")) {
                            this.state.platforms.drawJump_2(layer, jumpPainter.primitiveDrawing);
                        }
                    }
                    break;
                }
        case "PrimitiveDrawing::Drawer::ClearShapes":
                if (::jinstanceof(layer.primitiveDrawing, "GDPrimitiveDrawing")) {
                    (layer.primitiveDrawing).clearShapes_0();
                }
                break;
        case "PlatformBehavior::SetCanJump":
                this.state.platforms.allowJump_1(layer);
                break;
        case "PlatformBehavior::SimulateControl":
                this.state.platforms.control_2(layer, this.s_1(2));
                break;
        case "ChangeLayer":
                {
                    local destination = this.s_1(1);
                    local anyType = layer.gdObject;
                    if (::jcall(destination, "equals_1", anyType.gdLayerName)) {
                        break;
                    }
                    local offset = this.state.layerDepthOffset_1(destination);
                    anyType.gdLayerName = destination;
                    if (((offset > 200) || (anyType.placementDepthBase > 200))) {
                        local logical = ::jint(anyType.zOrder - anyType.placementDepthBase);
                        anyType.placementDepthBase = offset;
                        anyType.zOrder = ::jint(logical + offset);
                        if ((layer.getZP_0() != anyType.zOrder)) {
                            layer.setPosition_3(layer.getXP_0(), layer.getYP_0(), anyType.zOrder);
                            this.state.updateDepth_1(layer);
                        }
                    }
                    break;
                }
        case "SetXY":
        case "MettreXY":
                if ((::jcall("+", "equals_1", this.p_1(1)) && ::jcall("+", "equals_1", this.p_1(3)))) {
                    this.state.eventForces.moveBy_4(layer, this.n_1(2), this.n_1(4), this.util.globalsGameTickTimeDelayHelper.timeDelta);
                    break;
                }
                local nextX = ::jd2i(((this.n_1(2) * (((::jcall("*", "equals_1", this.p_1(1)) ? layer.gdObject.X_0() : 1))).tofloat())));
                local nextY = ::jd2i(((this.n_1(4) * (((::jcall("*", "equals_1", this.p_1(3)) ? layer.gdObject.Y_0() : 1))).tofloat())));
                layer.gdObject.setX_1(nextX);
                layer.gdObject.setY_1(nextY);
                layer.updatePosition_0();
                break;
        case "SetX":
        case "SetY":
        case "MettreX":
        case "MettreY":
                local horizontal = (::jcall(this.type_, "equals_1", "MettreX") || ::jcall(this.type_, "equals_1", "SetX"));
                local current = (horizontal ? layer.gdObject.X_0() : layer.gdObject.Y_0());
                local operand = this.n_1(2);
                local result = 0;
                switch (this.p_1(1)) {
                case "=":
                case "":
                        result = ::jd2i(operand);
                        break;
                case "+":
                        result = ::jd2i((((current).tofloat() + operand)));
                        break;
                case "-":
                        result = ::jd2i((((current).tofloat() - operand)));
                        break;
                case "*":
                        result = ::jd2i((((current).tofloat() * operand)));
                        break;
                case "/":
                        if ((operand == 0.0)) {
                            return;
                        }
                        result = ::jd2i(((operand != 0 ? ((current).tofloat()).tofloat() / operand : ::jfdiv(((current).tofloat()).tofloat(), operand))));
                        break;
                default:
                        throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(this.p_1(1));
                }
                if (horizontal) {
                    layer.gdObject.setX_1(result);
                } else {
                    layer.gdObject.setY_1(result);
                }
                layer.updatePosition_0();
                break;
        case "VideoAction::Play":
                layer.gdObject.video.play_0();
                break;
        case "VideoAction::Pause":
                layer.gdObject.video.pause_0();
                break;
        case "VideoAction::Mute":
                layer.gdObject.video.mute_1((::jcall("yes", "equalsIgnoreCase_1", this.p_1(1)) || ::jcall("true", "equalsIgnoreCase_1", this.p_1(1))));
                break;
        case "VideoAction::Loop":
                layer.gdObject.video.loop_1((::jcall("yes", "equalsIgnoreCase_1", this.p_1(1)) || ::jcall("true", "equalsIgnoreCase_1", this.p_1(1))));
                break;
        case "VideoAction::SetVolume":
                layer.gdObject.video.volume_1(this.adjusted_2(layer.gdObject.video.volume_0(), 1));
                break;
        case "VideoAction::SetTime":
                layer.gdObject.video.seek_1(this.adjusted_2(layer.gdObject.video.time_0(), 1));
                break;
        case "ModVarObjet":
        case "SetNumberObjectVariable":
                local field = (::jcall(this.p_1(1), "contains_1", "[") ? this.structurePath_1(this.p_1(1)) : this.p_1(1));
                local number = this.n_1(3);
                local priorNumber = ((::jcall("=", "equals_1", this.p_1(2)) || !this.variables.has_2(layer.gdObject, field)) ? 0 : ::jcall((this.variables.get_2(layer.gdObject, field)), "doubleValue_0"));
                local updated = 0.0;
                switch (this.p_1(2)) {
                case "+":
                        updated = (priorNumber + number);
                        break;
                case "-":
                        updated = (priorNumber - number);
                        break;
                case "*":
                        updated = (priorNumber * number);
                        break;
                case "/":
                        if ((number == 0.0)) {
                            return;
                        }
                        updated = (number != 0 ? priorNumber / number : ::jfdiv(priorNumber, number));
                        break;
                default:
                        updated = number;
                }
                this.variables.set_3(layer.gdObject, field, updated);
                break;
        case "Bounce::Bounce::BounceOff":
        case "Bounce::Bounce::BounceOffHorizontally":
        case "Bounce::Bounce::BounceOffVertically":
                this.bounce_1(layer);
                break;
        case "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue":
                layer.control_0().setMaximum_1(this.adjusted_2(layer.control_0().maximum_0(), 1));
                break;
        case "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue":
                if (layer.viewControl.isMeter_0()) {
                    layer.control_0().setValue_1(this.adjusted_2(layer.control_0().value_0(), 1));
                    break;
                }
                layer.setBarValue_1(this.adjusted_2(layer.barValue_0(), 1));
                break;
        case "ResourceBar::ResourceBar::SetValue":
                layer.setBarValue_1(this.adjusted_2(layer.barValue_0(), 1));
                break;
        case "AbilityBar::AbilityBar::AddAbility":
                layer.abilities.add_6(this.s_1(1), this.s_1(2), this.s_1(3), this.s_1(4), this.n_1(5), ::jd2i(this.n_1(6)));
                break;
        case "AbilityBar::AbilityBar::SetLocked":
                layer.abilities.lock_2(this.s_1(1), ((::jcall("yes", "equals_1", this.p_1(2)) || ::jcall("oui", "equals_1", this.p_1(2))) || ::Boolean.parseBoolean_1(this.p_1(2))));
                break;
        case "AbilityBar::AbilityBar::SetHighlighted":
                layer.abilities.highlight_2(this.s_1(1), ((::jcall("yes", "equals_1", this.p_1(2)) || ::jcall("oui", "equals_1", this.p_1(2))) || ::Boolean.parseBoolean_1(this.p_1(2))));
                break;
        case "AbilityBar::AbilityBar::ResetAllCooldowns":
                layer.abilities.reset_0();
                break;
        case "ScoreCounter::ScoreCounter::SetScore":
                layer.setScore_1(this.adjusted_2(layer.score_0(), 1));
                break;
        case "PanelSpriteButton::PanelSpriteButton::SetLabelText":
                if (layer.gdObject.setAnimation_1(layer.gdObject.getAnimation_1(this.s_1(1)))) {
                    layer.resetAnimation_0();
                }
                break;
        case "TextObject::Text::SetFontSize":
                { let jso1 = layer.textStyle_0(); jso1.fontPixels = this.adjusted_2(layer.textStyle_0().fontPixels, 1) };
                layer.textStyle_0().refreshDimensions_0();
                break;
        case "TextObject::Scale":
                { let jso1 = layer.textStyle_0(); jso1.fontScale = ::Math.abs_1(this.adjusted_2(layer.textStyle_0().fontScale, 1)) };
                layer.textStyle_0().refreshDimensions_0();
                break;
        case "TextObject::WrappingWidth":
                { let jso1 = layer.textStyle_0(); jso1.naturalWrap = this.adjusted_2(layer.textStyle_0().naturalWrap, 1) };
                layer.textStyle_0().refreshDimensions_0();
                break;
        case "BBText::SetWrappingWidth":
                { let jso1 = layer.textStyle_0(); jso1.wrap = ::Math.max_2(0, ::jd2i(this.adjusted_2(layer.textStyle_0().wrap, 1))) };
                break;
        case "BBText::SetColor":
                { let jso1 = layer.textStyle_0(); jso1.color = ::GDRichText.rgb_1(this.s_1(1)) };
                break;
        case "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX":
        case "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY":
        case "OrbitingObjects::OrbitingObjectEmitter::SetQuantity":
        case "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed":
        case "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed":
        case "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects":
                this.orbit_1(layer);
                break;
        case "ScalableCapability::ScalableBehavior::SetY":
        case "ChangeScaleHeight":
                { let jso1 = layer.gdObject; jso1.scaleY = ::jtofloat(::Math.max_2(0, this.adjusted_2(layer.gdObject.scaleY, (::jcall(this.type_, "equals_1", "ChangeScaleHeight") ? 1 : 2)))) };
                layer.setScalable_0();
                layer.updateGDObject_1(0);
                layer.updateSize_0();
                break;
        case "ScalableCapability::ScalableBehavior::SetX":
        case "ChangeScaleWidth":
                layer.setScaleWidth_1(::jtofloat(::Math.max_2(0, this.adjusted_2(layer.gdObject.scaleX, (::jcall(this.type_, "equals_1", "ChangeScaleWidth") ? 1 : 2)))));
                break;
        case "ChangeScale":
                local scaleValue = ::jtofloat(this.n_1(2));
                layer.gdObject.scaleX = scaleValue;
                layer.gdObject.scaleY = scaleValue;
                layer.updateSize_0();
                break;
        case "LevelSelector::LevelSelector::SetUnlockedLevelCount":
                { let jso1 = layer.selector; jso1.unlocked = ::jd2i(this.adjusted_2(layer.selector.unlocked, 1)) };
                break;
        case "LevelSelector::LevelSelector::SetStarsFromArray":
                local starPath = this.structurePath_1(this.p_1(1));
                local stars = this.variables.get_2(this.owner_1(starPath), starPath);
                if (::jinstanceof(stars, "")) {
                    layer.selector.setStars_1(stars);
                }
                break;
        case "LevelSelector::LevelSelector::GoToPageOfLevel":
                layer.selector.goToLevel_1(::jd2i(this.n_1(1)));
                break;
        case "SetZOrder":
        case "ChangePlan":
                local operandZ = this.n_1(2);
                { let jso1 = layer.gdObject; jso1.zOrder = ::jd2i(((::jcall("+", "equals_1", this.p_1(1)) ? ((layer.gdObject.zOrder).tofloat() + operandZ) : (::jcall("-", "equals_1", this.p_1(1)) ? ((layer.gdObject.zOrder).tofloat() - operandZ) : operandZ)))) };
                if (::jcall("=", "equals_1", this.p_1(1))) {
                    layer.gdObject.zOrder = ::jint(layer.gdObject.zOrder + layer.gdObject.placementDepthBase);
                }
                if ((layer.getZP_0() != layer.gdObject.zOrder)) {
                    layer.moveDXYZ_3(0, 0, ::jint(layer.gdObject.zOrder - layer.getZP_0()));
                    this.state.updateDepth_1(layer);
                }
                break;
        case "Health::Health::Hit":
                local hitArgs = [this.healthDefaults, layer, this.p_1(1), this.n_1(2), this.p_1(3), this.p_1(4)];
                this.behaviorExpressions.get_1(this.type_).processExtensionParams_4(hitArgs, ::jnewarray(6, 0), ::jnewarray(6, 0), ::jnewarray(6, 0.0));
                break;
        case "Health::Health::SetHealth":
                local healthArgs = ["", layer, this.p_1(1), this.n_1(2)];
                this.behaviorExpressions.get_1(this.type_).processExtensionParams_4(healthArgs, ::jnewarray(4, 0), ::jnewarray(4, 0), ::jnewarray(4, 0.0));
                break;
        case "Turret::Turret::MoveClockwise":
                layer.gdObject.turret_1(this.p_1(1)).moveClockwise_0();
                break;
        case "Turret::Turret::MoveCounterClockwise":
                layer.gdObject.turret_1(this.p_1(1)).moveCounterClockwise_0();
                break;
        case "Turret::Turret::MoveToward":
                layer.gdObject.turret_1(this.p_1(1)).moveToward_4(layer.gdObject, this.n_1(2), this.n_1(3), this.n_1(4));
                break;
        case "Turret::Turret::SetAimingAngleToward":
                layer.gdObject.turret_1(this.p_1(1)).aimToward_3(layer, this.n_1(2), this.n_1(3));
                break;
        case "Turret::Turret::SetAimingAngle":
                layer.gdObject.turret_1(this.p_1(1)).aim_2(layer, this.n_1(2));
                break;
        case "PutAroundObject":
                {
                    local centers = ::ArrayList().jinit_ArrayList_0();
                    this.collect_2(this.p_1(1), centers);
                    if (::jcall(centers, "isEmpty_0")) {
                        break;
                    }
                    local pivot = this.sourceLayer_1(centers).gdObject;
                    local radius = this.n_1(2);
                    local bearing = ::Math.toRadians_1(this.n_1(3));
                    layer.setPosition_3(::jint(::jint(::Math.round_1(((pivot.CenterX_0()).tofloat() + (radius * ::Math.cos_1(bearing))))) - (layer.gdObject.width / 2)), ::jint(::jint(::Math.round_1(((pivot.CenterY_0()).tofloat() + (radius * ::Math.sin_1(bearing))))) - (layer.gdObject.height / 2)), layer.getZP_0());
                    layer.updateGDObject_1(0);
                    break;
                }
        case "PutAroundPosition":
                {
                    local radius = this.n_1(3);
                    local bearing = ::Math.toRadians_1(this.n_1(4));
                    layer.setPosition_3(::jint(::jint(::Math.round_1((this.n_1(1) + (radius * ::Math.cos_1(bearing))))) - (layer.gdObject.width / 2)), ::jint(::jint(::Math.round_1((this.n_1(2) + (radius * ::Math.sin_1(bearing))))) - (layer.gdObject.height / 2)), layer.getZP_0());
                    layer.updateGDObject_1(0);
                    break;
                }
        case "MagneticEffect::MagneticEffect::StopAttraction":
                this.state.attracted.remove_1(layer);
                break;
        case "MagneticEffect::MagneticEffect::Attraction":
                local magnets = ::ArrayList().jinit_ArrayList_0();
                this.collect_2(this.p_1(2), magnets);
                if (::jcall(magnets, "isEmpty_0")) {
                    break;
                }
                local magnet = this.sourceLayer_1(magnets);
                local magneticX = (::jint(magnet.gdObject.CenterX_0() - layer.gdObject.CenterX_0())).tofloat();
                local magneticY = (::jint(magnet.gdObject.CenterY_0() - layer.gdObject.CenterY_0())).tofloat();
                local separation = ::Math.hypot_2(magneticX, magneticY);
                if ((separation < this.n_1(3))) {
                    this.state.attracted.put_2(layer, true);
                }
                if (this.state.attracted.containsKey_1(layer)) {
                    if (((separation == 0.0) || ::GDInstruction.intersects_2(layer, magnet))) {
                        this.state.eventForces.stop_1(layer);
                    } else {
                        local speed = this.n_1(4);
                        if (::Double.isFinite_1(speed)) {
                            this.state.eventForces.impulse_4(layer, ::Math.toDegrees_1(::Math.atan2_2(magneticY, magneticX)), speed, this.util.globalsGameTickTimeDelayHelper.timeDelta);
                        }
                    }
                    if (((!::jcall("yes", "equals_1", this.p_1(5)) && !::Boolean.parseBoolean_1(this.p_1(5))) && (separation >= this.n_1(3)))) {
                        this.state.attracted.remove_1(layer);
                    }
                }
                break;
        case "RectangleMovement::RectangleMovement::ToogleClockwise":
                layer.rectanglePath.toggle_0();
                break;
        case "RectangleMovement::RectangleMovement::TeleportToCorner":
                layer.rectanglePath.corner_1(this.s_1(2));
                break;
        case "RectangleMovement::RectangleMovement::SetLeft":
        case "RectangleMovement::RectangleMovement::SetRight":
        case "RectangleMovement::RectangleMovement::SetTop":
        case "RectangleMovement::RectangleMovement::SetBottom":
        case "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration":
        case "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration":
                layer.rectanglePath.set_2(::jcall(this.type_, "substring_1", ::jint(::jcall(this.type_, "lastIndexOf_1", ':') + 1)), this.n_1(2));
                break;
        case "CurvedMovement::SpeedPathMovement::SetPath":
                this.state.curves.assign_3(layer, this.s_1(2), (::jcall("yes", "equals_1", this.p_1(4)) || ::jcall("true", "equals_1", this.p_1(4))));
                break;
        case "CurvedMovement::SpeedPathMovement::SetPositionOnPath":
                this.state.curves.position_2(layer, this.n_1(3));
                break;
        case "CurvedMovement::SpeedPathMovement::AccelarateAt":
                this.state.curves.accelerate_3(layer, this.n_1(2), this.n_1(3));
                break;
        case "TourneVers":
        case "AddForceTowardObject":
        case "AddForceVers":
                local destinations = ::ArrayList().jinit_ArrayList_0();
                this.collect_2(this.p_1(1), destinations);
                if (::jcall(destinations, "isEmpty_0")) {
                    break;
                }
                local target = destinations.get_1(0).gdObject;
                local heading = ::Math.toDegrees_1(::Math.atan2_2(::jint(target.CenterY_0() - layer.gdObject.CenterY_0()), ::jint(target.CenterX_0() - layer.gdObject.CenterX_0())));
                if (::jcall("TourneVers", "equals_1", this.type_)) {
                    if (((target.CenterX_0() != layer.gdObject.CenterX_0()) || (target.CenterY_0() != layer.gdObject.CenterY_0()))) {
                        layer.gdObject.setAngle_2(::jshort(::Math.round_1(heading)), layer);
                    }
                    break;
                }
                if ((this.n_1(3) == 0.0)) {
                    this.state.eventForces.impulse_4(layer, heading, this.n_1(2), this.util.globalsGameTickTimeDelayHelper.timeDelta);
                } else if ((::jcall(this.type_, "equals_1", "AddForceTowardObject") && ::jcall("1", "equals_1", this.p_1(3)))) {
                    this.state.eventForces.add_3(layer, heading, this.n_1(2));
                } else {
                    layer.AddForceUsingPolarCoordinates_3(heading, this.n_1(2), this.n_1(3));
                }
                break;
        case "AddForceAL":
                if (((((this.accumulatedForce || this.createdOrbitTarget) || ::jcall(this.p_1(2), "contains_1", ".Value("))) && (this.n_1(3) != 0.0))) {
                    this.state.eventForces.add_3(layer, this.n_1(1), this.n_1(2));
                } else if (((this.n_1(3) == 0.0) && !::jcall(this.p_1(1), "contains_1", "LinearVelocityAngle("))) {
                    this.state.eventForces.impulse_4(layer, this.n_1(1), this.n_1(2), this.util.globalsGameTickTimeDelayHelper.timeDelta);
                } else {
                    layer.AddForceUsingPolarCoordinates_3((::jcall(this.p_1(1), "contains_1", "LinearVelocityAngle(") ? layer.linearVelocityAngle_0() : this.n_1(1)), this.n_1(2), this.n_1(3));
                }
                break;
        case "AddForceXY":
                local forceX = this.n_1(1);
                local forceY = this.n_1(2);
                if (::jcall("1", "equals_1", this.p_1(3))) {
                    this.state.eventForces.setVelocity_3(layer, forceX, forceY);
                } else {
                    this.state.eventForces.impulseXY_5(layer, forceX, forceY, this.util.globalsGameTickTimeDelayHelper.timeDelta, this.state.frameIndex_0());
                }
                break;
        case "Delete":
                if (this.unlinkOnDelete) {
                    ::GDInstruction.unlinkAll_1(layer);
                }
                this.state.forgetStroke_1(layer);
                this.state.flock.remove_1(layer);
                layer.setDestroyed_1(true);
                break;
        case "PauseObjectTimer":
        case "UnPauseObjectTimer":
                this.state.pauseObjectTimer_3(layer, this.s_1(1), ::jcall("PauseObjectTimer", "equals_1", this.type_));
                break;
        case "RemoveObjectTimer":
                this.state.removeObjectTimer_2(layer, this.s_1(1));
                break;
        case "ResetObjectTimer":
                this.state.resetObjectTimer_2(layer, this.s_1(1));
                break;
        case "DrawPathfinding::DrawPathfinding::DrawPathfinding":
                layer.pathOverlay = this.state.paths;
                break;
        case "PathfindingBehavior::MaxSpeed":
                this.state.paths.setSpeedLimit_2(layer, this.adjusted_2(this.state.paths.limit_1(layer), 2));
                break;
        case "CharacterMovement::ChooseAnimationDirection":
                local walking = this.state.topDown.moving_1(layer);
                local navigating = (this.state.enabled_2(layer, this.p_1(2)) && (this.state.navigation.distanceSquared_1(layer) > 9));
                this.state.enableBehavior_3(layer, this.p_1(4), walking);
                this.state.enableBehavior_3(layer, this.p_1(5), navigating);
                if (((!walking && !navigating) && layer.gdObject.setAnimation_1(layer.gdObject.getAnimation_1("Idle")))) {
                    layer.resetAnimation_0();
                }
                break;
        case "NavMeshPathfinding::MoveTo":
                if (this.state.enabled_2(layer, this.p_1(1))) {
                    this.state.navigation.destination_3(layer, ::jint(::Math.round_1(this.n_1(2))), ::jint(::Math.round_1(this.n_1(3))));
                }
                break;
        case "PathfindingBehavior::SetDestination":
                this.state.paths.destination_3(layer, ::jd2i(this.n_1(3)), ::jd2i(this.n_1(4)));
                break;
        case "MultitouchJoystick::MultitouchJoystick::ActivateJoystick":
                if (!::jcall(this.creationBindings, "isEmpty_0")) {
                    this.state.activateJoystick_2(layer, this.creationBindings.get_1(0));
                }
                break;
        case "RotateTowardAngle":
                local fromAngle = (layer.gdObject.Angle_0()).tofloat();
                local angleDistance = ::Math.IEEEremainder_2((this.n_1(1) - fromAngle), 360);
                local turnLimit = ((this.n_1(2) == 0.0) ? 180 : (::Math.abs_1(this.n_1(2)) * this.util.TimeDelta_0()));
                layer.gdObject.setAngle_2(::jshort(::Math.round_1((fromAngle + ::Math.max_2(-turnLimit, ::Math.min_2(turnLimit, angleDistance))))), layer);
                break;
        case "TiledUnitsBar::TiledUnitsBar::SetValue":
                layer.setUnits_1(this.n_1(2));
                break;
        case "TiledSpriteObject::XOffset":
                layer.textureOffsetX = this.adjusted_2(layer.textureOffsetX, 1);
                break;
        case "TiledSpriteObject::YOffset":
                layer.textureOffsetY = this.adjusted_2(layer.textureOffsetY, 1);
                break;
        case "SeparateFromObjects":
                local barriers = ::ArrayList().jinit_ArrayList_0();
                this.collect_2(this.p_1(1), barriers);
                foreach (barrier in ::jforeach(barriers)) {
                    if (((barrier != layer) && !barrier.isDestroyed_0())) {
                        if (this.state.navigation.containsObstacle_1(barrier)) {
                            this.state.topDown.useNavigationCollision_1(layer);
                        } else {
                            this.state.topDown.separate_2(layer, barrier);
                        }
                    }
                }
                break;
        case "AddForceTowardPosition":
                local aimX = (this.n_1(1) - (layer.gdObject.CenterX_0()).tofloat());
                local aimY = (this.n_1(2) - (layer.gdObject.CenterY_0()).tofloat());
                if (((aimX != 0.0) || (aimY != 0.0))) {
                    local targetHeading = ::Math.toDegrees_1(::Math.atan2_2(aimY, aimX));
                    if (::jcall("1", "equals_1", this.p_1(4))) {
                        this.state.eventForces.add_3(layer, targetHeading, this.n_1(3));
                    } else {
                        this.state.eventForces.impulse_4(layer, targetHeading, this.n_1(3), this.util.globalsGameTickTimeDelayHelper.timeDelta);
                    }
                }
                break;
        case "TourneVersPos":
        case "RotateTowardPosition":
                local dx = ((this.n_1(1) - (layer.gdObject.X_0()).tofloat()) - ((layer.gdObject.width).tofloat() * 0.5));
                local dy = ((this.n_1(2) - (layer.gdObject.Y_0()).tofloat()) - ((layer.gdObject.height).tofloat() * 0.5));
                if (((dx != 0.0) || (dy != 0.0))) {
                    local destination = ::Math.toDegrees_1(::Math.atan2_2(dy, dx));
                    local speed = ::Math.abs_1(this.n_1(3));
                    local limit = ((speed == 0.0) ? 180 : (speed * this.util.TimeDelta_0()));
                    local rotation = ::Math.IEEEremainder_2((destination - layer.gdObject.Angle_0()), 360);
                    local angle = (layer.gdObject.Angle_0() + ::Math.max_2(-limit, ::Math.min_2(limit, rotation)));
                    layer.gdObject.setAngle_2(::jshort(::Math.round_1(angle)), layer);
                }
                break;
        case "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked":
                local setting = (((this.parameters.len() > 2) && !::jcall(this.p_1(2), "isEmpty_0")) ? this.p_1(2) : this.p_1(1));
                this.state.setSwitch_2(layer, (::jcall("yes", "equalsIgnoreCase_1", setting) || ::Boolean.parseBoolean_1(setting)));
                break;
        case "DraggablePhysics::DraggablePhysics::SetMouseButton":
                this.state.physics_0().dragButton_2(layer, this.s_1(3));
                break;
        case "DraggablePhysics::DraggablePhysics::ReleaseDrag":
                this.state.physics_0().release_1(layer);
                break;
        case "DraggablePhysics::DraggablePhysics::SetMaxForce":
        case "DraggablePhysics::DraggablePhysics::SetFrequency":
        case "DraggablePhysics::DraggablePhysics::SetDamping":
                this.state.physics_0().dragSetting_3(layer, ::jcall(this.type_, "substring_1", ::jint(::jcall(this.type_, "lastIndexOf_1", "::") + 2)), this.n_1(3));
                break;
        case "FaceForward::FaceForward::SetRotationSpeed":
                this.variables.set_3(layer.gdObject, (("__behavior." + ::jstr(this.p_1(1))) + ".RotationSpeed"), this.n_1(2));
                break;
        case "PanelSpriteSlider::PanelSpriteSlider::SetValue":
                this.state.panelControls.set_2(layer, this.n_1(2));
                break;
        case "PanelSpriteSlider::PanelSpriteSlider::Activate":
                this.state.enableBehavior_3(layer, "PanelSpriteSlider", ((::jcall("yes", "equals_1", this.p_1(1)) || ::jcall("oui", "equals_1", this.p_1(1))) || ::Boolean.parseBoolean_1(this.p_1(1))));
                break;
        case "Checkbox::Checkbox::SetChecked":
                layer.control_0().setChecked_1(this.copySetting_1(2));
                break;
        case "DraggableSliderControl::DraggableSliderControl::SetValue":
                local inputValue = ::Math.min_2(this.n_1(2), this.state.sliderMaximum.getOrDefault_2(layer, ::Double.staticGet_MAX_VALUE()));
                this.state.sliderValues.put_2(layer, inputValue);
                if (this.state.hasViewControl_1(layer)) {
                    layer.control_0().setValue_1(inputValue);
                }
                break;
        case "DraggableSliderControl::DraggableSliderControl::SetValueMax":
                {
                    local maximum = this.n_1(2);
                    this.state.sliderMaximum.put_2(layer, maximum);
                    this.state.sliderValues.put_2(layer, ::Math.min_2(maximum, this.state.sliderValues.getOrDefault_2(layer, 0.0)));
                    if (this.state.hasViewControl_1(layer)) {
                        layer.control_0().setMaximum_1(maximum);
                    }
                    break;
                }
        case "BitmapText::SetTint":
                layer.bitmapText.setTint_1(::GDInstruction.tintColor_1(this.s_1(1)));
                break;
        case "BitmapText::BitmapTextObject::SetText":
                layer.bitmapText.setText_1((((::jcall("+", "equals_1", this.p_1(1)) ? layer.bitmapText.text_0() : "")) + this.s_1(2)));
                break;
        case "BehaviorRemapper::RemapForPlatformer::SetCustom":
                this.state.platforms.mapControls_6(layer, this.p_1(2), this.p_1(3), this.p_1(4), this.p_1(5), this.p_1(6));
                break;
        case "Recolorizer::SpriteRecolorizer::Recolorize":
        case "Recolorizer::PanelSpriteRecolorizer::Recolorize":
        case "Recolorizer::TiledSpriteRecolorizer::Recolorize":
                this.recolor_1(layer);
                break;
        case "Recolorizer::SpriteRecolorizer::ResetColor":
        case "Recolorizer::PanelSpriteRecolorizer::ResetColor":
        case "Recolorizer::TiledSpriteRecolorizer::ResetColor":
                layer.recolorizer = ::GDRecolorizer.staticGet_EMPTY();
                break;
        case "ChangeColor":
                local tint = (::jcall(this.p_1(1), "contains_1", "RandomColor::") ? ((::jint(0xff000000) | this.util.Random_1(0xffffff))) : ::GDInstruction.tintColor_1(this.s_1(1)));
                { let jso1 = layer.gdObject; jso1.basicColor = this.util.createTint_1(tint) };
                layer.setBasicColor_1(layer.gdObject.basicColor);
                break;
        case "ResizableCapability::ResizableBehavior::SetWidth":
        case "ResizableCapability::ResizableBehavior::SetHeight":
                local changeWidth = ::jcall(this.type_, "endsWith_1", "::SetWidth");
                local dimension = ::Math.max_2(0, ::jint(::Math.round_1(this.adjusted_2((changeWidth ? layer.gdObject.width : layer.gdObject.height), 2))));
                layer.gdObject.updateSize_2((changeWidth ? dimension : layer.gdObject.width), (changeWidth ? layer.gdObject.height : dimension));
                layer.updateSize_0();
                break;
        case "TiledSpriteObject::Width":
                layer.gdObject.updateSize_2(::Math.max_2(0, ::jint(::Math.round_1(this.adjusted_2(layer.gdObject.width, 1)))), layer.gdObject.height);
                layer.updateSize_0();
                break;
        case "OpacityCapability::OpacityBehavior::SetValue":
        case "TiledSpriteObject::SetOpacity":
        case "PanelSpriteButton::PanelSpriteButton::SetOpacity":
        case "BitmapText::BitmapTextObject::SetOpacity":
        case "Opacity":
                local operatorIndex = (::jcall(this.type_, "equals_1", "OpacityCapability::OpacityBehavior::SetValue") ? 2 : 1);
                local value = this.n_1(::jint(operatorIndex + 1));
                local opacity = 0.0;
                switch (this.p_1(operatorIndex)) {
                case "+":
                        opacity = (layer.gdObject.opacity + value);
                        break;
                case "-":
                        opacity = (layer.gdObject.opacity - value);
                        break;
                case "*":
                        opacity = (layer.gdObject.opacity * value);
                        break;
                case "/":
                        opacity = ((value == 0.0) ? layer.gdObject.opacity : (value != 0 ? layer.gdObject.opacity / value : ::jfdiv(layer.gdObject.opacity, value)));
                        break;
                default:
                        opacity = value;
                }
                { let jso1 = layer.gdObject; jso1.opacity = ::jtofloat(::Math.max_2(0, ::Math.min_2(255, opacity))) };
                layer.updateGDObject_1(this.util.globalsGameTickTimeDelayHelper.timeDelta);
                break;
        case "ScalableCapability::ScalableBehavior::SetValue":
                local scale = ::jtofloat(this.adjusted_2(layer.gdObject.scaleX, 2));
                layer.gdObject.scaleX = scale;
                layer.gdObject.scaleY = scale;
                layer.setScalable_0();
                layer.updateGDObject_1(this.util.globalsGameTickTimeDelayHelper.timeDelta);
                break;
        case "Rotate":
                this.state.eventForces.rotate_2(layer, (this.n_1(1) * this.util.TimeDelta_0()));
                break;
        case "ChangeDirection":
        case "SetAngle":
                local delta = this.n_1(2);
                local previous = layer.gdObject.Angle_0();
                layer.gdObject.setAngle_2(::jshort(::jd2i(((::jcall("+", "equals_1", this.p_1(1)) ? ((previous).tofloat() + delta) : (::jcall("-", "equals_1", this.p_1(1)) ? ((previous).tofloat() - delta) : delta))))), layer);
                break;
        case "Arreter":
        case "ClearForces":
                this.state.eventForces.stop_1(layer);
                break;
        case "SetStringObjectVariable":
                local prefix = ((::jcall("+", "equals_1", this.p_1(2)) && this.variables.has_2(layer.gdObject, this.p_1(1))) ? ::jcall(this.variables.get_2(layer.gdObject, this.p_1(1)), "toString_0") : "");
                this.variables.set_3(layer.gdObject, this.p_1(1), (prefix + ::jstr(this.s_1(3))));
                break;
        case "CancellableDraggable::CancellableDraggable::CancelLastDragging":
        case "CancellableDraggable::CancellableDraggable::CancelLastDraggingS":
                if (((this.selection.size_0() == 1) || this.state.dropped_1(layer))) {
                    local milliseconds = (this.n_1(2) * (((::jcall(this.type_, "endsWith_1", "DraggingS") ? 1000 : 1))).tofloat());
                    this.state.cancelDrag_3(layer, ::Math.round_1(milliseconds), this.s_1(3));
                }
                break;
        case "Sticker::Sticker::Unstick":
                this.state.unstick_1(layer);
                break;
        case "Sticker::Sticker::Stick":
                local bases = ::ArrayList().jinit_ArrayList_0();
                this.collect_2(this.p_1(2), bases);
                if (!::jcall(bases, "isEmpty_0")) {
                    local base_ = this.sourceLayer_1(bases);
                    if (((this.instanceFilters.len() > 0) && (bases.size_0() > 1))) {
                        foreach (candidate in ::jforeach(bases)) {
                            if (::GDInstruction.intersects_2(layer, candidate)) {
                                base_ = candidate;
                                break;
                            }
                        }
                    }
                    this.state.stick_2(layer, base_);
                }
                break;
        case "SetObjectVariableAsBoolean":
        case "SetBooleanObjectVariable":
                if (::jcall("Toggle", "equalsIgnoreCase_1", this.p_1(2))) {
                    this.toggle_2(layer.gdObject, this.p_1(1));
                } else {
                    this.variables.set_3(layer.gdObject, this.p_1(1), (::Boolean.parseBoolean_1(this.p_1(2)) || ::jcall("yes", "equals_1", this.p_1(2))));
                }
                break;
        case "ToggleObjectVariableAsBoolean":
                this.toggle_2(layer.gdObject, this.p_1(1));
                break;
        case "PushStringToObjectVariable":
                this.variables.pushString_3(layer.gdObject, this.p_1(1), this.s_1(2));
                break;
        case "ObjectVariableRemoveAt":
                this.variables.resize_5(layer.gdObject, this.p_1(1), ::jd2i(this.n_1(2)), 0, false);
                break;
        case "PushNumberToObjectVariable":
                this.variables.resize_5(layer.gdObject, this.p_1(1), 0, this.n_1(2), true);
                break;
        default:
                local effect = this.s_1(1);
                if (!layer.gdObject.hasEffect_1(effect)) {
                    return;
                }
                local effects = this.state.effects_1(layer);
                if (::jcall(this.type_, "equals_1", "EnableEffect")) {
                    effects.put_2(effect, ::Boolean.toString_1((::jcall("yes", "equals_1", this.p_1(2)) || ::jcall("oui", "equals_1", this.p_1(2)))));
                } else {
                    effects.put_2(((effect + "/") + ::jstr(this.s_1(2))), (::jcall(this.type_, "equals_1", "SetEffectDoubleParameter") ? ::Double.toString_1(this.n_1(3)) : this.s_1(3)));
                }
                this.applyEffectColor_3(layer, effect, effects);
        }
    }
    

    function tintColor_1(color) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        if (((::jcall(color, "length_0") == 7) && ::jcall(color, "startsWith_1", "#"))) {
            return (::jint(0xff000000) | ::Integer.parseInt_2(::jcall(color, "substring_1", 1), 16));
        }
        local first = ::jcall(color, "indexOf_1", ';');
        local last = ::jcall(color, "lastIndexOf_1", ';');
        if (((first < 1) || (last <= first))) {
            throw ::NumberFormatException().jinit_NumberFormatException_1(color);
        }
        return ::BasicColorUtil.getInstance_0().getARGB_4(255, ::Integer.parseInt_1(::jcall(::jcall(color, "substring_2", 0, first), "trim_0")), ::Integer.parseInt_1(::jcall(::jcall(color, "substring_2", ::jint(first + 1), last), "trim_0")), ::Integer.parseInt_1(::jcall(::jcall(color, "substring_1", ::jint(last + 1)), "trim_0")));
    }
    

    function applyEffectColor_3(layer, effect, effects) {
        local color = effects.getOrDefault_2((effect + "/color"), "");
        if (::jcall("false", "equals_1", effects.get_1(effect))) {
            if ((::jcall(effect, "equals_1", effects.get_1("/activeColor")) && this.state.originalColors.containsKey_1(layer))) {
                { let jso1 = layer.gdObject; jso1.basicColor = this.state.originalColors.remove_1(layer) };
                layer.setBasicColor_1(layer.gdObject.basicColor);
                effects.remove_1("/activeColor");
            }
            return;
        }
        if (::jcall(color, "isEmpty_0")) {
            return;
        }
        local argb = 0;
        try {
            argb = ::GDInstruction.tintColor_1(color);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "NumberFormatException")) {
                local invalidColor = jcaught2;
            return;
            } else {
                throw jcaught2;
            }
        }
        if (!this.state.originalColors.containsKey_1(layer)) {
            this.state.originalColors.put_2(layer, layer.gdObject.basicColor);
        }
        effects.put_2("/activeColor", effect);
        { let jso1 = layer.gdObject; jso1.basicColor = ::SmallBasicColorCacheFactory.getInstance_0().getAndOrCreate_1(argb) };
        layer.setBasicColor_1(layer.gdObject.basicColor);
    }
    

    function clamp_4(offset, min, max, size) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        if ((::jint(max - min) < size)) {
            return ::jint(min + ((::jint(::jint(max - min) - size)) / 2));
        }
        return ::Math.max_2(min, ::Math.min_2(offset, ::jint(max - size)));
    }
    

    function expressionProperty_2(anyType, name) {
        if (((::jcall("ClampCamera", "equals_1", this.type_) || ::jcall("SetCameraCenterX", "equals_1", this.type_)) || ::jcall("SetCameraCenterY", "equals_1", this.type_))) {
            if (::jcall("X", "equals_1", name)) {
                return (::jint(::jint(anyType.X_0() + this.state.cameraLeft_1(anyType.gdLayerName)) - this.state.projectedOrigin_2(anyType.gdLayerName, true))).tofloat();
            }
            if (::jcall("Y", "equals_1", name)) {
                return (::jint(::jint(anyType.Y_0() + this.state.cameraTop_1(anyType.gdLayerName)) - this.state.projectedOrigin_2(anyType.gdLayerName, false))).tofloat();
            }
        }
        return ::GDInstructionOperands.expressionProperty_2.call(this, anyType, name);
    }
    

    function pickedViewLayer_0() {
        foreach (layer in ::jforeach(this.context)) {
            if (((layer != null) && ::jcall(this.selection, "contains_1", layer))) {
                return layer;
            }
        }
        return this.selection.get_1(0);
    }
    

    function clampCamera_0() {
        local name = this.s_1(5);
        local width = this.util.SceneWindowWidth_0();
        local height = this.util.SceneWindowHeight_0();
        local zoom = this.state.cameraZoom_1(name);
        local visibleWidth = ::Math.max_2(1, ::jint(::Math.round_1((zoom != 0 ? ((width).tofloat()).tofloat() / zoom : ::jfdiv(((width).tofloat()).tofloat(), zoom)))));
        local visibleHeight = ::Math.max_2(1, ::jint(::Math.round_1((zoom != 0 ? ((height).tofloat()).tofloat() / zoom : ::jfdiv(((height).tofloat()).tofloat(), zoom)))));
        local dx = ((::jint(width - visibleWidth)) / 2);
        local dy = ((::jint(height - visibleHeight)) / 2);
        local left = ::jint(::jd2i(this.n_1(1)) - dx);
        local top = ::jint(::jd2i(this.n_1(2)) - dy);
        local right = ::jint(::jd2i(this.n_1(3)) - dx);
        local bottom = ::jint(::jd2i(this.n_1(4)) - dy);
        this.state.limitFollow_7(name, left, top, right, bottom, visibleWidth, visibleHeight);
        this.setCameraOrigin_3(name, ::GDInstruction.clamp_4(this.state.cameraLeft_1(name), left, right, visibleWidth), ::GDInstruction.clamp_4(this.state.cameraTop_1(name), top, bottom, visibleHeight));
    }
    

    function moveCamera_1(horizontal) {
        local name = this.s_1(3);
        local left = this.state.cameraLeft_1(name);
        local top = this.state.cameraTop_1(name);
        local halfSize = (((horizontal ? this.util.SceneWindowWidth_0() : this.util.SceneWindowHeight_0())) / 2);
        local center = ::jint(((horizontal ? left : top)) + halfSize);
        local operand = this.n_1(2);
        local next = 0;
        switch (this.p_1(1)) {
        case "+":
                next = ::jd2i((((center).tofloat() + operand)));
                break;
        case "-":
                next = ::jd2i((((center).tofloat() - operand)));
                break;
        case "*":
                next = ::jd2i((((center).tofloat() * operand)));
                break;
        case "/":
                if ((operand == 0.0)) {
                    return false;
                }
                next = ::jd2i(((operand != 0 ? ((center).tofloat()).tofloat() / operand : ::jfdiv(((center).tofloat()).tofloat(), operand))));
                break;
        case "=":
        case "":
                next = ::jd2i(operand);
                break;
        default:
                throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Camera operator " + ::jstr(this.p_1(1))));
        }
        if (this.roomView) {
            this.state.centerWorldView_3(name, (horizontal ? ::jint(next - halfSize) : left), (horizontal ? top : ::jint(next - halfSize)));
        } else {
            this.setCameraOrigin_3(name, (horizontal ? ::jint(next - halfSize) : left), (horizontal ? top : ::jint(next - halfSize)));
        }
        return true;
    }
    

    function setCameraOrigin_3(name, nextX, nextY) {
        if ((this.state.hasPhysics_0() || this.state.platforms.hasBodies_0())) {
            this.state.centerWorldView_3(name, nextX, nextY);
            return;
        }
        local deltaX = ::jint(this.state.cameraLeft_1(name) - nextX);
        local deltaY = ::jint(this.state.cameraTop_1(name) - nextY);
        if (((deltaX == 0) && (deltaY == 0))) {
            return;
        }
        local manager = this.state.layerManager;
        if ((manager != null)) {
            for (local i = 0; (i < manager.getSize_0()); i++) {
                if (::jinstanceof(manager.getLayerAt_1(i), "GDGameLayer")) {
                    local layer = manager.getLayerAt_1(i);
                    if (::jcall(name, "equals_1", layer.gdObject.gdLayerName)) {
                        layer.setPosition_3(::jint(layer.getXP_0() + deltaX), ::jint(layer.getYP_0() + deltaY), layer.getZP_0());
                        layer.updateGDObject_1(this.util.globalsGameTickTimeDelayHelper.timeDelta);
                    }
                }
            }
        }
        this.state.cameraX.put_2(name, nextX);
        this.state.cameraY.put_2(name, nextY);
    }
    

    function hit_9(x, y, dx, dy, left, top, right, bottom, far) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        local enter = 0.0;
        local exit = 1.0;
        if ((dx == 0.0)) {
            if (((x < left) || (x > right))) {
                return ::Double.staticGet_NaN();
            }
        } else {
            enter = ::Math.max_2(enter, (dx != 0 ? (((((dx > 0.0) ? left : right)) - x)) / dx : ::jfdiv((((((dx > 0.0) ? left : right)) - x)), dx)));
            exit = ::Math.min_2(exit, (dx != 0 ? (((((dx > 0.0) ? right : left)) - x)) / dx : ::jfdiv((((((dx > 0.0) ? right : left)) - x)), dx)));
        }
        if ((dy == 0.0)) {
            if (((y < top) || (y > bottom))) {
                return ::Double.staticGet_NaN();
            }
        } else {
            enter = ::Math.max_2(enter, (dy != 0 ? (((((dy > 0.0) ? top : bottom)) - y)) / dy : ::jfdiv((((((dy > 0.0) ? top : bottom)) - y)), dy)));
            exit = ::Math.min_2(exit, (dy != 0 ? (((((dy > 0.0) ? bottom : top)) - y)) / dy : ::jfdiv((((((dy > 0.0) ? bottom : top)) - y)), dy)));
        }
        return ((enter > exit) ? ::Double.staticGet_NaN() : (far ? exit : enter));
    }
    

    function boxHit_8(state, distance, left, top, right, bottom, z, depth) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        local dx = (state.rayDX * distance);
        local dy = (state.rayDY * distance);
        local entry = ::GDInstruction.hit_9(state.rayX, state.rayY, dx, dy, left, top, right, bottom, false);
        local exit = ::GDInstruction.hit_9(state.rayX, state.rayY, dx, dy, left, top, right, bottom, true);
        local dz = (state.rayDZ * distance);
        if ((dz == 0.0)) {
            if (((state.rayZ < z) || (state.rayZ > (z + depth)))) {
                return ::Double.staticGet_NaN();
            }
        } else {
            entry = ::Math.max_2(entry, (dz != 0 ? (((((dz > 0.0) ? z : (z + depth))) - state.rayZ)) / dz : ::jfdiv((((((dz > 0.0) ? z : (z + depth))) - state.rayZ)), dz)));
            exit = ::Math.min_2(exit, (dz != 0 ? (((((dz > 0.0) ? (z + depth) : z)) - state.rayZ)) / dz : ::jfdiv((((((dz > 0.0) ? (z + depth) : z)) - state.rayZ)), dz)));
        }
        return ((entry <= exit) ? (entry * distance) : ::Double.staticGet_NaN());
    }
    

    function castViewRay_1(picked) {
        if (!this.state.hasViewRay) {
            throw ::IllegalStateException().jinit_IllegalStateException_1("Camera view ray unavailable");
        }
        local range = this.n_1(2);
        if (!((range > 0.0))) {
            return false;
        }
        this.collect_2(this.p_1(1), this.selection);
        local best = ::jint(-1);
        local nearest = ::Double.staticGet_POSITIVE_INFINITY();
        for (local index = 0; (index < this.selection.size_0()); index++) {
            local layer = this.selection.get_1(index);
            if (layer.isDestroyed_0()) {
                continue;
            }
            local anyType = layer.gdObject;
            if (!this.variables.has_2(anyType, "ProjectionDepth")) {
                continue;
            }
            local z = ::jcall((this.variables.get_2(anyType, "ProjectionZ")), "doubleValue_0");
            local depth = ::jcall((this.variables.get_2(anyType, "ProjectionDepth")), "doubleValue_0");
            local hit = ::GDInstruction.boxHit_8(this.state, range, anyType.X_0(), anyType.Y_0(), anyType.X2_0(), anyType.Y2_0(), z, depth);
            if ((hit < nearest)) {
                nearest = hit;
                best = index;
            }
        }
        if ((best < 0)) {
            return false;
        }
        this.state.intersectionX = (this.state.rayX + (nearest * this.state.rayDX));
        this.state.intersectionY = (this.state.rayY + (nearest * this.state.rayDY));
        this.pick_2(picked, this.selection.get_1(best));
        return true;
    }
    

    function withRayMask_3(name, animation, polygons) {
        local masks = ::jnewarray(::jint(this.rayMasks.len() + 1), null);
        ::System.arraycopy_5(this.rayMasks, 0, masks, 0, this.rayMasks.len());
        { let jix1 = this.rayMasks.len(); masks[jix1] = ::GDInstruction_RayMask().jinit_GDInstruction_RayMask_3(name, animation, polygons) };
        this.rayMasks = masks;
        return this;
    }
    

    function hitPolygon_6(points, x, y, dx, dy, far) {
        if (::GDInstruction.jclinitstate[0] != 3) ::jclinit(::GDInstruction);
        local best = ::Double.staticGet_NaN();
        for (local i = 0; (i < points.len()); i += (i <= 2147483645 ? 2 : 2 - 4294967296)) {
            local next = ((::jint(i + 2)) % points.len());
            local edgeX = (points[next] - points[i]);
            local edgeY = (points[::jint(next + 1)] - points[::jint(i + 1)]);
            local cross = ((dx * edgeY) - (dy * edgeX));
            if ((::Math.abs_1(cross) < 1.0e-10)) {
                continue;
            }
            local px = (points[i] - x);
            local py = (points[::jint(i + 1)] - y);
            local t = (cross != 0 ? (((px * edgeY) - (py * edgeX))) / cross : ::jfdiv((((px * edgeY) - (py * edgeX))), cross));
            local u = (cross != 0 ? (((px * dy) - (py * dx))) / cross : ::jfdiv((((px * dy) - (py * dx))), cross));
            if (((((u < 0.0) || (u > 1.0)) || (t < 0.0)) || (t > 1.0))) {
                continue;
            }
            if ((::Double.isNaN_1(best) || ((far ? (t > best) : (t < best))))) {
                best = t;
            }
        }
        return best;
    }
    

    function spriteHit_6(anyType, x, y, dx, dy, far) {
        foreach (mask in ::jforeach(this.rayMasks)) {
            if ((!::jcall(mask.name, "equals_1", anyType.name) || (mask.animation != anyType.animation))) {
                continue;
            }
            if (((anyType.scaleX == 0.0) || (anyType.scaleY == 0.0))) {
                return ::Double.staticGet_NaN();
            }
            local originX = (((anyType.scaleX < 0.0) ? anyType.X2_0() : anyType.X_0())).tofloat();
            local originY = (((anyType.scaleY < 0.0) ? anyType.Y2_0() : anyType.Y_0())).tofloat();
            local best = ::Double.staticGet_NaN();
            foreach (polygon in ::jforeach(mask.polygons)) {
                local t = ::GDInstruction.hitPolygon_6(polygon, (anyType.scaleX != 0 ? ((x - originX)) / anyType.scaleX : ::jfdiv(((x - originX)), anyType.scaleX)), (anyType.scaleY != 0 ? ((y - originY)) / anyType.scaleY : ::jfdiv(((y - originY)), anyType.scaleY)), (anyType.scaleX != 0 ? dx / anyType.scaleX : ::jfdiv(dx, anyType.scaleX)), (anyType.scaleY != 0 ? dy / anyType.scaleY : ::jfdiv(dy, anyType.scaleY)), far);
                if ((::Double.isNaN_1(best) || ((far ? (t > best) : (t < best))))) {
                    best = t;
                }
            }
            return best;
        }
        return ::GDInstruction.hit_9(x, y, dx, dy, anyType.X_0(), anyType.Y_0(), anyType.X2_0(), anyType.Y2_0(), far);
    }
    

    function raycast_1(picked) {
        local x = this.n_1(1);
        local y = this.n_1(2);
        local polar = ::jcall(this.type_, "equals_1", "Raycast");
        local first = this.n_1(3);
        local second = this.n_1(4);
        local dx = (polar ? (::Math.cos_1(::Math.toRadians_1(first)) * second) : (first - x));
        local dy = (polar ? (::Math.sin_1(::Math.toRadians_1(first)) * second) : (second - y));
        local far = this.inverted;
        local best = ((far ? ::jint(-1) : 2)).tofloat();
        local found = ::jint(-1);
        for (local i = 0; (i < this.selection.size_0()); i++) {
            local anyType = this.selection.get_1(i).gdObject;
            local radians = ::Math.toRadians_1((polar ? anyType.Angle_0() : 0));
            local cos = ::Math.cos_1(radians);
            local sin = ::Math.sin_1(radians);
            local ox = ((x + (this.originX * ::Math.abs_1(anyType.scaleX))) - anyType.CenterX_0());
            local oy = ((y + (this.originY * ::Math.abs_1(anyType.scaleY))) - anyType.CenterY_0());
            local fraction = this.spriteHit_6(anyType, (((anyType.CenterX_0()).tofloat() + (ox * cos)) + (oy * sin)), (((anyType.CenterY_0()).tofloat() + (oy * cos)) - (ox * sin)), ((dx * cos) + (dy * sin)), ((dy * cos) - (dx * sin)), far);
            if ((far ? (fraction >= best) : (fraction <= best))) {
                best = fraction;
                found = i;
            }
        }
        if ((found < 0)) {
            return false;
        }
        this.variables.set_3(this.scene, this.p_1(5), (x + (best * dx)));
        this.variables.set_3(this.scene, this.p_1(6), (y + (best * dy)));
        if ((this.resultNode >= 0)) {
            local hits = this.state.picks_1(this.resultNode);
            foreach (target in ::jforeach(this.selection)) {
                hits.consider_1(target);
            }
            hits.include_1(this.selection.get_1(found));
        }
        this.pick_2(picked, this.selection.get_1(found));
        return true;
    }
}

::GDInstruction_RayMask <- class(::JObject) {
    static jclassname = "GDInstruction_RayMask";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    name = null;
    animation = 0;
    polygons = null;

    function initFields_GDInstruction_RayMask() {
            ;
            ;
            ;
    }
        

        function jinit_GDInstruction_RayMask_3(name, animation, polygons) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDInstruction_RayMask();
            this.name = name;
            this.animation = animation;
            this.polygons = polygons;
            return this;
        }
}

::GDInstruction_GDInstruction_Anon_change_1 <- class(::JObject) {
    static jclassname = "GDInstruction_GDInstruction_Anon_change_1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " Runnable ";
    jouter = null;

    function initFields_GDInstruction_GDInstruction_Anon_change_1() {
            ;
    }
        

        function jinit_GDInstruction_GDInstruction_Anon_change_1_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDInstruction_GDInstruction_Anon_change_1();
            this.jouter = jouter;
            return this;
        }
        

        function run_0() {
            try {
                this.jouter.execute_0();
            } catch (jcaught3v) {
                local jcaught3 = ::jcatch(jcaught3v);
                if (::jinstanceof(jcaught3, "Exception")) {
                    local error_ = jcaught3;
                throw ::IllegalStateException().jinit_IllegalStateException_1(error_);
                } else {
                    throw jcaught3;
                }
            }
        }
}


