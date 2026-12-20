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
import "MyCanvas"
import "MenuListener"
import "DisplayChangeEventListener"
import "UpdateMyFontInterface"
import "ScreenRepaintProcessorFactory"
import "Processor"
import "GameInputStrings"
import "BasicColor"
import "PlatformInputMappingFactory"
import "InputToGameKeyMapping"
import "GameKeyFactory"
import "GameKeyEventFactory"
import "DownGameKeyEventHandler"
import "UpGameKeyEventHandler"
import "RepaintBehavior"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "NoMenuInputProcessor"
import "BasicMenuInputProcessor"
import "NullPaintable"
import "Paintable"
import "PaintableForm"
import "Features"
import "InputFeatureFactory"
import "CanvasStrings"
import "NullCommandListener"
import "CommandListener"
import "Font"
import "StringMaker"
import "Rectangle"
import "FormTypeFactory"
import "Graphics"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "DisplayInfoSingleton"
import "DisplayChangeEvent"
import "GameCommandsFactory"
import "ScrollSelectionForm"
import "ScrollSelectionFormNoneFactory"
import "ImmediateCommandFormInputProcessor"
import "BasicArrayListD"
import "FormPaintable"
import "CommandTextItemArrayFactory"
import "AllCommandsVisitor"
import "ABCustomItem"
import "CommandCurrentSelectionFormFactory"
import "StringUtil"
import "PointFactory"
import "BasicMotionGesturesHandler"
import "GameKeyEventHandler"
import "DisplayChangeEventHandler"
import "CommonSeps"
import "GameKey"
import "GameKeyEvent"

