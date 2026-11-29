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
// package org.allbinary.graphics.j2me.workarea.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class IntegerDimension : JObject
{
public:
   int width;
   int height;
   IntegerDimension jinit_IntegerDimension_2(int width, int height)
   {
      jinit_JObject_0();
      {
        this.setWidth(width);
        this.setHeight(height);
      }
      return this;
   }
   virtual int getWidth()
   {
        return this.width;
   }
   virtual void setWidth(int width)
   {
        this.width = width;
   }
   virtual int getHeight()
   {
        return this.height;
   }
   virtual void setHeight(int height)
   {
        this.height = height;
   }
};


void IntegerDimension_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


