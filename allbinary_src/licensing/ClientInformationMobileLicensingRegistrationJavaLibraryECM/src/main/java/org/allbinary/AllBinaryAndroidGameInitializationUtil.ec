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
// package org.allbinary
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ResourceUtil"
import "AndroidResources"
import "LicenseInitInfoUtil"
import "PartnerIdentifierFileUtil"

public class AllBinaryAndroidGameInitializationUtil : JObject
{
public:

   AllBinaryAndroidGameInitializationUtil jinit_AllBinaryAndroidGameInitializationUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void AllBinaryAndroidGameInitializationUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void AllBinaryAndroidGameInitializationUtil_init()
{
      PartnerIdentifierFileUtil jtemp1;
        ResourceUtil resourceUtil;
        AndroidResources androidResources;
        LicenseInitInfoUtil licenseInitInfoUtil;
        resourceUtil = ResourceUtil_getInstance();
        androidResources = AndroidResources_getInstance();
        licenseInitInfoUtil = LicenseInitInfoUtil_getInstance();
        resourceUtil.addResource(licenseInitInfoUtil.INITFILENAME, Integer_valueOf_1(androidResources.raw.licenseinitdata));
        jtemp1 = PartnerIdentifierFileUtil_getInstance();
        resourceUtil.addResource(jtemp1.FILE_NAME, Integer_valueOf_1(androidResources.raw.partner));
        resourceUtil.addResource(licenseInitInfoUtil.ABOUT, Integer_valueOf_1(androidResources.raw.about));
}


