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
import "CommonStrings"
import "NullRunnable"
import "ThreadPoolStrings"
import "ThreadObjectUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "PriorityRunnable"

public class ThreadPool : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   NullRunnable NULL_RUNNABLE;
   ThreadPoolStrings threadPoolStrings;
   ThreadObjectUtil threadObjectUtil;
   bool isAlive;
   BasicArrayList taskQueue;
   int numThreads;
   bool runningTask;
   JObject currentPriorityRunnable;

   void jfields_ThreadPool()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.NULL_RUNNABLE = NullRunnable_getInstance();
    this.threadPoolStrings = ThreadPoolStrings_getInstance();
    this.threadObjectUtil = ThreadObjectUtil_getInstance();
    this.taskQueue = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.currentPriorityRunnable = this.threadObjectUtil.NULL_PRIORITY_RUNNABLE;
   }
   ThreadPool jinit_ThreadPool_3(JString poolName, int numThreads, int priority)
   {
      jinit_JObject_0();
      jfields_ThreadPool();
      {
      }
      return this;
   }
   virtual void runAPriorityTask()
   {
        if (!((bool (*)(void *))JR_method(this.currentPriorityRunnable, "isDone"))(this.currentPriorityRunnable)) {
            ((void (*)(void *))JR_method(this.currentPriorityRunnable, "run"))(this.currentPriorityRunnable);
        } else {
            JObject runnable;
            runnable = this.getTask();
            if (runnable == this.NULL_RUNNABLE) {
                return;
            }
            this.currentPriorityRunnable = ((JObject)(runnable));
            if (!(this.currentPriorityRunnable == this.threadObjectUtil.NULL_PRIORITY_RUNNABLE)) {
                ((void (*)(void *))JR_method(this.currentPriorityRunnable, "reset"))(this.currentPriorityRunnable);
                ((void (*)(void *))JR_method(this.currentPriorityRunnable, "run"))(this.currentPriorityRunnable);
            }
        }
   }
   virtual void runATask()
   {
        JObject runnable;
        runnable = this.getTask();
        if (runnable != null) {
            ((void (*)(void *))JR_method(runnable, "run"))(runnable);
        }
   }
   virtual void init()
   {
        if (!this.isAlive) {
            this.isAlive = true;
            this.taskQueue = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        }
   }
   virtual void runTaskWithPriority(JObject task)
   {
        if (!this.isAlive) {
            this.init();
        }
        if (task != null) {
            int size;
            JObject runnable;
            JObject lowerPriorityRunnable;
            size = this.taskQueue.size();
            runnable = null;
            lowerPriorityRunnable = this.threadObjectUtil.NULL_PRIORITY_RUNNABLE;
            { int index; for (index = 0; index < size; index++) {
                runnable = ((JObject)(this.taskQueue.get_(index)));
                if (((int (*)(void *))JR_method(runnable, "getPriority"))(runnable) > ((int (*)(void *))JR_method(task, "getPriority"))(task)) {
                    lowerPriorityRunnable = runnable;
                    break;
                }
            } }
            if (lowerPriorityRunnable == this.threadObjectUtil.NULL_PRIORITY_RUNNABLE) {
                this.taskQueue.add(task);
            } else {
                int index;
                index = this.taskQueue.indexOf(lowerPriorityRunnable);
                this.taskQueue.addAt(index, task);
            }
        }
   }
   virtual void runTask(JObject task)
   {
        if (!this.isAlive) {
            this.init();
        }
        if (task != null) {
            this.taskQueue.add(task);
        }
   }
   virtual JObject getTask()
   {
        if (this.taskQueue.isEmpty()) {
            return this.NULL_RUNNABLE;
        }
        return ((JObject)(this.taskQueue.removeAt(0)));
   }
   virtual void clear()
   {
        this.taskQueue.clear();
   }
   virtual void close()
   {
        if (this.isAlive) {
            this.isAlive = false;
            this.taskQueue.clear();
            this.currentPriorityRunnable = this.threadObjectUtil.NULL_PRIORITY_RUNNABLE;
        }
   }
   virtual void join()
   {
        this.isAlive = false;
        this.taskQueue.clear();
        this.currentPriorityRunnable = this.threadObjectUtil.NULL_PRIORITY_RUNNABLE;
   }
   virtual bool isBusy()
   {
        if (!this.isAlive) {
            return false;
        }
        if (this.taskQueue.size() > 0) {
            return true;
        }
        if (this.runningTask) {
            return true;
        }
        return false;
   }
   virtual void threadStarted()
   {
   }
   virtual void threadStopped()
   {
        if (this.numThreads == 1) {
            this.isAlive = false;
            this.taskQueue.clear();
            this.currentPriorityRunnable = this.threadObjectUtil.NULL_PRIORITY_RUNNABLE;
        }
   }
   virtual void startTask(JObject task)
   {
   }
   virtual void completedTask(JObject task)
   {
   }
};

int ThreadPool_NORMAL_PRIORITY = 5;

void ThreadPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


