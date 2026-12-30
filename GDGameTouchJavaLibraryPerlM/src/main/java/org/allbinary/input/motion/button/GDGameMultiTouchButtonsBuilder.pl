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

package org::allbinary::input::motion::button::GDGameMultiTouchButtonsBuilder;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::motion::button::BaseTouchInput';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub getList {
    my ($self) = @_;
    return $self->SUPER::getList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getList');
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
            my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            my $touchButtonLocationHelper = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonLocationHelper'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonLocationHelper'))->new();
            my $basicTouchButtonCellPositionFactory = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::BasicTouchButtonCellPositionFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::BasicTouchButtonCellPositionFactory'))->new();
            my $featuredAnimationInterfaceFactoryInterfaceFactory = ($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance();
            my $commonButtons = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::CommonButtons'} // java::lang::Object::jload('org::allbinary::input::motion::button::CommonButtons'))->getInstance();
            my $basicTouchInputFactory = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::BasicTouchInputFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::BasicTouchInputFactory'))->getInstance();
            my $UP = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButton'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButton'))->createButton($basicTouchInputFactory->{UP}, ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonUpResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonUpResource'))->getInstance(), $commonButtons->{NORMAL_BUTTON}, $basicTouchButtonCellPositionFactory->{SECOND_FROM_BOTTOM_LEFT}, $touchButtonLocationHelper->getColumnsRemainderHalf(), $touchButtonLocationHelper->getRowsRemainderHalf());
            my $DOWN = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButton'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButton'))->createButton($basicTouchInputFactory->{DOWN}, ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonDownResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonDownResource'))->getInstance(), $commonButtons->{NORMAL_BUTTON}, $basicTouchButtonCellPositionFactory->{BOTTOM_LEFT}, $touchButtonLocationHelper->getColumnsRemainderHalf(), $touchButtonLocationHelper->getRowsRemainderHalf());
            my $LEFT = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButton'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButton'))->createButton($basicTouchInputFactory->{LEFT}, ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonTurnLeftResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonTurnLeftResource'))->getInstance(), $commonButtons->{NORMAL_BUTTON}, $basicTouchButtonCellPositionFactory->{BOTTOM_SECOND_FROM_RIGHT}, $touchButtonLocationHelper->getColumnsRemainderHalf(), $touchButtonLocationHelper->getRowsRemainderHalf());
            my $RIGHT = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButton'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButton'))->createButton($basicTouchInputFactory->{RIGHT}, ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonTurnRightResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonTurnRightResource'))->getInstance(), $commonButtons->{NORMAL_BUTTON}, $basicTouchButtonCellPositionFactory->{BOTTOM_RIGHT}, $touchButtonLocationHelper->getColumnsRemainderHalf(), $touchButtonLocationHelper->getRowsRemainderHalf());
            my $LEFT_STRAFE = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButton'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButton'))->createButton($basicTouchInputFactory->{SPECIAL_BUTTON_FOUR}, ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonStrafeLeftResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonStrafeLeftResource'))->getInstance(), $commonButtons->{NORMAL_BUTTON}, $basicTouchButtonCellPositionFactory->{SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT}, $touchButtonLocationHelper->getColumnsRemainderHalf(), $touchButtonLocationHelper->getRowsRemainderHalf());
            my $RIGHT_STRAFE = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButton'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButton'))->createButton($basicTouchInputFactory->{SPECIAL_BUTTON_THREE}, ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonStrafeRightResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonStrafeRightResource'))->getInstance(), $commonButtons->{NORMAL_BUTTON}, $basicTouchButtonCellPositionFactory->{SECOND_FROM_BOTTOM_RIGHT}, $touchButtonLocationHelper->getColumnsRemainderHalf(), $touchButtonLocationHelper->getRowsRemainderHalf());
            $list->add($UP);
            $list->add($DOWN);
            $list->add($LEFT);
            $list->add($RIGHT);
            $list->add($LEFT_STRAFE);
            $list->add($RIGHT_STRAFE);
            if (!java::lang::Object::jsame($basicTouchButtonCellPositionFactory->{THIRD_FROM_BOTTOM_RIGHT}, ($java::lang::Object::jloaded{'org::allbinary::graphics::CellPositionFactory'} // java::lang::Object::jload('org::allbinary::graphics::CellPositionFactory'))->getInstance()->{NONE})
            ) {
                my $WEAPON = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButton'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButton'))->createButton($basicTouchInputFactory->{SPECIAL_BUTTON_TWO}, ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonGenericActionResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonGenericActionResource'))->getInstance(), $commonButtons->{NORMAL_BUTTON}, $basicTouchButtonCellPositionFactory->{THIRD_FROM_BOTTOM_RIGHT}, $touchButtonLocationHelper->getColumnsRemainderHalf(), $touchButtonLocationHelper->getRowsRemainderHalf());
                $list->add($WEAPON);
            }
            my $ZOOM_IN = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButton'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButton'))->createButton($basicTouchInputFactory->{SPECIAL_BUTTON_ONE}, ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonGenericActionResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonGenericActionResource'))->getInstance(), $commonButtons->{NORMAL_BUTTON}, $basicTouchButtonCellPositionFactory->{TOP_RIGHT}, $touchButtonLocationHelper->getColumnsRemainderHalf(), $touchButtonLocationHelper->getRowsRemainderHalf());
            my $ZOOM_OUT = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButton'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButton'))->createButton($basicTouchInputFactory->{SPECIAL_BUTTON_FIVE}, ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonGenericActionResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonGenericActionResource'))->getInstance(), $commonButtons->{NORMAL_BUTTON}, $basicTouchButtonCellPositionFactory->{TOP_LEFT}, $touchButtonLocationHelper->getColumnsRemainderHalf(), $touchButtonLocationHelper->getRowsRemainderHalf());
            my $SPECIAL3 = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButton'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButton'))->createButton($basicTouchInputFactory->{SPECIAL_BUTTON_SIX}, ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonGenericActionResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonGenericActionResource'))->getInstance(), $commonButtons->{NORMAL_BUTTON}, $basicTouchButtonCellPositionFactory->{TOP_LEFT}, $touchButtonLocationHelper->getColumnsRemainderHalf(), $touchButtonLocationHelper->getRowsRemainderHalf());
            my $SPECIAL4 = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButton'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButton'))->createButton($basicTouchInputFactory->{SPECIAL_BUTTON_SEVEN_TESTING_ONLY}, ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonGenericActionResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonGenericActionResource'))->getInstance(), $commonButtons->{NORMAL_BUTTON}, $basicTouchButtonCellPositionFactory->{TOP_SECOND_FROM_LEFT}, $touchButtonLocationHelper->getColumnsRemainderHalf(), $touchButtonLocationHelper->getRowsRemainderHalf());
            $list->add($ZOOM_IN);
            $list->add($ZOOM_OUT);
            $list->add($SPECIAL3);
            $list->add($SPECIAL4);
            return $list;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{GET_LIST}, $e);
            return ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getImmutableInstance();
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::graphics::CellPositionFactory ();
use org::allbinary::input::motion::button::BaseTouchInput ();
# lazy: use org::allbinary::input::motion::button::TouchButtonLocationHelper ();
# lazy: use org::allbinary::input::motion::button::BasicTouchButtonCellPositionFactory ();
# lazy: use org::allbinary::input::motion::button::CommonButtons ();
# lazy: use org::allbinary::input::motion::button::BasicTouchInputFactory ();
# lazy: use org::allbinary::input::motion::button::TouchButton ();
# lazy: use org::allbinary::input::motion::button::TouchButtonUpResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonDownResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonTurnLeftResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonTurnRightResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonStrafeLeftResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonStrafeRightResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonGenericActionResource ();

1;

