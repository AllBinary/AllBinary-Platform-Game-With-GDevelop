<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:variable name="used" select=".//events/actions[type/value = 'PlayMusic' or type/value = 'PlayMusicCanal']/parameters[2]"/>
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *game
 *)

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory =
    [&lt;DefaultValue(false)&gt;] val mutable logUtil : LogUtil
    [&lt;DefaultValue(false)&gt;] val mutable commonStrings : CommonStrings
    [&lt;DefaultValue(false)&gt;] val mutable soundList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory
    static member instance with get() : GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory = (GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.jclinit(); GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.jcell_instance) and set (jvalue: GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory) = (GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.jclinit(); GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.jclinitDone then
            GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.jclinitBody()
    static member private jclinitBody() : unit =
        GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.jcell_instance &lt;- (new GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory())
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory() : unit =
        this.logUtil &lt;- LogUtil.getInstance()
        this.commonStrings &lt;- CommonStrings.getInstance()
        this.soundList &lt;- (new BasicArrayListD())
        ()
    
    static member getInstance() : GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory =
        GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.instance
    
    new () as this =
        {  }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory()
            this.jctor1()
    member this.jctor1() : unit =
        try
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR)
</xsl:text>
<xsl:for-each select="/game/resources/resources[file = $used and (contains(file, '.ogg') or contains(file, '.wav') or contains(file, '.mp3'))]">
    <xsl:variable name="fileName">
        <xsl:call-template name="after-lastIndexOf">
            <xsl:with-param name="string" select="file"/>
            <xsl:with-param name="char" select="'/'"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="camel">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(substring-before($fileName, '.'), '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="sound" select="translate($camel, ' ', '')"/>
    <xsl:if test="$sound != 'Select' and $sound != 'Error'">
        <xsl:text>            if not (this.soundList.contains(GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound.getInstance())) then
                ignore (this.soundList.add(GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound.getInstance()))
</xsl:text>
    </xsl:if>
</xsl:for-each>
<xsl:text>        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        ()


</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
