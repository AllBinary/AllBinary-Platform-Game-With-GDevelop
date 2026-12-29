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
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/animation/GDMixedAnimationMasks.xsl"/>

    <xsl:template name="j2seAnimationFactoryCalls" >
        <xsl:param name="enlargeTheImageBackgroundForRotation" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="layoutName" />
        <xsl:param name="useExclusionList" />

//               this.logUtil.putF("scale: " + scale, this, this.commonStrings.PROCESS);
                        
        //objectsAssign - j2seAnimationFactoryCalls - START
        <xsl:for-each select="objects" >
            <xsl:variable name="typeValue" select="type" />
            <xsl:variable name="name" select="name" />

            <xsl:variable name="threedExclusionsFound" ><xsl:for-each select="/game/properties/threedExclusions" ><xsl:if test="name = $name" >found</xsl:if></xsl:for-each></xsl:variable>
            <xsl:if test="contains($threedExclusionsFound, 'found') or $useExclusionList != 'true'" >
            
            //Object name = <xsl:value-of select="name" /> as <xsl:value-of select="$typeValue" /> - //With tags <xsl:for-each select="tags" >?</xsl:for-each> - //With variables <xsl:for-each select="variables" >?</xsl:for-each> - //With effects <xsl:for-each select="effects" >?</xsl:for-each>
            
            <xsl:choose>
            <xsl:when test="$typeValue = 'Sprite'" >
                this.add<xsl:value-of select="name" />SpriteAnimations(imageCache);
            </xsl:when>

            <xsl:when test="$typeValue = 'TileMap::CollisionMask' or $typeValue = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or type = 'PanelSpriteObject::PanelSprite' or $typeValue = 'ParticleSystem::ParticleEmitter'" >
                this.add<xsl:value-of select="name" />TileMapAndParticleSystemAnimations(imageCache);
            </xsl:when>

            <xsl:when test="$typeValue = 'PanelSpriteSlider::PanelSpriteSlider'" >
                this.add<xsl:value-of select="name" />PanelSpriteSliderAnimations(imageCache);
            </xsl:when>

            <xsl:when test="$typeValue = 'Scrollbar::Scrollbar'" >
                this.add<xsl:value-of select="name" />ScrollbarScrollbarAnimations(imageCache);
            </xsl:when>

            <xsl:when test="$typeValue = 'TextObject::Text'" >
                this.add<xsl:value-of select="name" />TextObjectAnimations(imageCache);
            </xsl:when>

            <xsl:when test="$typeValue = 'TextInput::TextInputObject'" >
                this.add<xsl:value-of select="name" />TextInputObjectAnimations(imageCache);
            </xsl:when>

<!-- 
            <xsl:when test="$typeValue = 'TextEntryObject::TextEntry'" >
                <xsl:variable name="stringValue" select="string" />
            </xsl:when>
