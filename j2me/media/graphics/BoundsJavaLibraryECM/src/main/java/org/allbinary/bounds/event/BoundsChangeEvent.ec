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
// package org.allbinary.bounds.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventObject"
import "Rectangle"

public class BoundsChangeEvent : AllBinaryEventObject
{
public:
   BoundsChangeEvent jinit_BoundsChangeEvent_1(Rectangle rectangle)
   {
      {
        jinit_AllBinaryEventObject_1(rectangle);
      }
      return this;
   }
   virtual Rectangle getRectangle()
   {
        return ((Rectangle)(this.getSource()));
   }
};


void BoundsChangeEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


