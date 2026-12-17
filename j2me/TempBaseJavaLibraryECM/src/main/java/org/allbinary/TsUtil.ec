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
// package org.allbinary
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

//TempBase
public class TsUtil : JObject
{
public:

   TsUtil jinit_TsUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual double longBitsToDouble(int64 bits)
   {
        return Double_longBitsToDouble(bits);
   }
   virtual float intBitsToFloat(int bits)
   {
        return Float_intBitsToFloat(bits);
   }
   virtual int hashCode1(JObject anyType)
   {
        return anyType.hashCode();
   }
   virtual void waitFor(JObject any, int64 timeoutMillis)
   {
        JObject anyType;
        anyType = ((JObject)(any));
        JR_wait((JObject)(void *)(anyType));
   }
   virtual int compareTo(JString a, JString b)
   {
        return a.compareTo(b);
   }
};

TsUtil TsUtil_instance;

void TsUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TsUtil_instance = (TsUtil { }).jinit_TsUtil_0();
}

TsUtil TsUtil_getInstance()
{
        return (TsUtil_jclinit(), TsUtil_instance);
}


