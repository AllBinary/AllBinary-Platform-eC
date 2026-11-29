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
import "HtmlLengthInput"
import "HtmlInputData"

public class HtmlTextInput : HtmlLengthInput
{
public:
   HtmlTextInput jinit_HtmlTextInput_4(JString before, JString name, JString value, JString after)
   {
      HtmlInputData jtemp1;
      {
        jtemp1 = HtmlInputData_getInstance();
        jinit_HtmlLengthInput_5(before, jtemp1.TEXT, name, value, after);
        this.setSize((Integer { }).jinit_Integer_1(19));
        this.setMaxLength((Integer { }).jinit_Integer_1(60));
      }
      return this;
   }
};


void HtmlTextInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


