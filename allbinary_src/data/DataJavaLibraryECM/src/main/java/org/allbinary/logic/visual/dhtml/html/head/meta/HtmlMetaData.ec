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

public class HtmlMetaData : JObject
{
public:
   JString NAME;
   JString LABEL;
   JString VALUE;

   void jfields_HtmlMetaData()
   {
    this.NAME = JR_lit("HTMLMETA_NAME");
    this.LABEL = JR_lit("HTMLMETA_LABEL");
    this.VALUE = JR_lit("meta");
   }
   HtmlMetaData jinit_HtmlMetaData_0()
   {
      jinit_JObject_0();
      jfields_HtmlMetaData();
      {
      }
      return this;
   }
};

HtmlMetaData HtmlMetaData_instance;

void HtmlMetaData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HtmlMetaData_instance = (HtmlMetaData { }).jinit_HtmlMetaData_0();
}

HtmlMetaData HtmlMetaData_getInstance()
{
        return (HtmlMetaData_jclinit(), HtmlMetaData_instance);
}


