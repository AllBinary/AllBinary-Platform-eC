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
import "HtmlMetaAttributeData"

public class HtmlMetaAttributeDataFactory : JObject
{
public:
   HtmlMetaAttributeData NAME;
   HtmlMetaAttributeData HTTP_EQUIV;
   HtmlMetaAttributeData CONTENT;

   void jfields_HtmlMetaAttributeDataFactory()
   {
    this.NAME = (HtmlMetaAttributeData { }).jinit_HtmlMetaAttributeData_2(0, JR_lit("HTMLMETA_ATTRIBUTE_NAME"));
    this.HTTP_EQUIV = (HtmlMetaAttributeData { }).jinit_HtmlMetaAttributeData_2(1, JR_lit("HTMLMETA_ATTRIBUTE_HTTPEQUIV"));
    this.CONTENT = (HtmlMetaAttributeData { }).jinit_HtmlMetaAttributeData_2(2, JR_lit("HTMLMETA_ATTRIBUTE_CONTENT"));
   }
   HtmlMetaAttributeDataFactory jinit_HtmlMetaAttributeDataFactory_0()
   {
      jinit_JObject_0();
      jfields_HtmlMetaAttributeDataFactory();
      {
      }
      return this;
   }
};

HtmlMetaAttributeDataFactory HtmlMetaAttributeDataFactory_instance;

void HtmlMetaAttributeDataFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HtmlMetaAttributeDataFactory_instance = (HtmlMetaAttributeDataFactory { }).jinit_HtmlMetaAttributeDataFactory_0();
}

HtmlMetaAttributeDataFactory HtmlMetaAttributeDataFactory_getInstance()
{
        return (HtmlMetaAttributeDataFactory_jclinit(), HtmlMetaAttributeDataFactory_instance);
}


