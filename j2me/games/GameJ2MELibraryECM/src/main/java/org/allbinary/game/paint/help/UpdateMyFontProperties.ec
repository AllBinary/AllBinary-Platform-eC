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
// package org.allbinary.game.paint.help
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"
import "NullUtil"

public class UpdateMyFontProperties : JObject
{
public:
   JString * actionStringArray;
   int * keymappingBeginWidthArray;
   int * actionStringDeltaXArray;
   int * * inputDeltaXArray;
   JString * * sepArray;
   int * * sepWidthArray;
   int charHeight;

   void jfields_UpdateMyFontProperties()
   {
      StringUtil jtemp1;
      NullUtil jtemp2;
      NullUtil jtemp3;
      NullUtil jtemp4;
      StringUtil jtemp5;
      NullUtil jtemp6;
    jtemp1 = StringUtil_getInstance();
    this.actionStringArray = (void *)(jtemp1.getArrayInstance());
    jtemp2 = NullUtil_getInstance();
    this.keymappingBeginWidthArray = jtemp2.NULL_INT_ARRAY;
    jtemp3 = NullUtil_getInstance();
    this.actionStringDeltaXArray = jtemp3.NULL_INT_ARRAY;
    jtemp4 = NullUtil_getInstance();
    this.inputDeltaXArray = jtemp4.NULL_INT_ARRAY_ARRAY;
    jtemp5 = StringUtil_getInstance();
    this.sepArray = jtemp5.ONE_EMPTY_STRING_ARRAY_OF_ARRAYS;
    jtemp6 = NullUtil_getInstance();
    this.sepWidthArray = jtemp6.NULL_INT_ARRAY_ARRAY;
   }

   UpdateMyFontProperties jinit_UpdateMyFontProperties_0()
   {
      jinit_JObject_0();
      jfields_UpdateMyFontProperties();
      return this;
   }
};


void UpdateMyFontProperties_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


