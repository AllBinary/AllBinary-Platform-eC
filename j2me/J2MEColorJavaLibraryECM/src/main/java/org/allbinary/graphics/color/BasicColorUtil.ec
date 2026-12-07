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
import "BasicColor"

public class BasicColorUtil : JObject
{
public:
   BasicColor * ZERO_ARRAY;
   int ALPHA;
   bool isAlpha;
   bool ffOpaque;

   void jfields_BasicColorUtil()
   {
    this.ZERO_ARRAY = ((BasicColor *) JR_newArray(sizeof(BasicColor), 0));
    this.ALPHA = ((int32_t) 0xFF000000u);
    this.isAlpha = true;
    this.ffOpaque = true;
   }

   BasicColorUtil jinit_BasicColorUtil_0()
   {
      jinit_JObject_0();
      jfields_BasicColorUtil();
      return this;
   }
   virtual int getRGB(int red, int green, int blue)
   {
        int value;
        value = 0;
        if (this.isAlpha) {
            if (this.ffOpaque) {
                value = this.ALPHA;
            }
        }
        value = (red << 16) | value;
        value = (green << 8) | value;
        value = blue | value;
        return value;
   }
   virtual int getARGB(int alphaValue, int r, int g, int b)
   {
        return ((alphaValue << 24) & this.ALPHA) + ((r << 16) & 0x00FF0000) + ((g << 8) & 0x0000FF00) + (b & 0x000000FF);
   }
   virtual int get_(int alphaValue, int color)
   {
        return ((alphaValue << 24) & this.ALPHA) + color;
   }
   virtual int invert(int color)
   {
        return (0xFFFFFF - color) | this.ALPHA;
   }
};

BasicColorUtil BasicColorUtil_instance;

void BasicColorUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicColorUtil_instance = (BasicColorUtil { }).jinit_BasicColorUtil_0();
}

BasicColorUtil BasicColorUtil_getInstance()
{
        return (BasicColorUtil_jclinit(), BasicColorUtil_instance);
}


