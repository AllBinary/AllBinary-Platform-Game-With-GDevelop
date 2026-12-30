<?xml version="1.0" encoding="windows-1252"?>

<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

    <xsl:template name="objectsProperties" >
        <xsl:param name="enlargeTheImageBackgroundForRotation" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="instancesAsString" />

        //objects - all - //objectsAssign - objectsProperties - START
        <xsl:for-each select="objects" >
            //Object name = <xsl:value-of select="name" /> as <xsl:value-of select="type" /> - //With tags <xsl:for-each select="tags" >?</xsl:for-each> - //With variables <xsl:for-each select="variables" >?</xsl:for-each> - //With effects <xsl:for-each select="effects" >?</xsl:for-each>

            <xsl:if test="type = 'Sprite'" >
                <xsl:variable name="stringValue" select="string" />
                <xsl:variable name="name" select="name" />
                //Animation Total: <xsl:value-of select="count(animations)" />
                public final AnimationInterfaceFactoryInterface[] <xsl:value-of select="name" />AnimationInterfaceFactoryInterfaceArray;
                public final BasicAnimationInterfaceFactoryInterface[] <xsl:value-of select="name" />ProceduralAnimationInterfaceFactoryInterfaceArray;
                public final Rectangle <xsl:value-of select="name" />LayerInfo;
                public final Rectangle[][] <xsl:value-of select="name" />RectangleArrayOfArrays;

                                <xsl:variable name="layerName" ><xsl:value-of select="name" /></xsl:variable>

                                <xsl:variable name="parentGroupIfAny" >
                                    <xsl:call-template name="getGroupsForLayer" >
                                        <xsl:with-param name="layerName" ><xsl:value-of select="$layerName" /></xsl:with-param>
                                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                    </xsl:call-template>
                                </xsl:variable>
                                
                <xsl:variable name="groupInterfaceArray" >
                    <xsl:if test="string-length($parentGroupIfAny) > 0" >new Group[] {this.globals.<xsl:value-of select="$parentGroupIfAny" />GroupInterface, <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GroupInterface}</xsl:if>
                    <xsl:if test="string-length($parentGroupIfAny) = 0" >new Group[] {<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GroupInterface}</xsl:if>
                </xsl:variable>
                
                    <xsl:call-template name="objectsGroupsGDGameLayer" >
                        <xsl:with-param name="layerName" ><xsl:value-of select="$name" /></xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>
                
            </xsl:if>

            <xsl:if test="type != 'Sprite'" >
                <xsl:variable name="stringValue" select="string" />

                public final AnimationInterfaceFactoryInterface[] <xsl:value-of select="name" />AnimationInterfaceFactoryInterfaceArray;
                public final BasicAnimationInterfaceFactoryInterface[] <xsl:value-of select="name" />ProceduralAnimationInterfaceFactoryInterfaceArray;
                public final Rectangle <xsl:value-of select="name" />LayerInfo;
                public final Rectangle[][] <xsl:value-of select="name" />RectangleArrayOfArrays;

            </xsl:if>

        </xsl:for-each>
        //objects - all - //objectsAssign - objectsProperties - END
    </xsl:template>

    <xsl:template name="objectsAssign" >
        <xsl:param name="enlargeTheImageBackgroundForRotation" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="instancesAsString" />

                int colorAsInt = 0;
                BasicColor basicColor;
                int size = 0;
        
        //objects - all - //objectsAssign - START
        <xsl:for-each select="objects" >
            //Object name = <xsl:value-of select="name" /> as <xsl:value-of select="type" /> - //With tags <xsl:for-each select="tags" >?</xsl:for-each> - //With variables <xsl:for-each select="variables" >?</xsl:for-each> - //With effects <xsl:for-each select="effects" >?</xsl:for-each>

            <xsl:variable name="nativeDialog" select="type='GamepadTester::GamepadTester' or type='TextEntryObject::TextEntry' or type='WeaponHUD::WeaponHUD' or type='UpgradePicker::UpgradePicker' or type='GameOverDialog::GameOverDialog' or type='DialogueBox::DialogueBox' or type='CharacterSelector::CharacterSelector'
                    or (/game/layouts/objects/type='CharacterSelector::CharacterSelector' and contains('|Objectives::ObjectiveTracker|Objectives::MissionBanner|Objectives::MissionsDialog|InventoryUI::InventoryBar|InventoryUI::InventoryDialog|PauseMenu::PauseDialog|ObjectiveMarker::ObjectiveMarker|FloatingText::FloatingText|',concat('|',type,'|')))"/>
            <xsl:if test="type != 'PrimitiveDrawing::Drawer' and not($nativeDialog)" >
                <xsl:variable name="stringValue" select="string" />
                <xsl:variable name="name" select="name" />
                //Animation Total: <xsl:value-of select="count(animations)" />
                final AnimationInterfaceFactoryInterfaceComposite animationInterfaceFactoryInterfaceComposite<xsl:value-of select="position()" /> = (AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_ANIMATION_NAME);
                this.<xsl:value-of select="name" />AnimationInterfaceFactoryInterfaceArray = (AnimationInterfaceFactoryInterface[]) animationInterfaceFactoryInterfaceComposite<xsl:value-of select="position()" />.getAnimationInterfaceFactoryInterfaceArray();
                final BaseAnimationInterfaceFactoryInterfaceComposite baseAnimationInterfaceFactoryInterfaceComposite<xsl:value-of select="position()" /> = ((BaseAnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_PROCEDURAL_ANIMATION_NAME));
                this.<xsl:value-of select="name" />ProceduralAnimationInterfaceFactoryInterfaceArray = (BasicAnimationInterfaceFactoryInterface[]) baseAnimationInterfaceFactoryInterfaceComposite<xsl:value-of select="position()" />.getBasicAnimationInterfaceFactoryInterfaceArray();
                this.<xsl:value-of select="name" />LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_RECTANGLE_NAME);
                this.<xsl:value-of select="name" />RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_ANIMATION_NAME);

                                <xsl:variable name="layerName" ><xsl:value-of select="name" /></xsl:variable>

                                <xsl:variable name="parentGroupIfAny" >
                                    <xsl:call-template name="getGroupsForLayer" >
                                        <xsl:with-param name="layerName" ><xsl:value-of select="$layerName" /></xsl:with-param>
                                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                    </xsl:call-template>
                                </xsl:variable>
                                
                <xsl:variable name="groupInterfaceArray" >
                    <xsl:if test="string-length($parentGroupIfAny) > 0" >new Group[] {this.globals.<xsl:value-of select="$parentGroupIfAny" />GroupInterface, <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GroupInterface}</xsl:if>
                    <xsl:if test="string-length($parentGroupIfAny) = 0" >new Group[] {<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GroupInterface}</xsl:if>
                </xsl:variable>
                
                    <xsl:call-template name="objectsGroupsGDGameLayer" >
                        <xsl:with-param name="layerName" ><xsl:value-of select="$name" /></xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>
                
                final BasicArrayList <xsl:value-of select="name" />BehaviorList = new BasicArrayListD();
                
                <xsl:for-each select="behaviors" >
                //Behavior name=<xsl:value-of select="name" /> as <xsl:value-of select="type" />
                    <xsl:if test="type = 'PlatformBehavior::PlatformerObjectBehavior'" >

