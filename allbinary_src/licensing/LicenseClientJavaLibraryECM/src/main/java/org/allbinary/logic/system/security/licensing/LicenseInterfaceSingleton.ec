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
import "AbeNoLicense"
import "AbeLicenseInterface"

public class LicenseInterfaceSingleton : JObject
{
public:

   LicenseInterfaceSingleton jinit_LicenseInterfaceSingleton_0()
   {
      jinit_JObject_0();
      return this;
   }
};

JObject LicenseInterfaceSingleton_licenseInterface;

void LicenseInterfaceSingleton_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LicenseInterfaceSingleton_licenseInterface = AbeNoLicense_getInstance();
}

JObject LicenseInterfaceSingleton_getInstance()
{
        return (LicenseInterfaceSingleton_jclinit(), LicenseInterfaceSingleton_licenseInterface);
}

void LicenseInterfaceSingleton_init(JObject licenseInterface)
{
        if (licenseInterface != null) {
            LicenseInterfaceSingleton_licenseInterface = licenseInterface;
        }
}


