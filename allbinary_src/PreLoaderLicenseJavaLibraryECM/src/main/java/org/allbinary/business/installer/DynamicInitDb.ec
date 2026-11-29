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
// package org.allbinary.business.installer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InitDb"
import "InitDbHelperFactory"
import "AbeClientInformationInterface"
import "LicensingException"
import "DatabaseConnectionInfoInterface"

//Warning you must have sql root access
public class DynamicInitDb : InitDb
{
public:
   DynamicInitDb jinit_DynamicInitDb_1(JObject abeClientInformation)
   {
      jinit_InitDb_0();
      {
        this.setHelper(InitDbHelperFactory_getInstance1(abeClientInformation));
      }
      return this;
   }
   DynamicInitDb jinit_DynamicInitDb_2(JObject abeClientInformation, JObject databaseConnectionInfoInterface)
   {
      jinit_InitDb_0();
      {
        this.setHelper(InitDbHelperFactory_getInstance2(abeClientInformation, databaseConnectionInfoInterface));
      }
      return this;
   }
};


void DynamicInitDb_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