<!--     
              "gravity": 250,
              "jumpSpeed": 150,
              "jumpSustainTime": 0.2,
              "maxFallingSpeed": 200,
              "ladderClimbingSpeed": 100,
              "yGrabOffset": 0,
              //"maxSpeed": 100,
              //"acceleration": 400,
              "canGrabPlatforms": false,
              "deceleration": 400,
              "ignoreDefaultControls": false,
              "roundCoordinates": true,
              "slopeMaxAngle": 60,
              "xGrabTolerance": 10
-->
                
                //behaviorList.add(new GDPlatformerObjectBehavior());
                    </xsl:if>
                </xsl:for-each>

                <xsl:variable name="hasMoreThanOneImage" ><xsl:for-each select="animations" ><xsl:for-each select="directions/sprites/image" ><xsl:if test="position() != 1" >found</xsl:if></xsl:for-each></xsl:for-each></xsl:variable>

                <xsl:if test="type = 'TextObject::Text'" >
                    
                colorAsInt = this.basicColorUtil.getARGB(255, <xsl:for-each select="color" ><xsl:value-of select="r" />, <xsl:value-of select="g" />, <xsl:value-of select="b" />);</xsl:for-each>
                basicColor = this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt);

                //TextObject::Text - set the layer size from the initial text
                final CustomTextAnimationFactory <xsl:value-of select="name" />CustomTextAnimationFactory = (CustomTextAnimationFactory) this.<xsl:value-of select="name" />AnimationInterfaceFactoryInterfaceArray[0];
                <xsl:value-of select="name" />CustomTextAnimationFactory.basicColor = basicColor;
                this.<xsl:value-of select="name" />LayerInfo.setWidth((int) (<xsl:value-of select="name" />CustomTextAnimationFactory.getWidth() / scale));
                this.<xsl:value-of select="name" />LayerInfo.setHeight((int) (<xsl:value-of select="name" />CustomTextAnimationFactory.getHeight()));
                </xsl:if>

                <xsl:if test="type = 'PanelSpriteSlider::PanelSpriteSlider'" >

                colorAsInt = basicColorUtil.getARGB(255, <xsl:for-each select="childrenContent" ><xsl:for-each select="Label" ><xsl:for-each select="color" ><xsl:value-of select="r" />, <xsl:value-of select="g" />, <xsl:value-of select="b" />);</xsl:for-each></xsl:for-each></xsl:for-each>
                basicColor = this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt);

                //PanelSpriteSlider::PanelSpriteSlider - set the layer size from the initial text
                final SliderAnimationInterfaceFactory <xsl:value-of select="name" />SliderAnimationInterfaceFactory = (SliderAnimationInterfaceFactory) <xsl:value-of select="name" />AnimationInterfaceFactoryInterfaceArray[0];
                final AnimationInterfaceFactoryInterface[] <xsl:value-of select="name" />AnimationInterfaceFactoryInterfaceArray = <xsl:value-of select="name" />SliderAnimationInterfaceFactory.getBasicAnimationInterfaceFactoryInterfaceArray();
                final CustomTextAnimationFactory <xsl:value-of select="name" />CustomTextAnimationFactory = (CustomTextAnimationFactory) <xsl:value-of select="name" />AnimationInterfaceFactoryInterfaceArray[4];
                <xsl:value-of select="name" />CustomTextAnimationFactory.basicColor = basicColor;
                </xsl:if>

                <xsl:variable name="threedExclusionsFound" ><xsl:for-each select="/game/properties/threedExclusions" ><xsl:if test="name = $name" >found</xsl:if></xsl:for-each></xsl:variable>

                this.<xsl:value-of select="name" />GDGameLayerFactory = new GDCustomGameLayerFactory(
                    NullAnimationFactory.getFactoryInstance(),
                    <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList,
                    <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerDestroyedList,
                    <xsl:value-of select="$groupInterfaceArray" />,
                    <xsl:value-of select="name" />BehaviorList,
                    this.<xsl:value-of select="name" />AnimationInterfaceFactoryInterfaceArray,
                    this.<xsl:value-of select="name" />ProceduralAnimationInterfaceFactoryInterfaceArray,
                    this.<xsl:value-of select="name" />LayerInfo,
                    this.<xsl:value-of select="name" />RectangleArrayOfArrays
                    <!-- Baked panels use a static sprite on desktop, Android and PlayN. -->
                    <xsl:variable name="hasMoreThanOneImageOrRotationDisabled" ><xsl:if test="(topMargin and bottomMargin and count(animations/directions/sprites)=1 and starts-with(animations/directions/sprites/image,'gdpanel')) or gdStaticSprite='true' or (count(animations/directions/sprites)=1 and name=../events//actions[type/value='SetAngle' and parameters[contains(.,'DeviceSensors::')]]/parameters[1]) or fixedPanelSize='true' or contains($hasMoreThanOneImage, 'found')" >found</xsl:if><xsl:if test="/game/properties/custom[name = name and rotation]" >found</xsl:if></xsl:variable>
                    <xsl:choose>
                        <xsl:when test="type = 'PanelSpriteSlider::PanelSpriteSlider'" >, GDSliderAnimationBehaviorFactory.getInstance()</xsl:when>
                        <xsl:when test="type = 'TextInput::TextInputObject'" >, GDTextInputAnimationBehaviorFactory.getInstance()</xsl:when>
                        <xsl:when test="type = 'TextObject::Text' or type = 'TiledSpriteObject::TiledSprite' or type = 'ParticleSystem::ParticleEmitter' or type = 'TileMap::TileMap' or type = 'TileMap::CollisionMask' or type = 'TileMap::SimpleTileMap' or type = 'Scene3D::Cube3DObject' or type = 'Scene3D::Model3DObject'" >, GDAnimationBehaviorBaseFactory.getInstance()</xsl:when>
                        <xsl:when test="contains(name, 'btn_')" ><xsl:if test="type = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick'" >, GDSoftJoystickAnimationBehaviorBaseFactory.getInstance()</xsl:if><xsl:if test="not(type = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick')" >, GDAnimationBehaviorBaseFactory.getInstance()</xsl:if></xsl:when>
                        <xsl:when test="contains($hasMoreThanOneImageOrRotationDisabled, 'found')" >, <xsl:if test="contains($threedExclusionsFound, 'found')" >GDIndividualAnimationBehaviorFactory.getInstance()</xsl:if><xsl:if test="not(contains($threedExclusionsFound, 'found'))" >isThreed ? GDRotationBehaviorFactory.getInstance() : GDIndividualAnimationBehaviorFactory.getInstance()</xsl:if></xsl:when>
                        <xsl:when test="type = 'Sprite'" >, GDRotationBehaviorFactory.getInstance()</xsl:when>
                        <xsl:when test="/game/eventsFunctionsExtensions[name=substring-before(current()/type,'::')]/eventsBasedObjects[name=substring-after(current()/type,'::')]">, GDAnimationBehaviorBaseFactory.getInstance()</xsl:when>
                        <xsl:otherwise>
                            //Otherwise - objectsProperties - <xsl:value-of select="type" />
                        </xsl:otherwise>
                    </xsl:choose>
            

                    ) 
                    <xsl:if test="type = 'TextObject::Text'" >
                    {

                        private final PointFactory pointFactory = PointFactory.getInstance();

                        @Override
                        public Rectangle init(final GDObject gdObject, final float scaleX, final float scaleY) {
                            //text animation sizing
                            //this.logUtil.putF("CustomTextAnimation", this, "init");
                            final CustomTextAnimationFactory customTextAnimationFactory = (CustomTextAnimationFactory) this.animationInterfaceFactoryInterfaceArray[0];

                            gdObject.width = (int) (<xsl:value-of select="name" />CustomTextAnimationFactory.getWidth() / scale);
                            gdObject.height = (int) (customTextAnimationFactory.getHeight());

                            final Rectangle rectangle = new Rectangle(
                                this.pointFactory.ZERO_ZERO,
                                (int) (this.layerInfo.getWidth()), 
                                (int) (this.layerInfo.getHeight())
                            );
                                                
                            return rectangle;
                        }

                    }</xsl:if>;

            </xsl:if>

            <!-- Native dialogs have no sprite image or procedural image composite. -->
            <xsl:if test="type = 'PrimitiveDrawing::Drawer' or $nativeDialog" >
                <xsl:variable name="stringValue" select="string" />

                this.<xsl:value-of select="name" />AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {
                    NullRotationAnimationFactory.getFactoryInstance()
                };
                this.<xsl:value-of select="name" />ProceduralAnimationInterfaceFactoryInterfaceArray = new ProceduralAnimationInterfaceFactoryInterface[0];
                this.<xsl:value-of select="name" />LayerInfo = new Rectangle(
                                pointFactory.createXY(0, 0),
                                0, 0
                                );
                this.<xsl:value-of select="name" />RectangleArrayOfArrays = new Rectangle[0][0];

                final BasicArrayList <xsl:value-of select="name" />BehaviorList = new BasicArrayListD();
                
                //PrimitiveDrawing::Drawer - factory
                this.<xsl:value-of select="name" />GDGameLayerFactory = new GDCustomGameLayerFactory(

                <xsl:variable name="name" ><xsl:value-of select="name" /></xsl:variable>
                
                <xsl:variable name="groupsForLayer" >
                    <xsl:call-template name="getGroupsForLayer" >
                        <xsl:with-param name="layerName" ><xsl:value-of select="$name" /></xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>
                </xsl:variable>
                
                <xsl:variable name="primitiveDrawingEventsUsedByObject" >
                    <xsl:for-each select="/game">
                        <xsl:for-each select="layouts" >
                            <xsl:variable name="layoutIndex2" select="position() - 1" />
                            <xsl:call-template name="primitiveDrawingEventsUsedByObject" >
                                <xsl:with-param name="object" ><xsl:value-of select="$name" /></xsl:with-param>
                            </xsl:call-template>
                            <xsl:call-template name="primitiveDrawingEventsUsedByObject" >
                                <xsl:with-param name="object" ><xsl:value-of select="$groupsForLayer" /></xsl:with-param>
                            </xsl:call-template>
                        </xsl:for-each>
                    </xsl:for-each>

                    <xsl:for-each select="//externalEvents">
                            <xsl:call-template name="primitiveDrawingEventsUsedByObject" >
                                <xsl:with-param name="object" ><xsl:value-of select="$name" /></xsl:with-param>
                            </xsl:call-template>
                            <xsl:call-template name="primitiveDrawingEventsUsedByObject" >
                                <xsl:with-param name="object" ><xsl:value-of select="$groupsForLayer" /></xsl:with-param>
                            </xsl:call-template>
                    </xsl:for-each>

                </xsl:variable>

                //primitiveDrawingEventsUsedByObject=<xsl:value-of select="$primitiveDrawingEventsUsedByObject" />
                <xsl:text>&#10;</xsl:text>
                <xsl:choose>
                <xsl:when test="$nativeDialog">
                    NullAnimationFactory.getFactoryInstance(),
                </xsl:when>
                <xsl:when test="ancestor::layouts[1]//actions[type/value='SwipeGesture::DrawSwipe' and parameters[2]=$name]">
                    new GDPrimitiveDrawingAnimationFactory(true,false,1,0xffffff,0),
                </xsl:when>
                <xsl:when test="contains($primitiveDrawingEventsUsedByObject,'PrimitiveDrawing::OutlineOpacity,') or (contains($primitiveDrawingEventsUsedByObject,'PrimitiveDrawing::Circle,') or contains($primitiveDrawingEventsUsedByObject,'PrimitiveDrawing::Line,')) and not(contains($primitiveDrawingEventsUsedByObject,'PrimitiveDrawing::Rectangle') or contains($primitiveDrawingEventsUsedByObject,'PrimitiveDrawing::LineV2'))">
                    <xsl:variable name="drawer" select="(/game/objects[name=$name] | /game/layouts/objects[name=$name])[1]"/>
                    new GDPrimitiveDrawingAnimationFactory(<xsl:value-of select="$drawer/absoluteCoordinates='true'"/>, <xsl:value-of select="not($drawer/fillOpacity=0)"/>,
                        <xsl:choose><xsl:when test="$drawer/outlineOpacity=0">0</xsl:when><xsl:when test="$drawer/outlineSize"><xsl:value-of select="round($drawer/outlineSize)"/></xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>,
                        <xsl:choose><xsl:when test="$drawer/outlineColor/r"><xsl:value-of select="$drawer/outlineColor/r * 65536 + $drawer/outlineColor/g * 256 + $drawer/outlineColor/b"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                        <xsl:choose><xsl:when test="$drawer/fillColor/r"><xsl:value-of select="$drawer/fillColor/r * 65536 + $drawer/fillColor/g * 256 + $drawer/fillColor/b"/></xsl:when><xsl:otherwise>16777215</xsl:otherwise></xsl:choose>,
                        <xsl:value-of select="not($drawer/clearBetweenFrames='false')"/>),
                </xsl:when>
                <xsl:when test="contains($primitiveDrawingEventsUsedByObject, 'PrimitiveDrawing::Rectangle')" >
                    new GDRectOnlyPrimitiveDrawingAnimationFactory(),
                </xsl:when>
                <xsl:when test="contains($primitiveDrawingEventsUsedByObject, 'PrimitiveDrawing::LineV2')" >
                    new GDPrimitiveDrawingLinesOnlyAnimationFactory(),
                </xsl:when>
                <xsl:otherwise>
                    //This is the default and means the Object is not actually used.
                    <xsl:text>&#10;</xsl:text>
                    new GDRectOnlyPrimitiveDrawingAnimationFactory(),
                </xsl:otherwise>
                </xsl:choose>

                    <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList,
                    <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerDestroyedList,
                    new Group[] {<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GroupInterface},
                    <xsl:value-of select="name" />BehaviorList,
                    this.<xsl:value-of select="name" />AnimationInterfaceFactoryInterfaceArray,
                    this.<xsl:value-of select="name" />ProceduralAnimationInterfaceFactoryInterfaceArray,
                    this.<xsl:value-of select="name" />LayerInfo,
                    this.<xsl:value-of select="name" />RectangleArrayOfArrays,
                    GDAnimationBehaviorBaseFactory.getInstance());

                //<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList.add(<xsl:value-of select="name" />GDGameLayer);

                //this.<xsl:value-of select="name" />GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;

            </xsl:if>

        </xsl:for-each>
        //objects - all - //objectsAssign - END
    </xsl:template>

    <xsl:template name="primitiveDrawingEventsUsedByObject" >
        <xsl:param name="object" />
        
        <xsl:for-each select="events" >
        <xsl:for-each select="actions" >
            <xsl:variable name="typeValue" ><xsl:value-of select="type/value" /></xsl:variable>
            <xsl:if test="contains($typeValue, 'PrimitiveDrawing::')" >
                <xsl:variable name="param" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
