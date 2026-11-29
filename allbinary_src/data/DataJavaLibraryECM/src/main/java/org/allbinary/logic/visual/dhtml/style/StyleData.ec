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

public class StyleData : JObject
{
public:
   JString NAME;
   int NAMEMAXLEN;

   void jfields_StyleData()
   {
    this.NAME = JR_lit("STYLE_NAME");
    this.NAMEMAXLEN = 255;
   }
   StyleData jinit_StyleData_0()
   {
      jinit_JObject_0();
      jfields_StyleData();
      {
      }
      return this;
   }
};

StyleData StyleData_instance;

void StyleData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StyleData_instance = (StyleData { }).jinit_StyleData_0();
}

StyleData StyleData_getInstance()
{
        return (StyleData_jclinit(), StyleData_instance);
}


