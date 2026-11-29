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
// package org.allbinary.business.init
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LicenseInitInfo"

public class LicenseInitInfoUtil : JObject
{
public:
   JString INITFILENAME;
   JString ABOUT;
   JString PRIVACY_POLICY;
   JString OFFICIAL_ALLBINARY_SERVICES_SERVER;

   void jfields_LicenseInitInfoUtil()
   {
    this.INITFILENAME = JR_lit("licenseinitdata.dat");
    this.ABOUT = JR_lit("about");
    this.PRIVACY_POLICY = JR_lit("privacy_policy");
    this.OFFICIAL_ALLBINARY_SERVICES_SERVER = JR_lit("https://services.allbinary.com/LicServ/serverssl.php");
   }
   virtual void setFilePath(JString filePath)
   {
   }
   LicenseInitInfoUtil jinit_LicenseInitInfoUtil_0()
   {
      jinit_JObject_0();
      jfields_LicenseInitInfoUtil();
      {
      }
      return this;
   }
   virtual void write(LicenseInitInfo initData)
   {
   }
   virtual LicenseInitInfo read()
   {
        return this.readAgain(0);
   }
   virtual LicenseInitInfo readAgain(int initializeCounter)
   {
        LicenseInitInfo licenseInitInfo;
        licenseInitInfo = (LicenseInitInfo { }).jinit_LicenseInitInfo_0();
        licenseInitInfo.clearServers();
        licenseInitInfo.addServer(this.OFFICIAL_ALLBINARY_SERVICES_SERVER);
        return licenseInitInfo;
   }
};

LicenseInitInfoUtil LicenseInitInfoUtil_instance;

void LicenseInitInfoUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LicenseInitInfoUtil_instance = (LicenseInitInfoUtil { }).jinit_LicenseInitInfoUtil_0();
}

LicenseInitInfoUtil LicenseInitInfoUtil_getInstance()
{
        return (LicenseInitInfoUtil_jclinit(), LicenseInitInfoUtil_instance);
}


