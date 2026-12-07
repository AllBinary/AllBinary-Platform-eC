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
import "InputProcessor"
import "LogUtil"
import "CommonStrings"
import "GameKeyEventFactory"
import "DownKeyEventHandler"
import "UpGameKeyEventHandler"
import "InputFactory"
import "PlatformKeyFactory"
import "AllBinaryGameCanvas"
import "PreLogUtil"
import "StringMaker"
import "CommonSeps"
import "Input"
import "GameKeyEvent"
import "GameKeyFactory"
import "GameKey"
import "GameKeyEventSourceInterface"
import "Canvas"

public class FormInputProcessor : InputProcessor
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   GameKeyEventFactory gameKeyEventFactory;
   DownKeyEventHandler downKeyEventHandler;
   UpGameKeyEventHandler upGameKeyEventHandler;
   InputFactory inputFactory;
   PlatformKeyFactory platformKeyFactory;
   AllBinaryGameCanvas allBinaryGameCanvas;

   void jfields_FormInputProcessor()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.gameKeyEventFactory = GameKeyEventFactory_getInstance();
    this.downKeyEventHandler = DownKeyEventHandler_getInstance();
    this.upGameKeyEventHandler = UpGameKeyEventHandler_getInstance();
    this.inputFactory = InputFactory_getInstance();
    this.platformKeyFactory = PlatformKeyFactory_getInstance();
   }
   FormInputProcessor jinit_FormInputProcessor_1(AllBinaryGameCanvas allBinaryGameCanvas)
   {
      jinit_InputProcessor_0();
      jfields_FormInputProcessor();
      {
        this.allBinaryGameCanvas = allBinaryGameCanvas;
      }
      return this;
   }
   virtual void keyPressedByDevice(int keyCode, int deviceId)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      CommonSeps jtemp7;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Input input;
            GameKeyEvent gameKeyEvent;
            jtemp6 = (StringMaker { }).jinit_StringMaker_0();
            jtemp7 = CommonSeps_getInstance();
            jtemp5 = jtemp6.append(this.inputFactory.KEY_CODE_LABEL);
            jtemp4 = jtemp5.appendint(keyCode);
            jtemp3 = jtemp4.append(jtemp7.SPACE);
            jtemp2 = jtemp3.append(this.inputFactory.DEVICE_ID_LABEL);
            jtemp1 = jtemp2.appendint(deviceId);
            PreLogUtil_put(jtemp1.toString(), this, this.gameInputStrings.KEY_PRESSED);
            input = this.inputFactory.getInstanceById(keyCode);
            gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this.allBinaryGameCanvas, input);
            this.downKeyEventHandler.fireEventForGameKeyEvent(gameKeyEvent);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.ADD_KEY_EVENT, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void keyReleasedByDevice(Canvas canvas, int keyCode, int deviceId)
   {
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      CommonSeps jtemp14;
      GameKeyFactory jtemp15;
      UpGameKeyEventHandlerBase jtemp16;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            Input input;
            input = this.inputFactory.getInstanceById(keyCode);
            if (this.platformKeyFactory.isEnter(input)) {
                GameKey gameKey;
                JObject gameKeyEventSourceInterface;
                GameKeyEvent gameKeyEvent;
                jtemp13 = (StringMaker { }).jinit_StringMaker_0();
                jtemp14 = CommonSeps_getInstance();
                jtemp12 = jtemp13.append(this.inputFactory.KEY_CODE_LABEL);
                jtemp11 = jtemp12.appendint(keyCode);
                jtemp10 = jtemp11.append(jtemp14.SPACE);
                jtemp9 = jtemp10.append(this.inputFactory.DEVICE_ID_LABEL);
                jtemp8 = jtemp9.appendint(deviceId);
                PreLogUtil_put(jtemp8.toString(), this, this.gameInputStrings.KEY_RELEASED);
                jtemp15 = GameKeyFactory_getInstance();
                gameKey = jtemp15.KEY_NUM0;
                gameKeyEventSourceInterface = ((JObject)(canvas));
                gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(gameKeyEventSourceInterface, gameKey);
                this.upGameKeyEventHandler.fireEvent(gameKeyEvent);
                jtemp16 = this.upGameKeyEventHandler.getInstanceForDevice(deviceId);
                jtemp16.fireEvent(gameKeyEvent);
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.ADD_KEY_EVENT, e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void FormInputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


