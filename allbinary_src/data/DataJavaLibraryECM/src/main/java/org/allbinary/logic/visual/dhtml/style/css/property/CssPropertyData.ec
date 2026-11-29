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

public class CssPropertyData : JObject
{
public:
   JString NAME;
   JString VALUES;

   void jfields_CssPropertyData()
   {
    this.NAME = JR_lit("CSS_PROPERTY_NAME");
    this.VALUES = JR_lit("CSS_PROPERTY_VALUES");
   }
   CssPropertyData jinit_CssPropertyData_0()
   {
      jinit_JObject_0();
      jfields_CssPropertyData();
      {
      }
      return this;
   }
};

CssPropertyData CssPropertyData_instance;

void CssPropertyData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CssPropertyData_instance = (CssPropertyData { }).jinit_CssPropertyData_0();
}

CssPropertyData CssPropertyData_getInstance()
{
        return (CssPropertyData_jclinit(), CssPropertyData_instance);
}


