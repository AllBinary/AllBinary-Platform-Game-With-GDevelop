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

package org::allbinary::game::layer::special::GDWithAllBinaryCollidableBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::collision::CollidableBaseBehavior';


sub _init_fields {
    my ($self) = @_;
    $self->{conditionWIthGroupActions} = undef unless exists $self->{conditionWIthGroupActions};
    $self->{IS_COLLISION} = "isCollision";
}


sub new {
    my ($class, $collidableBehavior, $collidable) = @_;
    my $self = $class->SUPER::new($collidable);
    _init_fields($self);
        # super(...) made $self above
        $self->{conditionWIthGroupActions} = $collidableBehavior;
    return $self;
}


sub isCollision {
    my ($self, $ownerLayer, $collisionLayer) = @_;
    return $self->SUPER::isCollision(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::CollidableCompositeLayer'))) && __PACKAGE__->can('SUPER::isCollision');
        my $gdWithAllBinaryCollidableBehavior = ($collisionLayer->getCollidableInferface());
        if ($gdWithAllBinaryCollidableBehavior->{conditionWIthGroupActions}->{groupWithActionsList}->size() > 0) {
            if (!java::lang::Object::jsame(do { my $jc = $ownerLayer->getGroupInterface()->[0]; $jc }, $collisionLayer->getGroupInterface()->[0])
            ) {
                if (!java::lang::Object::jsame($ownerLayer, $collisionLayer)
            ) {
                    return $self->SUPER::isCollision($ownerLayer, $collisionLayer);
                }
            }
        } else {
        }
        return 0;
}


# throws Exception
sub collide {
    my ($self, $ownerLayer, $collisionLayer) = @_;
    return $self->SUPER::collide(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::CollidableCompositeLayer'))) && __PACKAGE__->can('SUPER::collide');
        if (($collisionLayer)->isDestroyed()) {
            return;
        }
        if (($ownerLayer)->isDestroyed()) {
            return;
        }
        if ($self->{conditionWIthGroupActions}->{groupWithActionsList}->size() > 0) {
            my $groupInterfaceArray = $collisionLayer->getGroupInterface();
            my $size = scalar(@{$groupInterfaceArray});
            my $indexOfGroup = 0;
            my $node = undef;
            for (my $index = 0; $index < $size; $index++) {
                $indexOfGroup = $self->{conditionWIthGroupActions}->{groupWithActionsList}->indexOf($groupInterfaceArray->[$index]);
                if ($indexOfGroup >= 0) {
                    $node = ($self->{conditionWIthGroupActions}->{actionForGroupsList}->get($indexOfGroup));
                    my $tempGameLayerUtil = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::TempGameLayerUtil'} // java::lang::Object::jload('org::allbinary::game::layer::special::TempGameLayerUtil'))->getInstance();
                    $tempGameLayerUtil->clear();
                    $tempGameLayerUtil->{gameLayerArray}->[0] = $ownerLayer;
                    $tempGameLayerUtil->{gameLayerArray}->[1] = $collisionLayer;
                    $tempGameLayerUtil->clear2();
                }
            }
        } else {
        }
}


sub isCollisionInterface {
    my ($self, $ownerLayer, $collidableInterfaceCompositeInterface) = @_;
    return $self->SUPER::isCollisionInterface(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::collision::CollidableInterfaceCompositeInterface'))) && __PACKAGE__->can('SUPER::isCollisionInterface');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log("No Longer Used", $self);
        return 0;
}


# throws Exception
sub collideInterface {
    my ($self, $ownerLayer, $collidableInterfaceCompositeInterface) = @_;
    return $self->SUPER::collideInterface(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::collision::CollidableInterfaceCompositeInterface'))) && __PACKAGE__->can('SUPER::collideInterface');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log("No Longer Used", $self);
}


sub toString {
    my ($self, $ownerLayer, $collisionLayer, $stringBuilder) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::logic::string::StringMaker'))) && __PACKAGE__->can('SUPER::toString');
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $size = scalar(@{$ownerLayer->getGroupInterface()});
        for (my $index = 0; $index < $size; $index++) {
            $stringBuilder->append($stringUtil->toString($ownerLayer->getGroupInterface()->[$index]));
        }
        $stringBuilder->append(" != ");
        $size = scalar(@{$collisionLayer->getGroupInterface()});
        for (my $index = 0; $index < $size; $index++) {
            $stringBuilder->append($stringUtil->toString($collisionLayer->getGroupInterface()->[$index]));
        }
        return java::lang::Object::jstring($stringBuilder);
}

use java::lang::Object ();
use org::allbinary::game::collision::CollidableBaseBehavior ();
# lazy: use org::allbinary::game::collision::CollidableInterfaceCompositeInterface ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::identification::GroupInterface ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::game::layer::special::TempGameLayerUtil ();

1;