public class GameCommandCanvas : MyCanvas
{
public:
   Processor repaintProcessor;
   GameInputStrings gameInputStrings;
   BasicColor foregroundBasicColor;
   BasicColor backgroundBasicColor;
   InputToGameKeyMapping inputToGameKeyMapping;
   GameKeyFactory gameKeyFactory;
   GameKeyEventFactory gameKeyEventFactory;
   DownGameKeyEventHandler downGameKeyEventHandler;
   UpGameKeyEventHandler upGameKeyEventHandler;
   RepaintBehavior repaintBehavior;
   MyFontProcessor updateMyFontProcessor;
   MyFontProcessor myFontProcessor;
   int foregroundColor;
   int backgroundColor;
   BasicMenuInputProcessor menuInputProcessor;
   Paintable menuPaintable;
   PaintableForm menuForm;
   bool isSingleKeyRepeatableProcessing;
   int fontHeight;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "MenuListener") || !strcmp(jname, "DisplayChangeEventListener") || !strcmp(jname, "UpdateMyFontInterface") || !strcmp(jname, "GameKeyEventSourceInterface") || !strcmp(jname, "EventListenerInterface") || MyCanvas::jimplements(jname);
   }

   void jfields_GameCommandCanvas()
   {
      ScreenRepaintProcessorFactory jtemp1;
      PersistentInputMapping jtemp2;
      PlatformInputMappingFactory jtemp3;
      Features jtemp4;
      InputFeatureFactory jtemp5;
    jtemp1 = ScreenRepaintProcessorFactory_getInstance();
    this.repaintProcessor = jtemp1.create(this);
    this.gameInputStrings = GameInputStrings_getInstance();
    jtemp3 = PlatformInputMappingFactory_getInstance();
    jtemp2 = jtemp3.getPersistentInputMappingInstance();
    this.inputToGameKeyMapping = jtemp2.getInputMapping();
    this.gameKeyFactory = GameKeyFactory_getInstance();
    this.gameKeyEventFactory = GameKeyEventFactory_getInstance();
    this.downGameKeyEventHandler = DownGameKeyEventHandler_getInstance();
    this.upGameKeyEventHandler = UpGameKeyEventHandler_getInstance();
    this.updateMyFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    this.menuInputProcessor = NoMenuInputProcessor_getInstance();
    this.menuPaintable = NullPaintable_getInstance();
    this.menuForm = PaintableForm_getNullPaintableForm();
    jtemp5 = InputFeatureFactory_getInstance();
    jtemp4 = Features_getInstance();
    this.isSingleKeyRepeatableProcessing = jtemp4.isFeature(jtemp5.SINGLE_KEY_REPEAT_PRESS);
    this.fontHeight = 0;
   }
   GameCommandCanvas jinit_GameCommandCanvas_4(JObject cmdListener, JString name, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      CanvasStrings jtemp6;
      {
        jtemp6 = CanvasStrings_getInstance();
        jinit_MyCanvas_2(name, jtemp6.EMPTY_CHILD_NAME_LIST);
        jfields_GameCommandCanvas();
        this.repaintBehavior = RepaintBehavior_getInstance();
        this.foregroundBasicColor = foregroundBasicColor;
        this.backgroundBasicColor = backgroundBasicColor;
        this.foregroundColor = this.foregroundBasicColor.intValue();
        this.backgroundColor = this.backgroundBasicColor.intValue();
        this.initCommands(cmdListener);
        if (cmdListener != (NullCommandListener_jclinit(), NullCommandListener_NULL_COMMAND_LISTENER)) {
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                this.initMenu();
                this.repaintProcessor.process();
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                JR_throw((RuntimeException { }).jinit_RuntimeException_0());
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
        }
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      FormTypeFactory jtemp13;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            Font font;
            Rectangle rectangle;
            font = graphics.getFont_0();
            jtemp12 = (StringMaker { }).jinit_StringMaker_0();
            jtemp11 = jtemp12.append(this.commonStrings.START);
            jtemp10 = jtemp11.append(this.canvasStrings.FD_WIDTH);
            jtemp9 = jtemp10.appendint(MyFontProcessor_defaultCharWidth(font));
            jtemp8 = jtemp9.append(this.canvasStrings.FD_HEIGHT);
            jtemp7 = jtemp8.appendint(font.getHeight_0());
            this.logUtil.putF(jtemp7.toString(), this, this.canvasStrings.UPDATE_MEASUREMENT);
            this.fontHeight = font.getHeight_0();
            rectangle = this.createRectangle(this.menuForm.size());
            jtemp13 = FormTypeFactory_getInstance();
            this.menuForm.init(rectangle, jtemp13.VERTICAL_CENTER_FORM);
            this.update();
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
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp14;
        jtemp14 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp14.PERFORMANCE_MESSAGE, this);
   }
   virtual void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
   {
      StringMaker jtemp15;
      StringMaker jtemp16;
      StringMaker jtemp17;
      DisplayInfoSingleton jtemp18;
        jtemp18 = DisplayInfoSingleton_getInstance();
        jtemp17 = (StringMaker { }).jinit_StringMaker_0();
        jtemp16 = jtemp17.append(this.commonStrings.START);
        jtemp15 = jtemp16.append(jtemp18.toString());
        this.logUtil.putF(jtemp15.toString(), this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT);
        this.myFontProcessor = this.updateMyFontProcessor;
   }
   virtual void initCommands(JObject cmdListener)
   {
      GameCommandsFactory jtemp19;
        this.removeAllCommands();
        jtemp19 = GameCommandsFactory_getInstance();
        this.addCommand_1_Command(jtemp19.CLOSE_AND_SHOW_GAME_CANVAS);
        this.setCommandListener_1_CommandListener(cmdListener);
   }
   virtual void initMenu()
   {
        ScrollSelectionForm form;
        form = this.createForm();
        this.menuForm = form;
        if (form != ScrollSelectionFormNoneFactory_getInstance()) {
            this.setMenuInputProcessor((ImmediateCommandFormInputProcessor { }).jinit_ImmediateCommandFormInputProcessor_4((BasicArrayListD { }).jinit_BasicArrayListD_0(), -1, this, form));
            this.menuPaintable = (FormPaintable { }).jinit_FormPaintable_1(form);
        }
        this.repaintBehavior.onChangeRepaint(this);
   }
   virtual ScrollSelectionForm createForm()
   {
      CommandTextItemArrayFactory jtemp20;
      StringUtil jtemp21;
      FormTypeFactory jtemp22;
        ABCustomItem * items;
        Rectangle rectangle;
        jtemp20 = (CommandTextItemArrayFactory { }).jinit_CommandTextItemArrayFactory_1((AllCommandsVisitor { }).jinit_AllCommandsVisitor_0());
        items = (void *)(jtemp20.getInstance3(this.getCommandStack(), this.backgroundBasicColor, this.foregroundBasicColor));
        rectangle = this.createRectangle(JR_len(items));
        jtemp21 = StringUtil_getInstance();
        jtemp22 = FormTypeFactory_getInstance();
        return CommandCurrentSelectionFormFactory_getInstance8(jtemp21.EMPTY_STRING, (void *)(items), rectangle, jtemp22.VERTICAL_CENTER_FORM, 15, false, this.backgroundBasicColor, this.foregroundBasicColor);
   }
   virtual Rectangle createRectangle(int size)
   {
        int height;
        int startY;
        PointFactory pointFactory;
        Rectangle rectangle;
        height = size * this.fontHeight;
        startY = (this.displayInfo.getLastHeight() * 2 / 3) - height;
        pointFactory = PointFactory_getInstance();
        rectangle = (Rectangle { }).jinit_Rectangle_3(pointFactory.createXY(30, startY), this.displayInfo.getLastWidth() - 30, startY);
        return rectangle;
   }
   virtual void open()
   {
      BasicMotionGesturesHandler jtemp23;
      GameKeyEventHandler jtemp24;
      DisplayChangeEventHandler jtemp25;
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("open"));
        jtemp23 = BasicMotionGesturesHandler_getInstance();
        jtemp23.addListenerInterface(this.getMenuInputProcessor());
        jtemp24 = GameKeyEventHandler_getInstance();
        jtemp24.addListener(this.getMenuInputProcessor());
        jtemp25 = DisplayChangeEventHandler_getInstance();
        jtemp25.addListenerInterface(this);
   }
   virtual void close()
   {
      BasicMotionGesturesHandler jtemp26;
      GameKeyEventHandler jtemp27;
      DisplayChangeEventHandler jtemp28;
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CLOSE);
        jtemp26 = BasicMotionGesturesHandler_getInstance();
        jtemp26.removeListener(this.getMenuInputProcessor());
        jtemp27 = GameKeyEventHandler_getInstance();
        jtemp27.removeListener(this.getMenuInputProcessor());
        jtemp28 = DisplayChangeEventHandler_getInstance();
        jtemp28.removeListener(this);
   }
   virtual void update()
   {
        this.repaintProcessor.process();
   }
   virtual int getSourceId()
   {
        return GameCommandCanvas_id;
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
      StringMaker jtemp29;
      StringMaker jtemp30;
      StringMaker jtemp31;
      CommonSeps jtemp32;
        jtemp32 = CommonSeps_getInstance();
        jtemp31 = (StringMaker { }).jinit_StringMaker_0();
        jtemp30 = jtemp31.append(jtemp32.SPACE);
        jtemp29 = jtemp30.appendint(keyCode);
        this.logUtil.putF(jtemp29.toString(), this, this.gameInputStrings.KEY_PRESSED);
        this.addGameKeyEvent(keyCode, 0, false);
   }
   virtual void keyReleasedByDevice(int keyCode, int deviceId)
   {
        this.removeGameKeyEvent(keyCode, deviceId, false);
   }
   virtual void keyRepeatedByDevice(int keyCode, int deviceId)
   {
        if (this.isSingleKeyRepeatableProcessing) {
            this.addGameKeyEvent(keyCode, deviceId, true);
        }
   }
   void addGameKeyEvent(int keyCode, int deviceId, bool repeated)
   {
      StringMaker jtemp33;
      StringMaker jtemp34;
      StringMaker jtemp35;
      DownGameKeyEventHandlerBase jtemp36;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            GameKey gameKey;
            gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this, keyCode);
            if (gameKey != this.gameKeyFactory.NONE) {
                GameKeyEvent gameKeyEvent;
                gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this, gameKey);
                this.downGameKeyEventHandler.fireEvent(gameKeyEvent);
                jtemp36 = this.downGameKeyEventHandler.getInstanceForDevice(deviceId);
                jtemp36.fireEvent(gameKeyEvent);
            } else {
                jtemp35 = (StringMaker { }).jinit_StringMaker_0();
                jtemp34 = jtemp35.append(this.gameInputStrings.NO_KEY);
                jtemp33 = jtemp34.appendint(keyCode);
                this.logUtil.putF(jtemp33.toString(), this, this.gameInputStrings.ADD_KEY_EVENT);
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
   void removeGameKeyEvent(int keyCode, int deviceId, bool repeated)
   {
      StringMaker jtemp37;
      StringMaker jtemp38;
      StringMaker jtemp39;
      UpGameKeyEventHandlerBase jtemp40;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            GameKey gameKey;
            gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this, keyCode);
            if (gameKey != this.gameKeyFactory.NONE) {
                GameKeyEvent gameKeyEvent;
                gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this, gameKey);
                this.upGameKeyEventHandler.fireEvent(gameKeyEvent);
                jtemp40 = this.upGameKeyEventHandler.getInstanceForDevice(deviceId);
                jtemp40.fireEvent(gameKeyEvent);
            } else {
                jtemp39 = (StringMaker { }).jinit_StringMaker_0();
                jtemp38 = jtemp39.append(this.gameInputStrings.NO_KEY);
                jtemp37 = jtemp38.appendint(keyCode);
                this.logUtil.putF(jtemp37.toString(), this, this.gameInputStrings.REMOVE_KEY_EVENT);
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
   virtual void paint_1_Graphics(Graphics graphics)
   {
        this.myFontProcessor.process(graphics);
        this.menuPaintable.paint(graphics);
        this.repaintBehavior.repaint(this);
   }
   void setMenuInputProcessor(BasicMenuInputProcessor menuInputProcessor)
   {
        this.menuInputProcessor = menuInputProcessor;
   }
   virtual BasicMenuInputProcessor getMenuInputProcessor()
   {
        return this.menuInputProcessor;
   }
};

int GameCommandCanvas_id = 0;

void GameCommandCanvas_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


