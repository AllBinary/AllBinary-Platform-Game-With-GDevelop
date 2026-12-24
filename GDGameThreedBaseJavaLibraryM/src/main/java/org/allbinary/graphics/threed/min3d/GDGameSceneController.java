package org.allbinary.graphics.threed.min3d;

import javax.microedition.khronos.opengles.GL10;

import min3d.core.Object3d;
import min3d.core.TextureManager;
import min3d.vos.Camera;
import min3d.vos.OffsetTargetXCamera;
import min3d.vos.OffsetTargetXCameraFactory;
import min3d.vos.light.Light;

import org.allbinary.AndroidUtil;
import org.allbinary.game.GameTypeFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.log.PreLogUtil;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.game.canvas.GDGameThreedLevelBuilder;
import org.allbinary.game.layer.CameraLayer;
import org.allbinary.game.layer.GDGameLayerManager;
import org.allbinary.game.layer.SimpleUserFollowCameraLayer;
import org.allbinary.game.resource.GDThreedEarlyResourceInitializationFactory;
import org.allbinary.game.resource.ResourceInitialization;
import org.allbinary.graphics.RectangleFactory;
import org.allbinary.graphics.opengles.OpenGLCapabilities;
import org.allbinary.graphics.threed.min3d.renderer.AllBinaryToMin3dRendererFactory;
import org.allbinary.logic.math.MathData;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.os.OperatingSystemFactory;
import org.allbinary.logic.system.os.OperatingSystemInterface;
import org.allbinary.string.CommonSeps;
import org.allbinary.view.ViewPosition;
 
