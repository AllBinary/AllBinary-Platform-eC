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
// package org.allbinary.input.motion.button
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Input"
import "GameKeyEventSourceInterface"
import "LogUtil"
import "GameKeyEventFactory"
import "GameKeyEvent"
import "InputFactory"
import "GameKey"
import "CommonStrings"
import "InputToGameKeyMapping"

public class TouchButtonInput : Input
{
public:
   LogUtil logUtil;
   GameKeyEventFactory gameKeyEventFactory;
   int TOUCH_BUTTON_SOURCE_ID;
   GameKeyEvent gameKeyEvent;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GameKeyEventSourceInterface") || Input::jimplements(jname);
   }

   void jfields_TouchButtonInput()
   {
    this.logUtil = LogUtil_getInstance();
    this.gameKeyEventFactory = GameKeyEventFactory_getInstance();
    this.TOUCH_BUTTON_SOURCE_ID = this.gameKeyEventFactory.TOUCH_BUTTON_SOURCE_ID;
    this.gameKeyEvent = (GameKeyEvent_jclinit(), GameKeyEvent_NONE);
   }
   TouchButtonInput jinit_TouchButtonInput_2(int id, JString name)
   {
      {
        InputFactory inputFactory;
        jinit_Input_2(id, name);
        jfields_TouchButtonInput();
        inputFactory = InputFactory_getInstance();
        inputFactory.add(this.getId(), this);
      }
      return this;
   }
   virtual void update(InputToGameKeyMapping inputToGameKeyMapping)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            GameKey gameKey;
            gameKey = inputToGameKeyMapping.getInstance1(this.getId());
            this.gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this, gameKey);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.UPDATE, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual int getSourceId()
   {
        return this.TOUCH_BUTTON_SOURCE_ID;
   }
   virtual GameKeyEvent getGameKeyEvent()
   {
        return this.gameKeyEvent;
   }
};


void TouchButtonInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


