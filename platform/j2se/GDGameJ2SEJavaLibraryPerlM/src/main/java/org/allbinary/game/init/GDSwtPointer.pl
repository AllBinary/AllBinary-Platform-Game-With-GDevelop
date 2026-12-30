# Generated Code Do Not Modify

package org::allbinary::game::init::GDSwtPointer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Scalar::Util ();
use parent -norequire,'org::allbinary::game::layout::GDPointer';


sub _init_fields {
    my ($self) = @_;
    $self->{tracking} = 0 unless exists $self->{tracking};
}

sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'tracking'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub watchButtons {
    my ($self) = @_;
    return $self->SUPER::watchButtons(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::watchButtons');
        my $display = ($java::lang::Object::jloaded{'org::eclipse::swt::widgets::Display'} // java::lang::Object::jload('org::eclipse::swt::widgets::Display'))->getDefault();
        if ($display->isDisposed()) {
            return;
        }
        $display->asyncExec(do {
            package org::allbinary::game::init::GDSwtPointer::AnonymousN65967 { our @ISA = ('java::lang::Object');
            

            sub run {
                my ($self) = @_;
                if ($self->{jouter}->{tracking} || $self->{jcaptures}->{display}->isDisposed()) {
                    return;
                }
                $self->{jouter}->{tracking} = 1;
                $self->{jcaptures}->{display}->addFilter((0 + ($org::eclipse::swt::SWT::MouseDown // java::lang::Object::jstatic('org::eclipse::swt::SWT', 'MouseDown'))), do {
                    package org::allbinary::game::init::GDSwtPointer::AnonymousN66090 { our @ISA = ('org::eclipse::swt::widgets::Listener', 'java::lang::Object');
                    

                    sub handleEvent {
                        my ($self, $event) = @_;
                        $self->{jouter}->{jouter}->recordButton($event->{button});
                    }
                    }
                    my $anonymous = 'org::allbinary::game::init::GDSwtPointer::AnonymousN66090'->can('new') ? 'org::allbinary::game::init::GDSwtPointer::AnonymousN66090'->new() : bless({}, 'org::allbinary::game::init::GDSwtPointer::AnonymousN66090'); $anonymous->{jouter} = $self; $anonymous
                });
            }
            }
            my $anonymous = 'org::allbinary::game::init::GDSwtPointer::AnonymousN65967'->can('new') ? 'org::allbinary::game::init::GDSwtPointer::AnonymousN65967'->new() : bless({}, 'org::allbinary::game::init::GDSwtPointer::AnonymousN65967'); $anonymous->{jouter} = $self; $anonymous->{jcaptures}->{display} = $display; $anonymous
        });
}


sub updateCursor {
    my ($self, $show) = @_;
    return $self->SUPER::updateCursor(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateCursor');
        my $display = ($java::lang::Object::jloaded{'org::eclipse::swt::widgets::Display'} // java::lang::Object::jload('org::eclipse::swt::widgets::Display'))->getDefault();
        if ($display->isDisposed()) {
            return;
        }
        $display->asyncExec(do {
            package org::allbinary::game::init::GDSwtPointer::AnonymousN66328 { our @ISA = ('java::lang::Object');
            

            sub run {
                my ($self) = @_;
                for my $shell (@{java::lang::Object::jforeach($self->{jcaptures}->{display}->getShells())}) {
                    if ($shell->isDisposed() || defined($shell->getParent())) {
                        next;
                    }
                    my $key = (('org::allbinary::game::init::GDSwtPointer') =~ s/::/./gr);
                    if ($self->{jcaptures}->{show}) {
                        if ((Scalar::Util::blessed($shell->getData($key)) && $shell->getData($key)->isa('org::eclipse::swt::graphics::Cursor'))) {
                            $shell->setCursor($shell->getData(($key // 'null') . ".original"));
                        }
                    } else {
                        if (!(((Scalar::Util::blessed($shell->getData($key)) && $shell->getData($key)->isa('org::eclipse::swt::graphics::Cursor'))))) {
                            my $image = ($java::lang::Object::jloaded{'org::eclipse::swt::graphics::ImageData'} // java::lang::Object::jload('org::eclipse::swt::graphics::ImageData'))->new(16, 16, 24, ($java::lang::Object::jloaded{'org::eclipse::swt::graphics::PaletteData'} // java::lang::Object::jload('org::eclipse::swt::graphics::PaletteData'))->new(0xff0000, 0xff00, 0xff));
                            $image->{alphaData} = [(0) x (256)];
                            my $hidden = ($java::lang::Object::jloaded{'org::eclipse::swt::graphics::Cursor'} // java::lang::Object::jload('org::eclipse::swt::graphics::Cursor'))->new($self->{jcaptures}->{display}, $image, 0, 0);
                            $shell->setData($key, $hidden);
                            $shell->addListener((0 + ($org::eclipse::swt::SWT::Dispose // java::lang::Object::jstatic('org::eclipse::swt::SWT', 'Dispose'))), do {
                                package org::allbinary::game::init::GDSwtPointer::AnonymousN66812 { our @ISA = ('org::eclipse::swt::widgets::Listener', 'java::lang::Object');
                                

                                sub handleEvent {
                                    my ($self, $event) = @_;
                                    $self->{jcaptures}->{hidden}->dispose();
                                }
                                }
                                my $anonymous = 'org::allbinary::game::init::GDSwtPointer::AnonymousN66812'->can('new') ? 'org::allbinary::game::init::GDSwtPointer::AnonymousN66812'->new() : bless({}, 'org::allbinary::game::init::GDSwtPointer::AnonymousN66812'); $anonymous->{jcaptures}->{hidden} = $hidden; $anonymous
                            });
                        }
                        if (!java::lang::Object::jsame($shell->getCursor(), $shell->getData($key))
            ) {
                            $shell->setData(($key // 'null') . ".original", $shell->getCursor());
                            $shell->setCursor($shell->getData($key));
                        }
                    }
                }
            }
            }
            my $anonymous = 'org::allbinary::game::init::GDSwtPointer::AnonymousN66328'->can('new') ? 'org::allbinary::game::init::GDSwtPointer::AnonymousN66328'->new() : bless({}, 'org::allbinary::game::init::GDSwtPointer::AnonymousN66328'); $anonymous->{jcaptures}->{display} = $display; $anonymous->{jcaptures}->{show} = $show; $anonymous
        });
}

use java::lang::Object ();
use org::allbinary::game::layout::GDPointer ();
BEGIN { require org::eclipse::swt::SWT if grep { !ref($_) && -f "$_/org/eclipse/swt/SWT.pm" } @INC; }
# lazy: use org::eclipse::swt::graphics::Cursor ();
# lazy: use org::eclipse::swt::graphics::ImageData ();
# lazy: use org::eclipse::swt::graphics::PaletteData ();
# lazy: use org::eclipse::swt::widgets::Display ();
# lazy: use org::eclipse::swt::widgets::Shell ();
BEGIN { require org::eclipse::swt::widgets::Listener if grep { !ref($_) && -f "$_/org/eclipse/swt/widgets/Listener.pm" } @INC; }
# lazy: use org::eclipse::swt::widgets::Event ();

1;

