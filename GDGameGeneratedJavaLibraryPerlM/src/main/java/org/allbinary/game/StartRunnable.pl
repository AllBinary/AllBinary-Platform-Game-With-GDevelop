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

#Similar to DemoRunnable
package org::allbinary::game::StartRunnable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{demoGameMidlet} = undef unless exists $self->{demoGameMidlet};
    $self->{startDemoGameMidletEvent} = undef unless exists $self->{startDemoGameMidletEvent};
}


sub new {
    my ($class, $demoGameMidlet) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{demoGameMidlet} = $demoGameMidlet;
        $self->{startDemoGameMidletEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::midlet::DemoGameMidletEvent'} // java::lang::Object::jload('org::allbinary::game::midlet::DemoGameMidletEvent'))->new($self->{demoGameMidlet}, ($java::lang::Object::jloaded{'org::allbinary::game::midlet::DemoGameMidletStateFactory'} // java::lang::Object::jload('org::allbinary::game::midlet::DemoGameMidletStateFactory'))->getInstance()->{START_DEMO});
    return $self;
}


sub run {
    my ($self) = @_;
        try {
            $self->{logUtil}->putF((($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START_LABEL} // 'null') . "GameCanvasRunnableInterface", $self, $self->{commonStrings}->{RUN});
            $self->{demoGameMidlet}->commandAction(($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::command::MyCommandsFactory'} // java::lang::Object::jload('org::allbinary::graphics::displayable::command::MyCommandsFactory'))->getInstance()->{SET_DISPLAYABLE}, ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance());
            $self->{demoGameMidlet}->setGameCanvasRunnableInterface($self->{demoGameMidlet}->createDemoGameCanvasRunnableInterface());
            $self->{demoGameMidlet}->demoSetup();
            ($java::lang::Object::jloaded{'org::allbinary::game::midlet::DemoGameMidletEventHandler'} // java::lang::Object::jload('org::allbinary::game::midlet::DemoGameMidletEventHandler'))->getInstance()->fireEvent($self->{startDemoGameMidletEvent});
            $self->{demoGameMidlet}->startGameCanvasRunnableInterface();
            $self->{demoGameMidlet}->postDemoSetup();
            $self->{logUtil}->putF($self->{commonStrings}->{END_RUNNABLE}, $self, $self->{commonStrings}->{RUN});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{RUN}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::game::midlet::DemoGameMidlet ();
# lazy: use org::allbinary::game::midlet::DemoGameMidletEvent ();
# lazy: use org::allbinary::game::midlet::DemoGameMidletEventHandler ();
# lazy: use org::allbinary::game::midlet::DemoGameMidletStateFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::graphics::displayable::command::MyCommandsFactory ();
# lazy: use org::allbinary::string::CommonLabels ();

1;

