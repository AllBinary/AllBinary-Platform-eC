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
// package org.allbinary.layer.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventObject"

public class ScrollMapEvent : AllBinaryEventObject
{
public:
   int dx;
   int dy;
   ScrollMapEvent jinit_ScrollMapEvent_1(JObject anyType)
   {
      {
        jinit_AllBinaryEventObject_1(anyType);
      }
      return this;
   }
   virtual void setDx(int dx)
   {
        this.dx = dx;
   }
   virtual int getDx()
   {
        return this.dx;
   }
   virtual void setDy(int dy)
   {
        this.dy = dy;
   }
   virtual int getDy()
   {
        return this.dy;
   }
   virtual void setDxDy(int dx, int dy)
   {
        this.dx = dx;
        this.dy = dy;
   }
};


void ScrollMapEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


