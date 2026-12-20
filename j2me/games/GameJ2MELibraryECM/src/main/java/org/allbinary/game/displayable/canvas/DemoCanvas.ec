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
import "DemoPaintableInterface"
import "BasicColorFactory"
import "MyCommandsFactory"
import "GameAdStateFactory"
import "GameInputStrings"
import "GameStateFactory"
import "ThreadFactoryUtil"
import "FormUtil"
import "FullScreenPaintableFactory"
import "Paintable"
import "StatePaintableFactory"
import "StatePaintable"
import "SpecialAnimation"
import "Animation"
import "FullScreenUtil"
import "NullGameCanvas"
import "AllBinaryGameCanvas"
import "HighScoresHelper"
import "HighScoresHelperBase"
import "HighScoresPaintable"
import "NullPaintable"
import "NullThread"
import "TimeDelayHelper"
import "BasicColor"
import "AbeClientInformationInterface"
import "HighScoresFactoryInterface"
import "NoMenuInputProcessor"
import "BasicMenuInputProcessor"
import "ScrollSelectionForm"
import "BasicBuildGameInitializerFactory"
import "DemoGameStartupRunnable"
import "PaintableInterface"
import "InitUpdatePaintable"
import "ProgressCanvasFactory"
import "NullWaitGameRunnable"
import "PlatformInputMappingFactory"
import "InputToGameKeyMapping"
import "GameRunnable"
import "CurrentDisplayableFactory"
import "GameInitializationUtil"
import "ResizableListenerHandler"
import "GameCommandsFactory"
import "ChangedGameFeatureListener"
import "GameFeatureFactory"
import "DisplayChangeEventHandler"
import "CommandListener"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "StringMaker"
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
import "DemoLimitedCommandTextItemArrayFactory"
import "CommandTextItemArrayFactory"
import "ABCustomItem"
import "PreLogUtil"
import "CommandCurrentSelectionFormFactory"
import "StringUtil"
import "ScrollSelectionFormNoneFactory"
import "CommandFormInputProcessor"
import "BasicMotionGesturesHandler"
import "GameKeyEventHandler"
import "Features"
import "InputFeatureFactory"
import "GameKeyFactory"
import "GameKey"
import "GameKeyEventFactory"
import "GameKeyEvent"
import "DownGameKeyEventHandler"
import "UpGameKeyEventHandler"
import "ABHashtable"
import "Graphics"
import "HighScores"
import "NullHighScoresSingletonFactory"
import "SmallIntegerSingletonFactory"
import "GameAdState"
import "AllBinaryGameLayerManager"
import "GameInfo"
import "PrimaryPlayerQueueFactory"
import "SecondaryPlayerQueueFactory"
import "IndexedAnimationBehavior"
import "DemoGameMidlet"
import "DemoCanvasProgressUtil"
import "ThreadUtil"
import "ProgressCanvas"
import "OpenGLFeatureFactory"
import "MainFeatureFactory"
import "DemoGameRunnable"
import "OpenGLThreadUtil"
import "GameStatisticsFactory"
import "BaseGameStatistics"
import "CommonSeps"
import "GameState"
import "OpenGLFeatureUtil"

