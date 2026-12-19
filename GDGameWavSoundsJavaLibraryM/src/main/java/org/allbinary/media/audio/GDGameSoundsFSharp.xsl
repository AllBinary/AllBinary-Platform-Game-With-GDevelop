<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *game
 *)

[&lt;AllowNullLiteral&gt;]
type GDGameSounds =
    inherit BaseSoundsFactory
    [&lt;DefaultValue(false)&gt;] val mutable soundInterfaceArray : Sound[]
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameSounds.jclinitDone then
            GDGameSounds.jclinitDone &lt;- true
            GDGameSounds.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        { inherit BaseSoundsFactory() }
        then
            this.jfields_GDGameSounds()
    member this.jfields_GDGameSounds() : unit =
        this.soundInterfaceArray &lt;- (Array.zeroCreate&lt;Sound&gt; (0))
        ()
    
    override this.init() : unit =
        let mutable index : int = 0
        let mutable list_ : BasicArrayList = (new BasicArrayListD())
        ignore (list_.add(SelectSound.getInstance()))
        ignore (list_.add(ErrorSound.getInstance()))
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>        let mutable gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory : GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.getInstance()
        ignore (list_.addAllList(gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.soundList))
        let mutable gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory : GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.getInstance()
        ignore (list_.addAllList(gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.soundList))
</xsl:text></xsl:for-each>
<xsl:text>        let mutable size : int = list_.size()
        this.soundInterfaceArray &lt;- (Array.zeroCreate&lt;Sound&gt; (size))
        let mutable index2 : int = 0
        while index2 &lt; size do
            this.soundInterfaceArray.[index2] &lt;- (box (list_.get(index2)) :?&gt; Sound)
            index2 &lt;- index2 + 1
    
    override this.getSoundInterfaceArray() : Sound[] =
        this.soundInterfaceArray


</xsl:text>
</xsl:template>
</xsl:stylesheet>
