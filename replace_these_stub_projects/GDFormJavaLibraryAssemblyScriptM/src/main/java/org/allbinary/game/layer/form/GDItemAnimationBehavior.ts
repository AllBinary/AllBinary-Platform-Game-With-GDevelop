// Generated Code Do Not Modify
// package org.allbinary.game.layer.form
// import org.allbinary.game.input.GameKey
// import org.allbinary.game.input.GameKeyFactory
// import org.allbinary.game.layer.GDAnimationBehaviorBase
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent

@global export class GDItemAnimationBehavior extends GDAnimationBehaviorBase {

    jclassName(): string {
        return "org.allbinary.game.layer.form.GDItemAnimationBehavior";
    }
    gameKeyFactory: GameKeyFactory | null = null;
    hasFocus_f: bool = false;

    jfields_GDItemAnimationBehavior(): void {
    this.gameKeyFactory = GameKeyFactory.getInstance();
    this.hasFocus_f = false;
    }

    jinit_GDItemAnimationBehavior_0(): GDItemAnimationBehavior {
        super.jinit_GDAnimationBehaviorBase_0();
        this.jfields_GDItemAnimationBehavior();
        return this;
    }
    

    select(gameKey: GameKey | null, keyCode: i32): i32 {
        return 0;
    }
    

    onMotionGestureEvent(motionGestureEvent: MotionGestureEvent | null): void {
    }
    

    keyPressed(keyCode: i32): void {
    }
    

    isFocusable(): bool {
        return true;
    }
    

    setFocus(hasFocus: bool): void {
        if (JThrowable.pending !== null) return;
        this.hasFocus_f = hasFocus;
    }
    

    hasFocus(): bool {
        return this.hasFocus_f;
    }
    

    traverse(gameKeyCode: i32, top: i32, bottom: i32, action: bool): i32 {
        return 0;
    }
}

