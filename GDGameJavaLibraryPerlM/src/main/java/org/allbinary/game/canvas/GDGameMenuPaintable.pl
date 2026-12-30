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

package org::allbinary::game::canvas::GDGameMenuPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::paint::GameScrollMenuPaintable';



sub new {
    my ($class, $paintable) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::game::paint::MainGameDemoStatePaintable'} // java::lang::Object::jload('org::allbinary::game::paint::MainGameDemoStatePaintable'))->new(($java::lang::Object::jloaded{'org::allbinary::game::paint::OwnershipPaintable'} // java::lang::Object::jload('org::allbinary::game::paint::OwnershipPaintable'))->getInstance(), $paintable), ($java::lang::Object::jloaded{'org::allbinary::game::paint::OwnershipPaintable'} // java::lang::Object::jload('org::allbinary::game::paint::OwnershipPaintable'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameHelpPaintable'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameHelpPaintable'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{YELLOW});
        # super(...) made $self above
    return $self;
}

use java::lang::Object ();
use org::allbinary::game::paint::GameScrollMenuPaintable ();
# lazy: use org::allbinary::game::paint::MainGameDemoStatePaintable ();
# lazy: use org::allbinary::game::paint::OwnershipPaintable ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::game::canvas::GDGameHelpPaintable ();

1;

