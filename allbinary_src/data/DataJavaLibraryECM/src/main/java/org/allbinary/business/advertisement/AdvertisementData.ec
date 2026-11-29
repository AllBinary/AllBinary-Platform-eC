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
// package org.allbinary.business.advertisement
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class AdvertisementData : JObject
{
public:
   JString NAME;
   JString DESCRIPTION;

   void jfields_AdvertisementData()
   {
    this.NAME = JR_lit("ADVERTISEMENT_NAME");
    this.DESCRIPTION = JR_lit("ADVERTISEMENT_DESCRIPTION");
   }
   AdvertisementData jinit_AdvertisementData_0()
   {
      jinit_JObject_0();
      jfields_AdvertisementData();
      {
      }
      return this;
   }
};

AdvertisementData AdvertisementData_instance;

void AdvertisementData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AdvertisementData_instance = (AdvertisementData { }).jinit_AdvertisementData_0();
}

AdvertisementData AdvertisementData_getInstance()
{
        return (AdvertisementData_jclinit(), AdvertisementData_instance);
}


