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

public class SoundThreadPool : JObject
{
public:

   SoundThreadPool jinit_SoundThreadPool_0()
   {
      jinit_JObject_0();
      return this;
   }
};

ThreadPool SoundThreadPool_instance;

void SoundThreadPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SoundThreadPool_instance = (ThreadPool { }).jinit_ThreadPool_3(JR_lit("Sound"), 1, (ThreadPool_jclinit(), ThreadPool_NORMAL_PRIORITY));
}

ThreadPool SoundThreadPool_getInstance()
{
        return (SoundThreadPool_jclinit(), SoundThreadPool_instance);
}


