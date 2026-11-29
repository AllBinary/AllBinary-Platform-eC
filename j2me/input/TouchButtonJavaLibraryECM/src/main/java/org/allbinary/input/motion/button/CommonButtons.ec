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
// package org.allbinary.input.motion.button
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Rectangle"
import "DisplayInfoSingleton"
import "PointFactory"

public class CommonButtons : JObject
{
public:
   int STANDARD_BUTTON_SIZE;
   Rectangle NORMAL_BUTTON;
   Rectangle LARGE_BUTTON;
   CommonButtons jinit_CommonButtons_0()
   {
      PointFactory jtemp1;
      PointFactory jtemp2;
      jinit_JObject_0();
      {
        DisplayInfoSingleton displayInfo;
        int commonButtonSize;
        displayInfo = DisplayInfoSingleton_getInstance();
        commonButtonSize = 128;
        while (commonButtonSize > 64) {
            int totalColumns;
            int totalRows;
            int max;
            totalColumns = displayInfo.getLastWidth() / commonButtonSize;
            totalRows = displayInfo.getLastHeight() / commonButtonSize;
            max = totalColumns;
            if (totalRows > max) {
                max = totalRows;
            }
            if (max > 9) {
                break;
            }
            commonButtonSize = commonButtonSize >> 1;
        }
        this.STANDARD_BUTTON_SIZE = commonButtonSize;
        jtemp1 = PointFactory_getInstance();
        this.NORMAL_BUTTON = (Rectangle { }).jinit_Rectangle_3(jtemp1.ZERO_ZERO, this.STANDARD_BUTTON_SIZE, this.STANDARD_BUTTON_SIZE);
        jtemp2 = PointFactory_getInstance();
        this.LARGE_BUTTON = (Rectangle { }).jinit_Rectangle_3(jtemp2.ZERO_ZERO, this.STANDARD_BUTTON_SIZE << 1, this.STANDARD_BUTTON_SIZE << 1);
      }
      return this;
   }
};

CommonButtons CommonButtons_instance;

void CommonButtons_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CommonButtons_instance = (CommonButtons { }).jinit_CommonButtons_0();
}

CommonButtons CommonButtons_getInstance()
{
        return (CommonButtons_jclinit(), CommonButtons_instance);
}


