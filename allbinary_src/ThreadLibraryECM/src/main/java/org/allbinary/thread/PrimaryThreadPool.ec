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
import "ThreadPool"
import "StringMaker"
import "StringUtil"

public class PrimaryThreadPool : ThreadPool
{
public:
   PrimaryThreadPool jinit_PrimaryThreadPool_3(JString poolName, int numThreads, int priority)
   {
      {
        jinit_ThreadPool_3(poolName, numThreads, priority);
      }
      return this;
   }
   virtual void runTask(JObject task)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringUtil jtemp4;
        jtemp4 = StringUtil_getInstance();
        jtemp3 = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = jtemp3.append(jtemp4.toString1(task));
        jtemp1 = jtemp2.appendlong(JR_currentTimeMillis());
        this.logUtil.putF(jtemp1.toString(), this, this.threadPoolStrings.ADD_TASK);
        ThreadPool::runTask(task);
   }
   virtual void startTask(JObject task)
   {
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringUtil jtemp8;
        jtemp8 = StringUtil_getInstance();
        jtemp7 = (StringMaker { }).jinit_StringMaker_0();
        jtemp6 = jtemp7.append(this.threadPoolStrings.START_TASK);
        jtemp5 = jtemp6.append(jtemp8.toString1(task));
        this.logUtil.putF(jtemp5.toString(), this, this.commonStrings.RUN);
   }
   virtual void completedTask(JObject task)
   {
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringUtil jtemp12;
        jtemp12 = StringUtil_getInstance();
        jtemp11 = (StringMaker { }).jinit_StringMaker_0();
        jtemp10 = jtemp11.append(this.threadPoolStrings.COMPLETE_TASK);
        jtemp9 = jtemp10.append(jtemp12.toString1(task));
        this.logUtil.putF(jtemp9.toString(), this, this.commonStrings.RUN);
   }
};

ThreadPool PrimaryThreadPool_THREAD_POOL;

void PrimaryThreadPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PrimaryThreadPool_THREAD_POOL = (ThreadPool { }).jinit_ThreadPool_3(JR_lit("Primary"), 1, (ThreadPool_jclinit(), ThreadPool_NORMAL_PRIORITY));
}

ThreadPool PrimaryThreadPool_getInstance()
{
        return (PrimaryThreadPool_jclinit(), PrimaryThreadPool_THREAD_POOL);
}


