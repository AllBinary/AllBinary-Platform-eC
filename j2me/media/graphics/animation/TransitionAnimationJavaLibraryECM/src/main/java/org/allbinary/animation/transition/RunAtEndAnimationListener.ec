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
// package org.allbinary.animation.transition
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AnimationListenerInterface"

public class RunAtEndAnimationListener : JObject
{
public:
   JObject runnable;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationListenerInterface") || JObject::jimplements(jname);
   }
   RunAtEndAnimationListener jinit_RunAtEndAnimationListener_1(JObject runnable)
   {
      jinit_JObject_0();
      {
        this.runnable = runnable;
      }
      return this;
   }
   virtual void onPlatformAnimationStart()
   {
   }
   virtual void onPlatformAnimationEnd()
   {
   }
   virtual void onPlatformAnimationRepeat()
   {
   }
};


void RunAtEndAnimationListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


