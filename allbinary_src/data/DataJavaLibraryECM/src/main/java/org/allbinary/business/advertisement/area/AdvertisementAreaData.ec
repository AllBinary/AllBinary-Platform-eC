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
// package org.allbinary.business.advertisement.area
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class AdvertisementAreaData : JObject
{
public:
   JString NAME;
   JString DESCRIPTION;
   JString CONSTRAINTS;

   void jfields_AdvertisementAreaData()
   {
    this.NAME = JR_lit("ADVERTISEMENT_NAME");
    this.DESCRIPTION = JR_lit("ADVERTISEMENT_DESCRIPTION");
    this.CONSTRAINTS = JR_lit("ADVERTISEMENT_CONSTRAINTS");
   }
   AdvertisementAreaData jinit_AdvertisementAreaData_0()
   {
      jinit_JObject_0();
      jfields_AdvertisementAreaData();
      {
      }
      return this;
   }
};

AdvertisementAreaData AdvertisementAreaData_instance;

void AdvertisementAreaData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AdvertisementAreaData_instance = (AdvertisementAreaData { }).jinit_AdvertisementAreaData_0();
}

AdvertisementAreaData AdvertisementAreaData_getInstance()
{
        return (AdvertisementAreaData_jclinit(), AdvertisementAreaData_instance);
}


