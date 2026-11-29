/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.graphics.font
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MyFontProcessor"
import "UpdateMyFontInterface"
import "Graphics"

public class UpdateMyFontProcessor : MyFontProcessor
{
public:
   JObject updateMeasurementProcessor;
   UpdateMyFontProcessor jinit_UpdateMyFontProcessor_1(JObject keyValueDrawCharArray)
   {
      jinit_MyFontProcessor_0();
      {
        this.updateMeasurementProcessor = keyValueDrawCharArray;
      }
      return this;
   }
   virtual void process(Graphics graphics)
   {
        ((void (*)(void *, void *))JR_method(this.updateMeasurementProcessor, "updateMeasurement"))(this.updateMeasurementProcessor, graphics);
   }
};


void UpdateMyFontProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


