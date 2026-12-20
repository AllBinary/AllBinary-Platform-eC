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
import "LogUtil"
import "CommonStrings"
import "DemoGameMidlet"
import "ABHashtable"
import "DemoGameMidletEvent"
import "DemoGameMidletStateFactory"
import "ProgressCanvasFactory"
import "ProgressCanvas"
import "MyCommandsFactory"
import "DemoGameMidletEventHandler"

public class CreateGameRunnable : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   DemoGameMidlet demoGameMidlet;
   ABHashtable hashtable;
   DemoGameMidletEvent startGameMidletEvent;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Runnable") || JObject::jimplements(jname);
   }

   void jfields_CreateGameRunnable()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   CreateGameRunnable jinit_CreateGameRunnable_2(DemoGameMidlet demoGameMidlet, ABHashtable hashtable)
   {
      DemoGameMidletStateFactory jtemp1;
      jinit_JObject_0();
      jfields_CreateGameRunnable();
      {
        this.demoGameMidlet = demoGameMidlet;
        this.hashtable = hashtable;
        jtemp1 = DemoGameMidletStateFactory_getInstance();
        this.startGameMidletEvent = (DemoGameMidletEvent { }).jinit_DemoGameMidletEvent_2(this, jtemp1.START_GAME);
      }
      return this;
   }
   virtual void run()
   {
      MyCommandsFactory jtemp2;
      JObject jtemp3;
      DemoGameMidletEventHandler jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            ProgressCanvas progressCanvas;
            this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
            progressCanvas = ProgressCanvasFactory_getInstance();
            jtemp2 = MyCommandsFactory_getInstance();
            this.demoGameMidlet.commandAction_2_CommandDisplayable(jtemp2.SET_DISPLAYABLE, progressCanvas);
            this.demoGameMidlet.stopGameCanvasRunnableInterface();
            this.demoGameMidlet.setGameCanvasRunnableInterface(this.demoGameMidlet.createGameCanvasRunnableInterface());
            jtemp3 = this.demoGameMidlet.getGameCanvasRunnableInterface();
            ((void (*)(void *, void *))JR_method(jtemp3, "setLoadStateHashtable"))(jtemp3, this.hashtable);
            this.demoGameMidlet.startGameCanvasRunnableInterface();
            jtemp4 = DemoGameMidletEventHandler_getInstance();
            jtemp4.fireEvent(this.startGameMidletEvent);
            this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void CreateGameRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


