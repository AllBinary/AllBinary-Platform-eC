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
// package org.allbinary.logic.visual.dhtml.style.color
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ColorData : JObject
{
public:
   JString NAME;

   void jfields_ColorData()
   {
    this.NAME = JR_lit("COLOR_NAME");
   }
   ColorData jinit_ColorData_0()
   {
      jinit_JObject_0();
      jfields_ColorData();
      {
      }
      return this;
   }
};

ColorData ColorData_instance;

void ColorData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ColorData_instance = (ColorData { }).jinit_ColorData_0();
}

ColorData ColorData_getInstance()
{
        return (ColorData_jclinit(), ColorData_instance);
}


