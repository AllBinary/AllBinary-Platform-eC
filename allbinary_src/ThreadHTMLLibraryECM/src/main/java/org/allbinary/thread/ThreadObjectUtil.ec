// Generated Code Do Not Modify
// package org.allbinary.thread
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullPriorityRunnable"
import "PriorityRunnable"

public class ThreadObjectUtil : JObject
{
public:
   JObject NULL_PRIORITY_RUNNABLE;

   void jfields_ThreadObjectUtil()
   {
    this.NULL_PRIORITY_RUNNABLE = (NullPriorityRunnable { }).jinit_NullPriorityRunnable_0();
   }

   ThreadObjectUtil jinit_ThreadObjectUtil_0()
   {
      jinit_JObject_0();
      jfields_ThreadObjectUtil();
      return this;
   }
   virtual void notifyObject(JObject anyType)
   {
   }
   virtual void waitObject(JObject anyType)
   {
   }
   virtual void waitObjectFor(JObject anyType, int64 delay)
   {
   }
   virtual void processThread(JObject runnable)
   {
        ((void (*)(void *))JR_method(runnable, "run"))(runnable);
   }
};

ThreadObjectUtil ThreadObjectUtil_instance;

void ThreadObjectUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ThreadObjectUtil_instance = (ThreadObjectUtil { }).jinit_ThreadObjectUtil_0();
}

ThreadObjectUtil ThreadObjectUtil_getInstance()
{
        return (ThreadObjectUtil_jclinit(), ThreadObjectUtil_instance);
}


