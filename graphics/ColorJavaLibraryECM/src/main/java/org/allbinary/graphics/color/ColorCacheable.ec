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
// package org.allbinary.graphics.color
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CacheableInterface"
import "Color"

public class ColorCacheable : JObject
{
public:
   JObject key;
   Color color;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CacheableInterface") || JObject::jimplements(jname);
   }
   ColorCacheable jinit_ColorCacheable_1(JObject key)
   {
      jinit_JObject_0();
      {
        this.key = key;
        this.color = (Color { }).jinit_Color_1_Device((((Integer)(key))).intValue());
      }
      return this;
   }
   virtual JObject getKey()
   {
        return this.key;
   }
   virtual Color getColor()
   {
        return this.color;
   }
   virtual void setColor(Color color)
   {
        this.color = color;
   }
};


void ColorCacheable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


