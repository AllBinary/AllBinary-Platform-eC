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
// package org.allbinary.game.tracking
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventObjectFactoryInterface"
import "TrackingEvent"
import "TrackingEventHandler"
import "AllBinaryEventObject"

public class TrackingEventFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AllBinaryEventObjectFactoryInterface") || JObject::jimplements(jname);
   }
   TrackingEventFactory jinit_TrackingEventFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual AllBinaryEventObject getInstance()
   {
        return (TrackingEvent { }).jinit_TrackingEvent_1(TrackingEventHandler_getInstance());
   }
};


void TrackingEventFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


