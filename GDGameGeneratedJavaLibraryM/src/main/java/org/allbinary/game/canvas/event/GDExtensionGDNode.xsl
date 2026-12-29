<?xml version="1.0" encoding="UTF-8" ?>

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

    <xsl:output method="html" indent="yes" />

    <xsl:template name="extensionGDNode" >

        <xsl:variable name="extensionName" ><xsl:value-of select="name" /></xsl:variable>

                            //extensionGDNode - //name=<xsl:value-of select="name" /> - //version=<xsl:value-of select="version" />
                            //fullName=<xsl:value-of select="fullName" />
                            //shortDescription=<xsl:value-of select="normalize-space(shortDescription)" />
                            //author=<xsl:value-of select="author" />
                            //category=<xsl:value-of select="category" />
                            //extensionNamespace=<xsl:value-of select="extensionNamespace" />
                            //gdevelopVersion=<xsl:value-of select="gdevelopVersion" />
                            //helpPath=<xsl:value-of select="helpPath" />
                            //iconUrl=Use for Editor only
                            //previewIconUrl=Use for Editor only
                            //tags=Use for Editor only
                            //authorIds=Use for Editor only
                            //dependencies=Use for Editor only
                            
                            //eventsFunctions - template - <xsl:value-of select="$extensionName" />
                            <xsl:for-each select="eventsFunctions" >
                                //eventsFunctions - <xsl:value-of select="$extensionName" />
                                <xsl:call-template name="eventsFunctionsGDNode" >
                                    <xsl:with-param name="extensionName" ><xsl:value-of select="$extensionName" /></xsl:with-param>
                                </xsl:call-template>
                            </xsl:for-each>
                            
                    <xsl:for-each select="eventsBasedBehaviors" >
                                //eventsBasedBehaviors
                    </xsl:for-each>
                    <xsl:for-each select="eventsBasedObjects | eventsBasedBehaviors[not(name = ../eventsBasedObjects/name)]" >
                        <xsl:variable name="eventsBasedObjectsName" ><xsl:value-of select="name" /></xsl:variable>
                                //eventsBasedObjects - //name=<xsl:value-of select="name" />
                                //fullName=<xsl:value-of select="fullName" />
                                //defaultName=<xsl:value-of select="defaultName" />
                                /*description=<xsl:value-of select="description" />*/
                                //areaMaxX=<xsl:value-of select="areaMaxX" />
                                //areaMaxY=<xsl:value-of select="areaMaxY" />
                                //areaMaxZ=<xsl:value-of select="areaMaxZ" />
                                //areaMinX=<xsl:value-of select="areaMinX" />
                                //areaMinY=<xsl:value-of select="areaMinY" />
                                //areaMinZ=<xsl:value-of select="areaMinZ" />
                                //isInnerAreaFollowingParentSize=<xsl:value-of select="isInnerAreaFollowingParentSize" />
                                //isUsingLegacyInstancesRenderer=<xsl:value-of select="isUsingLegacyInstancesRenderer" />

<!--          "objects": [],
          "objectsFolderStructure": {
            "folderName": "__ROOT",
            "children": [
            ]
          },
          "objectsGroups": [],
          "layers": [],
          "instances": [],
          "editionSettings": {},-->

                            //eventsFunctions - template - <xsl:value-of select="$extensionName" />
                            <xsl:for-each select="eventsFunctions" >
                                //eventsFunctions - <xsl:value-of select="$extensionName" />
                                <xsl:call-template name="eventsFunctionsGDNode" >
                                    <xsl:with-param name="extensionName" ><xsl:value-of select="$extensionName" />__<xsl:value-of select="$eventsBasedObjectsName" /></xsl:with-param>
                                </xsl:call-template>
                            </xsl:for-each>

