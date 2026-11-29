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

public class HtmlInputData : JObject
{
public:
   JString TEXT;
   JString RADIO;
   JString CHECKBOX;
   JString HIDDEN;
   JString IMAGE;
   JString PASSWORD;
   JString RESET;
   JString SUBMIT;
   JString * TYPES;

   void jfields_HtmlInputData()
   {
    this.TEXT = JR_lit("text");
    this.RADIO = JR_lit("radio");
    this.CHECKBOX = JR_lit("checkbox");
    this.HIDDEN = JR_lit("hidden");
    this.IMAGE = JR_lit("image");
    this.PASSWORD = JR_lit("password");
    this.RESET = JR_lit("reset");
    this.SUBMIT = JR_lit("submit");
    this.TYPES = ((JString *) JR_arrayOfRef(9, this.TEXT, this.RADIO, this.CHECKBOX, this.HIDDEN, this.IMAGE, this.PASSWORD, this.RADIO, this.RESET, this.SUBMIT));
   }

   HtmlInputData jinit_HtmlInputData_0()
   {
      jinit_JObject_0();
      jfields_HtmlInputData();
      return this;
   }
};

HtmlInputData HtmlInputData_instance;

void HtmlInputData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HtmlInputData_instance = (HtmlInputData { }).jinit_HtmlInputData_0();
}

HtmlInputData HtmlInputData_getInstance()
{
        return (HtmlInputData_jclinit(), HtmlInputData_instance);
}


