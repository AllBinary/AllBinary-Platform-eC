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
import "GameCanvasRunnableInterface"
import "MenuListener"
import "DisplayChangeEventListener"
import "BasicColorFactory"
import "Features"
import "OpenGLFeatureFactory"
import "MyCommandsFactory"
import "GameAdStateFactory"
import "GameStateFactory"
import "GameInputStrings"
import "FormUtil"
import "StatePaintableFactory"
import "StatePaintable"
import "SpecialAnimation"
import "Animation"
import "FullScreenUtil"
import "HighScoresHelper"
import "HighScoresPaintable"
import "NullPaintable"
import "Paintable"
import "TimeDelayHelper"
import "HighScoresFactoryInterface"
import "NoMenuInputProcessor"
import "BasicMenuInputProcessor"
import "ScrollSelectionForm"
import "BasicBuildGameInitializerFactory"
import "PaintableInterface"
import "InitUpdatePaintable"
import "NullWaitGameRunnable"
import "PlatformInputMappingFactory"
import "InputToGameKeyMapping"
import "GameRunnable"
import "ProgressCanvasFactory"
import "CurrentDisplayableFactory"
import "GameInitializationUtil"
import "ResizableListenerHandler"
import "GameCommandsFactory"
import "ChangedGameFeatureListener"
import "GameFeatureFactory"
import "DisplayChangeEventHandler"
import "AbeClientInformationInterface"
import "CommandListener"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "FormTypeFactory"
import "FormType"
import "Rectangle"
import "DisplayChangeEvent"
import "J2MEUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "InApplicationPurchaseFactory"
import "LockableFeatureFactory"
import "LockableFeature"
import "HighScoreCommands"
import "OperatingSystemFactory"
import "SWTUtil"
import "GameInputMappingCanvas"
import "Command"
import "CustomGameMenuUtil"
import "AllBinaryMediaManager"
import "EarlySoundsFactory"
import "LcduiItem"
import "BasicMotionGesturesHandler"
import "GameKeyEventHandler"
import "InputFeatureFactory"
import "GameKeyFactory"
import "GameKey"
import "GameKeyEventFactory"
import "StringMaker"
import "GameKeyEvent"
import "DownGameKeyEventHandler"
import "UpGameKeyEventHandler"
import "ABHashtable"
import "Graphics"
import "HighScores"
import "NullHighScoresSingletonFactory"
import "PreLogUtil"
import "SmallIntegerSingletonFactory"
import "GameAdState"
import "AllBinaryGameLayerManager"
import "IndexedAnimationBehavior"
import "DemoGameMidlet"
import "ProgressCanvas"
import "MainFeatureFactory"
import "OpenGLThreadUtil"
import "GameStatisticsFactory"
import "BaseGameStatistics"
import "CommonSeps"
import "GameState"
import "OpenGLFeatureUtil"

