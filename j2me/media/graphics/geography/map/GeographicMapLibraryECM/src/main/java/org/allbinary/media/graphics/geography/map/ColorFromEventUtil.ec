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
// package org.allbinary.media.graphics.geography.map
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicColorFactory"
import "BasicColor"
import "GeographicMapCompositeInterface"
import "BasicGeographicMap"
import "AllBinaryGameCanvas"

public class ColorFromEventUtil : JObject
{
public:
   BasicColor YELLOW;
   int COLOR_INT;

   void jfields_ColorFromEventUtil()
   {
      BasicColorFactory jtemp1;
    jtemp1 = BasicColorFactory_getInstance();
    this.YELLOW = jtemp1.YELLOW;
    this.COLOR_INT = this.YELLOW.intValue();
   }

   ColorFromEventUtil jinit_ColorFromEventUtil_0()
   {
      jinit_JObject_0();
      jfields_ColorFromEventUtil();
      return this;
   }
   virtual BasicColor getForegroundColor(AllBinaryGameCanvas gameCanvasInterface)
   {
        BasicColor color;
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        color = this.YELLOW;
        geographicMapCompositeInterface = ((JObject)(gameCanvasInterface.getLayerManager()));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        if (geographicMapInterface != null) {
            BasicColor foregroundBasicColor;
            foregroundBasicColor = geographicMapInterface.getForegroundBasicColor();
            color = foregroundBasicColor;
        }
        return color;
   }
};

ColorFromEventUtil ColorFromEventUtil_instance;

void ColorFromEventUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ColorFromEventUtil_instance = (ColorFromEventUtil { }).jinit_ColorFromEventUtil_0();
}

ColorFromEventUtil ColorFromEventUtil_getInstance()
{
        return (ColorFromEventUtil_jclinit(), ColorFromEventUtil_instance);
}


