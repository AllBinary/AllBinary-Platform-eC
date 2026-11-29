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
// package org.allbinary.game.paint
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "OperatingSystemFactory"
import "GenericOperatingSystem"
import "ColorFillPaintable"
import "OverScanColorFillPaintable"
import "ColorFillBasePaintable"
import "BasicColor"

public class ColorFillPaintableFactory : JObject
{
public:

   ColorFillPaintableFactory jinit_ColorFillPaintableFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual ColorFillBasePaintable getInstance2(BasicColor basicColor, bool forThreedCanvas)
   {
      OperatingSystemFactory jtemp1;
        GenericOperatingSystem operatingSystem;
        jtemp1 = OperatingSystemFactory_getInstance();
        operatingSystem = jtemp1.getOperatingSystemInstance();
        if (operatingSystem.isOverScan()) {
            return (OverScanColorFillPaintable { }).jinit_OverScanColorFillPaintable_1(basicColor);
        } else {
            return (ColorFillPaintable { }).jinit_ColorFillPaintable_1(basicColor);
        }
   }
};

ColorFillPaintableFactory ColorFillPaintableFactory_instance;

void ColorFillPaintableFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ColorFillPaintableFactory_instance = (ColorFillPaintableFactory { }).jinit_ColorFillPaintableFactory_0();
}

ColorFillPaintableFactory ColorFillPaintableFactory_getInstance()
{
        return (ColorFillPaintableFactory_jclinit(), ColorFillPaintableFactory_instance);
}


