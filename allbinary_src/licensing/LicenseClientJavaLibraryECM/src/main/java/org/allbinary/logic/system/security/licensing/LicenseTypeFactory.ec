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
import "LicenseType"
import "CommonStrings"

public class LicenseTypeFactory : JObject
{
public:
   LicenseType UNKNOWN;
   LicenseType DEMO;
   LicenseType NORMAL;

   void jfields_LicenseTypeFactory()
   {
      CommonStrings jtemp1;
    jtemp1 = CommonStrings_getInstance();
    this.UNKNOWN = (LicenseType { }).jinit_LicenseType_1(jtemp1.UNKNOWN);
    this.DEMO = (LicenseType { }).jinit_LicenseType_1(JR_lit("Demo"));
    this.NORMAL = (LicenseType { }).jinit_LicenseType_1(JR_lit("Normal"));
   }

   LicenseTypeFactory jinit_LicenseTypeFactory_0()
   {
      jinit_JObject_0();
      jfields_LicenseTypeFactory();
      return this;
   }
   virtual LicenseType getInstance1(JString name)
   {
      JString jtemp2;
      JString jtemp3;
        jtemp2 = this.DEMO.getName();
        if (jtemp2.compareTo(name) == 0) {
            return this.DEMO;
        } else if (jtemp3.compareTo(name) == 0) {
            return this.NORMAL;
        }
        return this.UNKNOWN;
   }
};

LicenseTypeFactory LicenseTypeFactory_instance;

void LicenseTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LicenseTypeFactory_instance = (LicenseTypeFactory { }).jinit_LicenseTypeFactory_0();
}

LicenseTypeFactory LicenseTypeFactory_getInstance()
{
        return (LicenseTypeFactory_jclinit(), LicenseTypeFactory_instance);
}


