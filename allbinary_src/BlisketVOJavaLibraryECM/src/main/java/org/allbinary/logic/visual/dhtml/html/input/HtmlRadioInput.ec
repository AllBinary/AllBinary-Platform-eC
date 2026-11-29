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
import "BooleanFactory"

public class HtmlRadioInput : HtmlValueInput
{
public:
   JString CHECKED;

   void jfields_HtmlRadioInput()
   {
    this.CHECKED = JR_lit("checked");
   }
   HtmlRadioInput jinit_HtmlRadioInput_4(JString before, JString name, JString value, JString after)
   {
      HtmlInputData jtemp1;
      {
        jtemp1 = HtmlInputData_getInstance();
        jinit_HtmlValueInput_5(before, jtemp1.RADIO, name, value, after);
        jfields_HtmlRadioInput();
      }
      return this;
   }
   virtual void setSelected()
   {
      BooleanFactory jtemp2;
        jtemp2 = BooleanFactory_getInstance();
        HtmlValueInput::addAttribute(this.CHECKED, jtemp2.TRUE_STRING);
   }
};


void HtmlRadioInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


