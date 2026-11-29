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

public class HtmlMetaAttributesData : JObject
{
public:
   JString NAME_VALUE;
   JString HTTP_EQUIV_VALUE;

   void jfields_HtmlMetaAttributesData()
   {
    this.NAME_VALUE = JR_lit("name");
    this.HTTP_EQUIV_VALUE = JR_lit("http-equiv");
   }
   HtmlMetaAttributesData jinit_HtmlMetaAttributesData_0()
   {
      jinit_JObject_0();
      jfields_HtmlMetaAttributesData();
      {
      }
      return this;
   }
};

HtmlMetaAttributesData HtmlMetaAttributesData_instance;

void HtmlMetaAttributesData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HtmlMetaAttributesData_instance = (HtmlMetaAttributesData { }).jinit_HtmlMetaAttributesData_0();
}

HtmlMetaAttributesData HtmlMetaAttributesData_getInstance()
{
        return (HtmlMetaAttributesData_jclinit(), HtmlMetaAttributesData_instance);
}


