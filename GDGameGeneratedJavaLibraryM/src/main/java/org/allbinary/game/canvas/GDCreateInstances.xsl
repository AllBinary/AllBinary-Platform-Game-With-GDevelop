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

<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >

    <xsl:import href="./GDInstructionLiteral.xsl"/>

    <xsl:template name="createInstancesCalls" >
        <xsl:param name="layoutIndex" />
        <xsl:param name="layoutType" />

        <xsl:for-each select="instances" >
            <xsl:variable name="createInstanceIndex" select="number(position() - 1)" />
                    //instances create - START
        GD<xsl:value-of select="$layoutIndex" />Game<xsl:value-of select="$layoutType" /><xsl:value-of select="$createInstanceIndex" />CreateInstance.getInstance().init(<xsl:if test="$layoutType = 'External'" >this.</xsl:if>imageResources, <xsl:if test="$layoutType = 'External'" >this.</xsl:if>resources);
                    //instances create - END
        </xsl:for-each>

    </xsl:template>
        
    <xsl:template name="createInstance" >
        <xsl:param name="layoutIndex" />
        <xsl:param name="createInstanceIndex" />
        <xsl:param name="selectedPlacement" select="instances[position() = number($createInstanceIndex) + 1]"/>

        <!-- Camera events move the viewport at run time. Initial positions are scene coordinates. -->
                    
        <xsl:call-template name="globalZoomCameraActions" >
            <xsl:with-param name="baseLayer" >true</xsl:with-param>
        </xsl:call-template>
                
        <xsl:variable name="hasCentreCamera" ><xsl:for-each select="events" ><xsl:for-each select="actions" ><xsl:if test="type/value = 'CentreCamera' or type/value = 'CenterCameraOnObject'" >found</xsl:if></xsl:for-each></xsl:for-each></xsl:variable>
        
                    //instances create - START
                    //this.logUtil.putF(this.commonStrings.START, this, CREATE_INSTANCES);
                    
                    //Create - Instances - START
                    final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
                    final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
                    
                    <xsl:for-each select="$selectedPlacement[not(ancestor::layouts) or name=ancestor::layouts[1]/objects/name or name=/game/objects/name]" >
                        <xsl:if test="self::instances" >
                        <xsl:variable name="nodeIdAsString" >nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> </xsl:variable>
                        <xsl:variable name="name" select="name" />
                        <xsl:variable name="gameOver" select="/game/eventsFunctionsExtensions[name='GameOverDialog']/eventsBasedObjects[name='GameOverDialog' and current()/name=current()/../objects[type='GameOverDialog::GameOverDialog']/name]"/>
                        <xsl:variable name="hudVariant" select="../objects[name=$name and type='WeaponHUD::WeaponHUD']/variant"/>
                        <xsl:variable name="orientationBounds" select="/game/eventsFunctionsExtensions[name='ScreenOrientationChecker']/eventsBasedObjects[name='ScreenOrientationChecker' and current()/name=current()/../objects[type='ScreenOrientationChecker::ScreenOrientationChecker']/name]"/>
                        <xsl:variable name="widget" select="../objects[name=$name and string-length(variant) &gt; 0 and contains(type,'::')]"/>
                        <xsl:variable name="widgetBounds" select="/game/eventsFunctionsExtensions[name=substring-before($widget/type,'::')]/eventsBasedObjects[name=substring-after($widget/type,'::')]/variants[name=$widget/variant and areaMaxX &gt; areaMinX and areaMaxY &gt; areaMinY]"/>
                        <xsl:variable name="nativeBounds" select="$gameOver | $orientationBounds | $widgetBounds | /game/eventsFunctionsExtensions[name='WeaponHUD']/eventsBasedObjects[name='WeaponHUD']/variants[name=$hudVariant]"/>
                        <xsl:variable name="colonName" >:<xsl:value-of select="name" /></xsl:variable>

                        //name=<xsl:value-of select="name" /> layer=<xsl:value-of select="layer" />
                                                
                        //Create - btn_ - START
                        <xsl:text>&#10;</xsl:text>
                        if(true) {
                            //this.logUtil.putF("<xsl:value-of select="$name" />", this, this.commonStrings.CONSTRUCTOR);
                            <xsl:variable name="naturalSpriteSize" select="not(contains(name, 'btn_')) and customSize='false' and (name=../objects[type='Sprite']/name or name=/game/objects[type='Sprite']/name)"/>
                            <xsl:if test="contains(name, 'btn_')" >
                        //btn_ - found
                        final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationTouchImageResources touchImageResources = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationTouchImageResources.getInstanceOrCreate();
                                <xsl:if test="height = 0 or width = 0 or not(height) or not(width)" >
                        //final int width = (int) (touchImageResources.<xsl:value-of select="name" />Width(0) / 1.44f);
                        //final int height = (int) (touchImageResources.<xsl:value-of select="name" />Height(0) / 1.44f);
                        <xsl:if test="contains(name, 'joystick_')" >final float joystickScale = GDConfig.getInstance().getScale();</xsl:if>
                        final float tempJoystickX = touchImageResources.<xsl:value-of select="name" />Width(0) * scaleTouchButtons<xsl:if test="contains(name, 'joystick_')" > * joystickScale</xsl:if>;
                        final float tempJoystickY = touchImageResources.<xsl:value-of select="name" />Height(0) * scaleTouchButtons<xsl:if test="contains(name, 'joystick_')" > * joystickScale</xsl:if>;
                        final int width = (int) tempJoystickX;
                        final int height = (int) tempJoystickY;
                                </xsl:if>
                                <xsl:if test="not($naturalSpriteSize) and height != 0 and width != 0" >
                        //final int width = (int) (<xsl:value-of select="width" /> * 1.44f);
                        //final int height = (int) (<xsl:value-of select="height" /> * 1.44f);
                        final float tempNotZeroX = <xsl:value-of select="width" /> * scaleTouchButtons;
                        final float tempNotZeroY = <xsl:value-of select="height" /> * scaleTouchButtons;
                        final int width = (int) tempNotZeroX;
                        final int height = (int) tempNotZeroY;
                                </xsl:if>
                        final float customScale = scaleTouchButtons;
                            </xsl:if>                            
                            <xsl:if test="not(contains(name, 'btn_'))" >
                        //btn_ - not
                                <xsl:if test="$nativeBounds and (height = 0 or width = 0 or not(height) or not(width))">
                        final int width = <xsl:value-of select="round($nativeBounds/areaMaxX - sum($nativeBounds/areaMinX))"/>;
                        final int height = <xsl:value-of select="round($nativeBounds/areaMaxY - sum($nativeBounds/areaMinY))"/>;
                                </xsl:if>
                                <xsl:if test="not($nativeBounds) and ($naturalSpriteSize or height = 0 or width = 0 or not(height) or not(width))" >
                        //final int width = (int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />Rectangle.getWidth() / 1.44f);
                        //final int height = (int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />Rectangle.getHeight() / 1.44f);
                        final int width = (int) <xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />Rectangle.getWidth();
                        final int height = (int) <xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />Rectangle.getHeight();
                                </xsl:if>
                                <xsl:if test="not($naturalSpriteSize) and height != 0 and width != 0" >
                        //final int width = (int) (<xsl:value-of select="width" /> * 1.44f);
                        //final int height = (int) (<xsl:value-of select="height" /> * 1.44f);
                        final int width = (int) <xsl:value-of select="width" />;
                        final int height = (int) <xsl:value-of select="height" />;
                                </xsl:if>
                        final float customScale = 1.0f;

                            </xsl:if>
                            
                        <xsl:variable name="dropTarget" select="../objects[name=$name and type='Sprite' and count(animations/directions/sprites)=1 and name=../events//conditions[type/value='CollisionNP' and ancestor::events/conditions[type/value='DraggableBehavior::Dropped']]/parameters[2]]"/>
                        <xsl:variable name="dropOrigin" select="$dropTarget/animations/directions/sprites/originPoint"/>
                        <!-- Multi-frame rows paint from the top left. Convert a shared manual
                             center origin once at placement, before scaling the scene. -->
                        <xsl:variable name="spriteRows" select="(../objects | /game/objects)[name=$name and type='Sprite'
                            and animations/directions/sprites[2] and not(animations/directions[2])]/animations/directions/sprites"/>
                        <xsl:variable name="rowOrigin" select="$spriteRows[1]/originPoint"/>
                        <xsl:choose>
                            <xsl:when test="$naturalSpriteSize and angle=0 and $rowOrigin[x!=0 or y!=0] and
                                    not($spriteRows[not(originPoint/x=$rowOrigin/x and originPoint/y=$rowOrigin/y and
                                         centerPoint/automatic='false' and centerPoint/x=$rowOrigin/x and centerPoint/y=$rowOrigin/y)])">
                                final double tempX = (<xsl:value-of select="x"/> - <xsl:value-of select="$rowOrigin/x"/>) * baseLayerScale;
                                final double tempY = (<xsl:value-of select="y"/> - <xsl:value-of select="$rowOrigin/y"/>) * baseLayerScale;
                            </xsl:when>
                            <xsl:when test="$dropOrigin[x!=0 or y!=0] and customSize='true'">
                                final double tempX = (<xsl:value-of select="x"/> - <xsl:value-of select="$dropOrigin/x"/> * (double)width / Math.max(1,imageResources.<xsl:value-of select="$name"/>Rectangle.getWidth())) * baseLayerScale;
                                final double tempY = (<xsl:value-of select="y"/> - <xsl:value-of select="$dropOrigin/y"/> * (double)height / Math.max(1,imageResources.<xsl:value-of select="$name"/>Rectangle.getHeight())) * baseLayerScale;
                            </xsl:when>
                            <xsl:when test="../objects[name=$name and gdWorldMap='true']">
                                final double tempX = <xsl:value-of select="x"/>;
                                final double tempY = <xsl:value-of select="y"/>;
                            </xsl:when>
                            <xsl:otherwise>
                                final double tempX = <xsl:value-of select="x" /> * baseLayerScale;
                                final double tempY = <xsl:value-of select="y" /> * baseLayerScale;
                            </xsl:otherwise>
                        </xsl:choose>
                        final int <xsl:value-of select="name" />X = (int) tempX;
                        final int <xsl:value-of select="name" />Y =
                        <xsl:choose>
                            <xsl:when test="contains($hasCentreCamera, 'found') and contains(name, 'btn_') and (y = 506 or y = 415)">
                                //btn_ - Hack - for android orientation change.
                                 (int) <xsl:if test="y = 506" >gameTickDisplayInfoSingleton.getLastHeight() - (touchImageResources.<xsl:value-of select="name" />Height(0) + (touchImageResources.<xsl:value-of select="name" />Height(0) / 100));</xsl:if>
                                <xsl:if test="y = 415" >gameTickDisplayInfoSingleton.getLastHeight() - (2 * (touchImageResources.<xsl:value-of select="name" />Height(0) + (touchImageResources.<xsl:value-of select="name" />Height(0) / 100)));</xsl:if>
                            </xsl:when>
                            <xsl:otherwise>(int) tempY;</xsl:otherwise>
                        </xsl:choose>

                        if(<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY) {
                            <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList.ensureCapacity(1);
                        }

                        //LayoutBuilder
                        <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$name" /></xsl:variable>
                        final <xsl:value-of select="$gdObjectFactory" /><xsl:text> </xsl:text><xsl:value-of select="name" /> = (<xsl:value-of select="$gdObjectFactory" />) <xsl:call-template name="objectFactoryFromProperty" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />GDObjectFactory.get(
                        width, height,
                        <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_OBJECT_NAME);

                        <xsl:value-of select="name" />.set(StringUtil.getInstance().EMPTY_STRING, <xsl:value-of select="name" />X, 
                        <xsl:value-of select="name" />Y, 
                    //Create - Instances - //zOrder - <xsl:value-of select="zOrder" />
                    //layer=<xsl:value-of select="layer" /> (Base Layer is emtpy)
                    <xsl:choose>
                        <xsl:when test="string(layer) and ../layers[1]/name=layer and ../layers[name='']/preceding-sibling::layers/name=layer">
                            <xsl:call-template name="lowerPlacementDepth"/>
                        </xsl:when>
                        <xsl:when test="contains(layer, 'Below') or contains(layer, 'touch') or (layer='Background' and ../layers[1]/name=layer)"><xsl:value-of select="zOrder"/></xsl:when>
                        <xsl:when test="zOrder=0 and layer='' and ../objects[name=current()/name and type='TiledSpriteObject::TiledSprite'] and ../events//actions[type/value='SnapToGrid::SnapObjectToVirtualGrid']">0</xsl:when>
                        <xsl:when test="../objects[name=current()/name and gdChoices] and ../layers[name='']/following-sibling::layers/name=layer"><xsl:value-of select="1000000 + zOrder"/></xsl:when>
                        <xsl:when test="string(layer) and ../layers[name='']/following-sibling::layers/name=layer
                                and not(../objects[gdChoices]) and ../layers[name='']/following-sibling::layers[
                                not(contains(name,'Below') or contains(name,'touch') or contains(name,'Above') or contains(name,'Overlay') or contains(name,'UI') or contains(name,'gui') or contains(name,'Top'))]">
                            <xsl:call-template name="upperPlacementDepth"/>
                        </xsl:when>
                        <xsl:when test="contains(layer, 'Above')"><xsl:value-of select="zOrder + 400"/></xsl:when>
                        <xsl:when test="contains(layer, 'Overlay') or contains(layer, 'UI') or contains(layer, 'gui')"><xsl:value-of select="zOrder + 600"/></xsl:when>
                        <xsl:when test="contains(layer, 'Top')"><xsl:value-of select="zOrder + 800"/></xsl:when>
                        <xsl:otherwise><xsl:value-of select="zOrder + 200"/></xsl:otherwise>
                    </xsl:choose>);
                    <xsl:value-of select="name"/>.gdLayerName = "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="translate(layer, '&#13;&#10;', '  ')"/></xsl:call-template>";
                    <xsl:if test="ancestor::externalLayouts">
                    this.globals.instructions.offsetExternalObject(<xsl:value-of select="name"/>);
                    </xsl:if>
                    this.globals.instructions.registerPlacementDepth(<xsl:value-of select="name"/>, <xsl:value-of select="sum(zOrder)"/>, <xsl:value-of select="/game/properties/useDeprecatedZeroAsDefaultZOrder='true'"/>);
                                                
                        <xsl:value-of select="name" />.customScale = customScale;

                        final int index = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList.size();

                        final StringMaker stringBuilder = new StringMaker();
                        //stringBuilder.delete(0, stringBuilder.length());
                                                
                        //<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDObjectList.add(<xsl:value-of select="name" />);

                            <xsl:if test="initialVariables" >
                            <xsl:variable name="declaredVariables" select="ancestor::layouts[1]/objects[name=$name]/variables/name | /game/objects[name=$name]/variables/name"/>
                            <xsl:if test="initialVariables[not(name=$declaredVariables)]">
                            final GDInstructionVariables placementVariables = this.globals.instructions.variables;
                            </xsl:if>
                            class CreateInstanceGDInitialVariables extends GDInitialVariables {
                                
                                @Override
                                public void reset() {
                            <xsl:for-each select="initialVariables" >//initialVariables - //<xsl:value-of select="type" /> - //<xsl:value-of select="name" /> - //<xsl:value-of select="value" />
                            <xsl:text>&#10;</xsl:text>
                            <xsl:choose>
                                <xsl:when test="not(name=$declaredVariables)">
                                    placementVariables.putDynamic(<xsl:value-of select="$name"/>, "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="name"/></xsl:call-template>", <xsl:choose>
                                        <xsl:when test="type='number' and number(value)=number(value)"><xsl:value-of select="value"/></xsl:when>
                                        <xsl:when test="type='boolean'"><xsl:value-of select="value='true' or value='1'"/></xsl:when>
                                        <xsl:otherwise>"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="translate(value, '&#13;&#10;', '  ')"/></xsl:call-template>"</xsl:otherwise>
                                    </xsl:choose>);
                                </xsl:when>
                                <xsl:otherwise>
<xsl:text>                  </xsl:text><xsl:value-of select="$name" />.<xsl:value-of select="name" /> = <xsl:choose>
                                    <xsl:when test="type = 'string' and (number(value) != value or ancestor::layouts[1]/objects[name=$name]/variables[name=current()/name and type='string' and (number(value)!=number(value) or /game//actions[type/value='SetStringObjectVariable' and parameters[1]=$name and parameters[2]=current()/name])] or /game/objects[name=$name]/variables[name=current()/name and type='string' and (number(value)!=number(value) or /game//actions[type/value='SetStringObjectVariable' and parameters[1]=$name and parameters[2]=current()/name])]) and not(starts-with(value, '&quot;') and substring(value, string-length(value)) = '&quot;')">"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="translate(value, '&#13;&#10;', '  ')"/></xsl:call-template>"</xsl:when>
                                    <xsl:otherwise><xsl:value-of select="value"/></xsl:otherwise>
                                </xsl:choose>;
                                </xsl:otherwise>
                            </xsl:choose>
                            <xsl:text>&#10;</xsl:text>
                            </xsl:for-each>
                                }
                            };

                            <xsl:value-of select="$name" />.initialVariables = new CreateInstanceGDInitialVariables();
                            <xsl:value-of select="$name" />.initialVariables.reset();
                            </xsl:if>

                        <xsl:if test="contains(name, 'btn_')" >
                        //btn_ - //Rectangle
                        //Touch Rectangle
                        //final Rectangle <xsl:value-of select="name" />Rectangle = new Rectangle(
                        //    pointFactory.createXY(<xsl:value-of select="name" />.xP, <xsl:value-of select="name" />.yP),
                        //    (int) (<xsl:value-of select="name" />.Width(this.globals.graphics) * scaleTouchButtons), (int) (<xsl:value-of select="name" />.Height(this.globals.graphics) * scaleTouchButtons));
                        //<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />RectangleList.add(<xsl:value-of select="name" />Rectangle);
                        </xsl:if>
                        
                        <!-- A touch control that is a picture over a 3D scene keeps its share of the window height, as adaptWidth does it -->
                        <xsl:variable name="touchControl" select="ancestor::layouts[1]/objects[name=current()/name and (type='SpriteMultitouchJoystick::SpriteMultitouchJoystick' or behaviors[type='SpriteMultitouchJoystick::MultitouchButton' or type='MultitouchJoystick::MultitouchButton'])]"/>
                        <xsl:variable name="windowScale" ><xsl:if test="/game/properties/fingerControls = 'true' and ($touchControl or /game/properties/threedExclusions[name=current()/name and windowScale='true']) and height != 0 and width != 0 and /game/properties/sizeOnStartupMode='adaptWidth' and /game/properties/windowHeight &gt; 0 and /game/properties/threedExclusions[name=current()/name]" > * this.gdUtil.getWindowHeightScale(<xsl:value-of select="/game/properties/windowHeight" />)</xsl:if></xsl:variable>
                        final GDGameLayer <xsl:value-of select="name" />GDGameLayer = <xsl:call-template name="globalResource" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerFactory.create(<xsl:value-of select="$layoutIndex" />, stringBuilder.append(<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index).toString(), <xsl:value-of select="name" />, 
                        scale<xsl:value-of select="$windowScale" />, scale<xsl:value-of select="$windowScale" />,     
                        GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS); //<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDConditionWithGroupActions);
                        <xsl:value-of select="name" />GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                        <xsl:variable name="initialInput" select="(ancestor::layouts[1]/objects[name=current()/name and type='TextInput::TextInputObject'] | /game/objects[name=current()/name and type='TextInput::TextInputObject'])/content/initialValue"/>
                        <xsl:if test="string-length($initialInput) &gt; 0">
                        <xsl:value-of select="name"/>GDGameLayer.setText("<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="$initialInput"/></xsl:call-template>");
                        </xsl:if>
                        <xsl:variable name="initialAnimation" select="numberProperties[name='animation']/value"/>
                        <xsl:if test="(../objects | /game/objects)[name=current()/name and (bbText='true' or type='BBText::BBText') and content/visible='false']">
                        <xsl:value-of select="name"/>GDGameLayer.setVisible(false);
                        </xsl:if>
                        <xsl:variable name="sprite" select="ancestor::layouts[1]/objects[name=current()/name and type='Sprite'] | /game/objects[name=current()/name and type='Sprite']"/>
                        <!-- Group hit tests and initial centering need the glyph bounds before the first event. -->
                        <xsl:if test="not(customSize='true') and name=ancestor::layouts[1]/objectsGroups/objects/name">
                            <xsl:for-each select="$sprite/gdBitmap">
                            <xsl:value-of select="$name"/>GDGameLayer.initBitmapText("<xsl:value-of select="atlas"/>","<xsl:value-of select="metrics"/>",
                                    <xsl:value-of select="scale"/>,<xsl:value-of select="wrap"/>,<xsl:value-of select="tint"/>,"<xsl:value-of select="initial"/>");
                            <xsl:value-of select="$name"/>.updateSize(<xsl:value-of select="$name"/>GDGameLayer.bitmapText.width(), <xsl:value-of select="$name"/>GDGameLayer.bitmapText.height());
                            <xsl:value-of select="$name"/>GDGameLayer.updateSize();
                            </xsl:for-each>
                        </xsl:if>
                        <xsl:variable name="centeredText" select="../objects[type='TextObject::Text' and (content/textAlignment='center' or textAlignment='center') and content/verticalTextAlignment='center']"/>
                        <xsl:if test="customSize='true' and width&gt;0 and height&gt;0 and name=$centeredText/name">
                        <xsl:value-of select="name"/>GDGameLayer.configureCenteredText(width, height);
                        </xsl:if>
                        <xsl:if test="$sprite[leftMargin and rightMargin and topMargin and bottomMargin] and count($sprite/animations/directions/sprites)=1 and
                                ../instances[name=$centeredText/name and layer=current()/layer and x=current()/x and width=current()/width and height=current()/height and number(y)=current()/y+current()/height div 2]">
                        <xsl:value-of select="name"/>GDGameLayer.configureTextBackdrop("<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="$sprite/animations/directions/sprites/image"/></xsl:call-template>");
                        </xsl:if>
                        <xsl:if test="$initialAnimation &gt; 0 and $initialAnimation &lt; count($sprite/animations)">
                        <xsl:value-of select="name" />.animation = <xsl:value-of select="floor($initialAnimation)"/>;
                        </xsl:if>
                        //this.logUtil.putF("<xsl:value-of select="$nodeIdAsString" /> for <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList.add(<xsl:value-of select="name" />GDGameLayer); at: 0", this, this.commonStrings.PROCESS);
                        <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList.add(<xsl:value-of select="name" />GDGameLayer);
                        <xsl:variable name="rayGroup" select="../objectsGroups[name=../events//conditions[type/value='Raycast']/parameters[1]]"/>
                        <xsl:if test="$sprite and number(angle)=number(angle) and number(angle)!=0 and $rayGroup/objects/name=name">
                        <xsl:value-of select="name"/>.setAngle((short)<xsl:value-of select="round(angle)"/>,<xsl:value-of select="name"/>GDGameLayer);
                        </xsl:if>
                        <xsl:if test="number(angle)=number(angle) and number(angle)!=0 and ../objects[name=current()/name and type='PanelSpriteSlider::PanelSpriteSlider']">
                        <xsl:value-of select="name" />GDGameLayer.setSliderAngle(<xsl:value-of select="round(angle)"/>);
                        </xsl:if>
                        <xsl:value-of select="name" />GDGameLayer.rememberPlacement();
                        this.globals.<xsl:value-of select="name" />GDInstanceGDGameLayerList.add(<xsl:value-of select="name" />GDGameLayer);

                        //updateGDObject - 7
                        <xsl:value-of select="name" />GDGameLayer.updateGDObject(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                        
                        <xsl:variable name="gameLayer" ><xsl:value-of select="name" />GDGameLayer</xsl:variable>
                        <xsl:variable name="jointObject" select="(../objects | /game/layouts[name=current()/../associatedLayout]/objects | /game/objects)[name=$name]"/>
                        <xsl:if test="number(angle)=number(angle) and angle!=0 and /game/eventsFunctionsExtensions[name='JointConnector']
                                and $jointObject/behaviors[type='Physics2::Physics2Behavior' or starts-with(type,'JointConnector::')]">
                            <xsl:value-of select="$gameLayer"/>.gdObject.setAngle((short)<xsl:value-of select="round(angle)"/>, <xsl:value-of select="$gameLayer"/>);
                        </xsl:if>
                        <xsl:for-each select="$jointObject/behaviors[starts-with(type,'JointConnector::')]">
                            this.globals.instructions.jointConnector(<xsl:value-of select="$gameLayer"/>).configure(
                                <xsl:value-of select="sum(Distance | MaxDistance)"/>, <xsl:value-of select="sum(Frequency)"/>, <xsl:value-of select="sum(DampingRatio)"/>,
                                <xsl:value-of select="sum(BreakingForce)"/>, <xsl:value-of select="MotorEnabled='true'"/>, <xsl:value-of select="sum(MotorSpeed)"/>,
                                <xsl:value-of select="sum(MotorTorque)"/>, <xsl:value-of select="AngleLimitsEnabled='true'"/>,
                                <xsl:value-of select="sum(CounterClockwiseAngleLimit)"/>, <xsl:value-of select="sum(ClockwiseAngleLimit)"/>);
                        </xsl:for-each>
                        <xsl:for-each select="(../objects | /game/layouts[name=current()/../associatedLayout]/objects | /game/objects)[name=$name]/behaviors[type='Player::PlayerBehavior' and Id and InitialBombCapacity and InitialBombRange]">
                            this.globals.instructions.initializeBombPlayer(<xsl:value-of select="$gameLayer"/>,
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="name"/></xsl:call-template>",
                                <xsl:value-of select="number(Id)"/>, <xsl:value-of select="number(InitialBombCapacity)"/>, <xsl:value-of select="number(InitialBombRange)"/>,
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="../variables[name='Keys']/children[name='Bomb']/value"/></xsl:call-template>");
                        </xsl:for-each>
                        //this.logUtil.putF("<xsl:value-of select="$gameLayer" />.gdObject.zOrder" + <xsl:value-of select="$gameLayer" />.gdObject.zOrder, this, this.commonStrings.PROCESS);
                        //this.logUtil.putF("<xsl:value-of select="$gameLayer" />.getZ()" + <xsl:value-of select="$gameLayer" />.getZ(), this, this.commonStrings.PROCESS);
                        <xsl:variable name="initialLabel" select="(../objects[name=$name and type='TextObject::Text']/string | /game/objects[name=$name and type='TextObject::Text' and not(name=current()/../objects/name)]/string)[1]"/>
                        <xsl:for-each select="../objects[name=$name]/behaviors[type='ObjectSpawner::ObjectSpawner']">
                        this.globals.instructions.spawner(<xsl:value-of select="$gameLayer"/>).configure(
                            <xsl:choose><xsl:when test="SpawnPeriod"><xsl:value-of select="SpawnPeriod"/></xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>,
                            <xsl:choose><xsl:when test="SpawnerCapacity"><xsl:value-of select="round(SpawnerCapacity)"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                            <xsl:choose><xsl:when test="MaxQuantity"><xsl:value-of select="round(MaxQuantity)"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                            <xsl:choose><xsl:when test="OffsetX"><xsl:value-of select="round(OffsetX)"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                            <xsl:choose><xsl:when test="OffsetY"><xsl:value-of select="round(OffsetY)"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                            <xsl:value-of select="UnlimitedCapacity='true'"/>);
                        </xsl:for-each>
                        <xsl:if test="../objects/behaviors[type='MarchingSquares::MarchingSquaresBehavior'] and ../events//actions[type/value='SpriteMasking::MaskWithShapePainter' and parameters[2]=$name]">
                            <xsl:for-each select="../objects[name=$name and count(animations/directions/sprites)=1]">
                        <xsl:value-of select="$gameLayer"/>.worldImage = this.globals.instructions.worldImage("<xsl:value-of select="animations/directions/sprites/image"/>");
                            </xsl:for-each>
                        </xsl:if>
                        <xsl:for-each select="../objects[name=$name and name=../events//actions[type/value='SpriteMasking::MaskWithShapePainter']/parameters[3]]/behaviors[type='MarchingSquares::MarchingSquaresBehavior' and CellWidth and CellHeight]">
                        <xsl:value-of select="$gameLayer"/>.initField(this.gdUtil.SceneWindowWidth(), this.gdUtil.SceneWindowHeight(), <xsl:value-of select="CellWidth"/>, <xsl:value-of select="CellHeight"/>);
                        </xsl:for-each>
                        <xsl:for-each select="../objects[name=$name and fillColor and fillOpacity and
                                not(name=../events//actions[type/value='SpriteMasking::MaskWithShapePainter']/parameters[3])]/behaviors[type='MarchingSquares::MarchingSquaresBehavior']">
                        <xsl:value-of select="$gameLayer"/>.initField(this.gdUtil.SceneWindowWidth(), this.gdUtil.SceneWindowHeight(),
                            <xsl:choose><xsl:when test="CellWidth &gt; 0"><xsl:value-of select="round(CellWidth)"/></xsl:when><xsl:otherwise>20</xsl:otherwise></xsl:choose>,
                            <xsl:choose><xsl:when test="CellHeight &gt; 0"><xsl:value-of select="round(CellHeight)"/></xsl:when><xsl:otherwise>20</xsl:otherwise></xsl:choose>);
                        <xsl:if test="Threshold"><xsl:value-of select="$gameLayer"/>.field.setThreshold(<xsl:value-of select="Threshold"/>);</xsl:if>
                        <xsl:value-of select="$gameLayer"/>.field.setFillOutside(<xsl:value-of select="FillOutside='true'"/>);
                        <xsl:if test="/game/eventsFunctionsExtensions[name='MarchingSquares']/eventsBasedBehaviors/eventsFunctions[name='RebuildField']">
                        <xsl:value-of select="$gameLayer"/>.field.setInterpolated(true);
                        </xsl:if>
                        <xsl:value-of select="$gameLayer"/>.field.setFill(<xsl:value-of select="../fillColor/r"/>,<xsl:value-of select="../fillColor/g"/>,<xsl:value-of select="../fillColor/b"/>,<xsl:value-of select="../fillOpacity"/>);
                        </xsl:for-each>
                        <xsl:if test="../events//actions[type/value='RenderToSprite::RenderObject']/parameters[2]=$name">
                            <xsl:for-each select="../objects[name=$name and type='PrimitiveDrawing::Drawer' and absoluteCoordinates='true' and fillColor]">
                            this.globals.instructions.addStrokeSurface(<xsl:value-of select="$gameLayer"/>, this.gdUtil.SceneWindowWidth(), this.gdUtil.SceneWindowHeight(),
                                    <xsl:value-of select="sum(../r)*65536 + sum(../v)*256 + sum(../b)"/>,
                                    <xsl:value-of select="fillColor/r*65536 + fillColor/g*256 + fillColor/b"/>);
                            </xsl:for-each>
                        </xsl:if>
                        <xsl:if test="../events//actions[type/value='FollowObjectsWithCamera::FollowMultipleObjectsWithCamera' or type/value='RoomBasedCameraMovement::MoveCameraToActiveRoom' or type/value='RenderToSprite::RenderObject'] or ../objects/behaviors[type='RectangleMovement::RectangleMovement' or type='Health::Health' or type='MarchingSquares::MarchingSquaresBehavior']">
                        <xsl:for-each select="../objects[name=$name]/behaviors[type='ToggleSwitch::ToggleSwitch' and ThumbRadius and TrackWidth]">
                        <xsl:value-of select="$gameLayer"/>.control().checkbox(<xsl:value-of select="round(ThumbRadius*2)"/>,0x1877d3,<xsl:value-of select="Checked='true'"/>);
                        this.globals.instructions.addViewControl(<xsl:value-of select="$gameLayer"/>);
                        </xsl:for-each>
                        <xsl:for-each select="../objects[name=$name]/behaviors[type='DraggableSliderControl::DraggableSliderControl']">
                        <xsl:value-of select="$gameLayer"/>.control().slider(<xsl:value-of select="(TrackWidth | TrackLength)[1]"/>,<xsl:value-of select="(TrackHeight | TrackThickness)[1]"/>,<xsl:value-of select="ThumbWidth"/>,<xsl:choose><xsl:when test="contains(ThumbColor,';')"><xsl:value-of select="$gameLayer"/>.control().parseColor("<xsl:value-of select="normalize-space(ThumbColor)"/>")</xsl:when><xsl:otherwise>0x1877d3</xsl:otherwise></xsl:choose>,
                                <xsl:value-of select="sum(ValueMin)"/>,<xsl:choose><xsl:when test="ValueMax"><xsl:value-of select="ValueMax"/></xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>,<xsl:value-of select="sum(TickSpacing)"/>,<xsl:value-of select="sum(Value)"/>);
                        <xsl:if test="Enabled='false'">
                        <xsl:value-of select="$gameLayer"/>.control().setReadOnly(true);
                        </xsl:if>
                        this.globals.instructions.addViewControl(<xsl:value-of select="$gameLayer"/>);
                        </xsl:for-each>
                        <xsl:for-each select="../objects[name=$name]/behaviors[type='Checkbox::Checkbox']">
                        <xsl:value-of select="$gameLayer"/>.control().checkbox(<xsl:value-of select="SideLength"/>,<xsl:choose><xsl:when test="contains(PrimaryColor,';')"><xsl:value-of select="$gameLayer"/>.control().parseColor("<xsl:value-of select="normalize-space(PrimaryColor)"/>")</xsl:when><xsl:otherwise>0x1877d3</xsl:otherwise></xsl:choose>,<xsl:value-of select="Checked='true'"/>);
                        this.globals.instructions.addViewControl(<xsl:value-of select="$gameLayer"/>);
                        </xsl:for-each>
                        </xsl:if>
                        <xsl:variable name="bar" select="(../objects | /game/objects)[name=$name and gdContinuousBar='true'][1]"/>
                        <xsl:if test="$bar">
                        <xsl:value-of select="$gameLayer"/>.control().meter(
                            <xsl:choose><xsl:when test="customSize='true' and width &gt; 0"><xsl:value-of select="round(width)"/></xsl:when><xsl:otherwise><xsl:value-of select="$bar/gdBarWidth"/></xsl:otherwise></xsl:choose>,
                            <xsl:choose><xsl:when test="customSize='true' and height &gt; 0"><xsl:value-of select="round(height)"/></xsl:when><xsl:otherwise><xsl:value-of select="$bar/gdBarHeight"/></xsl:otherwise></xsl:choose>,
                            <xsl:value-of select="$bar/gdBarMaximum"/>, <xsl:value-of select="$bar/gdBarInitial"/>);
                        </xsl:if>
                        <xsl:for-each select="../objects[name=$name and barMaximum]">
                        <xsl:value-of select="$gameLayer"/>.initResourceBar(<xsl:value-of select="barMaximum"/>, <xsl:value-of select="barInitial"/>);
                        </xsl:for-each>
                        <xsl:if test="angle != 0 and ../objects[name=$name and (gdTiled or gdLight or behaviors[type='Lighting::LightObstacleBehavior'])]">
                            <xsl:value-of select="$gameLayer"/>.gdObject.setAngle((short)<xsl:value-of select="round(angle)"/>);
                        </xsl:if>
                        <xsl:for-each select="../objects[name=$name]/gdGrid">
                            <xsl:value-of select="$gameLayer"/>.initGrid("<xsl:value-of select="../animations/directions/sprites/image"/>",
                                "<xsl:value-of select="atlas"/>",<xsl:value-of select="columns"/>,<xsl:value-of select="rows"/>,<xsl:value-of select="size"/>,
                                "<xsl:value-of select="ids"/>","<xsl:value-of select="solid"/>");
                        </xsl:for-each>
                        <xsl:for-each select="../objects[name=$name]/gdTiled">
                            <xsl:value-of select="$gameLayer"/>.initTiledScene("<xsl:value-of select="../animations/directions/sprites/image"/>",
                                "<xsl:value-of select="tilemapJsonFile"/>","<xsl:value-of select="displayMode"/>",<xsl:value-of select="sum(layerIndex)"/>,
                                <xsl:value-of select="sum(animationFps)"/>,<xsl:value-of select="sum(animationSpeedScale)"/>);
                            <xsl:for-each select="sources">
                                <xsl:value-of select="$gameLayer"/>.tiledScene.add("<xsl:value-of select="file"/>","<xsl:value-of select="atlas"/>",
                                    <xsl:value-of select="width"/>,<xsl:value-of select="height"/>,<xsl:value-of select="size"/>,<xsl:value-of select="animated"/>,
                                    new String[]{<xsl:for-each select="drawLayers">"<xsl:value-of select="."/>",</xsl:for-each>});
                            </xsl:for-each>
                        </xsl:for-each>
                        <xsl:for-each select="../objects[name=$name and bakedTileMap='true']">
                        <xsl:value-of select="$gameLayer"/>.tileSurfaces = new int[]{
                            <xsl:for-each select="platformRectangles">
                                <xsl:value-of select="round(x)"/>, <xsl:value-of select="round(y)"/>, <xsl:value-of select="round(x+width)"/>, <xsl:value-of select="round(y+height)"/>,
                            </xsl:for-each>
                        };
                        </xsl:for-each>
                        <xsl:for-each select="../objects[name=$name and abilityAtlas]">
                        <xsl:value-of select="$gameLayer"/>.initAbilityBar("<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="abilityAtlas"/></xsl:call-template>",
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="abilityIcons"/></xsl:call-template>",
                                <xsl:value-of select="abilityWidth"/>,<xsl:value-of select="abilityHeight"/>,<xsl:value-of select="abilityX"/>,<xsl:value-of select="abilityY"/>,
                                <xsl:value-of select="abilitySize"/>,<xsl:value-of select="abilitySpacing"/>,<xsl:value-of select="abilityVertical"/>,<xsl:value-of select="abilityKeys"/>);
                        </xsl:for-each>
                        <xsl:if test="../objects[name=$name and type='PrimitiveDrawing::Drawer' and fillOpacity] and ../events//actions[type/value='PrimitiveDrawing::Line' and parameters[1]=$name]">
                            if (<xsl:value-of select="$gameLayer"/>.primitiveDrawing instanceof GDPrimitiveDrawing) {
                                ((GDPrimitiveDrawing)<xsl:value-of select="$gameLayer"/>.primitiveDrawing).fillOpacity = <xsl:value-of select="round(../objects[name=$name]/fillOpacity)"/>;
                            }
                        </xsl:if>
                        <xsl:for-each select="$gameOver">
                            <xsl:variable name="button" select="objects[name='RetryButton']"/>
                            <xsl:variable name="variant" select="/game/eventsFunctionsExtensions[name='PanelSpriteButton']/eventsBasedObjects[name='PanelSpriteButton']/variants[name=$button/variant]"/>
                            <xsl:variable name="retry" select="instances[name='RetryButton']"/>
                            <xsl:variable name="limit" select="current()/propertyDescriptors[name='MaxScore']/value"/>
                            <xsl:value-of select="$gameLayer"/>.gameOverDialog = new GDGameOverDialog(
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="objects[name='EndScreenHeader']/string"/></xsl:call-template>",
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="objects[name='EndScreenChallengeText']/string"/></xsl:call-template>",
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="$button/content/LabelText"/></xsl:call-template>",
                                <xsl:value-of select="round(sum($limit))"/>, new int[]{
                                    <xsl:value-of select="round(areaMaxX - areaMinX)"/>, <xsl:value-of select="round(areaMaxY - areaMinY)"/>,
                                    <xsl:value-of select="round(sum($retry/x))"/>, <xsl:value-of select="round(sum($retry/y))"/>,
                                    <xsl:choose><xsl:when test="$retry/width &gt; 0"><xsl:value-of select="round($retry/width)"/></xsl:when><xsl:otherwise><xsl:value-of select="round(sum($variant/areaMaxX) - sum($variant/areaMinX))"/></xsl:otherwise></xsl:choose>,
                                    <xsl:choose><xsl:when test="$retry/height &gt; 0"><xsl:value-of select="round($retry/height)"/></xsl:when><xsl:otherwise><xsl:value-of select="round(sum($variant/areaMaxY) - sum($variant/areaMinY))"/></xsl:otherwise></xsl:choose>});
                        </xsl:for-each>
                        <xsl:for-each select="../objects[name=$name and type='DialogueBox::DialogueBox']">
                            <xsl:variable name="definition" select="/game/eventsFunctionsExtensions[name='DialogueBox']/eventsBasedObjects[name='DialogueBox']"/>
                            <xsl:variable name="skin" select="$definition/variants[name=current()/variant]"/>
                            <xsl:variable name="dialogueStyle" select="$skin | $definition[not($skin)]"/>
                            <xsl:variable name="bodyText" select="$dialogueStyle/instances[name='BodyText'][1]"/>
                            <xsl:variable name="choiceButton" select="$dialogueStyle/instances[name='ChoiceButton'][1]"/>
                            <xsl:variable name="portraitFrame" select="$dialogueStyle/instances[name='PortraitFrame'][1]"/>
                            <xsl:value-of select="$gameLayer"/>.dialogueBox = new GDDialogueBox(
                                <xsl:choose><xsl:when test="content/TypingSpeed"><xsl:value-of select="number(content/TypingSpeed)"/></xsl:when><xsl:otherwise>45</xsl:otherwise></xsl:choose>,
                                <xsl:value-of select="not(content/ShouldOpenOnAdd='false')"/>, <xsl:value-of select="not(content/ShouldClickAnywhereToAdvance='false')"/>,
                                <xsl:value-of select="content/ShouldPauseGame='true'"/>, <xsl:value-of select="content/ShouldCloseWithEscape='true'"/>,
                                <xsl:value-of select="not(content/ShouldShowPortrait='false')"/>, <xsl:value-of select="not(content/ShouldCloseAfterLastLine='false')"/>,
                                <xsl:value-of select="not(content/ShouldUseDefaultControls='false')"/>,
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="content/ChoiceWidthMode"/></xsl:call-template>",
                                <xsl:value-of select="round(sum(content/ChoiceSpacing))"/>, new int[]{
                                    <xsl:value-of select="round(sum($dialogueStyle/areaMaxX) - sum($dialogueStyle/areaMinX))"/>,
                                    <xsl:value-of select="round(sum($dialogueStyle/areaMaxY) - sum($dialogueStyle/areaMinY))"/>,
                                    <xsl:value-of select="round(sum($bodyText/x))"/>, <xsl:value-of select="round(sum($bodyText/y))"/>,
                                    <xsl:value-of select="round(sum($bodyText/width))"/>,
                                    <xsl:choose><xsl:when test="$portraitFrame"><xsl:value-of select="round(sum($portraitFrame/x))"/></xsl:when>
                                        <xsl:otherwise><xsl:value-of select="round(sum($bodyText/x))"/></xsl:otherwise></xsl:choose>,
                                    <xsl:value-of select="round(sum($choiceButton/width))"/>, <xsl:value-of select="round(sum($choiceButton/height))"/>,
                                    <xsl:value-of select="round(sum($dialogueStyle/areaMaxX) - sum($choiceButton/x) - sum($choiceButton/width))"/>,
                                    <xsl:value-of select="round(sum($definition/propertyDescriptors[name='ChoiceWidth']/value))"/>,
                                    <xsl:value-of select="round(sum($definition/propertyDescriptors[name='ChoiceBoxSpacing']/value))"/>});
                        </xsl:for-each>
                        <xsl:for-each select="../objects[name=$name and /game/layouts/objects/type='CharacterSelector::CharacterSelector' and
                                contains('|Objectives::ObjectiveTracker|Objectives::MissionBanner|Objectives::MissionsDialog|InventoryUI::InventoryBar|InventoryUI::InventoryDialog|PauseMenu::PauseDialog|ObjectiveMarker::ObjectiveMarker|',concat('|',type,'|'))]">
                            <xsl:variable name="panelType" select="substring-after(type,'::')"/>
                            <xsl:variable name="panelStyle" select="/game/eventsFunctionsExtensions[name=substring-before(current()/type,'::')]/eventsBasedObjects[name=$panelType]/variants[name=current()/variant]"/>
                            <xsl:variable name="panelWidth" select="round(sum($panelStyle/areaMaxX)-sum($panelStyle/areaMinX))"/>
                            <xsl:variable name="panelHeight" select="round(sum($panelStyle/areaMaxY)-sum($panelStyle/areaMinY))"/>
                            <xsl:value-of select="$gameLayer"/>.gdObject.updateSize(<xsl:value-of select="$panelWidth"/>,<xsl:value-of select="$panelHeight"/>);
                            <xsl:value-of select="$gameLayer"/>.updateSize();
                            <xsl:value-of select="$gameLayer"/>.questPanel = this.globals.instructions.quests.panel("<xsl:value-of select="$panelType"/>",
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="content/TitleText"/></xsl:call-template>",
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="content/InventoryName"/></xsl:call-template>",
                                <xsl:value-of select="$panelWidth"/>,<xsl:value-of select="$panelHeight"/>);
                        </xsl:for-each>
                        <xsl:for-each select="../objects[name=$name and type='CharacterSelector::CharacterSelector']">
                            <xsl:variable name="definitions" select="/game/eventsFunctionsExtensions[name='CharacterSelector']/eventsBasedObjects"/>
                            <xsl:variable name="carousel" select="$definitions[name='CharacterSelector']/variants[name=current()/variant]"/>
                            <xsl:variable name="card" select="$definitions[name='SelectorCard']/variants[name=$carousel/objects[name='Item']/variant]"/>
                            <xsl:value-of select="$gameLayer"/>.configureCharacterSelector(new String[]{
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="content/TitleText"/></xsl:call-template>",
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="content/Stat1Name"/></xsl:call-template>",
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="content/Stat2Name"/></xsl:call-template>",
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="content/Stat3Name"/></xsl:call-template>",
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="content/ConfirmText"/></xsl:call-template>",
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="content/SelectedText"/></xsl:call-template>",
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="content/UnlockText"/></xsl:call-template>"},
                                new int[]{<xsl:choose><xsl:when test="$carousel/areaMaxX &gt; 0 and $carousel/areaMaxY &gt; 0 and count($carousel/instances[name='PreviousButton' or name='NextButton' or name='ConfirmButton'])=3">
                                    <xsl:value-of select="round($carousel/areaMaxX)"/>,<xsl:value-of select="round($carousel/areaMaxY)"/>,
                                    <xsl:for-each select="$carousel/instances[name='PreviousButton']"><xsl:value-of select="round(x)"/>,<xsl:value-of select="round(y)"/>,<xsl:value-of select="round(width)"/>,<xsl:value-of select="round(height)"/>,</xsl:for-each>
                                    <xsl:for-each select="$carousel/instances[name='NextButton']"><xsl:value-of select="round(x)"/>,<xsl:value-of select="round(y)"/>,<xsl:value-of select="round(width)"/>,<xsl:value-of select="round(height)"/>,</xsl:for-each>
                                    <xsl:for-each select="$carousel/instances[name='ConfirmButton']"><xsl:value-of select="round(x)"/>,<xsl:value-of select="round(y)"/>,<xsl:value-of select="round(width)"/>,<xsl:value-of select="round(height)"/></xsl:for-each>
                                </xsl:when><xsl:otherwise>900,640,88,277,64,64,748,277,64,64,340,508,220,66</xsl:otherwise></xsl:choose>},
                                new String[][]{<xsl:for-each select="$card/objects[name='Preview']/animations">
                                    {"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="name"/></xsl:call-template>",
                                    <xsl:for-each select="directions[1]/sprites/image">"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="."/></xsl:call-template>",</xsl:for-each>},
                                </xsl:for-each>});
                        </xsl:for-each>
                        <xsl:for-each select="../objects[name=$name and type='WeaponHUD::WeaponHUD']">
                            <xsl:variable name="hudStyle" select="/game/eventsFunctionsExtensions[name='WeaponHUD']/eventsBasedObjects[name='WeaponHUD']/variants[name=current()/variant]"/>
                            <xsl:value-of select="$gameLayer"/>.configureWeaponHud(
                                <xsl:choose><xsl:when test="$hudStyle/areaMaxX &gt; 0"><xsl:value-of select="round($hudStyle/areaMaxX)"/></xsl:when><xsl:otherwise>326</xsl:otherwise></xsl:choose>,
                                <xsl:choose><xsl:when test="$hudStyle/areaMaxY &gt; 0"><xsl:value-of select="round($hudStyle/areaMaxY)"/></xsl:when><xsl:otherwise>118</xsl:otherwise></xsl:choose>,
                                <xsl:value-of select="content/EnableHotkeys='true'"/>);
                        </xsl:for-each>
                        <xsl:for-each select="../objects[name=$name and type='UpgradePicker::UpgradePicker']">
                            <xsl:value-of select="$gameLayer"/>.configureUpgradePicker(
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="content/TitleText"/></xsl:call-template>",
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="content/SubtitleText"/></xsl:call-template>",
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="content/RerollText"/></xsl:call-template>",
                                <xsl:value-of select="round(sum(content/RerollCount))"/>, <xsl:value-of select="round(sum(content/CardSpacing))"/>,
                                <xsl:value-of select="content/ShouldPauseGame='true'"/>, <xsl:value-of select="content/ShouldDarkenScreen='true'"/>,
                                <xsl:value-of select="content/ShouldCloseWithEscape='true'"/>);
                        </xsl:for-each>
                        <xsl:for-each select="../objects[name=$name]/gdDialog">
                            <xsl:value-of select="$gameLayer"/>.dialog = new GDSettingsDialog(
                                <xsl:value-of select="pause='true'"/>, <xsl:value-of select="options/ShouldPauseGame='true'"/>,
                                <xsl:value-of select="options/ShouldAutoSave='true'"/>, <xsl:value-of select="not(options/ShouldCloseWithEscape='false')"/>,
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="options/TitleText"/></xsl:call-template>",
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="options/StorageName"/></xsl:call-template>",
                                "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="options/ResetText"/></xsl:call-template>",
                                new int[]{<xsl:value-of select="width"/>,<xsl:value-of select="height"/>,<xsl:value-of select="spacing"/>,<xsl:for-each select="areas"><xsl:value-of select="."/>,</xsl:for-each>},
                                new String[]{<xsl:for-each select="buttons">"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="."/></xsl:call-template>",</xsl:for-each>});
                            <xsl:value-of select="$gameLayer"/>.setVisible(<xsl:value-of select="options/ShouldOpenOnCreation='true'"/>);
                        </xsl:for-each>
                        <xsl:for-each select="../objects[name=$name]/gdTitleMenu">
                            <xsl:value-of select="$gameLayer"/>.titleMenu = new GDTitleMenu(<xsl:value-of select="horizontal='true'"/>, <xsl:value-of select="keyboard='true'"/>,
                                new String[]{<xsl:for-each select="buttons">"<xsl:value-of select="id"/>",</xsl:for-each>},
                                new int[]{<xsl:value-of select="width"/>,<xsl:value-of select="height"/>,<xsl:for-each select="buttons"><xsl:value-of select="x"/>,<xsl:value-of select="y"/>,<xsl:value-of select="w"/>,<xsl:value-of select="h"/>,</xsl:for-each>});
                            <xsl:value-of select="$gameLayer"/>.titleMenu.show(<xsl:value-of select="$gameLayer"/>,<xsl:value-of select="visible='true'"/>);
                        </xsl:for-each>
                        <xsl:if test="../objects/behaviors[type='RectangleMovement::RectangleMovement' or type='PlatformerTrajectory::PlatformerEvaluator'] or ../events//actions[type/value='MarchingSquares::MarchingSquaresBehavior::AddHill']">
                            <xsl:for-each select="../objects[name=$name and type='PrimitiveDrawing::Drawer' and not(behaviors) and fillColor/r and outlineColor/r]">
                                <xsl:value-of select="$gameLayer"/>.initPathDrawing(<xsl:value-of select="absoluteCoordinates='true'"/>,
                                    <xsl:value-of select="fillColor/r*65536 + fillColor/g*256 + fillColor/b"/>,
                                    <xsl:value-of select="outlineColor/r*65536 + outlineColor/g*256 + outlineColor/b"/>,<xsl:value-of select="round(sum(outlineSize))"/><xsl:if test="../objects/behaviors[type='PlatformerTrajectory::PlatformerEvaluator'] or ../events//actions[type/value='MarchingSquares::MarchingSquaresBehavior::AddHill']">, <xsl:value-of select="not(clearBetweenFrames='false')"/></xsl:if>);
                                <xsl:if test="../events//actions[type/value='MarchingSquares::MarchingSquaresBehavior::AddHill'] and fillOpacity">
                                ((GDPrimitiveDrawing)<xsl:value-of select="$gameLayer"/>.primitiveDrawing).fillOpacity = <xsl:value-of select="round(fillOpacity)"/>;
                                </xsl:if>
                            </xsl:for-each>
                        </xsl:if>
                        <xsl:for-each select="../objects[name=$name]/behaviors[type='RectangleMovement::RectangleMovement' and Width and Height and HorizontalEdgeDuration and VerticalEdgeDuration]">
                            <xsl:value-of select="$gameLayer"/>.initRectanglePath(<xsl:value-of select="Width"/>,<xsl:value-of select="Height"/>,
                                <xsl:value-of select="HorizontalEdgeDuration"/>,<xsl:value-of select="VerticalEdgeDuration"/>,<xsl:value-of select="Clockwise='true'"/>,
                                "<xsl:value-of select="InitialPosition"/>","<xsl:value-of select="Easing"/>");
                        </xsl:for-each>
                        <xsl:for-each select="../objects[name=$name]/behaviors[type='PathPainter::PathPainter']">
                            <xsl:value-of select="$gameLayer"/>.initPathDrawing(true, 16777215, 16777215, 0, true);
                            this.globals.instructions.addFieldPath(<xsl:value-of select="$gameLayer"/>,
                                <xsl:choose><xsl:when test="CellWidth &gt; 0"><xsl:value-of select="CellWidth"/></xsl:when><xsl:otherwise>10</xsl:otherwise></xsl:choose>,
                                <xsl:choose><xsl:when test="CellHeight &gt; 0"><xsl:value-of select="CellHeight"/></xsl:when><xsl:otherwise>10</xsl:otherwise></xsl:choose>,
                                <xsl:choose><xsl:when test="MinPathLength"><xsl:value-of select="MinPathLength"/></xsl:when><xsl:otherwise>32</xsl:otherwise></xsl:choose>);
                        </xsl:for-each>
                        <xsl:for-each select="../objects[name=$name and scoreAtlas]">
                        <xsl:value-of select="$gameLayer"/>.initScore("<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="scoreAtlas"/></xsl:call-template>","<xsl:value-of select="scoreMetrics"/>",<xsl:value-of select="scoreWidth"/>,<xsl:value-of select="scoreHeight"/>,<xsl:value-of select="scoreColor"/>,<xsl:value-of select="initialScore"/>);
                        </xsl:for-each>
                        <xsl:for-each select="../objects[name=$name and scrollAtlas]">
                        <xsl:value-of select="$gameLayer"/>.initScrollView("<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="scrollAtlas"/></xsl:call-template>",<xsl:value-of select="scrollWidth"/>,<xsl:value-of select="scrollHeight"/>,<xsl:value-of select="scrollTrack"/>,<xsl:value-of select="scrollThumb"/>);
                        </xsl:for-each>
                        <xsl:variable name="bb" select="$initialLabel/.."/>
                        <xsl:if test="not($bb/bbText='true') and ((../events//actions[type/value='TextContainerCapability::TextContainerBehavior::SetValue' and parameters[1]=$name and contains(parameters[4],'NewLine(')]) or ((contains($initialLabel,'&#10;') or ../events//actions[type/value='FollowObjectsWithCamera::FollowMultipleObjectsWithCamera']) and not(string($bb/font))) or (/game/properties/gdSourceResolution='true' and ../events//actions[type/value='CenterCameraOnObject'] and $bb/characterSize &gt;= 48)) and $bb/characterSize &gt; 0 and $bb/color/r and $bb/color/g and $bb/color/b">
                        <xsl:value-of select="$gameLayer"/>.textStyle().size = <xsl:value-of select="round($bb/characterSize)"/>;
                        <xsl:value-of select="$gameLayer"/>.textStyle().color = <xsl:value-of select="$bb/color/r * 65536 + $bb/color/g * 256 + $bb/color/b"/>;
                        </xsl:if>
                        <xsl:if test="not($bb/bbText='true') and $bb/content/isOutlineEnabled='true' and $bb/content/outlineThickness&gt;0 and $bb/content/outlineColor and $bb/characterSize&gt;0 and $bb/color/r and $bb/color/g and $bb/color/b and not($bb/content/verticalTextAlignment='center' or $bb/content/verticalTextAlignment='bottom')">
                        <xsl:value-of select="$gameLayer"/>.textStyle().configureOutlined("<xsl:value-of select="$bb/content/textAlignment"/>",
                            <xsl:value-of select="round($bb/characterSize)"/>, <xsl:value-of select="$bb/color/r * 65536 + $bb/color/g * 256 + $bb/color/b"/>,
                            <xsl:choose><xsl:when test="customSize='true' and number(width)&gt;0"><xsl:value-of select="round(width)"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                            "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="translate($bb/content/outlineColor, '&quot;', '')"/></xsl:call-template>", <xsl:value-of select="round($bb/content/outlineThickness)"/>);
                        </xsl:if>
                        <xsl:if test="$bb/bbText='true'">
                        <xsl:value-of select="$gameLayer"/>.textStyle().configure("<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="$bb/content/fontFamily"/></xsl:call-template>", "<xsl:value-of select="$bb/content/align"/>",
                            <xsl:value-of select="$bb/characterSize"/>, <xsl:value-of select="$bb/bbColor"/>, <xsl:choose><xsl:when test="$bb/content/wordWrap='true' and number(width)>0"><xsl:value-of select="round(width)"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>);
                        <xsl:value-of select="$gameLayer"/>.gdObject.opacity = <xsl:value-of select="$bb/bbOpacity"/>;
                        </xsl:if>
                        <xsl:if test="string-length($initialLabel) > 0">
                        if (<xsl:value-of select="$gameLayer"/>.Text().length() == 0) {
                            <xsl:value-of select="$gameLayer"/>.setText("<xsl:call-template name="initialTextLiteral"><xsl:with-param name="text" select="translate($initialLabel,'&#13;','')"/></xsl:call-template>");
                        }
                        </xsl:if>
                        allBinaryGameLayerManager.insert(<xsl:value-of select="name" />GDGameLayer);

                        <!-- Camera updates are driven by scene events, not per-instance display listeners. -->
                        
                        }
                        //Create - btn_ - END
                        //Create - Instances - END
                        
                        </xsl:if>
                    </xsl:for-each>
                    
                    //this.logUtil.putF(this.commonStrings.END, this, CREATE_INSTANCES);
                    //instances create - END
    </xsl:template>

    <xsl:template name="initialTextLiteral">
        <xsl:param name="text"/>
        <xsl:choose>
            <xsl:when test="contains($text,'&#10;')">
                <xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="substring-before($text,'&#10;')"/></xsl:call-template>
                <xsl:text>\n</xsl:text>
                <xsl:call-template name="initialTextLiteral"><xsl:with-param name="text" select="substring-after($text,'&#10;')"/></xsl:call-template>
            </xsl:when>
            <xsl:otherwise>
                <xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="$text"/></xsl:call-template>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    <!-- Keep the first layer behind the base layer even when logical Z ranges
         overlap the usual 200-unit gap. Shift all its placements together. -->
    <!-- An unclassified upper layer previously shared the base offset. Allocate one
         range per upper layer in scene order, including negative placements and the
         default Create depth one above the highest original Z. -->
    <xsl:template name="upperPlacementDepth">
        <xsl:variable name="upper" select="../layers[name=current()/layer]"/>
        <xsl:variable name="rank" select="count($upper/preceding-sibling::layers) - count(../layers[name='']/preceding-sibling::layers)"/>
        <xsl:variable name="minimum">
            <xsl:for-each select="../instances/zOrder">
                <xsl:sort select="." data-type="number"/>
                <xsl:if test="position()=1"><xsl:value-of select="number(.) * number(. &lt; 0)"/></xsl:if>
            </xsl:for-each>
        </xsl:variable>
        <xsl:variable name="maximum">
            <xsl:for-each select="../instances/zOrder">
                <xsl:sort select="." data-type="number" order="descending"/>
                <xsl:if test="position()=1"><xsl:value-of select="number(.) * number(. &gt; 0)"/></xsl:if>
            </xsl:for-each>
        </xsl:variable>
        <xsl:variable name="span" select="number($maximum) - number($minimum) + 2"/>
        <xsl:choose>
            <xsl:when test="$span &gt;= 200 and 200 + $rank * $span + number($maximum) &lt; 2147483647">
                <xsl:value-of select="format-number(200 + $rank * $span + zOrder, '0')"/>
            </xsl:when>
            <xsl:when test="$span &lt; 200"><xsl:value-of select="200 + $rank * 200 + zOrder"/></xsl:when>
            <xsl:otherwise><xsl:value-of select="zOrder + 200"/></xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="lowerPlacementDepth">
        <xsl:variable name="lowerLayer" select="layer"/>
        <xsl:variable name="highest">
            <xsl:for-each select="../instances[layer=$lowerLayer]/zOrder">
                <xsl:sort select="." data-type="number" order="descending"/>
                <xsl:if test="position()=1"><xsl:value-of select="."/></xsl:if>
            </xsl:for-each>
        </xsl:variable>
        <xsl:variable name="lowestBase">
            <xsl:for-each select="../instances[layer='']/zOrder">
                <xsl:sort select="." data-type="number"/>
                <xsl:if test="position()=1"><xsl:value-of select=". + 200"/></xsl:if>
            </xsl:for-each>
        </xsl:variable>
        <xsl:choose>
            <xsl:when test="number($highest) &gt;= number($lowestBase)">
                <xsl:value-of select="zOrder - number($highest) + number($lowestBase) - 1"/>
            </xsl:when>
            <xsl:otherwise><xsl:value-of select="zOrder"/></xsl:otherwise>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>
