/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer.capital.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventObject"
import "StringMaker"

public class CapitalEvent : AllBinaryEventObject
{
public:
   int value;
   CapitalEvent jinit_CapitalEvent_1(JObject anyType)
   {
      {
        jinit_AllBinaryEventObject_1(anyType);
      }
      return this;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("CapitalEvent: Value: \n"));
        stringBuffer.appendint(this.getValue());
        return stringBuffer.toString();
   }
   virtual int getValue()
   {
        return this.value;
   }
   virtual void setValue(int value)
   {
        this.value = value;
   }
};


void CapitalEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


