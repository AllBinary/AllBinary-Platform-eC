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
import "AdvertisementCampaignInterface"
import "HashMap"
import "AdvertisementCampaignData"
import "DynamicObjectData"
import "AdvertisementsInterface"
import "AdvertisementSearchInterface"

public class AdvertisementCampaign : JObject
{
public:
   HashMap hashMap;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AdvertisementCampaignInterface") || JObject::jimplements(jname);
   }
   AdvertisementCampaign jinit_AdvertisementCampaign_1(HashMap hashMap)
   {
      jinit_JObject_0();
      {
        this.hashMap = hashMap;
      }
      return this;
   }
   virtual JObject getComponent()
   {
        return null;
   }
   virtual JString getName()
   {
      AdvertisementCampaignData jtemp1;
        jtemp1 = AdvertisementCampaignData_getInstance();
        return ((JString)(this.hashMap.get_(jtemp1.NAME)));
   }
   virtual void setComponentName(JString name)
   {
        this.hashMap.put((DynamicObjectData_jclinit(), DynamicObjectData_NAME), name);
   }
   virtual void setName(JString name)
   {
      AdvertisementCampaignData jtemp2;
        jtemp2 = AdvertisementCampaignData_getInstance();
        this.hashMap.put(jtemp2.NAME, name);
   }
   virtual JObject search(JObject advertisementSearchInterface)
   {
        return null;
   }
};


void AdvertisementCampaign_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


