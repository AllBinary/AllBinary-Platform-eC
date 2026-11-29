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
import "AllBinaryEventObject"
import "BasicColorFactory"
import "BasicColor"

public class ColorChangeEvent : AllBinaryEventObject
{
public:
   BasicColor basicColor;

   void jfields_ColorChangeEvent()
   {
      BasicColorFactory jtemp1;
    jtemp1 = BasicColorFactory_getInstance();
    this.basicColor = jtemp1.WHITE;
   }
   ColorChangeEvent jinit_ColorChangeEvent_1(JObject anyType)
   {
      {
        jinit_AllBinaryEventObject_1(anyType);
        jfields_ColorChangeEvent();
      }
      return this;
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
        this.basicColor = basicColor;
   }
   virtual BasicColor getBasicColorP()
   {
        return this.basicColor;
   }
};


void ColorChangeEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


