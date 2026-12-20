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
// package org.allbinary.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MyCanvas"
import "RunnableInterface"
import "NullUtil"
import "StdUtil"
import "ABSystemWrapper"
import "TsUtil"
import "NullThread"
import "TimeDelayHelper"
import "NullWaitGameRunnable"
import "Processor"
import "CommonLabels"
import "ThreadObjectUtil"
import "CommonStrings"
import "StringMaker"
import "RunnableCanvasRefreshHelper"
import "CommandListener"
import "BasicArrayList"
import "StringUtil"

public class RunnableCanvas : MyCanvas
{
public:
   NullUtil nullUtil;
   StdUtil stdUtil;
   ABSystemWrapper systemWrapper;
   TsUtil tsUtil;
   Thread thread;
   Thread currentThread;
   bool running;
   TimeDelayHelper loopTimeHelper;
   Processor runnableCanvasRefreshHelper;
   CommonLabels commonLabels;
   ThreadObjectUtil threadObjectUtil;
   JString SET_RUNNING;
   JString IS_RUNNING;
   JString THREAD;
   JString NOT_EQUAL;
   JString PAUSE_SLEEP;
   JString START_PAUSE;
   JString END_PAUSE;
   JString PROCESS_LOOP_SLEEP;
   int64 pauseWait;
   bool notified;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RunnableInterface") || !strcmp(jname, "Runnable") || MyCanvas::jimplements(jname);
   }

   void jfields_RunnableCanvas()
   {
      GameRunnable jtemp1;
    this.nullUtil = NullUtil_getInstance();
    this.stdUtil = StdUtil_getInstance();
    this.systemWrapper = ABSystemWrapper_getInstance();
    this.tsUtil = TsUtil_getInstance();
    this.thread = (NullThread_jclinit(), NullThread_NULL_THREAD);
    this.currentThread = (NullThread_jclinit(), NullThread_NULL_THREAD);
    jtemp1 = NullWaitGameRunnable_getInstance();
    this.loopTimeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(jtemp1.WAIT);
    this.runnableCanvasRefreshHelper = Processor_getInstance();
    this.commonLabels = CommonLabels_getInstance();
    this.threadObjectUtil = ThreadObjectUtil_getInstance();
    this.SET_RUNNING = JR_lit("setRunning");
    this.IS_RUNNING = JR_lit("isRunning");
    this.THREAD = JR_lit("Thread: ");
    this.NOT_EQUAL = JR_lit(" != ");
    this.PAUSE_SLEEP = JR_lit("pause sleep");
    this.START_PAUSE = JR_lit("start pause - game thread sleep at: ");
    this.END_PAUSE = JR_lit("end pause - game thread sleep at: ");
    this.PROCESS_LOOP_SLEEP = JR_lit("processLoopSleep");
    this.pauseWait = 0LL;
    this.notified = false;
   }
   RunnableCanvas jinit_RunnableCanvas_3(JObject commandListener, BasicArrayList childNameList, bool hasParam)
   {
      CommonStrings jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      {
        jtemp2 = CommonStrings_getInstance();
        jinit_MyCanvas_2(jtemp2.UNKNOWN, childNameList);
        jfields_RunnableCanvas();
        jtemp5 = (StringMaker { }).jinit_StringMaker_0();
        jtemp4 = jtemp5.append(JR_lit("RunnableCanvas delay: "));
        jtemp3 = jtemp4.appendint(this.loopTimeHelper.delay);
        this.logUtil.putF(jtemp3.toString(), this, this.commonStrings.CONSTRUCTOR);
        this.runnableCanvasRefreshHelper = (RunnableCanvasRefreshHelper { }).jinit_RunnableCanvasRefreshHelper_1(this);
        if (commandListener != null) {
            this.initCommands(commandListener);
        } else if (hasParam) {
            this.logUtil.putF(JR_lit("commandListener was null"), this, JR_lit("initCommands"));
        }
      }
      return this;
   }
   virtual void initCommands(JObject cmdListener)
   {
        this.logUtil.putF(this.commonStrings.NOT_IMPLEMENTED, this, JR_lit("initCommands"));
   }
   virtual bool isMainCanvas()
   {
        if (this.getCustomCommandListener() != null) {
            return true;
        } else {
            return false;
        }
   }
   virtual void setThread(Thread thread)
   {
        this.thread = thread;
   }
   virtual void setRunning(bool running)
   {
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
        this.running = running;
        if (!this.running) {
            this.thread = (NullThread_jclinit(), NullThread_NULL_THREAD);
            JR_monitorEnter((JObject)(void *)(this));
            {
                this.threadObjectUtil.notifyObject(this);
            }
            JR_monitorExit((JObject)(void *)(this));
        }
        jtemp8 = (StringMaker { }).jinit_StringMaker_0();
        jtemp7 = jtemp8.append(this.IS_RUNNING);
        jtemp6 = jtemp7.appendboolean(this.running);
        this.logUtil.putF(jtemp6.toString(), this, this.SET_RUNNING);
   }
   virtual bool isRunning()
   {
      StringUtil jtemp9;
        if (this.thread == this.currentThread) {
            return this.running;
        } else {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(this.THREAD);
            if (this.thread != null) {
                stringBuffer.append(this.thread.toString());
            }
            stringBuffer.append(this.NOT_EQUAL);
            if (this.currentThread != null) {
                jtemp9 = StringUtil_getInstance();
                stringBuffer.append(jtemp9.toString1(this.currentThread));
            }
            this.logUtil.putF(stringBuffer.toString(), this, this.IS_RUNNING);
            return false;
        }
   }
   virtual TimeDelayHelper getLoopTimeHelperP()
   {
        return this.loopTimeHelper;
   }
   virtual void setWait(int wait)
   {
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
        this.loopTimeHelper.delay = wait;
        this.pauseWait = ((int64) wait) * 3LL;
        jtemp12 = (StringMaker { }).jinit_StringMaker_0();
        jtemp11 = jtemp12.append(JR_lit("setWait - delay: "));
        jtemp10 = jtemp11.appendint(this.loopTimeHelper.delay);
        this.logUtil.putF(jtemp10.toString(), this, this.commonStrings.CONSTRUCTOR);
   }
   virtual int getWait()
   {
        return this.loopTimeHelper.delay;
   }
   virtual void setCurrentThread()
   {
        this.currentThread = Thread_currentThread();
   }
   virtual void setCurrentThreadFake()
   {
        this.currentThread = this.thread;
   }
   virtual void showNotify_0()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.stopWaiting();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("showNotify"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void stopWaiting()
   {
        this.notified = 1;
        JR_monitorEnter((JObject)(void *)(this));
        {
            this.threadObjectUtil.notifyObject(this);
        }
        JR_monitorExit((JObject)(void *)(this));
        this.repaint_0();
   }
   virtual void waitOnNotify(int64 wait)
   {
        if (!this.notified) {
            if (wait > 0LL) {
                this.threadObjectUtil.waitObjectFor(this, wait);
            } else {
                this.threadObjectUtil.waitObject(this);
            }
        }
   }
   virtual void processSleep()
   {
        Thread_sleep(this.pauseWait);
   }
   virtual bool isPausable()
   {
        return false;
   }
   virtual void processGameSleep(int64 sleep)
   {
        Thread_sleep(sleep);
   }
   virtual void processLoopSleep()
   {
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      StringMaker jtemp17;
      StringMaker jtemp18;
        int64 elapsedTime;
        int64 wait;
        this.runnableCanvasRefreshHelper.process();
        if (this.isPaused()) {
            StringMaker stringMaker;
            stringMaker = (StringMaker { }).jinit_StringMaker_0();
            if (this.isRunning() && !this.isSingleThread()) {
                int64 currentTimeMillis;
                stringMaker.delete_(0, stringMaker.length());
                currentTimeMillis = this.systemWrapper.currentTimeMillis();
                jtemp16 = stringMaker.append(this.START_PAUSE);
                jtemp15 = jtemp16.appendlong(currentTimeMillis);
                jtemp14 = jtemp15.append(this.PAUSE_SLEEP);
                jtemp13 = jtemp14.appendlong(this.pauseWait);
                this.logUtil.putF(jtemp13.toString(), this, this.PROCESS_LOOP_SLEEP);
                while (this.isPaused() && this.isRunning() && !this.isSingleThread()) {
                    this.processSleep();
                    if (!this.isPausable()) {
                        stringMaker.delete_(0, stringMaker.length());
                        jtemp18 = stringMaker.append(this.END_PAUSE);
                        jtemp17 = jtemp18.appendlong(currentTimeMillis);
                        this.logUtil.putF(jtemp17.toString(), this, this.PROCESS_LOOP_SLEEP);
                        return;
                    }
                }
            }
        }
        elapsedTime = this.loopTimeHelper.getElapsedTNT();
        wait = ((int64) this.loopTimeHelper.delay);
        if (elapsedTime > wait) {
            elapsedTime = wait;
        } else {
            this.processGameSleep(wait - elapsedTime);
        }
   }
   virtual bool isSingleThread()
   {
        return false;
   }
   virtual void run()
   {
        this.setCurrentThread();
   }
   virtual void end2()
   {
   }
   virtual int getType()
   {
        return -1;
   }
};


void RunnableCanvas_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


