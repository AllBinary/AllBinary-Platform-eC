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
// package org.allbinary.input.motion
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class AllMotionRecognizer : JObject
{
public:
   int id;
   AllMotionRecognizer jinit_AllMotionRecognizer_0()
   {
      int jtemp1;
      jinit_JObject_0();
      {
        jtemp1 = AllMotionRecognizer_index; AllMotionRecognizer_index++;
        this.id = jtemp1;
      }
      return this;
   }
   virtual void processStartMotionEvent(int x, int y, int deviceId, int modifiers)
   {
   }
   virtual void processEndMotionEvent(int x, int y, int deviceId, int modifiers)
   {
   }
   virtual void processDraggedMotionEvent(int x, int y, int deviceId, int modifiers)
   {
   }
   virtual void processMovedMotionEvent(int x, int y, int deviceId, int modifiers)
   {
   }
   virtual void processScrolledMotionEvent(int x, int y, int deviceId, int modifiers)
   {
   }
   virtual int getId()
   {
        return this.id;
   }
};

int AllMotionRecognizer_index = 0;

void AllMotionRecognizer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


