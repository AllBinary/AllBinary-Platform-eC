/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 *
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 *
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 *
 * Created By: Travis Berthelot
 * 
 */
// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RunnableCanvas"
import "AllBinaryGameCanvasInterface"
import "GameCanvasRunnableInterface"
import "MenuListener"
import "IntermissionCompositeInterface"
import "IntermissionEnableListenerInterface"
import "PopupMenuInterface"
import "DisplayChangeEventListener"
import "UpdateMyFontInterface"
import "BasicColorFactory"
import "BasicColorSetUtil"
import "TouchFeatureFactory"
import "OpenGLFeatureFactory"
import "TouchButtonFactory"
import "GameAdStateFactory"
import "GameStrings"
import "GameInputStrings"
import "GameStateFactory"
import "GameTickTimeDelayHelperFactory"
import "GameTickTimeDelayHelper"
import "GameTickDisplayInfoSingleton"
import "GameCanvasRunnable"
import "GameCanvasPauseRunnable"
import "FormUtil"
import "MyFormUtil"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "NullPaintable"
import "Paintable"
import "SingleSensorGameUpdateProcessor"
import "SensorGameUpdateProcessor"
import "EndGameInfo"
import "Intermission"
import "IntermissionInterface"
import "AllBinaryGameLayerManager"
import "GameState"
import "TimeDelayHelper"
import "HighScoresHelperBaseInterface"
import "HighScoresPaintable"
import "BasicArrayListD"
import "BasicArrayList"
import "ABHashtable"
import "BasicBuildGameInitializerFactory"
import "NoPlayerGameInput"
import "PlayerGameInput"
import "Processor"
import "NullInitUpdatePaintable"
import "InitUpdatePaintable"
import "HighScoresFactoryInterface"
import "NoMenuInputProcessor"
import "BasicMenuInputProcessor"
import "ScrollSelectionForm"
import "NoButtonsTouchInputFactory"
import "BaseTouchInput"
import "ColorFillPaintableFactory"
import "ColorFillBasePaintable"
import "GameStatisticsFactory"
import "BaseGameStatistics"
import "PrimaryPlayerQueueFactory"
import "PlayerQueue"
import "SecondaryPlayerQueueFactory"
import "GameTypeFactory"
import "ScreenCaptureFactory"
import "ScreenCapture"
import "BasicMotionGesturesHandler"
import "GameKeyEventHandler"
import "DemoGameBehavior"
import "BaseMenuBehavior"
import "ProgressCanvasFactory"
import "PaintableInterface"
import "CanvasStrings"
import "BaseGameBehavior"
import "DisplayChangeEventHandler"
import "CommandListener"
import "Font"
import "StringMaker"
import "Rectangle"
import "BasicPopupMenuPaintable"
import "PopupMenuInputProcessor"
import "Graphics"
import "InGameMenuBehavior"
import "J2MEUtil"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "DisplayInfoSingleton"
import "DisplayChangeEvent"
import "FormTypeFactory"
import "FormType"
import "AllBinaryMediaManager"
import "Features"
import "GameLimitedCommandTextItemArrayFactory"
import "CommandTextItemArrayFactory"
import "ABCustomItem"
import "CommandCurrentSelectionFormFactory"
import "StringUtil"
import "PopupCommandFormInputProcessor"
import "ScrollSelectionFormNoneFactory"
import "FormPaintable"
import "BasicArrayListUtil"
import "CurrentDisplayableFactory"
import "NullWaitGameRunnable"
import "SelectSound"
import "GameProcessor"
import "GameFeatureFactory"
import "CheatGameInputProcessor"
import "EndGameProcessor"
import "StartIntermissionProcessor"
import "EndGamePaintable"
import "ProgressCanvas"
import "GameInitializationUtil"
import "ChangedGameFeatureListener"
import "SensorFeatureFactory"
import "ResourceLoadingLevelFactory"
import "AbeClientInformationInterface"
import "GameInitializedEvent"
import "GameInitializedEventHandler"
import "PreLogUtil"
import "TouchButtonsPaintableFactory"
import "GameCommandsFactory"
import "MyCommandsFactory"
import "DebugFactory"
import "NoDebug"
import "OperatingSystemFactory"
import "SWTUtil"
import "TouchScreenFactory"
import "InGameFeatures"
import "InGameOptionsForm"
import "ChoiceGroup"
import "GameFeatureUtil"
import "LcduiItem"
import "NullHighScoresSingletonFactory"
import "GameAdState"
import "GameLevelDisplayChangeEventListenersFactory"
import "ResourceLoadingLevel"
import "InputFeatureFactory"
import "MainFeatureFactory"
import "NullCommandListener"
import "NullDemoPaintable"
import "DemoPaintableInterface"
import "GameInfo"
import "GameCanvasInputProcessor"
import "InputProcessor"
import "FormInputProcessor"
import "AndroidUtil"
import "OpenGLImageSpecificFactory"
import "OpenGLThreadUtil"
import "GraphicsStrings"
import "CommonSeps"
import "HighScore"
import "PlayerTypesFactory"
import "HighScoreTextBox"
import "SecondaryThreadPool"
import "SaveHighScoreRunnable"
import "OpenGLFeatureUtil"