<!--          "propertyDescriptors": [],
          "propertiesFolderStructure": {
            "folderName": "__ROOT",
            "children": [
          "variants": []                                -->
                        
                    </xsl:for-each>

    </xsl:template>

    <xsl:template name="extensionCondition">
        <xsl:choose>
            <xsl:when test="type/value = 'BuiltinCommonInstructions::And' or type/value = 'BuiltinCommonInstructions::Or'">
                <xsl:if test="type/inverted = 'true'">!</xsl:if>(
                <xsl:for-each select="subInstructions">
                    <xsl:if test="position() != 1">
                        <xsl:choose>
                            <xsl:when test="../type/value = 'BuiltinCommonInstructions::And'"><xsl:text disable-output-escaping="yes"> &amp;&amp; </xsl:text></xsl:when>
                            <xsl:otherwise> || </xsl:otherwise>
                        </xsl:choose>
                    </xsl:if>
                    <xsl:call-template name="extensionCondition"/>
                </xsl:for-each>)
            </xsl:when>
            <xsl:when test="type/value='BuiltinCommonInstructions::Once' and count(../conditions)=1 and not(ancestor::events/parent::events) and ancestor::eventsBasedBehaviors and ancestor::eventsFunctions[name='doStepPostEvents']">frame.firstStep("<xsl:value-of select="generate-id()"/>")</xsl:when>
            <xsl:otherwise>frame.condition(<xsl:call-template name="instructionParameters"/>)</xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="extensionNumericBody">
        <xsl:for-each select="events[not(disabled = 'true') and not(type = 'BuiltinCommonInstructions::Comment')]">
            <xsl:variable name="id" select="number(substring(generate-id(), 2) - 65536)"/>
            <xsl:if test="type = 'BuiltinCommonInstructions::ForEachChildVariable'">
                for (final String child<xsl:value-of select="$id"/> : frame.childKeys("<xsl:value-of select="iterableVariableName"/>")) {
                    frame.bindChild("<xsl:value-of select="iterableVariableName"/>", child<xsl:value-of select="$id"/>, "<xsl:value-of select="keyIteratorVariableName"/>", "<xsl:value-of select="valueIteratorVariableName"/>");
            </xsl:if>
            <xsl:if test="type = 'BuiltinCommonInstructions::Repeat'">
                final int total<xsl:value-of select="$id"/> = frame.repetitions("<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="repeatExpression"/></xsl:call-template>");
                for (int step<xsl:value-of select="$id"/> = 0; step<xsl:value-of select="$id"/> <xsl:text disable-output-escaping="yes">&lt;</xsl:text> total<xsl:value-of select="$id"/>; step<xsl:value-of select="$id"/>++) {
            </xsl:if>
            <xsl:if test="type = 'BuiltinCommonInstructions::While'">
                while (frame.canContinue()<xsl:for-each select="whileConditions"><xsl:text disable-output-escaping="yes"> &amp;&amp; </xsl:text><xsl:call-template name="extensionCondition"/></xsl:for-each>) {
            </xsl:if>
            <xsl:if test="type = 'BuiltinCommonInstructions::ForEach'">
                for (final GDGameLayer selected<xsl:value-of select="$id"/> : frame.snapshot("<xsl:value-of select="object"/>")) {
                    frame.select("<xsl:value-of select="object"/>", selected<xsl:value-of select="$id"/>);
            </xsl:if>
            <xsl:for-each select="conditions">
                if (<xsl:call-template name="extensionCondition"/>) {
            </xsl:for-each>
            <xsl:for-each select="actions">
                <xsl:choose>
                    <xsl:when test="type/value='Scene' and /game/layouts/name=translate(current()/parameters[2],'&quot;','')">
                        <xsl:variable name="target" select="translate(parameters[2], '&quot;', '')"/>
                        ((MyCanvas)ABToGBUtil.getInstance().abCanvas).getCustomCommandListener().commandAction(
                            GDGameCommandFactory.getInstance().<xsl:value-of select="translate($target,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/>_GD_LAYOUT,
                            ProgressCanvasFactory.getInstance()</xsl:when>
                    <xsl:when test="type/value = 'SetReturnNumber'">frame.setResult(</xsl:when>
                    <xsl:when test="type/value = 'ModVarScene'">frame.assign(</xsl:when>
                    <xsl:otherwise>frame.action(<xsl:call-template name="instructionParameters"/></xsl:otherwise>
                </xsl:choose>
                <xsl:for-each select="parameters[../type/value = 'SetReturnNumber' or ../type/value = 'ModVarScene']">
                    <xsl:if test="position() != 1">, </xsl:if>
                    <xsl:text>"</xsl:text><xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="translate(., '&#13;&#10;', '  ')"/></xsl:call-template><xsl:text>"</xsl:text>
                </xsl:for-each>);
            </xsl:for-each>
            <xsl:call-template name="extensionNumericBody"/>
            <xsl:for-each select="conditions">}</xsl:for-each>
            <xsl:if test="type = 'BuiltinCommonInstructions::ForEachChildVariable' or type = 'BuiltinCommonInstructions::ForEach' or type = 'BuiltinCommonInstructions::Repeat' or type = 'BuiltinCommonInstructions::While'">}</xsl:if>
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="extensionUsesNumericBody">
        <xsl:variable name="arrayInstruction" select=".//actions[type/value='CopyVariableToArgument' or type/value='CopyVariableToArgument2' or type/value='SceneVariableRemoveAt' or type/value='GlobalVariablePushString' or type/value='GlobalVariableRemoveAt' or type/value='PushStringToObjectVariable'] or .//conditions[type/value='SceneVariableChildCount']"/>
        <xsl:variable name="argumentBoolean" select=".//conditions[type/value='CompareArgumentAsString'] and not(.//actions[not(type/value='SetObjectVariableAsBoolean')])"/>
        <xsl:variable name="layerArguments" select="parameters[type='layer'] and .//actions[type/value='SetCameraX' or type/value='SetCameraY']"/>
        <!-- Local numeric variables are expressions in the event frame, not Java parameters. -->
        <xsl:variable name="propertyComparison" select="../self::eventsBasedObjects/propertyDescriptors and .//conditions[type/value='BuiltinCommonInstructions::CompareNumbers']"/>
        <xsl:variable name="propertyAssignment" select="../self::eventsBasedObjects/propertyDescriptors/name = .//actions[type/value='SetNumberVariable']/parameters[1]"/>
        <xsl:variable name="localAssignment" select="$propertyComparison or $propertyAssignment or .//events/variables[type='number' and name=../actions[type/value='SetNumberVariable']/parameters[1]]"/>
        <xsl:if test="not(.//actions[type/value='Wait']) and ((count(parameters)=1 and parameters[type='objectList' and supplementaryInformation='TextObject::Text'] and .//actions[type/value='TextObject::String']) or .//conditions[type/value='TiledSpriteObject::Opacity'] or $arrayInstruction or $argumentBoolean or $layerArguments or $localAssignment or .//actions/parameters[contains(., 'GetArgumentAsString(')] or ../eventsFunctions[.//events[type='BuiltinCommonInstructions::ForEachChildVariable']] or ../sceneVariables[name='Layers' and type='structure'] or .//conditions[parameters[contains(., 'ArrayTools::this.gdUtil.IndexOf(') or contains(., 'ArrayTools::this.gdUtil.IndexOfStr(')]] or ../sceneVariables[type='structure' and name='Inventories'] or .//actions[type/value = 'SetReturnString'] or ../eventsBasedBehaviors or ../eventsFunctions[.//events[type = 'BuiltinCommonInstructions::ForEach' or type = 'BuiltinCommonInstructions::While']] or ../self::eventsBasedBehaviors or ../self::eventsBasedObjects[eventsFunctions/functionType = 'ActionWithOperator' or eventsFunctions//conditions[contains(type/value,'::SwitchFSM::')]] or
            (.//actions[type/value = 'SetReturnNumber'] and
            not(.//actions[not(type/value = 'SetReturnNumber' or type/value = 'ModVarScene')]) and
            not(.//conditions[not(type/value = 'Width' or type/value = 'Height' or type/value = 'Angle' or type/value = 'VarScene')]) and
            not(.//events[not(type = 'BuiltinCommonInstructions::Standard' or type = 'BuiltinCommonInstructions::ForEach' or type = 'BuiltinCommonInstructions::Group' or type = 'BuiltinCommonInstructions::Comment')] )))">yes</xsl:if>
    </xsl:template>

    <xsl:template name="eventsFunctionsGDNode">
        <xsl:param name="extensionName"/>
        <xsl:variable name="numeric"><xsl:call-template name="extensionUsesNumericBody"/></xsl:variable>
        <xsl:choose>
            <xsl:when test="$numeric = 'yes' or ($extensionName='HexagonalGrid' and (name='SnapObjectToPointyToppedHexagonalGrid' or name='SnapObjectToBubbleGrid')) or ($extensionName='Checkpoints' and name='CheckpointExist') or ($extensionName='ExtendedMath' and (name='IsEven' or name='IsOdd'))">
                <xsl:text>&#10;</xsl:text><xsl:value-of select="$extensionName"/>__<xsl:value-of select="name"/>GDNode =
                    new GDExtensionExpression(-<xsl:value-of select="number(substring(generate-id(), 2) - 65536)"/>, this.gameGlobals, this, new String[] {""<xsl:for-each select="parameters">, "<xsl:value-of select="name"/>"</xsl:for-each><xsl:if test="functionType = 'ActionWithOperator'">, "Value"</xsl:if>}) {
                        <xsl:if test="functionType='ActionWithOperator' and string-length(getterName)>0 and parent::eventsFunctionsExtensions">
                        @Override
                        protected String operatorGetter() { return "<xsl:value-of select="$extensionName"/>__<xsl:value-of select="getterName"/>GDNode"; }
                        </xsl:if>
                        <xsl:if test="parent::eventsBasedBehaviors and parameters[type='expression'] and not(functionType='ActionWithOperator')">
                        @Override
                        protected boolean numericParameter(final int position) {
                            return <xsl:for-each select="parameters[type='expression']"><xsl:if test="position()!=1"> || </xsl:if>position == <xsl:value-of select="count(preceding-sibling::parameters)+1"/></xsl:for-each>;
                        }
                        </xsl:if>
                        @Override
                        protected void evaluate(final Frame frame) throws Exception {
                            <xsl:if test="parent::eventsFunctionsExtensions">
                                frame.extension = "<xsl:value-of select="$extensionName"/>";
                            </xsl:if>
                            <xsl:if test="$extensionName='HexagonalGrid' and name='SnapObjectToPointyToppedHexagonalGrid' and events[type='BuiltinCommonInstructions::JsCode']">
                                frame.snapPointyGrid();
                            </xsl:if>
                            <xsl:if test="events/inlineCode[contains(.,'noiseManager.getGenerator(name).frequency = eventsFunctionContext.getArgument')]">
                                frame.setNoiseFrequency();
                            </xsl:if>
                            <xsl:if test="events/inlineCode[contains(.,'eventsFunctionContext.returnValue = ') and contains(.,'noiseManager.getGenerator(name).frequency;')]">
                                frame.readNoiseFrequency();
                            </xsl:if>
                            <xsl:if test="parent::eventsBasedBehaviors">
                            frame.extension = "<xsl:value-of select="../../name"/>";
                            frame.behaviorType = "<xsl:value-of select="../name"/>";
                            <xsl:for-each select="../propertyDescriptors">
                            frame.defaultValue("<xsl:value-of select="name"/>", "<xsl:value-of select="type"/>", "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="translate(value, '&#13;&#10;', '  ')"/></xsl:call-template>");
                            </xsl:for-each>
                            </xsl:if>
                            <xsl:choose>
                                <xsl:when test="$extensionName='HexagonalGrid' and name='SnapObjectToBubbleGrid' and events/actions[type/value='HexagonalGrid::SnapObjectToPointyToppedHexagonalGrid']">
                                    frame.bind("CellHeight", frame.number("<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="events/actions[type/value='HexagonalGrid::SnapObjectToPointyToppedHexagonalGrid']/parameters[4]"/></xsl:call-template>"));
                                    frame.snapPointyGrid();
                                </xsl:when>
                                <xsl:when test="../../name='ShadowClones' and ../name='ShadowCloneEmitter' and name='AnimateClones'">
                                    frame.animateClones();
                                </xsl:when>
                                <xsl:otherwise><xsl:call-template name="extensionNumericBody"/></xsl:otherwise>
                            </xsl:choose>
                        }
                    };
            </xsl:when>
            <xsl:otherwise>
                <xsl:call-template name="extensionEventNodes"><xsl:with-param name="extensionName" select="$extensionName"/></xsl:call-template>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="extensionEventNodes" >
        <xsl:param name="extensionName" />        

        <xsl:variable name="quote" >"</xsl:variable>

                            <xsl:variable name="eventsFunctionsName" ><xsl:value-of select="name" /></xsl:variable>
                            //name=<xsl:value-of select="name" /> - //eventsFunctions
                            //fullName=<xsl:value-of select="fullName" />
                            //functionType=<xsl:value-of select="functionType" />
                            /*description=<xsl:value-of select="description" />*/
                            /*sentence=<xsl:value-of select="sentence" />*/

                        <xsl:for-each select="events" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                            <xsl:if test="type != 'BuiltinCommonInstructions::Comment' and type != 'BuiltinCommonInstructions::Link'" >
                            <xsl:text>&#10;</xsl:text><xsl:text>
                            </xsl:text>final GDNode <xsl:value-of select="$extensionName" />__<xsl:value-of select="$eventsFunctionsName" />_<xsl:value-of select="position()" />_GDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = new GDNode(-<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />) {
                            
                                //private final String EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "Event - nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> totalRecursions=-1 type=<xsl:value-of select="type" /> disable=<xsl:value-of select="disabled" />";
                                <xsl:text>&#10;</xsl:text>

                                private final GDUtil gdUtil = GDUtil.getInstance();
                                private final Object[] mappedObjectArray = new Object[<xsl:value-of select="count(../parameters) + 1" />];
                                private final int[] mappedIntArray = new int[<xsl:value-of select="count(../parameters) + 1" />];
                                private final long[] mappedLongArray = new long[<xsl:value-of select="count(../parameters) + 1" />];
                                private final float[] mappedFloatArray = new float[<xsl:value-of select="count(../parameters) + 1" />];

                                //eventsFunctionsGDNode - event - <xsl:value-of select="position()" /> - //extension
                                @Override
                                public boolean processExtensionParams(final Object[] objectArray, final int[] intArray, final long[] longArray, final float[] floatArray) {
                                                        
                                    //this.logUtil.putF(EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                <xsl:for-each select="../objectGroups" >
                            //objectGroups
                </xsl:for-each>
                                                                        
                                    //Map from action params to extension params
                                    
                <xsl:for-each select="../parameters" >
                            //name=<xsl:value-of select="name" /> - //parameters
                            //description=<xsl:value-of select="description" />
                            //type=<xsl:value-of select="type" />
                        <xsl:choose>
                            <xsl:when test="type = 'objectList' and preceding-sibling::parameters[type='objectList']/name = name">
                                <!-- Repeated object slots remain available to positional callers. -->
                            </xsl:when>
                            <xsl:when test="type = 'objectList'" >
                        final GDGameLayer <xsl:value-of select="name" />GameLayer = (GDGameLayer) objectArray[<xsl:value-of select="position()" />];
                        final GDObject <xsl:value-of select="name" /> = <xsl:value-of select="name" />GameLayer.gdObject;
                            </xsl:when>
                            <xsl:when test="type = 'expression'" >
                        final int <xsl:value-of select="name" /> = intArray[<xsl:value-of select="position()" />];
                            </xsl:when>
                            <xsl:when test="type='layer' and not(name=preceding-sibling::parameters/name)">
                        final String <xsl:value-of select="name"/> = objectArray.length <xsl:text disable-output-escaping="yes">&gt; </xsl:text><xsl:value-of select="position()"/><xsl:text disable-output-escaping="yes"> &amp;&amp; </xsl:text>objectArray[<xsl:value-of select="position()"/>] instanceof String
                                ? (String)objectArray[<xsl:value-of select="position()"/>] : "";
                            </xsl:when>
                            <xsl:otherwise>
                        //Otherwise - events - parameters - //type=<xsl:value-of select="type" />
                            </xsl:otherwise>
                        </xsl:choose>
                </xsl:for-each>

                    <xsl:for-each select="conditions" >
                        
                        <xsl:choose>
                    <!-- An instruction condition resolves namespaced operands by the caller's
                         named slots. Repacking its expression into an integer loses that binding. -->
                    <xsl:when test="type/value = 'CompareArgumentAsNumber' or parameters[contains(.,'::this.gdUtil.')] or
                            type/value='GlobalVolume' or type/value='SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked' or
                            type/value='SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked' or type/value='SpriteToggleSwitch::SpriteToggleSwitch::IsHovered'">
                        if (NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />.processExtensionParams(objectArray, intArray, longArray, floatArray)) {
                    </xsl:when>
                    <xsl:otherwise>
                <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                        <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                        //Condition (Displayed 2 times) nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> parameters=<xsl:value-of select="$parametersAsString" />
                        
                <xsl:for-each select="parameters" >
                    <xsl:variable name="param" ><xsl:value-of select="text()" /></xsl:variable>
                    <xsl:variable name="type" ><xsl:for-each select="../../../parameters" ><xsl:if test="($param = name and type='objectList') or (type != 'objectList' and contains($param, name))" ><xsl:value-of select="type" /></xsl:if></xsl:for-each></xsl:variable>
                        //conditions - //parameters - //type=<xsl:value-of select="$type" />
                        <xsl:choose>
                            <xsl:when test="../type/value='BuiltinCommonInstructions::CompareNumbers' and contains($param,'.SqDistanceToPosition(') and contains($param,'::this.gdUtil.DestinationX()') and contains($param,'::this.gdUtil.DestinationY()') and ancestor::eventsFunctions[1]/parameters[name=substring-before($param,'.SqDistanceToPosition(') and type='objectList']">
                        mappedIntArray[<xsl:value-of select="position()"/>] = GDSceneGlobals.current().instructions.navigation.distanceSquared(<xsl:value-of select="substring-before($param,'.SqDistanceToPosition(')"/>GameLayer);
                            </xsl:when>
                            <xsl:when test="starts-with($param,'this.gdUtil.GetArgumentAsNumber(&quot;') and ancestor::eventsFunctions[1]/parameters[type='expression']/name=substring-before(substring-after($param,'&quot;'),'&quot;') and substring-after(substring-after($param,'&quot;'),'&quot;')=')'">
                                mappedIntArray[<xsl:value-of select="position()"/>] = <xsl:value-of select="substring-before(substring-after($param,'&quot;'),'&quot;')"/>;
                            </xsl:when>
                            <xsl:when test="../type/value = 'BuiltinCommonInstructions::CompareNumbers'" >
                        mappedIntArray[<xsl:value-of select="position()" />] = <xsl:if test="position() = 2" ><xsl:if test="$param = '&lt;='" >-3</xsl:if><xsl:if test="$param = '&gt;='" >3</xsl:if><xsl:if test="$param = '!='" >-2</xsl:if><xsl:if test="$param = '&lt;'" >-1</xsl:if><xsl:if test="$param = '='" >0</xsl:if><xsl:if test="$param = '&gt;'" >1</xsl:if></xsl:if><xsl:if test="position() != 2" ><xsl:value-of select="$param" /></xsl:if>;
                            </xsl:when>
                            <xsl:when test="$type = 'objectList'" >
                        mappedObjectArray[<xsl:value-of select="position()" />] = <xsl:value-of select="$param" />GameLayer;
                            </xsl:when>
                            <xsl:when test="contains($type, 'expression')" >
                        mappedIntArray[<xsl:value-of select="position()" />] = <xsl:value-of select="$param" />;
                            </xsl:when>
                            <xsl:otherwise>
                        //Otherwise - conditions - parameters - //type=<xsl:value-of select="$type" />
                            </xsl:otherwise>
                        </xsl:choose>
                </xsl:for-each>
                        
                        //Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                        <xsl:choose>
                            <xsl:when test="type/value='GetArgumentAsBoolean'">
                                <xsl:variable name="argument" select="parameters[1]"/>
                                <xsl:variable name="slot" select="count(ancestor::eventsFunctions[1]/parameters[name=$argument]/preceding-sibling::parameters)+1"/>
                                if (<xsl:if test="type/inverted='true'">!</xsl:if>GDSceneGlobals.current().instructions.booleanArgument(objectArray,intArray,<xsl:value-of select="$slot"/>)) {
                            </xsl:when>
                            <xsl:otherwise><xsl:text>&#10;</xsl:text>if(NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />.processExtensionParams(mappedObjectArray, mappedIntArray, mappedLongArray, mappedFloatArray)) {</xsl:otherwise>
                        </xsl:choose>
                    </xsl:otherwise>
                </xsl:choose>
                    </xsl:for-each>

                        //actions
                        <xsl:for-each select="actions" >
                            
                <xsl:choose>
                    <!-- Native checkpoint instructions resolve the caller's named parameters.
                         Reusing the player for both arguments does not allocate two caller slots. -->
                    <xsl:when test="type/value='Checkpoints::LoadCheckpoint' and parameters[2]=parameters[3] and
                            ancestor::eventsFunctions[1]/parameters[type='objectList']/name=parameters[2]">
                        NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />.processExtensionParams(objectArray, intArray, longArray, floatArray);
                    </xsl:when>
                    <xsl:when test="type/value = 'Wait' and number(parameters[1]) = number(parameters[1])">
                        GDSceneGlobals.current().instructions.afterSeconds(<xsl:value-of select="number(parameters[1])"/>, new Runnable() {
                            @Override
                            public void run() {
                    </xsl:when>
                    <!-- Keep fractional views out of the integer argument slots. -->
                    <xsl:when test="type/value='ZoomCamera' and parameters[2]='this.gdUtil.CameraZoom(SourceLayer,SourceCamera)' and parameters[3]='DestinationLayer' and ancestor::eventsFunctions[1]/parameters[name='SourceLayer' and type='layer'] and ancestor::eventsFunctions[1]/parameters[name='DestinationLayer' and type='layer']">
                        GDSceneGlobals.current().instructions.setCameraZoom(DestinationLayer,GDSceneGlobals.current().instructions.cameraZoom(SourceLayer));
                    </xsl:when>
                    <xsl:when test="type/value='SetCameraAngle' and parameters[2]='=' and parameters[3]='this.gdUtil.CameraAngle(SourceLayer,SourceCamera)' and parameters[4]='DestinationLayer' and ancestor::eventsFunctions[1]/parameters[name='SourceLayer' and type='layer'] and ancestor::eventsFunctions[1]/parameters[name='DestinationLayer' and type='layer']">
                        GDSceneGlobals.current().instructions.copyCameraAngle(SourceLayer,DestinationLayer);
                    </xsl:when>
                    <xsl:when test="type/value = 'CopyArgumentToVariable2' or type/value = 'BuiltinAsync::ResolveAsyncEventsFunction'
                            or type/value='PanelSpriteSlider::PanelSpriteSlider::Activate'
                            or (type/value='TextContainerCapability::TextContainerBehavior::SetValue' and contains(parameters[4],'&quot;'))">
                        NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />.processExtensionParams(objectArray, intArray, longArray, floatArray);
                    </xsl:when>
                    <xsl:otherwise>
                <xsl:for-each select="parameters" >
                    <xsl:variable name="param" ><xsl:value-of select="translate(text(), $quote, '')" /></xsl:variable>
                    <xsl:variable name="type" ><xsl:for-each select="../../../parameters" ><xsl:if test="($param = name and type='objectList') or (type != 'objectList' and contains($param, name))" ><xsl:value-of select="type" /></xsl:if></xsl:for-each></xsl:variable>
                        <xsl:choose>
                            <xsl:when test="$type = 'objectList'" >
                            mappedObjectArray[<xsl:value-of select="position()" />] = <xsl:value-of select="$param" />GameLayer;
                            </xsl:when>
                            <xsl:when test="contains($type, 'expression')" >
                            mappedIntArray[<xsl:value-of select="position()" />] = (int) (<xsl:choose>
                                <xsl:when test="starts-with($param, 'this.gdUtil.MouseX(') and contains($param, 'GetArgumentAsString(')">GDUtil.getInstance().MouseX()</xsl:when>
                                <xsl:when test="starts-with($param, 'this.gdUtil.MouseY(') and contains($param, 'GetArgumentAsString(')">GDUtil.getInstance().MouseY()</xsl:when>
                                <xsl:otherwise><xsl:value-of select="$param"/></xsl:otherwise>
                            </xsl:choose>);
                            </xsl:when>
                            <xsl:otherwise>
                            //Otherwise - actions - parameters - //type=<xsl:value-of select="$type" />
                            </xsl:otherwise>
                        </xsl:choose>
                </xsl:for-each>
                            
                            <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                            <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                            //Action - GDNode - nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                            //this.logUtil.put(new StringMaker().append(mappedIntArray[3]).append(CommonSeps.getInstance().COMMA).append(mappedIntArray[5]).toString(), this, this.commonStrings.PROCESS);
                            NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />.processExtensionParams(mappedObjectArray, mappedIntArray, mappedLongArray, mappedFloatArray);
                    </xsl:otherwise>
                </xsl:choose>
                        </xsl:for-each>
                        
                        //events
                        <xsl:for-each select="events" >

                <xsl:for-each select="parameters" >
                    <xsl:variable name="param" ><xsl:value-of select="text()" /></xsl:variable>
                    <xsl:variable name="type" ><xsl:for-each select="../../../parameters" ><xsl:if test="($param = name and type='objectList') or (type != 'objectList' and contains($param, name))" ><xsl:value-of select="type" /></xsl:if></xsl:for-each></xsl:variable>
                        <xsl:choose>
                            <xsl:when test="$type = 'objectList'" >
                            mappedObjectArray[<xsl:value-of select="position()" />] = <xsl:value-of select="$param" />GameLayer;
                            </xsl:when>
                            <xsl:when test="contains($type, 'expression')" >
                            mappedIntArray[<xsl:value-of select="position()" />] = (int) (<xsl:choose>
                                <xsl:when test="starts-with($param, 'this.gdUtil.MouseX(') and contains($param, 'GetArgumentAsString(')">GDUtil.getInstance().MouseX()</xsl:when>
                                <xsl:when test="starts-with($param, 'this.gdUtil.MouseY(') and contains($param, 'GetArgumentAsString(')">GDUtil.getInstance().MouseY()</xsl:when>
                                <xsl:otherwise><xsl:value-of select="$param"/></xsl:otherwise>
                            </xsl:choose>);
                            </xsl:when>
                            <xsl:otherwise>
                            //Otherwise - childevents - parameters - //type=<xsl:value-of select="$type" />
                            </xsl:otherwise>
                        </xsl:choose>
                </xsl:for-each>

                            <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                            <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                            <xsl:if test="type != 'BuiltinCommonInstructions::Comment' and type != 'BuiltinCommonInstructions::Link'" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                            NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />.processExtensionParams(mappedObjectArray, mappedIntArray, mappedLongArray, mappedFloatArray);
                            </xsl:if>
                        </xsl:for-each>
                    
                    <xsl:for-each select="actions[type/value = 'Wait' and number(parameters[1]) = number(parameters[1])]">
                            }
                        });
                    </xsl:for-each>
                    <xsl:for-each select="conditions" >
                        }
                    </xsl:for-each>

                                    return true;
                                }

                            };
                            
                            </xsl:if>
                        </xsl:for-each>

                            <xsl:value-of select="$extensionName" />__<xsl:value-of select="$eventsFunctionsName" />GDNode = new GDNode(-<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />) {
                            
                                //private final String EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "<xsl:value-of select="$extensionName" />__<xsl:value-of select="$eventsFunctionsName" /> Event - nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> totalRecursions=-1 type=<xsl:value-of select="type" /> disable=<xsl:value-of select="disabled" />";
                                <xsl:text>&#10;</xsl:text>
                            
                                //eventsFunctionsGDNode - //extension
                                @Override
                                public boolean processExtensionParams(final Object[] objectArray, final int[] intArray, final long[] longArray, final float[] floatArray) {
                            
                                    //this.logUtil.putF(EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + "mapping", this, this.commonStrings.PROCESS);

                        <xsl:for-each select="events" >
                            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                            <xsl:if test="type != 'BuiltinCommonInstructions::Comment' and type != 'BuiltinCommonInstructions::Link'" >
                            <xsl:text>&#10;</xsl:text><xsl:text>
                            </xsl:text><xsl:value-of select="$extensionName" />__<xsl:value-of select="$eventsFunctionsName" />_<xsl:value-of select="position()" />_GDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />.processExtensionParams(objectArray, intArray, longArray, floatArray);
                            </xsl:if>
                        </xsl:for-each>
                                  
                                    return true;
                                }
         
                            };

    </xsl:template>

</xsl:stylesheet>
