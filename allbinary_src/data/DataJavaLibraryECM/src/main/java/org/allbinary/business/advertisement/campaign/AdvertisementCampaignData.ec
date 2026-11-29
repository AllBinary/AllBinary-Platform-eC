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
// package org.allbinary.business.advertisement.campaign
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class AdvertisementCampaignData : JObject
{
public:
   JString NAME;
   JString DESCRIPTION;
   JString CONFIG;

   void jfields_AdvertisementCampaignData()
   {
    this.NAME = JR_lit("ADVERTISEMENTCAMPAIGN_NAME");
    this.DESCRIPTION = JR_lit("ADVERTISEMENTCAMPAIGN_DESCRIPTION");
    this.CONFIG = JR_lit("ADVERTISEMENTCAMPAIGN_CONFIG");
   }
   AdvertisementCampaignData jinit_AdvertisementCampaignData_0()
   {
      jinit_JObject_0();
      jfields_AdvertisementCampaignData();
      {
      }
      return this;
   }
};

AdvertisementCampaignData AdvertisementCampaignData_instance;

void AdvertisementCampaignData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AdvertisementCampaignData_instance = (AdvertisementCampaignData { }).jinit_AdvertisementCampaignData_0();
}

AdvertisementCampaignData AdvertisementCampaignData_getInstance()
{
        return (AdvertisementCampaignData_jclinit(), AdvertisementCampaignData_instance);
}


