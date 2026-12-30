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

package org::allbinary::game::init::J2MEGDGameStaticInitializer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::init::GDGameStaticInitializer';


sub _init_fields {
    my ($self) = @_;
    $self->{platformGameInitialized} = 0 unless exists $self->{platformGameInitialized};
}


sub new {
    my ($class, $resourceInitializationArray, $portion) = @_;
    @{$java::lang::Object::jpre{$class}}{'platformGameInitialized'} = (0); my $self = $class->SUPER::new($resourceInitializationArray, $portion);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub initKey {
    my ($self, $portion) = @_;
    return $self->SUPER::initKey(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initKey');
        $self->SUPER::initKey($portion);
}


# throws Exception
sub init {
    my ($self, $abeClientInformation, $commandListener, $level) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface'))) && __PACKAGE__->can('SUPER::init');
        $self->SUPER::init($abeClientInformation, $commandListener, $level);
        if ($self->isPlatformGameInitialized()) {
            return;
        }
        $self->setPlatformGameInitialized(1);
        ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance()->addNormalPortion(50, "Game Options");
        ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GDGameGameFeatures'} // java::lang::Object::jload('org::allbinary::game::configuration::GDGameGameFeatures'))->new()->init();
}


sub setPlatformGameInitialized {
    my ($self, $platformGameInitialized) = @_;
    return $self->SUPER::setPlatformGameInitialized(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPlatformGameInitialized');
        $self->{platformGameInitialized} = $platformGameInitialized;
}


sub isPlatformGameInitialized {
    my ($self) = @_;
    return $self->SUPER::isPlatformGameInitialized(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isPlatformGameInitialized');
        return $self->{platformGameInitialized};
}

use java::lang::Object ();
# lazy: use org::allbinary::game::resource::ResourceInitialization ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use org::allbinary::game::configuration::GDGameGameFeatures ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
use org::allbinary::game::init::GDGameStaticInitializer ();

1;

