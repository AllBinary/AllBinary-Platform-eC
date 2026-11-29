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

public class HtmlMetaAttributeValuesData : JObject
{
public:
   JString ABSTRACT;
   JString DESCRIPTION;
   JString KEYWORDS;

   void jfields_HtmlMetaAttributeValuesData()
   {
    this.ABSTRACT = JR_lit("abstract");
    this.DESCRIPTION = JR_lit("description");
    this.KEYWORDS = JR_lit("keywords");
   }
   HtmlMetaAttributeValuesData jinit_HtmlMetaAttributeValuesData_0()
   {
      jinit_JObject_0();
      jfields_HtmlMetaAttributeValuesData();
      {
      }
      return this;
   }
};

HtmlMetaAttributeValuesData HtmlMetaAttributeValuesData_instance;

void HtmlMetaAttributeValuesData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HtmlMetaAttributeValuesData_instance = (HtmlMetaAttributeValuesData { }).jinit_HtmlMetaAttributeValuesData_0();
}

HtmlMetaAttributeValuesData HtmlMetaAttributeValuesData_getInstance()
{
        return (HtmlMetaAttributeValuesData_jclinit(), HtmlMetaAttributeValuesData_instance);
}