-->

            <xsl:when test="$typeValue = 'PrimitiveDrawing::Drawer'" >
                <xsl:text>&#10;</xsl:text>
                //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTED
            </xsl:when>
            <xsl:when test="$typeValue = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick'" >
                <xsl:text>&#10;</xsl:text>
                //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTED
            </xsl:when>
            <xsl:when test="$typeValue = 'SelectBox::SelectBox'" >
                <xsl:text>&#10;</xsl:text>
                //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTED - probably not needed
            </xsl:when>

            <xsl:otherwise>
                <xsl:text>&#10;</xsl:text>
                //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTED
            </xsl:otherwise>

            </xsl:choose>

            </xsl:if>

        </xsl:for-each>
        //objectsAssign - j2seAnimationFactoryCalls - END
    </xsl:template>

    <xsl:template name="j2seAnimationFactory" >
        <xsl:param name="enlargeTheImageBackgroundForRotation" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="layoutName" />
        <xsl:param name="lazy" />
        <xsl:param name="useExclusionList" />

        <xsl:variable name="windowWidth" select="/game/properties/windowWidth" />
                
        //objectsAssign - j2seAnimationFactory - START
        final int NaN = 0;
        private final short angleIncrement = 1;
        private final int[] sequenceArray = {-1};

        <xsl:for-each select="objects" >
            <xsl:variable name="objectIndex" select="position() - 1" />
            <xsl:variable name="typeValue" select="type" />
            <xsl:variable name="name" select="name" />
            <xsl:variable name="nameInUpperCase" ><xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template></xsl:variable>

            <xsl:variable name="threedExclusionsFound" ><xsl:for-each select="/game/properties/threedExclusions" ><xsl:if test="name = $name" >found</xsl:if></xsl:for-each></xsl:variable>
            <xsl:if test="contains($threedExclusionsFound, 'found') or $useExclusionList != 'true'" >

            //Object name = <xsl:value-of select="name" /> as <xsl:value-of select="$typeValue" /> - //With tags <xsl:for-each select="tags" >?</xsl:for-each> - //With variables <xsl:for-each select="variables" >?</xsl:for-each> - //With effects <xsl:for-each select="effects" >?</xsl:for-each>

            <xsl:choose>
            <xsl:when test="$typeValue = 'Sprite'" >
                <xsl:variable name="stringValue" select="string" />
            private void add<xsl:value-of select="name" />SpriteAnimations(final ImageCache imageCache) throws Exception {
                <xsl:if test="not(contains($name, 'btn_'))" >
                //Animation Total: <xsl:value-of select="count(animations)" />

                final Image[] <xsl:value-of select="name" />ImageArray = (Image[]) imageCache.getHashtableP().get(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_IMAGE_ARRAY_NAME);

                if(<xsl:value-of select="name" />ImageArray == null) {
                    throw new Exception("<xsl:value-of select="name" />ImageArray was null (This happens 1 time during the initial loading)");
                } else {
                    this.logUtil.putF("<xsl:value-of select="name" />ImageArray found", this, this.commonStrings.INIT);
                }    

                <xsl:variable name="hasMoreThanOneImage" ><xsl:for-each select="animations" ><xsl:for-each select="directions/sprites/image" ><xsl:if test="position() != 1" >found</xsl:if></xsl:for-each></xsl:for-each></xsl:variable>
                <!-- A statically baked nine-slice has one full-size frame and no rotational atlas. -->
                <xsl:variable name="hasMoreThanOneImageOrRotationDisabled" ><xsl:if test="(topMargin and bottomMargin and count(animations/directions/sprites)=1 and starts-with(animations/directions/sprites/image,'gdpanel')) or gdChoices or gdStaticSprite='true' or (count(animations/directions/sprites)=1 and name=../events//actions[type/value='SetAngle' and parameters[contains(.,'DeviceSensors::')]]/parameters[1]) or contains($hasMoreThanOneImage, 'found') or (not(animations[count(directions/sprites)!=1]) and name=../objectsGroups[name=../events//actions[type/value='ScalableCapability::ScalableBehavior::SetValue']/parameters[1]]/objects/name)" >found</xsl:if><xsl:if test="fixedPanelSize='true' or /game/properties/custom[name = name and rotation]" >found</xsl:if></xsl:variable>
                <xsl:variable name="hasOriginPointX" ><xsl:if test="animations/directions/sprites/originPoint/x = 0" >found</xsl:if></xsl:variable>
                final AnimationInterfaceFactoryInterface[] <xsl:value-of select="name" />AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {
                <xsl:for-each select="animations" >
                    <xsl:for-each select="directions" >
                    //looping=<xsl:value-of select="looping" /> timeBetweenFrames=<xsl:value-of select="timeBetweenFrames" />
                    </xsl:for-each>
                    
                    //<xsl:value-of select="$name" />AnimationInterfaceFactoryInterfaceArray[<xsl:value-of select="position() - 1" />] = ;
                    <xsl:if test="contains($hasMoreThanOneImageOrRotationDisabled, 'found')" >
                        <xsl:if test="contains($lazy, 'true')" >
                    new LazyImageRotationAnimationFactory(<xsl:value-of select="$layoutIndex + 1" />, <xsl:value-of select="$objectIndex" />,
                        </xsl:if>
                    new OneRowSpriteIndexedAnimationFactory(
                    <xsl:value-of select="$name" />ImageArray[<xsl:value-of select="position() - 1" />],
                    PrimitiveIntUtil.getArrayInstance(),
                    //)
                    <!-- GDObjectResources supplies one blank image for an empty animation. -->
                    <xsl:value-of select="$name" />ImageArray[<xsl:value-of select="position() - 1" />].getWidth() / <xsl:value-of select="count(directions/sprites) + number(not(directions/sprites))" />, <xsl:value-of select="$name" />ImageArray[<xsl:value-of select="position() - 1" />].getHeight()
                                <!-- One offset pair per animation. Sprite instances without an explicit
                     size use the same zero offsets as those with a custom size. -->
                    <xsl:choose>
                        <xsl:when test="contains($name, 'btn_') and ../../instances[name = $name]">
                            , -<xsl:value-of select="$name"/>ImageArray[0].getWidth(), -<xsl:value-of select="$name"/>ImageArray[0].getHeight()
                        </xsl:when>
                        <xsl:otherwise>, 0, 0</xsl:otherwise>
                    </xsl:choose>
                    //angleIncrement
                    </xsl:if>
                    <xsl:if test="not(contains($hasMoreThanOneImageOrRotationDisabled, 'found'))" >
                        <xsl:if test="contains($lazy, 'true')" >
                    new LazyImageRotationAnimationFactory(<xsl:value-of select="$layoutIndex + 1" />, <xsl:value-of select="$objectIndex" />,
                        </xsl:if>
                    new AllBinaryJ2SEImageRotationAnimationFactory(
                    <xsl:value-of select="$name" />ImageArray[<xsl:value-of select="position() - 1" />],
                    <xsl:value-of select="$name" />ImageArray[<xsl:value-of select="position() - 1" />].getWidth(),
                    <xsl:value-of select="$name" />ImageArray[<xsl:value-of select="position() - 1" />].getHeight(),
                    angleIncrement
                    </xsl:if>
                    <!-- One timing factory per packed animation strip. -->
                    <xsl:for-each select="directions[1]" >,
                    new IndexedAnimationBehaviorFactory(<xsl:if test="looping = 'true'" >-1</xsl:if><xsl:if test="looping = 'false'" >1</xsl:if>, <xsl:value-of select="round(timeBetweenFrames * 1000)" />)
                    </xsl:for-each>
                    <xsl:if test="not(contains($hasMoreThanOneImageOrRotationDisabled, 'found'))" >, true</xsl:if>)
                        <xsl:if test="contains($lazy, 'true')" >
                    )
                        </xsl:if>
                        <xsl:if test="$name = 'Background'" >
                            //Temp Hack for background
                    {
                        public void setInitialScale(final ScaleProperties scaleProperties) {
                            final ScaleProperties scaleProperties1 = new ScaleProperties();
                            scaleProperties1.shouldScale = scaleProperties.shouldScale;
                            scaleProperties1.scaleX = scaleProperties.scaleX * 116 / 100;
                            scaleProperties1.scaleY = scaleProperties.scaleY * 116 / 100;
                            scaleProperties1.scaleWidth = scaleProperties.scaleWidth * 116 / 100;
                            scaleProperties1.scaleHeight = scaleProperties.scaleHeight * 116 / 100;
                            //scaleProperties1.scaleX = scaleProperties.scaleX * 58 / 100;
                            //scaleProperties1.scaleY = scaleProperties.scaleY * 58 / 100;
                            //scaleProperties1.scaleWidth = scaleProperties.scaleWidth * 58 / 100;
                            //scaleProperties1.scaleHeight = scaleProperties.scaleHeight * 58 / 100;
                            super.setInitialScale(scaleProperties1);
                        
                        }
                    }    
                        </xsl:if>
                    <xsl:if test="position() != last()" >,</xsl:if>
                </xsl:for-each>
                };

                final BasicAnimationInterfaceFactoryInterface[] <xsl:value-of select="name" />ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
                
                this.add(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(<xsl:value-of select="name" />AnimationInterfaceFactoryInterfaceArray));
                this.add(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(<xsl:value-of select="name" />ProceduralAnimationInterfaceFactoryInterfaceArray));
                
                final Rectangle <xsl:value-of select="name" />LayerInfo = new Rectangle(
                                <xsl:choose>
                                <xsl:when test="not(animations/directions/sprites)">this.pointFactory.createXY(0, 0), 0, 0</xsl:when>
                                <xsl:otherwise>
                                this.pointFactory.createXY(
                                <xsl:if test="(animations/directions/sprites/originPoint/x)[1] != 0" >
                                (<xsl:value-of select="round(animations/directions/sprites/originPoint/x)" /> * 36 / 25) - (<xsl:value-of select="round(animations/directions/sprites/originPoint/x)" />),
                                </xsl:if>
                                <xsl:if test="(animations/directions/sprites/originPoint/x)[1] = 0" >
                                0, 
                                </xsl:if>
                                <xsl:if test="(animations/directions/sprites/originPoint/y)[1] != 0" >
                                (<xsl:value-of select="round(animations/directions/sprites/originPoint/y)" /> * 36 / 25) - (<xsl:value-of select="round(animations/directions/sprites/originPoint/y)" />)
                                </xsl:if>
                                <xsl:if test="(animations/directions/sprites/originPoint/y)[1] = 0" >
                                0
                                </xsl:if>
                                ),
                                <xsl:if test="not(animations/directions/sprites/originPoint) or animations/directions/sprites/originPoint/x = 0" >//</xsl:if>(int) (<xsl:value-of select="round(animations/directions/sprites/originPoint/x)" /> * animationScale), (int) (<xsl:value-of select="round(animations/directions/sprites/originPoint/y)" /> * animationScale)
                                //old - <xsl:for-each select=".." ><xsl:for-each select="instances" ><xsl:if test="name = $name" ><xsl:if test="height = 0 or width = 0 or not(height) or not(width)" ><xsl:if test="animations/directions/sprites/originPoint/x = 0" ><xsl:value-of select="$name" />ImageArray[0].getWidth(), <xsl:value-of select="$name" />ImageArray[0].getHeight()</xsl:if></xsl:if><xsl:if test="height != 0 and width != 0 and contains($hasOriginPointX, 'found')" ><xsl:value-of select="round(width)" />, <xsl:value-of select="round(height)" /></xsl:if></xsl:if></xsl:for-each></xsl:for-each>
                                <!--
                                -->
                                <xsl:for-each select=".." >
                                    <xsl:variable name="hasInstance" ><xsl:for-each select="instances" ><xsl:if test="name = $name" >found</xsl:if></xsl:for-each></xsl:variable>
                                    <xsl:if test="not(contains($hasInstance, 'found'))" >
                                        //No instance available - probably should not set instance values here anyways.
                                        <xsl:if test="contains($hasOriginPointX, 'found')" >
                                        <xsl:value-of select="$name" />ImageArray[0].getHeight(), <xsl:value-of select="$name" />ImageArray[0].getHeight()
                                        </xsl:if>
                                    </xsl:if>
                                    <xsl:for-each select="instances[name = $name][1]" >
                                        <xsl:if test="name = $name" >
                                        <xsl:if test="not(preceding-sibling::instances[name = $name])" >
                                            <xsl:if test="contains(name, 'btn_')" >
                                                //btn_ - found
                                                (int) (<xsl:value-of select="$name" />ImageArray[0].getWidth() * scaleTouchButtons), (int) (<xsl:value-of select="$name" />ImageArray[0].getHeight() * scaleTouchButtons)
                                            </xsl:if>
                                            <xsl:if test="not(contains(name, 'btn_'))" >
                                                //btn_ - not 2
                                                <xsl:if test="height = 0 or width = 0 or not(height) or not(width)" >
                                                    <xsl:if test="contains($hasOriginPointX, 'found')" >
                                                        <xsl:value-of select="$name" />ImageArray[0].getWidth(), <xsl:value-of select="$name" />ImageArray[0].getHeight()
                                                    </xsl:if>
                                                </xsl:if>
                                                <xsl:if test="height != 0 and width != 0 and contains($hasOriginPointX, 'found')" >
                                                    <xsl:value-of select="round(width)" />, <xsl:value-of select="round(height)" />
                                                </xsl:if>
                                            </xsl:if>
                                        </xsl:if>
                                        </xsl:if>
                                    </xsl:for-each>
                                </xsl:for-each>
                                </xsl:otherwise></xsl:choose>
                                );

                                <xsl:variable name="layerName" ><xsl:value-of select="name" /></xsl:variable>

                                <xsl:variable name="parentGroupIfAny" >
                                    <xsl:call-template name="getGroupsForLayer" >
                                        <xsl:with-param name="layerName" ><xsl:value-of select="$layerName" /></xsl:with-param>
                                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                    </xsl:call-template>
                                </xsl:variable>
                this.addRectangle(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_RECTANGLE_NAME, <xsl:value-of select="name" />LayerInfo);

                    <xsl:choose>
                        <xsl:when test="animations/directions/sprites[hasCustomCollisionMask='true' and customCollisionMask/array] and animations/directions/sprites[not(hasCustomCollisionMask='true')] and not(animations/directions[2])">
                            <xsl:call-template name="mixedAnimationMasks">
                                <xsl:with-param name="name" select="$name"/>
                                <xsl:with-param name="nameInUpperCase" select="$nameInUpperCase"/>
                                <xsl:with-param name="hasMoreThanOneImageOrRotationDisabled" select="$hasMoreThanOneImageOrRotationDisabled"/>
                            </xsl:call-template>
                        </xsl:when>
                        <!-- The desktop rotation cache stores one bounding rectangle per frame. -->
                        <xsl:when test="animations/directions/sprites[count(customCollisionMask) &gt; 1] and not(contains($hasMoreThanOneImageOrRotationDisabled, 'found')) and not(animations[not(directions/sprites/customCollisionMask)]) and not(contains($name,'Attack') or contains($name,'Projectile'))">
                final Rectangle[][] rectangleArrayOfArrays = new Rectangle[<xsl:value-of select="count(animations)"/>][360];
                        <xsl:for-each select="animations">
                            <xsl:variable name="vertices" select="directions/sprites/customCollisionMask/array"/>
                            <xsl:variable name="left"><xsl:for-each select="$vertices"><xsl:sort select="x" data-type="number"/><xsl:if test="position()=1"><xsl:value-of select="x"/></xsl:if></xsl:for-each></xsl:variable>
                            <xsl:variable name="right"><xsl:for-each select="$vertices"><xsl:sort select="x" data-type="number" order="descending"/><xsl:if test="position()=1"><xsl:value-of select="x"/></xsl:if></xsl:for-each></xsl:variable>
                            <xsl:variable name="top"><xsl:for-each select="$vertices"><xsl:sort select="y" data-type="number"/><xsl:if test="position()=1"><xsl:value-of select="y"/></xsl:if></xsl:for-each></xsl:variable>
                            <xsl:variable name="bottom"><xsl:for-each select="$vertices"><xsl:sort select="y" data-type="number" order="descending"/><xsl:if test="position()=1"><xsl:value-of select="y"/></xsl:if></xsl:for-each></xsl:variable>
                final Rectangle mask<xsl:value-of select="position()"/> = new Rectangle(
                    this.pointFactory.createXY((int)(<xsl:value-of select="$left"/> * this.scale), (int)(<xsl:value-of select="$top"/> * this.scale)),
                    (int)(<xsl:value-of select="number($right) - number($left)"/> * this.scale), (int)(<xsl:value-of select="number($bottom) - number($top)"/> * this.scale));
                for (int i = 0; i &lt; 360; i++) {
                    rectangleArrayOfArrays[<xsl:value-of select="position()-1"/>][i] = mask<xsl:value-of select="position()"/>;
                }
                        </xsl:for-each>
                this.addRectangleArrayOfArrays(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_ANIMATION_NAME, rectangleArrayOfArrays);
                        </xsl:when>
                        <xsl:otherwise>
                <xsl:variable name="animationName1" ><xsl:for-each select="animations" ><xsl:if test="position() = 1" ><xsl:value-of select="$name" /><xsl:value-of select="name" />1</xsl:if></xsl:for-each></xsl:variable>
                
                <xsl:for-each select="animations" >
<!--                 //Animation name = <xsl:value-of select="name" />-->
<!--                         or contains($name, 'MaskEnemy')-->
                    <!-- Include the first animation when a sprite mixes named and unnamed
                         frames so the shared collision array exists for every index. -->
                    <xsl:if test="(../animations[not(string-length(name))] and not(contains($name, 'Attack') or contains($name, 'Projectile'))) or string-length(name) = 0 or $name = 'Player'" >
                    //Not (Attack or Projectile) or Name Empty or Player
                    <xsl:variable name="animationName" ><xsl:value-of select="name" /></xsl:variable>
                    <xsl:variable name="animationPosition" ><xsl:value-of select="position()" /></xsl:variable>
                    <xsl:variable name="animationTotal" ><xsl:value-of select="last()" /></xsl:variable>

                    <xsl:variable name="hasCustomCollisionMask" >
                        <xsl:for-each select="directions" >
                            <xsl:for-each select="sprites" >                                                        
                                <xsl:if test="hasCustomCollisionMask = 'true'" >
                                    <xsl:if test="position() = 1" >found</xsl:if>
                                </xsl:if>
                            </xsl:for-each>
                        </xsl:for-each>
                    </xsl:variable>

                    <xsl:if test="$animationPosition = 1" >
                        <xsl:if test="contains($hasMoreThanOneImageOrRotationDisabled, 'found')" >
                final Rectangle[][] rectangleArrayOfArrays = new Rectangle[<xsl:value-of select="$animationTotal" />][0];
                        </xsl:if>
                        <xsl:if test="not(contains($hasMoreThanOneImageOrRotationDisabled, 'found'))" >
                final Rectangle[][] rectangleArrayOfArrays = new Rectangle[<xsl:value-of select="$animationTotal" />][360];
                        </xsl:if>

<!--                //<xsl:value-of select="contains($hasMoreThanOneImageOrRotationDisabled, 'found')" /> and <xsl:value-of select="contains($hasCustomCollisionMask, 'found')" />-->
                        <xsl:if test="not(contains($hasMoreThanOneImageOrRotationDisabled, 'found')) and not(contains($hasCustomCollisionMask, 'found'))" >
                //Auto generated CollisionMask for RotationAnimations
                final float autoScale = 1.0f;
                //this.logUtil.putF("<xsl:value-of select="$name" /> autoScale: " + autoScale, this, this.commonStrings.INIT);
                final float newX = (<xsl:value-of select="$name" />LayerInfo.getWidth() * 1.44f - <xsl:value-of select="$name" />LayerInfo.getWidth()) / 2;
                final float newY = (<xsl:value-of select="$name" />LayerInfo.getHeight() * 1.44f - <xsl:value-of select="$name" />LayerInfo.getHeight()) / 2;
                final Rectangle <xsl:value-of select="$name" />RotationCollisionMask = new Rectangle(
                            <xsl:choose>
                            <xsl:when test="ancestor::objects[1]/behaviors[type='TopDownMovementBehavior::TopDownMovementBehavior'] and not(ancestor::objects[1]/animations/directions/sprites[hasCustomCollisionMask='true'])">
                                this.pointFactory.createXY(0,0), <xsl:value-of select="$name"/>LayerInfo.getWidth(), <xsl:value-of select="$name"/>LayerInfo.getHeight()
                            </xsl:when>
                            <xsl:otherwise>
                                this.pointFactory.createXY((int) (newX * 3 * autoScale), (int) (newY * 3 * autoScale)), (int) (<xsl:value-of select="$name" />LayerInfo.getWidth() * 3 * autoScale), (int) (<xsl:value-of select="$name" />LayerInfo.getHeight() * 3 * autoScale)
                            </xsl:otherwise>
                            </xsl:choose>
                                );
                for(int index2 = 0; index2 <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> <xsl:value-of select="$animationTotal" />; index2++) {
                    for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> 360; index++) {
                        rectangleArrayOfArrays[index2][index] = <xsl:value-of select="$name" />RotationCollisionMask;
                    }
                }
                        </xsl:if>
                    </xsl:if>

                    <xsl:if test="position() = 1" >

                    <xsl:for-each select="directions" >
                        <xsl:for-each select="sprites" >
                                                        
                            <xsl:variable name="image" ><xsl:value-of select="image" /></xsl:variable>
                            <xsl:variable name="position" ><xsl:value-of select="position()" /></xsl:variable>
                            <xsl:variable name="last" ><xsl:value-of select="last()" /></xsl:variable>
                            <xsl:if test="hasCustomCollisionMask = 'true'" >

                            <xsl:for-each select="customCollisionMask" >
                //customCollisionMask - <xsl:value-of select="$image" />
                                    <xsl:if test="$position = 1" >
                                    <xsl:variable name="sized" select="ancestor::layouts[1]/instances[name=$name and customSize='true' and width &gt; 0 and height &gt; 0][1]"/>
                                    <xsl:choose>
                                        <xsl:when test="$name='Player' and not($sized) and ancestor::layouts[1]/instances[name=$name and width &gt; 0 and height &gt; 0] and ancestor::objects[1]/behaviors[type='PlatformBehavior::PlatformerObjectBehavior']">
                                            // A platformer can store a measured size even when custom sizing is disabled.
                                            final float maskScaleX = this.scale * PlayerLayerInfo.getWidth() * <xsl:value-of select="count(../../sprites)"/> / Math.max(1,PlayerImageArray[0].getWidth());
                                            final float maskScaleY = this.scale * PlayerLayerInfo.getHeight() / Math.max(1,PlayerImageArray[0].getHeight());
                                        </xsl:when>
                                        <xsl:when test="$name='Player' and $sized">
                                            // A placed size overrides the legacy player scale. The source is a horizontal frame strip.
                                            final float maskScaleX = this.scale * <xsl:value-of select="round($sized/width)"/> * <xsl:value-of select="count(../../sprites)"/> / Math.max(1,PlayerImageArray[0].getWidth());
                                            final float maskScaleY = this.scale * <xsl:value-of select="round($sized/height)"/> / Math.max(1,PlayerImageArray[0].getHeight());
                                        </xsl:when>
                                        <xsl:otherwise>
                                            final float maskScaleX = <xsl:if test="$name='Player'">0.125f * </xsl:if>this.scale;
                                            final float maskScaleY = maskScaleX;
                                        </xsl:otherwise>
                                    </xsl:choose>
                final Rectangle <xsl:value-of select="$name" /><xsl:value-of select="$animationName" /><xsl:value-of select="$position" />CollisionMask = new Rectangle(
                                <xsl:choose>
                                <xsl:when test="count(array)&gt;4 and count(../../sprites)=1 and $sized and not(ancestor::layouts[1]/instances[name=$name and (width!=$sized/width or height!=$sized/height)])">
                                    <xsl:variable name="minx"><xsl:for-each select="array"><xsl:sort select="x" data-type="number" order="ascending"/><xsl:if test="position()=1"><xsl:value-of select="x"/></xsl:if></xsl:for-each></xsl:variable>
                                    <xsl:variable name="maxx"><xsl:for-each select="array"><xsl:sort select="x" data-type="number" order="descending"/><xsl:if test="position()=1"><xsl:value-of select="x"/></xsl:if></xsl:for-each></xsl:variable>
                                    <xsl:variable name="miny"><xsl:for-each select="array"><xsl:sort select="y" data-type="number" order="ascending"/><xsl:if test="position()=1"><xsl:value-of select="y"/></xsl:if></xsl:for-each></xsl:variable>
                                    <xsl:variable name="maxy"><xsl:for-each select="array"><xsl:sort select="y" data-type="number" order="descending"/><xsl:if test="position()=1"><xsl:value-of select="y"/></xsl:if></xsl:for-each></xsl:variable>
                                    this.pointFactory.createXY((int)(<xsl:value-of select="$minx"/> * <xsl:value-of select="$name"/>LayerInfo.getWidth() / (double)<xsl:value-of select="$name"/>ImageArray[0].getWidth()),
                                        (int)(<xsl:value-of select="$miny"/> * <xsl:value-of select="$name"/>LayerInfo.getHeight() / (double)<xsl:value-of select="$name"/>ImageArray[0].getHeight())),
                                    (int)(<xsl:value-of select="$maxx - $minx"/> * <xsl:value-of select="$name"/>LayerInfo.getWidth() / (double)<xsl:value-of select="$name"/>ImageArray[0].getWidth()),
                                    (int)(<xsl:value-of select="$maxy - $miny"/> * <xsl:value-of select="$name"/>LayerInfo.getHeight() / (double)<xsl:value-of select="$name"/>ImageArray[0].getHeight())
                                </xsl:when>
                                <xsl:otherwise>
                                this.pointFactory.createXY((int) (<xsl:value-of select="array[1]/x" /> * maskScaleX), (int) (<xsl:value-of select="array[1]/y" /> * maskScaleY)),
                                    (int) ((<xsl:value-of select="array[3]/x" /> - <xsl:value-of select="array[1]/x" />) * maskScaleX), (int) ((<xsl:value-of select="array[4]/y" /> - <xsl:value-of select="array[1]/y" />) * maskScaleY)
                                </xsl:otherwise>
                                </xsl:choose>
                                );
                                
//                this.logUtil.putF("Rectangle: " + <xsl:value-of select="$name" /><xsl:value-of select="$animationName" /><xsl:value-of select="$position" />CollisionMask, this, this.commonStrings.PROCESS);

                                    </xsl:if>
                
                            </xsl:for-each>
                            </xsl:if>
                        </xsl:for-each>
                    </xsl:for-each>

                    </xsl:if>

                    <xsl:for-each select="directions" >
                        <xsl:for-each select="sprites" >
                                                        
                            <xsl:variable name="image" ><xsl:value-of select="image" /></xsl:variable>
                            <xsl:variable name="position" ><xsl:value-of select="position()" /></xsl:variable>
                            <xsl:variable name="last" ><xsl:value-of select="last()" /></xsl:variable>
                            <xsl:if test="hasCustomCollisionMask = 'true'" >

                            <xsl:if test="position() = 1" >
                                <xsl:if test="contains($hasMoreThanOneImageOrRotationDisabled, 'found')" >
                rectangleArrayOfArrays[<xsl:value-of select="$animationPosition - 1" />] = new Rectangle[<xsl:value-of select="last()" />];
                                </xsl:if>
                            </xsl:if>

                            <xsl:for-each select="customCollisionMask" >
                                <xsl:if test="contains($hasMoreThanOneImageOrRotationDisabled, 'found')" >
                rectangleArrayOfArrays[<xsl:value-of select="$animationPosition - 1" />][<xsl:value-of select="$position - 1" />] = <xsl:value-of select="$animationName1" />CollisionMask;
                                </xsl:if>
                                <xsl:if test="not(contains($hasMoreThanOneImageOrRotationDisabled, 'found'))" >
                for(int index2 = 0; index2 <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> <xsl:value-of select="$animationTotal" />; index2++) {
                    for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> 360; index++) {
                        rectangleArrayOfArrays[index2][index] = <xsl:value-of select="$animationName1" />CollisionMask;
                    }
                }
                                </xsl:if>
                            </xsl:for-each>
                            </xsl:if>
                        </xsl:for-each>
                    </xsl:for-each>

                    <xsl:if test="$animationPosition = last() and (contains($hasCustomCollisionMask, 'found') or not(contains($hasMoreThanOneImageOrRotationDisabled, 'found') and contains($hasCustomCollisionMask, 'found')))" >
                this.addRectangleArrayOfArrays(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_ANIMATION_NAME, rectangleArrayOfArrays);
                    </xsl:if>

                    </xsl:if>
                </xsl:for-each>
                        </xsl:otherwise></xsl:choose>

                <xsl:for-each select="animations" >
                    <xsl:if test="string-length(name) > 0" >
                    <xsl:if test="$name != 'Player'" >
<!--                         or contains($name, 'MaskEnemy')-->
                    <xsl:if test="contains($name, 'Attack') or contains($name, 'Projectile')" >

                    //Has Name and not Player and (Attack or Projectile)
                    <xsl:variable name="animationName" ><xsl:value-of select="name" /></xsl:variable>
                    <xsl:variable name="animationPosition" ><xsl:value-of select="position()" /></xsl:variable>
                    <xsl:variable name="animationTotal" ><xsl:value-of select="last()" /></xsl:variable>

                    <xsl:variable name="hasCustomCollisionMask" >
                        <xsl:for-each select="directions" >
                            <xsl:for-each select="sprites" >                                                        
                                <xsl:if test="hasCustomCollisionMask = 'true'" >
                                    <xsl:if test="position() = 1" >found</xsl:if>
                                </xsl:if>
                            </xsl:for-each>
                        </xsl:for-each>
                    </xsl:variable>

                    <xsl:if test="$animationPosition = 1" >
                        <xsl:if test="contains($hasMoreThanOneImageOrRotationDisabled, 'found')" >
                final Rectangle[][] rectangleArrayOfArrays = new Rectangle[<xsl:value-of select="$animationTotal" />][0];
                        </xsl:if>
                        <xsl:if test="not(contains($hasMoreThanOneImageOrRotationDisabled, 'found'))" >
                final Rectangle[][] rectangleArrayOfArrays = new Rectangle[<xsl:value-of select="$animationTotal" />][360];
                        </xsl:if>
                        
                        <xsl:if test="not(contains($hasMoreThanOneImageOrRotationDisabled, 'found')) and not(contains($hasCustomCollisionMask, 'found'))" >
                //Auto generated CollisionMask for RotationAnimations
                final float autoScale = 1.0f;
                //this.logUtil.putF("<xsl:value-of select="$name" /> autoScale: " + autoScale, this, this.commonStrings.INIT);
                final float newX = (<xsl:value-of select="$name" />LayerInfo.getWidth() * 1.44f - <xsl:value-of select="$name" />LayerInfo.getWidth()) / 2;
                final float newY = (<xsl:value-of select="$name" />LayerInfo.getHeight() * 1.44f - <xsl:value-of select="$name" />LayerInfo.getHeight()) / 2;
                final Rectangle <xsl:value-of select="$name" />RotationCollisionMask = new Rectangle(
                                pointFactory.createXY((int) (newX * 3 * autoScale), (int) (newY * 3 * autoScale)), (int) (<xsl:value-of select="$name" />LayerInfo.getWidth() * 3 * autoScale), (int) (<xsl:value-of select="$name" />LayerInfo.getHeight() * 3 * autoScale)
                                );
                for(int index2 = 0; index2 <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> <xsl:value-of select="$animationTotal" />; index2++) {
                    for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> 360; index++) {
                        rectangleArrayOfArrays[index2][index] = <xsl:value-of select="$name" />RotationCollisionMask;
                    }
                }
                         </xsl:if>
                    </xsl:if>

                    <xsl:for-each select="directions" >
                        <xsl:for-each select="sprites" >
                            <xsl:if test="hasCustomCollisionMask = 'true'" >
                                
                            <xsl:variable name="position" ><xsl:value-of select="position()" /></xsl:variable>
                            <xsl:variable name="last" ><xsl:value-of select="last()" /></xsl:variable>
                            //customCollisionMask - <xsl:value-of select="image" /> - Attack

                            <xsl:if test="position() = 1" >
                                <xsl:if test="contains($hasMoreThanOneImageOrRotationDisabled, 'found')" >
                rectangleArrayOfArrays[<xsl:value-of select="$animationPosition - 1" />] = new Rectangle[<xsl:value-of select="last()" />];
                                </xsl:if>
                            </xsl:if>
                            
                            <xsl:for-each select="customCollisionMask" >
                final Rectangle <xsl:value-of select="$name" /><xsl:value-of select="$animationName" /><xsl:value-of select="$position" />CollisionMask = new Rectangle(
                                pointFactory.createXY((int) (<xsl:value-of select="array[1]/x" /> * scale), (int) (<xsl:value-of select="array[1]/y" /> * scale)),
                                    (int) ((<xsl:value-of select="array[3]/x" /> - <xsl:value-of select="array[1]/x" />) * scale), (int) ((<xsl:value-of select="array[4]/y" /> - <xsl:value-of select="array[1]/y" />) * scale)
                                );

