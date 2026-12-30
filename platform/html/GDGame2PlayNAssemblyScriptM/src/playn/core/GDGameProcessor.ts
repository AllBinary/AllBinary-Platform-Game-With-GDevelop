@global export class GDGameProcessor extends Processor {

    jclassName(): string {
        return "playn.core.GDGameProcessor";
    }
    list: BasicArrayList | null = null;

    jfields_GDGameProcessor(): void {
    
    }
    

    jinit_GDGameProcessor_1(list: BasicArrayList | null): GDGameProcessor {
        if (JThrowable.pending !== null) return this;
        super.jinit_Processor_0();
        this.jfields_GDGameProcessor();
        this.list = list;
        return this;
    }
    

    process(): void {
        if (JThrowable.pending !== null) return;
        this.list!.removeAt(0); if (JThrowable.pending !== null) return;
        let stringArrayFactory: StringArrayFactory | null = new StringArrayFactory().jinit_StringArrayFactory_0();
        // The web host must finish decoding images before the first Canvas draw.
        // Register the same resource strings with the cache and the loading processors.
        const sprites = GDResources.getInstance()!.resourceStringArray!;
        const controls = StaticArray.fromArray<string | null>([
            TouchButtonBlankResource.getInstance()!.RESOURCE,
            TouchButtonGenericActionResource.getInstance()!.RESOURCE,
            TouchButtonStartResource.getInstance()!.RESOURCE,
            TouchButtonUpResource.getInstance()!.RESOURCE,
            TouchButtonDownResource.getInstance()!.RESOURCE,
            TouchButtonTurnLeftResource.getInstance()!.RESOURCE,
            TouchButtonTurnRightResource.getInstance()!.RESOURCE,
            TouchButtonStrafeLeftResource.getInstance()!.RESOURCE,
            TouchButtonStrafeRightResource.getInstance()!.RESOURCE
        ]);
        const assets = new StaticArray<string | null>(sprites.length + controls.length);
        for (let i=0;i<sprites.length;i++) assets[i]=sprites[i];
        for (let i=0;i<controls.length;i++) assets[sprites.length+i]=controls[i];
        if (ImageCacheFactory.getInstance()!.isLazy()) {
            GDLazyResources.getInstance()!.requiredResourcesBeforeLoadingArray = assets;
        }
        stringArrayFactory!.resourceStringArray = assets;
        if (JThrowable.pending !== null) return;
        this.list!.add(new GameHtmlLoadResourcesProcessor().jinit_GameHtmlLoadResourcesProcessor_2(this.list, stringArrayFactory)); if (JThrowable.pending !== null) return;
        let gameHtmlHasLoadedResourcesProcessor: Processor | null = new GameHtmlHasLoadedResourcesProcessor().jinit_GameHtmlHasLoadedResourcesProcessor_2(this.list, stringArrayFactory); if (JThrowable.pending !== null) return;
        this.list!.add(gameHtmlHasLoadedResourcesProcessor); if (JThrowable.pending !== null) return;
        this.list!.add(new MidletStartupProcessor().jinit_MidletStartupProcessor_1(this.list)); if (JThrowable.pending !== null) return;
        jnp<ProgressCanvas | null>(ProgressCanvasFactory.getInstance()).addNormalPortion(10, "Loading"); if (JThrowable.pending !== null) return;
    }
}
