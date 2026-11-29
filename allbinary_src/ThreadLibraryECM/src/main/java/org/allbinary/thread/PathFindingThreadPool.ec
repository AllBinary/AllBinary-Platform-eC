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
import "PriorityRunnable"

//This is mainly for network communications.
public class PathFindingThreadPool : ThreadPool
{
public:
   PathFindingThreadPool jinit_PathFindingThreadPool_3(JString poolName, int numThreads, int priority)
   {
      {
        jinit_ThreadPool_3(poolName, numThreads, (ThreadPool_jclinit(), ThreadPool_NORMAL_PRIORITY));
      }
      return this;
   }
   virtual void runTaskWithPriority(JObject task)
   {
        ThreadPool::runTaskWithPriority(task);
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

ThreadPool PathFindingThreadPool_instance;

void PathFindingThreadPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PathFindingThreadPool_instance = (PathFindingThreadPool { }).jinit_PathFindingThreadPool_3(JR_lit("PathFinding"), 1, 1);
}

ThreadPool PathFindingThreadPool_getInstance()
{
        return (PathFindingThreadPool_jclinit(), PathFindingThreadPool_instance);
}


