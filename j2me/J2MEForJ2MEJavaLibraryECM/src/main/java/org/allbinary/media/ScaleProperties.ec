/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.media
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"
import "CommonLabels"

public class ScaleProperties : JObject
{
public:
   float scaleX;
   float scaleY;
   int scaleWidth;
   int scaleHeight;
   bool shouldScale;

   void jfields_ScaleProperties()
   {
    this.scaleX = 1.0f;
    this.scaleY = 1.0f;
   }

   ScaleProperties jinit_ScaleProperties_0()
   {
      jinit_JObject_0();
      jfields_ScaleProperties();
      return this;
   }
   virtual JString toString()
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      CommonLabels jtemp12;
        jtemp12 = CommonLabels_getInstance();
        jtemp11 = (StringMaker { }).jinit_StringMaker_0();
        jtemp10 = jtemp11.append(jtemp12.COLON_SEP);
        jtemp9 = jtemp10.appendboolean(this.shouldScale);
        jtemp8 = jtemp9.append(JR_lit("scaleX: "));
        jtemp7 = jtemp8.appendfloat(this.scaleX);
        jtemp6 = jtemp7.append(JR_lit("scaleY: "));
        jtemp5 = jtemp6.appendfloat(this.scaleY);
        jtemp4 = jtemp5.append(JR_lit("scaleWidth: "));
        jtemp3 = jtemp4.appendint(this.scaleWidth);
        jtemp2 = jtemp3.append(JR_lit("scaleHeight: "));
        jtemp1 = jtemp2.appendint(this.scaleHeight);
        return jtemp1.toString();
   }
};

ScaleProperties ScaleProperties_instance;

void ScaleProperties_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ScaleProperties_instance = (ScaleProperties { }).jinit_ScaleProperties_0();
}


