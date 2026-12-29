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
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDInstructionLiteral.xsl" />

    <xsl:template name="variablesStructuresChildren" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="parentName" />
        
        //children - totalRecursions=<xsl:value-of select="$totalRecursions" />
                
        <xsl:for-each select="children" >
            <xsl:if test="type = 'structure'" >
            //structure
            public class GDStructure<xsl:value-of select="name" /> extends GDStructure<xsl:call-template name="structureNamedAccess"/>

            <xsl:call-template name="variablesStructuresChildren" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="number($totalRecursions) + 1" />
                </xsl:with-param>
                <xsl:with-param name="parentName" ><xsl:value-of select="name" /></xsl:with-param>
            </xsl:call-template>
                 
            }
            
            public final GDStructure<xsl:value-of select="name" /><xsl:text> </xsl:text><xsl:if test="number(name) = name" >n</xsl:if><xsl:value-of select="name" /> = new GDStructure<xsl:value-of select="name" />();
            public JSONObject <xsl:if test="number(name) = name">n</xsl:if><xsl:value-of select="name" />JSONObject = JSONObject.NULL_OBJECT;
            public JSONArray <xsl:if test="number(name) = name">n</xsl:if><xsl:value-of select="name" />JSONArray = JSONArray.NULL_ARRAY;
            
            <!-- A typed Size accessor only identifies a unique structure for a single numeric child.
                 Multiple children retain their individual accessors and named lookup. -->
            <xsl:if test="number(name) = name and count(../children[type='structure' and number(name)=name])=1" >
            public GDStructure<xsl:value-of select="name" /> get<xsl:value-of select="$parentName" />Size() {
                return this.get<xsl:value-of select="name" />();
            }
            </xsl:if>
            
            public GDStructure<xsl:value-of select="name" /> get<xsl:value-of select="name" />() {
                return this.<xsl:if test="number(name) = name" >n</xsl:if><xsl:value-of select="name" />;
            }
            
            </xsl:if>
            
            //type=<xsl:value-of select="type" />
            <xsl:if test="type = 'array'" >
            public int <xsl:value-of select="name" />Index = 0;
            public Object[] <xsl:value-of select="name" /> = <xsl:choose>
                <xsl:when test="children and not(children[type!='number'])">new Object[]{<xsl:for-each select="children"><xsl:value-of select="number(value)"/>,</xsl:for-each>}</xsl:when>
                <xsl:otherwise>new Object[7]</xsl:otherwise>
            </xsl:choose>;
            </xsl:if>
            <xsl:if test="type = 'boolean'" >
            public boolean <xsl:if test="string-length(name) and contains('0123456789',substring(name,1,1))">_</xsl:if><xsl:value-of select="name" /> = <xsl:value-of select="value" />;
            </xsl:if>
            <xsl:if test="type = 'string'" >
            <xsl:variable name="coordinateField" select="concat(../name,'.',name)"/>
            <xsl:variable name="swipeCoordinate" select="not(string-length(value)) and ancestor::layouts[1]//actions[type/value='ModVarScene' and parameters[1]=$coordinateField and contains(parameters[3],'.Swipe::') and contains(parameters[3],'Point')] and not(ancestor::layouts[1]//actions[type/value='ModVarSceneTxt' and parameters[1]=$coordinateField])"/>
            <xsl:if test="$swipeCoordinate">
            public int <xsl:value-of select="name"/> = 0;
            </xsl:if>
            <xsl:if test="not(number(value) = value) and not($swipeCoordinate)" >
            public String <xsl:if test="string-length(name) and contains('0123456789',substring(name,1,1))">_</xsl:if><xsl:value-of select="name" /> = <xsl:if test="string-length(value) = 0" >stringUtil.EMPTY_STRING</xsl:if><xsl:if test="string-length(value) > 0" >"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="value"/></xsl:call-template>"</xsl:if>;
            </xsl:if>
            <xsl:if test="number(value) = value" >
            public <xsl:choose><xsl:when test="number(value) != floor(number(value))">double</xsl:when><xsl:otherwise>int</xsl:otherwise></xsl:choose><xsl:text> </xsl:text><xsl:if test="string-length(name) and contains('0123456789',substring(name,1,1))">_</xsl:if><xsl:value-of select="name" /> = <xsl:value-of select="value" />;
            </xsl:if>
            </xsl:if>
            <xsl:if test="type = 'number'" >
            <xsl:variable name="memberPath" select="concat(../name,'.',name)"/>
            public <xsl:choose><xsl:when test="number(value) != floor(number(value)) or ancestor::layouts[1]//actions[type/value='SetNumberVariable' and parameters[1]=$memberPath and contains(parameters[3],'TimeDelta(')]">double</xsl:when><xsl:otherwise>int</xsl:otherwise></xsl:choose><xsl:text> </xsl:text><xsl:if test="string-length(name) and contains('0123456789',substring(name,1,1))">_</xsl:if><xsl:value-of select="name" /> = <xsl:value-of select="value" />;
            </xsl:if>

        </xsl:for-each>

    </xsl:template>

    <!-- GWT cannot enumerate the public members of a generated structure. -->
    <xsl:template name="structureNamedAccess">
        <xsl:choose>
            <xsl:when test="/game/properties/variablesByName = 'true'">
            implements GDVariableNames {
                <xsl:variable name="members" select="children[string-length(name) and not(contains(name,' '))]"/>
                @Override
                public Object getVariableByName(final String name) {
                    <xsl:for-each select="$members[type='structure' or type='array' or type='number' or type='string' or type='boolean']">
                    if (name.equals("<xsl:value-of select="name"/>")) { return this.<xsl:call-template name="structureMemberField"/>; }
                    </xsl:for-each>
                    return GDVariableNameUtil.getInstance().NOT_FOUND;
                }

                @Override
                public boolean setVariableByName(final String name, final Object value) {
                    <xsl:for-each select="$members[type='number' or type='string' or type='boolean']">
                    <xsl:variable name="field"><xsl:call-template name="structureMemberField"/></xsl:variable>
                    if (name.equals("<xsl:value-of select="name"/>")) {
                        this.<xsl:value-of select="$field"/> = GDVariableNameUtil.getInstance().convert(this.<xsl:value-of select="$field"/>, value);
                        return true;
                    }
                    </xsl:for-each>
                    return false;
                }
            </xsl:when>
            <xsl:otherwise><xsl:text> {</xsl:text></xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="structureMemberField">
        <xsl:choose>
            <xsl:when test="type='structure' and number(name)=name">n</xsl:when>
            <xsl:when test="type!='structure' and type!='array' and contains('0123456789',substring(name,1,1))">_</xsl:when>
        </xsl:choose>
        <xsl:value-of select="name"/>
    </xsl:template>

    <xsl:template name="variablesStructuresChildrenNames" >
        <xsl:param name="totalRecursions" />
        
            <xsl:key name="uniqueValues" match="name" use="." />
            <xsl:for-each select="//children/name[not(. = preceding::children/name)]" >
                <!-- Structure keys can be numeric or contain spaces. Only legal identifiers can be Java constants. -->
                <xsl:if test="not(/game/layouts/variables/name=translate(.,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')) and not(/game/variables/name=translate(.,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')) and string-length(text()) > 0 and not(contains('0123456789',substring(.,1,1))) and not(string-length(translate(.,'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_$','')))" >
            public final String <xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="text()" /></xsl:with-param></xsl:call-template> = "<xsl:value-of select="text()" />";
                </xsl:if>
            </xsl:for-each>

    </xsl:template>

    <xsl:template name="variablesStructures" >
        <xsl:param name="layoutName" />
<!--        -->
        <xsl:for-each select="variables" >
            <xsl:if test="type = 'structure'" >
            //variablesStructures - //variable - //<xsl:value-of select="type" /> - name=<xsl:value-of select="name" /> - value=<xsl:value-of select="value" />
            <xsl:if test="name" >
    public class GDStructure<xsl:value-of select="name" /> extends GDStructure<xsl:call-template name="structureNamedAccess"/>

        public GDStructure<xsl:value-of select="name" />() {
            <xsl:if test="not(children[name='Size'])">
            Size = <xsl:for-each select="children" ><xsl:if test="type = 'structure'" >1 + </xsl:if></xsl:for-each>0;
            </xsl:if>
        }

        <xsl:call-template name="variablesStructuresChildren" >
            <xsl:with-param name="totalRecursions" >0</xsl:with-param>
            <xsl:with-param name="parentName" ><xsl:value-of select="name" /></xsl:with-param>
        </xsl:call-template>

        <xsl:variable name="name" ><xsl:value-of select="name" /></xsl:variable>
        <xsl:variable name="hasJSONUsage" ><xsl:for-each select=".." ><xsl:call-template name="hasJSONUsage" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template></xsl:for-each>//externalevents=<xsl:for-each select="//externalEvents" ><xsl:call-template name="hasJSONUsage" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template></xsl:for-each></xsl:variable>
        //name=<xsl:value-of select="$name" /> - //hasJSONUsage=<xsl:value-of select="$hasJSONUsage" />
        <xsl:if test="contains($hasJSONUsage, 'found')" >
        public int getJSONType() {
            if(<xsl:value-of select="$name" />JSONArray != NullUtil.getInstance().NULL_OBJECT) {
                return 2;
            } else if(<xsl:value-of select="$name" />JSONObject != NullUtil.getInstance().NULL_OBJECT) {
                return 1;
            } else {
                LogUtil.getInstance().putF("Not JSONArray or JSONObject", this, "getJSONType()");
                return -1;
            }    
        }

        public String toJSONAsString() {
            if(<xsl:value-of select="$name" />JSONArray != NullUtil.getInstance().NULL_OBJECT) {
                return <xsl:value-of select="$name" />JSONArray.toString();
            } else if(<xsl:value-of select="$name" />JSONObject != NullUtil.getInstance().NULL_OBJECT) {
                return <xsl:value-of select="$name" />JSONObject.toString();
            } else {
                LogUtil.getInstance().putF("Not JSONArray or JSONObject", this, "toJSONAsString");
                return <xsl:value-of select="$name" />JSONObject.toString();
            }    
        }
        </xsl:if>
        
    }
            </xsl:if>
            </xsl:if>
        </xsl:for-each>

        <xsl:for-each select="variables" >
            <xsl:if test="type = 'structure'" >
            <xsl:if test="name" >

        <xsl:variable name="name" ><xsl:value-of select="name" /></xsl:variable>
        <xsl:variable name="hasJSONUsage" ><xsl:for-each select=".." ><xsl:call-template name="hasJSONUsage" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template></xsl:for-each>//externalevents=<xsl:for-each select="//externalEvents" ><xsl:call-template name="hasJSONUsage" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template></xsl:for-each></xsl:variable>
        //name=<xsl:value-of select="$name" /> - //hasJSONUsage=<xsl:value-of select="$hasJSONUsage" />
        <xsl:text>&#10;</xsl:text>
        <xsl:if test="contains($hasJSONUsage, 'found')" >
        public Object <xsl:value-of select="$name" />JSONObject = this.nullUtil.NULL_OBJECT;
        public Object <xsl:value-of select="$name" />JSONArray = this.nullUtil.NULL_OBJECT;
        </xsl:if>

            </xsl:if>
            </xsl:if>
        </xsl:for-each>

        <xsl:variable name="name" ><xsl:value-of select="name" /></xsl:variable>
        <xsl:variable name="hasJSONUsage" ><xsl:call-template name="hasJSONUsage" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>//externalevents=<xsl:for-each select="//externalEvents" ><xsl:call-template name="hasJSONUsage" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template></xsl:for-each></xsl:variable>
        //name=<xsl:value-of select="$name" /> - //hasJSONUsage=<xsl:value-of select="$hasJSONUsage" />
        <xsl:text>&#10;</xsl:text>
        <xsl:if test="contains($hasJSONUsage, 'found')" >
        public Object <xsl:value-of select="$name" />JSONObject = this.nullUtil.NULL_OBJECT;
        public Object <xsl:value-of select="$name" />JSONArray = this.nullUtil.NULL_OBJECT;
        </xsl:if>
        
    </xsl:template>

    <xsl:template name="hasJSONUsage" >
        <xsl:param name="name" />
                
        <xsl:for-each select="events" >
            
            <xsl:if test="type = 'BuiltinCommonInstructions::ForEachChildVariable'" >
                <xsl:if test="valueIteratorVariableName = $name" >//foundBuiltinCommonInstructions::ForEachChildVariable</xsl:if>
            </xsl:if>
            
            <xsl:for-each select="actions" >
                <xsl:if test="type/value = 'JSONToVariableStructure'" >
                    <xsl:variable name="param" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                    <xsl:variable name="param2" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                    <xsl:if test="contains($param, $name)" >//foundJSONToVariableStructure</xsl:if>
                    <xsl:if test="$param2 = $name" >//foundJSONToVariableStructure</xsl:if>
                    
                <xsl:call-template name="hasConnectedJsonObjects">
                    <xsl:with-param name="param" select="$param2" />
                </xsl:call-template>
                    
                </xsl:if>
                <xsl:if test="type/value = 'JSONToVariableStructure2'" >
                    <xsl:variable name="param" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                    <xsl:variable name="param2" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                    <xsl:if test="contains($param, $name)" >//foundJSONToVariableStructure</xsl:if>
                    <xsl:if test="$param2 = $name" >//foundJSONToVariableStructure2</xsl:if>
                    
                <xsl:call-template name="hasConnectedJsonObjects">
                    <xsl:with-param name="param" select="$param2" />
                </xsl:call-template>
                    
                </xsl:if>
                <xsl:if test="type/value = 'JSONToGlobalVariableStructure'" >
                    <xsl:variable name="param" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                    <xsl:variable name="param2" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
<!--                    
                    <xsl:if test="contains($param, $name)" >foundJSONToGlobalVariableStructure</xsl:if>
                    <xsl:if test="$param2 = $name" >foundJSONToGlobalVariableStructure</xsl:if>
                                        
                <xsl:call-template name="hasConnectedJsonObjects">
                    <xsl:with-param name="param" select="$param2" />
                </xsl:call-template>

-->
                    
                </xsl:if>
                
            </xsl:for-each>
        
        <xsl:call-template name="hasJSONUsage">
            <xsl:with-param name="name" select="$name" />
        </xsl:call-template>

        </xsl:for-each>

    </xsl:template>

    <xsl:template name="hasConnectedJsonObjects">
        <xsl:param name="param" />

<!--        //param=<xsl:value-of select="$param" />-->
        <xsl:for-each select="//events" >
            <xsl:if test="type = 'BuiltinCommonInstructions::ForEachChildVariable'" >
                <xsl:if test="iterableVariableName = $param" >
<!--        //valueIteratorVariableName=<xsl:value-of select="valueIteratorVariableName" />
        //iterableVariableName=<xsl:value-of select="iterableVariableName" />-->
                <xsl:call-template name="hasConnectedJsonObjects">
                    <xsl:with-param name="param" select="valueIteratorVariableName" />
                </xsl:call-template>
<!--        //Chained Usage - found-->
                </xsl:if>
            </xsl:if>
        </xsl:for-each>
        
    </xsl:template>
    
    <xsl:template name="hasJsonObjects">
        <xsl:param name="param" />
        <xsl:param name="iteration" />

<!--        //param=<xsl:value-of select="$param" />-->
        <xsl:for-each select="//events" >
            <xsl:if test="type = 'BuiltinCommonInstructions::ForEachChildVariable'" >
                <xsl:if test="valueIteratorVariableName = $param" >
                <xsl:call-template name="hasJsonObjects">
                    <xsl:with-param name="param" select="iterableVariableName" />
                    <xsl:with-param name="iteration" select="number($iteration) + 1" />
                </xsl:call-template>
                </xsl:if>
            </xsl:if>
        </xsl:for-each>
        
        <xsl:for-each select="//events" >
            
            <xsl:for-each select="actions" >
                <xsl:if test="type/value = 'JSONToVariableStructure'" >
        <xsl:variable name="jsonParam" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
<!--        //jsonParam=<xsl:value-of select="$jsonParam" />-->
        <xsl:if test="$param = $jsonParam" >found</xsl:if>
                </xsl:if>
                <xsl:if test="type/value = 'JSONToVariableStructure2'" >
        <xsl:variable name="jsonParam" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
<!--        //jsonParam=<xsl:value-of select="$jsonParam" />-->
        <xsl:if test="$param = $jsonParam" >found</xsl:if>
                </xsl:if>
                <xsl:if test="type/value = 'JSONToGlobalVariableStructure'" >
        <xsl:variable name="jsonParam" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
<!--        //jsonParam=<xsl:value-of select="$jsonParam" />-->
        <xsl:if test="$param = $jsonParam" >found</xsl:if>
                </xsl:if>
            </xsl:for-each>

<!--        
        <xsl:call-template name="hasJsonObjects">
            <xsl:with-param name="param" select="$param" />
            <xsl:with-param name="iteration" select="number($iteration) + 1" />
        </xsl:call-template>
-->

        </xsl:for-each>

    </xsl:template>

    <xsl:template name="variableJSONMapping" >
        <xsl:param name="parentName" />
        <xsl:param name="variableName" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="totalRecursions" />        

                                <xsl:for-each select="children" >
                                    <xsl:text>//parentName=</xsl:text><xsl:value-of select="$parentName" /> //variableName=<xsl:value-of select="$variableName" /> //name=<xsl:value-of select="name" /> //Map the children - <xsl:value-of select="$totalRecursions" />
                                    <xsl:text>&#10;</xsl:text>
                                    <xsl:variable name="name" ><xsl:call-template name="addGlobals" ><xsl:with-param name="text" ><xsl:value-of select="$variableName" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" /></xsl:variable>
                                    <xsl:choose>
                                        <xsl:when test="type = 'number'" >
                        <xsl:value-of select="$name" /><xsl:text> = </xsl:text><xsl:value-of select="$parentName" /><xsl:text>.getInt(this.globals.</xsl:text><xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>);
                                        </xsl:when>
                                        <xsl:when test="type = 'string'" >
                        <xsl:value-of select="$name" /><xsl:text> = </xsl:text><xsl:value-of select="$parentName" /><xsl:text>.getString(this.globals.</xsl:text><xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>);
                                        </xsl:when>
                                        <xsl:when test="type = 'structure'" >
                        <xsl:value-of select="$name" /><xsl:text>JSONObject = </xsl:text><xsl:value-of select="$parentName" /><xsl:text>.getJSONObject(this.globals.</xsl:text><xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>);
                        <xsl:call-template name="variableJSONMapping" >
                            <xsl:with-param name="parentName" >
                                <xsl:value-of select="$name" />JSONObject
                            </xsl:with-param>
                            <xsl:with-param name="variableName" >
                                <xsl:value-of select="$variableName" />.<xsl:value-of select="name" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>        
                            <xsl:with-param name="totalRecursions" >
                                <xsl:value-of select="number($totalRecursions) + 1" />
                            </xsl:with-param>
                        </xsl:call-template>
                                        </xsl:when>
                                        <xsl:otherwise>
                                            //Otherwise - variableJSONMapping - <xsl:value-of select="type" />
                                        </xsl:otherwise>
                                    </xsl:choose>
                                    
                                </xsl:for-each>
    </xsl:template>

    <xsl:template name="eventsClassPropertyArrayActions" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="conditionEventPosition" />
        <xsl:param name="hasParentDepartSceneCondition" />
        <xsl:param name="hasParentOnceCondition" />
        <xsl:param name="hasParentButton" />

        <xsl:for-each select="events" >
            <xsl:variable name="eventPosition" select="position()" />

            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> totalRecursions=<xsl:value-of select="$totalRecursions" /> type=<xsl:value-of select="type" /> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />

            <xsl:variable name="hasParentButtonSibling" ><xsl:for-each select="conditions" ><xsl:if test="type/value = 'SourisSurObjet' or type/value = 'IsCursorOnObject'" >found</xsl:if></xsl:for-each></xsl:variable>
            
            <xsl:choose>
                <xsl:when test ="($hasParentOnceCondition = 'true' and not(contains($hasParentButtonSibling, 'found'))) or conditions/type/value = 'BuiltinCommonInstructions::Once'">
                    <!-- Once sibling/parent condition -->

                    <xsl:choose>
                        <xsl:when test="not(preceding::events/actions[parameters[1]/text() = current()/actions/parameters/text()])">
                            //eventsClassPropertyArrayActions - No Preceding text=<xsl:value-of select="parameters[1]/text()" />
                            <xsl:text>&#10;</xsl:text>
                            <xsl:for-each select="actions" >
                                <xsl:variable name="typeValue" select="type/value" />
                                <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                                <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                                //Action nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="$typeValue" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                                <xsl:text>&#10;</xsl:text>
                                <xsl:if test="$typeValue = 'ModVarScene' and not(contains(parameters[1],'VariableString('))" >
                                    //eventsClassPropertyArrayActions - //ModVarScene - 3
                                    <xsl:if test="parameters[2]/text() = '='" >
                                        <xsl:variable name="foundArray" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1 and contains(text(), '[')" >found</xsl:if></xsl:for-each></xsl:variable>
                                        <xsl:if test="contains($foundArray, 'found')" >
                                        <xsl:for-each select="parameters" >
                                    <!--
                                    <xsl:variable name="textTurnArrayToGet" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="text()" /></xsl:with-param><xsl:with-param name="find" >[</xsl:with-param><xsl:with-param name="replacementText" >.get(</xsl:with-param></xsl:call-template></xsl:variable>
                                    <xsl:variable name="textTurnArrayToGet2" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="$textTurnArrayToGet" /></xsl:with-param><xsl:with-param name="find" >]</xsl:with-param><xsl:with-param name="replacementText" >)</xsl:with-param></xsl:call-template></xsl:variable>
                                    <xsl:variable name="textValue" ><xsl:value-of select="$textTurnArrayToGet2" /></xsl:variable>
                                            
                                    <xsl:variable name="rootText1" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="text()" /></xsl:with-param><xsl:with-param name="find" >[VariableString(</xsl:with-param><xsl:with-param name="replacementText" ></xsl:with-param></xsl:call-template></xsl:variable>
                                    <xsl:variable name="rootText2" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="$rootText1" /></xsl:with-param><xsl:with-param name="find" >.Size)]</xsl:with-param><xsl:with-param name="replacementText" >Size()</xsl:with-param></xsl:call-template></xsl:variable>
                                    <xsl:variable name="rootText" ><xsl:value-of select="$rootText2" /></xsl:variable>
                                    <xsl:value-of select="$rootText" />
                                    -->
                                    <xsl:variable name="textTurnArrayToGet" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="text()" /></xsl:with-param><xsl:with-param name="find" >[VariableString(</xsl:with-param><xsl:with-param name="replacementText" >.get</xsl:with-param></xsl:call-template></xsl:variable>
                                    <xsl:variable name="textTurnArrayToGet2" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="$textTurnArrayToGet" /></xsl:with-param><xsl:with-param name="find" >.Size)]</xsl:with-param><xsl:with-param name="replacementText" >Size()</xsl:with-param></xsl:call-template></xsl:variable>
                                    <xsl:variable name="textValue" ><xsl:value-of select="$textTurnArrayToGet2" /></xsl:variable>
                                    
                                            <xsl:value-of select="$textValue" />
                                            <xsl:if test="position() != last()" >
                                                <xsl:text> </xsl:text>
                                            </xsl:if>
                                            <xsl:if test="position() = last()" >;</xsl:if>
                                        </xsl:for-each>
                                        </xsl:if>
                                        <!-- public boolean <xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" />_updated<xsl:text> </xsl:text></xsl:if><xsl:if test="position() = last()" > = true;</xsl:if></xsl:for-each> -->
                                    </xsl:if>
                                </xsl:if>
                            </xsl:for-each>

                        </xsl:when>
                        <xsl:otherwise>
                            <xsl:for-each select="actions" >
                                <xsl:variable name="typeValue" select="type/value" />
                                <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                                <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                                //eventsClassPropertyArrayActions - Had Preceding Action nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="$typeValue" /> parameters=<xsl:value-of select="$parametersAsString" />
                                <xsl:text>&#10;</xsl:text>
                            </xsl:for-each>
                        </xsl:otherwise>
                    </xsl:choose>

                </xsl:when>
                <xsl:otherwise>
                    <xsl:for-each select="actions" >
                        <xsl:variable name="typeValue" select="type/value" />
                        <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                        <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                        //No Action nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="$typeValue" /> parameters=<xsl:value-of select="$parametersAsString" />
                        <xsl:text>&#10;</xsl:text>
                    </xsl:for-each>
                </xsl:otherwise>
            </xsl:choose>

            <xsl:if test="conditions/type/value = 'BuiltinCommonInstructions::Once'" >
                //hasParentDepartSceneCondition=<xsl:value-of select="$hasParentDepartSceneCondition" />
                //hasParentOnceCondition=true
                <xsl:call-template name="eventsClassPropertyArrayActions" >
                    <xsl:with-param name="totalRecursions" >
                        <xsl:value-of select="number($totalRecursions) + 1" />
                    </xsl:with-param>
                    <xsl:with-param name="conditionEventPosition" >
                        <xsl:value-of select="$eventPosition" />
                    </xsl:with-param>
                    <xsl:with-param name="hasParentDepartSceneCondition" >
                        <xsl:if test="$hasParentDepartSceneCondition = 'true'" >true</xsl:if>
                        <xsl:if test="$hasParentDepartSceneCondition != 'true'" >false</xsl:if>
                    </xsl:with-param>
                    <xsl:with-param name="hasParentOnceCondition" >true</xsl:with-param>
                    <xsl:with-param name="hasParentButton" ><xsl:if test="not(contains($hasParentButtonSibling, 'found'))" ><xsl:value-of select="$hasParentButton" /></xsl:if><xsl:if test="contains($hasParentButtonSibling, 'found')" >true</xsl:if></xsl:with-param>
                </xsl:call-template>
            </xsl:if>
            <xsl:if test="conditions/type/value = 'DepartScene' or conditions/type/value = 'SceneJustBegins'" >
                //hasParentDepartSceneCondition=true
                //hasParentOnceCondition=<xsl:value-of select="$hasParentOnceCondition" />
                <xsl:call-template name="eventsClassPropertyArrayActions" >
                    <xsl:with-param name="totalRecursions" >
                        <xsl:value-of select="number($totalRecursions) + 1" />
                    </xsl:with-param>
                    <xsl:with-param name="conditionEventPosition" >
                        <xsl:value-of select="$eventPosition" />
                    </xsl:with-param>
                    <xsl:with-param name="hasParentDepartSceneCondition" >true</xsl:with-param>
                    <xsl:with-param name="hasParentOnceCondition" >
                        <xsl:if test="$hasParentOnceCondition = 'true'" >true</xsl:if>
                        <xsl:if test="$hasParentOnceCondition != 'true'" >false</xsl:if>
                    </xsl:with-param>
                    <xsl:with-param name="hasParentButton" ><xsl:if test="not(contains($hasParentButtonSibling, 'found'))" ><xsl:value-of select="$hasParentButton" /></xsl:if><xsl:if test="contains($hasParentButtonSibling, 'found')" >true</xsl:if></xsl:with-param>
                </xsl:call-template>
            </xsl:if>

            <xsl:if test="not((conditions/type/value = 'DepartScene' or conditions/type/value = 'SceneJustBegins') and conditions/type/value = 'BuiltinCommonInstructions::Once')" >
                //hasParentDepartSceneCondition=<xsl:value-of select="$hasParentDepartSceneCondition" />
                //hasParentOnceCondition=<xsl:value-of select="$hasParentOnceCondition" />
                <xsl:call-template name="eventsClassPropertyArrayActions" >
                    <xsl:with-param name="totalRecursions" >
                        <xsl:value-of select="number($totalRecursions) + 1" />
                    </xsl:with-param>
                    <xsl:with-param name="conditionEventPosition" >
                        <xsl:value-of select="$eventPosition" />
                    </xsl:with-param>
                    <xsl:with-param name="hasParentDepartSceneCondition" >
                        <xsl:if test="$hasParentDepartSceneCondition = 'true'" >true</xsl:if>
                        <xsl:if test="$hasParentDepartSceneCondition != 'true'" >false</xsl:if>
                    </xsl:with-param>
                    <xsl:with-param name="hasParentOnceCondition" >
                        <xsl:if test="$hasParentOnceCondition = 'true'" >true</xsl:if>
                        <xsl:if test="$hasParentOnceCondition != 'true'" >false</xsl:if>
                    </xsl:with-param>
                    <xsl:with-param name="hasParentButton" ><xsl:if test="not(contains($hasParentButtonSibling, 'found'))" ><xsl:value-of select="$hasParentButton" /></xsl:if><xsl:if test="contains($hasParentButtonSibling, 'found')" >true</xsl:if></xsl:with-param>
                </xsl:call-template>
            </xsl:if>

        </xsl:for-each>
    </xsl:template>

    <xsl:template name="eventsClassPropertyActions" >
        <xsl:param name="totalRecursions" />
        <xsl:param name="conditionEventPosition" />
        <xsl:param name="hasParentDepartSceneCondition" />
        <xsl:param name="hasParentOnceCondition" />
        <xsl:param name="hasParentButton" />

        <xsl:for-each select="events" >
            <xsl:variable name="eventPosition" select="position()" />
            
            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> totalRecursions=<xsl:value-of select="$totalRecursions" /> type=<xsl:value-of select="type" /> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />

            <xsl:variable name="hasParentButtonSibling" ><xsl:for-each select="conditions" ><xsl:if test="type/value = 'SourisSurObjet'" >found</xsl:if></xsl:for-each></xsl:variable>

            <xsl:choose>
                <xsl:when test ="$hasParentDepartSceneCondition = 'true' or conditions/type/value = 'DepartScene' or conditions/type/value = 'SceneJustBegins'">
                    <!-- DepartScene sibling/parent condition -->
                    <xsl:for-each select="actions" >
                        <xsl:variable name="typeValue" select="type/value" />
                        <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                        <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                            //Action nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="$typeValue" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                            <xsl:text>&#10;</xsl:text>
                        <xsl:if test="$typeValue = 'ModVarScene'" >
                            //eventsClassPropertyActions - //ModVarScene - 2
                            <xsl:if test="parameters[2]/text() = '='" >
                                public int <xsl:for-each select="parameters" >
                                    <xsl:value-of select="text()" />
                                    <xsl:if test="position() != last()" >
                                        <xsl:text> </xsl:text>
                                    </xsl:if>
                                    <xsl:if test="position() = last()" >;</xsl:if>
                                </xsl:for-each>
                                <!-- //public boolean <xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" />_updated<xsl:text> </xsl:text></xsl:if><xsl:if test="position() = last()" > = true;</xsl:if></xsl:for-each> -->
                            </xsl:if>
                        </xsl:if>
                        <xsl:if test="$typeValue = 'SetNumberVariable'" >
                            //eventsClassPropertyActions - //SetNumberVariable
                            <xsl:if test="parameters[2]/text() = '='" >public int <xsl:for-each select="parameters" >
                                    <xsl:value-of select="text()" />
                                    <xsl:if test="position() != last()" >
                                        <xsl:text> </xsl:text>
                                    </xsl:if>
                                    <xsl:if test="position() = last()" >;</xsl:if>
                                </xsl:for-each>
                            </xsl:if>
                        </xsl:if>
                        <xsl:if test="$typeValue = 'ModVarGlobalTxt'" >
                            //eventsClassPropertyActions - //ModVarGlobalTxt
                            <xsl:if test="parameters[2]/text() = '='" >private String <xsl:for-each select="parameters" >
                                    <xsl:value-of select="text()" />
                                    <xsl:if test="position() != last()" >
                                        <xsl:text> </xsl:text>
                                    </xsl:if>
                                    <xsl:if test="position() = last()" >;</xsl:if>
                                </xsl:for-each>
                            </xsl:if>
                        </xsl:if>
                        <xsl:if test="$typeValue = 'UnPauseTimer'" >
                            //eventsClassPropertyActions - //UnPauseTimer
                            <xsl:if test="parameters[2]/text() = '='" >public int <xsl:for-each select="parameters" >
                                    <xsl:value-of select="text()" />
                                    <xsl:if test="position() != last()" >
                                        <xsl:text> </xsl:text>
                                    </xsl:if>
                                    <xsl:if test="position() = last()" >;</xsl:if>
                                </xsl:for-each>
                            </xsl:if>
                        </xsl:if>
                    </xsl:for-each>
                </xsl:when>
                <xsl:when test ="($hasParentOnceCondition = 'true' and not(contains($hasParentButtonSibling, 'found'))) or conditions/type/value = 'BuiltinCommonInstructions::Once'">
                    <!-- Once sibling/parent condition -->

                    <xsl:choose>
                        <xsl:when test="not(preceding::events/actions[parameters[1]/text() = current()/actions/parameters/text()])">
                            //eventsClassPropertyActions - No Preceding text=<xsl:value-of select="parameters[1]/text()" />
                            <xsl:text>&#10;</xsl:text>
                            <xsl:for-each select="actions" >
                                <xsl:variable name="typeValue" select="type/value" />
                                <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                                <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                                //Action nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="$typeValue" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                                <xsl:text>&#10;</xsl:text>
                                <xsl:if test="$typeValue = 'ModVarScene'" >
                                    //eventsClassPropertyActions - //ModVarScene - 3
                                    <xsl:if test="parameters[2]/text() = '='" >
                                        <xsl:variable name="foundArray" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1 and contains(text(), '[')" >found</xsl:if></xsl:for-each></xsl:variable>
                                        <xsl:if test="not(contains($foundArray, 'found'))" >
                                        public int <xsl:for-each select="parameters" >
                                            <xsl:value-of select="text()" />
                                            <xsl:if test="position() != last()" >
                                                <xsl:text> </xsl:text>
                                            </xsl:if>
                                            <xsl:if test="position() = last()" >;</xsl:if>
                                        </xsl:for-each>
                                        </xsl:if>
                                        <!-- public boolean <xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" />_updated<xsl:text> </xsl:text></xsl:if><xsl:if test="position() = last()" > = true;</xsl:if></xsl:for-each> -->
                                    </xsl:if>
                                </xsl:if>
                                <xsl:if test="$typeValue = 'SetNumberVariable'" >
                                    //eventsClassPropertyActions - //SetNumberVariable - 2
                                    <xsl:if test="parameters[2]/text() = '='" >public int <xsl:for-each select="parameters" >
                                            <xsl:value-of select="text()" />
                                            <xsl:if test="position() != last()" >
                                                <xsl:text> </xsl:text>
                                            </xsl:if>
                                            <xsl:if test="position() = last()" >;</xsl:if>
                                        </xsl:for-each>
                                    </xsl:if>
                                </xsl:if>
                                <xsl:if test="$typeValue = 'ModVarGlobalTxt'" >
                                    //eventsClassPropertyActions - //ModVarGlobalTxt - 2
                                    <xsl:if test="parameters[2]/text() = '='" >private String <xsl:for-each select="parameters" >
                                            <xsl:value-of select="text()" />
                                            <xsl:if test="position() != last()" >
                                                <xsl:text> </xsl:text>
                                            </xsl:if>
                                            <xsl:if test="position() = last()" >;</xsl:if>
                                        </xsl:for-each>
                                    </xsl:if>
                                </xsl:if>
                                <xsl:if test="$typeValue = 'UnPauseTimer'" >
                                    <xsl:if test="parameters[2]/text() = '='" >public int <xsl:for-each select="parameters" >
                                            <xsl:value-of select="text()" />
                                            <xsl:if test="position() != last()" >
                                                <xsl:text> </xsl:text>
                                            </xsl:if>
                                            <xsl:if test="position() = last()" >;</xsl:if>
                                        </xsl:for-each>
                                    </xsl:if>
                                </xsl:if>
                            </xsl:for-each>

                        </xsl:when>
                        <xsl:otherwise>
                            <xsl:for-each select="actions" >
                                <xsl:variable name="typeValue" select="type/value" />
                                <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                                <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                                //eventsClassPropertyActions - Had Preceding Action nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="$typeValue" /> parameters=<xsl:value-of select="$parametersAsString" />
                                <xsl:text>&#10;</xsl:text>
                            </xsl:for-each>
                        </xsl:otherwise>
                    </xsl:choose>

                </xsl:when>
                <xsl:otherwise>
                    <xsl:for-each select="actions" >
                        <xsl:variable name="typeValue" select="type/value" />
                        <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                        <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                        //No Action nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="$typeValue" /> parameters=<xsl:value-of select="$parametersAsString" />
                        <xsl:text>&#10;</xsl:text>
                    </xsl:for-each>
                </xsl:otherwise>
            </xsl:choose>

            <xsl:if test="conditions/type/value = 'BuiltinCommonInstructions::Once'" >
                //hasParentDepartSceneCondition=<xsl:value-of select="$hasParentDepartSceneCondition" />
                //hasParentOnceCondition=true
                <xsl:call-template name="eventsClassPropertyActions" >
                    <xsl:with-param name="totalRecursions" >
                        <xsl:value-of select="number($totalRecursions) + 1" />
                    </xsl:with-param>
                    <xsl:with-param name="conditionEventPosition" >
                        <xsl:value-of select="$eventPosition" />
                    </xsl:with-param>
                    <xsl:with-param name="hasParentDepartSceneCondition" >
                        <xsl:if test="$hasParentDepartSceneCondition = 'true'" >true</xsl:if>
                        <xsl:if test="$hasParentDepartSceneCondition != 'true'" >false</xsl:if>
                    </xsl:with-param>
                    <xsl:with-param name="hasParentOnceCondition" >true</xsl:with-param>
                    <xsl:with-param name="hasParentButton" ><xsl:if test="not(contains($hasParentButtonSibling, 'found'))" ><xsl:value-of select="$hasParentButton" /></xsl:if><xsl:if test="contains($hasParentButtonSibling, 'found')" >true</xsl:if></xsl:with-param>
                </xsl:call-template>
            </xsl:if>
            <xsl:if test="conditions/type/value = 'DepartScene' or conditions/type/value = 'SceneJustBegins'" >
                //hasParentDepartSceneCondition=true
                //hasParentOnceCondition=<xsl:value-of select="$hasParentOnceCondition" />
                <xsl:call-template name="eventsClassPropertyActions" >
                    <xsl:with-param name="totalRecursions" >
                        <xsl:value-of select="number($totalRecursions) + 1" />
                    </xsl:with-param>
                    <xsl:with-param name="conditionEventPosition" >
                        <xsl:value-of select="$eventPosition" />
                    </xsl:with-param>
                    <xsl:with-param name="hasParentDepartSceneCondition" >true</xsl:with-param>
                    <xsl:with-param name="hasParentOnceCondition" >
                        <xsl:if test="$hasParentOnceCondition = 'true'" >true</xsl:if>
                        <xsl:if test="$hasParentOnceCondition != 'true'" >false</xsl:if>
                    </xsl:with-param>
                    <xsl:with-param name="hasParentButton" ><xsl:if test="not(contains($hasParentButtonSibling, 'found'))" ><xsl:value-of select="$hasParentButton" /></xsl:if><xsl:if test="contains($hasParentButtonSibling, 'found')" >true</xsl:if></xsl:with-param>
                </xsl:call-template>
            </xsl:if>

            <xsl:if test="not(conditions/type/value = 'DepartScene' and conditions/type/value = 'SceneJustBegins' and conditions/type/value = 'BuiltinCommonInstructions::Once')" >
                //hasParentDepartSceneCondition=<xsl:value-of select="$hasParentDepartSceneCondition" />
                //hasParentOnceCondition=<xsl:value-of select="$hasParentOnceCondition" />
                <xsl:call-template name="eventsClassPropertyActions" >
                    <xsl:with-param name="totalRecursions" >
                        <xsl:value-of select="number($totalRecursions) + 1" />
                    </xsl:with-param>
                    <xsl:with-param name="conditionEventPosition" >
                        <xsl:value-of select="$eventPosition" />
                    </xsl:with-param>
                    <xsl:with-param name="hasParentDepartSceneCondition" >
                        <xsl:if test="$hasParentDepartSceneCondition = 'true'" >true</xsl:if>
                        <xsl:if test="$hasParentDepartSceneCondition != 'true'" >false</xsl:if>
                    </xsl:with-param>
                    <xsl:with-param name="hasParentOnceCondition" >
                        <xsl:if test="$hasParentOnceCondition = 'true'" >true</xsl:if>
                        <xsl:if test="$hasParentOnceCondition != 'true'" >false</xsl:if>
                    </xsl:with-param>
                    <xsl:with-param name="hasParentButton" ><xsl:if test="not(contains($hasParentButtonSibling, 'found'))" ><xsl:value-of select="$hasParentButton" /></xsl:if><xsl:if test="contains($hasParentButtonSibling, 'found')" >true</xsl:if></xsl:with-param>
                </xsl:call-template>
            </xsl:if>

        </xsl:for-each>
    </xsl:template>

    <xsl:template name="externalEventsClassPropertyActions" >
        <xsl:param name="totalRecursions" />

        //externalEventsClassPropertyActions - START
        <xsl:for-each select="events" >
            <xsl:variable name="eventPosition" select="position()" />
            <xsl:for-each select="actions" >
                <xsl:variable name="typeValue" select="type/value" />
                <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                //Action nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="$typeValue" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                <xsl:text>&#10;</xsl:text>
                <xsl:if test="$typeValue = 'ModVarScene'" >
                    //externalEventsClassPropertyActions - //ModVarScene
                    <xsl:if test="substring-after(parameters[3]/text(), '.') != ''" >
                    <xsl:if test="parameters[2]/text() = '='" >
                        public double <xsl:for-each select="parameters" >
                            <xsl:value-of select="text()" />
                            <xsl:if test="position() != last()" >
                                <xsl:text> </xsl:text>
                            </xsl:if>
                            <xsl:if test="position() = last()" >;</xsl:if>
                        </xsl:for-each>
                    </xsl:if>
                    </xsl:if>
                    <xsl:if test="substring-after(parameters[3]/text(), '.') = ''" >
                    <xsl:if test="parameters[2]/text() = '='" >
                        public int <xsl:for-each select="parameters" >
                            <xsl:value-of select="text()" />
                            <xsl:if test="position() != last()" >
                                <xsl:text> </xsl:text>
                            </xsl:if>
                            <xsl:if test="position() = last()" >;</xsl:if>
                        </xsl:for-each>
                        <!-- //public boolean <xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" />_updated<xsl:text> </xsl:text></xsl:if><xsl:if test="position() = last()" > = true;</xsl:if></xsl:for-each> -->
                    </xsl:if>
                    </xsl:if>
                </xsl:if>
            </xsl:for-each>

            <xsl:call-template name="externalEventsClassPropertyActions" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="number($totalRecursions) + 1" />
                </xsl:with-param>
            </xsl:call-template>

        </xsl:for-each>

        //externalEventsClassPropertyActions - END
    </xsl:template>

    <xsl:template name="gdNodeToOnceList" >
        <xsl:param name="once" />
        <xsl:param name="iteration" />

        <xsl:if test="contains($once, 'found')" >
            <xsl:for-each select="actions" >
                <xsl:if test="type/value = 'Opacity'" >
                <xsl:for-each select="parameters" >
                    <xsl:if test="position() = 1" >
                        <xsl:if test="text() != ''" >
                            <xsl:value-of select="text()" />
                        </xsl:if>
                    </xsl:if>
                </xsl:for-each>
                </xsl:if>
            </xsl:for-each>
        </xsl:if>

        <xsl:for-each select="events" >
            
            <xsl:variable name="once" ><xsl:for-each select="conditions" ><xsl:if test="type/value = 'BuiltinCommonInstructions::Once'" >found</xsl:if></xsl:for-each></xsl:variable>

            <xsl:call-template name="gdNodeToOnceList" >
                <xsl:with-param name="iteration" ><xsl:value-of select="$iteration + 1" /></xsl:with-param>
                <xsl:with-param name="once" ><xsl:value-of select="$once" /></xsl:with-param>
            </xsl:call-template>
        
        </xsl:for-each>

    </xsl:template>

</xsl:stylesheet>