<!--                //object = param? <xsl:value-of select="$object" /> =? <xsl:value-of select="$param" />-->
                <xsl:if test="$object = $param" >//<xsl:value-of select="$typeValue" />,</xsl:if>
            </xsl:if>
        </xsl:for-each>

        <xsl:call-template name="primitiveDrawingEventsUsedByObject" >
            <xsl:with-param name="object" ><xsl:value-of select="$object" /></xsl:with-param>
        </xsl:call-template>

        </xsl:for-each>        
        
    </xsl:template>

    <xsl:template name="getGroupsForLayer" >
        <xsl:param name="layerName" />
        <xsl:param name="layoutIndex" />
    
        <xsl:for-each select="/game">
            <xsl:for-each select="layouts" >
                <xsl:variable name="layoutIndex2" select="position() - 1" />
                <xsl:if test="number($layoutIndex2) = $layoutIndex" >
                    <xsl:for-each select="objectsGroups[objects/name = $layerName][1]">
                        <xsl:variable name="groupName"><xsl:value-of select="name" /></xsl:variable>
                        <xsl:for-each select="objects" >
                            <xsl:if test="name = $layerName" >
                                <xsl:value-of select="$groupName" />
                            </xsl:if>
                        </xsl:for-each>
                    </xsl:for-each>
                </xsl:if>
            </xsl:for-each>
        </xsl:for-each>
                                
    </xsl:template>

    <xsl:template name="objectsGroupsGDGameLayer" >
        <xsl:param name="layerName" />
        <xsl:param name="layoutIndex" />

<!--                //objectsGroupsGDGameLayer - START
                <xsl:for-each select="/game">
                    <xsl:for-each select="layouts" >
                        <xsl:variable name="layoutIndex2" select="position() - 1" />
                        <xsl:if test="number($layoutIndex2) = $layoutIndex" >
                            
                            <xsl:for-each select="objectsGroups" >
                                <xsl:for-each select="objects" >
                                    <xsl:if test="name = $layerName" >
                //this.<xsl:value-of select="$layerName" />GroupInterface = <xsl:value-of select="$layerName" />GroupInterface;
                                    </xsl:if>
                                </xsl:for-each>
                            </xsl:for-each>

                        </xsl:if>
                    </xsl:for-each>
                </xsl:for-each>
                //objectsGroupsGDGameLayer - END-->

    </xsl:template>

</xsl:stylesheet>
