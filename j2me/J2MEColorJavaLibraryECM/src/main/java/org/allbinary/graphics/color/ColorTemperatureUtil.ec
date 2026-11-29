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
import "BasicColorFactory"
import "BasicColor"

public class ColorTemperatureUtil : JObject
{
public:
   BasicColorFactory basicColorFactory;

   void jfields_ColorTemperatureUtil()
   {
    this.basicColorFactory = BasicColorFactory_getInstance();
   }

   ColorTemperatureUtil jinit_ColorTemperatureUtil_0()
   {
      jinit_JObject_0();
      jfields_ColorTemperatureUtil();
      return this;
   }
   virtual BasicColor getBasicColor(int thirdTemp)
   {
        BasicColor basicColor;
        basicColor = this.basicColorFactory.RED;
        if (thirdTemp > 3700) {
            basicColor = this.basicColorFactory.PURPLE;
        } else if (thirdTemp > 3200) {
            basicColor = this.basicColorFactory.BLUE;
        } else if (thirdTemp > 2700) {
            basicColor = this.basicColorFactory.PUCE;
        } else if (thirdTemp > 2200) {
            basicColor = this.basicColorFactory.WHITE;
        } else if (thirdTemp > 1700) {
            basicColor = this.basicColorFactory.GREEN;
        } else if (thirdTemp > 1200) {
            basicColor = this.basicColorFactory.YELLOW;
        } else if (thirdTemp > 700) {
            basicColor = this.basicColorFactory.ORANGE;
        }
        return basicColor;
   }
};

ColorTemperatureUtil ColorTemperatureUtil_instance;

void ColorTemperatureUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ColorTemperatureUtil_instance = (ColorTemperatureUtil { }).jinit_ColorTemperatureUtil_0();
}

ColorTemperatureUtil ColorTemperatureUtil_getInstance()
{
        return (ColorTemperatureUtil_jclinit(), ColorTemperatureUtil_instance);
}


