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

public class AbeClientInformationData : JObject
{
public:
   JString KEY;
   JString NAME;
   JString VERSION;
   JString SPECIALNAME;
   JString LICENSEID;
   JString LICENSE_TYPE;
   JString PREVIOUSLICENSEID;
   JString OSNAME;
   JString OSARCH;
   JString OSVERSION;
   JString OS;
   JString HARDWARE;
   JString LICENSESERVERS;
   JString NEWLICENSE;
   JString ISNEW;
   JString SPECIAL;

   void jfields_AbeClientInformationData()
   {
    this.KEY = JR_lit("KEY");
    this.NAME = JR_lit("NAME");
    this.VERSION = JR_lit("VERSION");
    this.SPECIALNAME = JR_lit("SPECIALNAME");
    this.LICENSEID = JR_lit("LICENSEID");
    this.LICENSE_TYPE = JR_lit("LICENSETYPE");
    this.PREVIOUSLICENSEID = JR_lit("PREVIOUSLICENSEID");
    this.OSNAME = JR_lit("OSNAME");
    this.OSARCH = JR_lit("OSARCH");
    this.OSVERSION = JR_lit("OSVERSION");
    this.OS = JR_lit("OS");
    this.HARDWARE = JR_lit("HARDWARE");
    this.LICENSESERVERS = JR_lit("LICENSESERVERS");
    this.NEWLICENSE = JR_lit("NEWLICENSE");
    this.ISNEW = JR_lit("ISNEW");
    this.SPECIAL = JR_lit("SPECIAL");
   }
   AbeClientInformationData jinit_AbeClientInformationData_0()
   {
      jinit_JObject_0();
      jfields_AbeClientInformationData();
      {
      }
      return this;
   }
};

AbeClientInformationData AbeClientInformationData_instance;

void AbeClientInformationData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AbeClientInformationData_instance = (AbeClientInformationData { }).jinit_AbeClientInformationData_0();
}

AbeClientInformationData AbeClientInformationData_getInstance()
{
        return (AbeClientInformationData_jclinit(), AbeClientInformationData_instance);
}


