@global export class GDGameGameHtml extends JObject implements EntryPoint {

    jclassName(): string {
        return "playn.html.GDGameGameHtml";
    }

    jinit_GDGameGameHtml_0(): GDGameGameHtml {
        super.jinit_JObject_0();
        return this;
    }
    

    onModuleLoad(): void {
        if (JThrowable.pending !== null) return;
        let config: Config | null = new Config().jinit_Config_0(); if (JThrowable.pending !== null) return;
        config!.scaleFactor = (<f32>1.0);
        config!.frameBufferPixelRatio = (<f32>1.0);
        let platform: HtmlPlatform | null = new HtmlPlatform().jinit_HtmlPlatform_1(config); if (JThrowable.pending !== null) return;
        PlayN.create(platform); if (JThrowable.pending !== null) return;
        jnp<BrowserAssets | null>(platform!.assets()).setPathPrefix(jstr(GWT.getModuleBaseForStaticFiles()) + jstr("res/")); if (JThrowable.pending !== null) return;
        let list: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return;
        list!.add(new GDGameProcessor().jinit_GDGameProcessor_1(list)); if (JThrowable.pending !== null) return;
        let gameRunnable: AllBinaryPlayNGameRunnable | null = new AllBinaryPlayNGameRunnable().jinit_AllBinaryPlayNGameRunnable_1(list); if (JThrowable.pending !== null) return;
        new AllBinaryPlayNGame().jinit_AllBinaryPlayNGame_6(platform, new GDGameMidletFactory().jinit_GDGameMidletFactory_0(), gameRunnable, 1280, 720, false); if (JThrowable.pending !== null) return;
        platform!.start(); if (JThrowable.pending !== null) return;
    }
}
