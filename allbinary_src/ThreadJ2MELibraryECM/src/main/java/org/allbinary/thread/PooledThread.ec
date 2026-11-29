/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import "CommonStrings"
import "ThreadObjectUtil"
import "ThreadPool"
import "StringMaker"
import "StringUtil"

public class PooledThread : Thread
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   ThreadObjectUtil threadObjectUtil;
   ThreadPool threadPool;
   JString INTERRUPT_EXCEPTION;

   void jfields_PooledThread()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.threadObjectUtil = ThreadObjectUtil_getInstance();
    this.INTERRUPT_EXCEPTION = JR_lit("Exit InterruptedException");
   }
   PooledThread jinit_PooledThread_1(ThreadPool threadPool)
   {
      {
        jinit_Thread_1_String(threadPool.createName());
        jfields_PooledThread();
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        this.threadPool = threadPool;
      }
      return this;
   }
   virtual void run()
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringUtil jtemp4;
        this.threadPool.threadStarted();
        while (true) {
            JObject task2;
            task2 = this.threadObjectUtil.NULL_PRIORITY_RUNNABLE;
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                task2 = this.threadPool.getTask();
                this.threadPool.runningTask = true;
                this.threadPool.startTask(task2);
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(InterruptedException))) {
                InterruptedException ex = (InterruptedException)jcaught1;
                LogUtil logUtil;
                logUtil = LogUtil_getInstance();
                logUtil.putF(this.INTERRUPT_EXCEPTION, this, this.commonStrings.RUN);
                break;
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
            if (task2 == this.threadObjectUtil.NULL_PRIORITY_RUNNABLE) {
                break;
            }
            {
                JR_Frame jtry2;
                Throwable jrethrow2 = null;
                JR_push(&jtry2);
                if (setjmp(jtry2.buf) == 0) {
                ((void (*)(void *))JR_method(task2, "run"))(task2);
                this.threadPool.completedTask(task2);
                this.threadPool.runningTask = false;
                JR_pop(&jtry2);
                } else {
                Throwable jcaught2 = jtry2.exception;
                if (JR_isA(jcaught2, class(Exception))) {
                Exception e = (Exception)jcaught2;
                LogUtil logUtil;
                logUtil = LogUtil_getInstance();
                jtemp4 = StringUtil_getInstance();
                jtemp3 = (StringMaker { }).jinit_StringMaker_0();
                jtemp2 = jtemp3.append(this.commonStrings.EXCEPTION_LABEL);
                jtemp1 = jtemp2.append(jtemp4.toString1(task2));
                logUtil.put(jtemp1.toString(), this, this.commonStrings.RUN, e);
                }
                else jrethrow2 = jcaught2;
                }
                if (jrethrow2 != null) JR_throw(jrethrow2);
            }
        }
        this.threadPool.threadStopped();
   }
};


void PooledThread_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


