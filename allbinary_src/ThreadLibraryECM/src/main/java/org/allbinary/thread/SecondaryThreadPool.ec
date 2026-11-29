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

//This is mainly for network communications.
public class SecondaryThreadPool : ThreadPool
{
public:
   SecondaryThreadPool jinit_SecondaryThreadPool_3(JString poolName, int numThreads, int priority)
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
      StringMaker jtemp8;
      StringUtil jtemp9;
        jtemp9 = StringUtil_getInstance();
        jtemp8 = (StringMaker { }).jinit_StringMaker_0();
        jtemp7 = jtemp8.append(this.threadPoolStrings.START_TASK);
        jtemp6 = jtemp7.append(jtemp9.toString1(task));
        jtemp5 = jtemp6.appendlong(JR_currentTimeMillis());
        this.logUtil.putF(jtemp5.toString(), this, this.commonStrings.RUN);
   }
   virtual void completedTask(JObject task)
   {
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringUtil jtemp14;
        jtemp14 = StringUtil_getInstance();
        jtemp13 = (StringMaker { }).jinit_StringMaker_0();
        jtemp12 = jtemp13.append(this.threadPoolStrings.COMPLETE_TASK);
        jtemp11 = jtemp12.append(jtemp14.toString1(task));
        jtemp10 = jtemp11.appendlong(JR_currentTimeMillis());
        this.logUtil.putF(jtemp10.toString(), this, this.commonStrings.RUN);
   }
};

ThreadPool SecondaryThreadPool_instance;

void SecondaryThreadPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SecondaryThreadPool_instance = (SecondaryThreadPool { }).jinit_SecondaryThreadPool_3(JR_lit("Secondary"), 1, (ThreadPool_jclinit(), ThreadPool_NORMAL_PRIORITY));
}

ThreadPool SecondaryThreadPool_getInstance()
{
        return (SecondaryThreadPool_jclinit(), SecondaryThreadPool_instance);
}


