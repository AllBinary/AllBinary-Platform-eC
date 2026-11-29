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
// package org.allbinary.logic.visual.dhtml.style.css.property
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class CssPropertyValueData : JObject
{
public:
   JString NAME;

   void jfields_CssPropertyValueData()
   {
    this.NAME = JR_lit("CSS_PROPERTY_VALUE");
   }
   CssPropertyValueData jinit_CssPropertyValueData_0()
   {
      jinit_JObject_0();
      jfields_CssPropertyValueData();
      {
      }
      return this;
   }
};

CssPropertyValueData CssPropertyValueData_instance;

void CssPropertyValueData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CssPropertyValueData_instance = (CssPropertyValueData { }).jinit_CssPropertyValueData_0();
}

CssPropertyValueData CssPropertyValueData_getInstance()
{
        return (CssPropertyValueData_jclinit(), CssPropertyValueData_instance);
}


