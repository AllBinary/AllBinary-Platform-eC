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
// package org.allbinary.logic.io
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class InputOutputTypeData : JObject
{
public:
   JString NAME;
   JString FILE_;
   JString RESPONSE;
   JString DB;
   JString JSP;
   JString JSP_FRAGMENT;
   JString PHP;
   JString ASP;
   JString PL;
   JString DEFAULT;
   JString DEFAULT_FRAGMENT;

   void jfields_InputOutputTypeData()
   {
    this.NAME = JR_lit("INPUT_OUTPUT_TYPE_NAME");
    this.FILE_ = JR_lit("INPUT_OUTPUT_TYPE_FILE");
    this.RESPONSE = JR_lit("INPUT_OUTPUT_TYPE_RESPONSE");
    this.DB = JR_lit("INPUT_OUTPUT_TYPE_DB");
    this.JSP = JR_lit("jsp");
    this.JSP_FRAGMENT = JR_lit("jspf");
    this.PHP = JR_lit("php");
    this.ASP = JR_lit("asp");
    this.PL = JR_lit("pl");
    this.DEFAULT = this.JSP;
    this.DEFAULT_FRAGMENT = this.JSP_FRAGMENT;
   }
   InputOutputTypeData jinit_InputOutputTypeData_0()
   {
      jinit_JObject_0();
      jfields_InputOutputTypeData();
      {
      }
      return this;
   }
};

InputOutputTypeData InputOutputTypeData_instance;

void InputOutputTypeData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InputOutputTypeData_instance = (InputOutputTypeData { }).jinit_InputOutputTypeData_0();
}

InputOutputTypeData InputOutputTypeData_getInstance()
{
        return (InputOutputTypeData_jclinit(), InputOutputTypeData_instance);
}


