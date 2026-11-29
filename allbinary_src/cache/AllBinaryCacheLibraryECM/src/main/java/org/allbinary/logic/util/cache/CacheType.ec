/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2007 AllBinary 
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
// package org.allbinary.logic.util.cache
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"

public class CacheType : JObject
{
public:
   JString vendor;
   JString type;
   CacheType jinit_CacheType_2(JString vendor, JString type)
   {
      jinit_JObject_0();
      {
        this.vendor = vendor;
        this.type = type;
      }
      return this;
   }
   virtual JString getVendor()
   {
        return this.vendor;
   }
   virtual JString getType()
   {
        return this.type;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("CacheType: Vendor: "));
        stringBuffer.append(this.getVendor());
        stringBuffer.append(JR_lit(" Type: "));
        stringBuffer.append(this.getType());
        return stringBuffer.toString();
   }
};


void CacheType_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


