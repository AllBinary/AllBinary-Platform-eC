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
// package org.allbinary.logic.visual.dhtml.style
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class StylesData : JObject
{
public:
   JString NAME;

   void jfields_StylesData()
   {
    this.NAME = JR_lit("STYLES_NAME");
   }
   StylesData jinit_StylesData_0()
   {
      jinit_JObject_0();
      jfields_StylesData();
      {
      }
      return this;
   }
};

StylesData StylesData_instance;

void StylesData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StylesData_instance = (StylesData { }).jinit_StylesData_0();
}

StylesData StylesData_getInstance()
{
        return (StylesData_jclinit(), StylesData_instance);
}


