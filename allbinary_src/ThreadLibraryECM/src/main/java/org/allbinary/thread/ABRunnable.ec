/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.thread
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RunnableInterface"

public class ABRunnable : JObject
{
public:
   bool running;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RunnableInterface") || !strcmp(jname, "Runnable") || JObject::jimplements(jname);
   }

   void jfields_ABRunnable()
   {
    this.running = false;
   }

   ABRunnable jinit_ABRunnable_0()
   {
      jinit_JObject_0();
      jfields_ABRunnable();
      return this;
   }
   virtual void setThread(Thread thread)
   {
   }
   virtual bool isRunning()
   {
        return this.running;
   }
   virtual void setRunning(bool running)
   {
        this.running = running;
   }
   virtual void run()
   {
   }
   virtual int getType()
   {
        return -1;
   }
};


void ABRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


