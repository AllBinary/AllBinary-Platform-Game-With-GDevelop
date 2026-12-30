<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=1"><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalLinkLayoutGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#externalLayouts - externalLayoutsGDNodes
# Generated Code Do Not Modify

#LayoutExternalEvent name=Phase1
package org::allbinary::game::canvas::GD0Game0ExternalLinkLayoutGDNode;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GDObjectsFactory'))-&gt;getInstance();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0Game0ExternalLinkLayoutGDNode::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0Game0ExternalLinkLayoutGDNode::instance = 'org::allbinary::game::canvas::GD0Game0ExternalLinkLayoutGDNode'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD0Game0ExternalLinkLayoutGDNode::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $imageResources, $resources) = @_;
        try {
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
            my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale};
            my $scaleLayout = 1;
            my $scaleTouchButtons = 1.0;
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_106}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "106");
            }
            my $NODE_106 = do {
                package org::allbinary::game::canvas::GD0Game0ExternalLinkLayoutGDNode::AnonymousN67412 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;{logUtil}-&gt;putF(($self-&gt;{EVENT_AS_STRING_106} // 'null') . "LandscapeBases", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal0CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal0CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal1CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal1CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal2CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal2CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal3CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal3CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal4CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal4CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal5CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal5CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal6CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal6CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal7CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal7CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal8CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal8CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal9CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal9CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal10CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal10CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal11CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal11CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal12CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal12CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal13CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal13CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal14CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal14CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal15CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal15CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal16CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal16CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal17CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal17CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal18CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal18CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal19CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal19CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal20CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal20CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal21CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal21CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal22CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal22CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal23CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal23CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal24CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal24CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal25CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal25CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal26CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal26CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal27CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal27CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal28CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal28CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal29CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal29CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal30CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal30CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal31CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal31CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal32CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal32CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal33CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal33CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal34CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal34CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal35CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal35CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal36CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal36CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal37CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal37CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal38CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal38CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal39CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal39CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal40CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal40CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal41CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal41CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal42CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal42CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal43CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal43CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal44CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal44CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal45CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal45CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal46CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal46CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal47CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal47CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal48CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal48CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal49CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal49CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal50CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal50CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal51CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal51CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal52CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal52CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal53CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal53CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal54CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal54CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal55CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal55CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal56CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal56CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal57CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal57CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal58CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal58CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal59CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal59CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal60CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal60CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal61CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal61CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal62CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal62CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal63CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal63CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal64CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal64CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal65CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal65CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal66CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal66CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal67CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal67CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal68CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal68CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal69CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal69CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal70CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal70CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal71CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal71CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal72CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal72CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal73CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal73CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal74CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal74CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal75CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal75CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal76CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal76CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal77CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal77CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal78CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal78CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal79CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal79CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal80CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal80CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal81CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal81CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal82CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal82CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal83CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal83CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal84CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal84CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal85CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal85CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal86CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal86CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal87CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal87CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal88CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal88CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal89CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal89CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal90CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal90CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal91CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal91CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal92CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal92CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal93CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal93CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal94CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal94CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal95CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal95CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal96CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal96CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal97CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal97CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal98CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal98CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal99CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal99CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal100CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal100CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal101CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal101CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal102CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal102CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal103CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal103CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal104CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal104CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal105CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal105CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal106CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal106CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal107CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal107CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal108CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal108CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal109CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal109CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal110CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal110CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal111CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal111CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal112CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal112CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal113CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal113CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal114CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal114CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal115CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal115CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal116CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal116CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal117CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal117CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal118CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal118CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal119CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal119CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal120CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal120CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal121CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal121CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal122CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal122CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal123CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal123CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal124CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal124CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal125CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal125CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal126CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal126CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal127CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal127CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal128CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal128CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal129CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal129CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal130CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal130CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal131CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal131CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal132CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal132CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal133CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal133CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal134CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal134CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal135CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal135CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal136CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal136CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal137CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal137CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal138CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal138CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal139CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal139CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal140CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal140CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal141CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal141CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal142CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal142CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal143CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal143CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal144CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal144CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal145CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal145CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal146CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal146CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal147CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal147CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal148CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal148CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal149CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal149CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal150CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal150CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal151CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal151CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal152CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal152CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal153CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal153CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal154CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal154CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal155CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal155CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal156CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal156CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal157CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal157CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal158CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal158CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal159CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal159CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal160CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal160CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal161CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal161CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal162CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal162CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal163CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal163CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal164CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal164CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal165CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal165CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal166CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal166CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal167CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal167CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal168CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal168CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal169CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal169CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal170CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal170CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal171CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal171CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal172CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal172CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal173CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal173CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal174CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal174CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal175CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal175CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal176CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal176CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal177CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal177CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal178CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal178CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal179CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal179CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal180CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal180CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal181CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal181CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal182CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal182CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal183CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal183CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal184CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal184CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal185CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal185CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal186CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal186CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal187CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal187CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal188CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal188CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal189CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal189CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal190CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal190CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal191CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal191CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal192CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal192CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal193CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal193CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal194CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal194CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal195CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal195CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal196CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal196CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal197CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal197CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal198CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal198CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal199CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal199CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal200CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal200CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal201CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal201CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal202CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal202CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal203CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal203CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal204CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal204CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal205CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal205CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal206CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal206CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal207CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal207CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal208CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal208CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal209CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal209CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal210CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal210CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal211CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal211CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal212CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal212CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal213CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal213CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal214CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal214CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal215CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal215CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                    return 1;
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{imageResources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationImageResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationImageResources'))-&gt;getInstance();
                    $self-&gt;{resources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGDResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGDResources'))-&gt;getInstance();
                    $self-&gt;{EVENT_AS_STRING_106} = "Event - nodeId=N65642 - 106 position=1 totalRecursions=-1 type= disable=";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0Game0ExternalLinkLayoutGDNode::AnonymousN67412'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0Game0ExternalLinkLayoutGDNode::AnonymousN67412'-&gt;new(106) : bless({}, 'org::allbinary::game::canvas::GD0Game0ExternalLinkLayoutGDNode::AnonymousN67412'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_106}] = $NODE_106;
            $self-&gt;{globals}-&gt;{LandscapeBasesGDNode} = $NODE_106;
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD0GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationImageResources ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGDResources ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal0CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal1CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal2CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal3CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal4CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal5CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal6CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal7CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal8CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal9CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal10CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal11CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal12CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal13CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal14CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal15CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal16CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal17CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal18CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal19CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal20CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal21CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal22CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal23CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal24CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal25CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal26CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal27CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal28CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal29CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal30CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal31CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal32CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal33CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal34CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal35CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal36CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal37CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal38CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal39CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal40CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal41CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal42CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal43CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal44CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal45CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal46CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal47CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal48CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal49CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal50CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal51CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal52CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal53CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal54CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal55CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal56CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal57CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal58CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal59CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal60CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal61CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal62CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal63CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal64CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal65CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal66CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal67CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal68CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal69CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal70CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal71CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal72CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal73CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal74CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal75CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal76CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal77CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal78CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal79CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal80CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal81CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal82CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal83CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal84CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal85CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal86CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal87CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal88CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal89CreateInstance ();
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text># lazy: use org::allbinary::game::canvas::GD0GameExternal90CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal91CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal92CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal93CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal94CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal95CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal96CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal97CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal98CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal99CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal100CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal101CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal102CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal103CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal104CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal105CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal106CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal107CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal108CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal109CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal110CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal111CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal112CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal113CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal114CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal115CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal116CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal117CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal118CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal119CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal120CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal121CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal122CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal123CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal124CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal125CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal126CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal127CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal128CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal129CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal130CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal131CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal132CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal133CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal134CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal135CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal136CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal137CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal138CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal139CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal140CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal141CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal142CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal143CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal144CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal145CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal146CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal147CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal148CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal149CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal150CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal151CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal152CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal153CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal154CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal155CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal156CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal157CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal158CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal159CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal160CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal161CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal162CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal163CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal164CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal165CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal166CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal167CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal168CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal169CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal170CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal171CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal172CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal173CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal174CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal175CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal176CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal177CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal178CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal179CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal180CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal181CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal182CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal183CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal184CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal185CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal186CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal187CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal188CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal189CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal190CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal191CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal192CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal193CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal194CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal195CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal196CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal197CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal198CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal199CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal200CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal201CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal202CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal203CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal204CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal205CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal206CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal207CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal208CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal209CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal210CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal211CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal212CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal213CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal214CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal215CreateInstance ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>#externalLayouts - externalLayoutsGDNodes
# Generated Code Do Not Modify

#LayoutExternalEvent name=Phase1
package org::allbinary::game::canvas::GD0Game1ExternalLinkLayoutGDNode;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))-&gt;getInstance();
    $self-&gt;{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))-&gt;getInstance();
    $self-&gt;{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))-&gt;getInstance();
    $self-&gt;{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance();
    $self-&gt;{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))-&gt;getInstance();
    $self-&gt;{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))-&gt;getInstance();
    $self-&gt;{gameGlobals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameGlobals'))-&gt;getInstance();
    $self-&gt;{globals} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGlobals'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGlobals'))-&gt;getInstance();
    $self-&gt;{gdObjectsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GDObjectsFactory'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GDObjectsFactory'))-&gt;getInstance();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::canvas::GD0Game1ExternalLinkLayoutGDNode::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))-&gt;getInstance()-&gt;{NULL_OBJECT})
            ) {
            $org::allbinary::game::canvas::GD0Game1ExternalLinkLayoutGDNode::instance = 'org::allbinary::game::canvas::GD0Game1ExternalLinkLayoutGDNode'-&gt;new();
        }
        return $org::allbinary::game::canvas::GD0Game1ExternalLinkLayoutGDNode::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $imageResources, $resources) = @_;
        try {
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{START}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
            my $scale = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0LayoutUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0LayoutUtil'))-&gt;getInstance()-&gt;{scale};
            my $scaleLayout = 1;
            my $scaleTouchButtons = 1.0;
            if (defined($self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_7074}])) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', "7074");
            }
            my $NODE_7074 = do {
                package org::allbinary::game::canvas::GD0Game1ExternalLinkLayoutGDNode::AnonymousN67412 { our @ISA = ('org::allbinary::game::layout::GDNode', 'java::lang::Object');
                

                # throws Exception
                sub process {
                    my ($self) = @_;
                    $self-&gt;{logUtil}-&gt;putF(($self-&gt;{EVENT_AS_STRING_7074} // 'null') . "PortraitBases", $self, $self-&gt;{commonStrings}-&gt;{PROCESS});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal0CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal0CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal1CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal1CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal2CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal2CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal3CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal3CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal4CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal4CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal5CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal5CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal6CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal6CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal7CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal7CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal8CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal8CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal9CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal9CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal10CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal10CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal11CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal11CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal12CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal12CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal13CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal13CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal14CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal14CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal15CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal15CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal16CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal16CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal17CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal17CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal18CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal18CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal19CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal19CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal20CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal20CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal21CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal21CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal22CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal22CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal23CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal23CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal24CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal24CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal25CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal25CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal26CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal26CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal27CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal27CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal28CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal28CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal29CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal29CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal30CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal30CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal31CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal31CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal32CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal32CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal33CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal33CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal34CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal34CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal35CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal35CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal36CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal36CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal37CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal37CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal38CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal38CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal39CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal39CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal40CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal40CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal41CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal41CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal42CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal42CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal43CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal43CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal44CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal44CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal45CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal45CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal46CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal46CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal47CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal47CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal48CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal48CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal49CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal49CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal50CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal50CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal51CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal51CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal52CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal52CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal53CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal53CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal54CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal54CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal55CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal55CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal56CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal56CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal57CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal57CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal58CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal58CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal59CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal59CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal60CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal60CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal61CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal61CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal62CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal62CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal63CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal63CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal64CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal64CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal65CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal65CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal66CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal66CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal67CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal67CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal68CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal68CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal69CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal69CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal70CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal70CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal71CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal71CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal72CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal72CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal73CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal73CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal74CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal74CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal75CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal75CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal76CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal76CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal77CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal77CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal78CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal78CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal79CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal79CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal80CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal80CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal81CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal81CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal82CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal82CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal83CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal83CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal84CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal84CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal85CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal85CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal86CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal86CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal87CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal87CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal88CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal88CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal89CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal89CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal90CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal90CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal91CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal91CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal92CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal92CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal93CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal93CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal94CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal94CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal95CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal95CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal96CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal96CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal97CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal97CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal98CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal98CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal99CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal99CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal100CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal100CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal101CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal101CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal102CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal102CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal103CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal103CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal104CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal104CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal105CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal105CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal106CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal106CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal107CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal107CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal108CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal108CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal109CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal109CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal110CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal110CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal111CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal111CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal112CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal112CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal113CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal113CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal114CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal114CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal115CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal115CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal116CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal116CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal117CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal117CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal118CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal118CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal119CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal119CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal120CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal120CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal121CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal121CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal122CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal122CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal123CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal123CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal124CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal124CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal125CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal125CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal126CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal126CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal127CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal127CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal128CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal128CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal129CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal129CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal130CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal130CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal131CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal131CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal132CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal132CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal133CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal133CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal134CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal134CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal135CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal135CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal136CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal136CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal137CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal137CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal138CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal138CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal139CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal139CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal140CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal140CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal141CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal141CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal142CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal142CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal143CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal143CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal144CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal144CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal145CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal145CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal146CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal146CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal147CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal147CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal148CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal148CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal149CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal149CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal150CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal150CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal151CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal151CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal152CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal152CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal153CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal153CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal154CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal154CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal155CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal155CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal156CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal156CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal157CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal157CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal158CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal158CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal159CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal159CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal160CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal160CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal161CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal161CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal162CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal162CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal163CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal163CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal164CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal164CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal165CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal165CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal166CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal166CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal167CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal167CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal168CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal168CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal169CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal169CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal170CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal170CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal171CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal171CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal172CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal172CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal173CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal173CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal174CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal174CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal175CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal175CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal176CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal176CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal177CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal177CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal178CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal178CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal179CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal179CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal180CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal180CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal181CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal181CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal182CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal182CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal183CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal183CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal184CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal184CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal185CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal185CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal186CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal186CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal187CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal187CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal188CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal188CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal189CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal189CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal190CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal190CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal191CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal191CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal192CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal192CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal193CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal193CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal194CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal194CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal195CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal195CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal196CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal196CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal197CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal197CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal198CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal198CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal199CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal199CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal200CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal200CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal201CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal201CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal202CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal202CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal203CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal203CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal204CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal204CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal205CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal205CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal206CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal206CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal207CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal207CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal208CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal208CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal209CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal209CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal210CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal210CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal211CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal211CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal212CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal212CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal213CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal213CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal214CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal214CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0GameExternal215CreateInstance'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0GameExternal215CreateInstance'))-&gt;getInstance()-&gt;init($self-&gt;{imageResources}, $self-&gt;{resources});
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>                    return 1;
                }
                sub _init_anonymous_fields {
                    my ($self) = @_;
                    $self-&gt;{imageResources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationImageResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationImageResources'))-&gt;getInstance();
                    $self-&gt;{resources} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GD0SpecialAnimationGDResources'} // java::lang::Object::jload('org::allbinary::game::canvas::GD0SpecialAnimationGDResources'))-&gt;getInstance();
                    $self-&gt;{EVENT_AS_STRING_7074} = "Event - nodeId=N72610 - 7074 position=2 totalRecursions=-1 type= disable=";
                }
                }
                my $anonymous = 'org::allbinary::game::canvas::GD0Game1ExternalLinkLayoutGDNode::AnonymousN67412'-&gt;can('new') ? 'org::allbinary::game::canvas::GD0Game1ExternalLinkLayoutGDNode::AnonymousN67412'-&gt;new(7074) : bless({}, 'org::allbinary::game::canvas::GD0Game1ExternalLinkLayoutGDNode::AnonymousN67412'); $anonymous-&gt;_init_anonymous_fields(); $anonymous
            };
            $self-&gt;{gameGlobals}-&gt;{nodeArray}-&gt;[$self-&gt;{gameGlobals}-&gt;{NODE_7074}] = $NODE_7074;
            $self-&gt;{globals}-&gt;{PortraitBasesGDNode} = $NODE_7074;
            $self-&gt;{logUtil}-&gt;putF($self-&gt;{commonStrings}-&gt;{END}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception-&gt;isa('java::lang::Exception')) { my $e = $jexception;
            $self-&gt;{logUtil}-&gt;put($self-&gt;{commonStrings}-&gt;{EXCEPTION}, $self, $self-&gt;{commonStrings}-&gt;{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::game::canvas::GDExtensionGDNodes ();
# lazy: use org::allbinary::game::configuration::persistance::JSONPersistance ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();
use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::ArrayUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::canvas::GDGameGlobals ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGlobals ();
# lazy: use org::allbinary::game::canvas::GD0GDObjectsFactory ();
# lazy: use org::allbinary::game::canvas::GD0LayoutUtil ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationImageResources ();
# lazy: use org::allbinary::game::canvas::GD0SpecialAnimationGDResources ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal0CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal1CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal2CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal3CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal4CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal5CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal6CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal7CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal8CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal9CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal10CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal11CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal12CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal13CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal14CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal15CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal16CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal17CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal18CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal19CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal20CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal21CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal22CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal23CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal24CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal25CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal26CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal27CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal28CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal29CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal30CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal31CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal32CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal33CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal34CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal35CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal36CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal37CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal38CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal39CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal40CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal41CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal42CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal43CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal44CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal45CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal46CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal47CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal48CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal49CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal50CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal51CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal52CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal53CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal54CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal55CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal56CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal57CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal58CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal59CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal60CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal61CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal62CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal63CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal64CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal65CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal66CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal67CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal68CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal69CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal70CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal71CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal72CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal73CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal74CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal75CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal76CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal77CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal78CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal79CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal80CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal81CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal82CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal83CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal84CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal85CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal86CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal87CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal88CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal89CreateInstance ();
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text># lazy: use org::allbinary::game::canvas::GD0GameExternal90CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal91CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal92CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal93CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal94CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal95CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal96CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal97CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal98CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal99CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal100CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal101CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal102CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal103CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal104CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal105CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal106CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal107CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal108CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal109CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal110CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal111CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal112CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal113CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal114CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal115CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal116CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal117CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal118CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal119CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal120CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal121CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal122CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal123CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal124CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal125CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal126CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal127CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal128CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal129CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal130CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal131CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal132CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal133CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal134CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal135CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal136CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal137CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal138CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal139CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal140CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal141CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal142CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal143CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal144CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal145CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal146CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal147CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal148CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal149CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal150CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal151CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal152CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal153CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal154CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal155CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal156CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal157CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal158CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal159CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal160CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal161CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal162CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal163CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal164CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal165CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal166CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal167CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal168CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal169CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal170CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal171CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal172CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal173CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal174CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal175CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal176CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal177CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal178CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal179CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal180CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal181CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal182CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal183CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal184CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal185CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal186CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal187CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal188CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal189CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal190CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal191CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal192CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal193CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal194CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal195CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal196CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal197CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal198CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal199CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal200CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal201CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal202CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal203CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal204CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal205CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal206CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal207CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal208CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal209CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal210CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal211CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal212CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal213CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal214CreateInstance ();
# lazy: use org::allbinary::game::canvas::GD0GameExternal215CreateInstance ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
