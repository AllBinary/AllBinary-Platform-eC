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
// package org.allbinary.persistance
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"
import "CommonSeps"
import "AbeClientInformationInterface"

public class PlatformRecordIdUtil : JObject
{
public:
   JString PLATFORM_SHORT_NAME;

   void jfields_PlatformRecordIdUtil()
   {
    this.PLATFORM_SHORT_NAME = JR_lit("HTML");
   }

   PlatformRecordIdUtil jinit_PlatformRecordIdUtil_0()
   {
      jinit_JObject_0();
      jfields_PlatformRecordIdUtil();
      return this;
   }
   virtual JString getRecordId(JObject abeClientInformation, JString baseRecordId)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      CommonSeps jtemp6;
        jtemp6 = CommonSeps_getInstance();
        jtemp5 = (StringMaker { }).jinit_StringMaker_0();
        jtemp4 = jtemp5.append(((JString)((void * (*)(void *))JR_method(abeClientInformation, "toShortString"))(abeClientInformation)));
        jtemp3 = jtemp4.append(jtemp6.UNDERSCORE);
        jtemp2 = jtemp3.append(this.PLATFORM_SHORT_NAME);
        jtemp1 = jtemp2.append(baseRecordId);
        return jtemp1.toString();
   }
};

PlatformRecordIdUtil PlatformRecordIdUtil_instance;

void PlatformRecordIdUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PlatformRecordIdUtil_instance = (PlatformRecordIdUtil { }).jinit_PlatformRecordIdUtil_0();
}

PlatformRecordIdUtil PlatformRecordIdUtil_getInstance()
{
        return (PlatformRecordIdUtil_jclinit(), PlatformRecordIdUtil_instance);
}


