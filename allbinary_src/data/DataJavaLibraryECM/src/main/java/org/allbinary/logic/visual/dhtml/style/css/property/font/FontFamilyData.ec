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
// package org.allbinary.logic.visual.dhtml.style.css.property.font
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class FontFamilyData : JObject
{
public:
   JString NAME;
   JString VALUE;

   void jfields_FontFamilyData()
   {
    this.NAME = JR_lit("FONT_FAMILY_NAME");
    this.VALUE = JR_lit("font-family");
   }
   FontFamilyData jinit_FontFamilyData_0()
   {
      jinit_JObject_0();
      jfields_FontFamilyData();
      {
      }
      return this;
   }
};

FontFamilyData FontFamilyData_instance;

void FontFamilyData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FontFamilyData_instance = (FontFamilyData { }).jinit_FontFamilyData_0();
}

FontFamilyData FontFamilyData_getInstance()
{
        return (FontFamilyData_jclinit(), FontFamilyData_instance);
}


