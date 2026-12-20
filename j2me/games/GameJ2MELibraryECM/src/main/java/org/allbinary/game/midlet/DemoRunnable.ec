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
import "DemoGameMidletEvent"
import "DemoGameMidletStateFactory"
import "StringMaker"
import "CommonLabels"
import "MyCommandsFactory"
import "ProgressCanvasFactory"
import "DemoGameMidletEventHandler"

public class DemoRunnable : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   DemoGameMidlet demoGameMidlet;
   DemoGameMidletEvent startDemoGameMidletEvent;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Runnable") || JObject::jimplements(jname);
   }

   void jfields_DemoRunnable()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   DemoRunnable jinit_DemoRunnable_1(DemoGameMidlet demoGameMidlet)
   {
      DemoGameMidletStateFactory jtemp1;
      jinit_JObject_0();
      jfields_DemoRunnable();
      {
        this.demoGameMidlet = demoGameMidlet;
        jtemp1 = DemoGameMidletStateFactory_getInstance();
        this.startDemoGameMidletEvent = (DemoGameMidletEvent { }).jinit_DemoGameMidletEvent_2(this.demoGameMidlet, jtemp1.START_DEMO);
      }
      return this;
   }
   virtual void run()
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      CommonLabels jtemp5;
      MyCommandsFactory jtemp6;
      DemoGameMidletEventHandler jtemp7;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp5 = CommonLabels_getInstance();
            jtemp4 = (StringMaker { }).jinit_StringMaker_0();
            jtemp3 = jtemp4.append(jtemp5.START_LABEL);
            jtemp2 = jtemp3.append(JR_lit("GameCanvasRunnableInterface"));
            this.logUtil.putF(jtemp2.toString(), this, this.commonStrings.RUN);
            jtemp6 = MyCommandsFactory_getInstance();
            this.demoGameMidlet.commandAction_2_CommandDisplayable(jtemp6.SET_DISPLAYABLE, ProgressCanvasFactory_getInstance());
            this.demoGameMidlet.setGameCanvasRunnableInterface(this.demoGameMidlet.createDemoGameCanvasRunnableInterface());
            this.demoGameMidlet.demoSetup();
            jtemp7 = DemoGameMidletEventHandler_getInstance();
            jtemp7.fireEvent(this.startDemoGameMidletEvent);
            this.demoGameMidlet.startGameCanvasRunnableInterface();
            this.demoGameMidlet.postDemoSetup();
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


void DemoRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


