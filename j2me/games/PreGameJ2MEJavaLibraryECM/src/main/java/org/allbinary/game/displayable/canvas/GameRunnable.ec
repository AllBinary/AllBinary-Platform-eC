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
import "DisplayInfoSingleton"

public class GameRunnable : JObject
{
public:
   int WAIT;
   int FAST;
   int64 waitInMillis;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Runnable") || JObject::jimplements(jname);
   }

   void jfields_GameRunnable()
   {
    this.WAIT = 240;
    this.FAST = 60;
    this.waitInMillis = ((int64) this.WAIT);
   }
   GameRunnable jinit_GameRunnable_0()
   {
      jinit_JObject_0();
      jfields_GameRunnable();
      {
      }
      return this;
   }
   virtual void run()
   {
      DisplayInfoSingleton jtemp1;
        jtemp1 = DisplayInfoSingleton_getInstance();
        jtemp1.process();
   }
   virtual void processLoopSleep()
   {
        Thread_sleep_1(this.waitInMillis);
   }
};


void GameRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


