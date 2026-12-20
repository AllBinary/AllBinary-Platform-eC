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
// package org.allbinary.game.midlet
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ProgressMidlet"
import "CommandListener"
import "EnumerationUtil"
import "BasicColorFactory"
import "Features"
import "MidletStrings"
import "MyCommandsFactory"
import "GameStrings"
import "GameAdStateFactory"
import "GameStateFactory"
import "TsUtil"
import "StringMaker"
import "AboutCommandProcessor"
import "WebCommandProcessor"
import "GameMidletStateFactory"
import "TimeDelayHelper"
import "FullScreenUtil"
import "DebugInterface"
import "NullGameCanvasRunnable"
import "GameCanvasRunnableInterface"
import "NullThread"
import "CommandForm"
import "SmallIntegerSingletonFactory"
import "ProgressCanvasFactory"
import "ProgressCanvas"
import "GameFeatureEventHandler"
import "ChangedGameFeatureListener"
import "GamePersistanceSingleton"
import "DebugFactory"
import "ClientInformationFactory"
import "GameAdState"
import "AllBinarySensorManager"
import "PreLogUtil"
import "GameStatisticsFactory"
import "MIDletStateChangeException"
import "GameCommandsFactory"
import "GameInputMappingInstructionsCanvas"
import "HighScoreCommandsFactory"
import "HighScoreCommands"
import "GameInputMappingCanvas"
import "InGameOptionsForm"
import "HighScoreUtil"
import "MainFeatureFactory"
import "VirtualKeyboardEventHandler"
import "NullCanvas"
import "HighScoreTextBox"
import "KeyValuePersistance"
import "LoadGameForm"
import "MenuListener"
import "BasicMotionGesturesHandler"
import "AllBinaryGameLayerManager"
import "ResizableListenerHandler"
import "AllBinaryMediaManager"
import "InGameOptionsFormFactory"
import "GameFeatureFormUtil"
import "InGameFeatures"
import "Displayable"
import "J2MEUtil"
import "HighScoresCanvas"
import "GameOptionsForm"
import "AllBinaryGameCanvas"
import "InApplicationPurchaseFactory"
import "LockableFeatureFactory"
import "BasicArrayList"
import "LockableFeature"
import "TextNotificationUtil"
import "GameMidletEventHandler"
import "DemoGameMidletEvent"
import "DemoGameMidletStateFactory"
import "Command"
import "Canvas"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "MyCanvas"
import "BasicPaintablesCanvas"
import "CanvasStrings"
import "AboutPaintableFactory"
import "HelpPaintable"
import "ThreadFactoryUtil"
import "GameNotificationEventHandler"
import "ColorChangeEventHandler"
import "GameEventHandlerUtil"
import "ThreadUtil"
import "GameInfo"
import "GameTypeFactory"
import "GameMode"
import "PlayerTypesFactory"
import "GameOptionsFormFactory"
import "ABHashtable"
import "StdUtil"
import "Enumeration"
import "DemoCanvas"

