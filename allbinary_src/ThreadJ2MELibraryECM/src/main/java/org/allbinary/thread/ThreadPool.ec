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
import "BasicArrayListUtil"
import "BasicArrayList"
import "BasicArrayListD"
import "PooledThread"
import "PriorityRunnable"
import "StringMaker"

public class ThreadPool : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   NullRunnable NULL_RUNNABLE;
   ThreadPoolStrings threadPoolStrings;
   ThreadObjectUtil threadObjectUtil;
   JString poolName;
   int priority;
   bool isAlive;
   BasicArrayList taskQueue;
   int threadID;
   int numThreads;
   bool runningTask;

   void jfields_ThreadPool()
   {
      BasicArrayListUtil jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.NULL_RUNNABLE = NullRunnable_getInstance();
    this.threadPoolStrings = ThreadPoolStrings_getInstance();
    this.threadObjectUtil = ThreadObjectUtil_getInstance();
    this.isAlive = false;
    jtemp1 = BasicArrayListUtil_getInstance();
    this.taskQueue = jtemp1.getImmutableInstance();
   }
   ThreadPool jinit_ThreadPool_3(JString poolName, int numThreads, int priority)
   {
      jinit_JObject_0();
      jfields_ThreadPool();
      {
        this.poolName = poolName;
        this.priority = priority;
        this.numThreads = numThreads;
      }
      return this;
   }
   virtual void init()
   {
        if (!this.isAlive) {
            PooledThread pooledThread;
            this.isAlive = 1;
            this.taskQueue = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            pooledThread = null;
            { int i; for (i = 0; i < this.numThreads; i++) {
                pooledThread = (PooledThread { }).jinit_PooledThread_1(this);
                pooledThread.setPriority(this.priority);
                pooledThread.start();
            } }
        }
   }
   virtual void runAPriorityTask()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void runTaskWithPriority(JObject task)
   {
        JR_monitorEnter((JObject)(void *)(this));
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
                JR_notify((JObject)(void *)(this));
            }
        }
        JR_monitorExit((JObject)(void *)(this));
   }
   virtual void runTask(JObject task)
   {
        JR_monitorEnter((JObject)(void *)(this));
        {
            if (!this.isAlive) {
                this.init();
            }
            if (task != null) {
                this.taskQueue.add(task);
                JR_notify((JObject)(void *)(this));
            }
        }
        JR_monitorExit((JObject)(void *)(this));
   }
   virtual JObject getTask()
   {
        JR_monitorEnter((JObject)(void *)(this));
        {
            JObject runnable;
            while (this.taskQueue.size() == 0) {
                if (!this.isAlive) {
                    return this.NULL_RUNNABLE;
                }
                JR_wait((JObject)(void *)(this));
            }
            runnable = ((JObject)(this.taskQueue.removeAt(0)));
            return runnable;
        }
        JR_monitorExit((JObject)(void *)(this));
   }
   virtual void clear()
   {
        JR_monitorEnter((JObject)(void *)(this));
        {
            if (this.isAlive) {
                this.taskQueue.clear();
            }
        }
        JR_monitorExit((JObject)(void *)(this));
   }
   virtual void close()
   {
        JR_monitorEnter((JObject)(void *)(this));
        {
            if (this.isAlive) {
                this.isAlive = 0;
                this.taskQueue.clear();
            }
        }
        JR_monitorExit((JObject)(void *)(this));
   }
   virtual void join()
   {
        JR_monitorEnter((JObject)(void *)(this));
        {
            this.isAlive = 0;
            this.taskQueue.clear();
            JR_notifyAll((JObject)(void *)(this));
        }
        JR_monitorExit((JObject)(void *)(this));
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
            this.isAlive = 0;
            this.taskQueue.clear();
        }
   }
   virtual void startTask(JObject task)
   {
   }
   virtual void completedTask(JObject task)
   {
   }
   virtual JString createName()
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      int jtemp6;
        jtemp5 = (StringMaker { }).jinit_StringMaker_0();
        jtemp4 = jtemp5.append(this.poolName);
        jtemp6 = this.threadID; this.threadID++;
        jtemp3 = jtemp4.append((ThreadPool_jclinit(), ThreadPool_ROOT_NAME));
        jtemp2 = jtemp3.appendint(jtemp6);
        return jtemp2.toString();
   }
};

JString ThreadPool_ROOT_NAME;
int ThreadPool_NORMAL_PRIORITY;

void ThreadPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ThreadPool_ROOT_NAME = JR_lit("-PooledThread-");
   
   ThreadPool_NORMAL_PRIORITY = Thread_NORM_PRIORITY;
}


