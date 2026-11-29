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
// package org.allbinary.debug
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DebugInterface"

public class NoDebug : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DebugInterface") || JObject::jimplements(jname);
   }

   NoDebug jinit_NoDebug_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void start()
   {
   }
   virtual void stop()
   {
   }
   virtual int64 getMaxTime()
   {
        return 10000LL;
   }
   virtual int64 getStartTime()
   {
        return 0LL;
   }
   virtual bool isRunning()
   {
        return false;
   }
};

JObject NoDebug_SINGLETON;

void NoDebug_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NoDebug_SINGLETON = (NoDebug { }).jinit_NoDebug_0();
}

JObject NoDebug_getInstance()
{
        return (NoDebug_jclinit(), NoDebug_SINGLETON);
}


