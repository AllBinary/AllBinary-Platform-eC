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
// package org.allbinary.thread
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"

public class ThreadUtil : JObject
{
public:
   LogUtil logUtil;
   JString JOIN;

   void jfields_ThreadUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.JOIN = JR_lit("join");
   }

   ThreadUtil jinit_ThreadUtil_0()
   {
      jinit_JObject_0();
      jfields_ThreadUtil();
      return this;
   }
   virtual bool isRunning(Thread thread)
   {
        if (thread != null && thread.isAlive()) {
            return true;
        } else {
            return false;
        }
   }
   virtual void join(Thread thread)
   {
      ThreadUtil jtemp1;
        jtemp1 = ThreadUtil_getInstance();
        if (jtemp1.isRunning(thread)) {
            this.logUtil.putF(JR_lit("Waiting for Thread To Join/End"), this, this.JOIN);
            thread.join();
        }
   }
};

ThreadUtil ThreadUtil_instance;

void ThreadUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ThreadUtil_instance = (ThreadUtil { }).jinit_ThreadUtil_0();
}

ThreadUtil ThreadUtil_getInstance()
{
        return (ThreadUtil_jclinit(), ThreadUtil_instance);
}