public class GameMidlet : ProgressMidlet
{
public:
   EnumerationUtil enumerationUtil;
   BasicColorFactory basicColorFactory;
   Features features;
   MidletStrings midletStrings;
   MyCommandsFactory myCommandsFactory;
   GameStrings gameStrings;
   GameAdStateFactory gameAdStateFactory;
   GameStateFactory gameStateFactory;
   TsUtil tsUtil;
   JString DISPLAYABLE;
   JString COMMAND_NAME;
   JString NO_COMMAND;
   JString NO_DISPLAYABLE;
   JString COMMAND_ACTION;
   JString PAUSE_APP_BACKGROUND;
   JString UN_PAUSE_APP_BACKGROUND;
   AboutCommandProcessor aboutCommandProcessor;
   WebCommandProcessor webCommandProcessor;
   GameMidletStateFactory gameMidletStateFactory;
   TimeDelayHelper gameStartTimeHelper;
   FullScreenUtil fullScreenUtil;
   JObject debugInterface;
   JObject allbinaryGameCanvasRunnableInterface;
   Thread thread;
   CommandForm loadGameForm;
   bool isFullScreen;
   bool resized;
   bool startedBefore;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CommandListener") || ProgressMidlet::jimplements(jname);
   }

   void jfields_GameMidlet()
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
    this.enumerationUtil = EnumerationUtil_getInstance();
    this.basicColorFactory = BasicColorFactory_getInstance();
    this.features = Features_getInstance();
    this.midletStrings = MidletStrings_getInstance();
    this.myCommandsFactory = MyCommandsFactory_getInstance();
    this.gameStrings = GameStrings_getInstance();
    this.gameAdStateFactory = GameAdStateFactory_getInstance();
    this.gameStateFactory = GameStateFactory_getInstance();
    this.tsUtil = TsUtil_getInstance();
    this.DISPLAYABLE = JR_lit(" Displayable: ");
    this.COMMAND_NAME = JR_lit("command Name/Label: ");
    this.NO_COMMAND = JR_lit("No Command");
    this.NO_DISPLAYABLE = JR_lit("No Displayable");
    jtemp3 = (StringMaker { }).jinit_StringMaker_0();
    jtemp2 = jtemp3.append(JR_lit("GameMidlet::"));
    jtemp1 = jtemp2.append(this.midletStrings.COMMAND_ACTION);
    this.COMMAND_ACTION = jtemp1.toString();
    this.PAUSE_APP_BACKGROUND = JR_lit("pauseAppBackground");
    this.UN_PAUSE_APP_BACKGROUND = JR_lit("unPauseAppBackground");
    this.aboutCommandProcessor = AboutCommandProcessor_getInstance();
    this.webCommandProcessor = WebCommandProcessor_getInstance();
    this.gameMidletStateFactory = GameMidletStateFactory_getInstance();
    this.gameStartTimeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(240);
    this.fullScreenUtil = FullScreenUtil_getInstance();
    this.allbinaryGameCanvasRunnableInterface = (NullGameCanvasRunnable_jclinit(), NullGameCanvasRunnable_NULL_GAME_CANVAS_RUNNABLE);
    this.thread = (NullThread_jclinit(), NullThread_NULL_THREAD);
    this.startedBefore = false;
   }
   GameMidlet jinit_GameMidlet_1(ClientInformationFactory clientInformationFactory)
   {
      SmallIntegerSingletonFactory jtemp4;
      GameFeatureEventHandler jtemp5;
      GamePersistanceSingleton jtemp6;
      {
        ProgressCanvas progressCanvas;
        jinit_ProgressMidlet_1(clientInformationFactory);
        jfields_GameMidlet();
        jtemp4 = SmallIntegerSingletonFactory_getInstance();
        jtemp4.initWithRange(0x291, 6);
        this.loadGameForm = CommandForm_getNullCommandForm();
        progressCanvas = ProgressCanvasFactory_getInstance();
        progressCanvas.init(this);
        jtemp5 = GameFeatureEventHandler_getInstance();
        jtemp5.addListenerInterface(ChangedGameFeatureListener_getInstance());
        jtemp6 = GamePersistanceSingleton_getInstance();
        jtemp6.clear();
        this.debugInterface = DebugFactory_getInstance();
        this.init();
      }
      return this;
   }
   virtual void init()
   {
   }
   virtual void setDemo()
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual void createGame()
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual void mediaShutdown()
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual void stopAll()
   {
   }
   virtual void pauseApp_0()
   {
      Advertisements jtemp7;
        GameAdState gameAdState;
        this.pauseAppBackground(true);
        gameAdState = this.gameAdStateFactory.getCurrentInstance();
        jtemp7 = gameAdState.getAdvertisements();
        jtemp7.stopAll();
   }
   virtual void pauseAppBackground(bool background)
   {
      AllBinarySensorManager jtemp8;
        this.logUtil.putF(this.commonStrings.START, this, this.PAUSE_APP_BACKGROUND);
        if (this.allbinaryGameCanvasRunnableInterface != (NullGameCanvasRunnable_jclinit(), NullGameCanvasRunnable_NULL_GAME_CANVAS_RUNNABLE)) {
            ((void (*)(void *))JR_method(this.allbinaryGameCanvasRunnableInterface, "pause"))(this.allbinaryGameCanvasRunnableInterface);
        } else {
            this.logUtil.putF(JR_lit("<<<<<< Null"), this, this.PAUSE_APP_BACKGROUND);
        }
        jtemp8 = AllBinarySensorManager_getInstance();
        jtemp8.shutdown();
   }
   virtual void unPauseApp()
   {
      Advertisements jtemp9;
        GameAdState gameAdState;
        this.unPauseAppBackground(true);
        gameAdState = this.gameAdStateFactory.getCurrentInstance();
        jtemp9 = gameAdState.getAdvertisements();
        jtemp9.startAll();
   }
   virtual void unPauseAppBackground(bool background)
   {
      AllBinarySensorManager jtemp10;
        JObject gameCanvasRunnableInterface;
        this.logUtil.putF(this.commonStrings.START, this, this.UN_PAUSE_APP_BACKGROUND);
        jtemp10 = AllBinarySensorManager_getInstance();
        jtemp10.init();
        gameCanvasRunnableInterface = this.allbinaryGameCanvasRunnableInterface;
        if (gameCanvasRunnableInterface != (NullGameCanvasRunnable_jclinit(), NullGameCanvasRunnable_NULL_GAME_CANVAS_RUNNABLE)) {
            ((void (*)(void *))JR_method(gameCanvasRunnableInterface, "unPause"))(gameCanvasRunnableInterface);
        } else {
            this.logUtil.putF(JR_lit("<<<<<< Null"), this, this.UN_PAUSE_APP_BACKGROUND);
        }
   }
   virtual void destroyAppInRunnable(bool unconditional, bool isProgress)
   {
        ProgressCanvas progressCanvas;
        progressCanvas = ProgressCanvasFactory_getInstance();
        if (isProgress) {
            progressCanvas.start();
            this.commandAction_2_CommandDisplayable(this.myCommandsFactory.SET_DISPLAYABLE, progressCanvas);
        }
        this.destroyApp_1_boolean(unconditional);
        if (isProgress) {
            progressCanvas.end();
        }
   }
   virtual void destroyApp_1_boolean(bool unconditional)
   {
      GameStatisticsFactory jtemp11;
      Advertisements jtemp12;
        JString METHOD_NAME;
        METHOD_NAME = JR_lit("GameMidlet::destroyApp");
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            GameAdState gameAdState;
            jtemp11 = GameStatisticsFactory_getInstance();
            PreLogUtil_put(jtemp11.toString(), this, METHOD_NAME);
            gameAdState = this.gameAdStateFactory.getCurrentInstance();
            jtemp12 = gameAdState.getAdvertisements();
            jtemp12.stopAll();
            if (!this.isDestroyed()) {
                this.stopGameCanvasRunnableInterface();
                this.setGameCanvasRunnableInterface((NullGameCanvasRunnable_jclinit(), NullGameCanvasRunnable_NULL_GAME_CANVAS_RUNNABLE));
                this.mediaShutdown();
            } else {
                this.logUtil.putF(JR_lit("Midlet Managment Error: Midlet Should Only Be Destroyed Once"), this, METHOD_NAME);
            }
            ProgressMidlet::destroyApp_1_boolean(true);
            PreLogUtil_put(this.commonStrings.END, this, METHOD_NAME);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, METHOD_NAME, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
        this.logUtil.putF(this.commonStrings.END, this, METHOD_NAME);
   }
   virtual void startApp_0()
   {
      Advertisements jtemp13;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            GameAdState gameAdState;
            JString START_APP;
            JObject gameCanvasRunnableInterface;
            gameAdState = this.gameAdStateFactory.getCurrentInstance();
            jtemp13 = gameAdState.getAdvertisements();
            jtemp13.startAll();
            START_APP = JR_lit("startApp");
            this.logUtil.putF(this.commonStrings.START, this, START_APP);
            gameCanvasRunnableInterface = this.allbinaryGameCanvasRunnableInterface;
            if (gameCanvasRunnableInterface == (NullGameCanvasRunnable_jclinit(), NullGameCanvasRunnable_NULL_GAME_CANVAS_RUNNABLE)) {
                this.gameMidletStateFactory.setCurrentGameState(this.gameStateFactory.NO_GAME_STATE);
                this.setDemo();
            } else {
                this.logUtil.putF(JR_lit("GameCanvasRunnableInterface is available"), this, START_APP);
                if (gameCanvasRunnableInterface == this.getCurrentDisplayable()) {
                    this.unPauseAppBackground(false);
                } else {
                    this.logUtil.putF(JR_lit("GameCanvasRunnableInterface is not current displayable"), this, START_APP);
                }
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("startApp"), e);
            this.destroyApp_1_boolean(false);
            this.notifyDestroyed_0();
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void commandAction_2_CommandDisplayable(Command command, Displayable displayable)
   {
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      StringMaker jtemp17;
      StringMaker jtemp18;
      HighScoreCommandsFactory jtemp19;
      HighScoreCommands jtemp20;
      CommandForm jtemp21;
      BasicMotionGesturesHandler jtemp22;
      BasicMotionGesturesHandler jtemp23;
      CommandForm jtemp24;
      ResizableListenerHandler jtemp25;
      ResizableListenerHandler jtemp26;
      InGameOptionsFormFactory jtemp27;
      GameFeatureFormUtil jtemp28;
      GameFeatureFormUtil jtemp29;
      LockableFeatureFactory jtemp30;
      TextNotificationUtil jtemp31;
      BasicArrayList jtemp32;
      GameMidletEventHandler jtemp33;
      GameMidletEventHandler jtemp34;
      DemoGameMidletStateFactory jtemp35;
      Display jtemp36;
      StringMaker jtemp37;
      StringMaker jtemp38;
      StringMaker jtemp39;
      GameCommandsFactory jtemp40;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JString displayableAsString;
            JString label;
            GameCommandsFactory gameCommandsFactory;
            JObject allbinaryGameCanvasRunnableInterface;
            JObject gameCanvasRunnableInterface;
            displayableAsString = this.NO_DISPLAYABLE;
            if (displayable != null) {
                displayableAsString = displayable.toString();
            }
            label = this.NO_COMMAND;
            if (command != null) {
                label = command.getLabel_0();
            }
            jtemp18 = (StringMaker { }).jinit_StringMaker_0();
            jtemp17 = jtemp18.append(this.COMMAND_NAME);
            jtemp16 = jtemp17.append(label);
            jtemp15 = jtemp16.append(this.DISPLAYABLE);
            jtemp14 = jtemp15.append(displayableAsString);
            PreLogUtil_put(jtemp14.toString(), this, this.COMMAND_ACTION);
            gameCommandsFactory = GameCommandsFactory_getInstance();
            allbinaryGameCanvasRunnableInterface = this.allbinaryGameCanvasRunnableInterface;
            gameCanvasRunnableInterface = allbinaryGameCanvasRunnableInterface;
            if (command == gameCommandsFactory.SHOW_GAME_CANVAS) {
                jtemp36 = this.getDisplay();
                if (jtemp36.getCurrent_0() != gameCanvasRunnableInterface && ((int (*)(void *))JR_method(allbinaryGameCanvasRunnableInterface, "getType"))(allbinaryGameCanvasRunnableInterface) != (NullGameCanvasRunnable_jclinit(), NullGameCanvasRunnable_NULL_GAME_CANVAS_RUNNABLE).getType()) {
                    this.setDisplay(((Displayable)(gameCanvasRunnableInterface)));
                }
                this.unPauseAppBackground(false);
            } else if (command == gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS) {
                JObject menuListener;
                menuListener = ((JObject)(displayable));
                ((void (*)(void *))JR_method(menuListener, "close"))(menuListener);
                this.setDisplay(((Displayable)(gameCanvasRunnableInterface)));
                this.unPauseAppBackground(false);
            } else if (command == gameCommandsFactory.EXIT_COMMAND) {
                jtemp33 = GameMidletEventHandler_getInstance();
                jtemp32 = jtemp33.getEventListenerInterfaceListP();
                if (jtemp32.size() == 0) {
                    this.exitProgress(true);
                }
                jtemp35 = DemoGameMidletStateFactory_getInstance();
                jtemp34 = GameMidletEventHandler_getInstance();
                jtemp34.fireEvent((DemoGameMidletEvent { }).jinit_DemoGameMidletEvent_2(this, jtemp35.NONE));
            } else if (command == gameCommandsFactory.EXIT_WITHOUT_PROGRESS_COMMAND) {
                this.exitProgress(false);
            } else if (command == gameCommandsFactory.START_COMMAND || command == gameCommandsFactory.RESTART_COMMAND || command == gameCommandsFactory.CONTINUE_COMMAND) {
                if (this.gameMidletStateFactory.getCurrentGameState() != this.gameStateFactory.PLAYING_GAME_STATE || command == gameCommandsFactory.RESTART_COMMAND) {
                    if (this.gameStartTimeHelper.isTimeTNT()) {
                        if (command == gameCommandsFactory.START_COMMAND && this.isDemoLoading()) {
                            this.logUtil.putF(JR_lit("Trying to Start Game Before Loading Complete"), this, this.midletStrings.COMMAND_ACTION);
                        } else {
                            this.startedBefore = 1;
                            this.createGame();
                            this.gameMidletStateFactory.setCurrentGameState(this.gameStateFactory.PLAYING_GAME_STATE);
                        }
                    } else {
                        this.logUtil.putF(JR_lit("Starting Game Too Often"), this, this.midletStrings.COMMAND_ACTION);
                    }
                } else {
                    this.logUtil.putF(JR_lit("Already in playing state"), this, this.COMMAND_ACTION);
                }
            } else if (command == gameCommandsFactory.BUY_COMMAND) {
                InApplicationPurchaseFactory inApplicationPurchaseFactory;
                BasicArrayList list;
                LockableFeature lockableFeature;
                inApplicationPurchaseFactory = InApplicationPurchaseFactory_getInstance();
                jtemp30 = LockableFeatureFactory_getInstance();
                list = jtemp30.getList();
                lockableFeature = ((LockableFeature)(list.get_(0)));
                if (list.size() > 0 && !inApplicationPurchaseFactory.isPurchased(lockableFeature)) {
                    inApplicationPurchaseFactory.purchase(lockableFeature);
                } else {
                    jtemp31 = TextNotificationUtil_getInstance();
                    jtemp31.fireSuccess(JR_lit("Already Purchased"));
                }
            } else if (command == gameCommandsFactory.QUIT_COMMAND) {
                if (this.gameStartTimeHelper.isTimeTNT()) {
                    if (JR_isA(displayable, class(HighScoreTextBox))) {
                        JObject menuListener;
                        menuListener = ((JObject)(displayable));
                        ((void (*)(void *))JR_method(menuListener, "close"))(menuListener);
                    }
                    this.stopGameCanvasRunnableInterface();
                    this.gameMidletStateFactory.setCurrentGameState(this.gameStateFactory.NO_GAME_STATE);
                    this.setDemo();
                }
            } else if (command == this.myCommandsFactory.RESUME_COMMAND) {
                this.unPauseAppBackground(false);
            } else if (command == this.myCommandsFactory.PAUSE_COMMAND) {
                this.pauseAppBackground(false);
            } else if (command == this.myCommandsFactory.SET_DISPLAYABLE) {
                this.pauseAppBackground(false);
                this.setDisplay(displayable);
            } else if (command == gameCommandsFactory.SET_MENU_DISPLAYABLE) {
                JObject menuListener;
                this.pauseAppBackground(false);
                menuListener = ((JObject)(displayable));
                ((void (*)(void *))JR_method(menuListener, "open"))(menuListener);
                this.setDisplay(displayable);
            } else if (command == gameCommandsFactory.START_TRACE) {
                AllBinaryGameCanvas gameCanvas;
                ((void (*)(void *))JR_method(this.debugInterface, "start"))(this.debugInterface);
                gameCanvas = ((AllBinaryGameCanvas)(allbinaryGameCanvasRunnableInterface));
                gameCanvas.addCommand_1_Command(gameCommandsFactory.STOP_TRACE);
                gameCanvas.removeCommand_1_Command(gameCommandsFactory.START_TRACE);
            } else if (command == gameCommandsFactory.STOP_TRACE) {
                AllBinaryGameCanvas gameCanvas;
                this.pauseAppBackground(false);
                ((void (*)(void *))JR_method(this.debugInterface, "stop"))(this.debugInterface);
                this.unPauseAppBackground(false);
                gameCanvas = ((AllBinaryGameCanvas)(allbinaryGameCanvasRunnableInterface));
                gameCanvas.addCommand_1_Command(gameCommandsFactory.START_TRACE);
                gameCanvas.removeCommand_1_Command(gameCommandsFactory.STOP_TRACE);
            } else if (command == gameCommandsFactory.DEFAULT_OPTIONS) {
                Displayable tempDisplayable;
                tempDisplayable = displayable;
                if (JR_isA(tempDisplayable, class(GameOptionsForm))) {
                    jtemp29 = GameFeatureFormUtil_getInstance();
                    jtemp29.setDefault(((CommandForm)(tempDisplayable)));
                }
            } else if (command == (GameInputMappingInstructionsCanvas_jclinit(), GameInputMappingInstructionsCanvas_DISPLAY)) {
                Displayable tempDisplayable;
                tempDisplayable = displayable;
                if (JR_isA(tempDisplayable, class(GameInputMappingCanvas))) {
                    GameInputMappingCanvas gameInputMappingCanvas;
                    gameInputMappingCanvas = ((GameInputMappingCanvas)(tempDisplayable));
                    gameInputMappingCanvas.update();
                }
                this.commandAction_2_CommandDisplayable(gameCommandsFactory.SET_MENU_DISPLAYABLE, this.getInputMappingInstructionsCanvas());
            } else if (jtemp19.isHighScoreCommand(command)) {
                Displayable tempDisplayable;
                tempDisplayable = displayable;
                if (JR_isA(tempDisplayable, class(HighScoresCanvas))) {
                    HighScoresCanvas highScoresCanvas;
                    highScoresCanvas = ((HighScoresCanvas)(tempDisplayable));
                    highScoresCanvas.updateCommand(command);
                }
            } else if (command == jtemp20.DISPLAY) {
                this.commandAction_2_CommandDisplayable(gameCommandsFactory.SET_MENU_DISPLAYABLE, this.createHighScoresCanvas());
            } else if (command == (GameInputMappingInstructionsCanvas_jclinit(), GameInputMappingInstructionsCanvas_CLOSE)) {
                JObject menuListener;
                menuListener = ((JObject)(displayable));
                ((void (*)(void *))JR_method(menuListener, "close"))(menuListener);
                this.commandAction_2_CommandDisplayable((GameInputMappingCanvas_jclinit(), GameInputMappingCanvas_DISPLAY), (NullCanvas_jclinit(), NullCanvas_NULL_CANVAS));
            } else if (command == (GameInputMappingCanvas_jclinit(), GameInputMappingCanvas_DISPLAY)) {
                if (J2MEUtil_isHTML()) {
                    this.pauseAppBackground(false);
                }
                this.commandAction_2_CommandDisplayable(gameCommandsFactory.SET_MENU_DISPLAYABLE, this.getInputMappingCanvas());
            } else if (command == (GameInputMappingCanvas_jclinit(), GameInputMappingCanvas_DEFAULT)) {
                Displayable tempDisplayable;
                tempDisplayable = displayable;
                if (JR_isA(tempDisplayable, class(GameInputMappingCanvas))) {
                    GameInputMappingCanvas gameInputMappingCanvas;
                    gameInputMappingCanvas = ((GameInputMappingCanvas)(tempDisplayable));
                    gameInputMappingCanvas.setDefault();
                }
            } else if (command == (InGameOptionsForm_jclinit(), InGameOptionsForm_DISPLAY)) {
                ProgressCanvas progressCanvas;
                AllBinaryGameLayerManager layerManager;
                InGameOptionsFormFactory inGameOptionsFormFactory;
                CommandForm inGameOptionsForm;
                this.pauseAppBackground(false);
                progressCanvas = ProgressCanvasFactory_getInstance();
                progressCanvas.addNormalPortion(50, JR_lit("In Game Options"));
                layerManager = this.createGameLayerManager();
                inGameOptionsFormFactory = InGameOptionsFormFactory_getInstance();
                inGameOptionsFormFactory.init(this, (InGameFeatures { }).jinit_InGameFeatures_0(), JR_lit("Options In Game"), layerManager.getBackgroundBasicColor(), layerManager.getForegroundBasicColor());
                inGameOptionsForm = inGameOptionsFormFactory.get_();
                inGameOptionsForm.setItemStateListener_1_ItemStateListener(allbinaryGameCanvasRunnableInterface);
                this.commandAction_2_CommandDisplayable(gameCommandsFactory.SET_MENU_DISPLAYABLE, inGameOptionsForm);
            } else if (command == (InGameOptionsForm_jclinit(), InGameOptionsForm_DEFAULT)) {
                InGameOptionsForm inGameOptionsForm;
                jtemp27 = InGameOptionsFormFactory_getInstance();
                inGameOptionsForm = ((InGameOptionsForm)(jtemp27.get_()));
                jtemp28 = GameFeatureFormUtil_getInstance();
                jtemp28.setDefault(inGameOptionsForm);
            } else if (command == gameCommandsFactory.DISPLAY_OPTIONS) {
                MainFeatureFactory mainFeatureFactory;
                AllBinaryMediaManager_setMuted(true);
                this.stopAll();
                mainFeatureFactory = MainFeatureFactory_getInstance();
                this.isFullScreen = this.features.isFeature(mainFeatureFactory.FULL_SCREEN);
                jtemp26 = ResizableListenerHandler_getInstance();
                jtemp26.fireEvent(true);
                this.setResized(false);
                this.commandAction_2_CommandDisplayable(gameCommandsFactory.SET_MENU_DISPLAYABLE, this.getGameOptionsForm());
            } else if (command == gameCommandsFactory.CLOSE_OPTIONS) {
                StringMaker stringBuffer;
                jtemp25 = ResizableListenerHandler_getInstance();
                jtemp25.fireEvent(false);
                this.commandAction_2_CommandDisplayable(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS, displayable);
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Close isFullScreen/change: "));
                stringBuffer.appendboolean(this.isFullScreen);
                stringBuffer.appendboolean(this.fullScreenUtil.isScreenChange(this.isFullScreen));
                stringBuffer.append(JR_lit(" isResized: "));
                stringBuffer.appendboolean(this.isResized());
                PreLogUtil_put(stringBuffer.toString(), this, this.COMMAND_ACTION);
                if (this.isResized() || this.fullScreenUtil.isScreenChange(this.isFullScreen)) {
                    this.updateFullScreen();
                }
                AllBinaryMediaManager_setMuted(false);
            } else if (command == gameCommandsFactory.DISPLAY_LOAD_FORM) {
                KeyValuePersistance keyValuePersistance;
                this.pauseAppBackground(false);
                keyValuePersistance = GamePersistanceSingleton_getInstance();
                keyValuePersistance.clear();
                keyValuePersistance.loadAll(this.abeClientInformation);
                if (this.getLoadGameForm() == CommandForm_getNullCommandForm()) {
                    AllBinaryGameLayerManager layerManager;
                    layerManager = this.createGameLayerManager();
                    this.setLoadGameForm((LoadGameForm { }).jinit_LoadGameForm_4(this, JR_lit("Load Game"), layerManager.getBackgroundBasicColor(), layerManager.getForegroundBasicColor()));
                } else {
                    jtemp24 = this.getLoadGameForm();
                    jtemp24.update();
                }
                this.commandAction_2_CommandDisplayable(gameCommandsFactory.SET_MENU_DISPLAYABLE, this.getLoadGameForm());
            } else if (command == gameCommandsFactory.LOAD_FILE) {
                LoadGameForm loadGameForm;
                int index;
                loadGameForm = ((LoadGameForm)(this.getLoadGameForm()));
                index = loadGameForm.getSelectedId();
                if (index != -1) {
                    KeyValuePersistance keyValuePersistance;
                    JObject menuListener;
                    keyValuePersistance = GamePersistanceSingleton_getInstance();
                    this.setStartStateHashtable(keyValuePersistance.get_(index));
                    menuListener = this.getLoadGameForm();
                    ((void (*)(void *))JR_method(menuListener, "close"))(menuListener);
                    jtemp22 = BasicMotionGesturesHandler_getInstance();
                    PreLogUtil_put(jtemp22.toString(), this, this.COMMAND_ACTION);
                    this.commandAction_2_CommandDisplayable(gameCommandsFactory.START_COMMAND, (NullCanvas_jclinit(), NullCanvas_NULL_CANVAS));
                    jtemp23 = BasicMotionGesturesHandler_getInstance();
                    PreLogUtil_put(jtemp23.toString(), this, this.COMMAND_ACTION);
                }
            } else if (command == gameCommandsFactory.DELETE_FILE) {
                LoadGameForm loadGameForm;
                int index;
                loadGameForm = ((LoadGameForm)(this.getLoadGameForm()));
                index = loadGameForm.getSelectedText();
                if (index != -1) {
                    KeyValuePersistance keyValuePersistance;
                    keyValuePersistance = GamePersistanceSingleton_getInstance();
                    keyValuePersistance.delete_(this.abeClientInformation, index);
                    keyValuePersistance.clear();
                    keyValuePersistance.loadAllSize(this.abeClientInformation, 1);
                    jtemp21 = this.getLoadGameForm();
                    jtemp21.update();
                }
            } else if (command == gameCommandsFactory.SAVE) {
                KeyValuePersistance keyValuePersistance;
                keyValuePersistance = GamePersistanceSingleton_getInstance();
                this.pauseAppBackground(false);
                keyValuePersistance.save(this.abeClientInformation, this.getCurrentStateHashtable());
                this.unPauseAppBackground(false);
            } else if (command == (HighScoreUtil_jclinit(), HighScoreUtil_SUBMIT_TEXTBOX_COMMAND)) {
                this.logUtil.putF(JR_lit("Submitted Score"), this, this.COMMAND_ACTION);
                if (JR_isA(displayable, class(HighScoreTextBox))) {
                    HighScoreTextBox highScoreTextBox;
                    highScoreTextBox = ((HighScoreTextBox)(displayable));
                    highScoreTextBox.submitted = 1;
                }
                ((void (*)(void *, bool))JR_method(allbinaryGameCanvasRunnableInterface, "setHighScoreSubmitted"))(allbinaryGameCanvasRunnableInterface, true);
                this.commandAction_2_CommandDisplayable(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS, displayable);
            } else if (command == gameCommandsFactory.DISPLAY_ABOUT) {
                this.aboutCommandProcessor.process(this, gameCommandsFactory.SET_MENU_DISPLAYABLE, this.getAboutCanvas());
            } else if (command == gameCommandsFactory.OPEN_WEB_URL) {
                this.webCommandProcessor.process(this, gameCommandsFactory.OPEN_WEB_URL, (NullCanvas_jclinit(), NullCanvas_NULL_CANVAS));
            } else if (command == gameCommandsFactory.TOGGLE_KEYBOARD) {
                VirtualKeyboardEventHandler virtualKeyboardEventHandler;
                virtualKeyboardEventHandler = VirtualKeyboardEventHandler_getInstance();
                virtualKeyboardEventHandler.fireEvent(virtualKeyboardEventHandler.SHOW_EVENT);
            } else if (this.tsUtil.compareTo(command.getLabel_0(), gameCommandsFactory.TOGGLE_FULLSCREEN.getLabel_0()) == 0) {
                MainFeatureFactory mainFeatureFactory;
                bool isFullScreen;
                mainFeatureFactory = MainFeatureFactory_getInstance();
                isFullScreen = this.features.isFeature(mainFeatureFactory.FULL_SCREEN);
                if (isFullScreen) {
                    this.features.removeDefault(mainFeatureFactory.FULL_SCREEN);
                } else {
                    this.features.addDefault(mainFeatureFactory.FULL_SCREEN);
                }
                this.updateFullScreen();
            }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp39 = (StringMaker { }).jinit_StringMaker_0();
            jtemp38 = jtemp39.append(this.commonStrings.EXCEPTION_LABEL);
            jtemp37 = jtemp38.append(command.getLabel_0());
            this.logUtil.put(jtemp37.toString(), this, this.midletStrings.COMMAND_ACTION, e);
            jtemp40 = GameCommandsFactory_getInstance();
            if (command != jtemp40.EXIT_COMMAND) {
                this.exitProgress(false);
            }
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   void updateFullScreen()
   {
      Display jtemp41;
        MainFeatureFactory mainFeatureFactory;
        bool isFullScreen;
        Displayable displayable;
        mainFeatureFactory = MainFeatureFactory_getInstance();
        isFullScreen = this.features.isFeature(mainFeatureFactory.FULL_SCREEN);
        jtemp41 = this.getDisplay();
        displayable = jtemp41.getCurrent_0();
        if (JR_isA(displayable, class(Canvas))) {
            Canvas canvas;
            canvas = ((Canvas)(displayable));
            canvas.setFullScreenMode_1_boolean(isFullScreen);
        }
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp42;
        jtemp42 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp42.PERFORMANCE_MESSAGE, this);
   }
   virtual MyCanvas getInputMappingInstructionsCanvas()
   {
        return (GameInputMappingInstructionsCanvas { }).jinit_GameInputMappingInstructionsCanvas_2(this, this.createGameLayerManager());
   }
   virtual MyCanvas getInputMappingCanvas()
   {
        return (GameInputMappingCanvas { }).jinit_GameInputMappingCanvas_4(this.abeClientInformation, this, this.createGameLayerManager(), this.getHelpPaintable());
   }
   virtual MyCanvas getAboutCanvas()
   {
      CanvasStrings jtemp43;
      AboutPaintableFactory jtemp44;
        jtemp43 = CanvasStrings_getInstance();
        jtemp44 = AboutPaintableFactory_getInstance();
        return (BasicPaintablesCanvas { }).jinit_BasicPaintablesCanvas_4(this, jtemp43.ABOUT, this.createGameLayerManager(), (void *)(jtemp44.paintableArray));
   }
   virtual HelpPaintable getHelpPaintable()
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual HighScoresCanvas createHighScoresCanvas()
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual void startGameCanvasRunnableInterface()
   {
      StringMaker jtemp45;
      StringMaker jtemp46;
      StringMaker jtemp47;
        ThreadFactoryUtil threadFactoryUtil;
        threadFactoryUtil = ThreadFactoryUtil_getInstance();
        this.thread = threadFactoryUtil.getInstanceGameCanvasRunnable(this.allbinaryGameCanvasRunnableInterface);
        jtemp47 = (StringMaker { }).jinit_StringMaker_0();
        jtemp46 = jtemp47.append(JR_lit("Thread Priority: "));
        jtemp45 = jtemp46.appendint(this.thread.getPriority());
        this.logUtil.putF(jtemp45.toString(), this, JR_lit("startGameCanvasRunnableInterface"));
        ((void (*)(void *, void *))JR_method(this.allbinaryGameCanvasRunnableInterface, "setThread"))(this.allbinaryGameCanvasRunnableInterface, this.thread);
        threadFactoryUtil.start(this.thread);
   }
   virtual void stopGameCanvasRunnableInterface()
   {
      GameNotificationEventHandler jtemp48;
      ColorChangeEventHandler jtemp49;
      StringMaker jtemp50;
      StringMaker jtemp51;
      StringMaker jtemp52;
      ThreadUtil jtemp53;
      MainFeatureFactory jtemp54;
        JObject gameCanvasRunnableInterface;
        ProgressCanvas progressCanvas;
        this.logUtil.putF(this.commonStrings.START, this, this.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE);
        jtemp48 = GameNotificationEventHandler_getInstance();
        jtemp48.removeAllListeners();
        jtemp49 = ColorChangeEventHandler_getInstance();
        jtemp49.removeAllListeners();
        GameEventHandlerUtil_removeAllListeners();
        gameCanvasRunnableInterface = this.allbinaryGameCanvasRunnableInterface;
        if (gameCanvasRunnableInterface != (NullGameCanvasRunnable_jclinit(), NullGameCanvasRunnable_NULL_GAME_CANVAS_RUNNABLE)) {
            jtemp52 = (StringMaker { }).jinit_StringMaker_0();
            jtemp51 = jtemp52.append(JR_lit("Set Running False: "));
            jtemp50 = jtemp51.append(((JString)((void * (*)(void *))JR_method(gameCanvasRunnableInterface, "toString"))(gameCanvasRunnableInterface)));
            this.logUtil.putF(jtemp50.toString(), this, this.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE);
            ((void (*)(void *, bool))JR_method(gameCanvasRunnableInterface, "setRunning"))(gameCanvasRunnableInterface, false);
        } else {
            this.logUtil.putF(JR_lit("StopGame - Could Not Stop"), this, this.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE);
        }
        jtemp53 = ThreadUtil_getInstance();
        jtemp53.join(this.thread);
        progressCanvas = ProgressCanvasFactory_getInstance();
        jtemp54 = MainFeatureFactory_getInstance();
        if (this.features.isFeature(jtemp54.LOAD_ALL)) {
            progressCanvas.addNormalPortion(50, JR_lit("Stopped Game Runnable"));
        } else {
            progressCanvas.addNormalPortion(50, JR_lit("Stopped Main Runnable"));
        }
        this.logUtil.putF(this.commonStrings.END, this, this.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE);
   }
   virtual JObject getGameCanvasRunnableInterface()
   {
        return this.allbinaryGameCanvasRunnableInterface;
   }
   virtual void setGameCanvasRunnableInterface(JObject gameCanvasRunnableInterface)
   {
        this.allbinaryGameCanvasRunnableInterface = gameCanvasRunnableInterface;
   }
   virtual AllBinaryGameLayerManager createGameLayerManager()
   {
      GameTypeFactory jtemp55;
      PlayerTypesFactory jtemp56;
        GameInfo gameInfo;
        jtemp55 = GameTypeFactory_getInstance();
        jtemp56 = PlayerTypesFactory_getInstance();
        gameInfo = (GameInfo { }).jinit_GameInfo_5(jtemp55.SINGLE_PLAYER, (GameMode_jclinit(), GameMode_SERVER), jtemp56.PLAYER_TYPE_ONE, 1, 1);
        return (AllBinaryGameLayerManager { }).jinit_AllBinaryGameLayerManager_3(this.basicColorFactory.BLACK, this.basicColorFactory.WHITE, gameInfo);
   }
   virtual CommandForm getGameOptionsForm()
   {
      GameOptionsFormFactory jtemp57;
        AllBinaryGameLayerManager layerManager;
        layerManager = this.createGameLayerManager();
        jtemp57 = GameOptionsFormFactory_getInstance();
        return jtemp57.init(this, JR_lit("Game Options"), layerManager.getBackgroundBasicColor(), layerManager.getForegroundBasicColor());
   }
   virtual void save()
   {
      GamePersistanceSingleton jtemp58;
        ABHashtable hashtable;
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.SAVE);
        hashtable = this.getCurrentStateHashtable();
        jtemp58 = GamePersistanceSingleton_getInstance();
        jtemp58.save(this.abeClientInformation, hashtable);
   }
   virtual ABHashtable getCurrentStateHashtable()
   {
      StdUtil jtemp59;
        ABHashtable hashtable;
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("getCurrentStateHashtable"));
        jtemp59 = StdUtil_getInstance();
        hashtable = jtemp59.createHashtable();
        if (this.allbinaryGameCanvasRunnableInterface != (NullGameCanvasRunnable_jclinit(), NullGameCanvasRunnable_NULL_GAME_CANVAS_RUNNABLE)) {
            ABHashtable currentHashtable;
            JObject enumeration;
            JObject key;
            currentHashtable = ((ABHashtable)((void * (*)(void *))JR_method(this.allbinaryGameCanvasRunnableInterface, "getCurrentStateHashtable"))(this.allbinaryGameCanvasRunnableInterface));
            enumeration = currentHashtable.keys();
            key = null;
            while (this.enumerationUtil.hasMoreElements(enumeration)) {
                key = this.enumerationUtil.nextElement(enumeration);
                hashtable.put(key, currentHashtable.get_(key));
            }
        }
        return hashtable;
   }
   virtual void setLoadGameForm(LoadGameForm loadGameForm)
   {
        this.loadGameForm = loadGameForm;
   }
   virtual CommandForm getLoadGameForm()
   {
        return this.loadGameForm;
   }
   virtual void setResized(bool resized)
   {
        this.resized = resized;
   }
   virtual bool isResized()
   {
        return this.resized;
   }
   virtual bool isDemoLoading()
   {
      Display jtemp60;
        Displayable displayable;
        if (this.startedBefore) {
            return false;
        }
        jtemp60 = this.getDisplay();
        displayable = jtemp60.getCurrent_0();
        if (JR_isA(displayable, class(DemoCanvas))) {
            DemoCanvas demoCanvas;
            demoCanvas = ((DemoCanvas)(displayable));
            if (demoCanvas.isDemoLoading()) {
                return true;
            }
        }
        return false;
   }
};


void GameMidlet_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


