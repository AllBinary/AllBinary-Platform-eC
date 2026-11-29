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
import "Debug"

public class AndroidDebug : JObject
{
public:
   int64 startTime;
   bool running;
   int bufferSize;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DebugInterface") || JObject::jimplements(jname);
   }

   void jfields_AndroidDebug()
   {
    this.startTime = (Long_jclinit(), Long_MAX_VALUE);
    this.running = false;
    this.bufferSize = 32 * 1024 * 1024;
   }

   AndroidDebug jinit_AndroidDebug_0()
   {
      jinit_JObject_0();
      jfields_AndroidDebug();
      return this;
   }
   virtual void start()
   {
        this.setStartTime(JR_currentTimeMillis());
        Debug_startMethodTracing(JR_lit("trace"), this.bufferSize);
        this.setRunning(true);
   }
   virtual void stop()
   {
        this.startTime = (Long_jclinit(), Long_MAX_VALUE);
        Debug_stopMethodTracing();
        this.setRunning(false);
   }
   virtual int64 getMaxTime()
   {
        return 120000LL;
   }
   void setStartTime(int64 startTime)
   {
        this.startTime = startTime;
   }
   virtual int64 getStartTime()
   {
        return this.startTime;
   }
   void setRunning(bool running)
   {
        this.running = running;
   }
   virtual bool isRunning()
   {
        return this.running;
   }
};


void AndroidDebug_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


