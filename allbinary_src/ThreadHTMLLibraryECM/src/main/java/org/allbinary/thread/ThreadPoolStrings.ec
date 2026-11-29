/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

public class ThreadPoolStrings : JObject
{
public:
   JString ADD_TASK;
   JString START_TASK;
   JString COMPLETE_TASK;

   void jfields_ThreadPoolStrings()
   {
    this.ADD_TASK = JR_lit("addTask");
    this.START_TASK = JR_lit("Started Task: ");
    this.COMPLETE_TASK = JR_lit("Completed Task: ");
   }

   ThreadPoolStrings jinit_ThreadPoolStrings_0()
   {
      jinit_JObject_0();
      jfields_ThreadPoolStrings();
      return this;
   }
};

ThreadPoolStrings ThreadPoolStrings_instance;

void ThreadPoolStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ThreadPoolStrings_instance = (ThreadPoolStrings { }).jinit_ThreadPoolStrings_0();
}

ThreadPoolStrings ThreadPoolStrings_getInstance()
{
        return (ThreadPoolStrings_jclinit(), ThreadPoolStrings_instance);
}


