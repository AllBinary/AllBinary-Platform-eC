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
import "HtmlInput"
import "StringUtil"

public class HtmlValueInput : HtmlInput
{
public:
   JString value;
   JString VALUE;

   void jfields_HtmlValueInput()
   {
    this.VALUE = JR_lit("VALUE");
   }
   HtmlValueInput jinit_HtmlValueInput_5(JString before, JString type, JString name, JString value, JString after)
   {
      {
        StringUtil stringUtil;
        jinit_HtmlInput_4(before, type, name, after);
        jfields_HtmlValueInput();
        stringUtil = StringUtil_getInstance();
        this.value = stringUtil.EMPTY_STRING;
        this.addAttribute(this.VALUE, value);
      }
      return this;
   }
};


void HtmlValueInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


