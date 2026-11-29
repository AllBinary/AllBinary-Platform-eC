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
// package org.allbinary.game.init
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameInitializedListenerInterface"
import "LogUtil"
import "SWTJOGLProcessor"
import "GameInitializedEventHandler"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "CommonStrings"
import "FeatureResourceInitializationUtil"
import "GameInitializedEvent"

public class DefaultGameInitializationListener : JObject
{
public:
   LogUtil logUtil;
   SWTJOGLProcessor swtJOGLProcessor;
   bool firstTime;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GameInitializedListenerInterface") || !strcmp(jname, "EventListenerInterface") || JObject::jimplements(jname);
   }

   void jfields_DefaultGameInitializationListener()
   {
    this.logUtil = LogUtil_getInstance();
    this.swtJOGLProcessor = SWTJOGLProcessor_getInstance();
    this.firstTime = true;
   }
   DefaultGameInitializationListener jinit_DefaultGameInitializationListener_0()
   {
      jinit_JObject_0();
      jfields_DefaultGameInitializationListener();
      {
        GameInitializedEventHandler gameInitializedEventHandler;
        gameInitializedEventHandler = GameInitializedEventHandler_getInstance();
        gameInitializedEventHandler.removeAllListeners();
        gameInitializedEventHandler.addListenerInterface(((JObject)(this)));
      }
      return this;
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp1;
        jtemp1 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp1.PERFORMANCE_MESSAGE, this);
   }
   virtual void onGameInitialized(GameInitializedEvent gameInitializedEvent)
   {
      FeatureResourceInitializationUtil jtemp2;
        JString ON_GAME_INITIALIZED;
        CommonStrings commonStrings;
        ON_GAME_INITIALIZED = JR_lit("onGameInitialized");
        commonStrings = CommonStrings_getInstance();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.logUtil.putF(commonStrings.START, this, ON_GAME_INITIALIZED);
            while (!this.swtJOGLProcessor.isHolderCreated()) {
                this.logUtil.putF(commonStrings.UPDATE, this, ON_GAME_INITIALIZED);
                Thread_sleep_1(20);
            }
            jtemp2 = FeatureResourceInitializationUtil_getInstance();
            jtemp2.init(gameInitializedEvent.getLevel());
            if (this.firstTime) {
                this.firstTime = false;
            } else {
                this.swtJOGLProcessor.onSurfaceChanged_0();
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(commonStrings.EXCEPTION, this, ON_GAME_INITIALIZED, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void DefaultGameInitializationListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


