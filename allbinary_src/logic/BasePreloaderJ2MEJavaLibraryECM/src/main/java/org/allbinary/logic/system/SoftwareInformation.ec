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
// package org.allbinary.logic.system
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"
import "KotlinUtil"
import "CommonSeps"

public class SoftwareInformation : JObject
{
public:
   JString name;
   JString shortName;
   JString version;
   SoftwareInformation jinit_SoftwareInformation_3(JString name, JString version, JString shortName)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      jinit_JObject_0();
      {
        this.name = name;
        this.version = version;
        jtemp3 = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = jtemp3.append(shortName);
        jtemp1 = jtemp2.append(KotlinUtil_getShortName());
        this.shortName = jtemp1.toString();
      }
      return this;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual JString getVersion()
   {
        return this.version;
   }
   virtual JString toShortString()
   {
        return this.shortName;
   }
   virtual JString toString()
   {
      CommonSeps jtemp4;
        JString NAME;
        JString VERSION;
        StringMaker stringBuffer;
        NAME = JR_lit("Name: ");
        VERSION = JR_lit("Version: ");
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(NAME);
        stringBuffer.append(this.getName());
        jtemp4 = CommonSeps_getInstance();
        stringBuffer.append(jtemp4.SPACE);
        stringBuffer.append(VERSION);
        stringBuffer.append(this.getVersion());
        return stringBuffer.toString();
   }
};


void SoftwareInformation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


