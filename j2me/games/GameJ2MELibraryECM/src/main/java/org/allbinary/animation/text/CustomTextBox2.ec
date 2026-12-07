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
// package org.allbinary.animation.text
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CustomTextBox"
import "CommandListener"
import "Font"
import "BasicColor"

public class CustomTextBox2 : CustomTextBox
{
public:
   CustomTextBox2 jinit_CustomTextBox2_8(JObject cmdListener, JString label, JString text, int maxSize, int constraints, Font font, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      ABTextFieldItem jtemp1;
      {
        jinit_CustomTextBox_8(cmdListener, label, text, maxSize, constraints, font, backgroundBasicColor, foregroundBasicColor);
        jtemp1 = this.getTextFieldItem();
        jtemp1.setFocus(true);
      }
      return this;
   }
};


void CustomTextBox2_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