public class StartCanvas : RunnableCanvas
{
public:
   BasicColorFactory basicColorFactory;
   Features features;
   OpenGLFeatureFactory openGLFeatureFactory;
   MyCommandsFactory myCommandsFactory;
   GameAdStateFactory gameAdStateFactory;
   GameStateFactory gameStateFactory;
   GameInputStrings gameInputStrings;
   FormUtil formUtil;
   StatePaintable basicGameDemoPaintable;
   SpecialAnimation specialAnimationInterface;
   Animation paintedSpecialAnimationInterface;
   FullScreenUtil fullScreenUtil;
   HighScoresHelper highScoresHelper;
   HighScoresPaintable realHighScoresPaintable;
   Paintable highScoresPaintable;
   int state;
   TimeDelayHelper timeDelayHelper;
   JObject highScoresFactoryInterface;
   BasicMenuInputProcessor menuInputProcessor;
   ScrollSelectionForm menuForm;
   BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface;
   bool initialized;
   Paintable defaultPaintableInterface;
   JObject paintableInterface;
   InitUpdatePaintable overlayPaintable;
   int tempWait;
   InputToGameKeyMapping inputToGameKeyMapping;
   GameRunnable gameRunnable;
   JObject progressPaintable;
   bool isSingleKeyRepeatableProcessing;
   GameKey NONE;
   GameKeyEventFactory gameKeyEventFactory;
   JString SET_STATE;
   BaseGameStatistics baseGameStatistics;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GameCanvasRunnableInterface") || !strcmp(jname, "MenuListener") || !strcmp(jname, "DisplayChangeEventListener") || !strcmp(jname, "RunnableInterface") || !strcmp(jname, "PaintableInterface") || !strcmp(jname, "ItemStateListener") || !strcmp(jname, "GameStateCompositeInterface") || !strcmp(jname, "GameKeyEventSourceInterface") || !strcmp(jname, "EventListenerInterface") || !strcmp(jname, "Runnable") || RunnableCanvas::jimplements(jname);
   }

   void jfields_StartCanvas()
   {
      GameRunnable jtemp1;
      PersistentInputMapping jtemp2;
      PlatformInputMappingFactory jtemp3;
      InputFeatureFactory jtemp23;
      GameKeyFactory jtemp24;
    this.basicColorFactory = BasicColorFactory_getInstance();
    this.features = Features_getInstance();
    this.openGLFeatureFactory = OpenGLFeatureFactory_getInstance();
    this.myCommandsFactory = MyCommandsFactory_getInstance();
    this.gameAdStateFactory = GameAdStateFactory_getInstance();
    this.gameStateFactory = GameStateFactory_getInstance();
    this.gameInputStrings = GameInputStrings_getInstance();
    this.formUtil = FormUtil_getInstance();
    this.basicGameDemoPaintable = StatePaintableFactory_getInstance();
    this.specialAnimationInterface = SpecialAnimation_getInstance();
    this.paintedSpecialAnimationInterface = SpecialAnimation_getInstance();
    this.fullScreenUtil = FullScreenUtil_getInstance();
    this.highScoresHelper = (HighScoresHelper { }).jinit_HighScoresHelper_0();
    this.realHighScoresPaintable = (HighScoresPaintable { }).jinit_HighScoresPaintable_0();
    this.highScoresPaintable = NullPaintable_getInstance();
    this.state = 0;
    this.timeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(6000);
    this.menuInputProcessor = NoMenuInputProcessor_getInstance();
    this.menuForm = ScrollSelectionForm_getNullScrollSelectionForm();
    this.defaultPaintableInterface = NullPaintable_getInstance();
    this.paintableInterface = NullPaintable_getInstance();
    jtemp1 = NullWaitGameRunnable_getInstance();
    this.tempWait = jtemp1.WAIT;
    jtemp3 = PlatformInputMappingFactory_getInstance();
    jtemp2 = jtemp3.getPersistentInputMappingInstance();
    this.inputToGameKeyMapping = jtemp2.getInputMapping();
    this.gameRunnable = NullWaitGameRunnable_getInstance();
    this.progressPaintable = ProgressCanvasFactory_getLazyInstance();
    jtemp23 = InputFeatureFactory_getInstance();
    this.isSingleKeyRepeatableProcessing = this.features.isFeature(jtemp23.SINGLE_KEY_REPEAT_PRESS);
    jtemp24 = GameKeyFactory_getInstance();
    this.NONE = jtemp24.NONE;
    this.gameKeyEventFactory = GameKeyEventFactory_getInstance();
    this.SET_STATE = JR_lit("setState");
    this.baseGameStatistics = GameStatisticsFactory_getInstance();
   }
   StartCanvas jinit_StartCanvas_7(JObject abeClientInformation, JObject commandListener, JObject highScoresFactoryInterface, Paintable paintable, InitUpdatePaintable overlayPaintable, BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface, bool isContinue)
   {
      CurrentDisplayableFactory jtemp4;
      GameRunnable jtemp5;
      GameInitializationUtil jtemp6;
      ResizableListenerHandler jtemp7;
      GameCommandsFactory jtemp8;
      ChangedGameFeatureListener jtemp9;
      GameFeatureFactory jtemp10;
      DisplayChangeEventHandler jtemp11;
      {
        jtemp4 = CurrentDisplayableFactory_getInstance();
        jinit_RunnableCanvas_3(commandListener, jtemp4.DEFAULT_CHILD_NAME_LIST, true);
        jfields_StartCanvas();
        jtemp5 = NullWaitGameRunnable_getInstance();
        this.setWait(jtemp5.WAIT);
        this.gameInitializationInterfaceFactoryInterface = gameInitializationInterfaceFactoryInterface;
        jtemp6 = GameInitializationUtil_getInstance();
        jtemp6.initDemo(abeClientInformation, this, gameInitializationInterfaceFactoryInterface);
        jtemp7 = ResizableListenerHandler_getInstance();
        jtemp7.fireEvent(false);
        this.overlayPaintable = overlayPaintable;
        this.highScoresFactoryInterface = highScoresFactoryInterface;
        this.setDefaultPaintableInterface(paintable);
        this.setPaintableInterface(this.getDefaultPaintableInterface());
        if (isContinue) {
            jtemp8 = GameCommandsFactory_getInstance();
            this.addCommand_1_Command(jtemp8.CONTINUE_COMMAND);
        }
        jtemp10 = GameFeatureFactory_getInstance();
        jtemp9 = ChangedGameFeatureListener_getInstance();
        if (jtemp9.isChangedFeature(jtemp10.SOUND)) {
            this.mediaInit();
        }
        jtemp11 = DisplayChangeEventHandler_getInstance();
        jtemp11.addListenerInterface(this);
      }
      return this;
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp12;
        jtemp12 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp12.PERFORMANCE_MESSAGE, this);
   }
   virtual void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
   {
      FormTypeFactory jtemp13;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            ScrollSelectionForm scrollSelectionForm;
            scrollSelectionForm = this.getMenuForm();
            if (scrollSelectionForm != null) {
                FormType formType;
                Rectangle rectangle;
                jtemp13 = FormTypeFactory_getInstance();
                formType = jtemp13.getFormType();
                rectangle = this.formUtil.createFormRectangle();
                scrollSelectionForm.init(rectangle, formType);
            }
            this.overlayPaintable.init();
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
   virtual JObject * getCustomCommands()
   {
      LockableFeatureFactory jtemp14;
      HighScoreCommands jtemp15;
      GenericOperatingSystem jtemp16;
      OperatingSystemFactory jtemp17;
      HighScoreCommands jtemp18;
        GameCommandsFactory gameCommandsFactory;
        gameCommandsFactory = GameCommandsFactory_getInstance();
        if (J2MEUtil_isHTML()) {
            JObject * commandArray;
            jtemp18 = HighScoreCommands_getInstance();
            commandArray = ((JObject *) JR_arrayOfRef(4, gameCommandsFactory.START_COMMAND, jtemp18.DISPLAY, (GameInputMappingCanvas_jclinit(), GameInputMappingCanvas_DISPLAY), gameCommandsFactory.DISPLAY_ABOUT));
            return commandArray;
        } else {
            BasicArrayList commandList;
            InApplicationPurchaseFactory inApplicationPurchaseFactory;
            JObject * commandArray;
            commandList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            commandList.add(gameCommandsFactory.START_COMMAND);
            inApplicationPurchaseFactory = InApplicationPurchaseFactory_getInstance();
            if (inApplicationPurchaseFactory.isEnabled()) {
                BasicArrayList list;
                jtemp14 = LockableFeatureFactory_getInstance();
                list = jtemp14.getList();
                if (list.size() > 0 && !inApplicationPurchaseFactory.isPurchased(((LockableFeature)(list.get_(0))))) {
                    commandList.add(gameCommandsFactory.BUY_COMMAND);
                }
            }
            jtemp15 = HighScoreCommands_getInstance();
            commandList.add(jtemp15.DISPLAY);
            {
                JR_Frame jtry2;
                Throwable jrethrow2 = null;
                JR_push(&jtry2);
                if (setjmp(jtry2.buf) == 0) {
                bool isOverScan;
                jtemp17 = OperatingSystemFactory_getInstance();
                jtemp16 = jtemp17.getOperatingSystemInstance();
                isOverScan = jtemp16.isOverScan();
                if ((SWTUtil_jclinit(), SWTUtil_isSWT)) {
                    commandList.add((GameInputMappingCanvas_jclinit(), GameInputMappingCanvas_DISPLAY));
                } else if (!isOverScan) {
                    commandList.add(gameCommandsFactory.DISPLAY_OPTIONS);
                    commandList.add(gameCommandsFactory.DISPLAY_LOAD_FORM);
                    commandList.add((GameInputMappingCanvas_jclinit(), GameInputMappingCanvas_DISPLAY));
                }
                JR_pop(&jtry2);
                } else {
                Throwable jcaught2 = jtry2.exception;
                if (JR_isA(jcaught2, class(Exception))) {
                Exception e = (Exception)jcaught2;
                }
                else jrethrow2 = jcaught2;
                }
                if (jrethrow2 != null) JR_throw(jrethrow2);
            }
            commandList.add(gameCommandsFactory.DISPLAY_ABOUT);
            commandArray = (void *)(commandList.toArray());
            return commandArray;
        }
   }
   virtual void initCommands(JObject cmdListener)
   {
        JObject * commandArray;
        int size;
        this.removeAllCommands();
        commandArray = (void *)(this.getCustomCommands());
        size = JR_len(commandArray);
        { int index; for (index = 0; index < size; index++) {
            this.addCommand_1_Command(((Command)(commandArray[JR_index((void *)(commandArray), index)])));
        } }
        CustomGameMenuUtil_add(this);
        this.setCommandListener_1_CommandListener(cmdListener);
   }
   virtual void initPostPaint()
   {
   }
   virtual void mediaInit()
   {
        AllBinaryMediaManager_init(EarlySoundsFactory_getInstance());
   }
   virtual void itemStateChanged_1_LcduiItem(LcduiItem item)
   {
        ForcedLogUtil_log(this.commonStrings.NOT_IMPLEMENTED, this);
   }
   virtual void initMenu()
   {
        this.close();
        this.open();
   }
   virtual void open()
   {
      BasicMotionGesturesHandler jtemp19;
      GameKeyEventHandler jtemp20;
        jtemp19 = BasicMotionGesturesHandler_getInstance();
        jtemp19.addListenerInterface(this.getMenuInputProcessor());
        jtemp20 = GameKeyEventHandler_getInstance();
        jtemp20.addListener(this.getMenuInputProcessor());
   }
   virtual void close()
   {
      BasicMotionGesturesHandler jtemp21;
      GameKeyEventHandler jtemp22;
        jtemp21 = BasicMotionGesturesHandler_getInstance();
        jtemp21.removeListener(this.getMenuInputProcessor());
        jtemp22 = GameKeyEventHandler_getInstance();
        jtemp22.removeListener(this.getMenuInputProcessor());
   }
   virtual int getSourceId()
   {
        return StartCanvas_id;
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
        this.addGameKeyEvent(keyCode, false);
   }
   virtual void keyReleasedByDevice(int keyCode, int deviceId)
   {
        this.removeGameKeyEvent(keyCode, false);
   }
   virtual void keyRepeatedByDevice(int keyCode, int deviceId)
   {
        if (this.isSingleKeyRepeatableProcessing) {
            this.addGameKeyEvent(keyCode, true);
        }
   }
   void addGameKeyEvent(int keyCode, bool repeated)
   {
      StringMaker jtemp25;
      StringMaker jtemp26;
      StringMaker jtemp27;
      DownGameKeyEventHandler jtemp28;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            GameKey gameKey;
            gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this, keyCode);
            if (gameKey != this.NONE) {
                GameKeyEvent gameKeyEvent;
                gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this, gameKey);
                jtemp28 = DownGameKeyEventHandler_getInstance();
                jtemp28.fireEvent(gameKeyEvent);
            } else {
                jtemp27 = (StringMaker { }).jinit_StringMaker_0();
                jtemp26 = jtemp27.append(this.gameInputStrings.NO_KEY);
                jtemp25 = jtemp26.appendint(keyCode);
                this.logUtil.putF(jtemp25.toString(), this, this.gameInputStrings.ADD_KEY_EVENT);
            }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(JR_lit("Key Event Error"), this, this.gameInputStrings.ADD_KEY_EVENT, e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   void removeGameKeyEvent(int keyCode, bool repeated)
   {
      StringMaker jtemp29;
      StringMaker jtemp30;
      StringMaker jtemp31;
      UpGameKeyEventHandler jtemp32;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            GameKey gameKey;
            gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this, keyCode);
            if (gameKey != this.NONE) {
                GameKeyEvent gameKeyEvent;
                gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this, gameKey);
                jtemp32 = UpGameKeyEventHandler_getInstance();
                jtemp32.fireEvent(gameKeyEvent);
            } else {
                jtemp31 = (StringMaker { }).jinit_StringMaker_0();
                jtemp30 = jtemp31.append(this.gameInputStrings.NO_KEY);
                jtemp29 = jtemp30.appendint(keyCode);
                this.logUtil.putF(jtemp29.toString(), this, this.gameInputStrings.REMOVE_KEY_EVENT);
            }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            this.logUtil.put(JR_lit("Key Event Error"), this, this.gameInputStrings.REMOVE_KEY_EVENT, e);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual void pause()
   {
        this.close();
        this.setPaused(true);
   }
   virtual void unPause()
   {
        this.open();
        this.setPaused(false);
   }
   virtual bool isPausable()
   {
      CurrentDisplayableFactory jtemp33;
        jtemp33 = CurrentDisplayableFactory_getInstance();
        if (jtemp33.getUsedRunnable() == NullWaitGameRunnable_getInstance()) {
            return true;
        } else {
            return false;
        }
   }
   virtual bool isGameOver()
   {
      StringMaker jtemp34;
      StringMaker jtemp35;
      StringMaker jtemp36;
        jtemp36 = (StringMaker { }).jinit_StringMaker_0();
        jtemp35 = jtemp36.append(this.commonStrings.NOT_IMPLEMENTED);
        jtemp34 = jtemp35.append(JR_lit(" since not a game"));
        this.logUtil.putF(jtemp34.toString(), this, JR_lit("isGameOver"));
        return false;
   }
   virtual void setLoadStateHashtable(ABHashtable hashtable)
   {
        this.logUtil.putF(JR_lit("Trying to continue a demo lol - only continue a game canvas not the demo"), this, JR_lit("setLoadStateHashtable"));
   }
   virtual ABHashtable getLoadStateHashtable()
   {
        this.logUtil.putF(JR_lit("Trying to continue a demo lol - only continue a game canvas not the demo"), this, JR_lit("getLoadStateHashtable"));
        return this.stdUtil.NULL_TABLE;
   }
   virtual ABHashtable getCurrentStateHashtable()
   {
        this.logUtil.putF(JR_lit("Trying to save the AI lol"), this, JR_lit("getCurrentStateHashtable"));
        return this.stdUtil.NULL_TABLE;
   }
   virtual void setHighScoreSubmitted(bool isNotUsed)
   {
   }
   virtual void paint_1_Graphics(Graphics graphics)
   {
      StatePaintable jtemp37;
        ((void (*)(void *, void *))JR_method(this.paintableInterface, "paint"))(this.paintableInterface, graphics);
        this.paintedSpecialAnimationInterface.paintXY(graphics, 0, 0);
        this.highScoresPaintable.paint(graphics);
        jtemp37 = this.getBasicGameDemoPaintable();
        jtemp37.paint(graphics);
        this.overlayPaintable.paint(graphics);
        ((void (*)(void *, void *))JR_method(this.progressPaintable, "paint"))(this.progressPaintable, graphics);
   }
   virtual void paintThreed(Graphics graphics)
   {
        ((void (*)(void *, void *))JR_method(this.paintableInterface, "paintThreed"))(this.paintableInterface, graphics);
        this.paintedSpecialAnimationInterface.paintThreedXYZ(graphics, 0, 0, 0);
   }
   virtual void processGameOver()
   {
        this.logUtil.putF(JR_lit("Not Implemented since not a game"), this, JR_lit("setGameOver"));
   }
   virtual void demoStateChange()
   {
      HighScoresPaintable jtemp38;
        int newState;
        newState = this.state + 1;
        if (newState > 2) {
            newState = 0;
        } else if (newState == 2) {
            if (!this.highScoresHelper.isAnyHighScores()) {
                newState = 0;
            } else {
                HighScores highScores;
                highScores = this.highScoresHelper.getNextHighScores();
                if (highScores == NullHighScoresSingletonFactory_getInstance()) {
                    newState = 0;
                } else {
                    jtemp38 = this.getRealHighScoresPaintable();
                    jtemp38.setHighScores(highScores);
                }
            }
        }
        this.setState(newState);
        this.updateDemoState();
   }
   virtual void updateDemoState()
   {
      Integer jtemp39;
      SmallIntegerSingletonFactory jtemp40;
      StatePaintable jtemp41;
      SpecialAnimation jtemp42;
        GameAdState gameAdState;
        jtemp40 = SmallIntegerSingletonFactory_getInstance();
        jtemp39 = jtemp40.createInstance(this.state);
        PreLogUtil_put(jtemp39.toString(), this, this.SET_STATE);
        jtemp41 = this.getBasicGameDemoPaintable();
        jtemp41.setState(this.state);
        if (this.state == 0) {
            this.highScoresPaintable = NullPaintable_getInstance();
            this.paintedSpecialAnimationInterface = this.getSpecialAnimationInterface();
            jtemp42 = this.getSpecialAnimationInterface();
            jtemp42.reset();
        } else if (this.state == 1) {
            this.paintedSpecialAnimationInterface = SpecialAnimation_getInstance();
        } else if (this.state == 2) {
            this.highScoresPaintable = this.getRealHighScoresPaintable();
        }
        gameAdState = this.gameAdStateFactory.getCurrentInstance();
        gameAdState.processPageAdState();
   }
   virtual int getNextRandom()
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual AllBinaryGameLayerManager createGameLayerManager(int randomValue)
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual JObject createRunnable(int randomLevel)
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual void createCanvas()
   {
        int randomLevel;
        this.highScoresPaintable = NullPaintable_getInstance();
        randomLevel = this.getNextRandom();
   }
   virtual void start()
   {
   }
   virtual void preDemoProcess()
   {
        this.overlayPaintable.update();
   }
   virtual void process()
   {
      BasicMenuInputProcessor jtemp43;
      SpecialAnimation jtemp44;
        jtemp43 = this.getMenuInputProcessor();
        jtemp43.processInputList();
        this.preDemoProcess();
        if (this.state == 0) {
            IndexedAnimationBehavior indexedAnimationBehavior;
            DemoGameMidlet demoGameMidlet;
            jtemp44 = this.getSpecialAnimationInterface();
            indexedAnimationBehavior = ((IndexedAnimationBehavior)(jtemp44.getAnimationBehavior()));
            if (indexedAnimationBehavior.loopIndex < 1) {
                this.timeDelayHelper.setStartTimeTNT();
            }
            demoGameMidlet = ((DemoGameMidlet)(this.getCustomCommandListener()));
        }
   }
   virtual void startDemoGame()
   {
   }
   virtual void processGame()
   {
        this.gameRunnable.run();
        this.specialAnimationInterface.nextFrame();
        this.process();
   }
   virtual void run()
   {
      MainFeatureFactory jtemp45;
      OpenGLThreadUtil jtemp46;
        this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            ProgressCanvas progressCanvas;
            progressCanvas = ProgressCanvasFactory_getInstance();
            progressCanvas.addNormalPortion(50, JR_lit("Demo Thread"));
            this.setCurrentThread();
            this.setRunning(true);
            jtemp45 = MainFeatureFactory_getInstance();
            if (this.features.isFeature(jtemp45.LOAD_ONDEMAND)) {
                progressCanvas.end();
            } else {
                progressCanvas.addNormalPortion(50, JR_lit("Demo Thread Running"));
            }
            this.fullScreenUtil.initOnRun(this, this.getCustomCommandListener());
            this.initMenu();
            this.initPostPaint();
            this.updateDemoState();
            if (this.features.isDefault(this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) {
                jtemp46 = OpenGLThreadUtil_getInstance();
                jtemp46.onResume();
            }
            if (this.features.isDefault(this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD) || J2MEUtil_isHTML()) {
            } else {
                while (this.isRunning()) {
                    this.loopTimeHelper.setStartTimeTNT();
                    this.processGame();
                    this.processLoopSleep();
                }
                this.end();
            }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
        this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
   }
   virtual void setRunning(bool running)
   {
        RunnableCanvas::setRunning(running);
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            if ((this.features.isDefault(this.openGLFeatureFactory.OPENGL) || J2MEUtil_isHTML()) && !running) {
                CurrentDisplayableFactory currentDisplayableFactory;
                currentDisplayableFactory = CurrentDisplayableFactory_getInstance();
                currentDisplayableFactory.clearRunnable();
                this.end();
            }
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.SET_RUNNING, e);
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   virtual void end()
   {
      StringMaker jtemp47;
      StringMaker jtemp48;
      StringMaker jtemp49;
      StringMaker jtemp50;
      CommonSeps jtemp51;
      MainFeatureFactory jtemp52;
      DisplayChangeEventHandler jtemp53;
        ProgressCanvas progressCanvas;
        progressCanvas = ProgressCanvasFactory_getInstance();
        jtemp50 = (StringMaker { }).jinit_StringMaker_0();
        jtemp51 = CommonSeps_getInstance();
        jtemp49 = jtemp50.append((StartCanvas_jclinit(), StartCanvas_BOT_GAME_STATS));
        jtemp48 = jtemp49.append(this.baseGameStatistics.toString());
        jtemp47 = jtemp48.append(jtemp51.NEW_LINE);
        this.baseGameStatistics.add(jtemp47.toString());
        this.baseGameStatistics.init();
        jtemp52 = MainFeatureFactory_getInstance();
        if (this.features.isFeature(jtemp52.LOAD_ONDEMAND)) {
            progressCanvas.start();
        }
        this.logUtil.putF(JR_lit("Demo End"), this, this.commonStrings.RUN);
        this.close();
        jtemp53 = DisplayChangeEventHandler_getInstance();
        jtemp53.removeListener(this);
   }
   virtual void setGameState(GameState gameState)
   {
   }
   virtual GameState getGameState()
   {
        return this.gameStateFactory.PLAYING_GAME_STATE;
   }
   virtual int getState()
   {
        return this.state;
   }
   virtual void setState(int state)
   {
        this.state = state;
   }
   virtual bool isHighScoreSubmitted()
   {
        this.logUtil.putF(JR_lit("Wow the AI got a high score!"), this, JR_lit("isHighScoreSubmitted"));
        return false;
   }
   virtual HighScoresPaintable getRealHighScoresPaintable()
   {
        return this.realHighScoresPaintable;
   }
   virtual void setSpecialAnimationInterface(SpecialAnimation specialAnimationInterface)
   {
        specialAnimationInterface.setFrame(0);
        this.specialAnimationInterface = specialAnimationInterface;
   }
   virtual SpecialAnimation getSpecialAnimationInterface()
   {
        return this.specialAnimationInterface;
   }
   virtual void setPaintableInterface(JObject paintableInterface)
   {
        this.paintableInterface = paintableInterface;
   }
   virtual JObject getPaintableInterface()
   {
        return this.paintableInterface;
   }
   virtual void setDefaultPaintableInterface(Paintable defaultPaintableInterface)
   {
        this.defaultPaintableInterface = defaultPaintableInterface;
   }
   virtual Paintable getDefaultPaintableInterface()
   {
        return this.defaultPaintableInterface;
   }
   virtual JObject getHighScoresFactoryInterface()
   {
        return this.highScoresFactoryInterface;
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
   virtual bool isInitialized()
   {
        return this.initialized;
   }
   virtual Paintable getOverlayPaintable()
   {
        return this.overlayPaintable;
   }
   virtual void setBasicGameDemoPaintable(StatePaintable basicGameDemoPaintable)
   {
        this.basicGameDemoPaintable = basicGameDemoPaintable;
   }
   virtual StatePaintable getBasicGameDemoPaintable()
   {
        return this.basicGameDemoPaintable;
   }
   virtual void setTempWait(int tempWait)
   {
        this.tempWait = tempWait;
   }
   virtual int getTempWait()
   {
        return this.tempWait;
   }
   virtual bool isSingleThread()
   {
      OpenGLFeatureUtil jtemp54;
        jtemp54 = OpenGLFeatureUtil_getInstance();
        return jtemp54.isAnyThreed() || (SWTUtil_jclinit(), SWTUtil_isSWT);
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
   virtual BasicBuildGameInitializerFactory getGameInitializationInterfaceFactoryInterface()
   {
        return this.gameInitializationInterfaceFactoryInterface;
   }
   virtual JString getTitle_0()
   {
        return RunnableCanvas::getTitle_0();
   }
   virtual bool isPaused()
   {
        return RunnableCanvas::isPaused();
   }
   virtual int getType()
   {
        return RunnableCanvas::getType();
   }
};

int StartCanvas_id = 0;
JString StartCanvas_BOT_GAME_STATS;

void StartCanvas_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StartCanvas_BOT_GAME_STATS = JR_lit("Bot Game Statistics: ");
}


