#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#   
# Generated Code Do Not Modify

package org::allbinary::game::layer::GDGameLayerManager;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::AllBinaryGameLayerManager','org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface';

our $MAX_LEVEL = 7;

sub _init_fields {
    my ($self) = @_;
    $self->{geographicMapInterfaceArray} = ($org::allbinary::media::graphics::geography::map::BasicGeographicMap::NULL_BASIC_GEOGRAPHIC_MAP_ARRAY // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::BasicGeographicMap', 'NULL_BASIC_GEOGRAPHIC_MAP_ARRAY'));
    $self->{geographicMapCellTypeArray} = ($org::allbinary::media::graphics::geography::map::GeographicMapCellType::NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::GeographicMapCellType', 'NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY'));
    $self->{layout} = 0;
}


sub new {
    my ($class, $backgroundBasicColor, $foregroundBasicColor, $gameInfo) = @_;
    @{$java::lang::Object::jpre{$class}}{'layout'} = (0); my $self = $class->SUPER::new($backgroundBasicColor, $foregroundBasicColor, $gameInfo);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub remove {
    my ($self, $layerInterface) = @_;
    return $self->SUPER::remove(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::remove');
        if (!defined($layerInterface)) {
            $self->{logUtil}->putF("Remove: null", $self, "remove");
            return;
        }
        $self->SUPER::remove($layerInterface);
}


sub getGeographicMapInterface {
    my ($self) = @_;
    return $self->SUPER::getGeographicMapInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGeographicMapInterface');
        return $self->{geographicMapInterfaceArray};
}


sub setGeographicMapInterface {
    my ($self, $geographicMapInterfaceArray) = @_;
    return $self->SUPER::setGeographicMapInterface(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setGeographicMapInterface');
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $self->{logUtil}->putF(($commonStrings->{START} // 'null') . $self, $self, $commonStrings->{PROCESS});
        $self->{geographicMapInterfaceArray} = $geographicMapInterfaceArray;
        $self->{geographicMapCellTypeArray} = [(undef) x (scalar(@{$self->{geographicMapInterfaceArray}}))];
        my $geographicMapEventHandler = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::GeographicMapEventHandler'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::GeographicMapEventHandler'))->getInstance();
        $geographicMapEventHandler->fireEvent();
        $geographicMapEventHandler->removeAllListeners();
}


sub geographicMapCellTypeArray {
    my ($self) = @_;
    return $self->SUPER::geographicMapCellTypeArray(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::geographicMapCellTypeArray');
        return $self->{geographicMapCellTypeArray};
}

use java::lang::Object ();
# lazy: use org::allbinary::game::GameInfo ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellType ();
use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapEventHandler ();
use org::allbinary::game::layer::AllBinaryGameLayerManager ();

1;

