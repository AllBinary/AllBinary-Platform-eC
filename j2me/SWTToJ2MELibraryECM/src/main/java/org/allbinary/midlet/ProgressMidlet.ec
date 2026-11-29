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
// package org.allbinary.midlet
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryMidlet"
import "LogUtil"
import "AbeClientInformationInterface"
import "ClientInformationFactory"
import "MidletExitProcessorFactory"
import "Processor"
import "PrimaryThreadPool"
import "ThreadPool"
import "ExitRunnable"

//SWTForJ2ME
public class ProgressMidlet : AllBinaryMidlet
{
public:
   LogUtil logUtil;
   JObject abeClientInformation;

   void jfields_ProgressMidlet()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ProgressMidlet jinit_ProgressMidlet_1(ClientInformationFactory clientInformationFactory)
   {
      jinit_AllBinaryMidlet_0();
      jfields_ProgressMidlet();
      {
        this.preInit();
        this.abeClientInformation = clientInformationFactory.getInstance();
      }
      return this;
   }
   virtual void preInit()
   {
   }
   virtual void exitProgress(bool isProgress)
   {
      MidletExitProcessorFactory jtemp1;
        Processor processor;
        jtemp1 = MidletExitProcessorFactory_getInstance();
        processor = jtemp1.getExitInstance(this);
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            ThreadPool primaryThreadPool;
            JObject runnable;
            primaryThreadPool = PrimaryThreadPool_getInstance();
            runnable = (ExitRunnable { }).jinit_ExitRunnable_3(this, processor, isProgress);
            primaryThreadPool.runTask(runnable);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("exit"), e);
            {
                JR_Frame jtry2;
                Throwable jrethrow2 = null;
                JR_push(&jtry2);
                if (setjmp(jtry2.buf) == 0) {
                processor.process();
                JR_pop(&jtry2);
                } else {
                Throwable jcaught2 = jtry2.exception;
                if (JR_isA(jcaught2, class(Exception))) {
                Exception e2 = (Exception)jcaught2;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("exit"), e);
                }
                else jrethrow2 = jcaught2;
                }
                if (jrethrow2 != null) JR_throw(jrethrow2);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void ProgressMidlet_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


