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
// package org.allbinary.logic.visual.dhtml.style.css
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class CssElementData : JObject
{
public:
   JString NAME;

   void jfields_CssElementData()
   {
    this.NAME = JR_lit("CSS_ELEMENT_NAME");
   }
   CssElementData jinit_CssElementData_0()
   {
      jinit_JObject_0();
      jfields_CssElementData();
      {
      }
      return this;
   }
};

CssElementData CssElementData_instance;

void CssElementData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CssElementData_instance = (CssElementData { }).jinit_CssElementData_0();
}

CssElementData CssElementData_getInstance()
{
        return (CssElementData_jclinit(), CssElementData_instance);
}


