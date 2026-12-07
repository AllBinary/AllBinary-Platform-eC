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
import "AllBinaryGameCanvas"
import "DownGameKeyEventHandler"
import "UpGameKeyEventHandler"
import "DownKeyEventHandler"
import "SmallIntegerSingletonFactory"
import "PlatformInputMappingFactory"
import "InputToGameKeyMapping"
import "GameKeyFactory"
import "GameKey"
import "GameKeyEventFactory"
import "StringMaker"
import "GameKeyEvent"
import "Canvas"
import "GameKeyEventSourceInterface"

public class GameCanvasInputProcessor : InputProcessor
{
public:
   LogUtil logUtil;
   AllBinaryGameCanvas allBinaryGameCanvas;
   DownGameKeyEventHandler downGameKeyEventHandler;
   UpGameKeyEventHandler upGameKeyEventHandler;
   DownKeyEventHandler downKeyEventHandler;
   SmallIntegerSingletonFactory smallIntegerSingletonFactory;
   InputToGameKeyMapping inputToGameKeyMapping;
   GameKey NONE;
   GameKeyEventFactory gameKeyEventFactory;

   void jfields_GameCanvasInputProcessor()
   {
      PersistentInputMapping jtemp1;
      PlatformInputMappingFactory jtemp2;
      GameKeyFactory jtemp3;
    this.logUtil = LogUtil_getInstance();
    this.downGameKeyEventHandler = DownGameKeyEventHandler_getInstance();
    this.upGameKeyEventHandler = UpGameKeyEventHandler_getInstance();
    this.downKeyEventHandler = DownKeyEventHandler_getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
    jtemp2 = PlatformInputMappingFactory_getInstance();
    jtemp1 = jtemp2.getPersistentInputMappingInstance();
    this.inputToGameKeyMapping = jtemp1.getInputMapping();
    jtemp3 = GameKeyFactory_getInstance();
    this.NONE = jtemp3.NONE;
    this.gameKeyEventFactory = GameKeyEventFactory_getInstance();
   }
   GameCanvasInputProcessor jinit_GameCanvasInputProcessor_1(AllBinaryGameCanvas allBinaryGameCanvas)
   {
      jinit_InputProcessor_0();
      jfields_GameCanvasInputProcessor();
      {
        this.allBinaryGameCanvas = allBinaryGameCanvas;
        this.inputToGameKeyMapping.init(this.allBinaryGameCanvas);
      }
      return this;
   }
   virtual void keyPressedByDevice(int keyCode, int deviceId)
   {
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      DownGameKeyEventHandlerBase jtemp7;
      DownKeyEventHandlerBase jtemp8;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            GameKey gameKey;
            Integer keyCodeAsInteger;
            gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this.allBinaryGameCanvas, keyCode);
            if (gameKey != this.NONE) {
                GameKeyEvent gameKeyEvent;
                gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this.allBinaryGameCanvas, gameKey);
                this.downGameKeyEventHandler.fireEvent(gameKeyEvent);
                jtemp7 = this.downGameKeyEventHandler.getInstanceForDevice(deviceId);
                jtemp7.fireEvent(gameKeyEvent);
            } else {
                jtemp6 = (StringMaker { }).jinit_StringMaker_0();
                jtemp5 = jtemp6.append(this.gameInputStrings.NO_KEY);
                jtemp4 = jtemp5.appendint(keyCode);
                this.logUtil.putF(jtemp4.toString(), this, this.gameInputStrings.ADD_KEY_EVENT);
            }
            keyCodeAsInteger = this.smallIntegerSingletonFactory.getAtNoThrow(keyCode);
            this.downKeyEventHandler.fireEventI(keyCodeAsInteger);
            jtemp8 = this.downKeyEventHandler.getInstanceForDevice(deviceId);
            jtemp8.fireEventI(keyCodeAsInteger);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(JR_lit("Key Event Error"), this, this.gameInputStrings.ADD_KEY_EVENT, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void keyReleasedByDevice(Canvas canvas, int keyCode, int deviceId)
   {
        this.removeGameKeyEvent(canvas, keyCode, deviceId, false);
   }
   void removeGameKeyEvent(Canvas canvas, int keyCode, int deviceId, bool repeated)
   {
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      UpGameKeyEventHandlerBase jtemp12;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            GameKey gameKey;
            gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(canvas, keyCode);
            if (gameKey != this.NONE) {
                JObject gameKeyEventSourceInterface;
                GameKeyEvent gameKeyEvent;
                gameKeyEventSourceInterface = ((JObject)(canvas));
                gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(gameKeyEventSourceInterface, gameKey);
                this.upGameKeyEventHandler.fireEvent(gameKeyEvent);
                jtemp12 = this.upGameKeyEventHandler.getInstanceForDevice(deviceId);
                jtemp12.fireEvent(gameKeyEvent);
            } else {
                jtemp11 = (StringMaker { }).jinit_StringMaker_0();
                jtemp10 = jtemp11.append(this.gameInputStrings.NO_KEY);
                jtemp9 = jtemp10.appendint(keyCode);
                this.logUtil.putF(jtemp9.toString(), this, this.gameInputStrings.REMOVE_KEY_EVENT);
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(JR_lit("Key Event Error"), this, this.gameInputStrings.REMOVE_KEY_EVENT, e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void GameCanvasInputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


