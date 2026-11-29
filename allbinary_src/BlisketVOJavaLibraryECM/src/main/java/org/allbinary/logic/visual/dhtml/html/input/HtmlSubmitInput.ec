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
// package org.allbinary.logic.visual.dhtml.html.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HtmlValueInput"
import "HtmlInputData"

public class HtmlSubmitInput : HtmlValueInput
{
public:
   HtmlSubmitInput jinit_HtmlSubmitInput_4(JString before, JString name, JString value, JString after)
   {
      HtmlInputData jtemp1;
      {
        jtemp1 = HtmlInputData_getInstance();
        jinit_HtmlValueInput_5(before, jtemp1.SUBMIT, name, value, after);
      }
      return this;
   }
};


void HtmlSubmitInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


