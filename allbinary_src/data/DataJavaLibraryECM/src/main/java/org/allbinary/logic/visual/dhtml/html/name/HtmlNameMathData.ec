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
// package org.allbinary.logic.visual.dhtml.html.name
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class HtmlNameMathData : JObject
{
public:
   JString EQUALS;
   JString PLUS;
   JString MINUS;
   JString DIVIDE;
   JString MULTIPLY;

   void jfields_HtmlNameMathData()
   {
    this.EQUALS = JR_lit("_EQUALS_");
    this.PLUS = JR_lit("_PLUS_");
    this.MINUS = JR_lit("_MINUS_");
    this.DIVIDE = JR_lit("_DIVIDE_");
    this.MULTIPLY = JR_lit("_MULTIPLY_");
   }
   HtmlNameMathData jinit_HtmlNameMathData_0()
   {
      jinit_JObject_0();
      jfields_HtmlNameMathData();
      {
      }
      return this;
   }
};

HtmlNameMathData HtmlNameMathData_instance;

void HtmlNameMathData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HtmlNameMathData_instance = (HtmlNameMathData { }).jinit_HtmlNameMathData_0();
}

HtmlNameMathData HtmlNameMathData_getInstance()
{
        return (HtmlNameMathData_jclinit(), HtmlNameMathData_instance);
}


