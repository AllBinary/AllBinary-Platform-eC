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
// package org.allbinary.logic.system.security.licensing
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbeLicenseInterface"
import "BasicArrayListD"
import "BasicArrayList"
import "StringUtil"
import "LicenseTypeFactory"
import "LicenseType"

public class AbeNoLicense : JObject
{
public:
   BasicArrayList serverVector;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AbeLicenseInterface") || JObject::jimplements(jname);
   }

   void jfields_AbeNoLicense()
   {
    this.serverVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   AbeNoLicense jinit_AbeNoLicense_0()
   {
      jinit_JObject_0();
      jfields_AbeNoLicense();
      {
      }
      return this;
   }
   virtual bool hasKey()
   {
        return false;
   }
   virtual JString getKey(JString keyName)
   {
      StringUtil jtemp1;
        jtemp1 = StringUtil_getInstance();
        return jtemp1.EMPTY_STRING;
   }
   virtual JString getLicenseId()
   {
      StringUtil jtemp2;
        jtemp2 = StringUtil_getInstance();
        return jtemp2.EMPTY_STRING;
   }
   virtual JString getSpecial()
   {
      StringUtil jtemp3;
        jtemp3 = StringUtil_getInstance();
        return jtemp3.EMPTY_STRING;
   }
   virtual BasicArrayList getServers()
   {
        return this.serverVector;
   }
   virtual bool isValid()
   {
        return false;
   }
   virtual LicenseType getLicenseType()
   {
      LicenseTypeFactory jtemp4;
        jtemp4 = LicenseTypeFactory_getInstance();
        return jtemp4.UNKNOWN;
   }
};

AbeNoLicense AbeNoLicense_abeNoLicense;

void AbeNoLicense_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AbeNoLicense_abeNoLicense = (AbeNoLicense { }).jinit_AbeNoLicense_0();
}

AbeNoLicense AbeNoLicense_getInstance()
{
        return (AbeNoLicense_jclinit(), AbeNoLicense_abeNoLicense);
}


