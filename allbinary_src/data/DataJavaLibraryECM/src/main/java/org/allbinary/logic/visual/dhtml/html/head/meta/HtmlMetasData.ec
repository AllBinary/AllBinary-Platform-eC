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
// package org.allbinary.logic.visual.dhtml.html.head.meta
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class HtmlMetasData : JObject
{
public:
   JString NAME;

   void jfields_HtmlMetasData()
   {
    this.NAME = JR_lit("HTMLMETAS_NAME");
   }
   HtmlMetasData jinit_HtmlMetasData_0()
   {
      jinit_JObject_0();
      jfields_HtmlMetasData();
      {
      }
      return this;
   }
};

HtmlMetasData HtmlMetasData_instance;

void HtmlMetasData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HtmlMetasData_instance = (HtmlMetasData { }).jinit_HtmlMetasData_0();
}

HtmlMetasData HtmlMetasData_getInstance()
{
        return (HtmlMetasData_jclinit(), HtmlMetasData_instance);
}


