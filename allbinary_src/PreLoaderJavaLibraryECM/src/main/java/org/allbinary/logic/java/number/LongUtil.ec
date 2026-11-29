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
// package org.allbinary.logic.java.number
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"
import "LongData"
import "CommonPhoneStrings"

public class LongUtil : JObject
{
public:
   LongUtil jinit_LongUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void LongUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JString LongUtil_fillIn(JString end)
{
        StringMaker frameStringBuffer;
        frameStringBuffer = (StringMaker { }).jinit_StringMaker_0();
        if (frameStringBuffer.length() < (LongData_jclinit(), LongData_MAX_LONG_LENGTH)) {
            CommonPhoneStrings commonPhoneStrings;
            int size;
            commonPhoneStrings = CommonPhoneStrings_getInstance();
            size = (LongData_jclinit(), LongData_MAX_LONG_LENGTH) - frameStringBuffer.length();
            { int index; for (index = 0; index < size; index++) {
                frameStringBuffer.append(commonPhoneStrings.ZERO);
            } }
        }
        frameStringBuffer.append(end);
        return frameStringBuffer.toString();
}