public class GDGameSceneController 
extends AllBinaryGameSceneController
{
    protected final LogUtil logUtil = LogUtil.getInstance();

    private final String TAG = "GDGameSceneController";

    private final OpenGLCapabilities openGLCapabilities = OpenGLCapabilities.getInstance();

    private final GDGameThreedLevelBuilderFactory gameThreedLevelBuilderFactory = GDGameThreedLevelBuilderFactory.getInstance();

    private final GDCameraInputProcessor cameraInputProcessor = new GDCameraInputProcessor() 
    {
        @Override
        public void process(GDGameCameraSetup gdGameCameraSetup) {
//            if (gdGameCameraSetup.type == GDGameCameraSetup.FOLLOW) {
//                CheatGameInputProcessor.inputProcessor = new CameraLayerCompositeInputProcessor(cameraLayer);
//            } else if (gdGameCameraSetup.type == GDGameCameraSetup.SIMPLE) {
//                CheatGameInputProcessor.inputProcessor = new CameraCompositeInputProcessor(cameraLayer.getCamera());
//            } else {
//                CheatGameInputProcessor.inputProcessor = SpecialGameInputFactory.NO_SPECIAL_GAME_INPUT;
//            }
//                CheatGameInputProcessor.inputProcessor = new CameraPositionCompositeInputProcessor(scene.getCamera());
//                CheatGameInputProcessor.inputProcessor = new CameraTargetCompositeInputProcessor(scene.getCamera());
//                CheatGameInputProcessor.inputProcessor = new CameraControlCompositeInputProcessor(scene.getCamera());
//                CheatGameInputProcessor.inputProcessor = new CameraFrustrumCenterCompositeInputProcessor(scene.getCamera());
//                CheatGameInputProcessor.inputProcessor = new CameraFrustrumNearFarCompositeInputProcessor(scene.getCamera());

        }
    };
    
    public GDGameSceneController()
    {
        super(new AllBinaryToMin3dRendererFactory(), 
            //new CameraFactory(), 
            new OffsetTargetXCameraFactory(),
            new AllBinarySceneFactory(), true, true);
        
        PreLogUtil.put(this.commonStrings.START, this.TAG, this.commonStrings.CONSTRUCTOR);
    }

    private boolean initialized;

    final int portion = 100;
    final String loadingString = this.toString() + " Loading: ";
    int index;
    
    //private final TextureListFactory textureListFactory = TextureListFactory.getInstance();
    //private final Min3dSceneResourcesFactory min3dSceneResourcesFactory = Min3dSceneResourcesFactory.getInstance();

    @Override
    public void initScene(final GL10 gl)
    {
        try
        {
            PreLogUtil.put(this.commonStrings.START, this, this.sceneStrings.INIT_SCENE);
            
            this.index = 1;

            final String glInstanceVersion = this.openGLCapabilities.glInstanceVersion;
            
            final ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            
            progressCanvas.addEarlyPortion(this.portion, this.loadingString, this.index++);
            
            //When I can get resources fixed for opengl then I reload without loading models again.
            //Lights and resources don't need to be added again
            if(!this.initialized)
            {
                final ResourceInitialization resourceInitialization = ((ResourceInitialization) GDThreedEarlyResourceInitializationFactory.getInstance().list.get(0));
                resourceInitialization.init();
                              
                progressCanvas.addEarlyPortion(this.portion, this.loadingString, this.index++);
                
                this.processLighting();

            final Camera camera = this.scene.getCamera();
            //Default values if not set by configuration
            camera.frustum.horizontalCenter(0.5f);
            camera.frustum.verticalCenter(0.5f);
                
              //PreLogUtil.put(, this, METHOD_NAME);
              
              this.initialized = true;
            }
            else
            {
                TextureManager.getInstance().reset(gl);
            }

            progressCanvas.addEarlyPortion(this.portion, this.loadingString, this.index++);
            
            GDGameThreedLevelBuilder gdGameThreedLevelBuilder;
            final int size = this.gameThreedLevelBuilderFactory.list.size();
            for(int index = 0; index < size; index++) {
                gdGameThreedLevelBuilder = ((GDGameThreedLevelBuilder) this.gameThreedLevelBuilderFactory.list.get(index));
                gdGameThreedLevelBuilder.build(gl, glInstanceVersion);
            }

            progressCanvas.addEarlyPortion(this.portion, this.loadingString, this.index++);

            PreLogUtil.put(this.commonStrings.END, this, this.sceneStrings.INIT_SCENE);                
        }
        catch (Exception e)
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.sceneStrings.INIT_SCENE, e);
        }
    }

    private CameraLayer cameraLayer;
    @Override
    public void buildScene(final AllBinaryGameLayerManager layerManager) throws Exception
    {
        try
        {
            PreLogUtil.put(this.commonStrings.START, this, this.sceneStrings.BUILD_SCENE);

            final GDGameLayerManager gdLayerManager = (GDGameLayerManager) layerManager;
            final GDGameCameraSetup gdGameCameraSetup = ((GDGameCameraSetup) this.gameThreedLevelBuilderFactory.cameraList.get(gdLayerManager.layout));
                
            //camera.position
            final Camera camera = this.scene.getCamera();
            
            if (gdGameCameraSetup.type == GDGameCameraSetup.FOLLOW) {
                
                //Reset the scene
                this.scene.reset();

                final OffsetTargetXCamera vehicleCamera = (OffsetTargetXCamera) this.scene.getCamera();

                //final int distanceX = 5;
                //final int distanceY = 5;
                //final int distanceZ = 5;
                //final ViewPosition viewPosition = new StaticViewPosition(0, 0, 0);
                //final org.allbinary.graphics.Rectangle rectangle = new org.allbinary.graphics.Rectangle(pointFactory.getInstance().getInstance(0, 0), 0, 0);
                final OperatingSystemInterface operatingSystem =
                    OperatingSystemFactory.getInstance().getOperatingSystemInstance();
                final int distance = operatingSystem.isOverScan() ? (AndroidUtil.isAndroid() ? 550 : 650) : (AndroidUtil.isAndroid() ? 200 : 300);

                this.cameraLayer =
                    //new CameraLayer(
                    //new CompleteViewOfTargetCameraLayer(scene.getCamera(), rectangle, viewPosition, distanceX, distanceY, distanceZ);
                    new SimpleUserFollowCameraLayer(
                    //new SimpleVehicleFollowCameraLayer(
                    ////new SimpleFollowCameraLayer(
                    ////new ExampleRotateAroundTargetCameraLayer(
                    ////new ExampleLockedCameraLayer(
                    vehicleCamera, RectangleFactory.SINGLETON, ViewPosition.getInstanceD(),
                        distance, distance, distance);

                if (layerManager.getGameInfo().getGameType() != GameTypeFactory.getInstance().BOT) {
                    vehicleCamera.setOffsetY(10f);
                } else {
                    vehicleCamera.setOffsetY(8f);
                }

                //rear angle - may need to change as incline grade changes
                //cameraLayer.setRotationY((short) 5);
                //cameraLayer.setRotationY((short) 15);
                //GDPlatformUtil.getInstance().updateCamera(cameraLayer);

                //cameraLayer.setRotationY((short) 90);
                this.cameraLayer.updateCamera();
                
//                if (cameraLayer == null) {
//
//                    //1130 uses 2100 additive
//                    //2176 is used since no camera sway
//                    final int distance = CameraUtil.getInstance().getDistanceBasedOnUnused(1130);
//
//                    cameraLayer = //new CameraLayer(
//                        //new SwayCameraLayer( 
//                        new SimpleVehicleFollowCameraLayer( 
//                        //new SimpleFollowCameraLayer(
//                        //new ExampleRotateAroundTargetCameraLayer(
//                        //new ExampleLockedCameraLayer(
//                        camera,
//                        RectangleFactory.SINGLETON,
//                        ViewPosition.getInstanceD(),
//                        distance, distance, distance);
//
//                    //cameraLayer.setRotationX(90);
//                    //cameraLayer.setRotationY((short) 90);
//                    //cameraLayer.setRotationZ(90);
//                    NullTargetFactory.getInstance().setTarget(scene);
//
//                    //this.adjustObject3dGameLayer = AdjustableObject3dOrientationGameLayer.getInstance();
//                } else {
//                    cameraLayer.getGameKeyEventList().clear();
//                    //this.adjustObject3dGameLayer.getGameKeyEventList().clear();
//                }
//
            }

            final boolean isThirdPerson = gdGameCameraSetup.type == GDGameCameraSetup.THIRDPERSON;
            if (isThirdPerson) {

                //Reset the scene
                this.scene.reset();

                camera.target = new Object3d(this.TAG, 0, 0);
                this.cameraLayer = new GDGameThirdPersonCameraLayer(
                    camera, RectangleFactory.SINGLETON, ViewPosition.getInstanceD(), gdGameCameraSetup);
            }

            final StringMaker stringMaker = new StringMaker();

            gdGameCameraSetup.processTarget(this.cameraLayer, camera);

            gdGameCameraSetup.process(camera, stringMaker);
            
            camera.cameraSetup = gdGameCameraSetup;
            
            camera.updateFrustrum();

            gdGameCameraSetup.getWorld().open();

            if (gdGameCameraSetup.type == GDGameCameraSetup.FOLLOW || isThirdPerson) {
                this.cameraLayer.processTick(layerManager);
                layerManager.append(this.cameraLayer);
            }
            
            //Test grid for OpenGL to help with camera setting
//            layerManager.append(GLSampleGrid.create());
            
            this.cameraInputProcessor.process(gdGameCameraSetup);
            
            camera.position.append(stringMaker);
            stringMaker.append(CommonSeps.getInstance().DASH).append(MathData.getInstance().GREATER_THAN);
            camera.target.getPosition().append(stringMaker);
            PreLogUtil.put(stringMaker.toString(), this, this.sceneStrings.BUILD_SCENE);
            
            //CameraMotionGestureInputProcessor.getInstance().add(scene);

//    humanEvilKittyLayer = new HumanTestGameDemoLayer(
//            null, new VelocityProperties(0, 0),
//            BasicGroupFactory.getInstance().GOOD,
//            animationInterfaceFactoryInterfaceArray,
//            //NullThreedAnimationFactory.getFactoryInstance(),
//            //new ThreedAnimationFactory(object3dContainer),
//            //new TestChildThreedCompositeInputProcessor(cameraLayer),
//             new SelectCompositeInputProcessor(specialGameInputInterfaceArray),                    
//            RectangleFactory.SINGLETON
//            );
              
        }
        catch (Exception e)
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.sceneStrings.BUILD_SCENE, e);
        }
    }

    private void processLighting() {

        final Light light = new Light();

        //light.ambient.setAll(128, 128, 128, 128);
        //light.ambient.commitToFloatBuffer();
        if (this.scene.getLights().size() > 0) {
            this.scene.getLights().reset();
        }

        this.scene.getLights().add(light);
        
//        final OpenGLVersionValidator openGLVersionValidator = OpenGLVersionValidator.getInstance();
//        if (openGLVersionValidator.isGL31OrHigher()) {
//            //Use shaders to handle lighting
//        } else {
//        }
    }

    public void processEarlyGameAction()
    {
    }

    public void processStartGameAction()
    {
    }

    private final String NAME = "GDGame Scene";

    public String toString()
    {
        return this.NAME;
    }
}
