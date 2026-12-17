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
// package org.allbinary.logic.java
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"

public class PrimitiveArrayToString : JObject
{
public:

   PrimitiveArrayToString jinit_PrimitiveArrayToString_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void PrimitiveArrayToString_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JString PrimitiveArrayToString_toString1(float * floats)
{
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        { int index; for (index = 0; index < JR_len(floats); index++) {
            stringBuffer.appendfloat(floats[JR_index((void *)(floats), index)]);
        } }
        return stringBuffer.toString();
}


