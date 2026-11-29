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
// package org.allbinary.game.midlet
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DemoGameMidlet"
import "ClientInformationFactory"
import "LicenseLoadingType"
import "LicensedDemoSetupFactory"
import "LicenseCheckRunnableFactory"
import "LicenseServerInitFileUtil"

public class SpecialDemoGameMidlet : DemoGameMidlet
{
public:
   SpecialDemoGameMidlet jinit_SpecialDemoGameMidlet_4(ClientInformationFactory clientInformationFactory, LicenseLoadingType licenseLoadingType, LicensedDemoSetupFactory demoSetupFactory, LicenseCheckRunnableFactory licenseCheckRunnableFactory)
   {
      {
        jinit_DemoGameMidlet_1(clientInformationFactory);
      }
      return this;
   }
   virtual void initView()
   {
   }
   virtual void preInit()
   {
      LicenseServerInitFileUtil jtemp1;
        jtemp1 = (LicenseServerInitFileUtil { }).jinit_LicenseServerInitFileUtil_0();
        jtemp1.init();
   }
};


void SpecialDemoGameMidlet_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


