/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2009 AllBinary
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
// package org.allbinary.android.input.motion
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MotionEventProcessor"

public class NoMotionEventProcessor : MotionEventProcessor
{
public:

   NoMotionEventProcessor jinit_NoMotionEventProcessor_0()
   {
      jinit_MotionEventProcessor_0();
      return this;
   }
};

MotionEventProcessor NoMotionEventProcessor_SINGLETON;

void NoMotionEventProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NoMotionEventProcessor_SINGLETON = (MotionEventProcessor { }).jinit_MotionEventProcessor_0();
}

MotionEventProcessor NoMotionEventProcessor_getInstance()
{
        return (NoMotionEventProcessor_jclinit(), NoMotionEventProcessor_SINGLETON);
}


