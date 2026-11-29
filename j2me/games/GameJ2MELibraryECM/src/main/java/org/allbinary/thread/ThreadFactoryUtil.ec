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
import "GameCanvasRunnableInterface"
import "ABRunnable"
import "CommonStrings"
import "J2MEUtil"
import "DemoCanvas"
import "AllBinaryGameCanvas"
import "PreLogUtil"
import "StringMaker"
import "StringUtil"
import "PrimaryThreadPool"
import "ThreadPool"
import "RunnableCanvasSingleThreadStartRunnable"
import "RunnableCanvas"

public class ThreadFactoryUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_ThreadFactoryUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }

   ThreadFactoryUtil jinit_ThreadFactoryUtil_0()
   {
      jinit_JObject_0();
      jfields_ThreadFactoryUtil();
      return this;
   }
   virtual Thread getInstanceGameCanvasRunnable(JObject runnable)
   {
        return this.getInstanceType(runnable, ((int (*)(void *))JR_method(runnable, "getType"))(runnable));
   }
   virtual Thread getInstanceForRunnable(ABRunnable runnable)
   {
        return this.getInstanceType(runnable, runnable.getType());
   }
   Thread getInstanceType(JObject runnable, int type)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringUtil jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringUtil jtemp8;
        CommonStrings commonStrings;
        Thread thread;
        commonStrings = CommonStrings_getInstance();
        if (J2MEUtil_isHTML()) {
            if (type == (DemoCanvas_jclinit(), DemoCanvas_TYPE) || type == (AllBinaryGameCanvas_jclinit(), AllBinaryGameCanvas_TYPE)) {
                RunnableCanvasSingleThreadStartRunnable demoGameSingleThreadStartRunnable;
                ThreadPool primaryThreadPool;
                demoGameSingleThreadStartRunnable = (RunnableCanvasSingleThreadStartRunnable { }).jinit_RunnableCanvasSingleThreadStartRunnable_1(((RunnableCanvas)(runnable)));
                jtemp8 = StringUtil_getInstance();
                jtemp7 = (StringMaker { }).jinit_StringMaker_0();
                jtemp6 = jtemp7.append(JR_lit("Using Pseudo Thread for DemoCanvas/AllBinaryGameCanvas under PlayN/HTML5: "));
                jtemp5 = jtemp6.append(jtemp8.toString1(runnable));
                PreLogUtil_put(jtemp5.toString(), this, commonStrings.CONSTRUCTOR);
                primaryThreadPool = PrimaryThreadPool_getInstance();
                primaryThreadPool.runTask(demoGameSingleThreadStartRunnable);
            } else {
                ThreadPool primaryThreadPool;
                jtemp4 = StringUtil_getInstance();
                jtemp3 = (StringMaker { }).jinit_StringMaker_0();
                jtemp2 = jtemp3.append(JR_lit("Using Pseudo Thread for Runnable under PlayN/HTML5: "));
                jtemp1 = jtemp2.append(jtemp4.toString1(runnable));
                PreLogUtil_put(jtemp1.toString(), this, commonStrings.CONSTRUCTOR);
                primaryThreadPool = PrimaryThreadPool_getInstance();
                primaryThreadPool.runTask(runnable);
            }
        }
        thread = (Thread { }).jinit_Thread_2(runnable, ((JString)((void * (*)(void *))JR_method(runnable, "toString"))(runnable)));
        this.logUtil.putF(thread.toString(), this, commonStrings.CONSTRUCTOR);
        return thread;
   }
   virtual void start(Thread thread)
   {
        thread.start();
   }
};

ThreadFactoryUtil ThreadFactoryUtil_instance;

void ThreadFactoryUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ThreadFactoryUtil_instance = (ThreadFactoryUtil { }).jinit_ThreadFactoryUtil_0();
}

ThreadFactoryUtil ThreadFactoryUtil_getInstance()
{
        return (ThreadFactoryUtil_jclinit(), ThreadFactoryUtil_instance);
}