//              this.logUtil.putF("Rectangle: " + <xsl:value-of select="$name" /><xsl:value-of select="$animationName" /><xsl:value-of select="$position" />CollisionMask, this, this.commonStrings.PROCESS);

                                <xsl:if test="contains($hasMoreThanOneImageOrRotationDisabled, 'found')" >
                rectangleArrayOfArrays[<xsl:value-of select="$animationPosition - 1" />][<xsl:value-of select="$position - 1" />] = <xsl:value-of select="$name" /><xsl:value-of select="$animationName" /><xsl:value-of select="$position" />CollisionMask;
                                </xsl:if>
                                <xsl:if test="not(contains($hasMoreThanOneImageOrRotationDisabled, 'found'))" >
               for(int index2 = 0; index2 <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> <xsl:value-of select="$animationTotal" />; index2++) {
                    for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> 360; index++) {
                        rectangleArrayOfArrays[index2][index] = <xsl:value-of select="$name" /><xsl:value-of select="$animationName" /><xsl:value-of select="$position" />CollisionMask;
                    }
                }
                                </xsl:if>

                            </xsl:for-each>
                            
                            </xsl:if>
                        </xsl:for-each>
                    </xsl:for-each>

                    <xsl:if test="$animationPosition = last()" >
                this.addRectangleArrayOfArrays(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_ANIMATION_NAME, rectangleArrayOfArrays);
                    </xsl:if>
                                                                                        
                    </xsl:if>                    
                    </xsl:if>
                    </xsl:if>
                </xsl:for-each>

                <xsl:variable name="groupInterfaceArray" >
                    <xsl:if test="string-length($parentGroupIfAny) > 0" >new Group[] {this.globals.<xsl:value-of select="$parentGroupIfAny" />GroupInterface, <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GroupInterface}</xsl:if>
                    <xsl:if test="string-length($parentGroupIfAny) = 0" >new Group[] {<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GroupInterface}</xsl:if>
                </xsl:variable>
                
                    <xsl:call-template name="objectsGroupsGDGameLayer" >
                        <xsl:with-param name="layerName" ><xsl:value-of select="$name" /></xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>

                </xsl:if>
            }
            </xsl:when>

            <xsl:when test="$typeValue = 'TileMap::CollisionMask' or $typeValue = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or type = 'PanelSpriteObject::PanelSprite' or $typeValue = 'ParticleSystem::ParticleEmitter'" >
                <xsl:variable name="stringValue" select="string" />
            private void add<xsl:value-of select="name" />TileMapAndParticleSystemAnimations(final ImageCache imageCache) throws Exception {
                <xsl:if test="not(contains($name, 'btn_'))" >
                //Animation Total: <xsl:value-of select="count(animations)" />

                <xsl:if test="type != 'PanelSpriteObject::PanelSprite'">
                final Image[] <xsl:value-of select="name" />ImageArray = (Image[]) imageCache.getHashtableP().get(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_IMAGE_ARRAY_NAME);

                if(<xsl:value-of select="name" />ImageArray == null) {
                    throw new Exception("<xsl:value-of select="name" />ImageArray was null (This happens 1 time during the initial loading)");
                } else {
                    this.logUtil.putF("<xsl:value-of select="name" />ImageArray found", this, this.commonStrings.INIT);
                }    

                </xsl:if>
                final AnimationInterfaceFactoryInterface[] <xsl:value-of select="name" />AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {
                    NullRotationAnimationFactory.getFactoryInstance()
                };

                final BasicAnimationInterfaceFactoryInterface[] <xsl:value-of select="name" />ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
                
                this.add(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(<xsl:value-of select="name" />AnimationInterfaceFactoryInterfaceArray));
                this.add(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(<xsl:value-of select="name" />ProceduralAnimationInterfaceFactoryInterfaceArray));

                final Rectangle <xsl:value-of select="name" />LayerInfo = new Rectangle(
                                pointFactory.createXY(0, 0),
                                0, 0
                                );

                                <xsl:variable name="layerName" ><xsl:value-of select="name" /></xsl:variable>

                                <xsl:variable name="parentGroupIfAny" >
                                    <xsl:call-template name="getGroupsForLayer" >
                                        <xsl:with-param name="layerName" ><xsl:value-of select="$layerName" /></xsl:with-param>
                                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                    </xsl:call-template>
                                </xsl:variable>
                this.addRectangle(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_RECTANGLE_NAME, <xsl:value-of select="name" />LayerInfo);

                <xsl:variable name="groupInterfaceArray" >
                    <xsl:if test="string-length($parentGroupIfAny) > 0" >new Group[] {this.globals.<xsl:value-of select="$parentGroupIfAny" />GroupInterface, <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GroupInterface}</xsl:if>
                    <xsl:if test="string-length($parentGroupIfAny) = 0" >new Group[] {<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GroupInterface}</xsl:if>
                </xsl:variable>
                
                    <xsl:call-template name="objectsGroupsGDGameLayer" >
                        <xsl:with-param name="layerName" ><xsl:value-of select="$name" /></xsl:with-param>
                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    </xsl:call-template>

                </xsl:if>
            }
            </xsl:when>

            <xsl:when test="$typeValue = 'PanelSpriteSlider::PanelSpriteSlider'" >
            private void add<xsl:value-of select="name" />PanelSpriteSliderAnimations(final ImageCache imageCache) throws Exception {
            
                final Image[] <xsl:value-of select="$name" />ImageArray = (Image[]) imageCache.getHashtableP().get(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_IMAGE_ARRAY_NAME);

                if(<xsl:value-of select="$name" />ImageArray == null) {
                    throw new Exception("<xsl:value-of select="$name" />ImageArray was null (This happens 1 time during the initial loading)");
                } else {
                    this.logUtil.putF("<xsl:value-of select="$name" />ImageArray found", this, this.commonStrings.INIT);
                }
                
                <xsl:for-each select="childrenContent" >
                    <xsl:for-each select="Label" >
                final int <xsl:value-of select="$name" />TextAnimationSize = (<xsl:value-of select="characterSize" />);
                    </xsl:for-each>
                </xsl:for-each>

                <xsl:variable name="hasMirrorFillBarBehavior" >
                <xsl:for-each select="behaviors" ><xsl:if test="type = 'MirrorFillBarExtension::MirrorFillBarBehavior'" >found</xsl:if></xsl:for-each>
                </xsl:variable>

                final AnimationInterfaceFactoryInterface[] <xsl:value-of select="$name" />AnimationInterfaceFactoryInterfaceArray0 = {
                <xsl:for-each select="childrenContent" >
                    <xsl:for-each select="Background" >
                    //Background
                    new AllBinaryJ2SEImageRotationAnimationFactory(
                        <xsl:value-of select="$name" />ImageArray[0],
                        <xsl:value-of select="$name" />ImageArray[0].getWidth(),
                        <xsl:value-of select="$name" />ImageArray[0].getHeight(),
                        angleIncrement,
                        AnimationBehaviorFactory.getInstance()
                        //new IndexedAnimationBehaviorFactory(<xsl:if test="looping = 'true'" >-1</xsl:if><xsl:if test="looping = 'false'" >1</xsl:if>, <xsl:value-of select="round(timeBetweenFrames * 1000)" />)
                    , false)
                    ,
                    </xsl:for-each>
                    <xsl:for-each select="FillBar" >
                    //FillBar
                    new LeftToRightImageAnimationFactory(
                        <xsl:value-of select="$name" />ImageArray[1], 
                        sequenceArray,
                        (<xsl:value-of select="$name" />ImageArray[0].getWidth() - <xsl:value-of select="$name" />ImageArray[1].getWidth()) / 2,
                        (<xsl:value-of select="$name" />ImageArray[0].getHeight() - <xsl:value-of select="$name" />ImageArray[1].getHeight()) / 2,
                        AnimationBehaviorFactory.getInstance()
                    )
                    ,
                        <xsl:if test="not(contains($hasMirrorFillBarBehavior, 'found'))" >
                    //MirrorFillBarExtension::MirrorFillBarBehavior
                    NullRotationAnimationFactory.getFactoryInstance(),
                        </xsl:if>
                        <xsl:for-each select="../../behaviors" >
                            <xsl:if test="type = 'MirrorFillBarExtension::MirrorFillBarBehavior'" >
                    new RightToLeftImageAnimationFactory(
                        <xsl:value-of select="$name" />ImageArray[2],
                        (<xsl:value-of select="$name" />ImageArray[0].getWidth() - <xsl:value-of select="$name" />ImageArray[2].getWidth()) / 2,
                        (<xsl:value-of select="$name" />ImageArray[0].getHeight() - <xsl:value-of select="$name" />ImageArray[2].getHeight()) / 2,
                        AnimationBehaviorFactory.getInstance()
                    )
                    ,
                            </xsl:if>
                        </xsl:for-each>
                    </xsl:for-each>
                    <xsl:for-each select="Thumb" >
                    //Thumb
                    AllBinaryJ2SEImageRotationAnimationFactory.createDXY(
                        <xsl:value-of select="$name" />ImageArray[4],
                        <xsl:value-of select="$name" />ImageArray[4].getWidth(),
                        <xsl:value-of select="$name" />ImageArray[4].getHeight(),
                        (<xsl:value-of select="$name" />ImageArray[0].getWidth() - <xsl:value-of select="$name" />ImageArray[1].getWidth()) / 2,
                        (<xsl:value-of select="$name" />ImageArray[0].getHeight() - <xsl:value-of select="$name" />ImageArray[4].getHeight()) / 2,
                        angleIncrement,
                        AnimationBehaviorFactory.getInstance()
                        //new IndexedAnimationBehaviorFactory(<xsl:if test="looping = 'true'" >-1</xsl:if><xsl:if test="looping = 'false'" >1</xsl:if>, <xsl:value-of select="round(timeBetweenFrames * 1000)" />)
                    , false)
                    ,
                    </xsl:for-each>
                    <xsl:for-each select="Label" >
                    //Label
                    new CustomTextAnimationFactory("", <xsl:value-of select="$name" />TextAnimationSize, AnimationBehaviorFactory.getInstance()) {
                        private final CommonStrings commonStrings = CommonStrings.getInstance();
                    
                        public void setInitialScale(final ScaleProperties scaleProperties) {
                            //super.setInitialScale(scaleProperties);
                            this.dx = 0;
                            this.dy = -1;
                            this.scaleProperties = scaleProperties;
                            //this.logUtil.put(new StringMaker().append("setInitialScale - font: ").append(scaleProperties.scaleHeight).toString(), this, this.commonStrings.PROCESS);
                            //this.scaleWidth = scaleProperties.scalwWidth;
                            final int fontSize = scaleProperties.scaleHeight;
                            scaleProperties.scaleHeight = (int) fontSize - (fontSize / 2);
                            this.font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, scaleProperties.scaleHeight);
                            this.logUtil.putF(new StringMaker().append("setInitialScale - font: ").appendint(this.font.getSize()).toString(), this, this.commonStrings.PROCESS);
                        }

                    },
                    </xsl:for-each>
                </xsl:for-each>
                };

                final AnimationInterfaceFactoryInterface[] <xsl:value-of select="$name" />AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {
                    new SliderAnimationInterfaceFactory(
                        <xsl:value-of select="$name" />AnimationInterfaceFactoryInterfaceArray0,
                        <xsl:value-of select="$name" />ImageArray[1].getWidth(),
                        <xsl:value-of select="$name" />ImageArray[1].getHeight(),
                        AnimationBehaviorFactory.getInstance()
                    ) {
                        public void setInitialScale(final ScaleProperties scaleProperties) {
                            final ScaleProperties scaleProperties1 = new ScaleProperties();
                            scaleProperties1.shouldScale = scaleProperties.shouldScale;
                            scaleProperties1.scaleX = scaleProperties.scaleX;
                            scaleProperties1.scaleY = scaleProperties.scaleY;
                            scaleProperties1.scaleWidth = (scaleProperties.scaleWidth * 253 / 265) - (scaleProperties.scaleWidth * 22 / 265);
                            scaleProperties1.scaleHeight = scaleProperties.scaleHeight;
                            super.setInitialScale(scaleProperties1);

                            this.basicAnimationInterfaceFactoryInterfaceArrayP[0].setInitialScale(scaleProperties);
                        
                            final ScaleProperties scaleProperties2 = new ScaleProperties();
                            scaleProperties2.shouldScale = scaleProperties.shouldScale;
                            scaleProperties2.scaleX = scaleProperties.scaleX;
                            scaleProperties2.scaleY = scaleProperties.scaleY;
                            scaleProperties2.scaleWidth = scaleProperties.scaleWidth * 253 / 265;
                            scaleProperties2.scaleHeight = scaleProperties.scaleHeight * 16 / 34;
                        
                            this.basicAnimationInterfaceFactoryInterfaceArrayP[1].setInitialScale(scaleProperties2);
                            this.basicAnimationInterfaceFactoryInterfaceArrayP[2].setInitialScale(scaleProperties2);

                            final ScaleProperties scaleProperties3 = new ScaleProperties();
                            scaleProperties3.shouldScale = scaleProperties.shouldScale;
                            scaleProperties3.scaleX = scaleProperties.scaleX;
                            scaleProperties3.scaleY = scaleProperties.scaleY;
                            scaleProperties3.scaleWidth = scaleProperties.scaleWidth * 22 / 265;
                            scaleProperties3.scaleHeight = scaleProperties.scaleHeight * 22 / 34;
                                                
                            this.basicAnimationInterfaceFactoryInterfaceArrayP[3].setInitialScale(scaleProperties3);

                            final ScaleProperties scaleProperties4 = new ScaleProperties();
                            scaleProperties4.shouldScale = scaleProperties.shouldScale;
                            scaleProperties4.scaleX = scaleProperties.scaleX;
                            scaleProperties4.scaleY = scaleProperties.scaleY;
                            scaleProperties4.scaleWidth = scaleProperties.scaleWidth;
                            scaleProperties4.scaleHeight = scaleProperties.scaleHeight;
                        
                            this.basicAnimationInterfaceFactoryInterfaceArrayP[4].setInitialScale(scaleProperties4);
                        }                        
                    }
                };
                
                final BasicAnimationInterfaceFactoryInterface[] <xsl:value-of select="$name" />ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];

                this.add(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(<xsl:value-of select="$name" />AnimationInterfaceFactoryInterfaceArray));
                this.add(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(<xsl:value-of select="$name" />ProceduralAnimationInterfaceFactoryInterfaceArray));

                final Rectangle <xsl:value-of select="$name" />LayerInfo = new Rectangle(
                                pointFactory.createXY(0, 0),
                <xsl:for-each select="childrenContent" >
                    <xsl:for-each select="Background" >
                        <xsl:value-of select="round(width)" />, <xsl:value-of select="round(height)" />
                    </xsl:for-each>
               </xsl:for-each>
                                );

                this.addRectangle(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_RECTANGLE_NAME, <xsl:value-of select="$name" />LayerInfo);

                //final GDConditionWithGroupActions <xsl:value-of select="$name" />GDConditionWithGroupActions = new GDConditionWithGroupActions();
            }
            </xsl:when>

            <xsl:when test="$typeValue = 'TextObject::Text'" >
                <xsl:variable name="stringValue" select="string" />
                <xsl:variable name="stringValue2" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="$stringValue" /></xsl:with-param><xsl:with-param name="find" ><xsl:value-of select="'&quot;'" /></xsl:with-param><xsl:with-param name="replacementText" >\"</xsl:with-param></xsl:call-template></xsl:variable>
                <xsl:variable name="multilineString" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="$stringValue2" /></xsl:with-param><xsl:with-param name="find" ><xsl:value-of select="'&#10;'" /></xsl:with-param><xsl:with-param name="replacementText" >\n").append("</xsl:with-param></xsl:call-template></xsl:variable>
                
            private void add<xsl:value-of select="name" />TextObjectAnimations(final ImageCache imageCache) throws Exception {

                final int <xsl:value-of select="name" />TextAnimationSize = (<xsl:value-of select="characterSize" /> * 3 / 2);

                final AnimationInterfaceFactoryInterface[] <xsl:value-of select="name" />AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {
                    new CustomTextAnimationFactory(
                        <xsl:if test="$multilineString = ''" >""</xsl:if>
                        <xsl:if test="$multilineString = '&quot;&quot;'" >""</xsl:if>
                        <xsl:if test="not($multilineString = '' or $multilineString = '&quot;&quot;') and not(contains($multilineString, '.append('))" >"<xsl:value-of select="$multilineString" />"</xsl:if>
                        <xsl:if test="not($multilineString = '' or $multilineString = '&quot;&quot;') and contains($multilineString, '.append(')" >new StringMaker().append("<xsl:value-of select="$multilineString" />").toString()</xsl:if>
                        , 
                        <xsl:value-of select="name" />TextAnimationSize, AnimationBehaviorFactory.getInstance())
                };

                final BasicAnimationInterfaceFactoryInterface[] <xsl:value-of select="name" />ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];

                this.add(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(<xsl:value-of select="name" />AnimationInterfaceFactoryInterfaceArray));
                this.add(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(<xsl:value-of select="name" />ProceduralAnimationInterfaceFactoryInterfaceArray));

                final Rectangle <xsl:value-of select="name" />LayerInfo = new Rectangle(
                                this.pointFactory.createXY(0, 0),
                                <xsl:value-of select="name" />TextAnimationSize * (12 - 1), <xsl:value-of select="name" />TextAnimationSize
                                );

                                <xsl:variable name="layerName" ><xsl:value-of select="name" /></xsl:variable>

                                <xsl:variable name="parentGroupIfAny" >
                                    <xsl:call-template name="getGroupsForLayer" >
                                        <xsl:with-param name="layerName" ><xsl:value-of select="$layerName" /></xsl:with-param>
                                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                    </xsl:call-template>
                                </xsl:variable>
                this.addRectangle(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_RECTANGLE_NAME, <xsl:value-of select="name" />LayerInfo);

                //final GDConditionWithGroupActions <xsl:value-of select="name" />GDConditionWithGroupActions = new GDConditionWithGroupActions();
            }
            </xsl:when>

            <xsl:when test="$typeValue = 'TextInput::TextInputObject'" >
                <xsl:variable name="stringValue" select="string" />
            private void add<xsl:value-of select="name" />TextInputObjectAnimations(final ImageCache imageCache) throws Exception {

                final int maxLength = <xsl:if test="content/maxLength" >(<xsl:value-of select="content/maxLength" /> == 0) ? 4096 : <xsl:value-of select="content/maxLength" />;</xsl:if><xsl:if test="not(content/maxLength)" >4096;</xsl:if>
                final int <xsl:value-of select="name" />TextInputAnimationSize = <xsl:value-of select="content/fontSize" />;
                //final int <xsl:value-of select="name" />TextInputAnimationSize = <xsl:value-of select="content/fontSize" /> / 2;

                final AnimationInterfaceFactoryInterface[] <xsl:value-of select="name" />AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {
                    new CustomTextBoxIndexedAnimationFactory(<xsl:value-of select="name" />TextInputAnimationSize, maxLength)
                };

                final BasicAnimationInterfaceFactoryInterface[] <xsl:value-of select="name" />ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];
                
                this.add(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(<xsl:value-of select="name" />AnimationInterfaceFactoryInterfaceArray));
                this.add(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(<xsl:value-of select="name" />ProceduralAnimationInterfaceFactoryInterfaceArray));

                final Rectangle <xsl:value-of select="name" />LayerInfo = new Rectangle(
                                pointFactory.createXY(0, 0),
                                <xsl:value-of select="name" />TextInputAnimationSize * (12 - 1), <xsl:value-of select="name" />TextInputAnimationSize
                                );

                                <xsl:variable name="layerName" ><xsl:value-of select="name" /></xsl:variable>

                                <xsl:variable name="parentGroupIfAny" >
                                    <xsl:call-template name="getGroupsForLayer" >
                                        <xsl:with-param name="layerName" ><xsl:value-of select="$layerName" /></xsl:with-param>
                                        <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                                    </xsl:call-template>
                                </xsl:variable>
                this.addRectangle(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_RECTANGLE_NAME, <xsl:value-of select="name" />LayerInfo);

                //final GDConditionWithGroupActions <xsl:value-of select="name" />GDConditionWithGroupActions = new GDConditionWithGroupActions();

            }
            </xsl:when>

            <xsl:when test="$typeValue = 'Scrollbar::Scrollbar'" >
                <xsl:text>&#10;</xsl:text>
            private void add<xsl:value-of select="name" />ScrollbarScrollbarAnimations(final ImageCache imageCache) throws Exception {

            //This impl is not done            
            if(true) throw new RuntimeException();

                final Image[] <xsl:value-of select="$name" />ImageArray = (Image[]) imageCache.getHashtableP().get(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_IMAGE_ARRAY_NAME);

                if(<xsl:value-of select="$name" />ImageArray == null) {
                    throw new Exception("<xsl:value-of select="$name" />ImageArray was null (This happens 1 time during the initial loading)");
                } else {
                    this.logUtil.putF("<xsl:value-of select="$name" />ImageArray found", this, this.commonStrings.INIT);
                }

                <xsl:for-each select="content" >
                //ThumbLengthMin=<xsl:value-of select="ThumbLengthMin" />
                </xsl:for-each>
                    
<!--                <xsl:for-each select="childrenContent" >
                    <xsl:for-each select="Label" >
                final int <xsl:value-of select="$name" />TextAnimationSize = (<xsl:value-of select="characterSize" />);
                    </xsl:for-each>
                </xsl:for-each>

                <xsl:variable name="hasMirrorFillBarBehavior" >
                <xsl:for-each select="behaviors" ><xsl:if test="type = 'MirrorFillBarExtension::MirrorFillBarBehavior'" >found</xsl:if></xsl:for-each>
                </xsl:variable>-->

                final AnimationInterfaceFactoryInterface[] <xsl:value-of select="$name" />AnimationInterfaceFactoryInterfaceArray0 = {
                <xsl:for-each select="childrenContent" >
                    <xsl:for-each select="Background" >
                    //Background
                    new AllBinaryJ2SEImageRotationAnimationFactory(
                        <xsl:value-of select="$name" />ImageArray[0],
                        <xsl:value-of select="$name" />ImageArray[0].getWidth(),
                        <xsl:value-of select="$name" />ImageArray[0].getHeight(),
                        angleIncrement,
                        AnimationBehaviorFactory.getInstance()
                        //new IndexedAnimationBehaviorFactory(<xsl:if test="looping = 'true'" >-1</xsl:if><xsl:if test="looping = 'false'" >1</xsl:if>, <xsl:value-of select="round(timeBetweenFrames * 1000)" />)
                    , true)
                    ,
                    </xsl:for-each>
                    <xsl:for-each select="FillBar" >
                    //FillBar
                    new TopToBottomImageAnimationFactory(
                        <xsl:value-of select="$name" />ImageArray[1], 
                        sequenceArray,
                        (<xsl:value-of select="$name" />ImageArray[0].getWidth() - <xsl:value-of select="$name" />ImageArray[1].getWidth()) / 2,
                        (<xsl:value-of select="$name" />ImageArray[0].getHeight() - <xsl:value-of select="$name" />ImageArray[1].getHeight()) / 2,
                        AnimationBehaviorFactory.getInstance()
                    )
                    ,
<!--                        <xsl:if test="not(contains($hasMirrorFillBarBehavior, 'found'))" >
                    NullRotationAnimationFactory.getFactoryInstance(),
                        </xsl:if>
                        <xsl:for-each select="../../behaviors" >
                            <xsl:if test="type = 'MirrorFillBarExtension::MirrorFillBarBehavior'" >
                    new BottomToTopImageAnimationFactory(
                        <xsl:value-of select="$name" />ImageArray[2],
                        (<xsl:value-of select="$name" />ImageArray[0].getWidth() - <xsl:value-of select="$name" />ImageArray[2].getWidth()) / 2,
                        (<xsl:value-of select="$name" />ImageArray[0].getHeight() - <xsl:value-of select="$name" />ImageArray[2].getHeight()) / 2,
                        AnimationBehaviorFactory.getInstance()
                    )
                    ,
                            </xsl:if>
                        </xsl:for-each>
-->
                    </xsl:for-each>
                    <xsl:for-each select="Thumb" >
                    //Thumb
                    AllBinaryJ2SEImageRotationAnimationFactory.createDXY(
                        <xsl:value-of select="$name" />ImageArray[4],
                        <xsl:value-of select="$name" />ImageArray[4].getWidth(),
                        <xsl:value-of select="$name" />ImageArray[4].getHeight(),
                        (<xsl:value-of select="$name" />ImageArray[0].getWidth() - <xsl:value-of select="$name" />ImageArray[1].getWidth()) / 2,
                        (<xsl:value-of select="$name" />ImageArray[0].getHeight() - <xsl:value-of select="$name" />ImageArray[4].getHeight()) / 2,
                        angleIncrement,
                        AnimationBehaviorFactory.getInstance()
                        //new IndexedAnimationBehaviorFactory(<xsl:if test="looping = 'true'" >-1</xsl:if><xsl:if test="looping = 'false'" >1</xsl:if>, <xsl:value-of select="round(timeBetweenFrames * 1000)" />)
                    , true)
                    ,
                    </xsl:for-each>
<!--                    <xsl:for-each select="Label" >
                    //Label
                    new CustomTextAnimationFactory("", <xsl:value-of select="$name" />TextAnimationSize, AnimationBehaviorFactory.getInstance()) {
                        private final CommonStrings commonStrings = CommonStrings.getInstance();
                    
                        public void setInitialScale(final ScaleProperties scaleProperties) {
                            //super.setInitialScale(scaleProperties);
                            this.dx = 0;
                            this.dy = -1;
                            this.scaleProperties = scaleProperties;
                            //this.logUtil.put(new StringMaker().append("setInitialScale - font: ").append(scaleProperties.scaleHeight).toString(), this, this.commonStrings.PROCESS);
                            //this.scaleWidth = scaleProperties.scalwWidth;
                            final int fontSize = scaleProperties.scaleHeight;
                            scaleProperties.scaleHeight = (int) fontSize - (fontSize / 2);
                            this.font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, scaleProperties.scaleHeight);
                            this.logUtil.putF(new StringMaker().append("setInitialScale - font: ").appendint(this.font.getSize()).toString(), this, this.commonStrings.PROCESS);
                        }

                    },
                    </xsl:for-each>-->
                </xsl:for-each>
                };

                final AnimationInterfaceFactoryInterface[] <xsl:value-of select="$name" />AnimationInterfaceFactoryInterfaceArray = new AnimationInterfaceFactoryInterface[] {
                    new ScrollBarAnimationInterfaceFactory(
                        <xsl:value-of select="$name" />AnimationInterfaceFactoryInterfaceArray0,
                        <xsl:value-of select="$name" />ImageArray[1].getWidth(),
                        <xsl:value-of select="$name" />ImageArray[1].getHeight(),
                        AnimationBehaviorFactory.getInstance()
                    ) {
                        public void setInitialScale(final ScaleProperties scaleProperties) {
                            final ScaleProperties scaleProperties1 = new ScaleProperties();
                            scaleProperties1.shouldScale = scaleProperties.shouldScale;
                            scaleProperties1.scaleX = scaleProperties.scaleX;
                            scaleProperties1.scaleY = scaleProperties.scaleY;
                            scaleProperties1.scaleWidth = (scaleProperties.scaleWidth * 253 / 265) - (scaleProperties.scaleWidth * 22 / 265);
                            scaleProperties1.scaleHeight = scaleProperties.scaleHeight;
                            super.setInitialScale(scaleProperties1);

                            this.basicAnimationInterfaceFactoryInterfaceArrayP[0].setInitialScale(scaleProperties);
                        
                            final ScaleProperties scaleProperties2 = new ScaleProperties();
                            scaleProperties2.shouldScale = scaleProperties.shouldScale;
                            scaleProperties2.scaleX = scaleProperties.scaleX;
                            scaleProperties2.scaleY = scaleProperties.scaleY;
                            scaleProperties2.scaleWidth = scaleProperties.scaleWidth * 253 / 265;
                            scaleProperties2.scaleHeight = scaleProperties.scaleHeight * 16 / 34;
                        
                            this.basicAnimationInterfaceFactoryInterfaceArrayP[1].setInitialScale(scaleProperties2);
                            this.basicAnimationInterfaceFactoryInterfaceArrayP[2].setInitialScale(scaleProperties2);

                            final ScaleProperties scaleProperties3 = new ScaleProperties();
                            scaleProperties3.shouldScale = scaleProperties.shouldScale;
                            scaleProperties3.scaleX = scaleProperties.scaleX;
                            scaleProperties3.scaleY = scaleProperties.scaleY;
                            scaleProperties3.scaleWidth = scaleProperties.scaleWidth * 22 / 265;
                            scaleProperties3.scaleHeight = scaleProperties.scaleHeight * 22 / 34;
                                                
                            this.basicAnimationInterfaceFactoryInterfaceArrayP[3].setInitialScale(scaleProperties3);

                            final ScaleProperties scaleProperties4 = new ScaleProperties();
                            scaleProperties4.shouldScale = scaleProperties.shouldScale;
                            scaleProperties4.scaleX = scaleProperties.scaleX;
                            scaleProperties4.scaleY = scaleProperties.scaleY;
                            scaleProperties4.scaleWidth = scaleProperties.scaleWidth;
                            scaleProperties4.scaleHeight = scaleProperties.scaleHeight;
                        
                            this.basicAnimationInterfaceFactoryInterfaceArrayP[4].setInitialScale(scaleProperties4);
                        }                        
                    }
                };
                
                final BasicAnimationInterfaceFactoryInterface[] <xsl:value-of select="$name" />ProceduralAnimationInterfaceFactoryInterfaceArray = new BasicAnimationInterfaceFactoryInterface[0];

                this.add(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_ANIMATION_NAME, new AnimationInterfaceFactoryInterfaceComposite(<xsl:value-of select="$name" />AnimationInterfaceFactoryInterfaceArray));
                this.add(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_PROCEDURAL_ANIMATION_NAME, new BaseAnimationInterfaceFactoryInterfaceComposite(<xsl:value-of select="$name" />ProceduralAnimationInterfaceFactoryInterfaceArray));

                final Rectangle <xsl:value-of select="$name" />LayerInfo = new Rectangle(
                                pointFactory.createXY(0, 0),
                <xsl:for-each select="childrenContent" >
                    <xsl:for-each select="Background" >
                        <xsl:value-of select="round(width)" />, <xsl:value-of select="round(height)" />
                    </xsl:for-each>
               </xsl:for-each>
                                );

                this.addRectangle(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase" />_RECTANGLE_NAME, <xsl:value-of select="$name" />LayerInfo);

                //final GDConditionWithGroupActions <xsl:value-of select="$name" />GDConditionWithGroupActions = new GDConditionWithGroupActions();
            }
            </xsl:when>

            <xsl:when test="$typeValue = 'TextEntryObject::TextEntry'" >
                <xsl:variable name="stringValue" select="string" />

                //final GDConditionWithGroupActions <xsl:value-of select="name" />GDConditionWithGroupActions = new GDConditionWithGroupActions();

            </xsl:when>

            <xsl:when test="$typeValue = 'PrimitiveDrawing::Drawer'" >
                <xsl:text>&#10;</xsl:text>
                //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTED
            </xsl:when>
            <xsl:when test="$typeValue = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick'" >
                <xsl:text>&#10;</xsl:text>
                //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTED
            </xsl:when>
            <xsl:when test="$typeValue = 'SelectBox::SelectBox'" >
                <xsl:text>&#10;</xsl:text>
                //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTED - probably not needed
            </xsl:when>

            <xsl:otherwise>
                <xsl:text>&#10;</xsl:text>
                //<xsl:value-of select="$typeValue" /> NOT_IMPLEMENTED
            </xsl:otherwise>

            </xsl:choose>
            
            </xsl:if>

        </xsl:for-each>
        //objectsAssign - j2seAnimationFactory - END
    </xsl:template>

</xsl:stylesheet>
