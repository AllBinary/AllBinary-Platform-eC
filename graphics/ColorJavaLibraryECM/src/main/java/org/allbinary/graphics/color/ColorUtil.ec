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
// package org.allbinary.graphics.color
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Color"

public class ColorUtil : JObject
{
public:

   ColorUtil jinit_ColorUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual bool isGreyishOrWhiteLike(Color color)
   {
        if (((color.getRed() - color.getGreen()) < 0 ? -(color.getRed() - color.getGreen()) : (color.getRed() - color.getGreen())) > 20 || ((color.getRed() - color.getBlue()) < 0 ? -(color.getRed() - color.getBlue()) : (color.getRed() - color.getBlue())) > 20 || ((color.getGreen() - color.getBlue()) < 0 ? -(color.getGreen() - color.getBlue()) : (color.getGreen() - color.getBlue())) > 20) {
            return false;
        }
        return true;
   }
   virtual bool isDark(Color color)
   {
        if (color.getRed() < 0x77 && color.getRed() < 0x77 && color.getRed() < 0x77) {
            return true;
        }
        return false;
   }
};

ColorUtil ColorUtil_instance;

void ColorUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ColorUtil_instance = (ColorUtil { }).jinit_ColorUtil_0();
}

ColorUtil ColorUtil_getInstance()
{
        return (ColorUtil_jclinit(), ColorUtil_instance);
}