public class AllBinaryGameCanvas : RunnableCanvas
{
public:
   BasicColorFactory basicColorFactory;
   BasicColorSetUtil basicSetColorUtil;
   TouchFeatureFactory touchFeatureFactory;
   OpenGLFeatureFactory openGLFeatureFactory;
   TouchButtonFactory touchButtonFactory;
   GameAdStateFactory gameAdStateFactory;
   GameStrings gameStrings;
   GameInputStrings gameInputStrings;
   GameStateFactory gameStateFactory;
   GameTickTimeDelayHelper gameTickTimeDelayHelper;
   GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton;
   GameCanvasRunnable gameRunnable;
   GameCanvasPauseRunnable gamePauseRunnable;
   FormUtil formUtil;
   MyFormUtil myFormUtil;
   MyFontProcessor updateMyFontProcessor;
   MyFontProcessor myFontProcessor;
   Paintable gameSpecificPaintable;
   SensorGameUpdateProcessor sensorGameUpdateProcessor;
   EndGameInfo endGameInfo;
   JObject startIntermissionInterface;
   JObject endLevelIntermissionInterface;
   AllBinaryGameLayerManager gameLayerManager;
   GameState gameState;
   bool gameOver;
   bool initialized;
   TimeDelayHelper gameStateTimeHelper;
   JObject highScoresHelper;
   bool highScoreSubmitted;
   HighScoresPaintable realHighScoresPaintable;
   Paintable highScoresPaintable;
   BasicArrayList localPlayerGameInputList;
   bool isCheating;
   ABHashtable hashtable;
   bool isSingleKeyRepeatableProcessing;
   BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface;
   Paintable touchButtonsPaintable;
   Paintable touchPaintable;
   PlayerGameInput cheatProcessor;
   Processor gameInputProcessor;
   Processor endGameProcessor;
   Processor realEndGameProcessor;
   Processor startIntermissionProcessor;
   Processor realStartIntermissionProcessor;
   Paintable endGamePaintable;
   Paintable endGameStatePaintable;
   Paintable nonBotPaintable;
   Paintable intermissionPaintable;
   InitUpdatePaintable startIntermissionPaintable;
   Processor mainStateProcessor;
   Processor processGameProcessor;
   JObject highScoresFactoryInterface;
   int startLevel;
   BasicMenuInputProcessor mainMenuInputProcessor;
   BasicMenuInputProcessor popupMenuInputProcessor;
   BasicMenuInputProcessor menuInputProcessor;
   ScrollSelectionForm menuForm;
   Paintable formPaintable;
   Paintable openMenuPaintable;
   Paintable menuPaintable;
   BaseTouchInput currentTouchInputFactory;
   ColorFillBasePaintable colorFillPaintable;
   BaseGameStatistics baseGameStatistics;
   PlayerQueue primaryPlayerQueue;
   PlayerQueue secondaryPlayerQueue;
   JString BUILD_GAME;
   GameTypeFactory gameTypeFactory;
   ScreenCapture screenCapture;
   BasicMotionGesturesHandler basicMotionGesturesHandler;
   GameKeyEventHandler gameKeyEventHandler;
   DemoGameBehavior gameBehavior;
   BaseMenuBehavior menuBehavior;
   JObject progressPaintable;
   int fontHeightP;
   JObject gameCanvasStartListener;
   InputProcessor rawGameInputProcessor;
   InputProcessor rawInputProcessor;
   InputProcessor inputProcessor;
   int64 YIELD_SLEEP;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AllBinaryGameCanvasInterface") || !strcmp(jname, "GameCanvasRunnableInterface") || !strcmp(jname, "MenuListener") || !strcmp(jname, "IntermissionCompositeInterface") || !strcmp(jname, "IntermissionEnableListenerInterface") || !strcmp(jname, "PopupMenuInterface") || !strcmp(jname, "DisplayChangeEventListener") || !strcmp(jname, "UpdateMyFontInterface") || !strcmp(jname, "DisplayableInterface") || !strcmp(jname, "RunnableInterface") || !strcmp(jname, "PaintableInterface") || !strcmp(jname, "ItemStateListener") || !strcmp(jname, "GameStateCompositeInterface") || !strcmp(jname, "GameKeyEventSourceInterface") || !strcmp(jname, "EventListenerInterface") || !strcmp(jname, "Runnable") || RunnableCanvas::jimplements(jname);
   }

   void jfields_AllBinaryGameCanvas()
   {
      ColorFillPaintableFactory jtemp1;
    this.basicColorFactory = BasicColorFactory_getInstance();
    this.basicSetColorUtil = BasicColorSetUtil_getInstance();
    this.touchFeatureFactory = TouchFeatureFactory_getInstance();
    this.openGLFeatureFactory = OpenGLFeatureFactory_getInstance();
    this.touchButtonFactory = TouchButtonFactory_getInstance();
    this.gameAdStateFactory = GameAdStateFactory_getInstance();
    this.gameStrings = GameStrings_getInstance();
    this.gameInputStrings = GameInputStrings_getInstance();
    this.gameStateFactory = GameStateFactory_getInstance();
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_getInstance();
    this.gameRunnable = (GameCanvasRunnable { }).jinit_GameCanvasRunnable_1(this);
    this.gamePauseRunnable = (GameCanvasPauseRunnable { }).jinit_GameCanvasPauseRunnable_1(this);
    this.formUtil = FormUtil_getInstance();
    this.myFormUtil = MyFormUtil_getInstance();
    this.updateMyFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    this.gameSpecificPaintable = NullPaintable_getInstance();
    this.sensorGameUpdateProcessor = (SingleSensorGameUpdateProcessor { }).jinit_SingleSensorGameUpdateProcessor_0();
    this.endGameInfo = (EndGameInfo { }).jinit_EndGameInfo_0();
    this.startIntermissionInterface = (Intermission { }).jinit_Intermission_0();
    this.endLevelIntermissionInterface = (Intermission { }).jinit_Intermission_0();
    this.gameLayerManager = AllBinaryGameLayerManager_getNullInstance();
    this.gameState = this.gameStateFactory.NO_GAME_STATE;
    this.gameStateTimeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(0);
    this.realHighScoresPaintable = (HighScoresPaintable { }).jinit_HighScoresPaintable_0();
    this.highScoresPaintable = NullPaintable_getInstance();
    this.localPlayerGameInputList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.hashtable = this.stdUtil.NULL_TABLE;
    this.gameInitializationInterfaceFactoryInterface = (BasicBuildGameInitializerFactory_jclinit(), BasicBuildGameInitializerFactory_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY);
    this.touchButtonsPaintable = NullPaintable_getInstance();
    this.touchPaintable = NullPaintable_getInstance();
    this.cheatProcessor = NoPlayerGameInput_getInstance();
    this.gameInputProcessor = Processor_getInstance();
    this.endGameProcessor = Processor_getInstance();
    this.realEndGameProcessor = Processor_getInstance();
    this.startIntermissionProcessor = Processor_getInstance();
    this.realStartIntermissionProcessor = Processor_getInstance();
    this.endGamePaintable = NullPaintable_getInstance();
    this.endGameStatePaintable = NullPaintable_getInstance();
    this.nonBotPaintable = NullPaintable_getInstance();
    this.intermissionPaintable = NullPaintable_getInstance();
    this.startIntermissionPaintable = NullInitUpdatePaintable_getInstance();
    this.mainStateProcessor = Processor_getInstance();
    this.processGameProcessor = Processor_getInstance();
    this.mainMenuInputProcessor = NoMenuInputProcessor_getInstance();
    this.popupMenuInputProcessor = NoMenuInputProcessor_getInstance();
    this.menuInputProcessor = NoMenuInputProcessor_getInstance();
    this.menuForm = ScrollSelectionForm_getNullScrollSelectionForm();
    this.formPaintable = NullPaintable_getInstance();
    this.openMenuPaintable = NullPaintable_getInstance();
    this.menuPaintable = NullPaintable_getInstance();
    this.currentTouchInputFactory = NoButtonsTouchInputFactory_getInstance();
    jtemp1 = ColorFillPaintableFactory_getInstance();
    this.colorFillPaintable = jtemp1.getInstance2(this.basicColorFactory.BLACK, true);
    this.baseGameStatistics = GameStatisticsFactory_getInstance();
    this.primaryPlayerQueue = PrimaryPlayerQueueFactory_getInstance();
    this.secondaryPlayerQueue = SecondaryPlayerQueueFactory_getInstance();
    this.BUILD_GAME = JR_lit("buildGame");
    this.gameTypeFactory = GameTypeFactory_getInstance();
    this.screenCapture = ScreenCaptureFactory_getInstance();
    this.basicMotionGesturesHandler = BasicMotionGesturesHandler_getInstance();
    this.gameKeyEventHandler = GameKeyEventHandler_getInstance();
    this.progressPaintable = ProgressCanvasFactory_getLazyInstance();
    this.gameCanvasStartListener = (NullDemoPaintable_jclinit(), NullDemoPaintable_NULL_DEMO_PAINTABLE);
    this.rawGameInputProcessor = (GameCanvasInputProcessor { }).jinit_GameCanvasInputProcessor_1(this);
    this.rawInputProcessor = (FormInputProcessor { }).jinit_FormInputProcessor_1(this);
    this.inputProcessor = this.getRawGameInputProcessor();
    this.YIELD_SLEEP = 100LL;
   }
   AllBinaryGameCanvas jinit_AllBinaryGameCanvas_5(JObject commandListener, AllBinaryGameLayerManager gameLayerManager, JObject highScoresFactoryInterface, BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface, bool buffered)
   {
      CanvasStrings jtemp2;
      GameInfo jtemp3;
      GameInfo jtemp4;
      DisplayChangeEventHandler jtemp5;
      {
        jtemp2 = CanvasStrings_getInstance();
        jinit_RunnableCanvas_3(commandListener, jtemp2.EMPTY_CHILD_NAME_LIST, true);
        jfields_AllBinaryGameCanvas();
        this.highScoresHelper = ((JObject)((void * (*)(void *))JR_method(highScoresFactoryInterface, "createHighScoresHelper"))(highScoresFactoryInterface));
        this.gameInitializationInterfaceFactoryInterface = gameInitializationInterfaceFactoryInterface;
        this.init(gameLayerManager, buffered);
        this.highScoresFactoryInterface = highScoresFactoryInterface;
        jtemp3 = this.gameLayerManager.getGameInfo();
        jtemp4 = this.gameLayerManager.getGameInfo();
        if (jtemp3.getGameType() == this.gameTypeFactory.BOT || jtemp4.getGameType() == this.gameTypeFactory.NONE) {
            this.gameBehavior = DemoGameBehavior_getInstance();
            this.menuBehavior = BaseMenuBehavior_getInstance();
        } else {
            this.gameBehavior = BaseGameBehavior_getInstance();
            this.menuBehavior = this.getInGameMenuBehavior();
        }
        this.initPopupMenu();
        this.initMenu();
        this.initSpecialPaint();
        jtemp5 = DisplayChangeEventHandler_getInstance();
        jtemp5.addListenerInterface(this);
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Font font;
            Rectangle popupMenuRectangle;
            BasicPopupMenuPaintable basicPopupMenuPaintable;
            font = graphics.getFont_0();
            jtemp11 = (StringMaker { }).jinit_StringMaker_0();
            jtemp10 = jtemp11.append(this.commonStrings.START);
            jtemp9 = jtemp10.append(this.canvasStrings.FD_WIDTH);
            jtemp8 = jtemp9.appendint(MyFontProcessor_defaultCharWidth(font));
            jtemp7 = jtemp8.append(this.canvasStrings.FD_HEIGHT);
            jtemp6 = jtemp7.appendint(font.getHeight_0());
            this.logUtil.putF(jtemp6.toString(), this, this.canvasStrings.UPDATE_MEASUREMENT);
            this.fontHeightP = font.getHeight_0();
            this.myFormUtil.updateMeasurement(graphics);
            popupMenuRectangle = this.myFormUtil.getPopupMenuRectangle();
            basicPopupMenuPaintable = (((BasicPopupMenuPaintable)(this.getOpenMenuPaintable())));
            basicPopupMenuPaintable.init(popupMenuRectangle);
            if (this.getPopupMenuInputProcessor() != NoMenuInputProcessor_getInstance()) {
                PopupMenuInputProcessor popupMenuInputProcessor;
                popupMenuInputProcessor = (((PopupMenuInputProcessor)(this.getPopupMenuInputProcessor())));
                popupMenuInputProcessor.init(popupMenuRectangle);
            }
            this.myFontProcessor = MyFontProcessor_getInstance();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual BaseMenuBehavior getInGameMenuBehavior()
   {
        return InGameMenuBehavior_getInstance();
   }
   virtual void setCurrentThread()
   {
        if (J2MEUtil_isHTML()) {
            RunnableCanvas::setCurrentThreadFake();
        } else {
            RunnableCanvas::setCurrentThread();
        }
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp12;
        jtemp12 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp12.PERFORMANCE_MESSAGE, this);
   }
   virtual void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
   {
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      DisplayInfoSingleton jtemp16;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            jtemp16 = DisplayInfoSingleton_getInstance();
            jtemp15 = (StringMaker { }).jinit_StringMaker_0();
            jtemp14 = jtemp15.append(this.commonStrings.START);
            jtemp13 = jtemp14.append(jtemp16.toString());
            this.logUtil.putF(jtemp13.toString(), this, this.canvasStrings.UPDATE_MEASUREMENT);
            this.myFontProcessor = this.updateMyFontProcessor;
            this.menuBehavior.onDisplayChangeEvent(this, displayChangeEvent);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void updateMenuFromEvent(DisplayChangeEvent displayChangeEvent)
   {
      FormTypeFactory jtemp17;
        FormType formType;
        Rectangle rectangle;
        jtemp17 = FormTypeFactory_getInstance();
        formType = jtemp17.getFormType();
        rectangle = this.formUtil.createFormRectangle();
        this.menuForm.init(rectangle, formType);
        if (this.currentTouchInputFactory != NoButtonsTouchInputFactory_getInstance()) {
            this.touchButtonFactory.toggle(this.isPaused(), this.currentTouchInputFactory.getList());
        }
        this.myFontProcessor = this.updateMyFontProcessor;
   }
   virtual void processSleep()
   {
        RunnableCanvas::processSleep();
        if (AllBinaryMediaManager_update()) {
            if (!this.primaryPlayerQueue.process()) {
                this.secondaryPlayerQueue.process();
            }
        }
        if (this.menuInputProcessor.processInputList() != -1) {
            this.runnableCanvasRefreshHelper.process();
        }
   }
   virtual void initPopupMenu()
   {
        if (this.popupMenuInputProcessor == NoMenuInputProcessor_getInstance()) {
            Features features;
            Rectangle popupMenuRectangle;
            features = Features_getInstance();
            popupMenuRectangle = this.myFormUtil.getPopupMenuRectangle();
            if (features.isFeature(this.touchFeatureFactory.TOUCH_ENABLED)) {
                this.setOpenMenuPaintable((BasicPopupMenuPaintable { }).jinit_BasicPopupMenuPaintable_3(popupMenuRectangle, this.gameLayerManager.getBackgroundBasicColor(), this.gameLayerManager.getForegroundBasicColor()));
                this.setPopupMenuInputProcessor((PopupMenuInputProcessor { }).jinit_PopupMenuInputProcessor_4((BasicArrayListD { }).jinit_BasicArrayListD_0(), -1, this, popupMenuRectangle));
            }
        } else {
        }
   }
   virtual void initMenu()
   {
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            this.menuBehavior.initMenu(this);
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("initMenu"), e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual void initMenu2()
   {
      FormTypeFactory jtemp18;
      StringUtil jtemp19;
        FormType formType;
        GameLimitedCommandTextItemArrayFactory gameLimitedCommandTextItemArrayFactory;
        CommandTextItemArrayFactory commandTextItemArrayFactory;
        ABCustomItem * items;
        Rectangle rectangle;
        ScrollSelectionForm scrollSelectionForm;
        Features features;
        this.closeMenu();
        jtemp18 = FormTypeFactory_getInstance();
        formType = jtemp18.getFormType();
        gameLimitedCommandTextItemArrayFactory = GameLimitedCommandTextItemArrayFactory_getInstance();
        commandTextItemArrayFactory = gameLimitedCommandTextItemArrayFactory.getCommandTextItemArrayFactory();
        items = (void *)(commandTextItemArrayFactory.getInstance3(this.getCommandStack(), this.gameLayerManager.getBackgroundBasicColor(), this.gameLayerManager.getForegroundBasicColor()));
        rectangle = this.formUtil.createFormRectangle();
        jtemp19 = StringUtil_getInstance();
        this.setMenuForm(CommandCurrentSelectionFormFactory_getInstance8(jtemp19.EMPTY_STRING, (void *)(items), rectangle, formType, 25, false, this.gameLayerManager.getBackgroundBasicColor(), this.gameLayerManager.getForegroundBasicColor()));
        scrollSelectionForm = this.getMenuForm();
        features = Features_getInstance();
        if (features.isFeature(this.touchFeatureFactory.TOUCH_ENABLED)) {
            this.mainMenuInputProcessor = (PopupCommandFormInputProcessor { }).jinit_PopupCommandFormInputProcessor_5((BasicArrayListD { }).jinit_BasicArrayListD_0(), -1, this, scrollSelectionForm, ((PopupMenuInputProcessor)(this.getPopupMenuInputProcessor())));
        } else {
        }
        this.setMenuInputProcessor(this.getPopupMenuInputProcessor());
        if (scrollSelectionForm != ScrollSelectionFormNoneFactory_getInstance()) {
            this.setFormPaintable((FormPaintable { }).jinit_FormPaintable_1(scrollSelectionForm));
        } else {
        }
        this.closeMenu();
   }
   virtual void updateMenu()
   {
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            this.menuBehavior.updateMenu(this);
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("initMenu"), e);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual void updateMenu2()
   {
      FormTypeFactory jtemp20;
        ScrollSelectionForm scrollSelectionForm;
        GameLimitedCommandTextItemArrayFactory gameLimitedCommandTextItemArrayFactory;
        CommandTextItemArrayFactory commandTextItemArrayFactory;
        ABCustomItem * items;
        int size;
        FormType formType;
        Rectangle rectangle;
        scrollSelectionForm = this.getMenuForm();
        scrollSelectionForm.deleteAll();
        gameLimitedCommandTextItemArrayFactory = GameLimitedCommandTextItemArrayFactory_getInstance();
        commandTextItemArrayFactory = gameLimitedCommandTextItemArrayFactory.getCommandTextItemArrayFactory();
        items = (void *)(commandTextItemArrayFactory.getInstance3(this.getCommandStack(), this.gameLayerManager.getBackgroundBasicColor(), this.gameLayerManager.getForegroundBasicColor()));
        size = JR_len(items);
        { int index; for (index = 0; index < size; index++) {
            scrollSelectionForm.append(items[JR_index((void *)(items), index)]);
        } }
        jtemp20 = FormTypeFactory_getInstance();
        formType = jtemp20.getFormType();
        rectangle = this.formUtil.createFormRectangle();
        scrollSelectionForm.init(rectangle, formType);
   }
   virtual void pause()
   {
      BasicArrayListUtil jtemp21;
        this.gameBehavior.pause(this);
        this.closeMenu();
        RunnableCanvas::pause();
        jtemp21 = BasicArrayListUtil_getInstance();
        this.touchButtonFactory.toggle(this.isPaused(), jtemp21.getImmutableInstance());
        this.tsUtil.gc();
   }
   virtual void unPause()
   {
      BasicArrayListUtil jtemp22;
        this.logUtil.putF(this.commonStrings.START, this, this.gameStrings.UNPAUSE);
        this.closeMenu();
        this.tsUtil.gc();
        RunnableCanvas::unPause();
        jtemp22 = BasicArrayListUtil_getInstance();
        this.touchButtonFactory.toggle(this.isPaused(), jtemp22.getImmutableInstance());
        this.gameBehavior.unPause(this);
   }
   virtual bool isPausable()
   {
      CurrentDisplayableFactory jtemp23;
        jtemp23 = CurrentDisplayableFactory_getInstance();
        if (jtemp23.getUsedRunnable() == NullWaitGameRunnable_getInstance()) {
            return true;
        } else {
            return false;
        }
   }
   virtual void popupMenu()
   {
        this.menuBehavior.popupMenu(this);
   }
   virtual void popupMenu2()
   {
        this.primaryPlayerQueue.add(SelectSound_getInstance());
        this.setMenuPaintable(this.getFormPaintable());
        this.setMenuInputProcessor(this.mainMenuInputProcessor);
        this.basicMotionGesturesHandler.addListenerInterface(this.mainMenuInputProcessor);
        this.gameKeyEventHandler.addListener(this.mainMenuInputProcessor);
   }
   virtual void toggleMenu()
   {
        this.logUtil.putF(this.commonStrings.START, this, this.gameStrings.TOGGLE_MENU);
        if (this.getMenuPaintable() == this.getOpenMenuPaintable()) {
            this.pause();
            this.updateMenu();
            this.popupMenu();
        } else if (this.getMenuPaintable() == this.getFormPaintable()) {
            this.primaryPlayerQueue.add(SelectSound_getInstance());
            this.unPause();
        }
   }
   virtual void closeMenu()
   {
        this.menuBehavior.closeMenu(this);
   }
   virtual void closeMenu2()
   {
        this.setMenuPaintable(this.getOpenMenuPaintable());
        this.basicMotionGesturesHandler.removeListener(this.mainMenuInputProcessor);
        this.gameKeyEventHandler.removeListener(this.mainMenuInputProcessor);
        this.setMenuInputProcessor(this.getPopupMenuInputProcessor());
   }
   virtual void open()
   {
        this.basicMotionGesturesHandler.addListenerInterface(this.menuInputProcessor);
        this.gameKeyEventHandler.addListener(this.menuInputProcessor);
   }
   virtual void close()
   {
        this.basicMotionGesturesHandler.removeListener(this.menuInputProcessor);
        this.gameKeyEventHandler.removeListener(this.menuInputProcessor);
        this.primaryPlayerQueue.clear();
        this.secondaryPlayerQueue.clear();
   }
   virtual void processorInit()
   {
        this.setMainStateProcessor(Processor_getInstance());
        this.setProcessGameProcessorInit();
   }
   virtual void setProcessGameProcessorInit()
   {
        this.setProcessGameProcessor((GameProcessor { }).jinit_GameProcessor_1(this));
   }
   virtual void initSpecialPaint()
   {
        this.menuBehavior.initSpecialPaint(this);
   }
   void init(AllBinaryGameLayerManager gameLayerManager, bool buffered)
   {
      GameFeatureFactory jtemp24;
      JObject jtemp25;
        Features features;
        this.gameStateTimeHelper.setStartTimeTNT();
        this.setHighScoreSubmitted(false);
        this.setLayerManager(gameLayerManager);
        if (!buffered) {
            JString BUFF_MESSAGE;
            BUFF_MESSAGE = JR_lit("XXX Not Buffering Causes Concurrency Issues XXX");
            this.logUtil.putF(BUFF_MESSAGE, this, this.commonStrings.CONSTRUCTOR);
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Buffering is disabled")));
        }
        this.setGameInputProcessor(Processor_getInstance());
        features = Features_getInstance();
        jtemp24 = GameFeatureFactory_getInstance();
        if (features.isFeature(jtemp24.CHEATING)) {
            this.isCheating = 1;
            this.cheatProcessor = (CheatGameInputProcessor { }).jinit_CheatGameInputProcessor_1(this);
            this.gameKeyEventHandler.addListener(this.cheatProcessor);
        } else {
            this.isCheating = 0;
            this.cheatProcessor = NoPlayerGameInput_getInstance();
        }
        this.realEndGameProcessor = (EndGameProcessor { }).jinit_EndGameProcessor_1(this);
        this.setEndGameProcessor(Processor_getInstance());
        this.realStartIntermissionProcessor = (StartIntermissionProcessor { }).jinit_StartIntermissionProcessor_1(this);
        this.startIntermissionProcessor = Processor_getInstance();
        this.setEndGameStatePaintable((EndGamePaintable { }).jinit_EndGamePaintable_1(this));
        this.setEndGamePaintable(NullPaintable_getInstance());
        this.setIntermissionPaintable(NullPaintable_getInstance());
        jtemp25 = this.getStartIntermissionInterface();
        ((void (*)(void *, void *))JR_method(jtemp25, "setListener"))(jtemp25, this);
   }
   virtual void notifyIntermission(bool enable)
   {
        if (enable) {
            this.startIntermissionProcessor = this.realStartIntermissionProcessor;
        } else {
            this.startIntermissionProcessor = Processor_getInstance();
        }
        if (enable) {
            this.setIntermissionPaintable(this.getStartIntermissionPaintable());
        } else {
            this.setIntermissionPaintable(NullPaintable_getInstance());
        }
   }
   virtual void mediaInit()
   {
        ForcedLogUtil_log(this.commonStrings.NOT_IMPLEMENTED, this);
   }
   virtual void initConfigurable(JObject abeClientInformation)
   {
      GameInitializationUtil jtemp26;
      StringMaker jtemp27;
      StringMaker jtemp28;
      StringMaker jtemp29;
        ProgressCanvas progressCanvas;
        GameFeatureFactory gameFeatureFactory;
        ChangedGameFeatureListener changedGameFeatureListener;
        SensorFeatureFactory sensorFeatureFactory;
        ResourceLoadingLevelFactory resourceLoadingLevelFactory;
        progressCanvas = ProgressCanvasFactory_getInstance();
        progressCanvas.addNormalPortion(50, JR_lit("Setting Configurables"));
        jtemp26 = GameInitializationUtil_getInstance();
        jtemp26.initGame(abeClientInformation, this, this.gameInitializationInterfaceFactoryInterface);
        gameFeatureFactory = GameFeatureFactory_getInstance();
        changedGameFeatureListener = ChangedGameFeatureListener_getInstance();
        if (changedGameFeatureListener.isChangedFeature(gameFeatureFactory.SOUND)) {
            Features features;
            features = Features_getInstance();
            jtemp29 = (StringMaker { }).jinit_StringMaker_0();
            jtemp28 = jtemp29.append(JR_lit("Sound Changing To: "));
            jtemp27 = jtemp28.appendboolean(features.isFeature(gameFeatureFactory.SOUND));
            this.logUtil.putF(jtemp27.toString(), this, JR_lit("initConfigurable"));
            this.mediaInit();
            changedGameFeatureListener.remove(gameFeatureFactory.SOUND);
        }
        sensorFeatureFactory = SensorFeatureFactory_getInstance();
        if (changedGameFeatureListener.isChangedFeature(sensorFeatureFactory.ORIENTATION_SENSORS) || changedGameFeatureListener.isChangedFeature(sensorFeatureFactory.NO_ORIENTATION) || changedGameFeatureListener.isChangedFeature(sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS)) {
            changedGameFeatureListener.remove(sensorFeatureFactory.NO_ORIENTATION);
            changedGameFeatureListener.remove(sensorFeatureFactory.ORIENTATION_SENSORS);
            changedGameFeatureListener.remove(sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS);
        }
        resourceLoadingLevelFactory = ResourceLoadingLevelFactory_getInstance();
        this.loadResourceLoadingLevel(resourceLoadingLevelFactory.LOAD_GAME);
   }
   virtual void initApp(JObject abeClientInformation)
   {
        this.initConfigurable(abeClientInformation);
        this.processorInit();
        this.sensorGameUpdateProcessor.process(this.gameLayerManager);
        this.sensorGameUpdateProcessor.sendNotifications(this.gameLayerManager);
        this.initTouch();
   }
   virtual void initTouch()
   {
      GameInitializationUtil jtemp30;
      GameInitializedEventHandler jtemp31;
        GameInitializedEvent gameInitializedEvent;
        ResourceLoadingLevelFactory resourceLoadingLevelFactory;
        jtemp30 = GameInitializationUtil_getInstance();
        gameInitializedEvent = jtemp30.EVENT;
        resourceLoadingLevelFactory = ResourceLoadingLevelFactory_getInstance();
        gameInitializedEvent.setResourceLoadingLevel(resourceLoadingLevelFactory.LOAD_TOUCH);
        jtemp31 = GameInitializedEventHandler_getInstance();
        jtemp31.fireEvent(gameInitializedEvent);
        this.touchButtonFactory.defaultList();
        this.updateTouch();
        this.postInitTouch();
   }
   virtual void updateCurrentTouchInputFactory(BaseTouchInput nextTouchInput)
   {
        if (nextTouchInput != this.currentTouchInputFactory) {
            this.currentTouchInputFactory = nextTouchInput;
            PreLogUtil_put(this.currentTouchInputFactory.toString(), this, this.gameInputStrings.UDPATE_CURRENT_TOUCH_INPUT_FACTORY);
            this.touchButtonFactory.toggle(this.isPaused(), this.currentTouchInputFactory.getList());
        }
   }
   virtual void updateTouch()
   {
        this.gameBehavior.updateTouch(this);
   }
   virtual void updateTouch2()
   {
      GameInfo jtemp32;
        Features features;
        features = Features_getInstance();
        if (features.isFeature(this.touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
            jtemp32 = this.gameLayerManager.getGameInfo();
            if (jtemp32.getCurrentLevel() - this.getStartLevel() == 1) {
                this.setTouchPaintableP(NullPaintable_getInstance());
            }
        }
   }
   virtual void postInitTouch()
   {
        this.setTouchButtonsPaintable(TouchButtonsPaintableFactory_getInstance1(this.gameLayerManager.getForegroundBasicColor()));
        this.updateScreenButtonPaintable();
   }
   virtual void initCommands(JObject cmdListener)
   {
        this.removeAllCommands();
        this.addCommands();
        this.setCommandListener_1_CommandListener(cmdListener);
   }
   virtual void addCommands()
   {
      GenericOperatingSystem jtemp33;
      OperatingSystemFactory jtemp34;
      TouchScreenFactory jtemp35;
      InGameFeatures jtemp36;
        GameCommandsFactory gameCommandsFactory;
        MyCommandsFactory myCommandsFactory;
        bool isOverScan;
        gameCommandsFactory = GameCommandsFactory_getInstance();
        myCommandsFactory = MyCommandsFactory_getInstance();
        if (DebugFactory_getInstance() != NoDebug_getInstance()) {
            this.addCommand_1_Command(gameCommandsFactory.START_TRACE);
        }
        this.addCommand_1_Command(gameCommandsFactory.RESTART_COMMAND);
        this.addCommand_1_Command(myCommandsFactory.PAUSE_COMMAND);
        this.addCommand_1_Command(gameCommandsFactory.QUIT_COMMAND);
        jtemp34 = OperatingSystemFactory_getInstance();
        jtemp33 = jtemp34.getOperatingSystemInstance();
        isOverScan = jtemp33.isOverScan();
        if (J2MEUtil_isHTML()) {
        } else if ((SWTUtil_jclinit(), SWTUtil_isSWT)) {
        } else if (!isOverScan) {
            jtemp35 = TouchScreenFactory_getInstance();
            jtemp36 = (InGameFeatures { }).jinit_InGameFeatures_0();
            if (jtemp35.isTouch() && jtemp36.isAny()) {
                this.addCommand_1_Command((InGameOptionsForm_jclinit(), InGameOptionsForm_DISPLAY));
            }
            this.addCommand_1_Command(gameCommandsFactory.SAVE);
            this.addCommand_1_Command(gameCommandsFactory.DISPLAY_LOAD_FORM);
        }
   }
   virtual void itemStateChanged_1_LcduiItem(LcduiItem item)
   {
      StringMaker jtemp37;
      StringMaker jtemp38;
      StringMaker jtemp39;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            JString itemLabel;
            itemLabel = item.getLabel_0();
            jtemp39 = (StringMaker { }).jinit_StringMaker_0();
            jtemp38 = jtemp39.append(this.commonLabels.ITEM_LABEL);
            jtemp37 = jtemp38.append(itemLabel);
            this.logUtil.putF(jtemp37.toString(), this, JR_lit("itemStateChanged"));
            if (JR_isA(item, class(ChoiceGroup))) {
                GameFeatureUtil gameFeatureUtil;
                gameFeatureUtil = GameFeatureUtil_getInstance();
                if (gameFeatureUtil.isExclusive(itemLabel)) {
                    gameFeatureUtil.updateExclusiveForChoiceGroup(((ChoiceGroup)(item)));
                } else {
                    gameFeatureUtil.updateMultiple(((ChoiceGroup)(item)));
                }
            }
            this.sensorGameUpdateProcessor.process(this.gameLayerManager);
            this.updateTouch();
            this.updateScreenButtonPaintable();
            this.sensorGameUpdateProcessor.sendNotifications(this.gameLayerManager);
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("itemStateChanged"), e);
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual void updateScreenButtonPaintable()
   {
        this.gameBehavior.updateScreenButtonPaintable(this);
   }
   virtual void updateScreenButtonPaintable2()
   {
      GameInfo jtemp40;
        Features features;
        features = Features_getInstance();
        if (features.isFeature(this.touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
            this.setTouchPaintableP(this.getTouchButtonsPaintable());
            jtemp40 = this.gameLayerManager.getGameInfo();
            this.setStartLevel(jtemp40.getCurrentLevel());
        } else if (features.isFeature(this.touchFeatureFactory.SHOW_SCREEN_BUTTONS)) {
            this.setTouchPaintableP(this.getTouchButtonsPaintable());
        } else if (features.isFeature(this.touchFeatureFactory.HIDE_SCREEN_BUTTONS)) {
            this.setTouchPaintableP(NullPaintable_getInstance());
        } else {
            this.setTouchPaintableP(NullPaintable_getInstance());
        }
   }
   virtual AllBinaryGameLayerManager getLayerManager()
   {
        return this.gameLayerManager;
   }
   virtual void setLayerManager(AllBinaryGameLayerManager layerManager)
   {
        this.gameLayerManager = layerManager;
   }
   virtual bool isGameOver()
   {
        return this.gameOver;
   }
   virtual void setGameOver(bool gameOver)
   {
        this.gameOver = gameOver;
   }
   virtual void processGameOver()
   {
        PreLogUtil_put(this.commonStrings.START, this, this.gameStrings.SET_GAME_OVER);
        this.setGameOver(true);
        this.removePauseCommand();
        this.setGameState(this.gameStateFactory.SHOW_END_RESULT_GAME_STATE);
        this.setEndGamePaintable(this.getEndGameStatePaintable());
   }
   virtual bool isHighScoreSubmitted()
   {
        return this.highScoreSubmitted;
   }
   virtual void setHighScoreSubmitted(bool highScoreSubmitted)
   {
      StringMaker jtemp41;
      StringMaker jtemp42;
      StringMaker jtemp43;
        this.highScoreSubmitted = highScoreSubmitted;
        if (highScoreSubmitted) {
            ((void (*)(void *, void *))JR_method(this.highScoresHelper, "setSelectedHighScores"))(this.highScoresHelper, NullHighScoresSingletonFactory_getInstance());
        }
        jtemp43 = (StringMaker { }).jinit_StringMaker_0();
        jtemp42 = jtemp43.append(JR_lit("isHighScoreSubmitted: "));
        jtemp41 = jtemp42.appendboolean(highScoreSubmitted);
        this.logUtil.putF(jtemp41.toString(), this, JR_lit("setHighScoreSubmitted"));
   }
   virtual GameState getGameState()
   {
        return this.gameState;
   }
   virtual void setGameState(GameState gameState)
   {
      StringMaker jtemp44;
      StringMaker jtemp45;
      StringMaker jtemp46;
        jtemp46 = (StringMaker { }).jinit_StringMaker_0();
        jtemp45 = jtemp46.append(this.gameStrings.GAME_STATE);
        jtemp44 = jtemp45.append(this.stringUtil.toString1(gameState));
        this.logUtil.putF(jtemp44.toString(), this, this.gameStrings.SET_GAME_STATE);
        this.gameState = gameState;
        this.gameStateTimeHelper.setStartTimeTNT();
        this.updateEndGameProcessor();
        this.updateGameKeyEventProcessor();
        this.gameBehavior.setGameState(this);
   }
   virtual void updateGameState()
   {
      GameInfo jtemp47;
        GameAdState gameAdState;
        gameAdState = this.gameAdStateFactory.getCurrentInstance();
        jtemp47 = this.gameLayerManager.getGameInfo();
        gameAdState.processAdState(this.gameState, jtemp47.getGameType());
        if (this.gameState != this.gameStateFactory.PLAYING_GAME_STATE) {
            gameAdState.processPageAdState();
        }
   }
   void updateGameKeyEventProcessor()
   {
        if (this.getGameState() != this.gameStateFactory.PLAYING_GAME_STATE || this.isCheating) {
        } else {
        }
   }
   virtual void removeAllGameKeyInputListenersOnBuild()
   {
        this.removeAllGameKeyInputListeners();
   }
   virtual void removeAllGameKeyInputListeners()
   {
        this.gameBehavior.removeAllGameKeyInputListeners(this);
   }
   virtual void removeAllGameKeyInputListeners2()
   {
        this.logUtil.putF(JR_lit("Remove PlayerInput Listeners"), this, JR_lit("removeAllGameKeyInputListeners"));
        { int index; for (index = this.localPlayerGameInputList.size() - 1; index >= 0; index--) {
            PlayerGameInput playerGameInput;
            playerGameInput = ((PlayerGameInput)(this.localPlayerGameInputList.get_(index)));
            this.removeKeyInputListener(playerGameInput);
            playerGameInput.removeNonAIInputGameKeyEvents();
        } }
   }
   virtual void removeKeyInputListener(PlayerGameInput playerGameInput)
   {
        this.gameKeyEventHandler.removeListener(playerGameInput);
   }
   virtual void updateEndGameProcessor()
   {
        this.gameBehavior.updateEndGameProcessor(this);
   }
   virtual void updateEndGameProcessor2()
   {
        if (this.getGameState() == this.gameStateFactory.SHOW_END_RESULT_GAME_STATE || this.getGameState() == this.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE) {
            this.setEndGameProcessor(this.realEndGameProcessor);
        } else {
            this.setEndGameProcessor(Processor_getInstance());
        }
   }
   virtual void buildGameInit(bool isPortion)
   {
   }
   virtual void cleanupGame()
   {
      GameLevelDisplayChangeEventListenersFactory jtemp48;
        ProgressCanvas progressCanvas;
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CLEANUP);
        progressCanvas = ProgressCanvasFactory_getInstance();
        progressCanvas.addNormalPortion(10, JR_lit("Cleaning Up"));
        this.primaryPlayerQueue.clear();
        this.secondaryPlayerQueue.clear();
        jtemp48 = GameLevelDisplayChangeEventListenersFactory_getInstance();
        jtemp48.clear();
   }
   virtual void loadResourceLoadingLevel(ResourceLoadingLevel resourceLoadingLevel)
   {
      GameInitializationUtil jtemp49;
      GameInitializedEventHandler jtemp50;
        GameInitializedEvent gameInitializedEvent;
        jtemp49 = GameInitializationUtil_getInstance();
        gameInitializedEvent = jtemp49.EVENT;
        gameInitializedEvent.setResourceLoadingLevel(resourceLoadingLevel);
        jtemp50 = GameInitializedEventHandler_getInstance();
        jtemp50.fireEvent(gameInitializedEvent);
   }
   virtual void loadResources(int level)
   {
      GameInitializationUtil jtemp51;
      GameInitializedEventHandler jtemp52;
        GameInitializedEvent gameInitializedEvent;
        jtemp51 = GameInitializationUtil_getInstance();
        gameInitializedEvent = jtemp51.EVENT;
        gameInitializedEvent.setLevel(level);
        jtemp52 = GameInitializedEventHandler_getInstance();
        jtemp52.fireEvent(gameInitializedEvent);
   }
   virtual void updateColor()
   {
   }
   virtual void buildGame(int portion)
   {
      EndGameInfo jtemp53;
      AllBinaryGameLayerManager jtemp54;
      InputFeatureFactory jtemp55;
      InitUpdatePaintable jtemp56;
      MainFeatureFactory jtemp57;
        ProgressCanvas progressCanvas;
        Features features;
        this.screenCapture.endRecording();
        this.screenCapture.startRecording();
        progressCanvas = ProgressCanvasFactory_getInstance();
        features = Features_getInstance();
        progressCanvas.addNormalPortion(portion, JR_lit("Generic Build"));
        this.removeAllGameKeyInputListenersOnBuild();
        this.updateTouch();
        progressCanvas.addNormalPortion(portion, JR_lit("High Scores"));
        ((void (*)(void *, void *, void *))JR_method(this.highScoresFactoryInterface, "fetchHighScores"))(this.highScoresFactoryInterface, this.gameLayerManager.getGameInfo(), this.highScoresHelper);
        this.setHighScoresPaintable(NullPaintable_getInstance());
        progressCanvas.addNormalPortion(portion, JR_lit("Finishing."));
        jtemp54 = this.getLayerManager();
        jtemp53 = this.getEndGameInfoP();
        jtemp53.update(jtemp54.getGameInfo(), this);
        jtemp55 = InputFeatureFactory_getInstance();
        this.isSingleKeyRepeatableProcessing = features.isFeature(jtemp55.SINGLE_KEY_REPEAT_PRESS);
        this.setGameOver(false);
        progressCanvas.addNormalPortion(portion, JR_lit("Finishing.."));
        this.updateColor();
        jtemp56 = this.getStartIntermissionPaintable();
        jtemp56.update();
        if (!this.isRunningInAnotherThread()) {
            return;
        }
        progressCanvas.addNormalPortion(portion, JR_lit("Finishing..."));
        if (this.isMainCanvas() || !this.isInitialized()) {
            jtemp57 = MainFeatureFactory_getInstance();
            if (features.isFeature(jtemp57.LOAD_ONDEMAND)) {
                if (this.getCustomCommandListener() != null) {
                    progressCanvas.end();
                }
            } else {
                progressCanvas.end();
            }
            this.setInitialized(true);
        }
        if (this.getCustomCommandListener() == (NullCommandListener_jclinit(), NullCommandListener_NULL_COMMAND_LISTENER)) {
            this.logUtil.putF(JR_lit("Show Game Paintable in DemoCanvas Thread"), this, this.BUILD_GAME);
            ((void (*)(void *))JR_method(this.gameCanvasStartListener, "showGamePaintable"))(this.gameCanvasStartListener);
        } else {
            this.logUtil.putF(JR_lit("No GameCanvasStartListener"), this, this.BUILD_GAME);
        }
        this.colorFillPaintable.setBasicColorP(this.gameLayerManager.getBackgroundBasicColor());
        this.gameBehavior.buildGame(this);
   }
   virtual void buildGame2()
   {
      StringMaker jtemp58;
      StringMaker jtemp59;
      StringMaker jtemp60;
      StringMaker jtemp61;
      StringMaker jtemp62;
      StringMaker jtemp63;
        PlayerGameInput playerGameInput;
        jtemp60 = (StringMaker { }).jinit_StringMaker_0();
        jtemp59 = jtemp60.append(this.gameInputStrings.ENABLE_PLAYER_GAME_INPUTS);
        jtemp58 = jtemp59.appendint(this.localPlayerGameInputList.size());
        PreLogUtil_put(jtemp58.toString(), this, this.BUILD_GAME);
        playerGameInput = null;
        { int index; for (index = this.localPlayerGameInputList.size() - 1; index >= 0; index--) {
            playerGameInput = ((PlayerGameInput)(this.localPlayerGameInputList.get_(index)));
            jtemp63 = (StringMaker { }).jinit_StringMaker_0();
            jtemp62 = jtemp63.append(this.gameInputStrings.ENABLE_PLAYER_GAME_INPUT);
            jtemp61 = jtemp62.append(playerGameInput.toString());
            PreLogUtil_put(jtemp61.toString(), this, this.BUILD_GAME);
            playerGameInput.removeNonAIInputGameKeyEvents();
            this.addKeyInputListener(playerGameInput);
        } }
   }
   virtual void addKeyInputListener(PlayerGameInput playerGameInput)
   {
      GameKeyEventHandler jtemp64;
        jtemp64 = GameKeyEventHandler_getInstance();
        jtemp64.addListenerForPlayer(playerGameInput, playerGameInput.getPlayerInputId());
   }
   virtual void setGameCanvasStartListener(JObject gameCanvasStartListener)
   {
        this.gameCanvasStartListener = gameCanvasStartListener;
   }
   virtual void loadState()
   {
      Integer jtemp65;
        ABHashtable hashtable;
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.LOAD);
        hashtable = this.getLoadStateHashtable();
        if (hashtable != null && hashtable.size() > 0) {
            JString levelAsString;
            int level;
            GameInfo gameInfo;
            levelAsString = ((JString)(hashtable.get_(((JObject)((GameInfo_jclinit(), GameInfo_LEVEL_NAME))))));
            jtemp65 = Integer_valueOfString(levelAsString);
            level = jtemp65.intValue();
            gameInfo = this.gameLayerManager.getGameInfo();
            gameInfo.setCurrentLevel(level);
        }
   }
   virtual ABHashtable getLoadStateHashtable()
   {
      StringMaker jtemp66;
      StringMaker jtemp67;
      StringMaker jtemp68;
        jtemp68 = (StringMaker { }).jinit_StringMaker_0();
        jtemp67 = jtemp68.append(this.commonLabels.START_LABEL);
        jtemp66 = jtemp67.append(this.stringUtil.toString1(this.hashtable));
        this.logUtil.putF(jtemp66.toString(), this, JR_lit("getLoadStateHashtable"));
        return this.hashtable;
   }
   virtual void setLoadStateHashtable(ABHashtable hashtable)
   {
      StringMaker jtemp69;
      StringMaker jtemp70;
      StringMaker jtemp71;
        jtemp71 = (StringMaker { }).jinit_StringMaker_0();
        jtemp70 = jtemp71.append(this.commonLabels.START_LABEL);
        jtemp69 = jtemp70.append(this.stringUtil.toString1(hashtable));
        this.logUtil.putF(jtemp69.toString(), this, JR_lit("setLoadStateHashtable"));
        this.hashtable = hashtable;
   }
   virtual ABHashtable getCurrentStateHashtable()
   {
      GameInfo jtemp72;
      StringMaker jtemp73;
      StringMaker jtemp74;
      StringMaker jtemp75;
        ABHashtable hashtable;
        int level;
        hashtable = this.stdUtil.createHashtable();
        jtemp72 = this.gameLayerManager.getGameInfo();
        level = jtemp72.getCurrentLevel();
        hashtable.put((GameInfo_jclinit(), GameInfo_LEVEL_NAME).toString(), JR_ofInt(level));
        jtemp75 = (StringMaker { }).jinit_StringMaker_0();
        jtemp74 = jtemp75.append(JR_lit("End: "));
        jtemp73 = jtemp74.append(this.stringUtil.toString1(hashtable));
        this.logUtil.putF(jtemp73.toString(), this, JR_lit("getCurrentStateHashtable"));
        return hashtable;
   }
   virtual void paintGameOver(Graphics graphics)
   {
        ForcedLogUtil_log(this.commonStrings.NOT_IMPLEMENTED, this);
   }
   virtual void draw(Graphics graphics)
   {
        this.colorFillPaintable.paint(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.gameLayerManager.getForegroundBasicColor());
        this.gameSpecificPaintable.paint(graphics);
   }
   virtual void clear(Graphics graphics)
   {
        this.colorFillPaintable.paint(graphics);
   }
   virtual void paint_1_Graphics(Graphics graphics)
   {
        this.myFontProcessor.process(graphics);
        this.baseGameStatistics.nextRefresh();
        this.draw(graphics);
        this.menuPaintable.paint(graphics);
        ((void (*)(void *, void *))JR_method(this.progressPaintable, "paint"))(this.progressPaintable, graphics);
   }
   virtual void paintThreed(Graphics graphics)
   {
   }
   virtual void processEndLevelIntermissionGameState()
   {
   }
   virtual void nonBotPaint(Graphics graphics)
   {
        this.endGamePaintable.paint(graphics);
        this.intermissionPaintable.paint(graphics);
        this.paintIntermission(graphics);
        this.touchPaintable.paint(graphics);
   }
   virtual void paintIntermission(Graphics graphics)
   {
   }
   virtual void keyPressed_1_int(int keyCode)
   {
        this.keyPressedByDevice(keyCode, 0);
   }
   virtual void keyReleased_1_int(int keyCode)
   {
        this.keyReleasedByDevice(keyCode, 0);
   }
   virtual void keyRepeated_1_int(int keyCode)
   {
        this.keyRepeatedByDevice(keyCode, 0);
   }
   virtual void keyPressedByDevice(int keyCode, int deviceId)
   {
        this.inputProcessor.keyPressedByDevice(keyCode, deviceId);
   }
   virtual void keyRepeatedByDevice(int keyCode, int deviceId)
   {
        if (this.isSingleKeyRepeatableProcessing) {
            this.inputProcessor.keyPressedByDevice(keyCode, deviceId);
        }
   }
   virtual void keyReleasedByDevice(int keyCode, int deviceId)
   {
        this.inputProcessor.keyReleasedByDevice(this, keyCode, deviceId);
   }
   virtual void handleRawKey(int keyCode, int deviceId, bool repeated)
   {
   }
   virtual int endProgress(bool isProgress)
   {
      JObject jtemp76;
        int portion;
        portion = 30;
        if (isProgress && this.isMainCanvas()) {
            MyCommandsFactory myCommandsFactory;
            ProgressCanvas progressCanvas;
            myCommandsFactory = MyCommandsFactory_getInstance();
            progressCanvas = ProgressCanvasFactory_getInstance();
            progressCanvas.start();
            jtemp76 = this.getCustomCommandListener();
            ((void (*)(void *, void *, void *))JR_method(jtemp76, "commandAction_2_CommandDisplayable"))(jtemp76, myCommandsFactory.SET_DISPLAYABLE, progressCanvas);
            portion = 4;
        }
        return portion;
   }
   virtual void processPlayingGame()
   {
      AllBinarySensor jtemp77;
        this.cheatProcessor.update();
        jtemp77 = this.sensorGameUpdateProcessor.getInputSensor();
        jtemp77.update();
        this.gameInputProcessor.process();
        this.gameLayerManager.process();
        this.startIntermissionProcessor.process();
   }
   virtual void threadInit()
   {
   }
   virtual void processGame()
   {
        RunnableCanvas::process();
        if (AllBinaryMediaManager_update()) {
            if (!this.primaryPlayerQueue.process()) {
                this.secondaryPlayerQueue.process();
            }
        }
        this.mainStateProcessor.process();
        this.menuInputProcessor.processInputList();
        this.endGameProcessor.process();
        this.baseGameStatistics.nextFrame();
   }
   virtual void notifyDonePainting()
   {
        JR_monitorEnter((JObject)(void *)(this));
        {
            this.threadObjectUtil.notifyObject(this);
        }
        JR_monitorExit((JObject)(void *)(this));
   }
   virtual void shouldWait()
   {
        Features features;
        features = Features_getInstance();
        if (AndroidUtil_isAndroid()) {
        } else if (features.isFeature(this.openGLFeatureFactory.OPENGL_2D)) {
        } else {
            if (features.isDefault(this.openGLFeatureFactory.OPENGL)) {
                OpenGLImageSpecificFactory openGLImageSpecificFactory;
                openGLImageSpecificFactory = OpenGLImageSpecificFactory_getInstance();
                while (openGLImageSpecificFactory.updating) {
                    Thread_sleep(this.YIELD_SLEEP);
                }
            }
        }
   }
   virtual void run()
   {
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            ProgressCanvas progressCanvas;
            GameAdState gameAdState;
            this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
            progressCanvas = ProgressCanvasFactory_getInstance();
            progressCanvas.addNormalPortion(50, JR_lit("Game Thread"));
            this.setCurrentThread();
            this.setRunning(true);
            if (this.getCustomCommandListener() == (NullCommandListener_jclinit(), NullCommandListener_NULL_COMMAND_LISTENER)) {
                Thread_sleep(this.YIELD_SLEEP);
            }
            this.shouldWait();
            this.threadInit();
            if (this.getCustomCommandListener() == (NullCommandListener_jclinit(), NullCommandListener_NULL_COMMAND_LISTENER)) {
                Thread_sleep(this.YIELD_SLEEP);
            }
            this.open();
            gameAdState = this.gameAdStateFactory.getCurrentInstance();
            gameAdState.init();
            gameAdState.setGameIsReady(true);
            this.gameBehavior.run(this);
            this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   virtual void run2()
   {
      OpenGLThreadUtil jtemp78;
      GraphicsStrings jtemp79;
      OpenGLThreadUtil jtemp80;
        Features features;
        features = Features_getInstance();
        if (features.isDefault(this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD) || J2MEUtil_isHTML()) {
            CurrentDisplayableFactory currentDisplayableFactory;
            if (features.isDefault(this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) {
                this.logUtil.putF(this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD.getName(), this, this.commonStrings.RUN);
            }
            if (J2MEUtil_isHTML()) {
                jtemp79 = GraphicsStrings_getInstance();
                this.logUtil.putF(jtemp79.HTML, this, this.commonStrings.RUN);
            }
            currentDisplayableFactory = CurrentDisplayableFactory_getInstance();
            currentDisplayableFactory.setRunnable(this.gameRunnable);
            currentDisplayableFactory.setDisplayable(this);
            jtemp80 = OpenGLThreadUtil_getInstance();
            jtemp80.onResume();
        } else if (features.isDefault(this.openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) {
            this.logUtil.putF(this.openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName(), this, this.commonStrings.RUN);
            jtemp78 = OpenGLThreadUtil_getInstance();
            jtemp78.onResume();
            while (this.isRunning()) {
                this.run3();
            }
            this.end();
        } else {
            this.logUtil.putF(JR_lit("this thread"), this, this.commonStrings.RUN);
            while (this.isRunning()) {
                this.run3();
            }
            this.end();
        }
   }
   virtual void run3()
   {
        this.loopTimeHelper.setStartTime(this.gameTickTimeDelayHelper.setStartTime());
        this.gameTickDisplayInfoSingleton.update();
        this.processGame();
        this.processLoopSleep();
   }
   virtual void setRunning(bool running)
   {
      GameInfo jtemp81;
        RunnableCanvas::setRunning(running);
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            Features features;
            features = Features_getInstance();
            if (running) {
            } else {
                if (features.isDefault(this.openGLFeatureFactory.OPENGL) || (SWTUtil_jclinit(), SWTUtil_isSWT)) {
                    jtemp81 = this.gameLayerManager.getGameInfo();
                    if (jtemp81.getGameType() != this.gameTypeFactory.BOT) {
                        CurrentDisplayableFactory currentDisplayableFactory;
                        currentDisplayableFactory = CurrentDisplayableFactory_getInstance();
                        currentDisplayableFactory.clearRunnable();
                    }
                    this.end();
                }
            }
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.SET_RUNNING, e);
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   virtual void end()
   {
      StringMaker jtemp82;
      StringMaker jtemp83;
      StringMaker jtemp84;
      CommonSeps jtemp85;
        this.screenCapture.endRecording();
        jtemp85 = CommonSeps_getInstance();
        jtemp84 = (StringMaker { }).jinit_StringMaker_0();
        jtemp83 = jtemp84.append(this.baseGameStatistics.toString());
        jtemp82 = jtemp83.append(jtemp85.NEW_LINE);
        this.baseGameStatistics.add(jtemp82.toString());
        this.baseGameStatistics.init();
        this.gameKeyEventHandler.removeListener(this.cheatProcessor);
        this.close();
        this.removeAllGameKeyInputListeners();
        this.endGameThread();
   }
   virtual void endGameThread()
   {
      DisplayChangeEventHandler jtemp86;
      GameLevelDisplayChangeEventListenersFactory jtemp87;
        GameAdState gameAdState;
        jtemp86 = DisplayChangeEventHandler_getInstance();
        jtemp86.removeListener(this);
        jtemp87 = GameLevelDisplayChangeEventListenersFactory_getInstance();
        jtemp87.clear();
        gameAdState = this.gameAdStateFactory.getCurrentInstance();
        gameAdState.notPlayingAdState();
   }
   virtual HighScore createHighScore(int64 score)
   {
      PlayerTypesFactory jtemp88;
        GameInfo gameInfo;
        gameInfo = this.gameLayerManager.getGameInfo();
        jtemp88 = PlayerTypesFactory_getInstance();
        return (HighScore { }).jinit_HighScore_4(0, JR_lit("NONE"), (GameInfo { }).jinit_GameInfo_5(gameInfo.getGameType(), gameInfo.getGameMode(), jtemp88.PLAYER_TYPE_ONE, 0, 0), score);
   }
   virtual void setHighScore(JObject abeClientInformation, JString name, int64 score, bool autoSubmit, bool isLast)
   {
        this.gameBehavior.setHighScore(abeClientInformation, this, name, score, autoSubmit, isLast);
   }
   virtual void setHighScore2(JObject abeClientInformation, JString name, int64 score, bool autoSubmit, bool isLast)
   {
      JObject jtemp89;
      GameCommandsFactory jtemp90;
      ThreadPool jtemp91;
        HighScore highScore;
        HighScoreTextBox textBox;
        highScore = this.createHighScore(score);
        textBox = (HighScoreTextBox { }).jinit_HighScoreTextBox_9(this.highScoresFactoryInterface, this.highScoresHelper, abeClientInformation, this.gameLayerManager.getGameInfo(), this.getCustomCommandListener(), name, highScore, this.gameLayerManager.getBackgroundBasicColor(), this.gameLayerManager.getForegroundBasicColor());
        if (isLast) {
            jtemp90 = GameCommandsFactory_getInstance();
            jtemp89 = this.getCustomCommandListener();
            ((void (*)(void *, void *, void *))JR_method(jtemp89, "commandAction_2_CommandDisplayable"))(jtemp89, jtemp90.SET_MENU_DISPLAYABLE, textBox);
        }
        if (autoSubmit) {
            jtemp91 = SecondaryThreadPool_getInstance();
            jtemp91.runTask((SaveHighScoreRunnable { }).jinit_SaveHighScoreRunnable_2(isLast, textBox));
        }
   }
   virtual TimeDelayHelper getGameStateTimeHelper()
   {
        return this.gameStateTimeHelper;
   }
   virtual void setInitialized(bool initialized)
   {
        this.initialized = initialized;
   }
   virtual bool isInitialized()
   {
        return this.initialized;
   }
   virtual int getSourceId()
   {
        return AllBinaryGameCanvas_id;
   }
   virtual void setProgressPaintable(JObject paintable)
   {
        this.progressPaintable = paintable;
   }
   virtual JObject getStartIntermissionInterface()
   {
        return this.startIntermissionInterface;
   }
   virtual JObject getEndLevelIntermissionInterface()
   {
        return this.endLevelIntermissionInterface;
   }
   virtual void setTouchPaintableP(Paintable paintable)
   {
        this.touchPaintable = paintable;
   }
   virtual Paintable getTouchPaintableP()
   {
        return this.touchPaintable;
   }
   virtual void setEndGamePaintable(Paintable endGamePaintable)
   {
        this.endGamePaintable = endGamePaintable;
   }
   virtual Paintable getEndGamePaintable()
   {
        return this.endGamePaintable;
   }
   virtual void setIntermissionPaintable(Paintable intermissionPaintable)
   {
        this.intermissionPaintable = intermissionPaintable;
   }
   virtual Paintable getIntermissionPaintable()
   {
        return this.intermissionPaintable;
   }
   virtual EndGameInfo getEndGameInfoP()
   {
        return this.endGameInfo;
   }
   virtual void setHighScoresPaintable(Paintable highScoresPaintable)
   {
        this.highScoresPaintable = highScoresPaintable;
   }
   virtual Paintable getHighScoresPaintable()
   {
        return this.highScoresPaintable;
   }
   virtual HighScoresPaintable getRealHighScoresPaintable()
   {
        return this.realHighScoresPaintable;
   }
   virtual void clearPlayerGameInputList()
   {
        PlayerGameInput playerGameInput;
        playerGameInput = null;
        { int index; for (index = this.localPlayerGameInputList.size() - 1; index >= 0; index--) {
            playerGameInput = ((PlayerGameInput)(this.localPlayerGameInputList.get_(index)));
            this.gameKeyEventHandler.removeListener(playerGameInput);
        } }
        this.localPlayerGameInputList.clear();
   }
   virtual void addPlayerGameInput(PlayerGameInput playerGameInput)
   {
        this.localPlayerGameInputList.add(playerGameInput);
   }
   virtual void setMenuInputProcessor(BasicMenuInputProcessor menuInputProcessor)
   {
        this.menuInputProcessor = menuInputProcessor;
   }
   virtual BasicMenuInputProcessor getMenuInputProcessor()
   {
        return this.menuInputProcessor;
   }
   virtual ScrollSelectionForm getMenuForm()
   {
        return this.menuForm;
   }
   virtual void setMenuForm(ScrollSelectionForm menuForm)
   {
        this.menuForm = menuForm;
   }
   virtual int getStartLevel()
   {
        return this.startLevel;
   }
   virtual void setStartLevel(int startLevel)
   {
        this.startLevel = startLevel;
   }
   virtual void setTouchButtonsPaintable(Paintable touchButtonsPaintable)
   {
        this.touchButtonsPaintable = touchButtonsPaintable;
   }
   virtual Paintable getTouchButtonsPaintable()
   {
        return this.touchButtonsPaintable;
   }
   virtual void setGameInputProcessor(Processor gameInputProcessor)
   {
        this.gameInputProcessor = gameInputProcessor;
   }
   virtual Processor getGameInputProcessor()
   {
        return this.gameInputProcessor;
   }
   virtual void setEndGameProcessor(Processor endGameProcessor)
   {
        this.endGameProcessor = endGameProcessor;
   }
   virtual Processor getEndGameProcessor()
   {
        return this.endGameProcessor;
   }
   virtual void setEndGameStatePaintable(Paintable endGameStatePaintable)
   {
        this.endGameStatePaintable = endGameStatePaintable;
   }
   virtual Paintable getEndGameStatePaintable()
   {
        return this.endGameStatePaintable;
   }
   virtual void setNonBotPaintableP(Paintable nonBotPaintable)
   {
        this.nonBotPaintable = nonBotPaintable;
   }
   virtual Paintable getNonBotPaintableP()
   {
        return this.nonBotPaintable;
   }
   virtual void setStartIntermissionPaintable(InitUpdatePaintable startIntermissionPaintable)
   {
        this.startIntermissionPaintable = startIntermissionPaintable;
   }
   virtual InitUpdatePaintable getStartIntermissionPaintable()
   {
        return this.startIntermissionPaintable;
   }
   virtual void setMainStateProcessor(Processor mainStateProcessor)
   {
        this.mainStateProcessor = mainStateProcessor;
   }
   virtual Processor getMainStateProcessor()
   {
        return this.mainStateProcessor;
   }
   virtual void setProcessGameProcessor(Processor processGameProcessor)
   {
        this.processGameProcessor = processGameProcessor;
   }
   virtual Processor getProcessGameProcessor()
   {
        return this.processGameProcessor;
   }
   virtual void setOpenMenuPaintable(Paintable openMenuPaintable)
   {
        this.openMenuPaintable = openMenuPaintable;
   }
   virtual Paintable getOpenMenuPaintable()
   {
        return this.openMenuPaintable;
   }
   virtual void setPopupMenuInputProcessor(BasicMenuInputProcessor popupMenuInputProcessor)
   {
        this.popupMenuInputProcessor = popupMenuInputProcessor;
   }
   virtual BasicMenuInputProcessor getPopupMenuInputProcessor()
   {
        return this.popupMenuInputProcessor;
   }
   virtual SensorGameUpdateProcessor getSensorGameUpdateProcessor()
   {
        return this.sensorGameUpdateProcessor;
   }
   virtual InputProcessor getRawGameInputProcessor()
   {
        return this.rawGameInputProcessor;
   }
   virtual InputProcessor getRawInputProcessor()
   {
        return this.rawInputProcessor;
   }
   virtual void setInputProcessor(InputProcessor inputProcessor)
   {
        this.inputProcessor = inputProcessor;
   }
   virtual InputProcessor getInputProcessor()
   {
        return this.inputProcessor;
   }
   virtual void setMenuPaintable(Paintable menuPaintable)
   {
        this.menuPaintable = menuPaintable;
   }
   virtual Paintable getMenuPaintable()
   {
        return this.menuPaintable;
   }
   void setFormPaintable(Paintable formPaintable)
   {
        this.formPaintable = formPaintable;
   }
   virtual Paintable getFormPaintable()
   {
        return this.formPaintable;
   }
   virtual void setGameSpecificPaintableP(Paintable gameSpecificPaintable)
   {
        this.gameSpecificPaintable = gameSpecificPaintable;
   }
   virtual Paintable getGameSpecificPaintableP()
   {
        return this.gameSpecificPaintable;
   }
   virtual bool isSingleThread()
   {
      OpenGLFeatureUtil jtemp92;
        jtemp92 = OpenGLFeatureUtil_getInstance();
        return jtemp92.isAnyThreed() || (SWTUtil_jclinit(), SWTUtil_isSWT);
   }
   virtual bool isRunningInAnotherThread()
   {
        Features features;
        OpenGLFeatureFactory openGLFeatureFactory;
        features = Features_getInstance();
        openGLFeatureFactory = OpenGLFeatureFactory_getInstance();
        if (features.isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) {
            return true;
        } else {
            return this.isRunning();
        }
   }
   virtual int getType()
   {
        return AllBinaryGameCanvas_TYPE;
   }
   virtual JString getTitle_0()
   {
        return RunnableCanvas::getTitle_0();
   }
   virtual bool isPaused()
   {
        return RunnableCanvas::isPaused();
   }
};

int AllBinaryGameCanvas_id = 0;
int AllBinaryGameCanvas_TYPE = 2;

void AllBinaryGameCanvas_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


