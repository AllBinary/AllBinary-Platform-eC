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
// package org.allbinary.game
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "IntermissionInterface"
import "TimeDelayHelper"
import "NullIntermissionEnableListener"
import "IntermissionEnableListenerInterface"

public class Intermission : JObject
{
public:
   bool enabled;
   TimeDelayHelper timeElapsedHelper;
   JObject intermissionEnableListener;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "IntermissionInterface") || JObject::jimplements(jname);
   }

   void jfields_Intermission()
   {
    this.timeElapsedHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(0);
    this.intermissionEnableListener = NullIntermissionEnableListener_getInstance();
   }
   Intermission jinit_Intermission_0()
   {
      jinit_JObject_0();
      jfields_Intermission();
      {
      }
      return this;
   }
   virtual void setListener(JObject enableListener)
   {
        this.intermissionEnableListener = enableListener;
   }
   virtual TimeDelayHelper getTimeDelayHelper()
   {
        return this.timeElapsedHelper;
   }
   virtual void setEnabled(bool enabled)
   {
      TimeDelayHelper jtemp1;
        this.enabled = enabled;
        if (this.isEnabled()) {
            jtemp1 = this.getTimeDelayHelper();
            jtemp1.setStartTimeTNT();
        }
        ((void (*)(void *, bool))JR_method(this.intermissionEnableListener, "notifyIntermission"))(this.intermissionEnableListener, enabled);
   }
   virtual bool isEnabled()
   {
        return this.enabled;
   }
};


void Intermission_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


