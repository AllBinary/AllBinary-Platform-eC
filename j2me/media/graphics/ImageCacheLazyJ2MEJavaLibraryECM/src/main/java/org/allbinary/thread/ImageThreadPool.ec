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
import "LogUtil"

//This is mainly for network communications.
public class ImageThreadPool : ThreadPool
{
public:
   LogUtil logUtil;

   void jfields_ImageThreadPool()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ImageThreadPool jinit_ImageThreadPool_3(JString poolName, int numThreads, int priority)
   {
      {
        jinit_ThreadPool_3(poolName, numThreads, priority);
        jfields_ImageThreadPool();
      }
      return this;
   }
   virtual void runTask(JObject task)
   {
        ThreadPool::runTask(task);
   }
   virtual void startTask(JObject task)
   {
   }
   virtual void completedTask(JObject task)
   {
   }
};

ThreadPool ImageThreadPool_instance;

void ImageThreadPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageThreadPool_instance = (ImageThreadPool { }).jinit_ImageThreadPool_3(JR_lit("ImageLoader"), 1, (ThreadPool_jclinit(), ThreadPool_NORMAL_PRIORITY));
}

ThreadPool ImageThreadPool_getInstance()
{
        return (ImageThreadPool_jclinit(), ImageThreadPool_instance);
}


