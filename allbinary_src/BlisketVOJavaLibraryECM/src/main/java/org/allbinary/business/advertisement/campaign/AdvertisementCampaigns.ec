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
import "AdvertisementCampaignsInterface"
import "BasicArrayList"
import "AdvertisementInterface"
import "AdvertisementsInterface"
import "AdvertisementSearchInterface"

public class AdvertisementCampaigns : JObject
{
public:
   BasicArrayList advertisementsVector;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AdvertisementCampaignsInterface") || JObject::jimplements(jname);
   }
   AdvertisementCampaigns jinit_AdvertisementCampaigns_1(BasicArrayList vector)
   {
      jinit_JObject_0();
      {
        this.advertisementsVector = this.advertisementsVector;
      }
      return this;
   }
   virtual void add(JObject advertisementInterface)
   {
        this.advertisementsVector.add(advertisementInterface);
   }
   virtual JObject get_(int index)
   {
        return ((JObject)(this.advertisementsVector.get_(index)));
   }
   virtual int size()
   {
        return this.advertisementsVector.size();
   }
   virtual bool isEnabled()
   {
        return true;
   }
   virtual JObject search(JObject advertisementSearchInterface)
   {
        return null;
   }
};


void AdvertisementCampaigns_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


