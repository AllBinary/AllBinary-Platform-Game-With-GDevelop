@global export class GDGameMidletFactory extends MidletFactoryInterface {

    jclassName(): string {
        return "playn.core.GDGameMidletFactory";
    }

    jinit_GDGameMidletFactory_0(): GDGameMidletFactory {
        super.jinit_MidletFactoryInterface_0();
        return this;
    }
    

    getInstance(): MIDlet | null {
        if (JThrowable.pending !== null) return null;
        return new GDGame().jinit_GDGame_0();
    }
}