public class DemoCanvas : RunnableCanvas
{
public:
   BasicColorFactory basicColorFactory;
   MyCommandsFactory myCommandsFactory;
   GameAdStateFactory gameAdStateFactory;
   GameInputStrings gameInputStrings;
   GameStateFactory gameStateFactory;
   ThreadFactoryUtil threadFactoryUtil;
   FormUtil formUtil;
   Paintable fullscreenPaintable;
   StatePaintable basicGameDemoPaintable;
   SpecialAnimation specialAnimationInterface;
   Animation paintedSpecialAnimationInterface;
   FullScreenUtil fullScreenUtil;
   AllBinaryGameCanvas gameCanvas;
   HighScoresHelperBase highScoresHelper;
   HighScoresPaintable realHighScoresPaintable;
   Paintable highScoresPaintable;
   int state;
   Thread canvasThread;
   TimeDelayHelper timeDelayHelper;
   BasicColor basicColor;
   JObject abeClientInformation;
   JObject highScoresFactoryInterface;
   BasicMenuInputProcessor menuInputProcessor;
   ScrollSelectionForm menuForm;
   BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface;
   bool initialized;
   DemoGameStartupRunnable demoGameRunnable;
   Paintable defaultPaintableInterface;
   JObject paintableInterface;
   InitUpdatePaintable overlayPaintable;
   JObject progressPaintable;
   int tempWait;
   InputToGameKeyMapping inputToGameKeyMapping;
   GameRunnable gameRunnable;
   bool isSingleKeyRepeatableProcessing;
   GameKey NONE;
   GameKeyEventFactory gameKeyEventFactory;
   int lastKeyNotMapped;
   JString SET_STATE;
   BaseGameStatistics baseGameStatistics;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GameCanvasRunnableInterface") || !strcmp(jname, "MenuListener") || !strcmp(jname, "DisplayChangeEventListener") || !strcmp(jname, "DemoPaintableInterface") || !strcmp(jname, "RunnableInterface") || !strcmp(jname, "PaintableInterface") || !strcmp(jname, "ItemStateListener") || !strcmp(jname, "GameStateCompositeInterface") || !strcmp(jname, "GameKeyEventSourceInterface") || !strcmp(jname, "EventListenerInterface") || !strcmp(jname, "Runnable") || RunnableCanvas::jimplements(jname);
   }

   void jfields_DemoCanvas()
   {
      FullScreenPaintableFactory jtemp1;
      GameRunnable jtemp2;
      PersistentInputMapping jtemp3;
      PlatformInputMappingFactory jtemp4;
      Features jtemp34;
      InputFeatureFactory jtemp35;
      GameKeyFactory jtemp36;
    this.basicColorFactory = BasicColorFactory_getInstance();
    this.myCommandsFactory = MyCommandsFactory_getInstance();
    this.gameAdStateFactory = GameAdStateFactory_getInstance();
    this.gameInputStrings = GameInputStrings_getInstance();
    this.gameStateFactory = GameStateFactory_getInstance();
    this.threadFactoryUtil = ThreadFactoryUtil_getInstance();
    this.formUtil = FormUtil_getInstance();
    jtemp1 = FullScreenPaintableFactory_getInstance();
    this.fullscreenPaintable = jtemp1.paintable;
    this.basicGameDemoPaintable = StatePaintableFactory_getInstance();
    this.specialAnimationInterface = SpecialAnimation_getInstance();
    this.paintedSpecialAnimationInterface = SpecialAnimation_getInstance();
    this.fullScreenUtil = FullScreenUtil_getInstance();
    this.gameCanvas = NullGameCanvas_getInstance();
    this.highScoresHelper = (HighScoresHelper { }).jinit_HighScoresHelper_0();
    this.realHighScoresPaintable = (HighScoresPaintable { }).jinit_HighScoresPaintable_0();
    this.highScoresPaintable = NullPaintable_getInstance();
    this.state = 0;
    this.canvasThread = (NullThread_jclinit(), NullThread_NULL_THREAD);
    this.timeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(6000);
    this.basicColor = this.basicColorFactory.RED;
    this.menuInputProcessor = NoMenuInputProcessor_getInstance();
    this.menuForm = ScrollSelectionForm_getNullScrollSelectionForm();
    this.defaultPaintableInterface = NullPaintable_getInstance();
    this.paintableInterface = NullPaintable_getInstance();
    this.progressPaintable = ProgressCanvasFactory_getLazyInstance();
    jtemp2 = NullWaitGameRunnable_getInstance();
    this.tempWait = jtemp2.WAIT;
    jtemp4 = PlatformInputMappingFactory_getInstance();
    jtemp3 = jtemp4.getPersistentInputMappingInstance();
    this.inputToGameKeyMapping = jtemp3.getInputMapping();
    this.gameRunnable = NullWaitGameRunnable_getInstance();
    jtemp35 = InputFeatureFactory_getInstance();
    jtemp34 = Features_getInstance();
    this.isSingleKeyRepeatableProcessing = jtemp34.isFeature(jtemp35.SINGLE_KEY_REPEAT_PRESS);
    jtemp36 = GameKeyFactory_getInstance();
    this.NONE = jtemp36.NONE;
    this.gameKeyEventFactory = GameKeyEventFactory_getInstance();
    this.lastKeyNotMapped = -1;
    this.SET_STATE = JR_lit("setState");
    this.baseGameStatistics = GameStatisticsFactory_getInstance();
   }
   DemoCanvas jinit_DemoCanvas_7(JObject abeClientInformation, JObject commandListener, JObject highScoresFactoryInterface, Paintable paintable, InitUpdatePaintable overlayPaintable, BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface, bool isContinue)
   {
      CurrentDisplayableFactory jtemp5;
      GameRunnable jtemp6;
      GameInitializationUtil jtemp7;
      ResizableListenerHandler jtemp8;
      GameCommandsFactory jtemp9;
      ChangedGameFeatureListener jtemp10;
      GameFeatureFactory jtemp11;
      DisplayChangeEventHandler jtemp12;
      {
        jtemp5 = CurrentDisplayableFactory_getInstance();
        jinit_RunnableCanvas_3(commandListener, jtemp5.DEFAULT_CHILD_NAME_LIST, true);
        jfields_DemoCanvas();
        this.abeClientInformation = abeClientInformation;
        jtemp6 = NullWaitGameRunnable_getInstance();
        this.setWait(jtemp6.WAIT);
        this.gameInitializationInterfaceFactoryInterface = gameInitializationInterfaceFactoryInterface;
        jtemp7 = GameInitializationUtil_getInstance();
        jtemp7.initDemo(abeClientInformation, this, gameInitializationInterfaceFactoryInterface);
        jtemp8 = ResizableListenerHandler_getInstance();
        jtemp8.fireEvent(false);
        this.overlayPaintable = overlayPaintable;
        this.highScoresFactoryInterface = highScoresFactoryInterface;
        this.setDefaultPaintableInterface(paintable);
        this.setPaintableInterface(this.getDefaultPaintableInterface());
        if (isContinue) {
            jtemp9 = GameCommandsFactory_getInstance();
            this.addCommand_1_Command(jtemp9.CONTINUE_COMMAND);
        }
        jtemp11 = GameFeatureFactory_getInstance();
        jtemp10 = ChangedGameFeatureListener_getInstance();
        if (jtemp10.isChangedFeature(jtemp11.SOUND)) {
            this.mediaInit();
        }
        this.demoGameRunnable = (DemoGameStartupRunnable { }).jinit_DemoGameStartupRunnable_1(this);
        jtemp12 = DisplayChangeEventHandler_getInstance();
        jtemp12.addListenerInterface(this);
      }
      return this;
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp13;
        jtemp13 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp13.PERFORMANCE_MESSAGE, this);
   }
   virtual void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
   {
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      FormTypeFactory jtemp17;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            ScrollSelectionForm scrollSelectionForm;
            jtemp16 = (StringMaker { }).jinit_StringMaker_0();
            jtemp15 = jtemp16.append(this.commonLabels.START_LABEL);
            jtemp14 = jtemp15.append(this.displayInfo.toString());
            this.logUtil.putF(jtemp14.toString(), this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT);
            scrollSelectionForm = this.getMenuForm();
            if (scrollSelectionForm != null) {
                FormType formType;
                Rectangle rectangle;
                jtemp17 = FormTypeFactory_getInstance();
                formType = jtemp17.getFormType();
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
      LockableFeatureFactory jtemp18;
      HighScoreCommands jtemp19;
      GenericOperatingSystem jtemp20;
      OperatingSystemFactory jtemp21;
      HighScoreCommands jtemp22;
        GameCommandsFactory gameCommandsFactory;
        gameCommandsFactory = GameCommandsFactory_getInstance();
        if (J2MEUtil_isHTML()) {
            JObject * commandArray;
            jtemp22 = HighScoreCommands_getInstance();
            commandArray = ((JObject *) JR_arrayOfRef(4, gameCommandsFactory.START_COMMAND, jtemp22.DISPLAY, (GameInputMappingCanvas_jclinit(), GameInputMappingCanvas_DISPLAY), gameCommandsFactory.DISPLAY_ABOUT));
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
                jtemp18 = LockableFeatureFactory_getInstance();
                list = jtemp18.getList();
                if (list.size() > 0 && !inApplicationPurchaseFactory.isPurchased(((LockableFeature)(list.get_(0))))) {
                    commandList.add(gameCommandsFactory.BUY_COMMAND);
                }
            }
            jtemp19 = HighScoreCommands_getInstance();
            commandList.add(jtemp19.DISPLAY);
            {
                JR_Frame jtry2;
                Throwable jrethrow2 = null;
                JR_push(&jtry2);
                if (setjmp(jtry2.buf) == 0) {
                bool isOverScan;
                jtemp21 = OperatingSystemFactory_getInstance();
                jtemp20 = jtemp21.getOperatingSystemInstance();
                isOverScan = jtemp20.isOverScan();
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
      DemoLimitedCommandTextItemArrayFactory jtemp23;
      FormTypeFactory jtemp24;
      StringMaker jtemp25;
      StringMaker jtemp26;
      StringMaker jtemp27;
      StringUtil jtemp28;
      FormTypeFactory jtemp29;
        CommandTextItemArrayFactory commandTextItemArrayFactory;
        ABCustomItem * items;
        FormType formType;
        Rectangle rectangle;
        ScrollSelectionForm scrollSelectionForm;
        FormType formType2;
        Rectangle rectangle2;
        this.close();
        jtemp23 = DemoLimitedCommandTextItemArrayFactory_getInstance();
        commandTextItemArrayFactory = jtemp23.getCommandTextItemArrayFactory();
        items = (void *)(commandTextItemArrayFactory.getInstance3(this.getCommandStack(), this.basicColorFactory.BLACK, this.basicColorFactory.WHITE));
        jtemp24 = FormTypeFactory_getInstance();
        formType = jtemp24.getFormType();
        rectangle = this.formUtil.createFormRectangle();
        jtemp27 = (StringMaker { }).jinit_StringMaker_0();
        jtemp26 = jtemp27.append(this.commonLabels.START_LABEL);
        jtemp25 = jtemp26.append(this.displayInfo.toString());
        PreLogUtil_put(jtemp25.toString(), this, JR_lit("initMenu"));
        jtemp28 = StringUtil_getInstance();
        scrollSelectionForm = CommandCurrentSelectionFormFactory_getInstance8(jtemp28.EMPTY_STRING, (void *)(items), rectangle, formType, 15, true, this.basicColorFactory.BLACK, this.basicColorFactory.WHITE);
        this.setMenuForm(scrollSelectionForm);
        jtemp29 = FormTypeFactory_getInstance();
        formType2 = jtemp29.getFormType();
        rectangle2 = this.formUtil.createFormRectangle();
        scrollSelectionForm.init(rectangle2, formType2);
        if (this.getMenuForm() != ScrollSelectionFormNoneFactory_getInstance()) {
            this.setMenuInputProcessor((CommandFormInputProcessor { }).jinit_CommandFormInputProcessor_4((BasicArrayListD { }).jinit_BasicArrayListD_0(), -1, this, this.getMenuForm()));
        }
        this.open();
   }
   virtual void open()
   {
      BasicMotionGesturesHandler jtemp30;
      GameKeyEventHandler jtemp31;
        jtemp30 = BasicMotionGesturesHandler_getInstance();
        jtemp30.addListenerInterface(this.getMenuInputProcessor());
        jtemp31 = GameKeyEventHandler_getInstance();
        jtemp31.addListener(this.getMenuInputProcessor());
   }
   virtual void close()
   {
      BasicMotionGesturesHandler jtemp32;
      GameKeyEventHandler jtemp33;
        jtemp32 = BasicMotionGesturesHandler_getInstance();
        jtemp32.removeListener(this.getMenuInputProcessor());
        jtemp33 = GameKeyEventHandler_getInstance();
        jtemp33.removeListener(this.getMenuInputProcessor());
   }
   virtual int getSourceId()
   {
        return DemoCanvas_id;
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
      StringMaker jtemp37;
      StringMaker jtemp38;
      StringMaker jtemp39;
      DownGameKeyEventHandler jtemp40;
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
                jtemp40 = DownGameKeyEventHandler_getInstance();
                jtemp40.fireEvent(gameKeyEvent);
            } else {
                if (this.lastKeyNotMapped != keyCode) {
                    this.lastKeyNotMapped = keyCode;
                    jtemp39 = (StringMaker { }).jinit_StringMaker_0();
                    jtemp38 = jtemp39.append(this.gameInputStrings.NO_KEY);
                    jtemp37 = jtemp38.appendint(keyCode);
                    this.logUtil.putF(jtemp37.toString(), this, this.gameInputStrings.ADD_KEY_EVENT);
                }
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
      StringMaker jtemp41;
      StringMaker jtemp42;
      StringMaker jtemp43;
      UpGameKeyEventHandler jtemp44;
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
                jtemp44 = UpGameKeyEventHandler_getInstance();
                jtemp44.fireEvent(gameKeyEvent);
            } else {
                jtemp43 = (StringMaker { }).jinit_StringMaker_0();
                jtemp42 = jtemp43.append(this.gameInputStrings.NO_KEY);
                jtemp41 = jtemp42.appendint(keyCode);
                this.logUtil.putF(jtemp41.toString(), this, this.gameInputStrings.REMOVE_KEY_EVENT);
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
        this.gameRunnable = NullWaitGameRunnable_getInstance();
        this.gameCanvas.pause();
   }
   virtual void unPause()
   {
        this.open();
        this.gameCanvas.unPause();
        this.gameRunnable = this.gameCanvas.gameRunnable;
        this.setPaused(false);
   }
   virtual bool isPausable()
   {
      CurrentDisplayableFactory jtemp45;
        jtemp45 = CurrentDisplayableFactory_getInstance();
        if (jtemp45.getUsedRunnable() == NullWaitGameRunnable_getInstance()) {
            return true;
        } else {
            return false;
        }
   }
   virtual bool isGameOver()
   {
      StringMaker jtemp46;
      StringMaker jtemp47;
      StringMaker jtemp48;
        jtemp48 = (StringMaker { }).jinit_StringMaker_0();
        jtemp47 = jtemp48.append(this.commonStrings.NOT_IMPLEMENTED);
        jtemp46 = jtemp47.append(JR_lit(" since not a game"));
        this.logUtil.putF(jtemp46.toString(), this, JR_lit("isGameOver"));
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
      StatePaintable jtemp49;
        ((void (*)(void *, void *))JR_method(this.paintableInterface, "paint"))(this.paintableInterface, graphics);
        this.paintedSpecialAnimationInterface.paintXY(graphics, 0, 0);
        this.highScoresPaintable.paint(graphics);
        jtemp49 = this.getBasicGameDemoPaintable();
        jtemp49.paint(graphics);
        this.overlayPaintable.paint(graphics);
        this.fullscreenPaintable.paint(graphics);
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
      HighScoresPaintable jtemp50;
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
                    jtemp50 = this.getRealHighScoresPaintable();
                    jtemp50.setHighScores(highScores);
                }
            }
        }
        this.setState(newState);
        this.updateDemoState();
   }
   virtual void updateDemoState()
   {
      Integer jtemp51;
      SmallIntegerSingletonFactory jtemp52;
      StatePaintable jtemp53;
      SpecialAnimation jtemp54;
        GameAdState gameAdState;
        jtemp52 = SmallIntegerSingletonFactory_getInstance();
        jtemp51 = jtemp52.createInstance(this.state);
        PreLogUtil_put(jtemp51.toString(), this, this.SET_STATE);
        jtemp53 = this.getBasicGameDemoPaintable();
        jtemp53.setState(this.state);
        if (this.state == 0) {
            this.highScoresPaintable = NullPaintable_getInstance();
            this.paintedSpecialAnimationInterface = this.getSpecialAnimationInterface();
            if (!this.demoGameRunnable.isRunning() && this.gameCanvas.isInitialized()) {
                jtemp54 = this.getSpecialAnimationInterface();
                jtemp54.reset();
            }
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
   virtual void create()
   {
      AllBinaryGameLayerManager jtemp55;
      HighScoresPaintable jtemp56;
      AllBinaryGameLayerManager jtemp57;
      JObject jtemp58;
        int randomLevel;
        GameInfo gameInfo;
        PreLogUtil_put(this.commonStrings.START, this, JR_lit("create"));
        this.highScoresPaintable = NullPaintable_getInstance();
        randomLevel = this.getNextRandom();
        this.gameCanvas = ((AllBinaryGameCanvas)(this.createRunnable(randomLevel)));
        jtemp55 = this.gameCanvas.getLayerManager();
        this.basicColor = jtemp55.getForegroundBasicColor();
        jtemp56 = this.getRealHighScoresPaintable();
        jtemp56.setBasicColorP(this.basicColor);
        this.gameCanvas.setGameCanvasStartListener(this);
        jtemp57 = this.gameCanvas.getLayerManager();
        gameInfo = jtemp57.getGameInfo();
        jtemp58 = this.getHighScoresFactoryInterface();
        ((void (*)(void *, void *, void *))JR_method(jtemp58, "fetchHighScores"))(jtemp58, gameInfo, this.highScoresHelper);
   }
   virtual void start()
   {
      StringMaker jtemp59;
      StringMaker jtemp60;
      StringMaker jtemp61;
      GameRunnable jtemp62;
        AllBinaryGameCanvas gameCanvas;
        gameCanvas = this.gameCanvas;
        jtemp61 = (StringMaker { }).jinit_StringMaker_0();
        jtemp60 = jtemp61.append(JR_lit("Game Thread in DemoCanvas: "));
        jtemp59 = jtemp60.append(this.stringUtil.toString1(gameCanvas));
        PreLogUtil_put(jtemp59.toString(), this, this.commonStrings.START);
        this.canvasThread = this.threadFactoryUtil.getInstanceGameCanvasRunnable(gameCanvas);
        this.gameCanvas.setThread(this.canvasThread);
        this.threadFactoryUtil.start(this.canvasThread);
        jtemp62 = NullWaitGameRunnable_getInstance();
        if (this.getWait() == jtemp62.WAIT) {
            this.setWait(this.getTempWait());
        }
   }
   virtual void preDemoProcess()
   {
      PlayerQueue jtemp63;
      PlayerQueue jtemp64;
        if (!this.gameCanvas.isInitialized() || this.gameCanvas.getTitle_0() == (NullGameCanvas_jclinit(), NullGameCanvas_NO_GAME)) {
            if (AllBinaryMediaManager_update()) {
                jtemp63 = PrimaryPlayerQueueFactory_getInstance();
                if (!jtemp63.process()) {
                    jtemp64 = SecondaryPlayerQueueFactory_getInstance();
                    jtemp64.process();
                }
            }
        }
        this.overlayPaintable.update();
   }
   virtual void process()
   {
      BasicMenuInputProcessor jtemp65;
      SpecialAnimation jtemp66;
      AllBinaryGameLayerManager jtemp67;
        RunnableCanvas::process();
        jtemp65 = this.getMenuInputProcessor();
        jtemp65.processInputList();
        this.preDemoProcess();
        if (this.state == 0) {
            IndexedAnimationBehavior indexedAnimationBehavior;
            DemoGameMidlet demoGameMidlet;
            jtemp66 = this.getSpecialAnimationInterface();
            indexedAnimationBehavior = (((IndexedAnimationBehavior)(jtemp66.getAnimationBehavior())));
            if (indexedAnimationBehavior.loopIndex < 1) {
                this.timeDelayHelper.setStartTimeTNT();
            }
            demoGameMidlet = ((DemoGameMidlet)(this.getCustomCommandListener()));
            if (this.gameCanvas != NullGameCanvas_getInstance() && this.gameCanvas.isGameOver()) {
                int randomLevel;
                GameInfo gameInfo;
                this.stopGameDemo();
                randomLevel = this.getNextRandom();
                jtemp67 = this.gameCanvas.getLayerManager();
                gameInfo = jtemp67.getGameInfo();
                gameInfo.setCurrentLevel(randomLevel);
                this.gameCanvas.setGameOver(false);
                this.start();
            } else if (this.gameCanvas == NullGameCanvas_getInstance() && demoGameMidlet.isReady()) {
                if (!this.demoGameRunnable.isRunning()) {
                    Thread thread;
                    this.startDemoGame();
                    this.demoGameRunnable.setRunning(true);
                    thread = this.threadFactoryUtil.getInstanceForRunnable(this.demoGameRunnable);
                    this.demoGameRunnable.setThread(thread);
                    this.threadFactoryUtil.start(thread);
                }
            }
        }
   }
   virtual void startDemoGame()
   {
        DemoCanvasProgressUtil_showProgress(this);
   }
   virtual void stopGameDemo()
   {
      ThreadUtil jtemp68;
        if (this.gameCanvas != NullGameCanvas_getInstance()) {
            this.logUtil.putF(JR_lit("Set Running False"), this, JR_lit("stopGameDemo"));
            this.gameCanvas.setRunning(false);
        }
        jtemp68 = ThreadUtil_getInstance();
        jtemp68.join(this.canvasThread);
   }
   virtual void showGamePaintable()
   {
        JString METHOD_NAME;
        bool isDefault;
        METHOD_NAME = JR_lit("showGamePaintable");
        PreLogUtil_put(this.commonStrings.START, this, METHOD_NAME);
        isDefault = J2MEUtil_isHTML();
        if (this.gameCanvas != NullGameCanvas_getInstance() && (this.gameCanvas.isRunning() || isDefault || (SWTUtil_jclinit(), SWTUtil_isSWT)) && !(this.gameCanvas.getType() == (NullGameCanvas_jclinit(), NullGameCanvas_TYPE))) {
            this.gameRunnable = this.gameCanvas.gameRunnable;
            PreLogUtil_put(JR_lit("Showing Game"), this, METHOD_NAME);
            this.setPaintableInterface(this.gameCanvas);
        } else {
            this.gameRunnable = NullWaitGameRunnable_getInstance();
            PreLogUtil_put(JR_lit("Not Showing Game"), this, METHOD_NAME);
            this.setPaintableInterface(this.getDefaultPaintableInterface());
        }
   }
   virtual bool isReadyForStateChange()
   {
        return !this.demoGameRunnable.isRunning() && this.gameCanvas.isInitialized();
   }
   virtual void processGame()
   {
        this.gameRunnable.run();
        if (!this.specialAnimationInterface.isComplete() && this.isReadyForStateChange()) {
            this.specialAnimationInterface.nextFrame();
        }
        if (this.timeDelayHelper.isTimeTNT() && this.isReadyForStateChange()) {
            this.demoStateChange();
        } else {
            this.process();
        }
   }
   virtual void run()
   {
      MainFeatureFactory jtemp69;
      OpenGLThreadUtil jtemp70;
        this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            ProgressCanvas progressCanvas;
            Features features;
            OpenGLFeatureFactory openGLFeatureFactory;
            progressCanvas = ProgressCanvasFactory_getInstance();
            features = Features_getInstance();
            openGLFeatureFactory = OpenGLFeatureFactory_getInstance();
            progressCanvas.addNormalPortion(50, JR_lit("Demo Thread"));
            this.setCurrentThread();
            this.setRunning(true);
            jtemp69 = MainFeatureFactory_getInstance();
            if (features.isFeature(jtemp69.LOAD_ONDEMAND)) {
                progressCanvas.end();
            } else {
                progressCanvas.addNormalPortion(50, JR_lit("Demo Thread Running"));
            }
            this.fullScreenUtil.initOnRun(this, this.getCustomCommandListener());
            this.initMenu();
            this.initPostPaint();
            this.updateDemoState();
            if (features.isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) {
                DemoGameRunnable demoGameRunnable;
                CurrentDisplayableFactory currentDisplayableFactory;
                while (this.gameCanvas == NullGameCanvas_getInstance() || !this.gameCanvas.isInitialized()) {
                    this.loopTimeHelper.setStartTimeTNT();
                    this.processGame();
                    this.processLoopSleep();
                }
                demoGameRunnable = (DemoGameRunnable { }).jinit_DemoGameRunnable_1(this);
                currentDisplayableFactory = CurrentDisplayableFactory_getInstance();
                currentDisplayableFactory.setRunnable(demoGameRunnable);
                currentDisplayableFactory.setMyCanvas(this);
                jtemp70 = OpenGLThreadUtil_getInstance();
                jtemp70.onResume();
            }
            if (features.isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD) || J2MEUtil_isHTML()) {
                DemoGameRunnable demoGameRunnable;
                CurrentDisplayableFactory currentDisplayableFactory;
                demoGameRunnable = (DemoGameRunnable { }).jinit_DemoGameRunnable_1(this);
                currentDisplayableFactory = CurrentDisplayableFactory_getInstance();
                currentDisplayableFactory.setRunnable(demoGameRunnable);
                currentDisplayableFactory.setMyCanvas(this);
            } else {
                this.runCanvasLoop();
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
   void runCanvasLoop()
   {
        while (this.isRunning()) {
            this.run3();
        }
        this.end();
   }
   virtual void run3()
   {
        this.loopTimeHelper.setStartTimeTNT();
        this.processGame();
        this.processLoopSleep();
   }
   virtual void setRunning(bool running)
   {
        RunnableCanvas::setRunning(running);
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            Features features;
            OpenGLFeatureFactory openGLFeatureFactory;
            features = Features_getInstance();
            openGLFeatureFactory = OpenGLFeatureFactory_getInstance();
            if (running) {
            } else {
                if ((features.isDefault(openGLFeatureFactory.OPENGL) || J2MEUtil_isHTML()) || (SWTUtil_jclinit(), SWTUtil_isSWT)) {
                    CurrentDisplayableFactory currentDisplayableFactory;
                    currentDisplayableFactory = CurrentDisplayableFactory_getInstance();
                    currentDisplayableFactory.clearRunnable();
                    this.end();
                }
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
      StringMaker jtemp71;
      StringMaker jtemp72;
      StringMaker jtemp73;
      StringMaker jtemp74;
      CommonSeps jtemp75;
      MainFeatureFactory jtemp76;
      DisplayChangeEventHandler jtemp77;
        ProgressCanvas progressCanvas;
        Features features;
        progressCanvas = ProgressCanvasFactory_getInstance();
        features = Features_getInstance();
        jtemp74 = (StringMaker { }).jinit_StringMaker_0();
        jtemp75 = CommonSeps_getInstance();
        jtemp73 = jtemp74.append((DemoCanvas_jclinit(), DemoCanvas_BOT_GAME_STATS));
        jtemp72 = jtemp73.append(this.baseGameStatistics.toString());
        jtemp71 = jtemp72.append(jtemp75.NEW_LINE);
        this.baseGameStatistics.add(jtemp71.toString());
        this.baseGameStatistics.init();
        jtemp76 = MainFeatureFactory_getInstance();
        if (features.isFeature(jtemp76.LOAD_ONDEMAND)) {
            progressCanvas.start();
        }
        this.logUtil.putF(JR_lit("Demo End"), this, this.commonStrings.RUN);
        this.close();
        jtemp77 = DisplayChangeEventHandler_getInstance();
        jtemp77.removeListener(this);
        this.stopGameDemo();
   }
   virtual void setGameState(GameState gameState)
   {
   }
   virtual GameState getGameState()
   {
        return this.gameStateFactory.PLAYING_GAME_STATE;
   }
   virtual AllBinaryGameCanvas getGameCanvasRunnableInterface()
   {
        return this.gameCanvas;
   }
   virtual bool isDemoLoading()
   {
        AllBinaryGameCanvas gameCanvas;
        gameCanvas = this.gameCanvas;
        if (gameCanvas == NullGameCanvas_getInstance()) {
            return true;
        } else if (gameCanvas.isInitialized()) {
            return false;
        }
        return true;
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
      OpenGLFeatureUtil jtemp78;
        jtemp78 = OpenGLFeatureUtil_getInstance();
        return jtemp78.isAnyThreed() || (SWTUtil_jclinit(), SWTUtil_isSWT);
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
   virtual int getType()
   {
        return DemoCanvas_TYPE;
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

int DemoCanvas_id = 0;
JString DemoCanvas_BOT_GAME_STATS;
int DemoCanvas_TYPE = 3;

void DemoCanvas_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DemoCanvas_BOT_GAME_STATS = JR_lit("Bot Game Statistics: ");
}


