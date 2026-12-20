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
// package org.allbinary.graphics.paint
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LocationPaintable"
import "Graphics"

public class StringLocationPaintable : LocationPaintable
{
public:
   JString value;
   StringLocationPaintable jinit_StringLocationPaintable_1(JString value)
   {
      jinit_LocationPaintable_0();
      {
        this.value = value;
      }
      return this;
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        graphics.drawString_4_Stringintintint(this.value, x, y, 0);
   }
};


void StringLocationPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


