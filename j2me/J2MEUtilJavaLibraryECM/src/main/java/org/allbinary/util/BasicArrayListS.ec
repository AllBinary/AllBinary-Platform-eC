/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.util
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayList"
import "NullUtil"
import "StringMaker"

public class BasicArrayListS : BasicArrayList
{
public:
   BasicArrayListS jinit_BasicArrayListS_1(int size)
   {
      NullUtil jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      {
        jtemp1 = NullUtil_getInstance();
        jinit_BasicArrayList_1((void *)(jtemp1.NULL_OBJECT_ARRAY));
        if (size < 0) {
            jtemp4 = (StringMaker { }).jinit_StringMaker_0();
            jtemp3 = jtemp4.append(JR_lit("Init Size Exception: "));
            jtemp2 = jtemp3.appendint(size);
            JR_throw((IllegalArgumentException { }).jinit_IllegalArgumentException_1(jtemp2.toString()));
        }
        this.objectArray = ((JObject *) JR_newArray(sizeof(JObject), size));
      }
      return this;
   }
};


void BasicArrayListS_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


